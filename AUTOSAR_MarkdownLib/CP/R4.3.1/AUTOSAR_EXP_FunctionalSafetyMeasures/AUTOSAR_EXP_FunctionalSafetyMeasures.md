Measures in AUTOSAR

document

RAM Test.

Initial Release

33"

**Document Title** Overview of Functional Safety

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release

Management

**Document Identification No** 664 **Document Classification** Auxiliary

**Document Status** Final

**Part of Standard Release** 4.3.0

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

1 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

 New Chapter: "Use of AUTOSAR features for functional safety" is

Minor corrections / clarifications /

Minor corrections / clarifications /

New Chapter: "Hardware

editorial changes.

based on Chapters 4.2 and 4.3 from

"TR\_SafetyConceptStatusReport\_2

editorial changes; For details please refer to the ChangeDocumentation.

Diagnostics" covers Core Test and

This specification and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed

The material contained in this specification is protected by copyright and other types of Intellectual Property Rights. The commercial exploitation of the material contained

This specification may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the specification may be utilized or reproduced, in any form or by any means, without

The AUTOSAR specifications have been developed for automotive applications only.

AUTOSAR specifications may contain exemplary items (exemplary reference models, "use cases", and/or references to exemplary technical solutions, devices,

Any such exemplary items are contained in the specifications for illustration purposes only, and they themselves are not part of the AUTOSAR Standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items are licensed under the

They have neither been developed, nor tested for non-automotive applications.

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

in this specification requires a license to such Intellectual Property Rights.

to it shall not be liable for any use of the specification.

same rules as applicable to the AUTOSAR Standard.

permission in writing from the publisher.

**Disclaimer**

**Advice for users**

processes or software).

2 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

bases [.....................................................................................](#page-60-2) 61

[asynchronous processing units..............................................](#page-67-0) 68

[applications............................................................................](#page-70-0) 71

2.4.5 [References to AUTOSAR Documents](#page-52-0) .................................................... 53 2.4.6 References to ISO26262 [........................................................................](#page-54-0) 55 3 [Functional Safety Measures.............................................................................](#page-55-0) 56 3.1 [Functional Safety Measures of AUTOSAR.................................................](#page-55-1) 56 3.2 Traceability [.................................................................................................](#page-56-0) 57 3.3 [Development Measures and the Evolution of the Standard........................](#page-56-1) 57 3.4 [Functional Safety Measures not delivered by AUTOSAR...........................](#page-58-0) 59 3.5 [Safety related Extensions of Methodology and Templates.........................](#page-59-0) 60 3.6 [Safety Use Case.........................................................................................](#page-59-1) 60 3.7 [Use of AUTOSAR features for functional safety.........................................](#page-60-0) 61 3.7.1 [Timing Related Features.........................................................................](#page-60-1) 61 3.7.1.1 [Features related to the provision of synchronized time](#page-60-2) 

3.7.1.2 [Features related to synchronization of processing of](#page-67-0) 

3.7.1.3 [Features to allow time deterministic implementation of](#page-70-0) 

3.7.2 [E-Gas Monitoring Related Features........................................................](#page-78-0) 79 4 Hardware Diagnostics [......................................................................................](#page-85-0) 86 4.1 [Core Test....................................................................................................](#page-85-1) 86 4.1.1 Fault Models [...........................................................................................](#page-85-2) 86 4.1.2 [Description..............................................................................................](#page-86-0) 87 4.1.3 [Detection and Reaction...........................................................................](#page-86-1) 87

4.1.5 [References to AUTOSAR Documents](#page-87-0) .................................................... 88 4.1.6 References to ISO26262 [........................................................................](#page-90-0) 91 4.2 RAM Test [...................................................................................................](#page-90-1) 91 4.2.1 Fault Models [...........................................................................................](#page-90-2) 91 4.2.2 [Description..............................................................................................](#page-91-0) 92 4.2.3 [Detection and Reaction...........................................................................](#page-91-1) 92

4.2.5 [References to AUTOSAR Documents](#page-92-0) .................................................... 93 4.2.6 References to ISO26262 [........................................................................](#page-93-0) 94 5 Appendix [..........................................................................................................](#page-94-0) 95 5.1 Acronyms and abbreviations [......................................................................](#page-94-1) 95 5.2 [Related Documents....................................................................................](#page-95-0) 96

4.1.4 [Limitations87](#page-86-2)

4.2.4 [Limitations92](#page-91-2)

3.7.1.4 [Features related to protection against timing violation...........](#page-75-0) 76

4 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Functional safety is a system characteristic which is taken into account from the beginning, as it may influence system design decisions. Therefore AUTOSAR

Aspects such as complexity of the system design can be relevant for the

Software is one parameter that can influence complexity on system level. New techniques and concepts for software development can be used in order to minimize

AUTOSAR supports the development of safety-related systems by offering safety measures and mechanisms. However AUTOSAR is not a complete safe solution.

The use of AUTOSAR does not imply ISO26262 compliance. It is still possible to

This explanatory document represents the functional safety measures and mechanisms of the latest release of AUTOSAR. Some of the described mechanisms and measures may be implemented differently or may not be available in previous releases. The user of this document shall always consult the applicable referenced

Functional Safety Mechanisms: This chapter contains AUTOSAR functional safety

<span id="page-4-1"></span>build unsafe systems using the AUTOSAR safety measures and mechanisms.

The content of this document is structured into separate chapters as follows:

mechanisms related to freedom from interference between AUTOSAR SW-Cs.

Software development and deployment.

End-2-End Library and Extensions.

of safety-relevant systems. The following items are covered:

Functional Safety Measures not delivered by AUTOSAR.

the guided tour example Front Light Management.

Measures and the Evolution of the Standard.

Memory: Partitioning mechanisms of AUTOSAR with the context of Application

 Timing: Temporal Program Flow Monitoring mechanisms using the Watchdog Manager and Timing Protection mechanisms using the Operating System. Execution: Logical Supervision mechanisms using the Watchdog Manager.

Exchange of Information: Communication fault detection mechanisms using the

Functional Safety Measures: This chapter contains topics related to the development

Functional Safety Measures of AUTOSAR, such as Traceability, Development

specifications include requirements related to functional safety.

complexity and therefore can ease the achievement of functional safety.

achievement of functional safety in the automotive field.

<span id="page-4-0"></span>**1 Introduction**

**1.1 Disclaimer**

<span id="page-4-2"></span>documents.

**1.2 Scope**

5 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Safety Use Case: An exemplary safety related system using AUTOSAR based on

 Safety Extensions: How safety requirements can be expressed within the AUTOSAR models and documents by means of the AUTOSAR meta-model.

Hardware Diagnostics: This chapter contains topics related to the premise, that the provided functionality of the microcontroller can be trusted. The following items are

Information about AUTOSAR functional safety mechanisms and measures is currently distributed throughout the referenced documentation. Unless one knows how functional safety mechanisms are supported and where the necessary information is specifically located, it is difficult to evaluate how a safety-relevant

This explanatory document summarizes the key points related to functional safety in AUTOSAR and explains how the functional safety mechanisms and measures can

Note: This document supersedes the AUTOSAR document "Technical Safety

This document gives an overview of the functional safety measures and mechanisms of AUTOSAR and their implementation to those involved in the development of safety-relevant (ECU) systems. Therefore this document is intended for the users of

system can be implemented using AUTOSAR efficiently.

AUTOSAR, including people involved in safety analysis.

covered:

be used.

<span id="page-5-1"></span>Concept Status Report", ID: 233.

**1.4 Intended Audience**

 Core Test. RAM Test.

<span id="page-5-0"></span>**1.3 Purpose**

6 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

, if the embedded software consists of software components

is given. Those mechanisms assist with the prevention,

standard provides examples for faults, which cause

Modern ECUs contain highly modular embedded software, which can consist of both non-safety-related and safety-related software components, which perform functions

with different ASIL ratings, then either the entire software must be developed according to the highest ASIL, or freedom from interference shall be ensured for software components with a higher ASIL rating from elements with a lower ASIL

During the course of the following chapter, an overview of AUTOSAR functional

detection and mitigation of hardware and software faults to ensure freedom from

Note: AUTOSAR functional safety mechanisms are used to support the development of safety-related systems. Therefore, functional safety mechanisms (software and

hardware) are safety-related and must be developed and integrated accordingly.

interference between software components. The faults are grouped as follows:

<span id="page-6-0"></span>**2 Functional Safety Mechanisms**

with different ASIL ratings. According to ISO 26262<sup>1</sup>

Furthermore, the ISO 26262<sup>2</sup>

Exchange of Information

interference between software components.

 Memory Timing Execution

safety mechanisms<sup>3</sup>

rating.

 1

2

3

these terms.

[ISO 26262-6 7.4.10]

7 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

In the context of this document, functional safety mechanisms are a concrete product part, such as memory protection. They are considered as specialization of functional safety measures, which also include process steps, like a review. This definition is in line with the definition given in ISO 26262 for

[ISO 26262-6, Annex D] Freedom from interference between software elements.

, the following memory-related effects of faults can be

A modular implementation of embedded systems that consists of both safety-related software components of different ASILs or of safety-related and non-safety-related software components is facilitated by AUTOSAR features that support freedom from

Software Components which are developed according to a low ASIL rating may interfere by wrongfully accessing memory regions of software components with a higher ASIL rating. An execution of software components in separate memory regions or memory partitions supports the prevention of such memory access

The features described in this chapter are part of the OS and the RTE functionality, which are required to enable groups of SW-Cs to run in separate memory partitions,

in order to provide freedom from interference between software components.

Read or write access to memory allocated to another software element.

The functional safety mechanism Memory Partitioning provides protection by means of restricting access to memory and memory-mapped hardware. Memory partitioning means that OS-Applications reside in different memory areas (partitions) that are protected from each other. In particular, code executing in one partition cannot modify memory of a different partition. Moreover, memory partitioning enables to protect read-only memory segments (e.g. code execution), as well as to protect

The memory partitioning and user/supervisor-modes related features address the following goal: Supporting freedom from interference between software components by means of memory partitioning (e.g. memory-related faults in SW-Cs do not propagate to other software modules and SW-Cs executed in user-mode have

considered as a cause for interference between software components:

restricted access to CPU instructions like e.g. reconfiguration).

<span id="page-7-0"></span>**2.1 Memory Partitioning**

<span id="page-7-1"></span>**2.1.1 Fault Models**

According to ISO 26262<sup>4</sup>

memory-mapped hardware.

[ISO 26262-6, Annex D] D.2.3 Memory

 4 Corruption of content.

interference between such software components.

violations. Please see section [2.1.2.6](#page-15-0) for further details.

8 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Memory Partitioning is an extension of the RTE and the OS, which is described in the AUTOSAR Specification as "One Partition will be implemented using one OS-

During the course of this chapter, this extension will be described as the relationship of Runnables, Tasks, Software Components and OS-Applications in the context of

In the AUTOSAR Architecture, Application Software is located above the RTE and consists of interconnected AUTOSAR Software Components, which atomically

**Figure 1: Application Software**

AUTOSAR Software Components are hardware-independent, so they can be integrated onto any available ECU Hardware. To facilitate the inter- and intra-ECU information exchange, AUTOSAR Software Components communicate exclusively

AUTOSAR Software Components contain a number of Functions and Variables, which provide the internal functionality. The internal structure of an AUTOSAR Software Component, its Variables and Function Calls, is hidden from the public view via the header files. Only the external RTE calls are presented at the public interface.

encapsulate parts of the Application Software functionality.

and "SW-Cs grouped in separate user-mode memory partitions"<sup>6</sup>

<span id="page-8-0"></span>**2.1.2 Description**

<span id="page-8-1"></span>the AUTOSAR Methodology.

**2.1.2.1 Application Software**

Application"<sup>5</sup>

over the RTE.

 5

9 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Specification of ECU Configuration, V3.5.0, R4.1 Rev 3, Page 154, ECUC\_EcuC\_00005

<sup>6</sup> Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2, Chapter 4.11 Safety

AUTOSAR CP Release 4.3.0

.

10 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Layered Software Architecture, V3.4.0, R4.1 Rev 3, Page 105

<span id="page-9-0"></span>**Figure 3: AUTOSAR Layered Software Architecture - Mapping of Runnables<sup>7</sup>**

**Figure 2: Software Components** AUTOSAR Software Components also contain functions, which must be invoked at

Runnables cannot be executed by themselves; they must be assigned to executable entities of the operating system. Such an assignment can be performed by inserting

Runnables are then executed cyclically and/or event-driven in the context of their caller OS-Task. The assignment of Runnables to Tasks is performed according to

runtime. Those C-functions are referred to as Runnables in AUTOSAR.

function calls of Runnables into OS-Task bodies.

[Figure 3](#page-9-0) and [Figure 4.](#page-10-1)

 7

[Figure 4](#page-10-1) presents an interpretation of the relations from [Figure 3.](#page-9-0) Runnables from AUTOSAR Software Components are assigned to OS-Tasks according to this

<span id="page-10-1"></span>**Figure 4: Mapping of Software Components to OS-Applications** AUTOSAR OS-Applications are collections of Operating System objects such as Tasks, ISRs, Schedule Tables, Counters and Alarms that form a cohesive functional unit. All objects which belong to the same OS-Application have access to each other.

The Operating System objects within an OS-Application may belong to different AUTOSAR Software Components. The RTE implements a memory area which is accessible by all members of the OS-Application without restrictions to facilitate

1. "Trusted OS-Applications are allowed to run with monitoring or protection features disabled at runtime. They may have unrestricted access to memory and the Operating System module's API. Trusted OS-Applications need not have their timing behavior enforced at runtime. They are allowed to run in privileged mode

2. "Non-Trusted OS-Applications are not allowed to run with monitoring or protection features disabled at runtime. They have restricted access to memory, restricted access to the Operating System module's API and have their timing behaviour enforced at runtime. They are not allowed to run in privileged mode when

8

Specification of Operating System, V5.3.0 R4.1 Rev 3, Chapter 7.6.1

communication between the SW-Cs efficiently.

There are two classes of OS-Applications:

when supported by the processor."

supported by the processor."

 8

<span id="page-10-0"></span>**2.1.2.2 OS Applications**

diagram.

11 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

According to [Figure 4](#page-10-1) and [Figure 3,](#page-9-0) an OS-Application can contain multiple AUTOSAR Software Components and associated Runnables. Runnables are only allowed to directly access variables and to perform function calls within their

Internal Function Calls and Variables of a Software Component are not publically known by other Software Components, as their definitions are not presented by the

Therefore, a direct communication via variables and the execution of Code of other

In [Figure 5,](#page-11-1) this is illustrated by the example of code-sharing, which is only allowed within the Software Component and not between Software Components of one OS-Application. Communication with other Software Components shall be performed via

<span id="page-11-1"></span>**Figure 5: Code-Sharing within an OS-Application**

the RTE. Runnable 4 may not execute functions belonging to SW-C 2.2.

<span id="page-11-0"></span>**2.1.2.3 Communication and Code Sharing**

respective Software Component.

header files of the external interface.

Software Components is not intended.

12 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<span id="page-12-0"></span>**2.1.2.4 Memory Partitioning within Application Software**

.

requirements of ISO 26262<sup>9</sup>

OS specification are presented in [Table 1.](#page-12-1)

*Applications.*

*trusted OS-Applications.*

*non-trusted OS-Applications.*

*Req. ID Requirement Text*

*[SWS\_Os\_ 00207]*

*[SWS\_Os\_ 00355]*

*[SWS\_Os\_ 00356]*

Application.

 9 9

[ISO 26262-6 7.4.10]

<sup>10</sup> Specification of Operating System, V5.3.0 R4.1 Rev 3

Application Software in an AUTOSAR ECU can consist of safety-related and nonsafety-related Software Components. Freedom from interference between Software Components with different ASIL ratings shall be ensured according to the

The AUTOSAR Operating System provides freedom from interference for memoryrelated faults by placing OS-Applications into separate memory regions. This mechanism is called Memory Partitioning. OS-Applications are protected from each other, as code executing in the Memory Partition of one OS-Application cannot modify other memory regions. The corresponding requirements from the AUTOSAR

> *The Operating System module shall prevent write access to the OS-Application's private data sections from other non-trusted OS-*

> *The Operating System module shall prevent write access to all private stacks of Tasks/Category 2 ISRs of an OS-Application from other non-*

> *The Operating System module shall prevent write access to all private data sections of a Task/Category 2 ISR of an OS-Application from other*

**Table 1: AUTOSAR OS - Memory Partitioning for OS-Applications**

<span id="page-12-1"></span>Application Software can consist of Software Components with different ASIL ratings. However, Software Components with different ASIL ratings should not be assigned to the same OS-Application. Memory Partitioning does not provide freedom from interference between Software Components which are assigned to the same OS-Application. The Operating System only prevents other OS-Applications from performing improper accesses. A faulty Software Component would not be prevented from modifying memory areas of other Software Components within the same OS-

Note: Please consult the subsequent section for details on Task-level partitioning.

13 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

**10**

<span id="page-13-0"></span>**2.1.2.5 Memory Partitioning within Software Components**

following:

Tasks of multiple OS-Applications.

shown in [Figure 7.](#page-14-0)

A Mixed-ASIL Software Component could consist of Runnables with different ASIL ratings and therefore requires an execution environment which supports freedom from interference between those Runnables. An execution of different Runnables of one Software Component in different Memory Partitions is not possible due to the

Memory Partitioning is performed at the level of OS-Applications. According to [Figure](#page-9-0)  [3](#page-9-0) and [Figure 4](#page-10-1) however, a Software Component can only be assigned to one OS-Application and therefore has only one Memory Partition. Also, Runnables of a

As shown in [Figure 6,](#page-13-1) Runnables of a Software Component cannot be distributed to

<span id="page-13-1"></span>**Figure 6: SWCs vs. Partitions** Memory Partitioning cannot be used to separate Runnables within the same SW-C. If it is necessary to have a Software Component comprise Runnables with different ASIL-ratings and an independent execution with freedom from interference is required for those Runnables, then memory partitioning at OS-Application level is not sufficient, memory partitioning has to be performed at Task-level. This approach is

Software Component can only be called by the Tasks of one OS-Application.

14 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

15 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>11</sup> Specification of Operating System, V5.3.0 R4.1 Rev 3

<span id="page-14-0"></span>**Figure 7: Task Partitioning** Requirements related to Memory Partitioning at Task-level are listed in the AUTOSAR OS specification in [Table 2.](#page-14-1) The use of the weak word "may" shows that an implementation of Task-level partitioning is optional for the AUTOSAR OS. Therefore, not every AUTOSAR OS implementation may support Task-level Memory

*other Tasks/ISRs in the same OS-Application.*

*from all other Tasks/ISRs in the same OS-Application.*

**Table 2: AUTOSAR OS Requirements – Memory Partitioning for Tasks<sup>11</sup>**

*The Operating System module may prevent write access to the private stack of Tasks/Category 2 ISRs of a non-trusted application from all* 

*The Operating System module may prevent write access to the private data sections of a Task/Category 2 ISR of a non-trusted application* 

Partitioning.

*[SWS\_Os\_ 00208]*

<span id="page-14-1"></span>*[SWS\_Os\_ 00195]*

*Req. ID Requirement Text*

**Application Software Component**

Memory

OS-App 2 private data OS-App <sup>1</sup> private data

OS-App <sup>n</sup> private data **...**

Optional: shared OS-App 1 data (buffer used by RTE for IPC)

OS-App 2 private code OS-App <sup>n</sup> private code **...**

OS-App 1 private code

**AUTOSAR Interface**

**Complex Device Drivers**

**AUTOSAR Interface**

**..............**

**Standardized Interface**

**ECU Abstraction**

**Standardized Interface**

**AUTOSAR Interface**

**Microcontroller Abstraction**

OS-Application 1, trusted, with protection disabled

AUTOSAR Software

<span id="page-15-0"></span>**2.1.2.6 Implementation of Memory Partitioning**

partitions, each containing one or more SW-Cs.

**AUTOSAR Interface**

**Standardized Interface**

**CPU Supervisor mode**

**CPU User mode**

> **Operating System**

and User/Supervisor-Modes Related Features

**Standardized Inteface**

**Application Software Component**

implemented using the mechanism Memory Partitioning.

**Actuator Software Component**

Non-trusted OS-Applications, with protection enabled SW-Cs are allocated to OS-Applications (1 or more)

> **AUTOSAR Interface**

Standardized **AUTOSAR Interface Services Standardized Interface**

trusted/supervisor-mode memory partitions is not restricted.

via dedicated hardware, a Memory Protection Unit (MPU).

A broad variety of technical safety concepts on the system- and software level can be

[Figure 8](#page-15-1) shows a possible implementation whereas all Basic Software Modules are executed in one trusted/supervisor-mode<sup>12</sup> memory partition (highlighted in red in [Figure 8\)](#page-15-1). Some SW-Cs are logically grouped and put in separate non- trusted/usermode memory partitions (highlighted in green). Selected SW-Cs belong to the same trusted/supervisor-mode memory partition as the Basic Software Modules (see fourth SW-C in [Figure 8](#page-15-1) highlighted in red). There may be several non-trusted/user-mode<sup>13</sup>

16 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

ECU-Hardware

**Figure 8: Memory partitioning and modes<sup>14</sup>**

<span id="page-15-1"></span>The execution of SW-Cs in non-trusted/user-mode memory partitions is restricted from modifying other memory regions, whereas the execution of SW-Cs of

Modern microcontrollers for safety relevant applications support memory partitioning

<sup>12</sup> Supervisor Mode, Privileged Mode and Elevated Mode are synonyms for the elevated CPU mode.

<sup>13</sup> User Mode and Non-Privileged Mode are synonyms for a non-elevated CPU mode. Non-Trusted

<sup>14</sup> Technical Safety Concept Status Report, V1.2.0, R4.1 Rev 1, Chapter 1.1.6 Memory Partitioning

Trusted Mode is a mode of the Software, which is executed under the elevated CPU Mode.

Mode is a mode of the Software, which is executed under the non-elevated CPU Mode.

Basic Software

AUTOSAR Runtime Environment (RTE)

**Standardized Interface Communication Standardized Interface**

**Sensor Software Component**

**AUTOSAR Interface**

Note: It is assumed that memory partitioning will be implemented on a microcontroller

With a typical MPU implementation, access to multiple sections of the microcontroller address space can be allowed for non-trusted applications. Access control is defined as a combination of Read, Write and Execute accesses. The configuration of the

Note: In some microcontroller implementations the MPU is integrated within the Processor Core. Therefore that MPU only controls accesses of the associated Core. Other Bus Masters, such as DMA controllers and additional Cores, are not controlled

The following table and use cases illustrate a set of possible scenarios when the

Note: This table may be incomplete with respect to the features of the specific

*Rationale Read Write Execute*

configuration of the memory protection unit is derived from system requirements.

.

which has an MPU or similar hardware features<sup>15</sup>

MPU is only permissible in supervisor mode.

Flash Memory Read, Execute and Write accesses do

mechanism first.

RAM Write access to RAM may produce

Peripheral Side effects are possible even when

not modify flash memory contents. Flash memory must be erased and enabled for writing by a different

Note: The following implications arise from the Security point of view: Reading and execution of foreign code may be used to obtain information which is otherwise not intended for the software.

memory corruptions, thereby affecting

reading from peripheral address space. E.g.: Acknowledgement of an Interrupt is performed via a read access to the Interrupt Controller, Read access to peripherals may cause I/O errors.

the behavior of the software.

by this particular MPU instance.

hardware devices in use.

*Address Space*

Legend:

X – Protection is needed O – Protection is optional

<sup>15</sup> [ISO26262-6 7.4.11 b)]

arbitration at interfaces, etc.

17 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 3: Configuration scenarios for Memory Protection**

Note: Side effects from performance point of view may arise due to Bus Contention,

AUTOSAR CP Release 4.3.0

O O O

O X O

X X X

Software Components in the same partition have access to each other´s RAM

 Software components do not have access to peripheral devices by definition, as they shall be not aware of the underlying microcontroller architecture. An unsafe system can be created when a software component is given direct

 Software Components in different partitions **do not** have access to each other´s RAM regions, and therefore **cannot** corrupt each other´s memory

 Software components do not have access to peripheral devices by definition, as they shall be not aware of the underlying microcontroller architecture. A potentially unsafe system can be created when a software component is given

 MCAL Drivers are a collection of functions, such as Read/Write/Initialize. They must be executed by another entity, such as the BSW or a CDD. Please see

architecture, supervisor mode of the processor may be additionally required.

 MCAL Drivers need a Read/Write access to the peripheral space of the respective peripheral hardware module. Depending on the hardware

regions, and therefore can corrupt each other´s memory contents.

Use Case 1: Software Components in the same Partition.

Use Case 2: Software Components in different Partitions.

access to peripheral devices.

direct access to peripheral devices.

contents.

Use Case 3: MCAL Drivers

[Figure 8](#page-15-1) for details.

18 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The functional safety mechanism Memory Partitioning provides protection by means of restricting access to memory and memory-mapped hardware. Code executing in one partition cannot modify memory of a different partition. Memory partitioning enables to protect read-only memory segments, as well as to protect memorymapped hardware. Moreover, Software Components which are executed in user-

The mechanism Memory Partitioning can be implemented with the support of microcontroller hardware such as Memory Protection Unit or Memory Management Unit. The microcontroller hardware must be configured appropriately by the Operating System to facilitate detection and prevention of incorrect memory accesses. The execution of Software Components which are executed in non-

In case of a memory access violation or a CPU instruction violation in a nontrusted/user-mode partition, the faulty access is blocked and an exception is raised by the microcontroller hardware. The OS and the RTE handle the erroneous software partition by performing either a partition shut down or restart of all SW-Cs of this

Note: The actual reaction of the Operating System can be configured though the Protection Hook implementation. Please consult the OS SWS<sup>16</sup> document for further

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"<sup>17</sup> provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation (user´s manual) on how OS-Application/Partition termination and

mode have restricted access to CPU instructions like e.g. reconfiguration.

trusted/user-mode memory partitions is then monitored.

<span id="page-18-0"></span>**2.1.3 Detection and Reaction**

partition.

details.

restart in AUTOSAR is performed.

<sup>16</sup> Specification of Operating System, V5.3.0 R4.1 Rev 3

19 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>17</sup> Explanation of Error Handling on Application Level, R4.2 Rev 1, Chapter 8, Chapter 10

<span id="page-19-0"></span>**2.1.4 Limitations**

therefore not supported.

<sup>18</sup> [ISO 26262-9 Clause 6]

1. Memory Partitioning of SW-Cs with the same ASIL rating.

of this memory partition are affected as well.

3. Memory Partitioning not supported on task-level.

4. Performance penalty due to Memory Partitioning.

switches which are performed per time unit.

5. No Basic Software Partitioning.

The ISO26262<sup>18</sup> standard requires freedom from interference between Software Components of different ASIL ratings. However, freedom from interference between

OS-Applications which consist of a large number of Software Components are allowed. In case a single Software Component causes a violation which results in shutdown or restart of the entire memory partition, all other correctly working SW-Cs

The execution of trusted/supervisor-mode memory partitions is not controlled by means of the Operating System and some MMU/MPU hardware implementations.

The implementation of task-level partitioning is not mandatory for AUTOSAR OS implementations. Freedom from Interference within the OS-Application may be

Depending on the architecture of the Application Software and the implementation of microcontroller hardware and the OS, there is a performance penalty associated with the use of Memory Partitioning. This penalty increases with the number of context

The current specification of the Basic Software does not specify memory partitioning for Basic Software Components with different ASIL ratings from different suppliers.

Software Components of the same ASIL rating is not required by the standard.

2. Memory Partitioning is not applicable for trusted OS-Applications.

20 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

the OS such that they can be assigned to different entities (OSApplications) and that access between OSApplications is restricted. This includes usage of hardware memory protection. Note: Assignment of Software Components to OSApplications

hardware, AUTOSAR shall support the usage of these hardware mechanisms in such a way that memory used by SW-Cs and BSW modules can be protected from illegal or

components do not interfere, the groups of software components can be evaluated separately with respect to their

<span id="page-20-0"></span>**2.1.5 References to AUTOSAR Documents**

**application software**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00100)

*Type:* Valid

*Dependencies:* --

⌋ (RS\_Main\_00010)

**protection features to enhance safety**

⌈

⌈

**Source:** Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

**[RS\_BRF\_01232] AUTOSAR OS shall support isolation and protection of** 

*Description:* AUTOSAR OS shall support to organize all objects handled by

*Rationale:* This is a pre-requirement to install protection mechanisms for higher level BSW and Software Components *Use Case:* Usage of memory protection properties of microcontrollers to

**[RS\_BRF\_02048] AUTOSAR shall support usage of hardware memory** 

*Description:* If adequate memory protection mechanisms are supported by

*Rationale:* Only if it can be shown that different groups of software

*Use Case:* Combine software components of different ASIL level on the

*Supporting Material:* ISO 26262-6:2011, Annex D (Freedom from interference

erroneous access

safety requirements

between software elements)

same ECU

catch erroneous write access of software components

needs to be done outside the OS

21 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

the ECU needs to decide if this OSApplication can be permitted to continue working, and eventually terminate or terminate and restart the OSApplication. The OS needs to offer the necessary

**[RS\_BRF\_01248] AUTOSAR OS shall support to terminate and restart** 

*Description:* AUTOSAR OS shall support to terminate and – if wanted -

*Rationale:* If an OSApplication encounters an error, the error strategy of

*Use Case:* Memory protection error in an OSApplication which cannot be

salvaged without terminating the OSApplication

restart OSApplications

functionality

**OSApplications**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00100)

⌈

22 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The following references to the ISO26262 standard are related to the aspects of

Additionally, concepts related to software partitioning and memory-related faults are

**Table 4: ISO26262 Memory Partitioning References**

freedom from interference for software components with different ASIL ratings.

<span id="page-22-0"></span>**2.1.6 References to ISO26262**

*ID ISO26262 Reference*

 Part 6: [7.4.11] Part 6: [7.4.12] Part 6: [D.2.1] Part 6: [D.2.3] Part 9: [6.2] Part 9: [6.4.4] Part 9: [6.4.5]

covered.

23 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Timing is an important property of embedded systems. Safe behavior requires that

The right time can be described in terms of a set of timing constraints that have to be satisfied. However, an AUTOSAR software component cannot ensure proper timing by itself. It depends on proper support by the AUTOSAR runtime environment and the basic software. During integration the timing constraints of the AUTOSAR

According to ISO 26262<sup>19</sup>, the following Timing- and Execution-related faults can be

Timing protection and monitoring can be described as monitoring of the following properties: Monitoring that tasks are dispatched at the specified time, meet their

To guarantee that safety-related functions will respect their timing constraints, tasks monopolizing the CPU (such as heavy CPU load, many interrupt requests) shall be

the systems actions and reactions are performed within the right time.

considered as a cause for interference between software components:

<span id="page-23-0"></span>**2.2 Timing Monitoring**

**2.2.1 Fault Models**

 Deadlocks Livelocks

Blocking of execution

detected and handled.

<span id="page-23-1"></span>software components need to be ensured.

Incorrect allocation of execution time

<sup>19</sup> [ISO 26262-6, Annex D] D.2.2 Timing and execution

Incorrect synchronization between software elements

execution time budgets, and do not monopolize OS resources.

24 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The following timing monitoring mechanisms are provided by AUTOSAR:

This chapter will explain the applicability of the Watchdog Manager for implementing timing monitoring of Application Software. Temporal Program Flow Monitoring consists of the mechanisms Deadline Supervision and Alive Supervision, which will

The Watchdog Manager also provides a mechanism called Logical Supervision, which can be combined with Deadline Supervision to provide a high diagnostic

Also, an overview of the Timing Protection mechanisms of AUTOSAR OS will be

The Watchdog Manager supervises the execution of Application Software in an AUTOSAR ECU. The logical units of supervision are called Supervised Entities. There is no fixed relationship between Supervised Entities and the architectural building blocks in AUTOSAR. Typically a Supervised Entity may represent one SW-Cs or a Runnable within an SW-C, a BSW module or CDD depending on the choice

Important places in a Supervised Entity are defined as Checkpoints. The code of Supervised Entities is interlaced with function calls of the Watchdog Manager. Those

<span id="page-24-2"></span>calls are used to report to the Watchdog Manager that a Checkpoint is reached.

The Watchdog Manager is a basic software module of the AUTOSAR Architecture. The Watchdog Manager links the triggering of the Watchdog Hardware<sup>20</sup> to the supervision of software execution. When a violation of the configured temporal and/or logical constraints on program execution is detected, a number of configurable

The Watchdog Manager provides the following mechanisms for Temporal Program

Alive Supervision: Periodic Supervised Entities have constraints on the frequency with which they are executed. By means of Alive Supervision, Watchdog Manager checks periodically if the Checkpoints of a Supervised Entity have been reached within the given limits. This means that Watchdog Manager checks if a Supervised

2. Temporal Program Flow Monitoring using the Watchdog Manager.

1. Timing Protection mechanisms using the Operating System.

coverage. This topic is discussed in Chapter [2.3.](#page-31-0)

<span id="page-24-0"></span>**2.2.2 Description**

be discussed thereafter.

**2.2.2.1 Supervised Entities**

**2.2.2.2 Watchdog Manager**

actions to recover from this failure will be taken.

Entity is run not too frequently or not too rarely.

of the developer.

Flow Monitoring:

<span id="page-24-1"></span>given.

25 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>20</sup> See Layered Software Architecture, V3.4.0, R4.1 Rev 3, Page 42, Page 82.

Alive Supervision is performed using a single Checkpoint without transitions. The supervised Entity must cyclically call the Checkpoint to signal its timely operation. The Watchdog Manager is executed periodically by the Operating System to verify

A Supervised Entity can also be monitored by multiple instances of Alive Supervision, therefore containing an independent checkpoint per Alive Supervision. Please see

**Figure 9: Alive Supervision with independent Checkpoints<sup>21</sup>**

<span id="page-25-0"></span>Deadline Supervision: Aperiodic or episodic Supervised Entities have individual constraints on the timing between two Checkpoints. By means of Deadline Supervision, the Watchdog Manager checks the timing of transitions between two Checkpoints of a Supervised Entity. This means that the Watchdog Manager checks if some steps in a Supervised Entity take a time that is within the configured minimum

If the second Checkpoint is never reached, then Deadline Supervision will fail to detect this issue. This issue appears because the timing checks are performed by the

the Checkpoint parameters.

and maximum. Please see [Figure 10.](#page-25-1)

Watchdog Manager after the second Checkpoint is called.

[Figure 9.](#page-25-0)

<span id="page-25-1"></span>

Functions

26 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>21</sup> Specification of Watchdog Manager, V2.5.0, R4.1 Rev 3, Page 43, Chapter 7.1.5 Alive Supervision

**Figure 10: Deadline Supervision<sup>22</sup>**

<span id="page-26-0"></span>**2.2.2.3 Timing Protection of the Operating System**

AUTOSAR OS Specification[23](#page-26-1) for further details.

mechanisms:

timing errors.

timing errors.

interrupts.

The execution time of Task/Interrupt in the system.

locking shared resources or disabling interrupts. The inter-arrival rate of Task/Interrupt in the system.

<span id="page-26-1"></span>occurs when a task or interrupt misses its deadline at runtime.<sup>23</sup>

system like AUTOSAR OS is determined by the following factors:

According to the AUTOSAR OS Specification, a timing fault in a real-time system

The AUTOSAR OS does not offer deadline supervision for timing protection. Deadline supervision is insufficient to correctly identify the Task or Interrupt causing a timing fault in an AUTOSAR system. A deadline violation may be caused by unrelated Tasks or Interrupts interfering with the execution. Please consult the

Whether a task or interrupt meets its deadline in a fixed priority preemptive operating

The blocking time that Task/Interrupt suffers from lower priority Tasks/Interrupts

For safe and accurate timing protection it is necessary for the operating system to control these factors at runtime to ensure that Tasks/Interrupts can meet their respective deadlines. The AUTOSAR OS provides the following timing protection

1. Execution Time Protection. An upper bound for execution time of Tasks or Cat2<sup>24</sup> Interrupts, the so called Execution Budget, is monitored via the OS to prevent

2. Locking Time Protection. An upper bound for blocking of resources, locking and suspending of interrupts, the so called Lock Budget, is monitored by the OS. 3. Inter-Arrival Time Protection. A lower bound between tasks being activated or Cat 2 Interrupts arriving, a so called Time Frame, is monitored via the OS to prevent

enforcement interrupt. If an interrupt is used to implement the time enforcement, the priority of this interrupt shall be high enough to "interrupt" the supervised tasks or

Note: Execution time enforcement requires hardware support, e.g. a timing

27 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>24</sup> Category 2 Interrupts are managed by the Operating System. Category 1 Interrupts are executed

<sup>22</sup> Specification of Watchdog Manager, V2.5.0, R4.1 Rev 3, Page 61, Chapter 7.3 Watchdog Handling

<sup>23</sup> Specification of Operating System, V5.3.0 R4.1 Rev 3, Chapter 7.7.2

outside of the Operating System and therefore cannot be monitored.

The Watchdog Manager provides three mechanisms for Temporal and Logical Program Flow Monitoring: Deadline Supervision, Alive Supervision and Logical

The supervision mechanisms are configured statically. For the monitoring of a

Based on the results from each of enabled mechanisms, the status of the Supervised Entity (called Local Status) is computed. When the status of each Supervised Entity is determined, then based on each Local Supervision Status, the status of the whole

Depending on the Local Supervision Status of each Supervised Entity and on the Global Supervision Status, the Watchdog Manager initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the

The following error recovery mechanisms can be employed by the Watchdog

In case the Supervised Entity is an SW-C or a CDD, then the Watchdog Manager may inform the Supervised Entity about supervision failures via the RTE Mode mechanism. The Supervised Entity may then take its actions to recover from that

The Watchdog Manager may register an entry with the Diagnostic Event Manager (DEM) when it detects a supervision failure. A Supervised Entity may take recovery

If the Watchdog Manager module detects a supervision failure in a *Supervised Entity*  which is located in a non-trusted partition, the Watchdog Manager module may

The Watchdog Manager indicates to the Watchdog Interface when Watchdog Interface shall no longer trigger the hardware watchdog. After the timeout of the hardware watchdog, the hardware watchdog resets the ECU or the MCU. This leads to a re-initialization of the ECU and/or MCU hardware and the complete re-

Supervised Entity, more than one supervision mechanism can be employed.

MCU is determined (called Global Supervision Status).

Supervised Entity to a global reset of the ECU.

1. Error Handling in the Supervised Entity

request a partition shutdown by calling the BswM.

will not re-initialize the rest of the ECU hardware.

actions based on that error entry.

3. Reset by Hardware Watchdog

2. Partition Shutdown

initialization of software.

4. Immediate MCU Reset

<span id="page-27-0"></span>**2.2.3 Detection and Reaction**

Supervision.

Manager:

failure.

28 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

In case an immediate, global reaction to the supervision failure is necessary, the Watchdog Manager may directly cause an MCU reset. This will lead to a reinitialization of the MCU hardware and the complete software. Usually, a MCU reset

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"<sup>25</sup> provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation (user´s manual) on how OS-Application/Partition termination and

1. The granularity of Checkpoints is not fixed by the Watchdog Manager. Few coarse-grained Checkpoints limit the detection abilities of the Watchdog Manager. For example, if an application SW-C only has one Checkpoint that indicates that a cyclic Runnable has been started, then the Watchdog Manager is only capable of detecting that this Runnable is re-started and check the timing constraints. In contrast, if that SW-C has Checkpoints at each block and branch in the Runnable the Watchdog Manager may also detect failures in the control flow of that SW-C. High granularity of Checkpoints causes a complex and large configuration of the

2. The Deadline Supervision has a weakness: it only detects the delays (when the End Checkpoint is reported), but it does not detect the timeouts (when the End

3. The nesting of Deadline Supervision (i.e. start 1, start 2, end 2, end 1) is not

4. The Alive Supervision function with more than one checkpoint per Supervised Entity is not consistently specified within the Specification of Watchdog Manager document. For now it is recommended to support only one alive supervision

5. In order to shutdown or restart (as error reaction) a partition containing Supervised Entities, the integrator code (OS Application's restart task) must deactivate (or deactivate + activate) all Supervised Entities of the involved partition, by calling available functions of Watchdog Manager. This is a bit complex, in future releases of the Specification of Watchdog Manager document it

6. Libraries cannot call BSWs, so libraries cannot be supervised by Watchdog Manager. Deadline Supervision could be used however by placing checkpoints

7. It is not standardized how BSW modules are identified with Supervised Entity IDs.

is considered to add a new function of Watchdog Manager for this.

before and after a library call in the module´s code to supervise libraries.

<span id="page-28-0"></span>restart in AUTOSAR is performed.

**2.2.4 Limitations**

Watchdog Manager.

supported.

Checkpoint is not reported at all).

checkpoint per Supervision Entity.

29 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>25</sup> Explanation of Error Handling on Application Level, R4.2 Rev 1, Chapter 8, Chapter 10

monitoring to detect if program flow control is violated. AUTOSAR shall offer support for ensuring that the program flow

Using program flow control to detect if a runnable (or a sequence of runnables) is executed out of order or not at all is a

sequence exists, if the individual elements of a program (for example, software modules, subprograms or commands) are processed in the wrong sequence or period of time, or if the

of tasks and interrupts, together with frequency of task and interrupt activation, to detect and react if a task or an interrupt

concerning runtime and frequency of tasks and interrupts. The violation of these assumptions may lead to the violation of the

<span id="page-29-0"></span>**2.2.5 References to AUTOSAR Documents**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010)

⌋ (RS\_Main\_00010)

⌈

⌈

**Source:** Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

**[RS\_BRF\_00131] AUTOSAR shall support program flow monitoring**

is an established safety feature

well established safety feature

clock of the processor is faulty

*Supporting Material:* ISO 26262-5:2011 Annex D, ISO 26262-6:2011

**[RS\_BRF\_02056] AUTOSAR OS shall support timing protection**

safety goals

*Description:* AUTOSAR shall support logical and temporal program flow

*Use Case:* To detect a defective program sequence. A defective program

*Description:* If configured, AUTOSAR OS shall support to supervise runtime

consume more runtime than configured *Rationale:* Systems are usually evaluated based on assumptions

*Use Case:* Stop application parts which violate runtime constraints

monitoring mechanisms are working properly *Rationale:* Using flow control to detect if a software components runs wild

30 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**[RS\_BRF\_01224] AUTOSAR OS shall support timing protection**

*Description:* AUTOSAR OS shall offer functionality to limit runtime and activation frequency of tasks and interrupts *Rationale:* This is a pre-requirement to catch problems with interrupt lines (babbling idiot) and certain programming bugs

*Use Case:* Disable an interrupt line if this interrupt line fires too often

The following references to the ISO26262 standard are related to the aspects of freedom from interference for software components with different ASIL ratings.

**Table 5: ISO26262 Timing Monitoring References**

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-30-0"></span>**2.2.6 References to ISO26262**

*ID ISO26262 Reference*

09 Part 6: [7.4.14] Table 4: 1d

03 Part 6: [D.2.1] 08 Part 6: [D.2.2]

Concepts related to timing supervision are covered.

⌋ (RS\_Main\_00100)

31 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Logical Supervision is a technique for checking the correct execution of software and

Control flow errors cause a divergence from the valid (i.e. coded/compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can for example lead

According to ISO 26262<sup>26</sup>, the following Timing- and Execution-related faults can be

Logical and temporal monitoring of program sequences is used in the automotive industry and mentioned e.g. in ISO 26262 as a measure to detect failures of the processing units (i.e. CPU, microcontroller) and as measure for the detection of

Faults in execution of program sequences (i.e. invalid execution of program sequences) can lead to data corruption, process crashes, or fail-silence violations. Logical monitoring of program sequences is required/recommended/proposed by ISO

Logical Supervision of the execution sequence of a program enables the detection of errors that cause a divergence from the valid program sequence during the error-free execution of the application. An incorrect program flow occurs if one or more program instructions are processed either in an incorrect sequence or not even processed at

The Watchdog Manager supervises the execution of Application Software in an AUTOSAR ECU. The logical units of supervision are called Supervised Entities. There is no fixed relationship between Supervised Entities and the architectural building blocks in AUTOSAR. Typically a Supervised Entity may represent one SW-Cs or a Runnable within an SW-C, a BSW module or CDD depending on the choice

<span id="page-31-1"></span>to data inconsistencies, data corruption, or other software failures.

considered as a cause for interference between software components:

<span id="page-31-0"></span>**2.3 Logical Supervision**

focuses on control flow errors.

**2.3.1 Fault Models**

 Deadlocks Livelocks

Blocking of execution

failures of the HW clock.

<span id="page-31-2"></span>26262, IEC 61508, MISRA.

**2.3.2 Description**

of the developer.

<sup>26</sup> [ISO 26262-6, Annex D] D.2.2 Timing and execution

all.

Incorrect allocation of execution time

Incorrect synchronization between software elements

32 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Places relevant for logical supervision in a Supervised Entity are defined as Checkpoints. The code of Supervised Entities is interlaced with function calls of the Watchdog Manager. Those calls are used to report to the Watchdog Manager that a

Each Supervised Entity has one or more Checkpoints. The Checkpoints and

A Graph may have one or more<sup>27</sup> initial Checkpoints and one or more final Checkpoints. Any sequence of starting with any initial checkpoint and finishing with any final checkpoint is correct, assuming that the checkpoints belong to the same

A graph within a Supervised Entity is called an Internal Graph. Checkpoints from different Supervised Entities can be connected by External Transitions, forming an

[Figure 11](#page-32-0) shows a Graph representation of a While-Loop, which consists of

Transitions between the Checkpoints of a Supervised Entity form a Graph.

Checkpoint is reached.

Graph.

External Graph.

within a Graph.

[2.2.](#page-23-0)

Checkpoints.

Checkpoints and Transitions.

33 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>28</sup> Specification of Watchdog Manager, V2.5.0, R4.1 Rev 3, Chapter 7.1.7 Logical Supervision

<sup>27</sup> Internal graphs can have only one initial Checkpoint. External graphs can have multiple initial

**Figure 11: Abstract Control Flow Graph of a While-Loop<sup>28</sup>**

<span id="page-32-0"></span>At runtime, the Watchdog Manager verifies if the supervised Entities are executed

Also, the Watchdog Manager can verify the timing of Checkpoints and Transitions

The timing of Transitions between Checkpoints can be verified via Deadline Supervision, whereas Logical Monitoring verifies the correct order of the Checkpoints. The details of Timing Monitoring mechanisms are described in Chapter

according to the configured Graphs. This is called Logical Supervision.

During design phase the valid program sequences are identified and modeled. During runtime the Watchdog Manager uses this model to supervise or monitor the

The Watchdog Manager provides three mechanisms for Temporal and Logical Program Flow Monitoring: Deadline Supervision, Alive Supervision and Logical

The supervision mechanisms are configured statically. For the monitoring of a

Based on the results from each of enabled mechanisms, the status of the Supervised Entity (called Local Status) is computed. When the status of each Supervised Entity is determined, then based on each Local Supervision Status, the status of the whole

Depending on the Local Supervision Status of each Supervised Entity and on the Global Supervision Status, the Watchdog Manager initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the

In case the Supervised Entity is an SW-C or a CDD, then the Watchdog Manager may inform the Supervised Entity about supervision failures via the RTE Mode mechanism. The Supervised Entity may then take its actions to recover from that

The Watchdog Manager may register an entry with the Diagnostic Event Manager (DEM) when it detects a supervision failure. A Supervised Entity may take recovery

If the Watchdog Manager module detects a supervision failure in a *Supervised Entity*  which is located in a non-trusted partition, the Watchdog Manager module may

The Watchdog Manager indicates to the Watchdog Interface when Watchdog Interface shall no longer trigger the hardware watchdog. After the timeout of the hardware watchdog, the hardware watchdog resets the ECU or the MCU. This leads to a re-initialization of the ECU and/or MCU hardware and the complete re-

Supervised Entity, more than one supervision mechanism can be employed.

<span id="page-33-0"></span>**2.3.3 Detection and Reaction**

Supervision.

failure.

proper execution of program sequences.

MCU is determined (called Global Supervision Status).

The following error recovery mechanisms can be employed:

Supervised Entity to a global reset of the ECU.

1. Error Handling in the Supervised Entity:

request a partition shutdown by calling the BswM.

actions based on that error entry.

3. Reset by Hardware Watchdog

2. Partition Shutdown

initialization of software.

34 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

In case an immediate, global reaction to the supervision failure is necessary, the Watchdog Manager may directly cause an MCU reset. This will lead to a re-

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"<sup>29</sup> provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation (user´s manual) on how OS-Application/Partition termination and

1. For Logical Supervision, Watchdog manager does not support any overlapping graphs - a checkpoint shall belong to maximum one Graph. This is required to be

2. Watchdog Manager does not support Logical Supervision of concurrently executed Supervised Entities, because it follows only one instance of a Graph at

3. In order to shutdown or restart (as error reaction) a partition containing Supervised Entities, the integrator code (OS Application's restart task) must deactivate (or deactivate + activate) all Supervised Entities of the involved

able to allocate a received Checkpoint notification to a Graph.

partition, by calling available functions of Watchdog Manager.

initialization of the MCU hardware and the complete software.

4. Immediate MCU Reset

<span id="page-34-0"></span>restart in AUTOSAR is performed.

**2.3.4 Limitations**

a time.

35 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>29</sup> Explanation of Error Handling on Application Level, R4.2 Rev 1, Chapter 8, Chapter 10

monitoring to detect if program flow control is violated. AUTOSAR shall offer support for ensuring that the program flow

Using program flow control to detect if a runnable (or a sequence of runnables) is executed out of order or not at all is a

sequence exists, if the individual elements of a program (for example, software modules, subprograms or commands) are processed in the wrong sequence or period of time, or if the

<span id="page-35-0"></span>**2.3.5 References to AUTOSAR Documents**

*Type:* Valid

*Dependencies:* --

<span id="page-35-1"></span>**2.3.6 References to ISO26262**

*ID ISO26262 Reference*

09 Part 6: [7.4.14] Table 4: 1d, 1e

03 Part 6: [D.2.1] 08 Part 6: [D.2.2]

Concepts related to logical supervision are covered.

⌋ (RS\_Main\_00010)

⌈

**Source:** Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

**[RS\_BRF\_00131] AUTOSAR shall support program flow monitoring**

is an established safety feature

well established safety feature

clock of the processor is faulty

*Supporting Material:* ISO 26262-5:2011 Annex D, ISO 26262-6:2011

*Description:* AUTOSAR shall support logical and temporal program flow

*Use Case:* To detect a defective program sequence. A defective program

The following references to the ISO26262 standard are related to the aspects of freedom from interference for software components with different ASIL ratings.

**Table 6: ISO26262 Logical Supervision References**

monitoring mechanisms are working properly *Rationale:* Using flow control to detect if a software components runs wild

36 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

In a distributed system, the exchange of data between a sender and the receiver(s) can affect functional safety, if its safe behavior safety depends on the integrity of such data (see "Exchange of Information" fault example in the beginning of this chapter). Therefore, such data shall be transmitted using mechanisms to protect it

According to ISO 26262<sup>30</sup>, the following Exchange of Information-related faults can be considered for each sender or each receiver software component executed in

<span id="page-36-0"></span>**2.4 End-2-End Protection**

different software partitions or ECUs:

Incorrect sequence of information;

Repetition of information;

Corruption of information;

 Loss of information; Delay of information; Insertion of information;

<span id="page-36-2"></span>

**2.4.1 Fault Models**

<span id="page-36-1"></span>against the effects of faults within the communication link.

Masquerade or incorrect addressing of information;

Blocking access to a communication channel.

<sup>30</sup> [ISO 26262-6, Annex D] D.2.4 Exchange of Information

 Asymmetric information sent from a sender to multiple receivers; Information from a sender received by only a subset of the receivers;

37 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>31</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3

**Figure 12: End-2-End Protection<sup>31</sup>**

The concept of End-2-End protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link (see [Figure 12\)](#page-36-2). Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), systematic faults within the software implementing the VFB communication (e.g. RTE, IOC, COM and

The following faults related to message exchange via communication network have

inserted into a stream of transmitted information.

information is accepted as authentic information by a

from an incorrect sender or by an incorrect receiver.

A type of communication fault, were information is received

A type of communication fault, were information or parts of information are removed from a stream of transmitted

A type of communication fault, were information is received

A type of communication fault, were additional information is

A type of communication fault, were information is accepted

A type of communication fault, which modifies the sequence of the information in a stream of transmitted information.

A type of communication fault, which changes information.

A type of communication fault, were receivers do receive

A type of communication fault, were some receivers do not

A type of communication fault, were the access to a

different information from the same sender.

network stacks) inside the ECU and outside, such as on Gateways.

been considered in the End-2-End Library.

more than once.

later than expected.

receive the information

communication channel is blocked.

Masquerading A type of communication fault, were non-authentic

information.

receiver.

*Fault Model Description*

Repetition of information

Loss of information

Delay of information

Insertion of information

Incorrect addressing

Incorrect sequence of information

Corruption of information

Asymmetric information sent from a sender to

Information from

received by only a subset of the

Blocking access

communication

multiple receivers

a sender

receivers

channel

to a

4.3.3

38 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>32</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3, Chapter

**Table 7: Fault Models of a Communication Network<sup>32</sup>**

From the perspective of Software Components, data transmission via the RTE behaves like a simple point-to-point connection. However, the implementation of this abstraction requires a highly complex infrastructure made up of software layers, communication stacks, drivers and the underlying hardware. Along with the

The use of the End-2-End protection mechanism assumes that the integrity of safetyrelevant data has to be maintained during communication, protecting the data against

The most important aspects of the End-2-End protection are the standardization of the protection capabilities and the flexible applicability of the mechanism. Mechanisms for safe data communication within and between ECUs though the

The architecture of the End-2-End protection is implemented as follows: Data Elements consisting of Application Data are extended on the sender side with additional control information, the End-2-End header. The control information usually contains a Checksum, a Counter and other options. The extended data element is provided to the RTE for transmission, as shown in [Figure 13.](#page-38-1) It shows the principle of E2E, but not all details required for implementation. Especially the usage of the RTE Data Transformer to encode/decode complex data elements is omitted for simplicity.

complexity, the number of potential sources for failures also increases.

concept of End-2-End protection will be described in this chapter.

the effects of faults within the communication link.

<span id="page-38-0"></span>**2.4.2 Description**

39 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>33</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3, Chapter

**Figure 13: Data Element for RTE<sup>33</sup>**

<span id="page-38-1"></span>Data Elements are verified at the receiver side by processing the contents of the End-2-End header against the Application Data. After the received data element is processed and accepted as correct, the control information is removed and

Application Data is provided to the target Software Component.

The error handling is performed at the receiver.

8.1

AUTOSAR specifies a set of standardized and configurable End-2-End profiles, which implement a set of protection mechanisms and specify the data format for the

An End-2-End Profile uses a subset of the following data protection mechanisms:<sup>34</sup>

3. Alive Counter incremented at every transmission request, the value checked at the receiver side if it changes at all, but correct incrementation is not checked 4. A specific ID for every port data element sent over a port (global to system, where

Three End-2-End Profiles are specified in the AUTOSAR Standard, Profile 1 with two variants, End-2-End Profile 2 and End-2-End Profile 4. Upcoming releases will also

Only the standardized End-2-End profiles shall be used, non-standard End-2-End Profile configurations may only be used in special cases, such as for legacy software.

The protection mechanisms of the End-2-End Profile 1 are described in [Table 8](#page-39-1) as

**Mechanism Description Fault Model**

determine if the value of the counter has been

which is used in the CRC calculation. The CRC

The Data ID value is not explicitly sent. As the ID is only known at the sender and the receiver, the CRC calculation can only be correctly performed by the

over all data elements, the Counter and the Data

2. Sequence Counter incremented at every transmission request, the value is

<span id="page-39-0"></span>**2.4.2.1 End-2-End Profiles**

attached End-2-End header.

acknowledgement timeout

increased.

specify Profiles 5 and 6.

follows:

SWS\_E2E\_00221

1. CRC Checksum, provided by the CRC library;

checked at receiver side for correct incrementation;

the system may contain potentially several ECUs).

5. Timeout detection: Receiver communication timeout and Sender

Counter A 4Bit Counter is incremented with every Send-Request. This Value is explicitly sent.

Timeout Using a non-blocking read, the receiver can

Data ID Each sender-receiver port has a unique 16-Bit ID,

calculation is illustrated in [Figure 14.](#page-40-0)

<span id="page-39-1"></span>CRC A CRC Checksum (8-Bit) calculation is performed

ID. This value is explicitly sent.

corresponding partners.

40 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>34</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3,

**Table 8: Mechanisms in End-2-End Profile 1**

AUTOSAR CP Release 4.3.0

Repetition, deletion, insertion, incorrect sequence

Deletion, delay

Insertion, addressing

Corruption

faults

[Figure 14](#page-40-0) illustrates how the CRC calculation is performed in the End-2-End Profile 1. The value of Data ID is calculated into the CRC value, so both communication partners must use the same Data ID to correctly verify the CRC Checksum of a

**Figure 14: CRC Calculation in End-2-End Profile 1**<sup>35</sup>

<span id="page-40-0"></span>Although the length of the Data ID is 16 bits, leading to a large number of individual Data IDs, the length of the CRC checksum is only 8 bits. This means that different Data IDs will produce the same CRC checksum, thus limiting the number of

If a message is routed to the wrong destination, e.g. due to Bit-flips in a gateway, and the Data IDs produce the same CRC checksum, then the receiver would accept the misdirected message, assuming that the current counter value and the length of the message are both correct. The extent of the underlying protection against Addressing

It is possible to restrict the Data ID values so there is no overlap in the CRC

Checksums. This however limits the number of independent Data IDs to 255.

Faults is diminished. This fault model is called Masquerading.

message.

independent Data IDs.

8.3.4

41 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>35</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3, Chapter

The End-2-End Profile 2 takes a different approach in the use of the Data ID protection mechanisms. Each sender-receiver port pair has a list of Data IDs. The

An appropriate selection of Data IDs is required to increase the number of messages for which detection of masquerading is possible. However, there will be overlaps of the 8-Bit Data ID and Counter values, limiting the number of independent Data IDs

If a single erroneously received message does not violate the safety goal of the system, then the End-2-End Profile 2 allows for protection against masquerading for

**Mechanism Description Fault Model**

A 4Bit Counter is incremented with every Send-

The Data ID used for CRC calculation is an element of a pre-defined list and depends on the current value of the Counter. The list of Data IDs is unique for each Data Element and only known to

A CRC Checksum (8-Bit) calculation is performed over all data elements, the Counter and the Data

Timeout detection must be implemented by the

**Table 9: Mechanisms in End-2-End Profile 2**

Request. This Value is explicitly sent.

8 bit (not explicitly sent)

the sender and the receiver.

ID. This value is explicitly sent.

SW-C.

current value of the sequence counter determines which Data ID is used.

and Counter values to 256.

Sequence Number (Counter)

Message Key used for

calculation (Data ID)

Safety Code

(CRC)

Timeout (detection

and handling implemented by SW-C)

CRC

a greater number of messages.

42 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

Unintended message repetition, message loss, insertion of messages, resequencing

Insertion of messages, masquerading

Message corruption, insertion of messages (masquerading)

Message loss, message delay

AUTOSAR supports PDUs up to 4kB in size, either through the TCP/IP stack or through TP services of FlexRay TP, CAN TP, etc. The End-2-End Profiles 1 and 2 support an ASIL-D compliant transmission of up to 30 or 42 byte PDUs, due to the

The AUTOSAR Release 4.2.1 introduces a new End-2-End Profile. The End-2-End Profile 4 is specifically designed for ASIL-D compliant transmission of long data. This is supported by the use of a special 32-Bit CRC polynomial. This polynomial is superior to the widely used IEEE 802.3 CRC, as it provides a higher Hamming

**Mechanism Description Fault Model**

header (excluding the CRC bytes) and over the

Note: This CRC polynomial is different from the CRC-polynomials used by FlexRay, CAN, LIN and

The receiver reads the currently available data, i.e.

**Table 10: Mechanisms in End-2-End Profile 4** The End-2-End Profile 4 header provides the following control fields, which are

Then, by means of the counter, the receiver can detect loss of communication and timeouts.

Counter A 16 Bit Counter is incremented with every Send-Request. This Value is explicitly sent.

CRC The 32 Bit CRC is calculated over the entire E2E

Data ID The 32 Bit Data ID shall be unique for a specific

checks if new data is available.

This Value is explicitly sent.

cycle. Also there is an explicit transmission of the Data ID.

data element within the network of ECUs.

user data. This Value is explicitly sent.

short 8-Bit CRC checksum.

TCP/IP.

transmitted together with the protected data.

Timeout (detection

and handling implemented by SW-C)

Distance for long data.

43 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Figure 15: End-2-End Profile 4 header** Contrary to E2E Profiles 1 and 2, there is an explicit transmission of the data length, as data packets do not have a standard size. The 16 bits Length field is introduced to support variable-size data, which can have a different length in each transmission

AUTOSAR CP Release 4.3.0

Unintended message repetition, message loss, insertion of messages, resequencing

Message corruption, insertion of messages (masquerading)

Insertion of messages, masquerading

Message loss, message delay

**E2E\_SM\_VALID - communication within limits - ok to USE data**

**E2E\_SM\_INVALID - communication not within limits - do NOT use data**

[too many ERRORs] [too many ERRORs or too few OKs] [NOT (too many ERROR or too few OK)]

Data Elements are verified at the receiver side by processing the contents of the End-2-End header against the Application Data using the End-2-End Profile´s checkfunction. It determines whether the received data of this cycle is correct and provides

The AUTOSAR Release 4.2.1 introduces a State Machine, which helps to determine whether the received Application Data is acceptable with a greater level of detail. A new level of abstraction is introduced, so applications receive an overall status of the

The new state machine supports configurable settings for the number of lost or repeated packets, recoverable and non-recoverable communication faults, as well as initialization of communication. [Figure 16](#page-43-1) illustrates the design and features of the

communication, instead of dealing with the status of every single message.

NOT (too many ERRORs or too few OKs)

<span id="page-43-0"></span>**2.4.2.2 End-2-End State Machine**

state machine.

**stm E2E SM ov erall**

<span id="page-43-1"></span>

Chapter 7.8.1

additional information in case of detected faults.

E2E\_SM\_DEINIT

**E2E\_SM\_INITCOM - COMMUNICATION INITIALIZATION - do NOT use data**

1st Data with no ERROR

**E2E\_SM\_NODATA - wait for 1st reception - do NOT use data**

init

44 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>36</sup> Specification of SW-C End-to-End Communication Protection Library, V3.0.0-0.10.4, R4.1 Rev 3,

**Figure 16: End-2-End State Machine<sup>36</sup>**

<span id="page-44-0"></span>**2.4.2.3 Integration of the End-2-End Protection Library**

partitioning).

means of COM Callouts.

End-2-End callouts.

To enable the proper usage of the End-2-End Library, different solutions are possible. They may depend on the integrity of RTE, COM or other basic software modules as well as the usage of other SW/HW mechanisms (e.g. memory

The End-2-End Library can be used to protect safety-related data elements

Furthermore, the End-2-End Library can be used to protect safety-related I-PDUs by

It is also possible to have mixed scenarios, where some data elements are protected at the SW-C level (e.g. with End-2-End protection Wrapper) and some with COM

Introduced in AUTOSAR Release 4.2.1, the RTE Data Transformer can also be used to protect data exchange of complex data elements between ECUs at the RTE level.

exchanged between SW-Cs by means of End-2-End Protection Wrapper.

45 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The End-2-End Protection Library can be used to protect the data communication between SW-Cs at the RTE level. To accomplish this, the End-2-End Protection Wrapper functions as a wrapper over the Rte\_Write and Rte\_Read functions, which are offered to SW-Cs. The End-2-End Protection Wrapper encapsulates the Rte\_Read/Write invocations of the Software Component and protects the data

In this approach, every safety-related SW-C has its own additional sub-layer (a .h/.c

marshalling of complex data elements into the layout identical to the corresponding I-PDUs (for inter-ECU communication), and for correct invocation of End-2-End Library

The usage of the End-2-End Protection Wrapper allows a use of VFB communication between SW-Cs, without the need of further measures to ensure VFB's integrity. The communication between such SW-Cs can be within an ECU (which means on the same or different cores or within the same or different memory partitions of a microcontroller) or across ECUs (SW-Cs connected by a VFB also using a network).

file pair) called the End-2-End Protection Wrapper, which is responsible for

The end-to-end protection is a systematic solution for protecting SW-C

thus limiting the capabilities of the underlying protection mechanisms.

communication, regardless of the communication resources used (e.g. COM and network, OS/IOC or internal communication within the RTE). Relocation of SW-Cs may only require selection of other protection parameters, but no changes on SW-C

Also, the use of the End-2-End protection wrapper supports safe communication between software components despite a potentially unsafe communication software

**Note:** The End-2-End Protection Wrapper does not support multiple instantiation of the SW-Cs. This means, if an SW-C is supposed to use End-2-End Protection

Wrapper, then this SW-C must be single-instantiated. This limitation is based on the fact that multiple instances of a Software Component would have the same DataID,

<span id="page-45-0"></span>**2.4.2.4 End-2-End Protection Wrapper**

exchange using the End-2-End Library.

and of RTE. Please see [Figure 17.](#page-46-0)

application code.

stack.

46 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

47 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>37</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3, Chapter

13.1.1

<span id="page-46-0"></span>**Figure 17: End-2-End Protection Wrapper – Communication Overview<sup>37</sup>**

In an ECU system where integrity of operation is not provided for COM and RTE, it is

On the sender ECU, there is a dedicated SW-C called the Transmission Manager, containing End-2-End Protection Wrapper. The Transmission Manager collects

On the receiver ECU a Transmission Manager does the reverse steps for the

merging of Data Elements into PDUs and ensuring the integrity of data.

and the Transmission Manager shall be protected by other measures.

safety-related data from related SW-Cs, combines them and protects them using the End-2-End Protection Wrapper. Finally, it provides the combined and protected Data

The Transmission Manager replaces the duties of the RTE and COM, such as

**Note:** The Transmission Manager SW-C module is neither part of End-2-End Library nor part of AUTOSAR. Also, the integrity of RTE communication between the SW-Cs

possible to transmit safety-related data through the network.

as a Data Element to the RTE. Please see [Figure 18.](#page-47-1)

<span id="page-47-0"></span>**2.4.2.5 Transmission Manager**

reception of such data.

<span id="page-47-1"></span>

13.1.2

48 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>38</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3, Chapter

**Figure 18: Transmission Manager – Sender ECU<sup>38</sup>**

In this approach, the End-2-End Library is used to protect the data exchange

state parameters that are appropriate for the given I-PDU.

between COM modules. The End-2-End Library is invoked by COM, through COM End-2-End callouts, to protect and check the I-PDUs. The callout invokes the End-2- End Library with parameters appropriate for a given I-PDU. Please see [Figure 19.](#page-48-1)

For each I-PDU to be protected and checked there is a separate callout function. Each callout function "knows" how each I-PDU needs to be protected and checked. This means that the callout invokes the End-2-End Library functions with settings and

This solution works with all communication models, multiplicities offered by RTE for inter-ECU communication. In contrast to the Transmission Manager, this solution can

only be used in systems where the integrity of operation of COM and RTE is

<span id="page-48-0"></span>**2.4.2.6 COM End-2-End Callout**

provided.

13.2.1

49 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>39</sup> Specification of SW-C End-to-End Communication Protection Library, V3.2.1, R4.1 Rev 3, Chapter

<span id="page-48-1"></span>**Figure 19: COM Callout - Overview<sup>39</sup>**

Introduced in AUTOSAR Release 4.2.1, the RTE Data Transformer can be used to

The main difference between the previously described mechanisms for End-2-End

The End-2-End protection wrapper extends the complex data element<sup>40</sup> under protection by adding data elements of the End-2-End header. The additional data elements can be seen by the SW-C but are ignored. The RTE Protection Wrapper, therefore, does not support the protection of individual signals, unless they are

COM maps the individual signals of a complex data element into PDUs. Using COM Callouts, the contents of the entire PDU are protected. The maximum PDU size is

Complex data elements can be prepared for transmission by being specifically arranged in a Byte-Array by a process called serialization. The serialized data array can be then protected using the End-2-End Library as a single piece. Furthermore,

protect the exchange of complex data elements between ECUs.

however limited by the physical properties of the interconnection bus.

the serialized data array size can be dynamic on a transmission cycle basis.

Library invocation can be illustrated as follows:

embedded within a complex data element.

<span id="page-49-0"></span>**2.4.2.7 RTE Data Transformer**

50 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>40</sup> A complex data element is an instance of a complex data type. Inside a complex data type, there

<sup>41</sup> Based on Concept "Sender/Receiver Serialization", V0.51, R4.2 Rev 1, Page 31, Figure 8 "Use Case 1: Transmission of large composite data types over networks with large PDUs (e.g Ethernet)"

are one or more data types (primitive data types), like in a C struct.

**Figure 20: RTE Data Transformer - Overview<sup>41</sup>**

<span id="page-49-1"></span>As illustrated in [Figure 20,](#page-49-1) the RTE Data Transformer accepts complex data (either a Sender/Receiver data element or a Client/Server operation with its arguments) from

the RTE, performs a configurable chain of data transformations (such as Serialization, End-2-End Protection, Cryptographic functions, Compression) and provides the resulting byte array, which is finally transmitted to the receiver by COM (or RTE during intra-ECU communication). Data transformation for End-2-End Protection is implemented by the End-2-End Transformer<sup>42</sup>, which internally uses the

The complete configuration of the RTE Data Transformer is performed via AUTOSAR System Template for Inter-ECU communication and Software-Component Template for Intra-ECU communication. The resulting code is fully generated and executed via the RTE. The Software Components do not have to be aware of the specific protection mechanism used, unless detailed knowledge of the detected faults is required. The RTE Data Transformer can only be used in systems, where the

Note: The serialized data array size is not restricted by the PDU size of the interconnection network, as large data arrays can be transmitted using existing

Note: The individual data transformations are performed on data arrays and not complex data elements, therefore serialization is the first and respectively last data

End-2-End Library.

transport protocols.

integrity of operation of RTE is provided.

transformation performed by the RTE Data Transformer.

<sup>42</sup> Specification of Module E2E Transformer, V0.9.1, R4.2 Rev 1

51 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The End-to-End Communication Protection related features are implemented in AUTOSAR 4.0 as a standard library. This library provides End-2-End communication protection mechanisms that enable the sender to protect data prior to transmission and the receiver to detect and handle errors in the communication link at runtime.

When the End-2-End Library is used, the detection of communication faults is

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"<sup>43</sup> provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation (user´s manual) on how OS-Application/Partition termination and

1. The appropriate usage of the End-2-End Library alone is not sufficient to achieve a safe End-2-End communication. Solely the user is responsible to demonstrate that the selected profile provides sufficient error detection capabilities for the considered network (e.g. by evaluation hardware failure rates, bit error rates, number of nodes in the network, repetition rate of messages and the usage of a

2. A communication between Software Components over the RTE is more than a simple Point-to-Point connection. Further fault models have to be considered, such as RTE errors in Data Conversion, Filtering, missing notifications, wrong order of parameters in client-server communication and delays in transmission. Those failure modes also have to be considered during the development of a

Local RTE communication can be protected against some of the faults mentioned above by other mechanisms, such as an RTE which employs internal partitioning

3. The use of the End-2-End protection for all Software Component communications of an ECU may be prohibitive due to runtime-overheads. Also, the limitations associated with the uniqueness of DataIDs may prevent this approach on Profile

4. The End-2-End Protection does not guarantee data actuality, because the End-2-

End Profiles do not incorporate time stamps in the control data.

<sup>43</sup> Explanation of Error Handling on Application Level, R4.2 Rev 1, Chapter 8, Chapter 10

<span id="page-51-0"></span>**2.4.3 Detection and Reaction**

signaled to the receiver.

**2.4.4 Limitations**

gateway).

safety-relevant system.

1 and 2 due to masquerading.

and other safety mechanisms and measures.

<span id="page-51-1"></span>restart in AUTOSAR is performed.

52 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

FlexRay, Ethernet) shall have a communication protection that detects corruption of communication. This includes checks

software components a library shall be provided that supports implementation of safe communication. This includes checking of signal integrity e. g. by checksums and sequence counters

<span id="page-52-0"></span>**2.4.5 References to AUTOSAR Documents**

**communication against corruption**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00410)

⌋ (RS\_Main\_00010)

**library**

⌈

⌈

**Source:** Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

**[RS\_BRF\_00110] AUTOSAR shall offer methods to protect safety related data** 

*Description:* All currently supported communication stacks (CAN, LIN,

*Rationale:* To detect when data exchanged between different ECUs is

**[RS\_BRF\_02104] AUTOSAR shall provide end-to-end protection support as a** 

*Description:* In order to support safe communication between application

corrupted or wrongly routed *Use Case:* Two SW-Cs on two ECUs exchange safety-related data

*Rationale:* Support integrity of communication data

*Use Case:* Safety-related communication between too ECUs

whether a signal is received in sequence or not

53 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

offered by communication hardware such that major fault

different ECUs including signals, data, messages, etc. Information can be exchanged using I/O-devices, data busses,

**[RS\_BRF\_02064] AUTOSAR shall use hardware communication data integrity** 

*Description:* AUTOSAR shall use data integrity mechanisms which are

- Failure of communication peer

- Unintended message repetition

*Supporting Material:* ISO 26262-5:2011 Annex D, ISO 26262-6:2011 Annex D

*Use Case:* Exchanging of information between elements executed on

- Insertion of message and

- Message corruption - Message delay - Message loss

- Resequencing

- Masquerading

etc.

models described in ISO 26262 are covered

**mechanisms**

*Type:* Valid

*Dependencies:* --

⌋ (RS\_Main\_00010)

*Rationale:* Cover the ISO26262 cases like:

⌈

54 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The following references to the ISO26262 standard are related to the aspects of freedom from interference for software components with different ASIL ratings.

**Table 11: ISO26262 Exchange of Information References**

<span id="page-54-0"></span>**2.4.6 References to ISO26262**

*ID ISO26262 Reference*

10 Part 6: [7.4.14] Table 4: 1c

03 Part 6: [D.2.1] 09 Part 6: [D.2.4]

Concepts related to exchange of information are covered.

55 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**AUTOSAR Requirement/Feature**

AUTOSAR Layered Architecture

Standard representation of the AUTOSAR

AUTOSAR Application Interfaces definition:

Per domain, application interfaces were

AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety.pdf AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf Please see: Interfaces: General Rules Layer

AUTOSAR\_EXP\_AIBodyAndComfort.pdf

AUTOSAR Meta-Model

AUTOSAR\_MOD\_AITable.xls AUTOSAR\_EXP\_AIUserGuide.pdf

AUTOSAR Meta-Model

AUTOSAR\_EXP\_AIChassis.pdf

AUTOSAR\_EXP\_AIPowertrain.pdf

InterruptHandlingExplanation.pdf

AUTOSAR\_SWS\_E2ELibrary.pdf AUTOSAR\_SWS\_CRCLibrary.pdf

AUTOSAR\_SWS\_WatchdogManager.pdf

Interaction Matrix.

AUTOSAR\_EXP\_

Meta-Model

proposed:

In addition to Functional Safety mechanisms provided by AUTOSAR, the development of safety-relevant software is supported by Functional Safety measures

The following table provides a list of examples of ISO26262 Requirements mapped

<span id="page-55-0"></span>**3 Functional Safety Measures**

to the definition of AUTOSAR Basic Software.

**ISO** 

**3.1 Functional Safety Measures of AUTOSAR** 

**Reference**

ISO26262-6 Table 1, 1c

ISO26262-6 Table 1, 1e

ISO26262-6 Table 1, 1f

ISO26262-6 Table 1,1h

ISO26262-6 Table 2, 1b

ISO26262-6 Table 3, 1c

ISO26262-6 Table 3, 1e

ISO26262-6 Table 3, 1g

ISO26262-6 Table 4, 1c

ISO26262-6 Table 4, 1e

<span id="page-55-1"></span>which originate from AUTOSAR.

**ID Functional Safety Measures**

002 Use of

003 Use of

001 Enforcement of strong typing

> established design principles

unambiguous graphical representation

004 Use of naming conventions

005 Semi-formal Notation

007 Restricted coupling between software components

008 Restricted use of interrupts

009 Detection of data errors

010 Control flow monitoring

006 Restricted size of interfaces

56 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**AUTOSAR Requirement/Feature**

Please see: Integration and Runtime Aspects - Partitioning Example of restarting partition.

Acceptance Test for the AUTOSAR Stack

Fulfilled by AUTOSAR Quality Management

LayeredSoftwareArchitecture.pdf

FunctionInhibitionManager.pdf

AUTOSAR\_EXP\_

AUTOSAR\_SWS\_

**Table 12: Mapping of ISO26262 Requirements to AUTOSAR Basic Software**

Traceability is a prerequisite for the implementation of safety-relevant systems. AUTOSAR provides traceability from the AUTOSAR project objectives to the

The AUTOSAR standard follows a defined life cycle, which is enforced by a dedicated Change Management. Therefore, the AUTOSAR version which is used

Systematic Faults during product development can be reduced when a defined version of AUTOSAR is used, as the specifications, the interfaces and the behavior

During the development of AUTOSAR specifications, a tracking of findings and bug fixes is performed with well-established tools ("Bugzilla"). Therefore it is possible to follow the incorporation of findings and bug fixes for the users of an AUTOSAR

In model-based development, a hierarchically structured model of function blocks with well-defined inputs and outputs is used to control complexity, to model the functionality and to support code generation. Please see ISO26262 Part 6, Annex B for details. Model-based development is supported due to the use of standardized interfaces and exchange formats, as well as due to the flexibility of the AUTOSAR

**3.3 Development Measures and the Evolution of the Standard**

**ID Functional Safety Measures**

011 Graceful

013 Document

<span id="page-56-0"></span>**3.2 Traceability**

can be clearly established.

version well ahead series production.

methodology to support extensions.

Management.

Management

degradation

012 Interface test ISO26262-6

**ISO** 

**Reference**

ISO26262-6 Table 5, 1b

Table 10, 1b Table 13, 1b

ISO26262-8 10.4.3-10.4.6

<span id="page-56-1"></span>software specifications of the AUTOSAR architecture.

during the product development can be easily referenced.

57 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The development process of AUTOSAR Specifications involves a comprehensive review process by multiple parties and work packages. The development milestones and the associated review process conditions are defined by AUTOSAR Quality

AUTOSAR supports the argumentation of Freedom from Interference by providing functional safety mechanisms. Please see Chapter [2](#page-6-0) for details on AUTOSAR

AUTOSAR provides a clear definition of people assignment to work packages, based

AUTOSAR provides a definition of the generic Software Architecture, based on

Functional Safety Mechanisms.

on the high expertise in the respective fields.

modularity, formality and model-based development.

58 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<span id="page-58-0"></span>**3.4 Functional Safety Measures not delivered by AUTOSAR**

delivered by AUTOSAR. This list does not imply completeness.

(SEooC) as described in ISO26262 Part 10, Chapter 9.

adequate.

 No overall safety concept. No ASIL identification

 No AUTOSAR safety case No confirmation measures No functional safety audits

Software integration testing

No conformance test

No dependent failure analysis is performed.

Not all functional safety measures, which may be required for the development of safety-relevant applications, are delivered by AUTOSAR. Therefore the implementers of safety-relevant applications must ensure that the safety development life cycle is

As an example, the following functional safety measures are neither enforced nor

The AUTOSAR specification does not define Safety Elements out of Context

 The AUTOSAR Specification does not define the use of systematic and structured techniques for system examination, risk analysis and management, such as

Implementation techniques of Software Components such as low complexity,

Hazard Analysis (HARA) and Hazard & Operability Analysis (HAZOP).

robustness, defensive programming, conventions, coding rules. Tracing of AUTOSAR features to Software Component implementation.

 Validation and Verification against the AUTOSAR specification. Defect reporting, tracking, resolution with regard to implementation.

59 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<span id="page-59-0"></span>**3.5 Safety related Extensions of Methodology and Templates**

extensions, it is possible to:

<span id="page-59-1"></span>explained above.

**3.6 Safety Use Case**

"Front Light Management".

and include all details.

The safety use case shall:

AUTOSAR,

these terms.

The document "Safety Extensions" provides requirements upon extensions in AUTOSAR Methodology and Templates to realize and document functional safety of AUTOSAR systems. It specifies, how the AUTOSAR meta-model is to be used to enhance AUTOSAR models by information for functional safety. With the safety

 Describe and exchange the part of a (technical) safety concept of a system which is relevant for the realization of that system using the AUTOSAR architecture in a

Provide traceability between safety-related elements of the AUTOSAR model and

Demonstrate the traceability between safety mechanisms/safety measures and

All the safety measures and mechanisms described in "Overview of Functional Safety Measures in AUTOSAR" can be modeled and traced using the Safety Extensions as

The "Safety Use Case" is delivered as auxiliary document. It describes an exemplary safety related system using AUTOSAR based on the AUTOSAR guided tour example

The document provides an overview of a Functional safety concept as well as the derived Technical safety concept on ECU level and is focused on AUTOSAR relevant parts. The example follows the ISO 26262 standard, but does not cover all aspects

Provide an example to discuss and verify safety related concepts within

Identify improvement potential with respect to functional safety aspects in the

Provide a guideline for safety analyses on top of AUTOSAR methodology

Therefore the example can be adapted or changed in future to include new

Declare the safety mechanisms/safety measures<sup>44</sup> that are applied for an

standardized form by means of the AUTOSAR templates.

the safety requirements as part of the AUTOSAR templates.

AUTOSAR system as part of the AUTOSAR templates.

safety requirements as part of the AUTOSAR templates.

current AUTOSAR specifications and methodology,

AUTOSAR concepts or extend the complexity of the analyzed system.

60 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>44</sup> In the context of this document, functional safety mechanisms are a concrete product part, such as memory protection. They are considered as specialization of functional safety measures, which also include process steps, like a review. This definition is in line with the definition given in ISO 26262 for

<span id="page-60-0"></span>**3.7 Use of AUTOSAR features for functional safety**

the systems actions and reactions are performed within the right time.

AUTOSAR ECU and across a network of AUTOSAR ECUs;

<span id="page-60-2"></span>**3.7.1.1 Features related to the provision of synchronized time bases**

<span id="page-60-1"></span>implementation of safety-relevant applications.

component timing within the AUTOSAR framework:

violations and prevent their propagation.

protocol (NTP) and FlexRay time agreement protocol.

absolute value.

terms of rate and absolute value.

manager BSW module.

**3.7.1 Timing Related Features**

components need to be ensured.

across a network of ECUs;

timing of software components;

AUTOSAR provides a broad variety of features, mechanisms and measures for functional safety. The following chapter will give hints to the use of AUTOSAR features, which were not primarily dedicated for functional safety, but can support the

Timing is an important property of embedded systems. Safe behavior requires that

The right time can be described in terms of a set of timing constraints that have to be satisfied. However, an AUTOSAR software component cannot ensure proper timing by itself. It depends on proper support by the AUTOSAR runtime environment and the basic software. During integration the timing constraints of the software

The timing-related features address the following aspects to enable proper software

Provision of synchronized time-bases to provide a common notion of time

Provision of means for synchronized execution of runnables within an

Support by the AUTOSAR RTE, BSW and Methodology for deterministic

Support by the AUTOSAR RTE and BSW to detect and control timing

A synchronized time-base is a software time-base existing at a processing entity (e.g. a node of a distributed system) that is synchronized with software time-bases at different processing entities. A synchronized time-base can be achieved by time protocols or time agreement protocols that derive the synchronized time-base in a defined way from one or more physical time-bases. Examples are the network time

The synchronization will apply to the clock rate and optionally apply also to the clock

A synchronized time-base allows synchronized action of the processing entities. Synchronized time-bases are often called "global time", as e.g. the so called "FlexRay global time". We do not use the term "global time" here because a single ECU sometimes has to cope with several synchronized time-bases which may vary in

61 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

The synchronized time bases are established by the synchronized time-base

In the AUTOSAR ECU Architecture the "Synchronized Time-base Manager" BSW

The application can access the AUTOSAR Service "Synchronized Time-Base

**Figure 21: The Synchronized Time - Base Manager in the ECU architecture<sup>45</sup>**

<span id="page-61-0"></span>Different types of customers will use the synchronized time-bases: triggered customers, active customers and notification customers. Triggering customers

(runnables) is done via the OS.

module implements an AUTOSAR Service as indicated in [Figure 21.](#page-61-0)

Manager" via service ports with standardized AUTOSAR Interfaces.

62 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>45</sup> Specification of Synchronized Time-Base Manager, V1.2.1, R4.2 Rev 2, Chapter 7.6.1 Architecture

**Figure 22: Synchronized Time-base Manager as broker<sup>46</sup>**

The Synchronized Time-base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) time bases to time bases on other nodes. It interacts with the

**3.7.1.1.1 [RS\_BRF\_00120] Provision of a synchronized time-base within a** 

*Description:* AUTOSAR shall provide a synchronized time-base for a set of ECUs within a

*Use Case:* Four SW-Cs on four ECUs read wheel speed at the same time, for brake

CAN) it will be more difficult to fulfill this requirement.

clusters are deferred to a later phase.

Constraint: Provision of synchronized time bases is restricted to FlexRay, CAN,

The feature "Provision of a synchronized time-base within a cluster" is considered

RS\_BRF\_00120\_CC01 There are *means to provide the synchronized time base for FlexRay, CAN,* 

RS\_BRF\_00120\_CC02 The time base is provided in a dependable way and faults are detected and

**Table 13: Coverage Criteria - Provision of a synchronized time-base within a cluster**

*Ethernet and TTCAN clusters.*

2/ To detect and compensate for the incorrect clock of one of the ECUs

1. AUTOSAR can fulfill this requirement for systems using FlexRay or TTCAN time synchronization functionality. On other networks (e.g. using

2. It is not constrained which networks shall be used. However, if a given network is used (e.g. CAN), then there shall be a compatible synchronization

3. In AUTOSAR R4.2.2 support is limited to FlexRay, CAN, Ethernet and TTCAN clusters. The extensions necessary to support this feature within LIN

<bus>TSyn modules of the BSW to achieve such synchronization.

*Short Description:* Provision of a synchronized time-base within a cluster

*Rationale:* 1/ To enable distributed SW-Cs to synchronize activities

3/ For deterministic behavior.

network cluster.

controlling algorithm.

mechanism.

Ethernet and TTCAN clusters in AUTOSAR Release 4.2.2

handled.

*Initiator:* AUTOSAR Safety Team

**cluster**

*Importance:* High

*Dependencies:* - *Conflicts:* - *Supporting Material:* Notes:

**Coverage Criteria of the Feature**

**ID Description**

fulfilled if

Overview

*Date:* 27.02.2006

63 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<sup>46</sup> Specification of Synchronized Time-Base Manager, V1.2.1, R4.2 Rev 2, Chapter 1.2 Functional

interface.

*handling*:

**Coverage justification**

RS\_BRF\_00120\_CC

RS\_BRF\_00120\_CC

01

02

These 2 items are covered as follows

anager

anager

anager

anager

anager

anager

**Coverage Criteria Coverage Justification**

AUTOSAR\_SRS\_Syn chronizedTimeBaseM

AUTOSAR\_SWS\_Syn chronizedTimeBaseM

AUTOSAR\_SRS\_Syn chronizedTimeBaseM

AUTOSAR\_SWS\_Syn chronizedTimeBaseM

AUTOSAR\_SRS\_Syn chronizedTimeBaseM

AUTOSAR\_SWS\_Syn chronizedTimeBaseM

**BSW module Requirements Justification**

5,

0,

0,

1,

5

7,

0,

1,

2,

3,

4,

5,

6)

7,

0,

1,

2,

3,

4,

5,

6

**Table 14: Coverage Justification - Provision of a synchronized time-base within a cluster**

SRS\_StbM\_2000

SWS\_StbM\_0005

SWS\_StbM\_0008

SWS\_StbM\_0008

SWS\_StbM\_0001

(SRS\_StbM\_2000

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SRS\_StbM\_2000

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

SWS\_StbM\_0003

64 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

*Means to provide a synchronized time base for FlexRay and TTCAN clusters*: A module "synchronized time-base manager" is introduced in the AUTOSAR basic software. This Module acquires the time base from the FlexRay or TTCAN

*Provision of dependable time base and fault detection and* 

a. The Synchronized Time-

instead. b. The Synchronized Time-

> notification customers.

base Manager continuously provides the definition of time. If synchronization is not specified or temporarily not available, the local time is provided

base Manager detects loss and reestablishment of synchronized timebases and erroneous customer calls and reports such faults to the DEM and the

operation, or it may need to know exactly how much time has elapsed since a previous event. This timing information may also be compared or calculated with another task from another ECU and in order to achieve this

1/ Most safety related functions will be scheduled deterministically which means that they know exactly how much time has elapsed since it last started to run. However, there may be situations where more accurate timing is required within a task itself, or to help a task synchronize with another task

following types of customers are to be considered: triggered customers,

**3.7.1.1.2 [RS\_BRF\_00127] Services for accessing to synchronized time-bases** 

*Description:* AUTOSAR shall provide a service to access synchronized time bases,

*Rationale:* To enable SWC-s to perform time-dependent actions, and in particular

*Use Case:* A safety-related function may need to time the execution of a particular

both tasks must be using the same time-base.

RS\_BRF\_00127\_CC01 There are means that customers can use the synchronized time base. The

active customers and notification customers.

**Table 15: Coverage Criteria - Services for accessing to synchronized time-bases**

**BSW module Requirements Justification**

SRS\_StbM\_20001, SRS\_StbM\_20002, SRS\_StbM\_20009, SRS\_Os\_11002, SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00025, SWS\_StbM\_00026, SWS\_StbM\_00028, SWS\_StbM\_00029, SWS\_StbM\_00037, SWS\_StbM\_00038, SWS\_StbM\_00077, SWS\_StbM\_00082, SWS\_StbM\_00083, SWS\_StbM\_00084, SWS\_StbM\_00085, SWS\_Os\_00206, SWS\_Os\_00201,

*Short Description:* Services for accessing to both local and global time

on another ECU.

**Coverage Criteria Coverage Justification**

Synchronized TimeBaseMan

AUTOSAR\_S RS\_OS AUTOSAR\_S WS\_Synchroni zedTimeBase Manager

ager

available to BSWMs and SWC-s.

synchronization and monitoring.

*Initiator:* AUTOSAR Safety Team

*Date:* 27.02.2006

*Importance:* High

*Dependencies:* - *Conflicts:* - *Supporting Material:* Notes:

**Coverage Criteria of the Feature**

**ID Description**

**Coverage justification**

RS\_BRF\_00127\_CC

01

This item is covered as follows

65 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

*Means that customers can use the* 

a. For the triggered customer the BSW module "Synchronized Time-base Manager" provides a synchronization between the synchronized time-base and the time base used be the OS for scheduling, i.e. the OS counter

*synchronized time base*:

BSW

**Coverage Criteria Coverage Justification**

AUTOSAR\_S WS\_OS

AUTOSAR\_S RS\_Synchroni zedTimeBase Manager

AUTOSAR\_S WS\_Synchroni zedTimeBase Manager

**BSW module Requirements Justification**

SRS\_StbM\_20001, SRS\_StbM\_20003, SRS\_StbM\_20008, SRS\_StbM\_20010, SWS\_StbM\_00020, SWS\_StbM\_00025, SWS\_StbM\_00026, SWS\_StbM\_00028, SWS\_StbM\_00029, SWS\_StbM\_00037, SWS\_StbM\_00038, SWS\_StbM\_00082, Chapter 11 in SWS

**Table 16: Coverage Justification - Services for accessing to synchronized time-bases**

StbM.

SWS\_Os\_00013, SWS\_Os\_00199, SWS\_Os\_00227, SWS\_Os\_00429, SWS\_Os\_00430, SWS\_Os\_00431, SWS\_Os\_00462, SWS\_Os\_00463, SWS\_Os\_00435, SWS\_Os\_00415, SWS\_Os\_00416, SWS\_Os\_00436, SWS\_Os\_00437, SWS\_Os\_00438, SWS\_Os\_00417, SWS\_Os\_00418, SWS\_Os\_00419, SWS\_Os\_00420, SWS\_Os\_00421, SWS\_Os\_00422

66 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

b. For the active customer and the notification customer it means to provide a service interface via the RTE for SW-C or an API for

**3.7.1.1.3 [RS\_BRF\_00278] Sync AUTOSAR OS with Global Time from providing** 

*Short Description:* Sync AUTOSAR OS with Global Time from providing bus system in a well-

*Description:* It shall be possible to sync the AUTOSAR OS with the Global Time from providing bus system in a well-defined and fast way *Rationale:* - For AUTOSAR Release 3.0, it is up to the implementer to write a

*Use Case:* - Enabling applications to run their tasks synchronous to the Global Time from providing bus system

The feature "Sync AUTOSAR OS with Global Time from existent bus system in a

RS\_BRF\_00278\_CC01 There are *means to provide the synchronized time base for FlexRay, CAN,* 

RS\_BRF\_00278\_CC02 Synchronization between the synchronized time-base and the time base used

**Table 17: Coverage Criteria - Sync AUTOSAR OS with Global Time from providing bus system in a well-defined way**

**BSW module Requirements Justification**

RS\_BRF\_00278\_CC01 is covered by

RS\_BRF\_00278\_CC02 is covered by

**Table 18: Coverage Justification - Sync AUTOSAR OS with Global Time from providing bus system in a well-defined way**

*Ethernet and TTCAN clusters*

**Coverage Criteria Coverage Justification**

by the OS for scheduling is provided.

"glue code" which is not a proper solution

**bus system in a well-defined way** 

defined way

*Initiator:* BMW *Date:* 31.01.2008

*Importance:* high | **medium** | low

*Dependencies:* AUTOSAR OS

**Coverage Criteria of the Feature**

**ID Description**

These 2 items are covered as follows

**Coverage justification**

.

well-defined way" is considered to be covered if

*Conflicts:* -- *Supporting Material:* --

67 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

RS\_BRF\_00120\_CC01 (for further traceability see

RS\_BRF\_00127\_CC01 (a) (for further traceability see

there)

there)

<span id="page-67-0"></span>**3.7.1.2 Features related to synchronization of processing of asynchronous** 

To synchronize runnables within a set of SW-Cs, they have to be attached to a synchronized RTE timing. For this it must be possible to specify that a set of RTE timing events (with the same period) within a SW-C composition are synchronized.

Synchronization is possible within a single micro controller as well as across

synchronization of runnable triggering

SW-C

**3.7.1.2.1 [RS\_BRF\_00126] Services for synchronization of SW-Cs** 

*Rationale:* To enable runnables to respect their timing constraints.

that later they can vote on them;

Runnable

**Figure 23: Synchronization of processing of asynchronous processing units - Overview**

*Description:* AUTOSAR shall provide mechanisms enabling SW-Cs on the same or different ECUs to synchronize their behavior

*Use Case:* 1/ Two runnables must read data from a sensor in the same time window so

2/ Two distributed SW-Cs (on different ECUs) perform synchronization.

RTETimingEvent RTETimingEvent RTETimingEvent

**processing units**

Runnable

*Date:* 27.02.2006

*Importance:* High

*Dependencies:* -- *Conflicts:* -- *Supporting Material:* --

*Initiator:* AUTOSAR Safety Team

*Short Description:* Services for synchronization of SW-Cs

networks.

SW-C

68 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

Runnable

SW-C

way, i.e. with minimum jitter and (in case of serialized processing) fixed execution order. The following cases have to be distinguished

a. The runnables which are triggered by the synchronized timing events are mapped to the same operating system

b. The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks

c. The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks in different OS applications on the same microcontroller core. d. The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks in different OS applications on different cores of the same

e. The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks in different OS applications on different microcontrollers

The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks in different OS applications on

The feature is restricted to RTE timing events only. The events are used to

 The synchronization of runnables that are controlled by different AUTOSAR OS instances (e.g. if they are running on different ECUs or different µCs within one ECU) is only possible if they are located on ECUs within the same

The feature "Services for synchronization of SW-Cs" is considered to be covered if

task.

RS\_BRF\_00126\_CC01 1. There are technical means to trigger runnables in a synchronized

within one OS application.

microcontroller.

within one ECU.

different microcontrollers within different ECUs. RS\_BRF\_00126\_CC02 The AUTOSAR methodology supports the specification of synchronization

**Table 19: Coverage Criteria - Services for synchronization of SW-Cs**

constraints for RTE timing events.

FlexRay, CAN, Ethernet or TTCAN network cluster.

here:

**Coverage Criteria of the Feature**

trigger runnables.

**ID Description**

Constraints:

69 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

but with same period and max value.

synchronized time base.

supported by the timing extensions.

**Coverage Justification**

**Coverage justification**

**Coverage Criteria**

RS\_BRF\_ 00126\_CC

RS\_BRF\_ 00126\_CC

02

01

These 2 items are covered as follows:

AUTOSAR\_SR

AUTOSAR\_SW

AUTOSAR\_SR

AUTOSAR\_SW

AUTOSAR\_RS \_TimingExtensi

S\_RTE

S\_RTE

S\_RTE

S\_RTE

ons

**BSW module Requirements Justification**

SRS\_Rte\_00232, rte\_sws\_7804, rte\_sws\_7805

SRS\_Rte\_00232, rte\_sws\_7804

covered by RS\_BRF\_00120

RS\_BRF\_00127

**Table 20: Coverage Justification - Services for synchronization of SW-Cs**

RSTM002 chapter 3.7 in

and

70 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

a-c. In these cases the RTE configuration and RTE generation will take care of the synchronization of the runnables by either locating the runnables to the same task, using the same OsAlarm or OsScheduleTableExpiryPoint to implemenent all TimingEvents, or using different OsAlarms or OsScheduleTableExpiryPoints in different OsScheduleTables based on different OS counters

d-f. In these cases, the RTE configuration and RTE generation will take care of the synchronization of the runnables by using OsScheduleTable ExpiryPoints in different explicitly synchronized OsScheduleTables (). Furthermore the synchronized time-base manager will take care of the explicit synchronization of the schedule tables and of the establishment of the common

The specification of synchronization constraints is

<span id="page-70-0"></span>**3.7.1.3 Features to allow time deterministic implementation of applications**

integration of SW-Cs into ECUs and of ECUs into a system of ECUs.

The following Figure illustrates a specification of VFB timing.

sensor data read from request port

sensor data written to provide port

> **RTE eve nt**

deterministic timing.

Sensor SW-C

Sensor samples a physical attribute (e.g. temperature)

**RTE event**

Time deterministic implementation of applications requires to be able to specify timing constraints and analyze timing properties at different stages of development, i.e. during virtual integration on VFB level, development of SW-Cs, and finally the

Furthermore, the runtime environment must provide suitable mechanisms to enforce

actuator data written to provide port

actuator data read from request port

service request on provide port

Application SW-C

Service request on request

Service completion event on request port port

SW-C Internal behavior: Timing chain based on the occurrence of RTE events

computation

71 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Figure 24: VFB timing - Overview**

AUTOSAR CP Release 4.3.0

Actuator SW-C

**Elapsed time**

Actuator changes a physical attribute (e.g. valve position)

AUTOSAR Service

service execution

service completion

**Elapsed time**

**3.7.1.3.1 [RS\_BRF\_00122] Support for timing constraints** 

*Description:* It shall be possible to develop implementations based on AUTOSAR with

responsiveness to external events.

The feature "Support for timing constraints" is considered to be covered if

RS\_BRF\_00122\_CC01 1. It is possible to specify the following timing constraints:

actuator SW-C)

RS\_BRF\_00122\_CC02 2. The scheduling strategies allow to enforce these timing constraints by providing the following mechanisms:

d. fixed-priority based scheduling

the tasks

routines

priority tasks

**Table 21: Coverage Criteria - Support for timing constraints**

verifiable timing constraints on jitter, latency and execution time.

with a lower and upper bounds

This means that task and communication scheduling strategies shall not

The requirement relates to task scheduling, communication scheduling and

a. a timing relation (min, max, nominal) between RTE events

b. the time relation between a physical sensor acquisition (or a physical actuator change) and the availability of the corresponding data element on the port of a sensor SW-C (or

c. constraints on the execution time (min,max) of a runnable

a. specification of non-preemptive execution of a code segment b. static time-based scheduling for all tasks or for a subset of

c. the possibility to replace ISRs with time-based polling

e. the possibility of preemption of lower-priority tasks by higher-

e. the end-to-end timing related to external communication

d. constraints on the triggering rate for a runnable

f. the end-to-end timing related to IO accesses

*Short Description:* Support for upper bounds on timing.

contradict this.

*Initiator:* AUTOSAR Safety Team

*Date:* 09.05.2007

*Dependencies:* RS\_BRF\_00121

**Coverage Criteria of the Feature**

**ID Description**

*Importance:* High

*Rationale:* -- *Use Case:* --

*Conflicts:* -- *Supporting Material:* --

72 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**These 2 items are covered as follows:**

AUTOSAR\_RS\_ TimingExtension

AUTOSAR\_Spe

AUTOSAR\_RS\_ TimingExtension

AUTOSAR\_Spe

AUTOSAR\_RS\_ TimingExtension

AUTOSAR\_Spe

AUTOSAR\_RS\_ TimingExtension

AUTOSAR\_Spe

AUTOSAR\_RS\_ TimingExtension

AUTOSAR\_Spe

AUTOSAR\_RS\_ TimingExtension

AUTOSAR\_Spe

cification \_of\_TimingExte

nsions

cification \_of\_TimingExte

cification \_of\_TimingExte

cification \_of\_TimingExte

cification \_of\_TimingExte

cification \_of\_TimingExte

nsions

nsions

nsions

nsions

nsions

s

s

s

s

s

s

**Coverage Justification**

**BSW module Requirements Justification**

sections 3.3, 3.6 in AUTOSAR\_ Specification\_of\_Ti mingExtensions

RSTM002, RSTM003, RSTM004,

RSTM012 section 3.6 in AUTOSAR\_ Specification\_of\_Ti mingExtensions

RSTM001, RSTM002 sections 3.2, 3.6 AUTOSAR\_ Specification\_of\_Ti mingExtensions

RSTM001, RSTM002

RSTM001, RSTM002

sections 3.2, 3.6 in AUTOSAR\_ Specification\_of\_Ti mingExtensions

sections 3.2, 3.5 in AUTOSAR\_ Specification\_of\_Ti mingExtensions

**Coverage Criteria**

RS\_BRF\_001 22\_CC01

73 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

constraints and properties is possible

a. The AUTOSAR timing extensions allow the

> and of the triggering behavior of event chains.

b. The AUTOSAR timing extensions allow the specification of

c. The AUTOSAR timing extensions allow the

> runnables and the specification of timing constraints related to these.

d. The AUTOSAR timing

e. The AUTOSAR timing

extensions allow to specify timing events related to bus communication and timing constraints for these.

extensions allow to specify event triggering constraints.

specification of timing events of SW-C internal behavior like start and termination of

sensor/actuator delays.

specification of event chains

1. The specification of timing

using the AUTOSAR timing extensions as follows:

**Coverage Criteria**

RS\_BRF\_001 22\_CC02

**Coverage Justification**

AUTOSAR\_SR

AUTOSAR\_SW

AUTOSAR\_SR

AUTOSAR\_SW

AUTOSAR\_SR

AUTOSAR\_SW

S\_OS

S\_OS

S\_OS

S\_OS

S\_OS

S\_OS

**BSW module Requirements Justification**

RSTM001, RSTM004

sections 3.2, 3.6 in AUTOSAR\_ Specification\_of\_Ti mingExtensions

SRS\_Os\_00097 SWS\_Os\_00001

SRS\_Os\_00098 SWS\_Os\_00002, SWS\_Os\_00007

SRS\_Os\_00097 SWS\_Os\_00001

**Table 22: Coverage Justification - Support for timing constraints**

74 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

f. The AUTOSAR timing

constraints.

2. The OS and the RTE provide the necessary scheduling mechanisms

to enforce timing as follows:

extensions allow to specify input/output latency

a. Non-preemptive scheduling is supported by OSEK OS.

b. The Operating System provides statically

based on time tables.

c.-e. These features are available with OSEK OS.

configurable schedule tables

**3.7.1.3.2 [RS\_BRF\_00123] Responsiveness to external events** 

*Description:* AUTOSAR shall enable the use of external events as an initiator for

*Rationale:* As certain external events require a timely response to ensure correct behavior these events must be able to initiate tasks. *Use Case:* Schedules driven by ticks calculated from angles of an engine's crankshaft.

The feature "Responsiveness to external events" is considered to be covered if

**Table 23: Coverage Criteria - Responsiveness to external events**

**BSW module Requirements Justification**

SRS\_Rte\_00162, SRS\_Rte\_00216, rte\_sws\_7229, rte\_sws\_7212, rte\_sws\_7213, rte\_sws\_7214, rte\_sws\_7543, rte\_sws\_7215, rte\_sws\_7216, rte\_sws\_7218, rte\_sws\_7200, rte\_sws\_7201, rte\_sws\_7207, rte\_sws\_7514, rte\_sws\_7542, rte\_sws\_7544, rte\_sws\_7545, rte\_sws\_7548, rte\_sws\_7546, rte\_sws\_7549, rte\_sws\_7282, rte\_sws\_7283

RS\_BRF\_00123\_CC01 External events can be used as an initiator for scheduling.

**Coverage Criteria Coverage Justification**

AUTOSAR\_S RS\_RTE AUTOSAR\_S WS\_RTE

*Initiator:* AUTOSAR Safety Team

*Short Description:* Responsiveness to external events

scheduling.

*Supporting Material:* External events include IO and interrupts

*Date:* 09.05.2007

**Coverage Criteria of the Feature**

**ID Description**

**This item is covered as follows:**

RS\_BRF\_00123\_CC

01

*Importance:* High

*Dependencies:* -- *Conflicts:* --

75 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 24: Coverage Justification - Responsiveness to external events**

AUTOSAR CP Release 4.3.0

1. The RTE supports the use of external events as trigger execution of runnables and BSW

schedulable entities.

<span id="page-75-0"></span>**3.7.1.4 Features related to protection against timing violation**

containment region being the OS application.

RE1 RTE

OS resources.

deviations from real-time);

ECU configuration.

reported.

*Initiator:* AUTOSAR Safety Team

*Short Description:* Runtime timing protection

*Date:* 27.02.2006

*Importance:* High

*Dependencies:* -- *Conflicts:* -- *Supporting Material:* Notes:

RTE activates TaskB. TaskA is preempted by

RTE code

Task priority

TaskA

TaskB

code

TaskB.

Depending on the scalability class, the AUTOSAR OS can provide protection mechanisms against timing violation. As the OS is only aware of tasks and not of runnables, the OS provides protection mechanisms on task level with the fault

Timing protection of SW-Cs at runtime requires monitoring of runnables and preventing the propagation of timing faults from one SW-C to another. If SW-Cs require protection from each other, then their runnables have to be placed into different OS applications which implies that they are placed into different task bodies.

RE2

**Figure 25: Task Execution - Example**

*Description:* AUTOSAR shall provide statically configured runtime timing protection and

*Rationale:* To guarantee that safety-related functions will execute within their timing

heavy ECU load, many interrupt requests). *Use Case:* If deadline of a task is not fulfilled, then it may be restarted or an error is

Note: Please see the Chapter [2.2.2.3](#page-26-0) ["Timing Protection of the Operating System"](#page-26-0).

**3.7.1.4.1 [RS\_BRF\_00121 Runtime timing protection and monitoring** 

RE2 is mapped alone in a task for monitoring purpose but the order of execution and the non-preemption with RE1 and RE3 are still under control

> RTE code

monitoring. This includes monitoring that tasks are dispatched at the specified time, meet their execution time budgets, and do not monopolize

constraints. Tasks monopolizing the CPU shall be detected and handled (like

1/ Monitoring of task execution detects scheduler misbehavior (i.e.

2/ As runnables are mapped to tasks, runnable monitoring can be done either in a cumulative manner or by assigning single runnables to tasks in

resumes.

TaskB terminates. Execution of TaskA

76 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

RE3 RTE

code

Time

level and to prevent timing faults from propagating from one OS application to

The feature "Runtime timing protection and monitoring" is considered to be covered

RS\_BRF\_00121\_CC01 The operating system provides mechanisms to detect timing faults on task

RS\_BRF\_00121\_CC02 The RTE provides means to make use of the task level OS timing protection

**Table 25: Coverage Criteria - Runtime timing protection and monitoring**

**BSW module Requirements Justification**

SRS\_Os\_11008, SWS\_Os\_00028, SWS\_Os\_00089, SWS\_Os\_00033, SWS\_Os\_00037, SWS\_Os\_00048, SWS\_Os\_00064, SWS\_Os\_00465, SWS\_Os\_00469, SWS\_Os\_00470, SWS\_Os\_00471, SWS\_Os\_00472, SWS\_Os\_00473, SWS\_Os\_00474

SRS\_Rte\_00160, SRS\_Rte\_00193, rte\_sws\_2697, sws\_rte\_7800, sws\_rte\_7802 in

084

**Coverage Criteria of the Feature**

**ID Description**

**These 2 items are covered as follows:**

RS\_BRF\_00121\_CC01 AUTOSAR\_SRS\_OS

RS\_BRF\_00121\_CC02 AUTOSAR\_SRS\_RTE

another

mechanisms for runnables.

**Coverage Criteria Coverage Justification**

AUTOSAR\_SWS\_OS

AUTOSAR\_SWS\_RTE

if:

77 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 26: Coverage Justification - Runtime timing protection and monitoring**

AUTOSAR CP Release 4.3.0

The OS provides means to monitor execution time budgets, task activation frequencies, and resource locking times, and allows preventing fault propagation by stopping OS applications and freeing locked resources

The RTE provides debounced start of runnable entities and supports runnable execution chaining in order to allow a separation of runnables (which usually are chained within one task body) into chained tasks which then can be monitored by the task level

OS mechanisms

for detection of failures of the system by safety integrity functions, within the

1/ This measure normally require an independent clock. This may be implemented with a HW watchdog. Alternatively, a different ECU with its local time could be used as a watchdog. Yet another solution could be to use

**3.7.1.4.2 [RS\_BRF\_00125] Monitoring of local time** 

*Description:* AUTOSAR shall provide a mechanism that monitors ECU local time.

guaranteed time intervals.

an ADC and capacitor.

related runnables on the ECU.

*Rationale:* This is a necessary basis for deterministic execution of safety functions and

*Use Case:* The local time is monitored to guarantee the correct timing of the safety-

This feature is considered fulfilled as the functionality can be realized within the

software component. There is no need for specific mechanisms in AUTOSAR.

*Initiator:* AUTOSAR Safety Team

*Short Description:* Monitoring of local time

*Date:* 27.02.2006

*Importance:* High

*Dependencies:* - *Conflicts:* - *Supporting Material:* Notes:

78 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Engine Control Application SW

CDD

Monitoring related SW

The E-Gas Monitoring Concept is a safety concept applicable e.g. for diesel and gasoline engine management. It is standardized by the AKEGAS working group and

The possible realizations of the e-Gas monitoring concept in the context of AUTOSAR software architecture have been investigated. The features of this section ensure that a design approach as shown in the following figure can be used with

In the design approach shown below, the monitoring related software is located in a Complex Driver (CDD). A CDD allows a direct access to the related inputs and

**MC**

RTE

Other SWC's

AUTOSAR BSW's

Analog-/Digital-Input Analog-/Digital-Output SPI

**Figure 26: E-Gas Monitoring Concept - Overview**

OS

<span id="page-78-0"></span>**3.7.2 E-Gas Monitoring Related Features**

not part of the AUTOSAR standard.

AUTOSAR Release 4.0.

outputs.

79 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

must provide a mechanism to transmit the communication protections against a corruption or a loss of data to the application (end to end protection

If the responsibility of detection is placed in Complex Drivers, AUTOSAR BSW must provide a mechanism to transmit the communication protections

**3.7.2.1.1 [RS\_BRF\_00243] Communication protections against corruption and** 

*Description:* If the responsibility of detection is placed in application, AUTOSAR BSW

*Rationale:* If the Basic Software is responsible of the transmitted or the received secure data, AUTOSAR BSW must provide such mechanisms.

Constraint: It is assumed that end-to-end protection is used to protect the transmission of the necessary signals from the sender to the receiver (e.g. monitoring

The feature "Communication protection against corruption and loss of data" is considered fulfilled if the complete path of the data read by the Complex Drivers is

RS\_BRF\_00243\_CC01 the loss and corruption of data is detected if it happens on the way from the emitter node to the BSW driver of the receiver node RS\_BRF\_00243\_CC02 the loss and corruption of data is detected if it happens on the way from the Bus Specific interface to the Complex Driver

**Table 27: Coverage Criteria - Communication protections against corruption and loss of data**

against a corruption or a loss of data to the Complex Drivers.

*Short Description:* Communication protections against corruption and loss of data

*Use Case:* Applicable for bus system that carries Safety related data.

**loss of data** 

*Date:* 23 Nov 2007

*Importance:* High

*Conflicts:* -- *Supporting Material:* --

software).

**Coverage Criteria of the Feature**

**ID Description**

*Initiator:* AUTOSAR Safety Team

protocol).

protected against loss and corruption, which means:

80 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Microcontroller**

SRS\_LIBS\_08527, SRS\_LIBS\_08536, SWS\_E2E\_00020,

SRS\_LIBS\_08535,

E2E0026, E2E0030

E2E0023, E2E0026, E2E0030, E2E0043

**COM Stack**

**BSW module Requirements Justification**

Low level Loss and error detection

**Figure 27: E-Gas Monitoring Concept - Communication protections against corruption and loss of data**

**Coverage Criteria Coverage Justification**

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_SWS\_E2ELibrary

**Microcontroller**

**These 2 items are covered as follows**

RS\_BRF\_00243\_CC01 AUTOSAR\_SRS\_Libraries

RS\_BRF\_00243\_CC02 AUTOSAR\_SRS\_Libraries

**COM Stack**

E2E Application Packaging

> Low level error protection packaging

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

E2E Application loss and corruption detection

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

81 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 28: Coverage Justification - Communication protections against corruption and loss of data**

AUTOSAR CP Release 4.3.0

**Complex Drivers**

the detection of loss and corruption of data between the emitter node and the BSW of the receiver node is ensured by the

protection mechanisms available with CAN or FlexRay communication networks (CRC,

checksum, process counters)

application

dependent end-toend protection.

the detection of loss and corruption of data between the Bus Specific Interface and the Complex Driver is ensured by the access of the Complex Driver to the frame payload dedicated to Safety and the

E2E Redundant SW Monitoring loss and corruption detection

that carry out timing-critical monitoring protocols between the main controller and a monitoring unit connected via SPI bus. This should be possible for both these software modules being included in an AUTOSAR software

example as described by the standardized E-Gas Monitoring Concept) as well as other communication via a single SPI bus. The other communication is expected to be driven by AUTOSAR components or BSW modules using the standard AUTOSAR interfaces. The monitoring protocol shall be executed as needed (with priority) otherwise an availability penalty would be

Note: The E-Gas Monitoring Concept is standardized by the AKEGAS working group and not part of the AUTOSAR standard. It is used as an exemplary item here because it is a standardized automotive safety concept.

SPI bus with a bounded delay, this means that the priority access is scheduled so that the delay of the access to the SPI from CDD is bounded.

component, and these modules being included in a Complex Driver.

**3.7.2.1.2 [RS\_BRF\_00251] Priority access to SPI bus**

imposed.

SPI bus.

The feature "Priority access to SPI bus is considered fulfilled if:

**Coverage Criteria Coverage Justification**

AUTOSAR\_SRS\_SPIHan

AUTOSAR\_SWS\_SPIHa

dlerDriver

ndlerDriver

*Description:* Exclusive / Priority access to SPI bus should be granted to software modules

*Rationale:* We expect that there will be systems executing monitoring protocols (for

*Use Case:* Carrying out a monitoring protocol in parallel with other communication on an

*Supporting Material:* Standardized e-Gas monitoring concept for engine management systems of gasoline and diesel engines, V 2.0, 29.04.2004

RS\_BRF\_00251\_CC01 The Monitoring SW placed in the Complex Drivers SW can have access the

**Table 29: Coverage Criteria - Priority access to SPI bus**

**BSW module Requirements Justification**

SRS\_Spi\_12037, SWS\_Spi\_00002 SWS\_Spi\_00014, SWS\_Spi\_00093, SWS\_Spi\_00059

Priority access is defined in and provided by the SPI

Handler Driver

*Initiator:* AUTOSAR Safety Team

*Short Description:* Priority access to SPI Bus

*Date:* 23 Nov 2007

*Conflicts:* --

**Coverage Criteria of the Feature**

**ID Description**

**This item are covered as follows:**

RS\_BRF\_00251\_CC

01

*Importance:*

82 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 30: Coverage Justification - Priority access to SPI bus**

**3.7.2.1.3 [RS\_BRF\_00248] Testing and monitoring of I/O data and I/O HW**

**Description:** AUTOSAR shall allow the use of mechanisms for the testing and monitoring of

**Rationale:** To detect errors in measured sensor data or output actuator data, and to detect

The feature "Testing and monitoring of I/O data and I/O HW" is considered fulfilled if:

RS\_BRF\_00248\_CC01 The Monitoring SW placed in the Complex Drivers SW can perform test of

RS\_BRF\_00248\_CC02 The Monitoring SW placed in the Complex Drivers can directly perform

**Table 31: Coverage Criteria - Testing and monitoring of I/O data and I/O HW**

**Justification**

I/O HW elements as well as the safety-related values received/transmitted

the related A/D-Converter without disturbing a data acquisition related to

tests of the safety-related actuators (throttle, injectors) of the shut-off path.

have any impact on ADC drivers.

implement the necessary test procedures.

Support for ADC tests is ensured because it doesn't

The drivers dedicated to the injectors and the throttle actuator are Complex Drivers and therefore can

**Short Description:** Testing and monitoring of I/O data and I/O HW

using the I/O HW elements.

normal operation.

**Coverage Criteria Coverage Justification**

**Requirem ents**

failures in I/O HW.

--

**Coverage Criteria of the Feature**

**ID Description**

**These 2 items are covered as follows:**

**BSW module**

**Initiator:** Safety Team **Date:** 27.02.2006

**Importance:** High

**Use Case:** -- **Dependencies:** -- **Conflicts:** --

RS\_BRF\_00248\_CC

RS\_BRF\_00248\_CC

01

02

**Supporting Material:**

83 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 32: Coverage Justification - Testing and monitoring of I/O data and I/O HW**

**3.7.2.1.4 [RS\_BRF\_00301] Ability to make an AUTOSAR application compatible** 

**Short Description:** Ability to make an AUTOSAR application compatible to the e-Gas

**Description:** It must be possible for an application to respect the safety concept known

the E-Gas Monitoring Concept impossible. **Rationale:** A complete analysis has been done; the result is a small set of

Gas experts in the AUTOSAR safety team. **Use Case:** The e-Gas monitoring concept is a standardized automotive safety

**Supporting Material:** Standardized e-Gas monitoring concept for engine management systems of gasoline and diesel engines, V 2.0, 29.04.2004

The feature [RS\_BRF\_00301] Ability to make an AUTOSAR application compatible

RS\_BRF\_00301\_CC01 The arguments of the [RS\_BRF\_00243], [RS\_BRF\_00251],

RS\_BRF\_00301\_CC02 The e-Gas Monitoring SW placed in the Complex Drivers can access to the

RS\_BRF\_00301\_CC03 The e-Gas Monitoring SW placed in the Complex Drivers can access to the

RS\_BRF\_00301\_CC04 The e-Gas Monitoring SW placed in the Complex Drivers can access to the

**Table 33: Coverage Criteria - Ability to make an AUTOSAR application compatible to the e-Gas monitoring Concept**

[BRF00249], [BRF00250] are fulfilled.

raw values of the ADC inputs.

raw values of the DIO inputs.

raw values of the PWM inputs.

as e-GAS monitoring concept and to use the AUTOSAR standard.

Note: The E-Gas Monitoring Concept is standardized by the AKEGAS working group and not part of the AUTOSAR standard. It is used as an exemplary item here because it is a standardized automotive safety

The feature requires that AUTOSAR standard must not make the use of

requirements which cover the two main hypothesis considered by the e-

[RS\_BRF\_00248], [BRF00244], [BRF00245], [BRF00246], [BRF00247],

**to the e-Gas monitoring Concept**

concept.

concept.

monitoring concept

**Initiator:** AUTOSAR Safety Team

**Date:** 25 Jan 2008

**Coverage Criteria of the Feature**

**ID Description**

to the e-Gas monitoring Concept is covered if:

**Importance:** High

**Conflicts:**

84 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

SRS\_SPAL\_12063, SWS\_Adc\_00113

SRS\_Dio\_12352, SWS\_Dio\_00083

SRS\_Icu\_12436 SWS\_Ico\_00211, SWS\_Ico\_00342, SWS\_Ico\_00084, SWS\_Ico\_00344, SWS\_Ico\_00106, SWS\_Ico\_00345, SWS\_Ico\_00180, SWS\_Ico\_00181, SWS\_Ico\_00022, SWS\_Ico\_00048, ICU272, ICU265 SRS\_Icu\_12369 SWS\_Ico\_00021

**BSW module Requirements Justification**

RS\_BRF\_00301\_CC01 The features

**These 4 items are covered as follows**

RS\_BRF\_00301\_CC02 AUTOSAR\_SRS\_ADCDriver

RS\_BRF\_00301\_CC03 AUTOSAR\_SRS\_DIODriver

RS\_BRF\_00301\_CC04 AUTOSAR\_SRS\_ICUDriver

**Coverage Criteria Coverage Justification**

AUTOSAR\_SWS\_ADCDriver

AUTOSAR\_SWS\_DIODriver

AUTOSAR\_SWS\_ICUDriver

85 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 34: Coverage Justification - Ability to make an AUTOSAR application compatible to the e-Gas monitoring Concept**

AUTOSAR CP Release 4.3.0

[RS\_BRF\_00243], [RS\_BRF\_00251], [RS\_BRF\_00248], [BRF00244], [BRF00245], [BRF00246], [BRF00247], [BRF00249], [BRF00250] are fully covered.

ADC Drivers can provide raw data directly to the Complex Drivers

DIO Drivers can provide raw data directly to the Complex Drivers

ICU Drivers can provide raw data directly to the Complex Drivers

[SRS\_CoreTst\_14104] Core Register Test

Management/Protection Unit (MMU/MPU) [SRS\_CoreTst\_14110] Cache Controller

[SRS\_CoreTst\_14109] Memory

[SRS\_CoreTst\_14107] Core Address Generator [SRS\_CoreTst\_14108] Core Memory Interfaces

Modern microcontrollers for safety-relevant applications are highly complex devices. To ensure that the desired level of integrity is achieved by the microcontroller as part of a safety-relevant system, integration and use of functional safety mechanisms and

Microcontrollers must support the premise of the safety-relevant system, that the provided functionality can be trusted. Execution of Hardware Diagnostic mechanisms can support this premise. This chapter provides an overview of how hardware

The general objective of test by software is to detect failures in processing units which lead to incorrect results. Core Test performs test by software of processing

According to ISO 26262<sup>47</sup>, detection of failures in the following parts of the processing units are typically considered for the derivation of diagnostic coverage. The following table provides a preliminary mapping between ISO26262 and Core

**ID Processing unit parts Core Test SRS Requirements**

001 ALU Data Path [SRS\_CoreTst\_14106] Core ALU Test

-

-

<span id="page-85-0"></span>**4 Hardware Diagnostics**

measures in hardware and software is required.

<span id="page-85-1"></span>diagnostics are supported using AUTOSAR.

<span id="page-85-2"></span>units during microcontroller start-up and runtime.

**4.1.1 Fault Models**

002 Registers (general purpose registers bank, DMA transfer registers…),

> (Load/Store Unit, DMA addressing logic, memory

and bus interfaces)

005 Control Logic (Sequencer,

stack control)

classes

007 Other sub-elements not belonging to previous

coding and execution logic including flag registers and

<sup>47</sup> [ISO 26262-5, Annex D] Table D.1 Processing Units

006 Configuration Registers -

internal RAM

003 Address calculation

**4.1 Core Test**

Test requirements.

86 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 35: Mapping between Processing Unit parts and Core Test requirements**

004 Interrupt Handling [SRS\_CoreTst\_14105] Core Interrupt and

Exception Detection

<span id="page-86-0"></span>The Core Test Driver is an AUTOSAR Basic Software Module which accesses the microcontroller core directly without intermediate software layers. It is located in the

The Core Test Driver provides several tests to verify dedicated core functionality like e.g. general purpose registers or Arithmetical and Logical Unit (ALU). Furthermore, the Core Test Driver provides services for configuring, starting, polling, terminating and notifying applications about Core Test results. It also provides services for

The Core Test Driver can be used during ECU power-up and during application runtime. However it is assumed that each hardware functional block of the core

If the execution of the Core Test Driver is to be embedded into a system safety architecture concept, then it is up to the user of the Core Test Driver to choose a suitable test combination and scheduled execution order to fulfill the safety

Core Test reports errors in dedicated memory and bus interfaces (e.g. Tightly Coupled Memories, caches, systems bus) and dedicated supporting functionality (e.g. interrupt

Errors inside the CPU (e.g. ALU, Prefetch queue, registers) cannot be reliably reported

1. Transient faults are not covered by Core Test. The Core test can be used to detect static hardware errors during power-up and at runtime. Transient faults and intermittent faults are not covered and cannot be

2. Core Test implementations may be limited to execution during start-up/power-up. Core Test requires exclusive access to local core resources to avoid unwanted behavior and interference between test and application during runtime. Currently, there is no resource managing entity in AUTOSAR upper layers to

3. Test results are only available to the core which executes Core Test. MCAL drivers intentionally miss the ability of accessing test results being executed on other cores. Currently, there is no test managing entity in AUTOSAR

<span id="page-86-1"></span>under test can be accessed by the Core Test Driver exclusively.

controller) to the diagnostic event manager (DEM) as production errors.

<span id="page-86-2"></span>to DEM, as these faults affect the correct operation of the Core itself.

**4.1.2 Description**

Abstraction Layer (MCAL).

returning test results in a predefined way.

**4.1.3 Detection and Reaction**

requirements of the system.

**4.1.4 Limitations**

reliably detected by Core Test.

support exclusive access to shared resources.

upper layers to handle test result processing. 4. Core Test cannot report detected faults reliably.

87 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

Faults within the CPU itself (e.g. ALU, MAC, Registers) cannot be reliably reported to DEM, as they are being processed by the same faulty CPU.

**4.1.5 References to AUTOSAR Documents**

<span id="page-87-0"></span>**Source:** Requirements on Core Test, V1.4.0, R4.2 Rev 1

components.

components

**[SRS\_CoreTst\_14106] Core ALU Test Shall Be Available**

components.

⌈

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02224)

⌋( RS\_BRF\_02224)

⌋(RS\_BRF\_02224)

**Available**

⌈

⌈

**[SRS\_CoreTst\_14104] Core Register Test Shall Be Available**

*Description:* Shall support test according the automotive standard.

*Use Case:* Part of Core test strategy to detect failures of the Core.

*Rationale:* The automotive standard requires testing of all critical Core

**[SRS\_CoreTst\_14105] Core Interrupt and Exception Detection Tests Shall Be** 

*Rationale:* The automotive standard requires testing of all critical Core

*Description:* Shall support test of 'coding and execution including flag

*Rationale:* The automotive standard requires testing of all critical Core

registers' as suggested by the automotive standard.

*Description:* Shall support test according to the automotive standard.

88 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**[SRS\_CoreTst\_14107] Core Address Generator Test Shall Be Available**

**[SRS\_CoreTst\_14108] Core Memory Interfaces Test Shall Be Available**

automotive standard

components

components

standard.

components.

*Description:* Shall support test of 'address generation' as suggested by the

*Rationale:* The automotive standard requires testing of all critical Core

*Description:* Shall support Bus test as suggested by the automotive standard *Rationale:* The automotive standard requires testing of all critical Core

**[SRS\_CoreTst\_14109] Memory Management/Protection Unit (MMU/MPU) Test** 

*Description:* Shall support MMU/MPU test as suggested by the automotive

*Rationale:* the automotive standard requires testing of all critical Core

⌈

⌈

⌈

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02224)

**Shall Be Available**

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02224)

⌋( RS\_BRF\_02224)

89 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

components. Cache controller, although not explicitly covered by the automotive standard is a standard component of the

multi master systems shall be available. The caller has to handle the state of the shared resource. Saving/restoring the state prior to the call to API in NOT handled by the test itself,

interfaces are shared with external masters, e.g. DMA. These shared resources need to be made exclusively available for testing purposes. The test can then freely manipulate them, e.g. change to test mode if supported, etc. without conflicting with

to the DEM except faults detected inside the CPU itself (e.g. ALU, MAC, Registers etc.) which cannot be reliably reported.

**[SRS\_CoreTst\_14110] Cache Controller Test Shall Be Available**

standard.

Core.

*Description:* Shall support Bus test as suggested by the automotive

*Rationale:* The automotive standard requires testing of all critical Core

**[SRS\_CoreTst\_14123] Shared Resources to Be Tested Shall Be Made** 

*Description:* A mechanism for requesting and releasing shared resources in

*Rationale:* In Cores some resources such as tightly coupled memory

but rather a task of the caller.

the rest of the application.

**[SRS\_CoreTst\_14117] Faults Shall Be Treated as Production Errors**

⌈

⌈

⌈

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Exclusively Available to Test**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01472,RS\_BRF\_01232)

⌋(RS\_BRF\_02024,RS\_BRF\_02168)

⌋( RS\_BRF\_02224)

90 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

*Description:* The Core test module shall report detected faults inside the core

*Rationale:* React and reconfigure system according to resource availability.

[SRS\_RamTst\_13822] A Test

[SRS\_RamTst\_13823] A Test

[SRS\_RamTst\_13824] A Test

algorithm with low coverage shall be

algorithm with medium coverage shall

algorithm with high coverage shall be

The following references to the ISO26262 standard are related to the aspects of test

013 Part 5: [Table D.1] Specific semiconductor elements – Processing units

**Table 36: ISO26262 Core Test References**

The general objective of RAM Test is to detect permanent failures which can cause

According to ISO 26262<sup>48</sup>, detection of the following failures in the volatile memory is typically considered for the derivation of diagnostic coverage. The following table provides a preliminary mapping between ISO26262 and RAM Test requirements.

available

available

-

be available

**ID Failure Modes of Volatile Memory RAM Test SRS Requirements**

<span id="page-90-0"></span>**4.1.6 References to ISO26262**

010 Part 5: [D.2.3.1] Self Test by software

012 Part 5: [Table D.4] Processing Units

011 Part 5: [Table D.13] Combinatorial and sequential logic

by software for Processing Units.

<span id="page-90-2"></span>corruption in the volatile memory.

**4.2.1 Fault Models**

001 Low Coverage (60%):

002 Medium Coverage (90%):

003 Medium Coverage (90%):

004 High Coverage (99%):

005 High Coverage (99%):

Stuck-at for data, addresses and control interface, lines and logic.

d.c. fault model for data, addresses (includes address lines within same block and inability to write to cell) and

d.c. fault model for data, addresses (includes address lines within same block and inability to write to cell) and

control interface, lines and logic

control interface, lines and logic

<sup>48</sup> [ISO 26262-5, Annex D] Table D.1 Volatile Memory

Soft error model for bit cells

Soft error model for bit cells

*ID ISO26262 Reference*

<span id="page-90-1"></span>**4.2 RAM Test**

91 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 37: Mapping between Volatile Memory Failure Modes and RAM Test requirements**

<span id="page-91-0"></span>The RAM Test Driver is an AUTOSAR Basic Software Module which accesses the microcontroller RAM directly without intermediate software layers. It is located in the

The RAM Test driver performs a test of the physical health of the RAM cells, it is not intended to test the contents of the RAM. Furthermore, RAM used for registers is

Different algorithms exist to test RAM. They target different sets of fault models, achieve different coverages, result in different runtimes and are either destructive or non-destructive. Coverage also depends on the underlying physical RAM

An ECU safety analysis must be performed to determine which RAM Test diagnostic coverage rate (Low, Medium or High) is required. Appropriate RAM Test algorithms and further configuration parameters are then selected at compile time. At run time, the application software may choose between the compiled algorithms (and between

The RAM Test driver supports synchronous test methods called "foreground test" and asynchronous tests called "background test". During the execution of a RAM test

During the execution of non-destructive tests, the RAM Test module saves the contents

RAM Test can be used to detect static hardware errors during power-up and at runtime. Transient faults and intermittent faults are not covered and cannot be

shall be allowed to modify the RAM area under test The RAM Test module cannot ensure data consistency (e.g. during NMI, DMA transfers, multiple active cores in a Multicore system). Therefore the execution of RAM Test may be limited to the

During the execution of destructive tests, the contents of RAM area under test are

2. During the execution of a RAM test algorithm, no other software and hardware

<span id="page-91-2"></span>RAM Test reports errors to the diagnostic event manager (DEM) as production errors.

<span id="page-91-1"></span>algorithm, no other software shall be allowed to modify the RAM area under test.

of the RAM area under test and restores the original contents thereafter.

**4.2.2 Description**

Abstraction Layer (MCAL).

also tested.

architecture.

further parameters).

**4.2.3 Detection and Reaction**

1. Transient faults are not covered by RAM Test.

power-up/sleep/shutdown phase of a microcontroller.

3. Destructive tests cause corruption of contents in memory under test.

**4.2.4 Limitations**

reliably detected by RAM Test.

not saved by the RAM Test module.

92 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

coverage tests are required, e.g. if system has safety goals with

coverage tests are required, e.g. if the latent fault metric of ISO 26262 for the ASIL level of the safety goals of a system can be

<span id="page-92-0"></span>**4.2.5 References to AUTOSAR Documents**

**Source:** Requirements on RAM Test, V2.0.1, R4.2 Rev 1

*Rationale:* Detect permanent faults in RAM.

⌋(RS\_BRF\_00129, RS\_BRF\_02224,RS\_BRF\_01472)

shall be available.

D.2.5.2 and D.2.5.3

shall be available.

D.2.5.2 and D.2.5.3

*Rationale:* Detect permanent faults in RAM.

⌋( RS\_BRF\_00129, RS\_BRF\_02224,RS\_BRF\_01472)

⌈

*Type:* New

*Dependencies:* --

*Type:* New

*Dependencies:* --

**available**

⌈

**[SRS\_RamTst\_13822] A Test algorithm with low coverage shall be available**

low ISO 26262 ASIL rating only.

*Description:* A test algorithm, which fulfils a diagnostic coverage of 60 %

*Use Case:* Support of EOL, quick start-up tests and where low diagnostic

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1,

**[SRS\_RamTst\_13823] A Test algorithm with medium coverage shall be** 

*Description:* A test algorithm, which fulfils a diagnostic coverage of 90 %

*Use Case:* Support of EOL, start-up tests and where medium diagnostic

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1,

achieved with medium coverage.

93 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

and where high diagnostic coverage tests are required, e.g. if

models and fault coverage) diagnostic capability for permanent faults in RAMs to enable fulfillment of the latent fault metric

system has a safety goal with high ISO 26262 ASIL rating.

**[SRS\_RamTst\_13824] A Test algorithm with high coverage shall be available**

shall be available.

D.2.5.2 and D.2.5.3

*Rationale:* Detect permanent faults in RAM.

⌋( RS\_BRF\_00129, RS\_BRF\_02224,RS\_BRF\_01472)

**requirements of the different ASIL levels of ISO 26262.**

ISO 26262.

D.2.5.2 and D.2.5.3

*Description:* A test algorithm, which fulfils a diagnostic coverage of 99 %

*Use Case:* Support of EOL, diligent start-up, shut-down or runtime tests

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1,

**[SRS\_RamTst\_13825] The RAM Test Module shall be usable to comply with** 

*Description:* The RAM Test Module shall provide and document (fault

*Rationale:* Usability of AUTOSAR for systems which need to comply with

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1,

targets of ISO 26262 for the different ASIL levels.

⌈

⌈

RAM Test.

*Type:* New

*Dependencies:* --

*Type:* New

*Use Case:* -- *Dependencies:* --

<span id="page-93-0"></span>⌋(RS\_BRF\_02048,RS\_BRF\_02064)

*ID ISO26262 Reference*

**4.2.6 References to ISO26262**

015 Part 5: [D.2.5.1] RAM Pattern test 016 Part 5: [D.2.5.3] RAM March test 012 Part 5: [Table D.6] Volatile Memory

94 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

**Table 38: ISO26262 RAM Test References**

013 Part 5: [Table D.1] General semiconductor elements – Volatile Memory

The following references to the ISO26262 standard are related to the aspects of

<span id="page-94-0"></span>**5 Appendix**

**Abbreviation /** 

**Acronym:**

<span id="page-94-1"></span>**5.1 Acronyms and abbreviations**

HARA Hazard Analysis

**Description**

HAZOP Hazard & Operability Analysis SEooC Safety Element out of Context

ASIL Automotive Safety Integrity Level

IOC Inter-OS-Application Communicator

MSTP Microcontroller Specific Test Package

EMC Electromagnetic Compatibility

CRC Cyclic Redundancy Check

FTTI Fault Tolerant Time Interval

HTM Hardware Test Manager

DMA Direct Memory Access

TP Transport Protocol BIST Built In Self Test

*<Used acronyms and abbreviations not contained in the AUTOSAR glossary>*

HTMSS Hardware Test Manager on Startup and Shutdown

95 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -

<span id="page-95-0"></span>**5.2 Related Documents** 

[2] Specification of Operating System

[4] Layered Software Architecture

[3] Requirements on AUTOSAR Features

[5] Specification of Watchdog Manager

[7] Specification of Module E2E Transformer

[8] General Specification on Transformers

[12] Specifications of Safety Extensions

[13] Specification of ECU Configuration

[16] Specification of Core Test

[17] Requirements on Core Test

[19] Requirements on RAM Test

[18] Specification of RAM Test

[14] Technical Safety Concept Status Report

[15] Explanation of Error Handling on Application Level

[20] Specification of Synchronized Time-Base Manager

[9] Specification of ECU State Manager

[1] ISO26262 International Standard, First edition 2011-11-15

[6] Specification of SW-C End-to-End Communication Protection Library

[10] Specification of ECU State Manager with fixed state machine

[11] Functional Safety analysis of an exemplary system using AUTOSAR

96 of 96 Document ID 664: AUTOSAR\_TR\_OverviewOfFunctionalSafetyMeasuresInAUTOSAR - AUTOSAR confidential -