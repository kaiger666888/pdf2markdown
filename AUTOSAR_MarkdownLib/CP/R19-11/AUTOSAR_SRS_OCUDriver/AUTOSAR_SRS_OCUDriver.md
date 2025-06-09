1 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

**Document Change History**

Document Title Requirements on OCU Driver

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Initial Release

Changed Document Status from

Add section 3 Requirements Tracing

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 614

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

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

4 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

**Scope of this document**

**Constraints**

medium priority.

This document specifies requirements on the module **OCU** Driver.

First scope for specification of requirements on basic software modules is systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 How to read this document**

<span id="page-4-1"></span>**1.1 Conventions used**

specified in [6].

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

any behavior described with this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

6 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling...)

<span id="page-5-0"></span>**1.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

7 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Acronym Description*

OCU Output Compare Unit

DMA Direct memory access

MCU Microcontroller Unit

*Abbreviation Description* STD Standard

expected to be known.

MCAL Microcontroller Abstraction Layer

UNINIT Uninitialized (= not initialized)

SPAL Standard Peripheral Abstraction Layer

AUTOSAR glossary. These must appear in a local glossary.

comparison process*.*

counter increases by one unit.

Acronyms and abbreviations that have a local scope are not contained in the

Compare threshold. Target value that is compared with the content of the counter each time the

Free running counter A counter that runs from a minimum to a maximum value and restarts

As this is a document from professionals for professionals, all other terms are

comparison threshold and the action that is done as a result of the

automatically to the minimum after reaching the maximum value.

OCU channel Represents a logical entity composed of a free running counter a

SRS\_Ocu\_00005, SRS\_Ocu\_00006, SRS\_Ocu\_00007, SRS\_Ocu\_00008, SRS\_Ocu\_00009, SRS\_Ocu\_00010, SRS\_Ocu\_00011, SRS\_Ocu\_00012

SRS\_Ocu\_00004, SRS\_Ocu\_00005, SRS\_Ocu\_00008, SRS\_Ocu\_00011

SRS\_Ocu\_00002, SRS\_Ocu\_00008

SRS\_Ocu\_00007, SRS\_Ocu\_00010, SRS\_Ocu\_00011, SRS\_Ocu\_00012

SRS\_Ocu\_00002, SRS\_Ocu\_00011,

SRS\_Ocu\_00002, SRS\_Ocu\_00006, SRS\_Ocu\_00007, SRS\_Ocu\_00009, SRS\_Ocu\_00010, SRS\_Ocu\_00013,

SRS\_Ocu\_00006

SRS\_Ocu\_00013

SRS\_Ocu\_00012

SRS\_Ocu\_00014

SRS\_Ocu\_00006

SRS\_Ocu\_00014

8 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Requirements Tracing**

RS\_BRF\_01056 AUTOSAR BSW modules shall

RS\_BRF\_01064 AUTOSAR BSW shall provide

RS\_BRF\_01096 AUTOSAR shall support start-up

RS\_BRF\_01136 AUTOSAR shall support variants

RS\_BRF\_01152 AUTOSAR shall support limited

RS\_BRF\_01632 AUTOSAR communication shall

RS\_BRF\_01888 AUTOSAR microcontroller

RS\_BRF\_01904 AUTOSAR microcontroller

RS\_BRF\_01968 AUTOSAR IO Hardware

compare unit

hardware timers

triggered I/O signals

ensure data consistency

RS\_BRF\_02040 AUTOSAR BSW and RTE shall

groups of signals

and shutdown of ECUs

after system start-up

dynamic reconfiguration

support data consistency of

of I/O signals to an output

abstraction shall provide mapping

abstraction shall provide access to

Abstraction shall support edge

provide standardized interfaces

callback functions in order to access upper layer modules

of configured BSW data resolved

**Requirement Description Satisfied by**

9 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

The driver provides a means to compare two values and act automatically upon compare

This specification specifies the functionality, API and the configuration of the AUTOSAR

**Figure 1: Output Compare channel**

**OUTPUT**

The 'output' is the action that is actually done upon compare match. A software action and/or a hardware action can be performed according to the configuration.

Each OCU channel is linked to hardware OCU which belongs to the microcontroller. The driver provides services for initialization and control of the microcontroller internal OCU peripheral. The OCU module can generate HW signals to drive external devices.

The picture below shows the typical representation of an OCU channel.

<span id="page-8-0"></span>**4 Requirement Specification**

match, allowing therefore speeding up software processes.

Basic Software module Output Compare driver (OCU).

Free running counter

Comparison threshold

<span id="page-8-1"></span>**4.1 OCU Driver**

<span id="page-8-2"></span>**4.1.1 Functional Overview**

10 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

**4.1.2.1.1 [SRS\_Ocu\_00002] The OCU driver shall support the following basic** 

*Description:* The OCU driver shall support the following basic static configurations per

 Maximum value of the counter count resolution/frequency Notification function(s) Default value of the threshold Assigned hardware channel.

Symbolic name for channel / channel ID.

OCU\_LOW/OCU\_HIGH,

Optional clock settings if supported by hardware.

e.g: ADC\_chn1.

specific settings if supported by hardware.

**4.1.2.2.1 [SRS\_Ocu\_00004] After initialization of the OCU driver, all** 

*Description:* After initialization of the OCU driver, all notifications shall be disabled.

All channels shall be stopped. (No counting running).

default value defined in the configuration of the channel.

 Output signal (internal signal or port pin, if provided by hardware). The default output level (value after reset) shall be available.

Hardware event(s) triggered by the channel (if supported by HW).

In addition, the OCU driver shall allow the configuration OCU-peripheral

In case a channel has an associated output pin, this pin shall be set to the

 The hardware resource ID: (e.g OCU\_ADC, OCU\_DMA) For each hardware resource the adequate number.

<span id="page-9-0"></span>**4.1.2 Functional Requirements**

**static configurations per channel**

channel:

Mandatory parameters

Optional parameters Count direction

*Rationale:* To allow different usage for each channel

⌋ (RS\_BRF\_01888,RS\_BRF\_01904,RS\_BRF\_01136)

**notifications shall be disabled**

*Rationale:* To prevent unwanted events after initialization.

<span id="page-9-1"></span>**4.1.2.1 Configuration**

*Type:* Valid

⌈

*Use Case:*

⌈

*Dependencies:* --

*Supporting Material:*

<span id="page-9-2"></span>**4.1.2.2 Initialization**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01096)

11 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

**4.1.2.2.2 [SRS\_Ocu\_00005] The OCU Driver shall provide the functionality to** 

*Description:* The OCU Driver shall provide the functionality to de-initialize OCU driver. *Rationale:* It is necessary to reset the driver specific resources (SFRs, variables …) before a valid initialization can be done. *Use Case:* De-initialization is needed before re-initialization with a valid configuration

**4.1.2.3.1 [SRS\_Ocu\_00006] The OCU driver shall provide a notification for an** 

*Description:* The OCU driver shall provide a notification for an OCU channel when the

 and only if notifications are enabled *Rationale:* Upon comparison matches on a channel, an action must be performed. The

represented by the current value of the threshold

module that will perform the action needs to be informed.

be triggered under the following conditions:

*Use Case:* Upper layers perform actions synchronized to a reference, which is

current value of the counter matches the threshold. The notification should

The notification function configured as non null pointer

**OCU channel when the current value of the counter matches the** 

(post-build) during ECU runtime.

⌋ (RS\_BRF\_01064,RS\_BRF\_01968,RS\_BRF\_01056, RS\_BRF\_01904)

**de-initialize OCU driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-10-0"></span>**4.1.2.3 Normal Operation**

**threshold**

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

⌋ (RS\_BRF\_01096, RS\_BRF\_01056)

⌈

⌈

12 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

**4.1.2.3.2 [SRS\_Ocu\_00007] The OCU driver shall allow enabling /disabling** 

*Description:* The OCU driver shall allow enabling /disabling notifications for an OCU

equals threshold value)

*Rationale:* Prevents from invoking unwanted notifications (interrupts) and allows

*Use Case:* When the channel counter matches the defined threshold, the upper layer is

The following options shall be available for each selected channel:

enable notification on compare match (current value of the counter

selecting the exact point in the execution flow of the software when the first

informed to perform a task and can change the current value of the threshold

**4.1.2.3.3 [SRS\_Ocu\_00008] The OCU driver shall provide services for starting** 

*Description:* The OCU driver shall provide services for starting and stopping a channel.

*Rationale:* Allow for software to control operations individually on each channel. *Use Case:* An H-bridge is connected to the pin of a channel. The pin must start driving the bridge only when this one is ready to operate.

Stopping the channel means no more actions shall be triggered.

Starting a channel means allowing the configured actions to be performed.

**notifications for an OCU channel during runtime**

disable notification

or next notification may arise.

channel during runtime.

⌋ (RS\_BRF\_01056, RS\_BRF\_01152, RS\_BRF\_01904)

⌋ (RS\_BRF\_01056,RS\_BRF\_01096,RS\_BRF\_01136)

**and stopping a channel**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* 

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

⌈

⌈

13 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

**4.1.2.3.4 [SRS\_Ocu\_00009] The OCU driver shall provide a synchronous** 

*Description:* The OCU driver shall provide a synchronous service for reading the value of

pressure, angular position…) which is used by the upper layer for various

*Rationale:* The counter value of a channel corresponds to physical information (time,

*Use Case:* The upper layer reads the current value of the counter and computes the

**4.1.2.3.5 [SRS\_Ocu\_00010] The OCU driver shall provide services to modify the** 

*Description:* The OCU driver shall provide services to modify the value of the threshold of

*Rationale:* Provide the upper layer with a means to change dynamically the comparison threshold of a channel to adapt to the running software. *Use Case:* Update the next comparison threshold with a relative value when the counter

a channel. This service shall allow to write for the threshold:

Relative value setting needs hardware support.

 or a relative value: with respect to the current counter value or a relative value: with respect to the current threshold value.

corresponding physical value.

an absolute value

**4.1.2.3.6 [SRS\_Ocu\_00011] The OCU driver shall provide a synchronous** 

*Use Case:* Initialize the pin associated to a channel to the relevant level.

⌋ (RS\_BRF\_01056,RS\_BRF\_01152,RS\_BRF\_01096,RS\_BRF\_01888)

**service to set the state of the output pin attached to a channel**

*Description:* The OCU driver shall provide a synchronous service to set the state of the

*Rationale:* According to different phases of a system (SHUTDOWN, IDLE…) the output pin must have a known state (LOW or HIGH)

output pin attached to a channel. This service shall take as a

**service for reading the value of the counter**

the counter.

purposes.

**value of the threshold of a channel**

rolls over.

⌋ (RS\_BRF\_01056,RS\_BRF\_01152, RS\_BRF\_01904)

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

⌋ (RS\_BRF\_01056, RS\_BRF\_01904)

*Supporting Material:*

14 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

**4.1.2.3.7 [SRS\_Ocu\_00012] The OCU driver shall provide a service to set the** 

*Description:* The OCU driver shall provide a service to preset the action that will be

Possible values of the pin action shall be

*Rationale:* The output pin of a channel must behave in accordance with the system

**4.1.2.3.8 [SRS\_Ocu\_00013] The OCU Driver shall allow configuring the same counter base and timing to be used by several channels**

*Description:* The OCU Driver shall allow configuring the same counter base and timing to

This will allow using several channels in a group.

OCU channels to group

*Rationale:* Allow synchronizing different actions which have the same reference. *Use Case:* Drive synchronously a pair of switches that are part of an H-bridge.

**4.1.2.3.9 [SRS\_Ocu\_00014] All units used within the API services of the OCU** 

*Description:* All units used within the API services of the OCU driver shall be of unit ticks. *Rationale:* Conversions between the physical units (of the threshold and counter) and ticks shall be part of the ECU Abstraction Layer.

The configuration shall provide the following parameters

OCU channel

needs.

⌋ (RS\_BRF\_01056,RS\_BRF\_01152,RS\_BRF\_01888)

*Use Case:* Generate pulses at the output pin of a channel.

**comparison match**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Supporting Material:*

⌋ (RS\_BRF\_01632, RS\_BRF\_01904)

⌋ (RS\_BRF\_02040, RS\_BRF\_01904)

**driver shall be of unit ticks**

⌈

⌈

⌈

**action that will be performed by the pin attached to a channel upon** 

performed by the pin attached to a channel upon compare match if

OCU\_HIGH, OCU\_LOW, OCU\_TOGGLE, OCU\_DISABLE.

be used by several channels, if this functionality is supported by hardware.

supported by HW. This service shall take as parameters:

Pin action upon comparison (if supported by HW).

15 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

<span id="page-14-0"></span>**4.1.2.4 Shutdown Operation**

None.

16 of 16 Document ID 614**:** AUTOSAR\_SRS\_OCUDriver - AUTOSAR confidential -

<span id="page-15-0"></span>**5 Related Documentation**

<span id="page-15-1"></span>**5.1 AUTOSAR deliverables**

AUTOSAR\_TR\_Glossary.pdf

**[3]** General Requirements on Basic Software AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

**[6]** Software Standardization Template

AUTOSAR\_BasicSoftwareModuleList.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[2]** Layered Software Architecture

**[4]** General Requirements on SPAL

**[5]** List of Basic software modules

**[1]** Glossary