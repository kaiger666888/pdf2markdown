Editorial changes

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Finalized for Release 4.1

Editorial changes

Initial release

 minor corrections / clarifications / editorial changes; For details

 minor corrections / clarifications / editorial changes; For details

**Document Title** Explanation of Error Handling

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

**Document Identification No** 378

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

on Application Level

1 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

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

2 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

8.12.3 Application level vs. BSW [...................................................................](#page-42-3) 43 8.12.4 AUTOSAR References [.......................................................................](#page-43-0) 44

8.13 Timing Protection [.......................................................................................](#page-44-0) 45

9 [Aspect mapping.................................................................................................](#page-47-0) 48

10 Terminating and restarting partitions [.................................................................](#page-52-0) 53

10.1 Introduction [................................................................................................](#page-52-1) 53

10.2 Rationale – [Use Cases...............................................................................](#page-54-0) 55

10.3 [Approach for Terminating and Restarting Partitions...................................](#page-57-0) 58

10.4 [Integrator Responsibility.............................................................................](#page-76-0) 77

10.3.1 [OS features.........................................................................................](#page-57-1) 58 10.3.2 [Going from OS-Applications](#page-61-0) to partitions ............................................ 62 10.3.3 [Sequence diagram for termination and restart of a partition](#page-74-0) ............... 75 10.3.4 [Support for Use Cases........................................................................](#page-75-0) 76 10.3.5 [Consistency Aspects...........................................................................](#page-75-1) 76

10.2.1 [Use Case 1: Software Partitioning \[UC1\]](#page-54-1) ............................................ 55 10.2.2 [Use Case 2: Application-level Error Handling \[UC2\]](#page-55-0) ........................... 56

10.1.1 Automotive [Applications......................................................................](#page-53-0) 54 10.1.2 [Software Partitioning & Error Containment Regions](#page-53-1) ........................... 54

9.1 [Mapping to FDIR process and Error Model](#page-47-1) ................................................ 48 9.2 [Mapping to implementation level................................................................](#page-50-0) 51

8.13.1 Description [..........................................................................................](#page-44-1) 45 8.13.2 Applicability [.........................................................................................](#page-44-2) 45 8.13.3 Application level vs. BSW [...................................................................](#page-44-3) 45 8.13.4 AUTOSAR References [.......................................................................](#page-45-0) 46

5 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**Known Limitations**

There are no known limitations.

6 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

The purpose and aim of this document is to survey application level error handling mechanisms common in the automotive industry and available for use with AUTOSAR. This includes both handling of errors at the application level and handling

Error handling in this context refers to the complete handling chain, i.e., detection, isolation/identification and recovery. A set of error handling mechanisms useful for automotive systems is presented, which cover all three phases of error handling. Each mechanism is first described in a high-level manner, describing applicability for error handling and technical aspects. Then, AUTOSAR functionality related to the mechanism is reviewed and it is detailed where in an AUTOSAR system the mechanism is implemented or supported. Consequently, the list of mechanisms includes both mechanisms fully (or partially) supplied by AUTOSAR and mechanisms that should be implemented at SW-C-level by application developers, if incorporated into the system. Note that the set of mechanisms covered is not complete and limited to mechanisms that can be implemented for systems built on AUTOSAR release 4.0. Alternate and additional mechanisms are possible and future releases of AUTOSAR may enable even more error handling functionality. Also, this document does not prescribe the use of any mechanisms – the decision is of course solely up to the

This document is intended as a description of possible mechanisms and is primarily aimed at application/SW-C developers. However, it can also be of use to developers of BSW-modules. Focus is on random faults, not on systematic design faults (such as SW bugs). Examples of such faults include HW faults affecting the application, communication or peripheral devices. It focuses on errors most suitably handled by SW-Cs, not covering error handling within or below the RTE, such as COM and OS

<span id="page-6-0"></span>**1 Introduction**

of application level errors.

application developers and integrators.

error handling.

7 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

This document is related to many other documents published within AUTOSAR, especially those handled by the AUTOSAR Functional Safety team. The purpose of this document is not to replace any of these other documents, but to view the work done in other work packages from an application developer's point of view. Consequently there is a significant amount of overlap between this document and

For each mechanism a list of related AUTOSAR documentation is presented, which forms the explicit relation between this document and other AUTOSAR documents.

Information about functional safety mechanisms and measures is distributed throughout the AUTOSAR specification documents. Unless one knows how functional safety mechanisms are supported and where the necessary information is specifically located, it is difficult to evaluate how a safety-relevant system can be

The AUTOSAR document "Overview of Functional Safety Measures in AUTOSAR" summarizes the key points related to functional safety in AUTOSAR, explains how functional safety mechanisms and measures can be used and references the respective documents. Furthermore, it helps to establish a mapping between

other documents, which shows the maturity reached within AUTOSAR.

ISO26262 requirements and AUTOSAR measures and mechanisms.

<span id="page-7-0"></span>**2 Relation to other documents**

implemented using AUTOSAR efficiently.

8 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

<span id="page-8-0"></span>**3 References**

<span id="page-8-1"></span>[2] Specification of RTE AUTOSAR\_SWS\_RTE

AUTOSAR\_SWS\_OS

AUTOSAR\_SWS\_COM

<span id="page-8-3"></span>[1] Software Component Template

<span id="page-8-8"></span>[3] Specification of Operating System

<span id="page-8-2"></span>[4] Specification of Communication

AUTOSAR\_SWS\_COMManager

<span id="page-8-9"></span>[5] Specification of Communication Manager

<span id="page-8-11"></span>[7] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

<span id="page-8-7"></span>[10]Specification of Watchdog Manager AUTOSAR\_SWS\_WatchdogManager

<span id="page-8-4"></span>[11]Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager

<span id="page-8-5"></span>[13]Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager

AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_TR\_Glossary

<span id="page-8-15"></span>[16]Glossary

<span id="page-8-10"></span>[14]Specification of Basic Software Mode Manager

[15]General Requirements on Basic Software Modules

<span id="page-8-6"></span>[12]Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-8-12"></span>[8] Specification of Function Inhibition Manager AUTOSAR\_SWS\_FunctionInhibitionManager

<span id="page-8-14"></span>[9] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-8-13"></span>[6] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager

AUTOSAR\_TPS\_SoftwareComponentTemplate

9 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

[17]Layered Software Architecture

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_SWS\_CoreTest

March 2004

<http://www.easis-online.org/>

<span id="page-9-2"></span>[20]Specification of Flash Test AUTOSAR\_SWS\_FlashTest

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-9-3"></span>[19]Specification of Module Core Test Driver

Report TR 85.5, Tandem, 1985.

<span id="page-9-1"></span>[18]Specification of SW-C End-to-End Communication Protection Library

<span id="page-9-0"></span>[21]Algirdas Avizienis, Jean-Claude Laprie, Brian Randell, and Carl Landwehr, "Basic Concepts and Taxonomy of Dependable and Secure Computing", *IEEE Transactions on Dependable and Secure Computing,* Vol. 1, No. 1, January-

[22]Jim Gray, "Why Do Computers Stop and What Can We Do About It", Technical

[23]ISO CD 26262-1 Road vehicles – Functional Safety – Part 1: Glossary

<span id="page-9-4"></span>[24]EASIS Deliverable D1.2-8, "Fault management framework"

10 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

in this document, including descriptions of the terms fault, error, failure, a description of the FDIR (Fault Detection, Isolation and Recovery) process, and a description of various failure modes. If you are familiar with the concepts in the area of dependable systems, you can browse through this part rather

document. The assumptions concern for example existence of some basic dependability mechanisms

have considered to be the most important ones from

mechanisms listed in the subsequent chapters are all categorized according to their respective applicability

mechanisms provided or supported by AUTOSAR. for implementing application-level error handling. Each mechanism has a high-level description, a discussion on applicability, a discussion on

implementation level (application vs. BSW) and an overview of the available AUTOSAR concepts and services that can be used for this type of mechanism.

mechanisms and the mapping of these to the FDIR process, error models and implementation level.

an automotive application point-of-view. The

Depending on the familiarity of the reader to the various terms and definitions used in the area of dependable systems, some parts of the document can be flipped through quite quickly or even skipped. If you are very familiar with the area of dependable system, you might even go to Section [9](#page-47-0) directly. In [Table 4-1](#page-10-1) you will find a summary of the subsequent chapters in order to identify which parts are of most interest to you.

**Table 4-1: Overview of the contents of the remainder of this document.**

[5](#page-12-0) [Terms and definitions](#page-12-0) This section contains an overview of the terms used

[6](#page-15-0) [Scope](#page-15-0) This section describes the assumptions made in this

[7](#page-16-0) [Error model](#page-16-0) This section describes the types of errors that we

[8](#page-19-0) [Error handling mechanisms](#page-19-0) This section lists and describes the error handling

[9](#page-47-0) [Aspect mapping](#page-47-0) This section provides an overview of the presented

to the handling of these errors.

quickly.

in the BSW.

<span id="page-10-0"></span>**4 Guide to the document**

<span id="page-10-1"></span>**Section Description**

11 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

This section describes an approach for incorporating termination and restart capabilities of partitions in AUTOSAR R4.0. This section is more AUTOSAR specific than other parts of this document and

collects all descriptions and notes on error handling

at the level of partitions within AUTOSAR.

[10](#page-52-0) [Terminating and](#page-52-0)  [restarting partitions](#page-52-0)

12 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

The fundamental concepts and terms of dependability used in this document are adopted directly from [\[21\].](#page-9-0) This section contains a short overview of the main terms and definitions used for dependable systems. It should be noted here that the word "system" is used in a very wide sense in this context. A system can denote anything from a single SW-C to a complete vehicle with multiple networks and ECUs. However, as the document is aimed at application level error handling, a system in the rest of the document should denote a software application, potentially consisting

The term *dependability* is defined as "the trustworthiness of a system such that reliance can justifiably be placed on the service it provides". This means that a dependable system is one upon which the user (either human or non-human) can place its trust in that the services provided by the system are correct. The dependability of a system is characterized by a set of *attributes*, compromised by a

The dependability *attributes* characterize, and profile, the dependability of a given system. Some examples of attributes are *availability*, *reliability*, *safety*, *confidentiality*,

During the construction and the operation of a system (here used in a wide sense – a system can be any bounded entity, such as an entire ECU or a single SW-C), events may occur which reduce the trustworthiness of the system by introducing *faults* into the system. A fault is a transient or permanent change of the system such that its integrity deviates from the expected correct integrity. During system operation, faults may prevent the system from providing its intended service. These faults may be from an internal source (such as software defects) or an external source (such as external disturbances or aging of components). The events that may reduce the

The mere presence of faults is, however, not sufficient to reduce the dependability of a system. A fault must be activated, i.e., the part of the system in which the fault is located must be exercised in some way during system operation (e.g., faulty code must be executed, defective memory locations must be read, etc.). If this happens, the result may be an *error*. If a fault is viewed as a disease, an error can be said to be a symptom of that disease. An error is defined as an erroneous (soft) state in the system, i.e., the state is different from the state the system would have had if the fault had not been present. An error which is activated may cause other errors to occur in

dependability of a system are referred to as the *impairments* of dependability.

the system. This process is called *error propagation*.

system no longer provides its specified functionality.

of multiple SW-Cs, possibly mapped over a set of (distributed) ECUs.

set of *impairments*, and achieved and analyzed by a set of *means*.

<span id="page-12-0"></span>**5 Terms and definitions**

<span id="page-12-1"></span>**5.1 Basic dependability terms**

*integrity*, and *maintainability*.

13 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

If errors propagate beyond the system barrier, i.e., if they are visible to the environment of the system, the error transforms into a *failure*, which means that the

The causality chain, *fault error failure*, is also recursive in nature. Thus, a failure of one system is perceived as a fault by the enclosing system (i.e. the former is a

sub-system of the latter). For instance, a failure in a specific software component can

… failure fault error failure fault … The methods used to achieve and analyze the dependability of a system are called the *means* of dependability. The purpose of this document is to document and investigate the means provided by AUTOSAR for the disposal of application

Note that this document covers mechanisms which are active during system operation. It does not cover means such as processes and methodologies for achieving functional safety, as these apply during system development rather than

The process of handling faults during system operation is often referred to as FDIR,

**Detection:** The crucial first step in handling a fault is of course to become aware that it has occurred. Without this *detection*, no further activities can be performed. When it comes to detection, the original fault is often very hard to detect. What can be detected are the effects of the fault, that is, errors. These are detected by monitoring

Errors may propagate and generate consecutive faults which in turn may result in new errors, e.g., an erroneous data value is used as a pointer and causes a memory access violation, which may create an erroneous value in another data value if a value is written to the erroneous memory location. Most mechanisms used for detection of errors allows the system to perform some action to find out more regarding the source of the error (isolation) and to issue corrective or compensating actions (recovery). Ideally, detection is done before the error has propagated any further, thus making it possible to stop further propagation. However, in most cases additional recovery actions are needed, such as stopping the offending component or

be seen as a fault in the overall application (consisting of a set of SW-Cs).

**5.2 Fault Detection, Isolation and Recovery (FDIR)**

Errors can manifest in different ways. The main manifestations are

3. erroneous sequence or execution order (program flow errors).

4. erroneous access to system resources, such as memory

which stands for Fault Detection, Isolation, and Recovery.

1. erroneous values in the system (data errors),

2. erroneous execution time (timing errors),

reconfiguring to alternate functionality.

Therefore, we get the following sequence:

developers for implementing error handling.

<span id="page-13-0"></span>system operation.

the state of the system.

14 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**Isolation:** Once a fault (or error) has been successfully detected, damage assessment and damage control needs to be performed, i.e. there is a need for *isolation*. During isolation, efforts are made to find the root cause for the erroneous state in the system, and information (e.g. regarding the spread and cause of the error) is gathered for subsequent use during error recovery. It may not always be possible (or practical) to find the root cause of the erroneous state. Note that isolation

in this document refers to isolating the source of the errors, such that recovery is possible. It does not refer to isolation of specific components of a system with the purpose of stopping errors from propagating. In a sense, the word *identification* may have been a better choice, but as the commonly used word in descriptions of the

**Recovery:** When the isolation is complete, *recovery* actions will be initiated. These actions aim at transferring the system into a controlled state, which can be a completely recovered state where nominal service is provided, or a safe degraded state where a limited or no service is provided. The better the isolation results are,

If recovery is not successful, a failure may occur, i.e., the system is in an uncontrolled

FDIR process is *isolation* we will use it here.

the better the recovery actions can perform.

state and its service is not defined.

15 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

This document concerns error handling from an application's point of view. That is, it describes mechanisms for detection, isolation and recovery at application level, as well as mechanisms that can handle faults relevant for applications (e.g. memory

The focus is on handling of errors which mainly are the effects of random external faults. Even though systematic faults (i.e. design faults) can manifest themselves in the same way as external faults, these are not the primary target of this document. The handling of systematic faults is related to development (e.g., processes, design methodologies, and debugging) rather than error handling during system operation.

Error handling in AUTOSAR is not restricted to application level error handling. The BSW has a number of built-in error handling mechanisms which are able to provide e.g. reliable communication, synchronization, etc. However, these mechanisms will

<span id="page-15-0"></span>**6 Scope**

access violations or timing violations).

not be described in this document.

16 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Design of dependable systems is based on a systematic analysis of potential faults (*fault models*) i.e., a set of postulated faults, derived from the operating environment of the system, which helps the designer or user to predict the consequences of these fault and define mechanisms for handling (detect, recover from etc.) those particular

Faults can manifest on all levels of a system, from pure random HW faults (e.g., bitflips) to SW (e.g., design defects) and faults in the interaction between components (e.g., incomplete interface specifications). Similarly faults are introduced throughout the design process (requirements, analysis, design, implementation, etc.). As this document is aimed at *application level* error handling focus is on errors that are expected to be handled by AUTOSAR SW components, either because application level knowledge is needed for the FDIR process, or because they have propagated from lower layers. Note that some errors of those types considered in this document can be handled by the BSW, but some may propagate to the application level and

It is important to note that the focus is on handling of errors, which are the effects of faults. Even though design faults can manifest themselves in the same way as external faults, these are not the primary target of this document. The handling of

This document only considers error handling during operation. Techniques for faultavoidance and fault-removal through rigorous or formalized development processes

The focus is mainly on random external faults, i.e., faults whose appearance can be modeled as a random process. However, this does not mean that the presented mechanisms cannot handle systematic faults, as the consequences of such faults (the errors) can manifest the same way as random faults. Both transient and permanent faults are considered, where some mechanisms are more suitable for one

As only SW mechanisms are considered in this documents it is actually *errors* that are detected, and not faults directly. Consequently the term *error model* will be used throughout the rest of the document instead of fault model. As errors are faults that have been activated and propagated, a single error can (theoretically) have many

To simplify the discussion, error models have been divided into a number of broader error classes as seen from [Table 7-1.](#page-17-0) These classes were chosen as they are easily mapped onto SW mechanisms. However, it is important to note that the error models are interrelated. An erroneous data value used in a branch instruction may propagate and become a program flow error, which may delay (or change) the output of the

execution causing for instance a late response, i.e., a timing error.

design faults is related to debugging rather than error handling.

<span id="page-16-0"></span>**7 Error model**

must therefore be handled there..

possible root causes, i.e., faults.

are not in scope.

or the other.

faults.

17 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

parameter, variable or message. The source of the error can be either internal (e.g., SW defect) or external (e.g.,

Handling of data errors can break a causality chain that would lead to subsequent errors that are more complicated

actual program flows different than expected, possibly leading to missed, wrong or superfluous operations being carried out. The source of the program flow error can be both

the system designer can partition the SW and restrict access to resources from the partition, e.g., memory access. When a component tries to access a resource in another partition without the proper access rights an *access violation* occurs.

Access errors can be the result of a data or program flow

critical when the delivery time has an effect on the correctness/usefulness of the communication. A *timing error* can be a message being delivered early, late or missing

The last type of timing error, omission, is of special interest and is sometimes referred to as crash or fail-silent behaviour (note that it may be impossible to distinguish between crash, which is an uncontrolled state, and fail-silence, which is a

Timing errors also refer to execution time, where strict deadlines can be defined on how long a component is

malfunctioning sensor, other faulty SW-component).

to handle, such as program flow or access violations.

internal (SW defects) and external (data errors).

error, e.g., an invalid program counter or pointer.

**Table 7-1: Considered error types**

Data A *data error* is characterized by an erroneous value of a

Program flow *Program flow errors* (also "control flow errors") manifest as

Access For increased separation between executing components

Timing A communication (message, function invocation, etc.) is time

completely (omission).

allowed access to the CPU.

controlled state).

<span id="page-17-0"></span>**Error Type Description**

18 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

using some means of communication one differentiates between *symmetric* and *asymmetric* errors. In the symmetric case all receivers receive the same (erroneous) value. When the component can fail by sending *different* values (all of

This error model is sometimes also referred to as the Byzantine model, which implies that no assumptions whatsoever are made on the behaviour of a malfunctioning component. Byzantine errors can only be detected by use of redundant components exchanging values to reach a

which may be valid) the error is said to be asymmetric.

Asymmetric When errors propagate from one SW-component to another

Since the scope of the document is limited to errors handled at the application level, not all error types are considered for the mechanisms presented in Section [8.](#page-19-0) The

 **Communication Errors:** These errors are not included since it is assumed that reliable communication is available to SW-Cs. The only communication errors possible would then be caused by design faults, i.e., bugs in SW-Cs. Note that SW-Cs are still expected to handle communication errors that are

reported from COM, or COM is configured to handle the error in the BSW.

 **Deadlocks and livelocks:** Deadlock and livelock situations are detected by watchdog mechanisms in the BSW and are thus not considered further in this document. These situations can of course lead to other timing errors which can be detected at application level. In that case, applications can deal with the effects of deadlock or livelock situations, but not necessarily the root cause

 **Occurring faults and errors in instruction code:** At application level, it is in general impossible to detect instructions which have become faulty as a result of a fault in the storage medium or the internals of the processor. However, such faults in most cases result in illegal instructions which are detected when the processor attempts to execute them. If the resulting instruction is a legal one, it is likely this will instead transform to other types of errors in the system (e.g. data errors, timing errors, etc.) which could then be detected and handled by other means, such as those described in this document. In the BSW, there are components for testing the core of the processor, the flash memory and the RAM. These may detect anomalies which could lead to instruction code

common result.

following error types are **not** considered explicitly:

of these situations.

errors.

19 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

This section describes a number of mechanisms on a high, conceptual level. These mechanisms can be used by application developers to incorporate error handling in

Each mechanism is classified as being applicable or not applicable to a certain error type (as defined in Section [7\)](#page-16-0). If a mechanisms is *applicable* this indicates that the mechanism is suitable for use to detect (or isolate or recover from) a specific set of errors. It is important to note that it *does not* imply that all errors of a specific type are detected. Each mechanism needs to be tuned to detect the specific errors required,

Some mechanisms are only *partially applicable* if they can be used in a straightforward manner in conjunction with some other mechanisms. For instance, when detecting that the value received from a sensor is wrong a substitute (safe) value can be used instead as a form of recovery. However, this only partially solves the recovery from the failed sensor, additional mechanisms are needed as well to fully recover, e.g., re-initialization of sensor. Partially applicable mechanisms are also

When a mechanism is *not applicable* it means that the mechanism does not have straightforward use for the specific step and error model. In some cases modifications could potentially give the mechanism some utility, but a better option

Note that some of the mechanisms listed below may have side-effects, such as memory access patterns and timing behaviour of the system. Especially the timing behaviour may be affected and this needs to be explicitly addressed by the designer, such that all timing characteristics of the system are known, both during normal

Note also that even if many mechanisms are described, it is not always needed to combine different mechanisms, and mechanisms may even interact badly with other

and may only be able to handle a subset of the errors in an error class.

<span id="page-19-0"></span>**8 Error handling mechanisms**

marked as applicable.

most likely exists.

<span id="page-19-1"></span>mechanisms.

<span id="page-19-2"></span>**8.1.1 Description**

operation and during error handling.

single value, and ii) comparing multiple values.

**8.1 Plausibility checks**

the description or in the realization of applications.

20 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

One of the most common ways to incorporate application specific knowledge is to construct monitors which check that the current value of a variable or a set of variables maintains some predefined condition, i.e., that they are plausible. A plausibility check is a predicate defined over set of variables in the application that can be checked dynamically at run time. The values that are being checked may represent values used for calculations, state values, or other kinds of values. Plausibility checks come in mainly two different flavours: i) checking the validity of a

**Checking the validity of a single value.**. As the name suggests, checks are made for the validity of a value, i.e., if the value falls in a range of "good" values, if it follows a known pattern or behaviour etc. Such discrimination can typically only be made using specific knowledge regarding the application and/or its environment, such as

Checks can be of range type (within a range or set of "good" values) or of differential nature (change from previous value, less than etc). Differential changes can additionally be temporal, where the periodicity of the check can add additional conditions (speed cannot change more than x km/h within time T). Here further

**Comparison of multiple values.** Checking the validity of a set of single values may bring that all values are valid. However, performing a comparison across all values in the set may reveal errors which otherwise would be missed, by detecting that a given combination of seemingly valid values is not plausible. These comparisons can be computed using physical relations between several values (e.g., engine speed compared with vehicle speed and gear ratio), or by comparing data from redundant sources (e.g. multiple temperature sensors measuring the same temperature). The main problem in this case is to discriminate the erroneous value from the correct values. For some applications (especially safety-related ones) redundant sources for data values can be used to increase confidence in data validity, for instance by using multiple sensor readings (e.g., redundant sensors or reading values twice). When two values exist a *comparison* can be made between the two values, where the result is either that they are identical (possibly within some tolerance margin) and thus deemed correct or dissimilar indicating an error (in one of the values). After error detection additional measures are needed for isolating and recovering from the error. Comparison as a mechanism differs from validity checks in that it is based solely on comparing two values, disregarding the plausibility of the values. Comparison differs from voting (Section [8.3\)](#page-24-1) since it is handled within a single SW-C, whereas voting may span multiple SW-Cs, for instance by executing redundant SW-Cs (either diverse or identical) and voting on the outcome. Comparisons are made locally and

application specific information is needed such as periodicity of checks etc.

maximum vehicle speed, minimum engine temperature etc.

are always binary, i.e., two values are compared

<span id="page-20-0"></span>application and BSW can check and act upon.

**8.1.2 Applicability**

Detection X

**Step\Error Model**

21 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**Table 8-1: Applicability matrix for** *plausibility checks.*

**Access Timing Asymmetric**

**Data Program** 

**flow**

We choose to differentiate between plausibility checks and status checking. The latter can be made independent of application knowledge and is presented as a separate mechanism (Section [8.8: Status and Mode Management\)](#page-32-0). However, as a result of a failed plausibility check an application may set status flags which other

Validity checks are used to detect data errors in an application, where ranges of allowed/disallowed values can be defined. It is limited to the designer's ability to define such ranges based on requirements and/or application knowledge. Maintenance and traceability of such ranges must be handled within the development process. Undocumented or not up-to-date checks remaining in production code

In some cases "safe" values can be defined to be used instead of a value outside the range of valid values, which is defined as a separate mechanism (Section [8.2:](#page-22-1)

Validity checks are only useful for detecting data errors. Checks can in some cases be part of the isolation step, where additional information regarding an error is gained by use of additional plausibility checks, for instance by determining which value (out of several) is erroneous when comparison or voting (Section [8.3\)](#page-24-1) is used. This way

Comparison can detect data errors by identifying a discrepancy between multiple values. Since comparisons are based on data values no other error models are supported. It may be difficult to isolate which of the multiple values are the ones which are erroneous. If validity checks show no invalid values, it is not possible to

Plausibility checks are not generally applicable for detecting program flow, timing or

Plausibility checks can be implemented as executable assertions, where the values of one or more variables are checked using simple if-statements. It is implemented in the source code of the SW-Component, but does not generally affect the overall structure of the application. Checks can in most cases be implemented with deterministic timing characteristics (not considering de-bouncing). Memory requirements for data are typically low, restricted to saving values for differential

Isolation X

[Substitute Values\)](#page-22-1).

asymmetric errors.

checks.

indicate which value is erroneous.

**8.1.3 Application level vs. BSW**

present a risk for the dependability of the application.

application specific knowledge can be used when isolating errors.

<span id="page-21-0"></span>Plausibility checks cannot generally be used for recovery.

Recovery

22 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**Table 8-2: AUTOSAR References for** *plausibility checks.*

CORTST [\[19\]](#page-9-3)

RTE SWS RTE [\[2\]](#page-8-1) Supports range checks for

AUTOSAR COM SWS COM [\[4\]](#page-8-2) PDU replication and

The SW-C End to End Communication Protection Library can be used to check whether a signal is coming from an unexpected SW-C sender, or when the received signal is providing the information that it is not supposed to provide. It also permits to define SW-Cs able to check whether a stream of instances of a signal have been received in sequence (depending on the use cases, this can also be configured at

The Flash Test and Core Test modules can be configured in the context of single processor or multi-processor ECUs to perform checks on the ECU's hardware. These

<span id="page-22-1"></span>The RTE can check if communicated values matches with their allowed range.

checks are compared with known good signatures of the hardware.

SWS E2E Library [\[18\]](#page-9-1) Definition of protocols

**Name Type<sup>1</sup> Document Comment**

SWS FLSTST [\[20\]](#page-9-2)

<span id="page-22-0"></span>**8.1.4 AUTOSAR References**

SW-C End to End Communication

the AUTOSAR COM level).

<span id="page-22-2"></span>**8.2 Substitute Values**

**8.2.1 Description**

could be assigned are:

 1

Protection

Flash Test Core Test

23 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

SWS = Software Specification, SRS = Software Requirements Specification

Once an error has been detected that would prohibit the correct value to be assigned to a signal, a substitute value may be assigned to that signal. This substitute value can then be used in subsequent calculations such that these render useful results, albeit possibly degraded in quality. Examples of situations where substitute values

 A sensor is malfunctioning, or operating outside of its operating range (e.g., detected by a plausibility check), and the corresponding physical entity cannot

AUTOSAR CP Release 4.3.1

between sender and

Comparison with known

receiver.

signature.

scaled values.

comparison

be measured reliably. A substitute value can be assigned that will allow

subsequent algorithms using this value to proceed with their calculations.

within its valid domain.

status flag is set.

interpret and use the value.

**8.2.2 Applicability**

to a certain degree.

**8.2.3 Application level vs. BSW**

specific knowledge is still typically needed.

**Step\Error Model**

Detection

Isolation

<span id="page-23-0"></span>record with a value and a qualifier.

 The providing SW-C of an input signal was reported as malfunctioning and thus its results may not be trusted even though a particular value seems to be

 Transitory checking (e.g., close time after boot sequence) necessary to fulfil plausibility check when sensors are not yet available. Generally, "pending"

Since a substitute value is used it may be useful to notify the receiver that the original value is not available using a signal qualifier. The receiver can then decide on how to

Note that there are no generic signal qualifier mechanisms in AUTOSAR. Applications should define their own mechanism, for example by transmitting a

**Table 8-3: Applicability matrix for** *substitute values.*

**Data Program** 

<span id="page-23-1"></span>of any type of underlying error, it is partially applicable to all types.

**flow**

Recovery X X X X

Assigning a substitute provides means for subsequent operations to proceed in a way that makes an end result useful. However, it will not provide recovery from an error as it is not alleviating the situation that lead to the erroneous state in first place. Thus, it is partially applicable to recovery as it allows an existing error to be masked

As the erroneous state that is to be masked with substitute values can be the result

Substitute values often require application knowledge that is not present at platform level and assignment is in these cases performed in the SW-Cs. At configuration time BSW modules can be configured with default substitute values. However, application

24 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

**Table 8-4: AUTOSAR References for** *substitute values.*

SWC-T [\[1\]](#page-8-3)

SWC-T [\[1\]](#page-8-3)

NVM [\[11\]](#page-8-4)

value. It can also be used in case of invalid values, depending on the

the SW-C XML description (see the [Software Component Template](#page-8-3) [\[1\]\)](#page-8-3).

NvBlockComponentTypes (see the [Software Component Template](#page-8-3) [\[1\]\)](#page-8-3).

The SW-C designer can specify an initValue on the UnqueuedReceiverComSpec. This value is used when no values were received, but the application reads the

UnqueuedReceiverComSpec's handleInvalid attribute (dontInvalidate, keep, replace). These initValues are implemented by COM [\(\[4\]\)](#page-8-2) or RTE [\(\[2\]\)](#page-8-1) based on

An initValue can also be specified for UnqueuedSenderComSpec, InterRunnableVariables, PerInstanceMemory, or the ramBlocks of

The NVM [\(\[11\]\)](#page-8-4) can use a default ROM block in case of failure. This block can be defined by the SW-C designer with a ParameterDataPrototype in the defaultData role (see RoleBasedDataAssignment in the [Software Component Template](#page-8-3) [\[1\]\)](#page-8-3).

RTE [\[2\]](#page-8-1) & COM [\[4\]](#page-8-2)

**Name Type Document Comment**

SWS Template

SWS Template

<span id="page-24-0"></span>**8.2.4 AUTOSAR References**

Software Component Template, RTE, AUTOSAR COM

Software Component Template, NVM

<span id="page-24-2"></span><span id="page-24-1"></span>**8.3 Voting**

**8.3.1 Description**

majority", "2 out-of 3" etc.

25 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Voting can be performed at multiple levels, from replicated runnables in one SW-C to application level voting across ECUs. Replication can be made on the binary/source code level or on the specification level. In the former case each component is a copy

A basic principle for building fault-tolerant systems is to execute fragments ("components") redundantly and then consolidate the results of each component by performing a vote on the results. The actual vote is typically performed by a dedicated component called "voter". Common voting algorithms include "simple

AUTOSAR CP Release 4.3.1

Usage of initial and default values.

Usage of default ROM block or redundant block.

of the same original component, whereas in the latter case components are different,

Contrary to the comparison mechanism presented in Section [8.1,](#page-19-1) voting can handle more than two replicas and, depending on the number of replicas voting also provide isolation (identification of faulty replica) and partial recovery (a good value is output).

**Table 8-5: Applicability matrix for** *voting.*

Voting is used to detect data errors. Furthermore, the source of the erroneous value can be identified if three or more values are voted upon (and at most one value is erroneous). As a correct value can be produced despite the presence of an error, voting partially supports recovery. Additional means are needed to fully recover from

AUTOSAR does not provide a voting service. Since voting mechanisms are not provided by the AUTOSAR BSW, these need to be implemented at application level in the SW-Cs who require them. AUTOSAR supports multiple instantiation of SW-Cs. This feature can be used by a SW-C implementer to implement a specific voting

**Data Program** 

**flow**

but are built using the same specification.

<span id="page-25-0"></span>**8.3.2 Applicability**

Detection X

Isolation X

Recovery X

**8.3.3 Application level vs. BSW**

<span id="page-25-2"></span>Voting is performed in SW-Cs.

**8.3.4 AUTOSAR References**

<span id="page-25-3"></span>mechanism for an application.

**8.4 Agreement**

<span id="page-25-4"></span>**8.4.1 Description**

**Step\Error Model**

<span id="page-25-1"></span>the error.

26 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

When redundant components are used to increase the reliability of an application agreement may be needed for components (called participants) to *agree* on the value

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

used (including the result of some computation) by exchanging the result of local

The difference between agreement and voting mechanisms is that when using agreement components interact to reach a decision, whereas in voting it is left to the voter to decide. Agreement protocols could be compared with closed loop systems, where the feedback consists of the sent messages received by all other parties. Voting can analogously be compared to an open loop system where the voter

Agreement protocols can also handle asymmetric faults through multiple rounds of information exchange. Thus all (correct) participants agree on the same value as well

**Table 8-6: Applicability matrix for** *agreement.*

**Data Program** 

**flow**

Detection X X

Isolation X X

Recovery X X

As values are compared similar to voting, agreement mechanisms can detect and isolate data value errors. The extra rounds of information exchange allow also for detection and isolation of asymmetric errors. Agreement cannot handle either

Recovery is partially supported in that a faulty participant can be identified and its behavior masked from affecting the system. Additional means are needed to fully

Basic services are implemented on BSW-level, but applications using agreement protocol must be aware of the fact they participate. Proposal of new values and adoption of agreed values are examples of situations where applications need to be

.

<span id="page-26-0"></span>as on the correctness of the other participants.

computations as messages<sup>2</sup>

collects values and decides.

program flow or timing errors.

**8.4.3 Application level vs. BSW**

<span id="page-26-1"></span>recover from the error.

aware of the protocol.

**8.4.2 Applicability**

**Step\Error Model**

27 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

<sup>2</sup> Obviously other communication paradigms can be used, messages are used as illustration.

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

No true agreement service exists in AUTOSAR. If specific agreement semantics are needed for application level communication it shall be implemented specifically for

A technique for increased data consistency is to add redundant information to the data values to protect. The extra information allows for detection of modifications of (parts of) the data, and in some cases even correction and restoration of the original data values. The cost is both in terms of performance (time to calculate and check the checksum, additional communication needs) and in terms of the additional memory requirements for storage. Extensions also include cryptographic algorithms

providing digital signatures and encryption/decryption of data.

Safely storing data in both volatile and non-volatile memory

Dependable communication between SW-C, both inter- and intra- ECU

Protecting data from tampering (data integrity) by unauthorized entities

Please note the difference between the first two cases, which are concerned with benign errors, whereas the latter two are concerned with malicious errors (attackers, intruders etc). However, the same mechanisms can often be used for multiple

Additional threats to data security include spoofing (pretending to be someone else), repudiation (denying a performed action), denial of service, and elevation of privileges. In general this document is focused on benign errors. However, these

**Table 8-7: Applicability matrix for** *checksums/codes***.**

**Access Timing Asymmetric**

Sending and receiving of encrypted data across unsafe channels

There are multiple uses of checksums/codes, including:

<span id="page-27-3"></span>threats may be of importance for some applications.

**Data Program** 

**flow**

Detection X X

Isolation X X

<span id="page-27-0"></span>**8.4.4 AUTOSAR References**

**8.5 Checksums/Codes**

<span id="page-27-1"></span>these applications.

<span id="page-27-2"></span>**8.5.1 Description**

purposes.

**8.5.2 Applicability**

**Step\Error Model**

28 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Recovery X X

supported.

<span id="page-28-0"></span>asymmetric faults.

Crypto Service

SW-C End to End Communication

through a port interface.

**8.6 Execution sequence monitoring**

execution paths that may result in erroneous results.

Manager

Protection

<span id="page-28-2"></span>interfaces.

<span id="page-28-3"></span>**8.6.1 Description**

**8.5.3 Application level vs. BSW**

**8.5.4 AUTOSAR References**

Checksums and codes are mainly targeted at protection of data throughout the FDIR process. Depending on the type of code used, all steps of the process can be

Codes are also used as part of certain protocols (e.g., agreement) for handling

Checksums and cryptographic libraries are implemented on BSW-level or as libraries, due to performance and portability reasons. The use of dedicated peripheral

**Table 8-8: AUTOSAR References for** *checksums/codes.*

The CSM can be used by SW-Cs to compute cryptographic checksums or codes

The SW-C End-to-End communication protection library can be used to define a protocol and protect with a checksum or code the data sent by SW-C through port

The CRC is a library which can be used directly by SW-Cs to compute checksums.

SWS CSM [\[13\]](#page-8-5) Access to cryptographic

SWS E2E Library [\[18\]](#page-9-1) Additional CRC added to

functions/hardware

signals by SW-Cs

**Name Type Document Comment**

CRC Routines SWS CRC [\[12\]](#page-8-6) CRC routines

<span id="page-28-1"></span>circuits further decreases the use of application level mechanisms.

29 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Correct execution of an application includes that the sequence of executable entities is correct. Monitoring execution sequence will enable the detection of erroneous

Monitoring of execution sequence can be performed at different levels of granularity.

 Individual statements – This is the finest granularity with which execution sequence can be monitored at source code level. The sequence of individual

 Basic blocks – A basic block is a block of code that has exactly one entry point and one exit point and cannot be entered or exited outside of these two entry and exit points. Thus execution from entry point to exit point is strictly sequential. Note that the minimum basic block is a single statement. The execution sequence of basic blocks can be specified in a so called *control flow graph*, and monitoring execution sequence at this granularity would be to ensure that execution is performed according to this graph. Control flow in this

 Runnables – A runnable has one entry point but may potentially have multiple exit points and several valid execution paths from entry point to these exit points. Also, the paths may include loops. At this level the execution sequence

Depending on the granularity of the monitor, the resource requirements may range from fairly low to very high. Monitoring the sequence of individual statements is likely to require huge amounts of memory and processing time, whereas the sequence of runnables could likely be monitored with very low overhead in memory and execution

**Table 8-9: Applicability matrix for** *execution sequence monitoring***.**

**Data Program** 

However, this cannot be distinguished by the monitor itself.

**flow**

of the runnables of one (or more) application(s) is monitored.

Some examples of levels of granularity are:

statements in the code is monitored.

context is synonymous to program flow.

<span id="page-29-0"></span>time.

**8.6.2 Applicability**

Detection X

not only those for execution sequence).

**Step\Error Model**

Isolation

Recovery

30 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Monitoring of execution sequence will detect errors in program flow. These errors may be the result of previous data errors, timing errors or asymmetric errors.

A monitor can not be used to recover from an error as it only checks the current state against some predefined notion of correctness (this is true for all kinds of monitors,

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

The most practical approach is probably cooperation between applications and the BSW where the application provides the BSW with information on where it is in the execution trajectory and the BSW then checks whether this location is a valid one. This requires predefined valid trajectories. One approach could be to configure valid successors from a given location in the execution trajectory for a set of locations. The granularity (instruction, basic block, runnable) could then be defined at configuration

**Table 8-10: AUTOSAR References for** *execution sequence monitoring.*

**Name Type Document Comment**

Watchdog Manager SWS WdgM [\[10\]](#page-8-7) supervision counter and

AUTOSAR COM SWS COM [\[4\]](#page-8-2) Sequence counters for

ordinary recovery capabilities of the Watchdog Manager are utilized.

The Watchdog Manager can monitor heartbeats from application components not only for time but also for sequence. The correct sequence of execution is configured by the developers. The configuration contains the definition of a set of checkpoints or spy points and for each such point a set of allowed successors. It is then the responsibility of the SW-Cs (i.e. the developers) to make sure that each checkpoint/spy point is reported to the Watchdog Manager, which then checks the execution for temporal as well as logical sequence. In case of error detection, the

AUTOSAR COM and the SW-C E2E Communication Protection Library permit to check whether a stream of instances of a signal have been received in sequence.

SWS E2E Library [\[18\]](#page-9-1) Data sequence control on

messages

bus.

<span id="page-30-0"></span>**8.6.3 Application level vs. BSW**

**8.6.4 AUTOSAR References**

<span id="page-30-2"></span>**8.7 Aliveness monitoring**

<span id="page-30-3"></span>**8.7.1 Description**

SW-C End-to-End Communication

Protection

<span id="page-30-1"></span>time.

31 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Aliveness monitoring deals with checking whether entities in a system are alive and well, i.e., are running as expected, in terms of periodicity or execution instances. A common way of monitoring aliveness is to monitor heartbeats from the parts that

AUTOSAR CP Release 4.3.1

program flow monitoring

messages sent over the

shall be monitored. If the heartbeat is within a certain range (minimum and maximum

This mechanism is complementary to execution time monitoring, and deals with

 At application level – for example, if the application wants to monitor its internal components and thus, the various SW-Cs of the application could

 At BSW level – for example, the BSW could monitor that the application components on an ECU behave as specified (within the limitations of the used

**Table 8-11: Applicability matrix for** *aliveness monitoring***.**

The heartbeats would have to be generated by the applications, but the checking of the pulse could be done in the BSW. Each stream of heartbeats can be configured for a certain pulse range (minimum and maximum thresholds) and ECU mode

**Table 8-12: AUTOSAR References for** *aliveness monitoring.*

**Name Type Document Comment**

**Data Program** 

Detection X

<span id="page-31-2"></span>(Heartbeats depend from the ECU mode: boot, standby, etc.).

**flow**

pulse), the monitored entity is said to be alive and well.

arrival rates rather than the time spent in a calculation.

Aliveness monitoring could be done at several levels:

provide heartbeat signals.

monitoring principle).

**8.7.3 Application level vs. BSW**

**8.7.4 AUTOSAR References**

<span id="page-31-0"></span>**8.7.2 Applicability**

**Step\Error Model**

Isolation

<span id="page-31-1"></span>Recovery

32 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

drivers.

restart tasks.

Watchdog Manager SWS WdgM [\[10\]](#page-8-7) The hub for collecting

AUTOSAR OS SWS OS [\[3\]](#page-8-8) Provides the possibility to

parameters (no complete list, see WatchdogManager SWS [\[10\]\)](#page-8-7):

The tolerable number of *failed reference cycles*

*supervision reference cycles*.

Tolerance levels on the detection.

<span id="page-32-0"></span>watchdog will not be triggered anymore.

<span id="page-32-1"></span>**8.8.1 Description**

**8.8 Status and Mode Management**

This type of information is defined at various levels:

associated with it, such as

the signal.

The watchdog manager can be used to supervise SW-Cs and/or BSW Modules. Which "entities" to supervise is pre-configured, together with the supervision

The expected number of *aliveness indications* within a certain amount of

A supervised entity can be in one of three states, WDGM\_MONITORING\_OK, WDGM\_MONITORING\_FAILED or WDGM\_MONITORING\_EXPIRED. When the state changes from WDGM\_MONITORING\_OK to WDGM\_MONITORING\_FAILED recovery can be initiated and if successful (the number of aliveness indications has reached the tolerable limit before the number of tolerable *failed reference cycles* is reached) the watchdog is triggered and no actions are performed. When the number of allowed *failed reference cycles* is exceeded (the monitoring of the supervised entity has failed permanently), the state changes from WDGM\_MONITORING\_FAILED to WDGM\_MONITORING\_EXPIRED and the

33 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Status and mode management deals with meta information for signals, applications, devices, etc. This meta information can be used to analyse the state of the system in order to isolate a faulty subsystem/component and modify its behaviour accordingly.

Signal status: In addition to the value, a signal may have meta information

o Signal quality: This indicates the quality of the value, such as *nominal value*, *modelled value*, *replacement value*, and *default value*. The receiver of the signal may react differently depending on the quality of

o Signal timestamp: This indicates when the value was created and can be used to check the age of a signal. If a calculation uses several input

AUTOSAR CP Release 4.3.1

aliveness proofs and triggering the hw

watchdogs through the Watchdog interface and

signals, one can check that all input signals are created within a

o Signal sequence number: It may be of interest to check that signal values are received in a certain order, and that no values or lost between reads. Also, sequence numbers can be used in a similar fashion as timestamps in that they allow a check that all values in a group are from a particular creation window (same sequence number,

o Update information: A consumer of a signal may want to know whether

 Device status: An application may want to know the status of the devices it uses, such as sensors and actuators. If a device is not in normal operation, applications may want to choose to deliver some form of degraded service.

 Application status/mode: An application can also have a status, or a mode, which indicates the overall health or operating situation of the application. This status/mode can be used for recovery purposes, both internally in the said

 Vehicle mode: A vehicle may be in a number of different modes (e.g. normal operation, parked, limp-home) and the applications will have to behave

ECU Mode: An ECU may be in different states, such as sleeping, running,

In order to provide support for this kind of status and mode management, it must be possible to set and get this information at application level (although there may only be one producer of a particular piece of status information there may be many

**Table 8-13: Applicability matrix for** *status and mode management.*

powered down, and transitional states between such states.

**Data Program** 

**flow**

Isolation X X X X

tolerable time window.

or with a minimum/maximum deviation).

application and externally by other application.

accordingly.

<span id="page-33-0"></span>consumers).

**Step\Error Model**

Detection

Recovery

**8.8.2 Applicability**

a signal has been updated since the last read or not.

34 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

From an error handling point-of-view, status and mode information can be used in the isolation phase. We have chosen to tag this mechanism as applicable for recovery as this mechanism in itself is not useable for recovery. Recovery can of course be

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

triggered as a result of the status or mode on the monitored entity. However, the

BSW modules manage meta information and distribute this information from producers to consumers. The definition, setting and getting of this information is done

**Table 8-14: AUTOSAR References for** *status and mode management.*

**Name Type Document Comment**

ComM SWS ComM [\[5\]](#page-8-9) ComM handles the

RTE SWS RTE [\[2\]](#page-8-1) RTE Spec, including

BSW Mode Manager SWS BswM [\[14\]](#page-8-10) Modes and transitions

ECU State Manager SWS EcuM [\[7\]](#page-8-11) The ECU State manager

Operating System SWS OS [\[3\]](#page-8-8) States of OS Applications.

<span id="page-34-0"></span>action of recovering itself is not part of this mechanism.

**8.8.3 Application level vs. BSW**

<span id="page-34-1"></span>at application level though.

Software Component

Template

**8.8.4 AUTOSAR References**

35 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

communication modes of the ECU and can trigger a shutdown of the bus if no

required. It also implicitly keeps the ECU alive (interactions with EcuM-

Communication of modes

Modelling of the modes

manages the state of a

OS has states for other OS objects (tasks,

resources, etc.) but those are not directly accessed

communication is

Fixed or BswM).

application mode management

communication

management.

single ECU.

by applications.

SWS SWC-T [\[1\]](#page-8-3) Application modes defined

The RTE defines status for read data values, through the Rte\_Read, Rte\_IStatus. Status can be RTE\_E\_OK, RTE\_E\_INVALID or RTE\_E\_MAX\_AGE\_EXCEEDED. RTE\_E\_INVALID refers to an explicitly invalidated data value and

The RTE allows a SW-C to specify mode, which can be use to execute or inhibit runnables. Modes can be defined for application specific purposes. This should be

The ECU State manager (and the Basic Software Mode Manager when it is used)

A technique for building fault-tolerant systems is to detect and isolate faults and then reconfigure the system to no longer use the faulty component, or to reconfigure to

Isolating faulty components by hindering further communication. This could

Reconfiguration of protocol parameters, for instance voting algorithms,

Degraded functionality, such as providing only ABS and no ESP or a special

Reconfiguration is typically controlled using static policies, which are configured at system configuration time. The policies define when a reconfiguration is triggered, and how it is performed. Common triggers include error signals, as is the case for the Function Inhibition Manager (FIM) defined in AUTOSAR, which is triggered by messages from the DEM upon error. The FIM is limited to only informing an application of a request to inhibit parts of SW-Cs (so called "functionalities") and

Note that there is a difference between mode management (Section [8.8: Status and](#page-32-0)  [Mode Management\)](#page-32-0) and reconfiguration. Mode Management is an infrastructure to transfer information on states (i.e., modes) in the system, such that certain actions

RTE\_E\_MAX\_AGE\_EXCEEDED refers to an outdated data element.

provide only a degraded set of services (or level of service).

cannot actively inhibit anything or trigger a reconfiguration.

can be taken. These actions may be reconfiguration actions.

also include shutting down components selectively.

sufficient for error handling purposes as well.

<span id="page-35-0"></span>manages the state of a single ECU.

Examples of reconfiguration strategies

tolerance levels etc.

"limp home" mode.

**8.9 Reconfiguration** 

<span id="page-35-1"></span>**8.9.1 Description**

36 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**Table 8-15: Applicability matrix for** *reconfiguration.*

**Data Program** 

**flow**

Recovery X X X X X

Reconfiguration of SW-Cs is part of the recovery step and cannot aid in either detection or isolation. It can possibly apply to any error, given that a reconfiguration

Reconfiguration can be performed at the application level and with support by the BSW services. Reconfiguration due to errors may require pure BSW support (such as

<span id="page-36-0"></span>**8.9.2 Applicability**

**Step\Error Model**

Detection

Isolation

<span id="page-36-1"></span>policy is defined.

Reset, Section [8.10\)](#page-38-0).

**8.9.3 Application level vs. BSW**

37 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

**Table 8-16: AUTOSAR References for** *reconfiguration***.**

SWS FIM [\[8\]](#page-8-12) The FIM can be used to

SWS BswM [\[14\]](#page-8-10) The BswM arbitrates

**Name Type Document Comment**

AUTOSAR OS SWS OS [\[3\]](#page-8-8) The OS handles

RTE [\[2\]](#page-8-1)

configured and during runtime facilitating reconfiguration of the application.

SWC-T [\[1\]](#page-8-3)

The FIM provides a control mechanism for SW-Cs and the functionality therein. In this context, a functionality can be built up of the contents of one, several or parts of runnable entities with the same set of permission / inhibit conditions. By means of the FIM, inhibiting ( deactivation of application function) these functionalities can be

The BswM can be configured to switch mode of the BSW based on mode requests. The interaction with SW-Cs is performed through the RTE using ModeDeclarationGroups. The BswM thus performs two basic tasks: Mode Arbitration and Mode Control. The Mode Arbitration part initiates mode switches resulting from rule based arbitration of mode requests and mode indications received from SW-Cs or other BSW modules. The Mode Control part performs the mode switches by execution of action lists containing mode switch operations of other Basic Software modules. The action lists associated with a mode switch can be used to reconfigure the application, such as start/stop of I-PDUs (COM), disable all communication (NM)

Implementa tion note

> SWS Template

<span id="page-37-0"></span>**8.9.4 AUTOSAR References**

Function Inhibition

Manager

BSW Mode Manager

Terminate or Restart Partitions

RTE and Software

or changed PduR routing etc.

Component Template

38 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

selectively deactivate SW-

mode requests from SW-Cs in the application layer

terminating and restarting partitions, which is a feature involving multiple

and performs mode switches based on pre-

defined rules.

BSW Modules.

Applications.

modes.

termination of OS-

Definition and support of

Definition and support for termination and restart.

Section [10](#page-52-0) Defines requirements for

C functionalities.

Termination/reconfiguration using the FIM requires cooperation with the affected SW-Cs implying correct behaviour from the SW-C. In case of malfunctioning SW-Cs a more brute force approach is required which terminates SW-Cs independently of the correctness of their behaviour. Using an approach as described in Chapter [10,](#page-52-0) SW-

The AUTOSAR OS handles termination of OS-Applications, to which tasks and other OS resources belong. The OS provides a service to terminate an OS-Application (TerminateApplication). This OS service can be called from an SW-C belonging to a

An application may try to recover in a number of ways, ranging from setting replacement values and wait, hoping that the error will disappear by itself (transient/intermittent errors) to full reconfiguration of its structure in order to shutdown faulty components and launch backups and replacement components (permanent faults). Sometimes, it may not be possible to do these things though and a complete reset is necessary to start from a known good state. This holds not only for transient HW faults, but also for "soft" SW faults (systematic faults), sometimes referred to as Heisenbugs [2]. Such faults are transient in nature and cannot be easily repeated. A reset of the SW state typically removes Heisenbugs, as it puts the

Resets are used to recovery from transient faults. Permanent faults (e.g., permanently defect HW or SW bugs) cannot be recovered from. Other mechanisms to isolate transient faults are therefore needed to avoid using resets for permanent

SW-C reset. An SW-C is found to be faulty and is reset in order to get it back

 Application reset. If it is not sufficient to just reset single SW-Cs, it may be necessary to restart the whole application so that it can resume its normal service. The reset affects several SW-Cs at the application level, and may

 ECU reset. If all else fails, it may be necessary to reset the entire ECU on which the fault or error has been found. This kind of reset will affect all applications that have SW-Cs located on the ECU as well as the BSW. The

into a safe state. The reset takes place at the application level.

reset will also likely be visible to other ECU's on the network.

Cs belonging to a partition can be forcibly terminated.

SW back in a known and well tested state.

involve SW-Cs at multiple ECUs.

Reset can potentially be performed at the following levels:

<span id="page-38-0"></span>trusted OS-Application.

**8.10Reset** 

faults.

<span id="page-38-1"></span>**8.10.1 Description**

39 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**Table 8-17: Applicability matrix for** *reset.*

**Data Program** 

**flow**

Recovery X X X X X

Reset at SW-C and application level could be controlled at application level, i.e., a dedicated SW-C could detect that an application has failed and request a reset. The RTE/OS shall provide services that enable the distribution of reset commands to the affected SW-Cs. For ECU reset, the BSW must be responsible for performing this. In the ECU case, all affected applications could be made aware of the impending reset

Note that even though the reset is initiated at the application level it will always

**Table 8-18: AUTOSAR references for** *reset.*

**Name Type Document Comment**

Watchdog Manager SWS WdgM [\[10\]](#page-8-7) The hub for collecting

AUTOSAR OS SWS OS [\[3\]](#page-8-8) Provides the possibility to

<span id="page-39-1"></span>A reset is a last resort to recovery and is only applicable in that phase.

<span id="page-39-0"></span>**8.10.2 Applicability**

**8.10.3 Application level vs. BSW**

in order to prepare themselves for it.

**8.10.4 AUTOSAR References**

<span id="page-39-2"></span>require RTE/OS support for performing it.

**Step\Error Model**

Detection

Isolation

40 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

aliveness proofs and triggering the hw

drivers.

of tasks.

watchdogs through the Watchdog interface and

terminate and restart OS-Applications. Controls and monitors timing behaviour

Section [10](#page-52-0) Defines requirements for

SWS DCM [\[6\]](#page-8-13) Diagnostic Communication

ECU State Manager SWS EcuM [\[7\]](#page-8-11) An SW-C can select the

The ECU State Manager provides an interface to SW-Cs for selecting different shutdown targets, that is, what the ECU shall do when a shutdown is performed by

The WdgM monitors SW-Cs based on the aliveness indications made. The WdgM provides three mechanisms for the aliveness monitoring: a) supervised entities, b) temporal program flow monitoring, and c) logical program flow monitoring [\[10\].](#page-8-7) Missing aliveness proofs from applications can trigger a variety of actions by the

Inform the offending SW-C using the mode management mechanism in the

Inform the DEM. SW-Cs (the offending one and/or others) can then react upon

Termination or restart of a partition using the TerminateApplication service

Indicate to the watchdog driver that it shall cease triggering the HW watchdog,

The AUTOSAR OS provides the possibility to terminate or restart an OS-Application, which is a set of OS resources (including tasks, i.e., SW-Cs). This can be triggered either by a protection violation (such as memory or timing) or manually by a trusted SW-C. The manual reset request from a SW-C makes it possible to reset even distributed applications in a coordinated fashion. When the OS-Application is restarted a dedicated restart task is used to perform restart activities and is

The DCM can perform an ECU reset upon a diagnostic request from an external diagnostic client (Tester). Such clients could potentially be vehicle-internal and would then be able to request ECU resets based on the observed state of the vehicle. However, this is marginally at application level and will not be considered further

Implementa tion Note

the EcuM. The shutdown target can be either sleep, reset or off.

DEM notifications. ("Global Failure Recovery").

RTE ("Local Failure Recovery").

eventually leading to an ECU reset.

Directly resetting the ECU through the MCU.

responsible for notifying involved BSW Modules of the restart.

provided by the OS.

Terminate or Restart Partitions

Diagnostic Communication

Manager

WdgM:

here.

41 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

shutdown target, i.e., which activity shall be performed after an EcuM controlled shutdown.

terminating and restarting partitions, which is a feature involving multiple

Manager can initiate resets

BSW Modules.

through MCU

In some situations taking recovery actions due to errors, for instance transients, may cause more damage than it does good. Reacting to such errors may cause an overreaction, where the recovery actions may put the system in a state where it is less safe than previously (for instance while restarting ECUs). In such cases a filtering of

A common example is discrimination between transient and permanent errors using counters, where erroneous behavior increases the counter and correct behavior decreases it. When it reaches a specific threshold, the error is classified as

**Table 8-19: Applicability matrix for** *filtering.*

the errors may be needed before certain recovery actions are taken.

**Data Program** 

**flow**

Isolation X X X X

A central debouncing mechanism is provided by the DEM within BSW. On the application level, application-specific error filtering can be applied, e.g., classifying

<span id="page-41-4"></span>transient errors. Such classification needs to be implemented by the SW-Cs.

**Name Type Document Comment**

Error filtering is only applicable as a means for isolation. It requires additional detection mechanisms and can trigger recovery mechanisms. However, filtering of errors may alleviate the need for unnecessary recovery actions, and thus contribute also to a better recovery strategy by gaining information on the nature of the error.

<span id="page-41-2"></span>permanent (a failure) and recovery is initiated.

<span id="page-41-0"></span>**8.11Error Filtering**

<span id="page-41-1"></span>**8.11.1 Description**

**8.11.2 Applicability**

**Step\Error Model**

Detection

Recovery

<span id="page-41-3"></span>**8.11.3 Application level vs. BSW**

**8.11.4 AUTOSAR References**

42 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**Table 8-20: AUTOSAR references for** *filtering.*

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

confirm errors.

SWS DEM [\[9\]](#page-8-14) The DEM provides de-

Memory protection is used to protect against errors propagating from one protection domain (partition) to another. Partitions are defined to form error confinement regions, where applications can be placed for mutual protection. Such protection enables separation between applications and thus enables multiple suppliers of SW-Cs to deliver SW for an ECU. This is important both for analyzing and enforcing

**Table 8-21: Applicability matrix for** *memory protection.*

Memory protection is mainly an error detection mechanism (for memory access errors). However, as the execution is halted before the write has been performed error propagation is confined. To achieve full recovery additional mechanisms are required, for instance to terminate or restart the execution of the offending runnable/task/SW-C/partition without endangering the execution of other applications (See Section [8.9](#page-35-0) - [Reconfiguration\)](#page-35-0). Therefore memory protection only partially

**Data Program** 

Detection X

Recovery X

<span id="page-42-3"></span>supports recovery from memory access violations.

the propagation of an error, but it cannot identify the source of the error.

**8.12.3 Application level vs. BSW**

**flow**

Specification of Diagnostics Event

**8.12.1 Description**

<span id="page-42-2"></span>safety issues.

**Step\Error Model**

Isolation<sup>3</sup>

 3

**8.12.2 Applicability**

<span id="page-42-1"></span>**8.12Memory Protection**

<span id="page-42-0"></span>Manager

43 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

See the definition of isolation in section [5.2.](#page-13-0) A memory protection mechanism can be used to stop

Memory protection mechanisms are implemented in the BSW with HW support. To fully support recovery the RTE needs to also be aware of the protection mechanisms and act when applications are terminated or restarted. The application needs not be

AUTOSAR CP Release 4.3.1

bouncing mechanisms to

**Access Timing Asymmetric**

aware that it is running in a specific partition, but if restart is enabled it must be built to handle consistency issues arising from differing internal states as a result of a

Memory protection is not a mechanism used directly by SW-Cs, but it is configured by application developers/ECU integrators and is therefore relevant for application

**Table 8-22: AUTOSAR references for** *memory protection.*

**Name Type Document Comment**

AUTOSAR OS SWS OS [\[3\]](#page-8-8) Provides basic memory

RTE SWS RTE [\[2\]](#page-8-1) The RTE is involved in the

Impleme ntation Note

restart.

<span id="page-43-0"></span>developers.

Terminate or Restart Partitions

across protection boundaries.

**8.12.4 AUTOSAR References**

44 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

integrator, which is responsible for the restart code, to find suitable solutions.

The AUTOSAR OS together with the RTE implements the memory protection facilities in the system. The OS provides the fundamental protection mechanisms together with HW support and the OS and the RTE facilitate the communication

For an application developer it is important to know if the application is to be put in a partition for protection and what actions will be taken in case of protection violations. In case of restarts of a partition the applications must handle any inconsistencies that may arise when partitions are terminated or restarted. The system only guarantees consistency of communication while restarting and that init runnables will be executed during restart. The developer must therefore cooperate with the system

AUTOSAR CP Release 4.3.1

protection, the possibility to terminate and restart OS-Applications, and is involved in communication across protection boundaries.

termination and restart of partitions, and is involved in communication across protection boundaries by ensuring communication

terminating and restarting partitions, which is a feature involving multiple BSW

consistency.

Modules.

Section [10](#page-52-0) Defines requirements for

Timing protection refers to protecting the system against activities requiring too much time to complete, such as an executing component taking too much execution time on the processor and thereby hindering the execution of other components,

For activities, one may define time budgets providing an upper limit on how much time a given acitivy may use. For example, one may choose to set execution time

**Table 8-23: Applicability matrix for** *timing protection.*

Execution time monitoring can be used to detect that a SW-C (actually a task) has exceeded its assigned execution time budget. It cannot detect timing errors in communication directly. Communication time-out monitoring can detect when a

To fully recover additional mechanisms are needed (reset, reconfiguration, etc.) and

Timing protection is implemented in the BSW, i.e., the BSW performs the actual monitoring. Violations may be reported to SW-Cs. Execution time budgets and communication response deadlines are configured by application developers/ECU

communication delays, peripheral units not responding in time, etc.

**Data Program** 

Detection X

Recovery X

integrators and are therefore relevant for application developers.

response is not received within the expected time.

**8.13.3 Application level vs. BSW**

<span id="page-44-3"></span>thus timing protection only partially supports recovery.

<span id="page-44-2"></span>budgets for components, or a maximum response times for communication.

**flow**

<span id="page-44-0"></span>**8.13Timing Protection**

<span id="page-44-1"></span>**8.13.1 Description**

**8.13.2 Applicability**

**Step\Error Model**

Isolation

45 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Access Timing Asymmetric**

**Table 8-24: AUTOSAR references for** *timing protection.*

**Name Type Document Comment**

Impleme ntation Note

developer/integrator can partition the system accordingly.

AUTOSAR OS SWS OS [\[3\]](#page-8-8) Provides the possibility to

RTE SWS RTE [\[2\]](#page-8-1) The RTE is involved in the

AUTOSAR COM SWS COM [\[4\]](#page-8-2) COM provides deadline

Watchdog Manager SWS WdgM [\[10\]](#page-8-7) The hub for collecting

<span id="page-45-0"></span>**8.13.4 AUTOSAR References**

Terminate or Restart Partitions

Software Component Template

46 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

The AUTOSAR OS provides basic timing protection facilities to monitor execution of tasks and ISRs. When a timing violation occurs the ECU-wide protection hook is called which has the possibility to terminate tasks or OS-Applications, shut down the OS or do nothing. As the scope for timing violation reactions can also be OS-Application wide, one can consider these mechanisms to act on partitions, and the

For an application developer it is important to know if the application is to be put in a partition for protection and what actions will be taken in case of protection violations. In case of restarts of a partition the applications must handle any inconsistencies that may arise when partitions are terminated or restarted. The system only guarantees consistency of communication while restarting and that init runnables will be

AUTOSAR CP Release 4.3.1

terminate and restart OS-Applications. Monitors timing

termination and restart of partitions and ensures platform consistency.

terminating and restarting partitions, which is a feature involving multiple BSW

monitoring for signals.

aliveness proofs and

through the Watchdog interface and drivers.

supports restart, the Watchdog service needs

triggering the hw watchdogs

requirements for the timeout handling, whether a SW-C

behaviour of tasks.

Timeout monitoring

Section [10](#page-52-0) Defines requirements for

Template SWC-T [\[1\]](#page-8-3) The SWC-T defines the

Modules.

executed during restart. The developer must therefore cooperate with the system

Timeouts (called aliveTimeout in RTE [\[2\]\)](#page-8-1) can be defined for data elements exchanged using the RTE using sender-receiver communication. For communication on busses these correspond to signals for COM, which provides deadline monitoring, both for reception and transmission. Similarly, the RTE provides communication timeout monitoring for client-server communication. These types of deadline monitoring can be used to (for instance) detect that SW-Cs residing in terminated

The WdgM monitors SW-Cs based on the aliveness indications made. The WdgM provides three mechanisms for the aliveness monitoring: a) supervised entities, b) temporal program flow monitoring, and c) logical program flow monitoring. See

integrator, which is responsible for the restart code, to find suitable solutions.

partitions no longer execute.

Section [8.10](#page-38-0) and [\[10\]](#page-8-7) for more information.

47 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Each error handling mechanism is characterized by a number of properties, such as where in the FDIR process it applies or which error models it can handle. To give an overview of these different aspects of the different mechanism this section presents a number of mapping tables, where each mechanism is mapped onto the different properties. Each table gives references to the mechanisms covered individually in

Not all mechanisms can be used for all steps in the FDIR process, and similarly they are applicable only for specific error models. To illustrate these 3-dimensional relationships (Mechanism x FDIR step x Error Model) we present three tables in this section. Each table shows an overview of the mechanisms and their applicability in each respective step of the FDIR process with respect to each of the error types

More information regarding the capabilities of each error handling mechanism is

In [Table 9-1,](#page-48-0) the mechanisms are mapped to the first step of the FDIR process – detection, [Table 9-2](#page-49-0) contains the mapping to the second step – isolation, and [Table](#page-50-1) 

found in Section [8,](#page-19-0) where each mechanism is presented in more detail.

[9-3](#page-50-1) shows the mapping to the third and last step – recovery.

**9.1 Mapping to FDIR process and Error Model**

<span id="page-47-0"></span>**9 Aspect mapping**

defined in the error model.

<span id="page-47-1"></span>Section [8.](#page-19-0)

48 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

<span id="page-48-0"></span>**Table 9-1: Mapping of mechanisms to the steps of the FDIR process. Error detection.**

Agreement [8.4](#page-25-3) X X

[8.6](#page-28-2) X

Aliveness monitoring [8.7](#page-30-2) X

Timing protection [8.13](#page-44-0) X

[8.8](#page-32-0)

Memory protection [8.12](#page-42-0) X

**flow**

**Mechanism Ref Data Program** 

Plausibility checks [8.1](#page-19-1) X

Voting [8.3](#page-24-1) X

Checksums/Codes [8.5](#page-27-1) X

Substitute values [8.2](#page-22-1)

Reconfiguration [8.9](#page-35-0)

Reset [8.10](#page-38-0)

Error filtering [8.11](#page-41-0)

Execution sequence

monitoring

Status & Mode Management

49 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Access Timing Asym**

**metric**

<span id="page-49-0"></span>**Table 9-2: Mapping of mechanisms to the steps of the FDIR process. Error isolation.**

Agreement [8.4](#page-25-3) X X

Error Filtering [8.11](#page-41-0) X X X X

For error isolation it is important to note that the explicit information gained by detecting the error is not considered in [Table 9-3.](#page-50-1) For example, when detecting that an entity has crashed by some aliveness monitoring mechanism the crashed entity is explicitly identified, however, no additional information is gained from the monitoring mechanism that can help in recovery, like the underlying reason for the crash. This is in contrast to for instance agreement on a data value, where not only the error is

The main purpose of status and mode management is the spread of error information, making it available to interested parties, and thereby making error

detected (some participant is faulty), but additionally also which participant.

**flow**

[8.8](#page-32-0) X X X X

**Mechanism Ref Data Program** 

[8.6](#page-28-2)

Plausibility checks [8.1](#page-19-1) X

Voting [8.3](#page-24-1) X

Substitute values [8.2](#page-22-1)

Checksums/Codes [8.5](#page-27-1)

Aliveness monitoring [8.7](#page-30-2)

Reconfiguration [8.9](#page-35-0)

Reset [8.10](#page-38-0)

Memory protection [8.12](#page-42-0)

Timing protection [8.13](#page-44-0)

Execution sequence

monitoring

Status & Mode Management

isolation possible.

50 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Access Timing Asym**

**metric**

<span id="page-50-1"></span>**Table 9-3: Mapping of mechanisms to the steps of the FDIR process. Error recovery.**

Substitute values [8.2](#page-22-1) X X X X

Agreement [8.4](#page-25-3) X X

Reconfiguration [8.9](#page-35-0) X X X X X

Reset [8.10](#page-38-0) X X X X X

The implementation level refers to the level where the mechanism is most suitably implemented. However, the use and control of the mechanism is still in SW-Cs (or at

Two implementation levels are relevant for the presented mechanisms, application level (SW-C) and basic SW level (BSW). The fundamental difference lies in where the mechanism is implemented, as a "service" provided to SW-Cs from the BSW level or as a pure application level mechanism, not requiring any specific BSW support. HW-based solutions are included at the BSW-level since direct access to HW is generally not permitted. As an example, dedicated cryptographic peripherals

could be accessed through the same BSW interface as SW-based solutions.

**flow**

**Mechanism Ref Data Program** 

[8.6](#page-28-2)

[8.8](#page-32-0)

Memory protection [8.12](#page-42-0) X

least by application developers), i.e., on the application level.

Timing protection [8.13](#page-44-0) X

Plausibility checks [8.1](#page-19-1)

Voting [8.3](#page-24-1) X

Checksums/Codes [8.5](#page-27-1) X

Aliveness monitoring [8.7](#page-30-2)

Error Filtering [8.11](#page-41-0)

<span id="page-50-0"></span>**9.2 Mapping to implementation level**

Execution sequence

monitoring

Status & Mode Management

51 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**metric**

**Access Timing Asym**

[8.6](#page-28-2) SW-C / BSW

[8.8](#page-32-0) SW-C / BSW

**level**

**Table 9-4: Mapping of mechanisms to implementation level**

**Mechanism Reference Implementation** 

Plausibility checks [8.1](#page-19-1) SW-C

Voting [8.3](#page-24-1) SW-C

Agreement [8.4](#page-25-3) SW-C

Execution sequence

monitoring

Status & Mode Management

Substitute values [8.2](#page-22-1) SW-C / BSW

Checksums/Codes [8.5](#page-27-1) SW-C / BSW

Aliveness monitoring [8.7](#page-30-2) SW-C / BSW

Reconfiguration [8.9](#page-35-0) SW-C / BSW

Reset [8.10](#page-38-0) SW-C / BSW

Error Filtering [8.11](#page-41-0) SW-C / BSW

Memory protection [8.12](#page-42-0) BSW

Timing protection [8.13](#page-44-0) BSW

52 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

<span id="page-52-0"></span>**10 Terminating and restarting partitions**

<span id="page-52-1"></span>ECU reset.

**10.1Introduction**

Software Modules).

activities, etc.).

This section presents an approach for enabling the termination and restarting of the execution of partitions as an error handling alternative to cooperative recovery or

A partition denotes the abstract notion of a logical grouping of SW-Cs and BSW resources and defines an error containment region, whereas the term OS-Application is used as the basis for the implementation of such a partition in the AUTOSAR OS. OS-Applications contain tasks, ISRs, OS Alarms etc. that are grouped together and are handled by the OS independently. As an OS-Application is a strictly OS-level notion, the existence of these is not known to SW-Cs and other BSW Modules (Basic

Protection violation caused by erroneous memory access. This is detected by

Protection violation caused by exceeding of allocated execution time budget.

Detection of application states which do not trigger a protection violation but

Terminating or restarting a partition is achieved by terminating or restarting the underlying OS-Applications and performing any BSW and other cleanup necessary to set related resources into a consistent state. OS-Applications can be terminated and restarted independently, thereby forming error containment regions at the OS-level. Terminating or restarting a partition of course means terminating or restarting the SW-Cs contained in that partition. Being based on OS-Application, a partition is fully

This concept describes how terminating/restarting is performed, which modules are involved and how consistency is ensured. The basic principle is that communication across partitions behaves similar to inter-ECU communication, even when a partition is terminated or restarted. That is, there should be no difference in the semantics or behaviour when interacting partitions are mapped to the same physical ECU or different physical ECUs. The concept is intended for non-trusted OS-Applications containing SW-Cs only. In particular, this means that the partition(s) containing the BSW cannot be terminated or restarted. Moreover, the functionality is optional and only provides basic support for termination/restart activities. To get proper termination and restart of partitions working in a system, additional work is required from the developer/integrator (e.g. configuration, supporting code, definition of cleanup

The main focus is on handling faults which lead to one of the following:

the OS (with support from an MMU).

require termination or restart of a partition.

is not even executing during termination and restart.

mapped to one ECU (i.e. cannot be spread over several ECUs).

This is detected by the OS.

53 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

The approach can be used when no assumptions can be made on the correctness of the error handling capabilities of the application software. That is, no support is required from the application software. In fact, the application software in a partition

Note that the approach can potentially handle external transient faults as well as internal design faults. The only requirement is that the faults cause one of the failure

This document describes the basic support provided in the BSW, lists the responsibilities of the developer/integrator for successfully employing the functionality

An application in an automotive system built using AUTOSAR can consist of several interacting SW-Cs mapped over potentially several partitions. There may be mapping decision affecting the locations of SW-Cs/partitions, e.g. to save resources, or due to mapping constraints (such as sensors/actuators), or to provide fault-tolerance through redundancy and/or separation. Consequently, an application consists of a

The mapping of which SW-Cs belong to an application or partitions is not explicitly modelled in AUTOSAR. However, the mapping is known to the system designer, who is also responsible for specifying how errors should be handled. It is therefore assumed that the designer can define whether terminating or restarting a partition is an appropriate response to errors for a specific application and if so, which partitions (and thereby which SW-Cs) can be terminated or restarted. This information is then used by the OEM to build an overall recovery policy for the vehicle. It is important to note that AUTOSAR SW-Cs cannot be generally restarted without the designer being

Software partitioning is one of the chief goals for a general-purpose OS and is seeing increased attention in embedded systems as the complexity of embedded software increases. The AUTOSAR glossary defines partitioning as: "Decomposition, the separation of the whole system into functional units and further into software components". In the context of error handling and safety the term partitioning is enhanced to also mean the definition and enforcement of *error containment regions*, i.e., the system (most of the time the OS) ensures that errors of certain types are contained in the (predefined) regions where they occur and will not propagate outside causing new errors in other regions. This includes, among other things, protecting the memory of one error containment region from illegal writes from other error containment regions and preventing application software from monopolizing the CPU. Also, enforcing strict access rules to system resources, such as system

scenarios mentioned above.

**10.1.1 Automotive Applications**

other partitions.

<span id="page-53-0"></span>and provides suggestions on solution approaches.

set of potentially distributed SW-Cs/partitions.

<span id="page-53-1"></span>aware of this fact and designing the application accordingly.

**10.1.2 Software Partitioning & Error Containment Regions**

54 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

When the software in a partition violates the protection rules set up by the OS its execution is typically forcibly halted and the user can choose to restart the offending software with the hope that the fault causing the violation was transient and will not be present when the application is restarted, or in case the error is deemed nonrecoverable terminate the offending software in order to avoid causing interference in

services and peripheral devices, from applications is an important issue.

For automotive systems, error recovery is typically performed by either having the application recover using dedicated recovery mechanisms, here termed *cooperative recovery* as it requires a partially functional application to invoke the recovery mechanisms, or to reset the ECU on which the violation occurred. The first approach is effective when the fault causing the failure does not constitute a hindrance for the code of the recovery mechanism. In the AUTOSAR case, this could be implemented using, e.g., the functionality provided by FIM, DEM or BswM to modify the behaviour of SW-Cs. However, faults which put the software in a state not envisioned by the designer can generally *not* be handled by such an approach, and an ECU reset is instead used. Such resets are benign if they can be performed fast enough to not violate application deadlines and do not adversely affect other applications. A solution to the latter problem is to not co-locate applications which may, in case of ECU reset, adversely affect each other. However, in order to reduce manufacturing time, complexity and weight, it is desired to increase the level of integration, where multiple applications, possibly independent and with mixed criticality, share a single ECU. In such systems software partitioning is needed to ensure that error propagation is minimized across applications and independence in case of failures is

Terminating and restarting an application is a basic approach to minimizing error propagation and performing error recovery (mainly the restart functionality). Two main use cases have been identified for AUTOSAR error handling and are presented

Software partitioning is used to prevent the effects of faults in one partition from spreading to other partitions on the same ECU, by specifying well defined boundaries in the space and time dimensions for the software of the partitions to execute within. By terminating a partition, so called *fail silent* [\[16\]](#page-8-15) behaviour can be implemented. Additionally, this is an important aspect for building safety cases and for liability considerations when mixed-criticality applications execute on one ECU. See also the OS SWS [\[3\]](#page-8-8) for more information. Commonly used examples of such techniques are

Memory partitioning and execution time monitoring can be used to detect memory access errors and timing errors, and to prevent them from corrupting software in other partitions. However, when such errors occur, a reaction from the system is necessary. The most straightforward approach is to not allow the offending software to continue its execution, i.e., to forcibly terminate it. This will prevent errors from propagating but it may put the system in an inconsistent state, since the software in the partition may have been interacting with software in other partitions and/or BSW at the time of termination. *The behaviour of the system and its consistency rules must therefore be well specified*, such that a partition can continue to execute without

<span id="page-54-0"></span>upheld.

<span id="page-54-1"></span>in this section.

**10.2Rationale – Use Cases**

**10.2.1 Use Case 1: Software Partitioning [UC1]**

memory partitioning and execution time (deadline) monitoring.

55 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

inadvertent disturbance from a sudden termination or restart of another partition.

AUTOSAR supports memory partitioning and execution time monitoring. It is possible to define time boundaries which a SW-C must execute within, and memory partitions which cannot be overridden, thus protecting SW-Cs in one partition from erroneous

Both concepts use an OS-level feature called OS-Application [\[3\].](#page-8-8) For OS-Applications, the OS provides timing and memory protection, given that they are configured and HW support (for memory protection) is available. When an error (a

In general, an automotive application can (as discussed in Section [10.1.1\)](#page-53-0) be divided into several partitions which form different error containment regions. These partitions

The management of this distribution of application parts needs to be handled at application level, as the information of division into partitions and mapping of

An application-level error manager (ALEM) would deal with issues that arise from such distribution. For example, if the termination of a partition leads to a need to terminate other partitions (not necessarily on the same ECU), this would be triggered

Errors affecting a partition do not necessarily lead to protection violations as in UC1, but can force the partition into a state where it cannot itself recover and continue executing. It must either be terminated to minimize error propagation or restarted from a known "good" state to make progress. For such errors, the decision and action to terminate or restart a partition must be made by an external entity, since the error affecting the state of the partition could also affect its ability to recover. However, the decision on which recovery policy to use (terminate/restart, which partitions/SW-Cs

etc) is OEM-specific and cannot be generalized and standardized by AUTOSAR.

memory accesses SW-Cs in other partitions.

OEM-specific error handling

could possibly be mapped to different ECUs.

partitions to ECUs is not available at BSW level.

**10.2.2.2 OEM-specific error handling**

by the ALEM.

<span id="page-55-0"></span>protection violation) is detected, a proper reaction is called for.

**10.2.2 Use Case 2: Application-level Error Handling [UC2]**

Error handling of distributed automotive applications

Application level error handling can be used for two main purposes:

**10.2.2.1 Error handling of distributed automotive applications**

56 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

that monitor the health of the system and

Dealing with the two aspects described above would require the introduction of "error

Recovery may range from sending application-specific instructions, initiating reconfiguration of applications to terminating/restarting applications or the entire ECU. In this concept we focus on the termination and restarting of SW applications.

> **SW-C 2 Application-level SW-C 3 Error Manager**

> > **AUTOSAR Runtime Environment (RTE)**

**COM Watchdog Memory Diagnostics**

**Mode Managers**

<span id="page-56-0"></span>**Figure 1: An Application-level Error Manager (ALEM) monitors the health of the system and initiates recovery actions according to application or OEM-specific recovery policies.**

**I/O Hardware Abstraction**

**Debug**

This use case is similar to the Fault Management Framework (FMF) developed in the EASIS project [\[24\].](#page-9-4) The proposed features in this document have corresponding

Furthermore, error management at application level would be able to take distribution into account. That is, if an automotive application is distributed over several partitions, and possibly even ECUs, and the BSW would not be able to perform a coordinated termination/restart. The case where the termination or restarting of partitions across several ECUs shall be coordinated (not necessarily synchronized)

NB1: In the remainder of this section, we will refer to Application-level error manager (ALEM) whenever we mean a SW-C which is allowed to trigger partition termination

NB2: This approach does not aim to standardize an ALEM, its behaviour or its

initiate recovery if necessary. [Figure 1](#page-56-0) shows an example of such a setup.

**10.2.2.3 Application-level Error Managers**

managers", i.e., software applications<sup>4</sup>

**SW-C 1**

**OS**

functionalities defined in the FMF.

could be managed by ALEMs.

within the scope of this concept.

and restart.

interfaces.

 4

57 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

The ALEM could also be implemented as a BSW Module, but this is a less flexible solution. This would also entail more effort on specifying an AUTOSAR BSWM for this purpose as well as introducing the notion of a BSW Module that is potentially distributed over several ECUs. This is not

AUTOSAR CP Release 4.3.1

**Complex Drivers**

<span id="page-57-0"></span>**10.3Approach for Terminating and Restarting Partitions**

<span id="page-57-1"></span>and RTE.

**10.3.1 OS features**

Section [10.3.2.](#page-61-0)

other partitions.

budgets and arrival rates.

access rights or deadlines.

zero, one or more SW-Cs per OS-Application.

Applications (see [\[3\]\)](#page-8-8).

**10.3.1.1 OS-Applications**

as startup and shutdown hook functions.

In the subsequent sections, the text describes the support in AUTOSAR OS, BSW

This section describes the basic functionalities and mechanisms provided by the OS that will be used to incorporate the possibility to terminate or restart a partition. Comments on how these fit with the actions necessary for termination and restart of partitions is provided here and more detailed descriptions are then described later in

The AUTOSAR OS uses a construct called "OS-Applications" (see [\[3\]\)](#page-8-8). An OS-Application is a set of OS objects, such as tasks, interrupt service routines, alarms, schedule tables, etc. From the OS point of view an OS-Application forms a cohesive functional unit. For instance application specific hook functions can be defined, such

OS-Applications are used as a basis for partitions, i.e., protection across partitions is enforced at the OS-Application level. Software Partitioning is used for instance for memory access control or timing control, but is a general approach to address error propagation in the system. Partitions are defined to be error containment regions, i.e., with proper enforcement errors occurring in one partition cannot spread out to

For OS controlled objects, there are a number of protection mechanisms available (see [\[3\]\)](#page-8-8). The mechanisms relevant for the termination/restart approach are memory protection and timing protection. Memory protection covers stack and data and, optionally, code of OS-Applications. Timing protection is based on execution time

OS-Applications are divided into i) trusted OS-Applications and ii) non-trusted OS-

Trusted OS-Applications run in privileged mode and may execute with all (OS level) monitoring shut off. That is, a trusted application is assumed to never violate memory

Non-trusted OS-Applications run in non-privileged mode are automatically monitored by the OS w.r.t. memory access and deadline violations. SW-Cs are allocated either to non-trusted OS-Application, or to one trusted OS-Application of BSW. There are

58 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

The system has a single global *Protection Hook*. The Protection Hook is called by the OS when a protection violation occurs, and its role is to decide which action is to be performed as a reaction to the error. The Protection Hook is called with a parameter value indicating the detected violation. The Protection Hook can query which OS-

perform once the hook returns (see above). If no protection hook is configured, the OS will call ShutdownOS(). The return value of the protection hook defines further

PRO\_TERMINATETASK: Forcibly terminate the faulty Task/Category 2 OsIsr

*It is expected that the integrator, together with the application designer, decides on the error handling strategy*, i.e., whether to perform a termination, restart, error

When an application-level request for termination or restart is issued (for details, see Section [10.3.2.4\)](#page-73-0), the decision is already taken and the OS only executes the request. The Protection Hook is not executed for such an externally triggered

Terminating or restarting an OS-Application is an activity solely performed in the OS. In order to terminate or restart a partition, there are a set of cleanup activities which have to be performed in the BSW and potentially also in the SW-Cs of the partition. These cleanup activities will be placed in the OSRestartTask which is only triggered when the return code from the Protection Hook is PRO\_TERMINATEAPPL\_RESTART.

**Important:** For terminating or restarting a partition, the Protection Hook must return PRO\_TERMINATEAPPL\_RESTART in both cases. Otherwise there will be no

The OS provides an API for explicit termination or restart of OS-Applications. This API enables SW-C level triggering of the same mechanisms as triggered by the

PRO\_TERMINATEAPPL\_RESTART: Forcibly terminate the faulty OS-Application

PRO\_TERMINATEAPPL: Forcibly terminate the faulty OS-Application

and trigger the execution of the OSRestartTask.

PRO\_SHUTDOWN: Call ShutdownOS().

opportunity to perform clean-up activities.

**10.3.1.3 TerminateApplication() API**

StatusType TerminateApplication

caused the violation and then decide on necessary actions the OS shall

**10.3.1.2 Protection Hook**

action performed by the OS.

PRO\_IGNORE: Do nothing

Application<sup>5</sup>

filtering etc.

termination or restart.

Protection Hook.

or request a restart).

 5

The API looks as follows:

59 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

It is assumed that the integrator knows the mapping between Os-Application Ids (returned by the OS GetApplicationId() API), partitions, and the name of partitions (used to inform the RTE of a termination

Where Application refers to the ID of the OS-Application (generated during OS configuration), and RestartOption is either RESTART which will trigger the OSRestartTask (equivalent to PRO\_TERMINATEAPPL\_RESTART from the Protection Hook) or NO\_RESTART which simply terminates the OS-Application (equivalent to

The OSRestartTask is a task which is started when the Protection Hook returns PRO\_TERMINATEAPPL\_RESTART. When this task is executing it will be the only task running in the partition. The contents of the OSRestartTask are not standardized by

In the OSRestartTask, one can perform any cleanup activities necessary for being able to terminate or restart a partition. It should be noted that even though the task is named OSRestartTask, there is no automatic restart of the OS-Application (or the OS for that matter). During the execution of the OSRestartTask, there is still an active decision to make whether to terminate or restart the OS-Application (and thereby the

An OS-Application can be in one of the following states (see OS SWS [\[3\]](#page-8-8) and [Figure](#page-60-0) 

 **APPLICATION\_ACCESSIBLE**: In this state, no protection violations have been detected and the software in the OS-Application runs normally.

 **APPLICATION\_TERMINATED**: The OS-Application is no more. Nothing is running. No access allowed from other OS-Applications. The only way to exit

this state is to restart the OS (by restarting the ECU).

 **APPLICATION\_RESTARTING**: The OS-Application is in a state of emergency after the detection of a serious error. No resources of the OS-Application can be accessed from other OS-Applications and only the OSRestartTask is

running. All other tasks/OsIsrs/Alarms/etc. are terminated. The only way to get information into the OS-Application is to poll from the inside (i.e. from inside

(

)

 ApplicationType Application, RestartType RestartOption

PRO\_TERMINATEAPPL from the Protection Hook).

**10.3.1.5 OS-Application state machine**

the OSRestartTask).

**10.3.1.4 OSRestartTask**

AUTOSAR.

partition).

[2\)](#page-60-0):

60 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

**APPLICATION\_ACCESSIBLE**

**APPLICATION\_RESTARTING APPLICATION\_TERMINATED**

AllowAccess(AppID)

TerminateApplication(self, NO\_RESTART)

**Figure 2: OS-Application State Machine**

<span id="page-60-0"></span>The OS-Application is set in the APPLICATION\_ACCESSIBLE state by the StartOS() call. Once it has entered this state, all OS internal setup activities are completed, and the OS-Application is ready for execution. All state changes after startup are due to exceptional events which trigger the Protection Hook, or explicit requests to change

After the Protection Hook returns PRO\_TERMINATEAPPL\_RESTART to the OS, or the application-level request for restart is issued, the state of the OS-Application changes from APPLICATION\_ACCESSIBLE to APPLICATION\_RESTARTING. This means that resources held by the OS-Application are made inaccessible to other OS-Applications and no tasks belonging to the OS-Applications are running (or being activated). The OS then starts the OSRestartTask which can perform any necessary cleaning (e.g., in the SW-Cs and the BSW) before a decision is made to either restart

Going from APPLICATION\_RESTARTING to APPLICATION\_ACCESSIBLE is achieved by allowing access to OS-Application resources using the call

Going from APPLICATION\_RESTARTING to APPLICATION\_TERMINATED is achieved by an explicit request for termination from within the OSRestartTask, i.e., a

Going from APPLICATION\_ACCESSIBLE to APPLICATION\_TERMINATED is achieved by returning PRO\_TERMINATEAPPL from the Protection Hook or by an external request using the TerminateApplication() call with NO\_RESTART as

call to TerminateApplication() with the ego-ID and NO\_RESTART as parameters.

the state of an OS-Application by calls to TerminateApplication().

or completely terminate the OS-Application.

AllowAccess() in the OSRestartTask.

**stm OS Application State Machine**

RESTART)

Initial

PRO\_TERMINATEAPPL\_RESTART, TerminateApplication(AppID,

61 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

PRO\_TERMINATEAPPL, TerminateApplication(AppID,

NO\_RESTART)

parameter. This transition should not be used when dealing with partitions as no cleanup activities will be performed here and thus the partition is potentially left in an

When in APPLICATION\_RESTARTING calling TerminateApplication() with ego-ID and RESTART does not make sense. In fact may lead to an infinite loop (a new OSRestartTask is started, which may again call TerminateApplication with the ego-ID

At the OS level, an OS-Application can be terminated or restarted, as described above. Taking the step to partitions, we need to recognize that a partition is based on OS-Applications, but also encompasses BSW resources as well as SW-Cs, and may potentially have links and dependencies to external resources such as CDDs. Simply terminating or restarting an OS-Application will not be sufficient for terminating or restarting a partition: cleanup activities in the BSW as well as the SW-Cs (and

The description provided in this section uses the Protection Hook, the OSRestartTask and suitable functionalities in the RTE and BSW to implement the termination and restart of partitions. It should be noted that this is only one example of how this functionality can be incorporated – other solutions may be defined. The error handling strategy is not standardized by AUTOSAR. Using the basic mechanisms provided by AUTOSAR, different approaches to error handling could be

This description presents a suggestion for a partition state machine, usage of both Protection Hook and OSRestartTask and relevant calls to RTE and BSW, as well as

Error handling at partition level starts with the detection of an error which is serious enough to trigger a termination or restart of the said partition. Two sources for such errors are possible in AUTOSAR: 1) The OS detects (using HW support) protection violations (either memory access violation or timing protection violation) performed by a partition, corresponding to UC1 in Section [10.2.1,](#page-54-1) and 2) A SW-C can also detect (or be notified) of an error which requires a partition to be terminated or restarted and then requests this action by the OS, corresponding to UC2 in Section [10.2.2.](#page-55-0) A dedicated API exists for this and can also be used to terminate the own Partition

necessary glue to get termination/restart working with AUTOSAR.

inconsistent state which may persist in future starts of the ECU.

**10.3.2 Going from OS-Applications to partitions**

potentially CDDs) may be necessary.

**10.3.2.1 Partition state machine**

<span id="page-61-0"></span>and RESTART).

implemented.

(suicide).

error handling<sup>6</sup>

 6

62 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

The state machine described here is not provided by the AUTOSAR BSW. It is used here as a vessel for explaining the various states of a partition and which activities and conditions apply in these states

During its lifetime, a partition can be in a number of different states with respect to

. These states are described in [Figure 3.](#page-62-0)

[Figure 3](#page-62-0) shows the states and transitions, and [Table 10-1](#page-62-1) and [Table 10-2](#page-66-0) give the corresponding state information and actions, and triggering conditions, respectively.

**P\_PREACTIVE P\_ACTIVE P\_TERMINATING**

6

**P\_RESTARTING P\_TERMINATED**

5

**Figure 3: Partition state machine**

<span id="page-62-0"></span>The state machine has two stable states, P\_ACTIVE and P\_TERMINATED. Additionally, the transient states P\_TERMINATING and P\_RESTARTING are where the termination and restarting activities are being carried out. The P\_PREACTIVE state indicates that the partition is not yet operational. This should be interpreted as a form of *UNDEFINED* state. Note that the state machine only captures the error handling state at system level of the partition; all other states and modes related to the partition and the SW-Cs within it are encapsulated in the P\_ACTIVE state. This state machine is linked to the overall ECU state machine, since an ECU reset triggers

In the state machine, we have included an entity called "ECU reset" to illustrate that a controlled ECU Reset (i.e. managed by EcuM) is possible only in the stable states P\_ACTIVE and P\_TERMINATED. It should be noted however, that an uncontrolled ECU reset (triggered via the reset pin on the micro controller) can occur in any state.

**Table 10-1: The states of a partition w.r.t. Error Handling.**

P\_PREACTIVE N/A Partition is not yet up and running.

<span id="page-62-1"></span>Partition state OS-Application state Description

<sup>2</sup> 0 1

4

7

ECU Reset

8

**stm Partition State Machine**

a "restart" of the state machine.

specifically for a given ECU.

Initial

63 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

and the transitions between them. If this state machine is to be implemented, this should be designed

AUTOSAR CP Release 4.3.1

3

64 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

P\_ACTIVE APPLICATION\_ACCESSIBLE Partition running normally.

P\_TERMINATING APPLICATION\_RESTARTING Partition is being terminated.

AUTOSAR CP Release 4.3.1

All activities performed during normal ECU Startup are being performed. The RTE part of each partition is started, BSW resources are initialised, OS-Applications are set up, etc. These activities are the normal start-up activities of the ECU.

In this state, the partition adheres to the overall ECU state. The partition remains in the P\_ACTIVE state also while the Protection Hook is executed as a result of a protection violation.

Upon entry into this state, the

necessary to start partition execution (init runnables, activating schedule tables,

In this state, some of the following actions may have to be performed:

 Report to DEM. Note that this is suggested to be done by the Protection Hook or the caller of TerminateApplication(), not

by the OSRestartTask. OS-Application is in the state APPLICATION\_RESTARTING

. Access from other OS-Applications to resources in the terminating OS-Application

is not allowed by the OS. Avoid shutdown, sleep, or

> or to the BswM. While a partition is in this state, the

reset of the ECU by requesting a certain mode to EcuM-Fixed

following needs to be done:

etc.).

RTE performs actions

65 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

P\_TERMINATED APPLICATION\_TERMINATED Partition is terminated and will no

P\_RESTARTING APPLICATION\_RESTARTING The partition is being restarted and

AUTOSAR CP Release 4.3.1

Notify COM to stop

signals.

partition.

configuration).

ECU must not be shut down.

communication for relevant

 Issue "No Communication" to ComM on behalf of the

entities in WdgM (according to

 Invalidate relevant NvM-blocks (according to configuration). Cancel pending jobs in the

NvM on relevant NvM blocks (according to configuration). Notify relevant CDDs that the partition is terminated such

Stop relevant supervised

that they can perform necessary clean-up.

can be taken. RTE shall ensure

(Section [10.3.5\)](#page-75-1).

partition to the

Application to the

state.

ECU is reset.

when finished.

Trigger transition of the

P\_TERMINATED state. Trigger transition of the OS-

longer execute any SW-Cs until the

RTE ensures communication

will return to the P\_ACTIVE state

consistency (Section [10.3.5\)](#page-75-1).

 Notify IOHW abstraction layer that the partition is terminated, such that appropriate actions

communication consistency

 The RTE shall not activate any tasks in a terminating partition.

APPLICATION\_TERMINATED

level

OS

re

be an OS

partition

signals.

partition

re

(partition) ready

in the restarting OS

Notify RTE to perform

-initialization.

Notify COM to restart

Application is disallowed.

Avoid shutdown, sleep, or

a certain mode to EcuM

or to the BswM. While a partition is in this state, the

ECU must not be shut down.

communication for relevant

 Issue "No Communication" to ComM on behalf of the

Reset relevant supervised

Cancel pending jobs in the

NvM on relevant NvM blocks (according to configuration). Notify relevant CDDs that the partition is restarting such that they can perform necessary

 Notify IOHW abstraction layer that the partition is restarting, such that appropriate actions

communication consistency (Section [10.3.5\)](#page-75-1). [RTE] RTE shall not activate any

entities in WdgM.

-initialization.

can be taken. RTE shall ensure

66 of 78 Document ID 378

- AUTOSAR confidential

-

AUTOSAR CP Release 4.3.1

In this state, some of the following actions may have to be performed:

 Report to DEM. Note that this is suggested to be done by the Protection Hook or the caller of TerminateApplication(), not

by the OSRestartTask. Partition is restarted at OS

The end results shall

-to -be

-Application

by the RTE. Access from other

-specific clean

reset of the ECU by requesting

-Applications to resources

-

-

-started

-up and

-Fixed

: AUTOSAR\_EXP\_ApplicationLevelErrorHandling

67 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

<span id="page-66-0"></span>**Table 10-2: The transitions between states in the error handling state machine.**

Transition Description

running.

ECU Startup

P\_PREACTIVE

P\_PREACTIVE

P\_ACTIVE

0

1

ECU Startup N/A Normal ECU startup. Not affected by

ECU Reset N/A ECU reset (here this also includes a

AUTOSAR CP Release 4.3.1

Trigger transition of the

state. [BswM]

Application to the

tasks in a terminated partition.

APPLICATION\_ACCESSIBLE state which will notify the OS to once again allow access from other OS-Applications.

partition to the P\_ACTIVE

Trigger transition of the OS-

NOTE: If an application shall be restartable, the application has to take care of its NvM blocks itself. That is, it must perform consistency checks and any refresh or write-back activities necessary after a restart.

error handling. All partitions are set in

complete shut-off and cold start of the ECU) will set the partition in the P\_ACTIVE state after a normal startup. This is the only way to leave the P\_TERMINATED state. Note that this means that even after a sleep/wakeup, the partition remains

the P\_PREACTIVE state.

in the P\_TERMINATED state.

When the ECU begins its startup, all partitions are in the P\_PREACTIVE state indicating that they are not yet up and

When RTE is started, the partition can move to the P\_ACTIVE

state. Triggered when OS and RTE startup is finished.

An event has occurred that initiates the termination of a partition:

call to the Protection Hook.

necessary for terminating the partition are initiated.

be communicated to the OSRestartTask by other means.

An event has occurred that initiates the restart of the partition:

Application from INACCESSIBLE to TERMINATED.

necessary for terminating the partition are initiated.

the partition can go back to the P\_ACTIVE state.

Protection Hook is executed and returns PRO\_IGNORE.

call to the Protection Hook.

set to RESTART.

APPLICATION\_ACCESSIBLE.

to RESTART.

The OS receives PRO\_TERMINATEAPPL\_RESTART from a

A call to TerminateApplication() is made with parameter set

The OS triggers the OSRestartTask. In that task, all actions

Note: The OS cannot distinguish between this transition and the transition P\_ACTIVE P\_RESTARTING. This distinction needs to

When all clean-up activities related to termination are completed the partition is considered terminated. The transition to the P\_TERMINATED state is linked with the transition of the OS-

The OS receives PRO\_TERMINATEAPPL\_RESTART from a

A call to TerminateApplication() is made with the parameter

The OS triggers the OSRestartTask. In that task, all actions

Note: The OS cannot distinguish between this transition and the transition P\_ACTIVE P\_TERMINATING. This distinction needs

When all clean-up activities related to termination are completed

The transition to the P\_ACTIVE state is linked with the transition of the OS-Application from APPLICATION\_RESTARTING to

to be communicated to the OSRestartTask by other means.

2

3

4

5

6

P\_ACTIVE P\_TERMINATING

P\_TERMINATING P\_TERMINATED

P\_ACTIVE P\_RESTARTING

P\_RESTARTING

P\_ACTIVE

P\_ACTIVE

P\_ACTIVE

68 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

An event occurred that initiates the shutdown of the OS (i.e., ECU), i.e., the OS receives a PRO\_SHUTDOWN from the Protection Hook.

This could also be the result of an ECU shutdown triggered by another source (external watchdog) and managed by the EcuM.

After an ECU reset the partition will move to the P\_ACTIVE state after normal start-up. This is the only transition for the partition from the P\_TERMINATED state. Note that this means that, even after

sleep/wakeup a terminated partition is still terminated.

This will eventually lead to ECU reset.

The Protection Hook implements the overall error handling strategy for the partition related to protection violations. When the OS detects a protection violation, the Protection Hook will be called and a decision on proper reaction to the detected error

The following information should be gathered to form the basis for the decision on

 **Partition ID**: in which partition has the protection violation occurred? There is only one Protection Hook for the entire ECU, so the partition ID is necessary to implement partition specific error handling strategies. The partition ID can be found using GetApplicationID(). This call will return the identifier of the OS-

 **Error type**: what was the reason for the protection violation? Depending on the type of violation, different reactions may be selected. The error type is

**Partition restart counter**: how many times has the partition been restarted

of times (pre-defined threshold) it may be more suitable to terminate the

 **OS-Application State**: what is the state of the offending OS-Application? If the OS-Application is in the APPLICATION\_RESTARTING state, this is an indication that there is an error in the error handling. This can only occur if a

This information allows the integrator/developer to define an error handling strategy which takes into account relevant information about the partition, the error and the

protection violation occurs while executing the OSRestartTask.

Based on the input the Protection Hook needs to decide what to do:

(since the last ECU startup)? If a partition has been restarted a certain number

partition instead of attempting another restart. The restart counter needs to be implemented by the integrator/developer, e.g., using a static structure to store

**10.3.2.2 Error handling strategy in the Protection Hook**

Application to which the offending task belongs.

provided as a parameter to the Protection Hook.

the counters of the relevant partitions.

7

8

P\_ACTIVE

P\_TERMINATED

ECU Reset

ECU Reset

can be made.

how to react to the violation:

error handling history.

69 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

 **Do nothing.** If the cause of the protection violation was identified as transient and benign and continued execution is not foreseen to experience any

problems, this may be a viable option. For this, the Protection Hook shall

 **Restart the partition.** If the cause of the protection violation was identified transient and a re-initialisation of the partition is foreseen to ensure that execution will not experience any problems, this may be a viable option. For this, Protection Hook shall return PRO\_TERMINATEAPPL\_RESTART as this will trigger the OSRestartTask where additional clean-up/re-initialisation of the BSW and SW-Cs will be performed. Note that the same return code is used for

termination of a partition, so the decision has to be communicated to the

 **Terminate the partition.** If the cause of the protection violation is deemed permanent, or a re-initialisation is not seen as being a successful reaction, termination may be a viable option. For this, Protection Hook shall return

**Shutdown OS/ECU.** If the cause of the protection violation is deemed so

PRO\_TERMINATEAPPL\_RESTART as this will trigger the OSRestartTask where additional clean-up/re-initialisation of the BSW and SW-Cs will be performed. Note that the same return code is used for termination of a partition, so the decision has to be communicated to the OSRestartTask in some other way.

severe that the only alternative is to shut down the ECU, then this is done by return PRO\_SHUTDOWN. This will trigger a shutdown of the OS which in turn will

eventually shut down the entire ECU. The OSRestartTask is not triggered. The Protection Hook may also return PRO\_TERMINATEAPPL. This will terminate the OS-Application at the OS level but will not trigger the OSRestartTask. Therefore, there is no way to perform clean-up activities in the BSW or SW-Cs or elsewhere and the risk for an inconsistent state in the ECU is very high. Thus, in the approach

The option to terminate only the offending task by returning PRO\_TERMINATETASK shall not be used, since it does not terminate the whole partition. This way, consistency issues only arise in inter-partition communication, where they are more

When a decision has been made on the proper reaction to the error, a report must be made to the DEM to log this event. If this report is not made by the Protection Hook, the decision needs to be communicated to the reporting entity. Note that the OSRestartTask will only be triggered if the return value is

Before returning to the OS and thereby notifying the OS of the decision the Protection Hook must notify the RTE such that the RTE can guarantee data and communication consistency across partitions (and ECUs). This is done with the call Rte\_PartitionTerminated\_<partition>() if the partition is to be terminated or

<span id="page-69-0"></span>Rte\_PartitionRestarting\_<partition>() if the partition is to be restarted.

**10.3.2.3 Clean-up activities in the OSRestartTask**

activities necessary for terminating or restarting a partition.

return PRO\_IGNORE.

OSRestartTask in some other way.

described here, this return code is not used.

easily identified and handled.

PRO\_TERMINATEAPPL\_RESTART.

70 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

In the OSRestartTask the integrator/developer places all the clean-up and notification

As the OSRestartTask is triggered for restarting as well as terminating partitions, the first thing to do is to find out what the required actions shall be. There are no standard AUTOSAR mechanisms to communicate the decision from the Protection Hook to the OSRestartTask, so this would have to be implemented explicitly. A suggested solution is to implement the presented partition state machine and let the OSRestartTask check the state variable holding the current state of the partition. If it is P\_TERMINATING the partition shall be terminated and if it is P\_RESTARTING it

Once it is known whether the partition shall be restarted or terminated, proper cleanup actions can be performed. [Table 10-3](#page-72-0) contains some actions which may have to

Issue a request to stop sending signals (I-PDU groups) for the

 Issue a request to stop sending signals (I-PDU groups) for the partition being restarted. After other cleanup activities are

finished, sending of signals is started again and their values are

Issue a "No communication" request on behalf of the partition to

Issue a "No communication" request on behalf of the partition to

 No explicit clean-up necessary. However, calls from DCM to terminated partitions will be left unanswered. The RTE will

 No explicit clean-up necessary. However, calls from DCM to will be left unanswered during restart. The RTE will indicate a time-

shall be restarted.

be performed for restart and termination.

terminated partition.

re-initialized.

ComM.

ComM.

out to the caller.

**Module Clean-up activities**

Restart:

Restart:

Restart:

COM Terminate:

ComM Terminate:

DCM Terminate:

71 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

indicate a time-out to the caller.

 No explicit clean-up necessary. However, monitors contained in terminated partitions need to be managed, e.g., shut off.

Run-time information of monitors located in the restarted partition

certain mode to EcuM-Fixed or to the BswM. When clean-up is

certain mode to EcuM-Fixed or to the BswM. When clean-up is completed, this request can be cancelled. The SW-Cs of the partition will issue similar requests when execution commences.

 Invalidate relevant blocks belonging to the partition (note that not all blocks of a partition may require invalidation). Outstanding requests from the terminated partition shall be removed from the

 No impact. Restart activities and consistency checks for NvM must be handled by the SW-Cs. This may include invalidating

Note: An integrator may decide which blocks can be "trusted" also in case of a termination. This makes different policies for "normal"

Avoid shutdown, sleep, or reset of the ECU by requesting a

Avoid shutdown, sleep, or reset of the ECU by requesting a

completed, this request can be cancelled.

**Module Clean-up activities**

Restart:

Restart:

Restart:

job queue.

invalid blocks after a restart.

needs to be managed.

DEM Terminate:

EcuM Terminate:

NvM Terminate:

72 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

shutdown and "exceptional" shutdown of partitions possible.

Stop all supervised entities belonging to the partition.

the time to restart the partition into account

actions necessary.

be restarted.

very application specific.

be very application specific.

The integrator has to choose either to temporarily stop the

supervision during restart or configure the watchdog by taking

The local RTE of the partition has already been notified by the

Once all clean-up activities in the BSW have been completed

Set relevant IOs of IoHwAb to proper values. This is likely to be

Reset relevant IOs of IoHwAb to proper values. This is likely to

Notify relevant CDDs that the partition is being terminated. The

Notify relevant CDDs that the partition is being restarted. The

CDDs will then have to take appropriate actions.

CDDs will then have to take appropriate actions

**Table 10-3. Clean-up activities for BSW**

<span id="page-72-0"></span>All clean-up activities in BSW must be initiated with CallTrustedFunction() in order to switch to the BSW OS-Application, since the OSRestartTask is running in an OS-

and the partition is ready for execution again, the RTE needs to

Protection Hook that the partition is being terminated. No further

**Module Clean-up activities**

Restart:

Restart:

Restart:

Restart:

WdgM Terminate:

RTE Terminate:

IoHwAb Terminate:

CDD Terminate:

73 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

Application that is currently in the state APPLICATION\_RESTARTING.

Note that clean-up activities in BSW modules are not necessarily synchronous. Thus,

Once all relevant BSW clean-up activities are completed, the OSRestartTask can

o Request the OS to allow access to the OS-Application by calling

o Call TerminateApplication(self, NO\_RESTART) which will terminate the

the OS-Application in the APPLICATION\_TERMINATED state.

In UC2, a trusted SW-C can trigger a termination/restart of another partition. Such an

Rte\_PartitionTerminated\_<partition>() or will be restarted using the call

trigger the OSRestartTask so that clean-up activities can be performed.

From this point, the actions will be the same as when the Protection Hook returns its

Automotive applications can be distributed over several partitions and thus over several ECUs. The TerminateApplication() call only covers local partitions (i.e. on the same ECU as the caller), so the handling of distributed applications needs to be

One way to implement a distributed monitoring and control of related partitions is to have a dedicated application-level error manager (ALEM) in each ECU. The ALEM will monitor and control the partitions in an ECU and can communication relevant information and requests for termination or restart of remote partitions to the ALEMs

OSRestartTask can decide which actions to take once the clean-up activities

TerminateApplication(<partition>, RESTART). The value RESTART is needed to

OS-Application without triggering the OSRestartTask again. This will set

AllowAccess(). This will set the OS-Application state to

o Request a restart of the partition local RTE by calling

o Call TerminateTask() to terminate the OSRestartTask.

there may be a need to wait for all activities to be completed.

Rte\_RestartPartition\_<partition>().

o Set the partition state to P\_TERMINATED.

external trigger requires the following actions to be made in the SW-C:

3. Initiate termination/restart of the partition with the call

1. Notify RTE whether the partition will be terminated using the call

2. Make sure to post the decision (termination or restart) such that the

APPLICATION\_ACCESSIBLE. o Set the partition state to P\_ACTIVE.

<span id="page-73-0"></span>**10.3.2.4 Externally triggered restart or termination**

Rte\_PartitionRestarting\_<partition>().

perform the final activities:

commence.

4. Report to DEM.

considered at application level.

decision.

concerned.

If the partition is to be restarted

If the partition is to be terminated

74 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

<span id="page-74-0"></span>**10.3.3 Sequence diagram for termination and restart of a partition**

The details are described in Section [10.3.2.](#page-61-0)

ProtectionHook

PRO\_TERMINATEAPPL\_RESTART

ActivateTask

AllowAccess

TerminateApplication(<self>, NO\_RESTART)

TerminateTask

**sd TerminateRestartPartition**

Os-Application state for the considered Partition.

**APPLICATION\_ACCESSIBLE**

**APPLICATION\_RESTARTING**

**APPLICATION\_ACCESSIBLE**

**alt Restart** [Restart]

**APPLICATION\_TERMINATED**

[Terminate]

The sequence of events for terminating or restarting a partition is shown in [Figure 4.](#page-74-1)

O S ProtectionHook OSRestartTask RTE BSW modules

**opt CleanupExample**

CallTrustedFunction(cleanup\_IO)

CallTrustedFunction(cleanupNVM)

CallTrustedFunction(isNVMcleanupFinished)

CallTrustedFunction(Init\_IO) CallTrustedFunction(Init\_NVM)

CallTrustedFunction(IsNvmReInitFinished)

Rte\_PartitionTerminated\_<Partition> / Rte\_PartitionRestarting\_<partition>

**loop Polling** [not CLEANUP\_FINISHED]

**alt wait** [not CLEANUP\_FINISHED]

> delay (OsAlarm)

delay (OsAlarm)

Rte\_RestartPartition\_<Partition>

**opt ReInitExample**

**loop Polling** [not REINIT\_FINISHED] **alt wait** [not REINIT\_FINISHED]

75 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

<span id="page-74-1"></span>**Figure 4: Sequence diagram showing the interactions when terminating or restarting a partition.**

AUTOSAR CP Release 4.3.1

Cleanup activities can be individually triggered from the OSRestartTask (note: CallTrustedFunction shall be used to switch to the BSW partition), or the RestartTask can trigger the BSW Mode Manager (BswM) which can be configured with an action list containing the cleanup activities (the BswM must also be triggered using CallTrustedFunction). The cleanup activities are project specific. This example contains synchronous and asynchronous

Re-initialization of the BSW resources for the considered Partition.

For both Termination and Restart, the OS is requested to terminate the Os-Application and start the Os-Application's OSRestartTask.

activities.

By placing each application requiring protection in an OS-Application, partitioning between applications is achieved. Possible reactions to errors include terminating

Applications may also be spread across multiple partitions to provide more finegrained protection, but this may incur communication overhead during run-time, due

An OEM requiring specific error handling policies needs to place applications in different partitions. Furthermore, if forcible termination and restart of applications (i.e., partitions) is required, dedicated trusted SW-Cs can request this by the OS. UC2 is

Any application-level inconsistencies arising from restarting a partition are expected to be handled by the SW-Cs themselves. However, SW-Cs can trust the RTE to behave consistently and in a defined way w.r.t. terminated/restarting partitions. Section [10.3.5.3](#page-75-2) presents the consistency requirements needed for the RTE to

BSW consistency needs to be ensured by clean-up activities performed when restarting or terminating a partition. Details about these activities are described in

and restarting of the affected partition. UC1 is therefore fully covered.

<span id="page-75-0"></span>**10.3.4 Support for Use Cases**

**10.3.4.1 UC1: SW Partitioning**

<span id="page-75-1"></span>therefore fully covered.

achieve this.

<span id="page-75-2"></span>Section [10.3.2.3.](#page-69-0)

**10.3.5 Consistency Aspects**

**10.3.5.2 BSW consistency**

**10.3.5.1 Application-level consistency**

**10.3.5.3 Communication consistency**

to communication across partition boundaries.

**10.3.4.2 UC2: OEM Specific Error Handling**

76 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

where SW-Cs (contained in the partitions) are terminated or restarted.

When a partition is terminated or restarted, this may lead to a (temporary) loss of communication between communicating parties. In all such cases, AUTOSAR must ensure that the system is consistent, i.e., the system can still make progress without undesired side-effects. It is the job of the application developers to handle cases

To handle the case where a partition is terminated and consequently no longer able to react to events, the behaviour of the system w.r.t. the terminated partition must be defined. Note that since the error containment region is the partition, consistency for intra-partition communication is irrelevant, since all tasks in the partition are terminated. Thus only inter-partition (superset of inter-ECU) communication can lead

The main principle shall be as follows: Consider the case where we have two partitions interacting with each other. At some point, one of the partitions is terminated (restarted). For the remaining partition, the perception of this shall be the same regardless of whether the terminated (restarted) partition resides on the same ECU or another ECU. As a consequence, the RTE behaviour shall be the same in

This principle implies that timeout monitoring shall be used to detect if the receiver of information (both in SR and CS communication) is terminated. Trying to initiate communication with a partition which is terminated (or being restarted) shall result in a timeout notification, the same as if the original signal had been lost or the receiving ECU did not respond. Also, it does not impose on the partition to "know" if communication is local or remote, even in case of failure. After a partition is restarted its state might be inconsistent with other partitions' view of the state. For instance, if there is a dependency between two messages (both CS & SR) it may be broken by a

The integrator has the overall responsibility for implementing the terminate and restart actions required by providing the code for the Protection Hook and the Restart Task as well as any glue code necessary for coordination and proper incorporation of

The following is a checklist of things that need to be done by the integrator or

developer in order to get proper handling of termination and restart of partitions: 1. Decompose applications into SW-Cs and group the SW-Cs according to

2. Configure partitions and OS-Applications in accordance with outcome of

3. Indicate for each SW-C whether it can be terminated or restarted (and of course, make sure the implementation of the SW-C supports this). 4. Indicate for each partition whether it can be terminated or restarted.

5. Decide upon error handling policies and strategies for the partitions. Base decision of restart and termination of a given partition on e.g. error type and number of previous restarts, and any other information relevant for the

6. Implement the chosen policies and strategies in the Protection Hook

chosen partitions/error containment regions.

o PRO\_IGNORE if nothing shall be done.

to consistency problems.

**10.4Integrator Responsibility**

both cases.

<span id="page-76-0"></span>restart.

the functionality.

decomposition.

decision.

decision.

77 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -

the RTE of the decision using Rte\_PartitionTerminated\_<partition>() or

(remember that there is one global Protection Hook for the entire ECU). Notify

Rte\_PartitionRestarting\_<partition>(). Return the proper code representing the

o PRO\_TERMINATEAPPL\_RESTART if the partition shall be restarted or

o PRO\_SHUTDOWN if the OS (and thus eventually the ECU) shall be shut

terminating and when restarting a partition, and that the necessary clean-up

terminated or restarted in order to perform the correct clean-up actions. The suggested way to do this is to implement the partition state machine described

TerminateApplication() API to control the termination and restart of partitions

8. If there is a need for application-level coordination of error handling across multiple partitions, implement an application-level error manager (ALEM) either as a dedicated SW-C or as part of another SW-C. Note that such an

ALEM must not be in any of the partitions it is set to monitor. Use the

7. Implement the necessary clean-up actions in the OSRestartTask of the partition (there is one such task per partition) and configure the BSW accordingly. Remember that this task should be triggered both when

actions are not necessarily the same for both activities. Thus, the OSRestartTask must be able to find out whether the partition shall be

terminated.

down.

in Section [10.3.2.](#page-61-0)

from an ALEM.

78 of 78 Document ID 378: AUTOSAR\_EXP\_ApplicationLevelErrorHandling - AUTOSAR confidential -