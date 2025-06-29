**Document Title** Requirements on Safe Hardware

**Document Change History**

1 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1087

Acceleration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-11-0) 12

[6 References](#page-12-0) 13

[A Appendix](#page-13-0) 14

[B Change history of AUTOSAR traceable items](#page-14-0) 15

3 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

[R24-11](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [B.1.1 Added Requirements in R24-11](#page-14-2) . . . . . . . . . . . . . . . . . 15 [B.1.2 Changed Requirements in R24-11](#page-14-3) . . . . . . . . . . . . . . . . 15 [B.1.3 Deleted Requirements in R24-11](#page-14-4) . . . . . . . . . . . . . . . . . 15

[B.1 Change History of this document according to AUTOSAR Release](#page-14-1)

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.3 Non-Functional Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Requirements Guidelines](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

This document specifies requirements on the functional cluster Safe Hardware Acceleration of the AUTOSAR Adaptive Platform. The motivation is to provide a standardized and portable way to utilize hardware acceleration for safe and efficient computations.

4 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

<span id="page-3-0"></span>**1 Scope of Document**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The requirements for the functional cluster Safe Hadware Acceleration should consider

5 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

<span id="page-4-0"></span>**2 Conventions to be used**

<span id="page-4-1"></span>**2.1 Requirements Guidelines**

AUTOSAR Safety Requirements [\[2\]](#page-12-2). Currently there are no other guidelines.

([\[1\]](#page-12-1)).

Traceability ([\[1\]](#page-12-1)).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

**Term: Description:**

DSP Digital signal processor. FPGA Field programmable gate array. GPU Graphics processing unit. HPC High performance computing. HWA Hardware Accelerator.

document that are not included in the AUTOSAR TR Glossary [\[3\]](#page-12-3).

occurr.

The glossary below includes acronyms, abbreviations and terms relevant to the current

SHWA Safe Hardware Acceleration functional cluster in AUTOSAR Adaptive platform. **Table 3.1: Acronyms and abbreviations used in the scope of this Document**

Asynchronous error The error happens independently of user program like an error in hardware. This

Hardware Accelerator A computer hardware designed to perform specific functions more efficiently

Host device A device that is charged with controlling other devices. It is able to run code that

Synchronous error The error which happens when a problem is while processing the user program.

**Table 3.2: Terms used in the scope of this document**

6 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

heterogeneous systems.

type of error should be caught and handled by specific error handler when they

when compared to software running on a general-purpose central processing

can offload some of the processing to a dedicated hardware unit(hardware accelerator). Usually it is a general-purpose central processing unit (CPU) in

Synchronous errors are categorized as programming errors and access errors.

unit (CPU). Examples of such devices are GPU, FPGA, DSP etc.

This type of error should be handled in place where they occurred.

<span id="page-6-0"></span>**4 Requirements Specification**

<span id="page-6-1"></span>**4.1 Functional Overview**

<span id="page-6-2"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00002](#page-11-1)

–

*Status:* DRAFT

*Dependencies:* – *Use Case:* –

*Supporting Material:*

d

c

be referenced as SHWA in the remainder of this document.

ering safety rules and restrictions of the Adaptive Platform.

• Monitoring hardware accelerators working states.

on Hardware accelerator.

accelerator to improve efficiency.

lel(simultaneous multi-core computation on the HWA)

• Error detection and correction of the tasks executed on the HWA.

<span id="page-6-3"></span>**[RS\_SHWA\_00001] SHWA Operations Execution on Hardware Accelerator**

*Description:* SHWA shall support execution of operations needed for Adaptive Application

7 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

*Rationale:* Adaptive Application needs to perform dedicated operations on hardware

This chapter describes all requirements driving the work to define the functional cluster Safe Hardware Acceleration. The functional cluster Safe Hardware Acceleration will

The AUTOSAR Adaptive Platform SHWA provides APIs for Adaptive Applications and other functional clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform SHWA is responsible for the aspects related to parallel computations consid-

• Making heavy computations efficient by performing computations in paral-

<span id="page-7-0"></span>**[RS\_SHWA\_00002] SHWA Data Exchange with Hardware Accelerators**

*Description:* SHWA shall support mechanisms of data exchange between Adaptive

*Description:* SHWA shall support mechanisms of configuration of Hardware accelerator

<span id="page-7-2"></span>**[RS\_SHWA\_00004] Hardware Accelerator Runtime State Monitoring**

*Description:* SHWA shall support mechanisms to monitor the state of the Hardware

*Rationale:* Adaptive Application needs to make a decision if it's safe to execute planned

8 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

<span id="page-7-1"></span>**[RS\_SHWA\_00003] SHWA Hardware Resources Restrictions**

resources allowed for use.

accelerator in runtime.

operations.

–

application and Hardware accelerator within the same ECU.

*Status:* DRAFT

*Rationale:* – *Dependencies:* – *Use Case:* –

–

–

*Supporting Material:*

*Status:* DRAFT

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Status:* DRAFT

*Dependencies:* – *Use Case:* –

*Supporting Material:*

d

c

d

c

d

c

<span id="page-8-0"></span>**[RS\_SHWA\_00005] Timer-based Blocking Operations Cancellation Mechanism**

*Description:* SHWA shall support mechanisms for selecting Hardware accelerator type on

*Rationale:* Application needs to use the most appropriate Hardware accelerator type for

SHWA shall provide error handling mechanisms for **synchronous errors**. (See chapter 3.Acronyms and abbreviations, Table 3.2: Terms used in the scope of

The error which can occur immediately after function call, getting specific error code. The error occurs in the same thread where function was invoked and has

9 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

*Use Case:* Adaptive Application wants to execute its specific operations on FPGA.

<span id="page-8-2"></span>**[RS\_SHWA\_00007] Synchronous Errors Handling Mechanism**

to be handled in the same thread.

*Description:* SHWA shall provide timing control of blocking mechanisms.

undetermined period of time.

<span id="page-8-1"></span>**[RS\_SHWA\_00006] Hardware Accelerator Type Selection**

the Host machine.

the intended task.

this document).

–

*Rationale:* Disallow suspend of Adaptive Application process or its threads for

*Status:* DRAFT

*Dependencies:* – *Use Case:* –

–

–

*Supporting Material:*

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*Status:* DRAFT

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

d

c

d

c

d

c

SHWA shall provide error handling mechanisms for **asynchronous errors**. (See chapter 3.Acronyms and abbreviations, Table 3.2: Terms used in the

The error which can occur at any moment of time, independently of previous function calls time. This type of error occurs in the other threads. Therefore,

<span id="page-9-0"></span>**[RS\_SHWA\_00008] Asynchronous Error Handling Mechanism**

should be caught and handled in any thread.

*Description:* If the operation sent to the Hardware Accelerator fails, then SHWA shall be able

*Rationale:* Adaptive Application needs to be confident that its state will not be altered in

case of operation fail on Hardware accelerator.

*Description:* SHWA shall provide mechanisms to release allocated resources on the

*Rationale:* Adaptive Application offloads Hardware accelerator and other allocated resources like RAM when they are not needed anymore.

10 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

<span id="page-9-2"></span>**[RS\_SHWA\_00010] Allocated Resources Explicit Clean Up**

Hardware Accelerator.

to restore the application data to its state prior to the execution attempt.

scope of this document).

<span id="page-9-1"></span>**[RS\_SHWA\_00009] Safe State Recovery Mechanism**

*Status:* DRAFT

*Description:*

*Rationale:*

*Supporting Material:*

*Status:* DRAFT

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Status:* DRAFT

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

–

–

d

c

d

c

d

c

<span id="page-10-0"></span>**4.3 Non-Functional Requirements**

The SHWA currently does not have any non-functional requirements.

11 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

The following table references the features specified in [\[4\]](#page-12-4) and links to the fulfillments

**Table 5.1: Requirements Tracing**

12 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

[\[RS\\_SHWA\\_00001\]](#page-6-3)

<span id="page-11-0"></span>**5 Requirements Tracing**

<span id="page-11-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

**Requirement Description Satisfied by**

platform for high performance computing platforms

of these.

<span id="page-12-0"></span>**6 References**

Platform

<span id="page-12-4"></span>[4] Main Requirements

<span id="page-12-3"></span>[3] Glossary

<span id="page-12-1"></span>[1] Standardization Template

AUTOSAR\_FO\_RS\_Safety

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-12-2"></span>[2] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

13 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

14 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration

<span id="page-13-0"></span>**A Appendix**

There is no content.

<span id="page-14-0"></span>**B Change history of AUTOSAR traceable items**

[\[RS\\_SHWA\\_00001\]](#page-6-3) SHWA Operations Execution on Hardware Accelerator [\[RS\\_SHWA\\_00002\]](#page-7-0) SHWA Data Exchange with Hardware Accelerators

[\[RS\\_SHWA\\_00005\]](#page-8-0) Timer-based Blocking Operations Cancellation Mechanism

[\[RS\\_SHWA\\_00003\]](#page-7-1) SHWA Hardware Resources Restrictions

[\[RS\\_SHWA\\_00006\]](#page-8-1) Hardware Accelerator Type Selection [\[RS\\_SHWA\\_00007\]](#page-8-2) Synchronous Errors Handling Mechanism [\[RS\\_SHWA\\_00008\]](#page-9-0) Asynchronous Error Handling Mechanism

[\[RS\\_SHWA\\_00009\]](#page-9-1) Safe State Recovery Mechanism

<span id="page-14-3"></span>**B.1.2 Changed Requirements in R24-11**

<span id="page-14-4"></span>**B.1.3 Deleted Requirements in R24-11**

none

none

[\[RS\\_SHWA\\_00010\]](#page-9-2) Allocated Resources Explicit Clean Up

[\[RS\\_SHWA\\_00004\]](#page-7-2) Hardware Accelerator Runtime State Monitoring

**lease R24-11**

**Number Heading**

<span id="page-14-2"></span>**B.1.1 Added Requirements in R24-11**

<span id="page-14-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

**Table B.1: Added Requirements in R24-11**

15 of 15 Document ID 1087: AUTOSAR\_AP\_RS\_SafeHardwareAcceleration