**Document Title** Requirements on Firmware

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 20-11

2019-11-28 19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 944

Over-The-Air

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial reworks

• Initial release

1 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

• Restructuring of requirements chapters

• Refined Rollback procedure description

• Rework of update dependencies

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 How to read this document](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-20-0) 21

[6 References](#page-21-0) 22

[A Change history of AUTOSAR traceable items](#page-22-0) 23

[lease R24-11](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.1.1 Added Requirements in R24-11](#page-22-2) . . . . . . . . . . . . . . . . . 23 [A.1.2 Changed Requirements in R24-11](#page-22-3) . . . . . . . . . . . . . . . . 23 [A.1.3 Deleted Requirements in R24-11](#page-22-4) . . . . . . . . . . . . . . . . . 23

[lease R23-11](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.2.1 Added Requirements in R23-11](#page-22-6) . . . . . . . . . . . . . . . . . 23 [A.2.2 Changed Requirements in R23-11](#page-22-7) . . . . . . . . . . . . . . . . 23 [A.2.3 Deleted Requirements in R23-11](#page-22-8) . . . . . . . . . . . . . . . . . 23

[lease R22-11](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.3.1 Added Requirements in R22-11](#page-23-1) . . . . . . . . . . . . . . . . . 24 [A.3.2 Changed Requirements in R22-11](#page-23-2) . . . . . . . . . . . . . . . . 24 [A.3.3 Deleted Requirements in R22-11](#page-23-3) . . . . . . . . . . . . . . . . . 24

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-22-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-22-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-23-0)

3 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.1 Requirements on FOTA Target ECUs](#page-6-3) . . . . . . . . . . . . . . 7 [4.2.2 Requirements on FOTA Handler \(CDD\)](#page-9-0) . . . . . . . . . . . . . 10 [4.2.3 Memory Stack Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [4.2.4 Requirements on FOTA system](#page-17-0) . . . . . . . . . . . . . . . . . . 18 [4.3 Non-Functional Requirements \(Qualities\)](#page-19-0) . . . . . . . . . . . . . . . . . . 20

**Contents**

This document specifies requirements on the AUTOSAR FOTA (Firmware-Over-The-

The FOTA Master mentioned in this document is analogous to the UCM-Master, which

4 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

<span id="page-3-0"></span>**1 Scope of Document**

Air) Target module realized as CDDs.

is planned to be specified in upcoming AUTOSAR releases.

<span id="page-4-0"></span>**2 How to read this document**

document are to be interpreted as follows.

([\[1\]](#page-21-1)).

Traceability ([\[1\]](#page-21-1)).

force of these words.

the specification.

different course.

this label.

provides.)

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

5 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

FOTA (AUTOSAR) Firmware Over The Air

included in the AUTOSAR Glossary [\[3\]](#page-21-3).

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to [\[2\]](#page-21-2) that are not

**Table 3.1: Acronyms and Abbreviations**

6 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

<span id="page-6-0"></span>**4 Requirements Specification**

response to previously received request

based on request from FOTA Master

size of the used flash

<span id="page-6-1"></span>**4.1 Functional Overview**

**stallation** d

*Description:*

*Dependencies:*

*Use Case:*

<span id="page-6-2"></span>**4.2 Functional Requirements**

mode.

*Rationale:* Reduce the vehicle downtime caused by an update.

<span id="page-6-3"></span>**4.2.1 Requirements on FOTA Target ECUs**

ECU:

The following tasks of the entire FOTA procedure shall be allocated to the FOTA Target

• Buffering of received data chunks and appropriate packetizing of those to meet the requirements of the memory stack, especially with respect to minimum page

• Providing data chunks to memory stack and reporting the result of write access to diagnostic communication manager (Dcm), which finally provides a diagnsotic

• Realization of update interruption and resuming, i.e. finding the last possible point

• Triggering ECU-internal rollback mechanisms to recover ECU's previous image

**[RS\_FOTA\_CONSTR\_00001] capabilities of FOTA Target ECU for background in-**

FOTA Target ECU shall be capable to install, i.e. receive and store, a new SW image while the current image on the ECU is executed in its normal operating

Dependent on the image size, vehicle bus topology and other environmental factors, like ECU and system HW capabilities, the transfer of data from a FOTA Master ECU to FOTA Target ECUs as well as storage of those data in the FOTA

operational mode, i.e. while driving, will significantly reduce the time, where the

Target ECU can take a long time. Realizing these steps in the normal

vehicle is blocked or functions not available due to an ongoing update.

5

7 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

• Realization of FOTA related diagnostics communication services

to proceed with an update and, if possible, not to restart entirely.

• Guarding of the FOTA sequence, which is usually implementer specific

4

**[RS\_FOTA\_CONSTR\_00002] Capabilities of FOTA Target ECU for rollback** d

safe-state, e.g. standstill, engine off etc.

Master instance.

rollback need.

*end of the transfer.*

Note: for the activation of new image the vehicle shall be still put into a

FOTA Target ECUs shall be capable to internally recover the SW image, being active before last (FOTA) activation. This may happen on a trigger by the FOTA

In case of failed activation, the FOTA Target ECU can fall back to the previous state. It is more reliable in comparison to a re-installation trial by the FOTA Master ECU and also contributes to a reduced vehicle downtime in case of a

inconsistencies in the installed software, detection of integrity violation during activation etc., the FOTA Target ECU can be triggered by the FOTA Master to recover its previously installed image. In case the activation was successful on a particular FOTA Target ECU, but an incompatibility arises on the vehicle level,

In case the new image can not be properly activated, e.g. due to

a rollback of all affected FOTA Target ECUs may be required.

**[RS\_FOTA\_00003] Support of FOTA related diagnostic services in normal oper-**

*Use Case:* The FOTA Master ECU is able to establish an update related diagnostic

communication with FOTA Target ECU in normal operating mode.

8 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

FOTA Target ECU shall support diagnostic services dedicated for image updates in normal application mode. *This is mainly about securely accessing the ECU, erasing dedicated memory parts, requesting to start the installation of the new image, transfer of data and triggering the verification procedure at the*

In non FOTA capable ECUs, the update relevant diagnostic services are usually supported in reprogramming or bootmode only. As the installation on FOTA Target ECUs shall now happen during normal operating mode, e.g. driving, these services shall be supported in the normal operating mode too.

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**ating mode** d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

*Dependencies:*

c

**[RS\_FOTA\_00004] Impact of ongoing installation during normal operating mode**

*Description:* An ongoing installation shall not disturb or reduce the functional scope of the

*Use Case:* Functional safety aspects are not affected and will be fulfilled also in case of an

**[RS\_FOTA\_00005] Activation of new software in vehicle's safe-state only** d

*Use Case:* After successful installation and verification of the new software, this software is

FOTA Target ECU shall support mechanisms to resolve potential

5

9 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

incompatibilities between different software revisions and corresponding

In case of a FOTA update, configuration data (variant information, learnt values, offsets, etc.) is to be handled properly. In case configuration data shall be adapted after installation of a new software revision, the corresponding

mechanisms, either FOTA Target ECU internal or with involvement of the FOTA

activated in a vehicle safe-state only.

**[RS\_FOTA\_00006] Dependencies of software and configuration data** d

*Rationale:* Software and configuration data shall be in line to each other.

and vehicle as a system, shall be respected.

The support of background installation shall not lead to functional restrictions on a particular FOTA Target ECU or the entire vehicle, especially in terms of functional safety. In case a functional reduction due to an ongoing installation is necessary, the functional safety aspects of both, particular FOTA Target ECU

FOTA Target ECU shall accept activation of new software in vehicle safe-state only. *Note: The definiton of the "vehicle safe state" is up to the implementation, but needs to ensure that the functional safety requirements are still fulfilled.*

Activation of new software mostly includes an ECU reboot, which will affect the functional safety requirements and general availability of the addressed FOTA

respective FOTA Target ECU.

ongoing FOTA update procedure.

Target ECU.

configuration data.

Master ECU, are provided.

d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Use Case:*

c

*Dependencies:*

c

*Dependencies:* –

4

**[RS\_FOTA\_CONSTR\_00008] Reception of image data using diagnostic services**

corresponding UDS diagnostic communication in normal operating mode.

diagnostic services and the FOTA Handler module without causing functional

Since the FOTA Handler module will interface the memory stack as well as the DCM and potential application SW, it is realized as CDD in order to keep the

The FOTA Handler provides over-the-air update capability to an ECU according to FOTA requirements and mechanisms, as long as all mentioned memory

Reception and processing of software happens in the background via

*Description:* The FOTA image data is provided to the *FOTA Handler* by the DCM module

**[RS\_FOTA\_00007] Implementation of a FOTA Handler on FOTA Target ECUs** d

*Description:* The FOTA Handler is a SW implementation on FOTA Target ECUs, which shall

10 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

be realized as a complex device driver (CDD).

prerequisites can be fulfilled.

"layered-SW-architecuter" approach of AUTOSAR

*Rationale:* Avoid downtime of the vehicle due to ongoing installation by supporting

located in the *FOTA Target ECU*.

restrictions in FOTA Target ECU.

<span id="page-9-0"></span>**4.2.2 Requirements on FOTA Handler (CDD)**

*Supporting Material:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:*

c

d

c

**[RS\_FOTA\_00009] Data processing and forwarding to the memory stack on the**

writing the data to dedicated memory location.

FOTA Handler shall be able to receive software chunks of different length, process them internally and provide them to the memory stack, which is finally

The amount of received data can differ from the amount, that can be written directly into the memory, e.g. the received data doesn't fit to the page size requirements of the used flash driver instance. Note: It is assumed that the lower layers of the memory stack will handle the collection and/or segmentation

requirements such as page size and alignment. Hence, if these features are not supported by the memory stack, the FOTA Handler may take care of those.

Data transfer from the FOTA Master ECU to a FOTA Target ECU is processed using UDS as diagnostic protocol and different transport protocols, e.g. CanTp, FrTp, TCP/UDP, to disassemble the whole software image into several chunks. Since most transport protocols allow flexible payload length, the size of FOTA image chunks may vary, e.g. to accommodate with varying bus loads. FOTA

of the received FOTA data chunks in order to meet the memory HW

Handler is able to process data chunks of variable length.

**[RS\_FOTA\_00010] Abstraction of FOTA Target ECU internal memory layout** d

from the FOTA Master ECU.

data will be finally written.

layout of FOTA Target ECUs.

**[RS\_FOTA\_00030] Completeness of new software** d

*Description:* The FOTA Handler shall abstract the FOTA Target ECU internal memory layout

*Use Case:* Reduce the complexity of FOTA Master ECU by abstraction of internal memory

5

11 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

It shall be possible for the FOTA Master ECU to always operate on identical memory addresses or logically represented memory blocks, when installing a new software, regardless on which physical addresses in FOTA Target ECU

The FOTA Handler shall verify the completeness of received data as it was indicated by the FOTA Master ECU at the beginning of installation as prerequisite for activation. *Note: Verification features and techniques are implementation specific and are therefore not part ot this document.*

**FOTA Target ECU** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

*Description:*

c

c

*Dependencies:*

4

*Use Case:* The completeness of the newly installed SW is a major prerequisite in order to

indicate a successful installation procedure.

*Description:* The activation procedure shall only be triggered by FOTA Master ECU.

*note shall be treated as a hint rather than as a requirement.*

*Description:* The FOTA Target ECU shall be capable to trigger a rollback in case of errors during processing (e.g. verification or activation).

Target ECU will initiate a self triggered *Rollback* procedure.

12 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

must be in place.

**[RS\_FOTA\_00011] Activation of new software** d

different FOTA Target ECUs.

**[RS\_FOTA\_00013] FOTA Target ECU triggered Rollback** d

*FOTA Target ECU autonomously.*

In order to ensure that the newly installed SW image is complete, which is a major prerequisite for booting the SW, a mechanism to provide this feature

A Request from the FOTA Master ECU to activate new the software shall be accepted by the FOTA Target ECU under reasonable conditions only. *Note: according to the upcoming Cyber Security standard ISO-21434 the integrity and authenticity of the new software shall be ensured before activation. As definition of Cyber Security requirements is out of scope in this document this*

As several FOTA Target ECUs can be affected by a functionally distributed software update the installation will be finished at different times on particular FOTA Target ECUs. Hence, the request to activate the new software is orchestrated by the FOTA Master ECU for compatibility reasons between

In case of errors during the activation procedure, the FOTA Target ECU can trigger the Rollback procedure. *Note: The rollback itself is executed by the*

A new software was installed, but the FOTA Target ECU cannot be booted successfully. If all (implementation specific) conditions are met, the FOTA

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:*

c

*Dependencies:*

c

*Dependencies:*

**[RS\_FOTA\_00035] FOTA Target ECU shall provide a service to read the current**

*Description:* A diagnostic service to read the currently running SW version shall be in place.

SW versions within the FOTA Masters responsibility.

*Description:* The FOTA Target ECU shall provide current update progress status on request

*Rationale:* FOTA Handler specific diagnostic services to trace status information about the

**[RS\_FOTA\_00015] Diagnostic communication between FOTA Master ECU and**

*Description:* The FOTA related diagnostic communication protocol between FOTA Master ECU and FOTA Target ECUs shall be UDS as described in [\[4\]](#page-21-4).

*Use Case:* All information between FOTA Target and FOTA Master is exchanged according

13 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

to the UDS diagnostic protocol (see [\[4\]](#page-21-4) for details).

*Rationale:* Communication between FOTA Target and UCM Master

needs to be in place.

**[RS\_FOTA\_00014] Update progress status** d

from FOTA Master ECU.

current installation progress.

In order to enable the FOTA Master ECU the evaluation of the currently running SW versions of each FOTA Target ECU, an appropriate diagnostic service

For the purpose to coordinate dependencies and compatibilities between FOTA Target ECUs and possible rollbacks, the FOTA Master needs to know all active

The FOTA Master ECU may request the update progress status from a FOTA Target ECU to correspondingly adjust the set of FOTA related diagnostic services to successfully proceed with the update. The definition of the intermediate update progress states, e.g. memory erased, part of data received, as well as the status granularity can be project specific, but shall be aligned between FOTA Target ECUs and FOTA Master ECU specifications.

**SW version back** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

**FOTA Target ECUs** d

*Dependencies:*

*Supporting Material:*

c

c

c

*Dependencies:*

**[RS\_FOTA\_00032] Persist FOTA related data in the non-volatile memory** d

*NvM module [\[5\]](#page-21-5) and memory services [\[6\]](#page-21-6)*

installation phase of the same update sequence.

**[RS\_FOTA\_00016] Interruptions and resumption during installation** d

ignition off.

**[RS\_FOTA\_00017] Cancel and restart of installation** d

and execute the cancellation.

installation.

Master ECU.

*Description:* The FOTA Handler shall be able to resume an interrupted installation.

*Description:* The FOTA Handler shall support active cancellation and restart during

*Rationale:* There might be a need to actively cancel an ongoing installation by the FOTA

14 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

During the FOTA update procedure, process related (user) data shall be stored in the non-volatile memory (NvM) in order to exchange these information after an interruption with the FOTA Master ECU. *Note: For details about status and other FOTA Handler specific user data see the specification documents for the*

An interrupted FOTA installation, shall be capable for resumption. Resumption is initiated based on update progress status persisted during the previous

In order to increase update efficiency, an installation shall rather be resumed, than entirely restarted in case of installation interruptions, e.g. due to switching

An interrupted FOTA installation, regardless if preempted by a higher priority diagnostic job or interrupted by a system event (e.g. power loss, ignition off, etc.), is capable for resumption. Resumption is initiated based on update progress status, which has been achieved in the last valid installation step.

In case of necessity to cancel an ongoing installation and to potentially restart it, e.g. in case a newer update package is indicated to the FOTA Master ECU, while the previous one is still under installation, the FOTA Handler shall accept

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

c

c

*Dependencies:*

c

**[RS\_FOTA\_00018] Interaction with Crypto Services provided by AUTOSAR** d

*Note: The term memory stack shall substitute the memory driver (FlashDriver) and memory management modules (e.g. Fee) regardless if they are realized as internal or external driver, since no decisions on architectural solutions have been made yet.*

*Description:* The memory stack shall provide interfaces to be used by the FOTA Handler module to program the new image data to the flash memory.

*Use Case:* In order to finally write the received data from the FOTA image chunk to the

**[RS\_FOTA\_00022] Memory stack shall handle the targeted types of a flash de-**

*Description:* The memory stack shall handle the different types of flash devices used in a

5

15 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

Transfer of FOTA chunk data from the FOTA Handler module to the memory stack. *The definition of the interfaces to the memory stack are not yet specified*

*are therefore not part of this document.*

Manager (CSM) APIs.

**[RS\_FOTA\_00033] Provide interfaces to the memory stack** d

*and therefore not listed in this document.*

low-level memory stack (flash procedure).

*Rationale:* Ensure standardized access to different types of flash devices.

FOTA procedure.

The FOTA Handler shall be able to access Crypto Services using the interfaces as defined by AUTOSAR. *Note: The use of Crypto Services is optional wihtin the FOTA process. Features and mechanisms are implementaton speicific and*

As integrity and authenticity of new contents (software, data) on FOTA Target ECUs is ensured, the FOTA Handler is able to use the defined Crypto Service

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**vice(s)** d

c

*Dependencies:*

c

*Rationale:* Secure FOTA updates.

<span id="page-14-0"></span>**4.2.3 Memory Stack Requirements**

4

**[RS\_FOTA\_00034] Memory stack shall be able to handle program flash device(s)**

*Rationale:* The memory stack must write (flash) new program data into the expected

*Use Case:* In order to realize the FOTA procedure, the program flash sections must be accessible by the related driver for writing (and reading).

**[RS\_FOTA\_00023] Memory stack shall provide a queuing mechanism** d

be queued and processed as soon as possible.

*Description:* In order to accept jobs from multiple users, the memory stack shall provide a

**[RS\_FOTA\_00024] Memory stack shall process multiple requests in parallel** d

memory stack shall process multiple requests in parallel.

5

16 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

The memory stack and FOTA want to read and write data at the same time. No requests are rejected in case the addressed flash driver is already busy, but will

The memory stack shall handle several Flash devices. Those devices may or may not be accessed in parallel. Depending on the managed devices the

*Description:* The memory stack shall be able handle the program flash.

program flash sections.

queuing mechanism. *Rationale:* Queue user requests to the memory stack.

*Rationale:* Process multiple requests in parallel.

instance is irrelevant for the implementer, since he uses a standardized API.

*Use Case:* The type, location and HW specific features of each physical flash driver

*Dependencies:*

*Dependencies:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:*

c

*Supporting Material:*

*Supporting Material:*

c

d

c

4

available, instead of processing them subsequently.

**[RS\_FOTA\_00025] Memory stack shall prioritize accesses to flash devices** d

*Description:* In order to keep all non-FOTA related services and applications available, all

incoming memory requests shall be prioritized.

**[RS\_FOTA\_00026] Memory stack shall be able to preempt active jobs** d

*Rationale:* Prioritization of concurrent memory accesses.

the user.

*Rationale:* Prioritization of concurrent memory accesses.

for the job(s) to finish.

Program and data flash work independently but may be handled by one single memory driver. The driver forwards one request to each of the devices, if

FOTA and system or application related requests are received at the same time (logically). The memory stack applies the lowest processing priority to the FOTA request and system or application related requests are always executed first.

The memory stack shall preempt an ongoing job, if a higher priority job was requested. The preempted job shall be resumed as soon as the interrupting, higher priority jobs were processed. The preemption shall not be recognized by

Assuming FOTA writes multiple data chunks, the write job may be preempted, if a memory stack job requests immediate action. After the memory stack job was processed, the processing of the FOTA jobs is resumed. During the

preemption time, the FOTA job(s) remain as pending and the FOTA Target waits

17 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

*Use Case:*

*Supporting Material:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

c

c

c

**[RS\_FOTA\_00027] Memory stack shall provide an interface to access hardware**

*Description:* Memory stack shall provide an interface to access hardware specific

*Rationale:* Program flash can behave different to data flash, provide other information,

**[RS\_FOTA\_00028] Memory stack for program flash shall handle all program flash**

*Description:* The memory stack shall abstract all differences between data and program

*Rationale:* Program flash can behave different to the data flash. The memory driver shall

**[RS\_FOTA\_00012] Rollback to previous software triggered by FOTA Master ECU**

5

18 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

on behalf of the FOTA master instance.

In FOTA use case, for example the active partition or other hardware specific information may be important for the FOTA Target or even the master. Since this information depend on the used hardware, an overall interface is specified

provide enough information to handle/validate the program flash related errors.

Because of hardware restriction the program flash might provide other/ more information about failures/ states than the data flash. To be able to react to these failures/ states they are propagated to the upper layer, e.g. the FOTA

The FOTA Handler module shall be able to initiate and manage the restore of the previously active software in case of errors during the activation procedure

**specific information** d

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

c

d

*Description:*

c

information.

other restrictions.

and implemented.

**related differences to the data flash** d

flash.

Handler.

<span id="page-17-0"></span>**4.2.4 Requirements on FOTA system**

4

*Description:* The FOTA Target ECU shall be able to execute a rollback instruction received

*Use Case:* An update campaign is executed but causes errors on several affected ECUs,

**[RS\_FOTA\_00029] Only one specific SW image shall be provided to the FOTA**

*Description:* Independent of the used HW and memory layout, only one generic image shall

*Use Case:* Since complete SW images can be quite big, it shall be avoided to provide one

19 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

Regardless if running on HW with fixed or flexible runtime address mapping, only one specific image will be provided to the FOTA Target ECU. Offsets and

recalculations are implementation specific but must be considered.

distinct image per memory partition, which may save a lot of space.

which requires a rollback of all those ECUs.

be provided to the FOTA Target ECU.

The *FOTA Target ECU* self triggered rollback provides more reliability and downtime reduction. As multiple FOTA Target ECUs can be requested to execute a rollback at once, it reduces the overall vehicle downtime due to rollback parallelization. *Note: The realization of the final rollback procedure within a FOTA Target ECU is project specific and therefore implementation*

In case of an error during or after activation of the new software, there are reliable measures in place to prevent bricked ECUs caused by those failed

In case of errors during the update of one or more ECUs within one update campaign, a central instance needs to trigger a rollback of the whole update

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**Target ECU.** d

*Rationale:*

*Supporting Material:*

c

*Dependencies:*

c

*Dependencies:*

c

*Dependencies:*

*specific.*

update.

**[RS\_FOTA\_00031] FOTA Master ECU triggered Rollback** d

campaign on all affected ECUs.

from FOTA Master ECU.

<span id="page-19-0"></span>**4.3 Non-Functional Requirements (Qualities)**

20 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

No content.

<span id="page-20-0"></span>**5 Requirements Tracing**

21 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

Not applicable.

<span id="page-21-0"></span>**6 References**

<span id="page-21-3"></span>[3] Glossary

<span id="page-21-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-21-4"></span>[4] Specification of Diagnostic Communication Manager

AUTOSAR\_CP\_SWS\_DiagnosticCommunicationManager

22 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

AUTOSAR\_CP\_EXP\_FirmwareOverTheAir

AUTOSAR\_CP\_EXP\_NVDataHandling

AUTOSAR\_CP\_RS\_MemoryServices

<span id="page-21-6"></span>[6] Requirements on Memory Services

<span id="page-21-2"></span>[2] Explanation of Firmware Over-The-Air

AUTOSAR\_FO\_TR\_Glossary

<span id="page-21-5"></span>[5] NV Data Handling Guideline

<span id="page-22-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-22-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-22-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-22-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-22-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-22-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-22-8"></span>**A.2.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-22-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-22-5"></span>**A.2 Traceable item history of this document according to**

23 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

<span id="page-23-0"></span>**A.3 Traceable item history of this document according to**

24 of 24 Document ID 944: AUTOSAR\_CP\_RS\_FirmwareOverTheAir

**AUTOSAR Release R22-11**

<span id="page-23-1"></span>**A.3.1 Added Requirements in R22-11**

<span id="page-23-2"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-23-3"></span>**A.3.3 Deleted Requirements in R22-11**

none

none

none