Requirements on Security Management for Adaptive

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

• Initial Release

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 881

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 39

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 39

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Requirements Specification](#page-6-0) 7

[4 Requirements Tracing](#page-17-0) 18

[5 References](#page-19-0) 20

[A Protected Runtime Environment](#page-21-0) 22

[A.1 Introduction](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.2 Protection against Memory Corruption Attacks](#page-21-2) . . . . . . . . . . . . . . 22 [A.2.1 Overview](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.2.2 Secure Coding](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.2.3 Attacks and Countermeasures](#page-24-0) . . . . . . . . . . . . . . . . . 25 [A.2.3.1 Code Corruption Attack](#page-24-1) . . . . . . . . . . . . . . . . 25 [A.2.3.2 Control-flow Hijack Attack](#page-24-2) . . . . . . . . . . . . . . . 25 [A.2.3.3 Data-only Attack](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [A.2.3.4 Information Leak](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 [A.2.4 Existing Solutions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 A.2.4.1 W ⊕ [X, Write xor Execute, Data Execution Preven-](#page-27-1)

[tion \(DEP\)](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28

[tion \(CPS\)](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34

Document ID 881: AUTOSAR\_RS\_SecurityManagement

[A.2.4.2 Stack Smashing Protection \(SSP\)](#page-28-0) . . . . . . . . . . 29 [A.2.4.3 Address Space Layout Randomization \(ASLR\)](#page-29-0) . . . 30 [A.2.4.4 Control-flow Integrity \(CFI\)](#page-31-0) . . . . . . . . . . . . . . . 32

[A.2.4.6 Pointer Authentication](#page-34-0) . . . . . . . . . . . . . . . . . 35

[A.2.4.5 Code Pointer Integrity \(CPI\), Code Pointer Separa-](#page-33-0)

[A.3 Isolation](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [A.3.1 Horizontal Isolation](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [A.3.1.1 Virtual Memory](#page-35-1) . . . . . . . . . . . . . . . . . . . . . 36 [A.3.2 OS-Level Virtualization](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [A.4 Vertical Isolation](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

— AUTOSAR CONFIDENTIAL —

[3.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Identity and Access Management](#page-6-2) . . . . . . . . . . . . . . . . . . . . . 7 [3.3 Secure Communication](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.4 Protected Runtime Environment](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [3.4.1 Inter-Process Separation](#page-12-1) . . . . . . . . . . . . . . . . . . . . 13 [3.4.2 Process-System Separation](#page-14-0) . . . . . . . . . . . . . . . . . . 15 [3.4.3 Protection against Memory Corruption Attacks](#page-15-0) . . . . . . . . 16 [3.4.4 Design Rules](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Table of Contents**

3 of 39

[5] Guidelines for the use of the C++14 language in critical and safety-related sys-

<span id="page-3-8"></span>[9] The Geometry of Innocent Flesh on the Bone: Return-into-libc without Function

[16] AMD64 Architecture Programmer's Manual Volume 2: System Programming

<https://www.ibm.com/developerworks/systems/library/es-archguide-v2.html>

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

**Bibliography**

AUTOSAR\_TR\_Glossary

<span id="page-3-4"></span><span id="page-3-3"></span>[4] SoK: Eternal War in Memory

<span id="page-3-2"></span>[3] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_RS\_CPP14Guidelines

<http://www.openbsd.org/33.html>

Calls (on the x86)

<span id="page-3-12"></span>[12] Code-Pointer Integrity

<span id="page-3-15"></span>[15] Control-flow Integrity

4 of 39

[13] ARM Pointer Authentication

<https://lwn.net/Articles/718888/>

<span id="page-3-7"></span>[8] Smashing The Stack For Fun And Profit <http://phrack.org/issues/49/14.html>

<span id="page-3-5"></span>[6] The SPARC Architectural Manual, Version 8

<http://sparc.org/wp-content/uploads/2014/01/v8.pdf.gz>

<span id="page-3-9"></span>[10] Jump-oriented Programming: A New Class of Code-reuse Attack

<span id="page-3-6"></span>[7] OpenBSD-3.3 announcement, public release of WˆX

<span id="page-3-11"></span><span id="page-3-10"></span>[11] On the Expressiveness of Return-into-libc Attacks

<span id="page-3-14"></span><span id="page-3-13"></span>[14] PaX ASLR (Address Space Layout Randomization)

<http://support.amd.com/TechDocs/24593.pdf>

<span id="page-3-17"></span>[18] PowerPC Operating Environment Architecture Book III

<span id="page-3-18"></span>[19] Linux Kernel, Summary of changes from v2.6.7 to v2.6.8

<http://public.dhe.ibm.com/software/dw/library/es-ppcbook3.zip>

<https://www.kernel.org/pub/linux/kernel/v2.6/ChangeLog-2.6.8>

<span id="page-3-16"></span>[17] PowerPC Architecture Book, Version 2.02

<span id="page-3-1"></span>[2] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-3-0"></span>[1] Glossary

tems

<span id="page-4-3"></span>[22] Flipping bits in memory without accessing them: An experimental study of DRAM

<span id="page-4-6"></span>[24] ANVIL: Software-Based Protection Against Next-Generation Rowhammer Attacks

<https://man.openbsd.org/cgi-bin/man.cgi/OpenBSD-current/man2/pledge.2>

This document specifies the requirements of Adaptive Applications to the functional cluster Security of the AUTOSAR Adaptive Platform. The motivation is to provide stan-

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

<span id="page-4-5"></span><span id="page-4-4"></span>[23] Drammer: Deterministic Rowhammer Attacks on Mobile Platforms

<span id="page-4-8"></span><span id="page-4-7"></span>[26] Frequently Asked Questions for FreeBSD 10.X and 11.X

dardized and portable security in Adaptive Applications.

<span id="page-4-1"></span>[20] PAX

<span id="page-4-2"></span>[21] CPI LLVM on github

disturbance errors

[25] A seccomp overview

[27] pledge(2)

5 of 39

<https://github.com/cpi-llvm>

<https://lwn.net/Articles/656307/>

<span id="page-4-0"></span>**1 Scope of Document**

<https://pax.grsecurity.net/docs/pax.txt>

for access control decisions. The necessary information is stored in the application manifest files which are distributed during pro-

requested operation is permitted or not. The access control de-

based on the access control policy. It determines if the applica-

vided by the PDP. It communicates directly with the PDP to re-

Is a framework designed to be uniformly applicable to implementers of the AUTOSAR AP. The framework is about managing

a capability the AUTOSAR Application explicitly possesses the right to access resources/functionality that require this capability.

• Calling a specific interface in the functional cluster A capability is the explicit documentation of rights of an Adaptive

Document ID 881: AUTOSAR\_RS\_SecurityManagement

The glossary below includes acronyms and abbreviations relevant to AP\_RS\_SecurityManagement that are not included in the AUTOSAR Glossary [\[1\]](#page-3-0).

Access Control Policy This is an artifact which holds the information defining the basis

Access Control Decision The access control decision is a Boolean value indicating if the

Policy Decision Point (PDP) This component makes the access control decision for a request

Policy Enforcement Point (PEP) This component enforces the access control decision that is pro-

ceive the access control decision.

access rights to AUTOSAR entities. Identity Information Consists of an Application ID, Application instance ID, and their corresponding capabilities Capability A capability is a property of an AUTOSAR Application. By having

Typical examples for a capability are:

Application for the IAM framework.

**Table 2.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

• Providing a specific service interface • Having access to a provided interface

cision is based on access control policies.

tion is allowed to perform the requested task.

visioning.

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

Identity and Access Manage-

ment (IAM)

6 of 39

The AUTOSAR Adaptive Platform Security provides services for Adaptive Applications and other clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive

<span id="page-6-3"></span>**[RS\_SEC\_03001] Limited access to adaptive platform services or APIs** d

*Description:* An adaptive platform instance shall provide means to limit application access to

*Description:* Access control policies shall be enforced during startup of adaptive applications

*Rationale:* Applications that depend on access control during startup have to covered by IAM. Therefore IAM should be available as soon as possible.

<span id="page-6-5"></span>**[RS\_SEC\_03003] Access control shall be enforced by the Adaptive Platform**

*Description:* Access control shall be enforced by the Adaptive Platform Foundation

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

<span id="page-6-0"></span>**3 Requirements Specification**

• Identity and Access Management

• Protected Runtime Environment

<span id="page-6-2"></span>**3.2 Identity and Access Management**

platform services or APIs.

<span id="page-6-4"></span>**[RS\_SEC\_03002] Access control policies shall be enforced** d

that need access control.

and not by the application.

Platform Security is responsible for all aspects which regards to:

<span id="page-6-1"></span>**3.1 Functional Overview**

• Secure Communication

• Crypto Stack

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

**Foundation** d

7 of 39

*Supporting*

*Supporting*

*Rationale:* Applications are considered to potentially being compromised.

<span id="page-7-0"></span>**[RS\_SEC\_03004] Applications shall be prevented from taking control over the**

*Description:* Applications shall be prevented from taking control over the PEP and PDP

*Rationale:* Appropriate measures have to be implemented. A working protected runtime

*Description:* Applications must be prevented from circumventing PEPs by using other APIs

<span id="page-7-2"></span>**[RS\_SEC\_03006] Prevent applications from gaining information about the per-**

gaining information about the permissions of other applications. *Rationale:* Applications should not be able to gather information about the access rights of

*Description:* The Adaptive Platform Foundation shall prevent applications from

<span id="page-7-3"></span>**[RS\_SEC\_03007] Access control policies shall be available to the PDP** d

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

components of the IAM framework.

environment shall be in place.

<span id="page-7-1"></span>**[RS\_SEC\_03005] Applications shall not circumvent PEPs** d

than the AUTOSAR defined APIs.

*Dependencies:* RS\_SEC\_03004

*Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Supporting*

8 of 39

**missions of other applications** d

other applications.

*Supporting*

*Supporting*

**PEP and PDP** d

*Supporting*

*Description:* Access control policies shall be available to the PDP.

stored in the corresponding manifests.

<span id="page-8-2"></span>**[RS\_SEC\_03008] Adaptive Platform Foundation shall provide access con-**

<span id="page-8-1"></span>**[RS\_SEC\_03009] Adaptive applications shall only be able to access persistent**

<span id="page-8-0"></span>**[RS\_SEC\_03010] Adaptive applications shall only be able to use service inter-**

— AUTOSAR CONFIDENTIAL —

The adaptive Adaptive Platform Foundation shall provide access control decisions based on access control policies and capabilities that are

Adaptive Platform Foundation shall ensure that adaptive applications are only able to access persistent data if a configured policy authorizes them to

Adaptive Platform Foundation shall ensure that adaptive applications are only able to use a service interface if a configured policy authorizes them to

Document ID 881: AUTOSAR\_RS\_SecurityManagement

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

**data when authorized** d

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

**faces when authorized** d

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

do so.

c*[\(RS\\_Main\\_00330,](#page-17-1) [RS\\_Main\\_00514\)](#page-18-0)*

do so.

<span id="page-8-3"></span>c*[\(RS\\_Main\\_00060,](#page-17-2) [RS\\_Main\\_00514\)](#page-18-0)*

**trol decisions** d

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

9 of 39

*Supporting*

Policies shall be enforced by the local Adaptive Platform Foundation, i.e., that Adaptive Platform Foundation that runs on the machine of the

Applications are considered potentially compromised by an attacker. Compromised applications can execute arbitrary logic and call arbitrary interfaces of the Adaptive Platform Foundation. Thus, access control cannot be enforced within the application but only in the trusted Adaptive

**[RS\_SEC\_03011] Policies shall be enforced by the local Adaptive Platform**

<span id="page-9-1"></span>**[RS\_SEC\_03012] For each service interface an access control policy shall be**

*Description:* For each service interface an access control policy shall be specifiable which

should be allowed to provide such a Service Interface.

<span id="page-9-2"></span>**[RS\_SEC\_03013] The manifest shall provide a way to state a capability for each**

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

Crucial information for controlling another application (e.g. ADAS) could be provided via a service interface. Only an authorized Adaptive Application

The manifest shall provide a way to state a capability for each resource. The Adaptive Platform Foundation shall deny access to the resource, if the application that wants to use the resource does not have the capability of the

describes what is needed to use that interface.

**Foundation** d

*Description:*

*Rationale:*

*Supporting*

**specifiable** d

*Rationale:*

*Supporting*

**resource** d

*Description:*

*Supporting*

10 of 39

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

resource.

<span id="page-9-0"></span>**[RS\_SEC\_03014] Unique Adaptive Application ID** d

requesting application.

Platform Foundation.

requests and grant access to certain resources based on the defined polices.

*Description:* An Adaptive Application ID shall be unique regarding the local machine. *Rationale:* Adaptive Applications shall be linked to and held responsible for their actions.

*Description:* An Application Instance ID shall be unique regarding the local machine. *Rationale:* Applications shall be linked to and held responsible for their actions.

to certain resources based on the defined polices.

*Use Case:* The IAM framework uses the application ID to verify requests and grant access

*Description:* AUTOSAR shall support means to terminate application IDs that are no longer

<span id="page-10-2"></span>**[RS\_SEC\_03017] Set of capabilities shall be provided in the corresponding man-**

— AUTOSAR CONFIDENTIAL —

*Description:* The set of capabilities of an Adaptive Application shall be provided in the

Upon notice of a malicious application the corresponding application IDs has to be terminated. This also applies to any application that has been updated with a new application ID. Access rights of an application shall be removed upon termination (Stopping the application, preventing the application from further communication and preventing restart) of the application ID to prevent any

To explicitly document capabilities it is required to ensure the correct behavior of an Adaptive Application. If an Adaptive Application is compromised, we need the manifest with the capabilities to actually enforce the restrictions implied by the capabilities. We cannot solely rely on the correct behavior of each Adaptive

Document ID 881: AUTOSAR\_RS\_SecurityManagement

*Use Case:* The IAM framework uses the application ID of Adaptive Applications to verify

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting*

**ifest** d

*Rationale:*

11 of 39

*Supporting*

c*[\(RS\\_Main\\_00510,](#page-17-3) [RS\\_Main\\_00514\)](#page-18-0)*

c*[\(RS\\_Main\\_00510,](#page-17-3) [RS\\_Main\\_00514\)](#page-18-0)*

c*[\(RS\\_Main\\_00510,](#page-17-3) [RS\\_Main\\_00514\)](#page-18-0)*

required.

<span id="page-10-0"></span>**[RS\_SEC\_03015] Unique Application Instance ID** d

<span id="page-10-1"></span>**[RS\_SEC\_03016] Termination of an application ID** d

*Rationale:* Avoidance of unintended reuse of the access rights.

unintended reuse of the access rights.

corresponding manifest.

Application.

*Supporting*

<span id="page-11-3"></span>**[RS\_SEC\_03018] Capabilities of an Adaptive Application shall be authentically**

*Description:* The set of capabilities of an Adaptive Application shall be authentically linked to the Adaptive Application in the corresponding application manifest.

<span id="page-11-1"></span>**[RS\_SEC\_04001] Secure communication shall be performed through secure**

*Use Case:* Nodes may host several services that could be multiplexed over a single secure

c*[\(RS\\_Main\\_00503,](#page-17-4) [RS\\_Main\\_00140,](#page-17-5) [RS\\_Main\\_00514,](#page-18-0) [RS\\_Main\\_00510,](#page-17-3)*

— AUTOSAR CONFIDENTIAL —

through the respective secure channel.

Secure channels are established between communication nodes. Secure channels satisfy security requirements such as authenticity or confidentiality. Communication that is subject to specific security requirements is then routed

Secure channels are established between communication nodes. Secure channels satisfy security requirements such as authenticity or confidentiality. Secure channels can be realized using various technologies. Therefore the kind and the parameters of a specific secure channel shall be configurable.

Document ID 881: AUTOSAR\_RS\_SecurityManagement

possess the same capabilities as originally intended.

An Adaptive Application is provided with a set of capabilities. It shall not be possible to extend or restrict this set. The Adaptive Application should always

*Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

**linked to the manifest** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

<span id="page-11-0"></span>**3.3 Secure Communication**

*Rationale:* Reduce resource consumption

channel.

<span id="page-11-2"></span>**[RS\_SEC\_04002] Secure channels shall be defined** d

*Rationale:* Enable modeling system security

*[RS\\_Main\\_00280,](#page-17-6) [RS\\_Main\\_00200\)](#page-17-7)*

*Supporting*

*Rationale:*

*Supporting*

**channels** d

*Description:*

*Supporting*

*Description:*

12 of 39

*Use Case:* Nodes may host several services having different protection requirements thus requiring appropriate secure communication channels.

c*[\(RS\\_Main\\_00503,](#page-17-4) [RS\\_Main\\_01005,](#page-18-1) [RS\\_Main\\_00160,](#page-17-8) [RS\\_Main\\_00150,](#page-17-9)*

<span id="page-12-3"></span>**[RS\_SEC\_04003] The assignment of communication to secure channels shall be**

*Use Case:* Specific communication shall be assigned to the appropriate secure channel.

<span id="page-12-2"></span>**[RS\_SEC\_04004] Using secure channels shall be transparent on the communi-**

channel shall make no difference for the application.

*Use Case:* Application code may be reused to transfer data with different security

Each two applications shall be running isolated. There shall be a spatial, time, and

*Description:* The Autosar Platform shall ensure that an application uses only its individual

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

*Rationale:* Reduce maintenance effort of Adaptive application code

requirements.

<span id="page-12-0"></span>**3.4 Protected Runtime Environment**

resource separation between the two applications.

<span id="page-12-4"></span>**[RS\_SEC\_05001] Individual virtual memory address space** d

virtual memory address space.

<span id="page-12-1"></span>**3.4.1 Inter-Process Separation**

*Type:* draft

13 of 39

c*[\(RS\\_Main\\_00503,](#page-17-4) [RS\\_Main\\_00150,](#page-17-9) [RS\\_Main\\_00060\)](#page-17-2)*

Communication through configured secure channels shall be facilitated transparently by the communication stack. Communicating through a secured

through the respective secure channel.

c*[\(RS\\_Main\\_00503,](#page-17-4) [RS\\_Main\\_01005,](#page-18-1) [RS\\_Main\\_00106,](#page-17-10) [RS\\_Main\\_00150\)](#page-17-9)*

*Rationale:* Increase flexibility of Adaptive applications

Secure channels are established between communication nodes.

Communication that is subject to specific security requirements is then routed

*Supporting*

**defined** d

*Description:*

*Supporting*

**cation API** d

*Description:*

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00514,](#page-18-0) [RS\\_Main\\_00280\)](#page-17-6)*

The Autosar Platform shall ensure that a process does not access the memory of any other process. This includes access to information stored in memory

*Rationale:* A shared virtual memory address space could lead to information leaking.

*Rationale:* Access to memory of other processes can be exploited, even if it is freed by the

The Autosar Platform shall ensure that communication between two

applications is realized by Inter-Process Communication (IPC) mechanisms via

The Autosar Platform shall ensure that an application uses only its individual

Document ID 881: AUTOSAR\_RS\_SecurityManagement

persistency area. The application shall not be allowed to access the

*Rationale:* Access to other applications' persistency area could lead to information leaks.

— AUTOSAR CONFIDENTIAL —

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

<span id="page-13-0"></span>**[RS\_SEC\_05002] Memory of other processes** d

other process.

freed by another process.

<span id="page-13-1"></span>**[RS\_SEC\_05003] Access via communication management** d

Communication Management.

<span id="page-13-2"></span>**[RS\_SEC\_05004] Individual persistency area** d

<span id="page-13-3"></span>**[RS\_SEC\_05005] Individual process tree** d

*Rationale:* IPC is maximally secure only using the Communication Management.

persistency area of any other application.

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

14 of 39

The Autosar Platform shall ensure that an application uses its individual process tree. It shall not be aware of any process belonging to another

predefined maximum quota of memory allocation and processor time.

*Description:*

*Supporting*

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Supporting*

15 of 39

*Supporting*

<span id="page-14-0"></span>**3.4.2 Process-System Separation**

*Supporting*

application.

*Rationale:* Otherwise processes gain information from each other.

<span id="page-14-1"></span>**[RS\_SEC\_05006] Maximum quota of memory allocation** d

resources available.

*Description:* The Autosar Platform shall ensure that an application is restricted to a

*Rationale:* This restriction is meant to ensure that other application also have enough

<span id="page-14-3"></span>**[RS\_SEC\_05019] Access to Adaptive AUTOSAR Foundation and Services** d

*Description:* The Autosar Platform shall ensure that access from an application to the

*Description:* The Autosar Platform shall ensure that an application does not access any

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

*Rationale:* Direct access to a physical memory address can be abused or misused.

*Rationale:* Direct access to the foundation can be abused or misused.

<span id="page-14-2"></span>**[RS\_SEC\_05008] No physical memory address** d

physical memory address.

Adaptive AUTOSAR Foundation and Services is restricted to a minimum.

The Autosar Platform shall ensure that either an application does not access operating system functionality via a system call at all, or the system call has to

The Autosar Platform shall ensure that an application only uses Inter-Process Communication (IPC) to access the Adaptive AUTOSAR Foundation and

<span id="page-15-1"></span>**[RS\_SEC\_05009] Process access operating system functionality** d

therefore the limitation / authorization.

<span id="page-15-3"></span>**[RS\_SEC\_05011] Process access to the Adaptive AUTOSAR** d

<span id="page-15-0"></span>**3.4.3 Protection against Memory Corruption Attacks**

*Description:* The Autosar Platform shall ensure that process access to the Adaptive AUTOSAR Foundation and Services is authorized. *Rationale:* Direct access to AUTOSAR Foundation and Services can be abused.

<span id="page-15-4"></span>**[RS\_SEC\_05012] The Adaptive Platform shall ensure that state-of-the-art protec-**

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

**tion mechanisms against memory corruption attacks are implemented.** d

*Rationale:* An application with direct access to the OS can cause significant damage,

*Rationale:* The exclusive use of IPC is meant to ensure maximum security rsp. regulation.

be authorized.

<span id="page-15-2"></span>**[RS\_SEC\_05010] Inter-Process Communication** d

Services.

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Type:* draft

16 of 39

*Supporting*

Memory errors caused by error prone, unmanaged languages such as C or C++, are utilized to enforce memory corruption which is the root cause of nearly all vulnerabilities in todays software. If the vulnerabilities are exploited by a threat triggered by an attacker the possible impact is for example arbitrary code execution, privilege escalation, or exfiltration of sensitive information. A guideline for implementation is available as an Annex in this document.

*Description:* The Autosar Platform shall support the implementation of state-of-the-art protection mechanisms against memory corruption attacks.

*Description:* The Autosar Platform shall ensure that an application is only granted the

case of a compromised application.

*Rationale:* More privileges and permissions than required can lead to a higher impact in

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

privileges and permissions mandatory for fulfilling its intended purpose.

Note: The guideline is for reference only.

*Dependencies:* Hardware, Operating System, Compiler

*Material:* EXP\_FCDesignSecurityManagement

<span id="page-16-1"></span>**[RS\_SEC\_05018] Privileges and permissions** d

*Rationale:*

*Supporting*

*Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

<span id="page-16-0"></span>**3.4.4 Design Rules**

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-18-0)*

*Supporting*

17 of 39

The following table references the features specified in [\[2\]](#page-3-1) and links to the fulfillments

**Feature Description Satisfied by**

interface for communication between Applications

the software with new SWCs without recompiling

communication mechanisms for applications

reallocation of AUTOSAR Application Software

communication interfaces for the onboard data exchange between ECUs with different software

supports adaptation of communication topology

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

<span id="page-17-2"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-17-10"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the possibility to extend

the platform foundation

<span id="page-17-5"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-17-9"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-17-8"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means to describe

<span id="page-17-6"></span>**[RS\_Main\_00280]** AUTOSAR shall provide standardized

<span id="page-17-1"></span>**[RS\_Main\_00330]** AUTOSAR shall support the principle of information hiding

after production

<span id="page-17-3"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure onboard communication

<span id="page-17-4"></span>**[RS\_Main\_00503]** AUTOSAR shall provide a Software Platform that

platforms

<span id="page-17-7"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

interfaces of the entire system.

<span id="page-17-0"></span>**4 Requirements Tracing**

of these.

18 of 39

AUTOSAR AP Release 17-10

[\[RS\\_SEC\\_03010\]](#page-8-0) [\[RS\\_SEC\\_04004\]](#page-12-2)

[\[RS\\_SEC\\_04003\]](#page-12-3)

[\[RS\\_SEC\\_04001\]](#page-11-1)

[\[RS\\_SEC\\_04002\]](#page-11-2) [\[RS\\_SEC\\_04003\]](#page-12-3) [\[RS\\_SEC\\_04004\]](#page-12-2)

[\[RS\\_SEC\\_04002\]](#page-11-2)

[\[RS\\_SEC\\_04001\]](#page-11-1)

[\[RS\\_SEC\\_04001\]](#page-11-1) [\[RS\\_SEC\\_04002\]](#page-11-2)

[\[RS\\_SEC\\_03009\]](#page-8-1)

[\[RS\\_SEC\\_04001\]](#page-11-1) [\[RS\\_SEC\\_04002\]](#page-11-2) [\[RS\\_SEC\\_04003\]](#page-12-3) [\[RS\\_SEC\\_04004\]](#page-12-2)

[\[RS\\_SEC\\_03014\]](#page-9-0) [\[RS\\_SEC\\_03015\]](#page-10-0) [\[RS\\_SEC\\_03016\]](#page-10-1) [\[RS\\_SEC\\_04001\]](#page-11-1)

<span id="page-18-0"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

<span id="page-18-1"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

dynamically

19 of 39

AUTOSAR AP Release 17-10

[\[RS\\_SEC\\_03001\]](#page-6-3) [\[RS\\_SEC\\_03002\]](#page-6-4) [\[RS\\_SEC\\_03003\]](#page-6-5) [\[RS\\_SEC\\_03004\]](#page-7-0) [\[RS\\_SEC\\_03005\]](#page-7-1) [\[RS\\_SEC\\_03006\]](#page-7-2) [\[RS\\_SEC\\_03007\]](#page-7-3) [\[RS\\_SEC\\_03008\]](#page-8-2) [\[RS\\_SEC\\_03009\]](#page-8-1) [\[RS\\_SEC\\_03010\]](#page-8-0) [\[RS\\_SEC\\_03011\]](#page-8-3) [\[RS\\_SEC\\_03012\]](#page-9-1) [\[RS\\_SEC\\_03013\]](#page-9-2) [\[RS\\_SEC\\_03014\]](#page-9-0) [\[RS\\_SEC\\_03015\]](#page-10-0) [\[RS\\_SEC\\_03016\]](#page-10-1) [\[RS\\_SEC\\_03017\]](#page-10-2) [\[RS\\_SEC\\_03018\]](#page-11-3) [\[RS\\_SEC\\_04001\]](#page-11-1) [\[RS\\_SEC\\_04002\]](#page-11-2) [\[RS\\_SEC\\_05001\]](#page-12-4) [\[RS\\_SEC\\_05002\]](#page-13-0) [\[RS\\_SEC\\_05003\]](#page-13-1) [\[RS\\_SEC\\_05004\]](#page-13-2) [\[RS\\_SEC\\_05005\]](#page-13-3) [\[RS\\_SEC\\_05006\]](#page-14-1) [\[RS\\_SEC\\_05008\]](#page-14-2) [\[RS\\_SEC\\_05009\]](#page-15-1) [\[RS\\_SEC\\_05010\]](#page-15-2) [\[RS\\_SEC\\_05011\]](#page-15-3) [\[RS\\_SEC\\_05012\]](#page-15-4) [\[RS\\_SEC\\_05018\]](#page-16-1) [\[RS\\_SEC\\_05019\]](#page-14-3)

[\[RS\\_SEC\\_04002\]](#page-11-2) [\[RS\\_SEC\\_04003\]](#page-12-3)

[5] Guidelines for the use of the C++14 language in critical and safety-related sys-

[9] The Geometry of Innocent Flesh on the Bone: Return-into-libc without Function

[16] AMD64 Architecture Programmer's Manual Volume 2: System Programming

<https://www.ibm.com/developerworks/systems/library/es-archguide-v2.html>

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

<span id="page-19-0"></span>**5 References**

[2] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TR\_Glossary

[4] SoK: Eternal War in Memory

[3] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_RS\_CPP14Guidelines

<http://www.openbsd.org/33.html>

Calls (on the x86)

[12] Code-Pointer Integrity

[15] Control-flow Integrity

20 of 39

[13] ARM Pointer Authentication

<https://lwn.net/Articles/718888/>

[8] Smashing The Stack For Fun And Profit <http://phrack.org/issues/49/14.html>

[6] The SPARC Architectural Manual, Version 8

<http://sparc.org/wp-content/uploads/2014/01/v8.pdf.gz>

[10] Jump-oriented Programming: A New Class of Code-reuse Attack

[7] OpenBSD-3.3 announcement, public release of WˆX

[11] On the Expressiveness of Return-into-libc Attacks

[14] PaX ASLR (Address Space Layout Randomization)

<http://support.amd.com/TechDocs/24593.pdf>

[18] PowerPC Operating Environment Architecture Book III

[19] Linux Kernel, Summary of changes from v2.6.7 to v2.6.8

<http://public.dhe.ibm.com/software/dw/library/es-ppcbook3.zip>

<https://www.kernel.org/pub/linux/kernel/v2.6/ChangeLog-2.6.8>

[17] PowerPC Architecture Book, Version 2.02

[1] Glossary

tems

[22] Flipping bits in memory without accessing them: An experimental study of DRAM

[24] ANVIL: Software-Based Protection Against Next-Generation Rowhammer Attacks

<https://man.openbsd.org/cgi-bin/man.cgi/OpenBSD-current/man2/pledge.2>

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

[23] Drammer: Deterministic Rowhammer Attacks on Mobile Platforms

[26] Frequently Asked Questions for FreeBSD 10.X and 11.X

[20] PAX

[21] CPI LLVM on github

disturbance errors

[25] A seccomp overview

[27] pledge(2)

21 of 39

<https://github.com/cpi-llvm>

<https://lwn.net/Articles/656307/>

<https://pax.grsecurity.net/docs/pax.txt>

Vulnerabilities in software programs lead to unauthorized system manipulation and access when they are exploited by runtime attacks. Unauthorized system manipulations are, for instance, arbitrary code execution, privilege escalation, or persistent manipulation of storage. The cause of the vulnerabilities are mostly programming mistakes and design flaws. Although design rules are known during the development process or quality assurance processes like static code analysis or fuzzing are performed, vulnerabilities exist statistically in nearly all projects. These measures can being specified only qualitatively by the AUTOSAR Adaptive Platform specification. However, there are technical countermeasures on the operating system level to harden a system against such attacks. Note that the term harden includes that there is still no guaranteed sys-

tem security but the effort for a successful attack can be raised to a higher level.

The hardening measures are combined as the term *Protected Runtime Environment* (PRE) in the context of AUTOSAR Adaptive Platform. A PRE includes the most important, basic protection mechanisms for a complex software environment. Without it, any other security mechanism will be circumventable, as any compromised process or service will be able to compromise any other running process on a system. The goal of a protected runtime environment is to protect the integrity of a process' control-flow during runtime and to limit the impact of a successful attack. So, two strategies of hardening are considered for AUTOSAR Adaptive Platform: proactive protection that should mitigate the exploitation of vulnerabilities and "post-mortem" measures that isolates an

The present document is a guidance for integrators and implementers who are going to develop an automotive system that is compliant to the AUTOSAR Adaptive Platform specifications. It contains recommendations and hints to fulfill the desired security requirements listed in this document. The actual implementation of a specific measure is yet to be defined and may depend on the concrete system at hand, or may be a

Section [A.2](#page-21-2) introduces exploit mitigation approaches and presents related integration options. Afterwards, Section [A.3](#page-34-1) discusses the isolation aspects that limits the action scope of a compromised or untrusted process. In each chapter the general attack and mitigating techniques are detailed and existing countermeasure implementations are

Unmanaged languages, such as C or C++, enable programmers to implement their code with a high degree of freedom to resource management. As such, code can be optimized for runtime performance or memory consumption and access to low level functions of the operating system is possible. However, programmers are fully respon-

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

presented. Further, technical requirements for the integration are highlighted.

<span id="page-21-2"></span>**A.2 Protection against Memory Corruption Attacks**

<span id="page-21-0"></span>**A Protected Runtime Environment**

<span id="page-21-1"></span>**A.1 Introduction**

untrusted process.

22 of 39

combination of multiple measures.

sible for bounds checking and memory management since C/C++ is memory-unsafe. In practice, this often leads to the violation of the *Memory Safety* policy or memory

Memory errors in turn can be utilized to cause memory corruption, the root cause of nearly all vulnerabilities in software components. If the vulnerabilities are exploited by an attacker the possible impact is, for example, arbitrary code execution, privilege

The language of choice in AUTOSAR AP is C++14 as proposed in platform design explanatory document [\[3,](#page-3-2) Section 2.3.1]. As such, the designated programming language for Adaptive Applications (AA), AUTOSAR Runtime for Adaptive Applications (ARA), as well as Functional Clusters on the Adaptive Platform Foundation or the Adaptive Platform Services is unmanaged, resulting in a large attack surface. One goal of a PRE is

This chapter is structured as follows. Section [A.2.1](#page-22-0) gives an overview of the potential types of memory corruption vulnerabilities. The typical pitfalls during coding are detailed in section [A.2.2.](#page-23-0) In section [A.2.3](#page-24-0) an explanation of the basic technical reasons of memory corruption attacks and the corresponding state-of-the-art protection techniques on various attack stages is given. Further, possible practical solutions to implement and integrate the presented protection techniques in terms of the AUTOSAR

The exploitation of vulnerabilities and its mitigation is a complex topic. Computer security researchers continuously develop new attacks and corresponding defenses. A general model for memory corruption attacks and the corresponding protecting techniques is described in [\[4\]](#page-3-3). The model (cf. Figure [A.1\)](#page-23-1) summarizes the general causes of vulnerabilities, the way how to exploit them according to the targeted impact, as well as mitigation policies on the individual attack stages for four types of attacks: *Code corruption attack*, *Control-flow hijack attack*, *Data-only attack*, and *Information leak*. On each attack stage they define several policies that must hold to prevent a successful

The first two stages are common for all attack types and describe the root cause of vulnerabilities. In the first stage a memory corruption manipulates a pointer. When this *invalid* pointer is then dereferenced, a corruption is triggered. A pointer is invalid if it is an *out-of-bounds* pointer, i.e. pointing out of the bounds of a previously allocated memory area, or if it becomes a *dangling pointer*, i.e. pointing to a deleted object. Commonly known out-of-bounds vulnerabilities are for example: *buffer over-/underflow*, *format string bug*, and *indexing bugs* like *integer overflow*, *truncation* or *signedness bug*, or *incorrect pointer casting*. Typical dangling pointer vulnerabilities are: *use-after-free* or *double-free*. A collection of C and C++ related issues can be found, for instance, in the *List of Software Weakness Types* of the *Common Weakness Enumeration (CWE)* from

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

errors, as the manual management of memory is very error prone.

escalation, or the leakage of sensitive information.

the minimization of this attack surface.

AP are presented in Section [A.2.4.](#page-27-0)

<span id="page-22-0"></span>**A.2.1 Overview**

attack.

23 of 39

. The exploration of memory errors is the first step of an attack. Subsequently

<span id="page-23-1"></span>**Figure A.1: Attack model from [\[4\]](#page-3-3) demonstrating four attack types, policies mitigating**

A first measure to counter vulnerabilities at their root is to avoid mistakes and errors in the first place. To reach this goal programmers have to take care of many pitfalls during the development process. A simple example is the usage of unsafe functions from the standard C library like strcpy(). It copies a null character terminated character string to a buffer until the null character is reached. If the allocated destination buffer is not large enough, the function still copies characters behind the end of the buffer and thus overwrites other data. This is one of many pitfalls commonly known as a *buffer overflow* and can be used by an attacker, for example, to overwrite the stored return pointer if the buffer is allocated on the stack. For the given example a programmer should use safer variants instead. To that end, many standard C library functions have been supplemented with versions including a bounds check, for strcpy() this is strncpy(). Therewith the length of the input is limited and the buffer, if it is allocated properly, does not get overflowed. While there are supposedly more safe functions, such as strncpy(), they come with their own quirks and flaws. But also

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

more complex, context related issues must be considered.

<span id="page-23-2"></span><sup>1</sup><http://cwe.mitre.org/data/definitions/659.html>

a pointer is dereferenced to read, write or free memory.

**the attacks in different attack stages**

<span id="page-23-0"></span>**A.2.2 Secure Coding**

24 of 39

*MITRE*[1](#page-23-2)

.

, *RATS*[4](#page-24-5)

In practice programmers should have coding guidelines at hand like the *MISRA* for safety-related systems. Unfortunately the AUTOSAR Coding Guideline does not cover a rule set for security related issues [\[5\]](#page-3-4). But there are third party guidelines which deals

Since these guides are very comprehensive only few programmers will follow them in practice due to time reasons. However, there are some tools that can support the check

But nevertheless the application of tools does not guarantee vulnerability-free code finally since there are still several runtime conditions and contexts the tools could not

For a second line of defense it is assumed that vulnerabilities are present and that never all vulnerabilities are avoided by programmers. Therefore the requirement for enhanced countermeasures is the independence from written code. The goal is to

A *Code Corruption Attack* intends to manipulate the executable instructions in the text segment in the virtual memory space and to breach the *Code Integrity* policy (cf. Figure [A.1\)](#page-23-1). The countermeasure is to set the memory pages containing code to read-only or W ⊕ X (write xor execute), respectively. It has to be implemented on both system levels, i.e. the processor as well as the operating system. The MMU of the CPU has to provide fine-grained memory permission layout (e.g. NX-bit [\[6,](#page-3-5) p.248]) or the operating system should emulate this. Further, the operating system level has to support the underlying permission layout, e.g. like W ⊕ X [\[7\]](#page-3-6) or Data Execution Prevention (DEP) . But care has to be taken if self-modifying code and Just-In-Time (JIT) compilation is used, as the generated code must first be written to writeable pages, which are then

A *Control-flow Hijack Attack* starts with the exploitation of a memory corruption to modify a code pointer so that it points to an attacker defined address and the *Code Pointer*

<span id="page-24-5"></span><sup>4</sup>[https://security.web.cern.ch/security/recommendations/en/codetools/rats.](https://security.web.cern.ch/security/recommendations/en/codetools/rats.shtml)

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

<span id="page-24-3"></span><sup>2</sup>[https://www.securecoding.cert.org/confluence/pages/viewpage.action?](https://www.securecoding.cert.org/confluence/pages/viewpage.action?pageId=637)

with these issues, like the *SEI CERT C++ Coding Standard*[2](#page-24-3)

against some rules in a static code analysis, e.g. *Flawfinder* [3](#page-24-4)

investigate or the vulnerabilities are not fixed properly.

<span id="page-24-0"></span>**A.2.3 Attacks and Countermeasures**

mitigate that vulnerabilities get exploited.

<span id="page-24-1"></span>**A.2.3.1 Code Corruption Attack**

<span id="page-24-2"></span>**A.2.3.2 Control-flow Hijack Attack**

<span id="page-24-4"></span><sup>3</sup><https://www.dwheeler.com/flawfinder/>

<span id="page-24-6"></span><sup>5</sup><https://www.grammatech.com/products/codesonar>

set to be executable.

[pageId=637](https://www.securecoding.cert.org/confluence/pages/viewpage.action?pageId=637)

[shtml](https://security.web.cern.ch/security/recommendations/en/codetools/rats.shtml)

25 of 39

AUTOSAR AP Release 17-10

, or *CodeSonar* [5](#page-24-6)

.

*Integrity* policy is harmed (cf. Figure [A.1\)](#page-23-1). This pointer is then used by a indirect control flow transfer in the original code. Therewith the control-flow is diverted from the original and so its *Control-flow Integrity* is violated. The last step is the execution of the exploit payload. The literature distinguishes between two approaches: *codeinjection attacks* and *code-reuse attacks*. While code-injection attacks [\[8\]](#page-3-7) are based on injecting arbitrary and custom instructions (a.k.a. *shellcode*) into the memory as exploit payload, code-reuse attacks, such as *return-oriented program* (ROP) [\[9\]](#page-3-8), *jumporiented programming* (JOP) [\[10\]](#page-3-9), and *return-to-libc* [\[11\]](#page-3-10), utilize existing code in the process memory to construct so called *gadgets*, which enable the targeted malicious

All in all, a control-flow hijack attack will be successful if the integrity of a code pointer and of the control-flow are broken. Further, the value of the target address of the malicious functionality must be known and in the case of code-injection, the memory

The goal of *Code Pointer Integrity* is satisfied if all dereferences that either dereference or access sensitive pointers, such as direct and references to code pointers, are not modified (cf. [\[12\]](#page-3-11)). There are a few recent feasible approaches which detect the alteration of code pointers at this early stage. The *Code Pointer Integrity* (CPI) [\[12\]](#page-3-11) mechanism provides full memory safety but just for direct and references to code pointers. According to the authors, this approach protects against all control-flow hijack attacks. CPI is a combination of static code analysis to identify all sensitive pointers, rewrite the program to protect identified pointers in a safe memory region, called *safe-stack*, and instruction level isolation that controls the access to the safe region. These mechanisms require both compiler and runtime support and comes with an overhead of ca. 8% on runtime. An additional requirement is Code Integrity. *Code Pointer Separation* (CPS) [\[12\]](#page-3-11) is a relaxation of CPI. Among others, CPS limits the set of protected pointers to code pointer (no indirections) to lower the overhead to ca. 2%. It still has strong detection guarantees. A further approach to detect modification on code pointers is *Pointer Authentication* [\[13\]](#page-3-12). This approach uses cryptographic functions to authenticate and verify pointers before dereferencing. Pointers are replaced by a generated signature and cannot be dereferenced directly. This requires compiler and instruction set support. To reduce overhead, hardware acceleration for the cryptographic primi-

With *Stack Smashing Protection* (SSP) stack-based buffer overflows, which overwrite the saved return address, can be detected. Therefore, a pseudo-random value, also known as *Stack Canary* or *Stack Cookie*, is inserted on the stack before the saved base pointer and the saved return address as part of the function prologue. When the function returns and the function epilogue is performed, the value is compared to a protected copy. If the value is overwritten by a buffer overflow which targets the return address, actually, the program aborts because the values do not match anymore.

As mentioned before, code-injection attacks require executable memory pages for the injected instructions. With principle of *W* ⊕ *X*, also called *Data Execution Prevention*(DEP), a memory page is either flagged as writable or executable, but not both. This prevents that instructions overwrite data memory such as stack or heap and ex-

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

pages holding the injected code must be executable.

functionality.

tives is required.

26 of 39

ecute it afterwards. The approach requires a fine-grained page permissions support either by the MMU of the CPU and the so called *NX-bit* (No-execute bit) or emulated in Software as described in Section [A.2.3.1.](#page-24-1) Moreover, the employed operating system

Code-reuse attacks are not affected by the W ⊕ X mechanism since existing, executable marked, memory regions are utilized and no additional code must be injected to the memory. To mitigate such kind of attacks currently deployed countermeasures are implemented on previous attack stages. On the fourth attack stage it is stated that the target address of the malicious functionality must be known. In general, the attacker knows or can just estimate an address in the virtual address space since it is static for a binary after compilation. A countermeasure in practice is the obfuscation of the address space layout by *Address Space Layout Randomization* (ASLR) [\[14\]](#page-3-13). Therewith the locations of various memory segments get randomized which makes it harder to predict the correct target addresses. ASLR requires high entropy to prevent brute-force de-randomization attacks and depends on the prevention of unintended Information Leak (Section [A.2.3.4\)](#page-26-1) that are used by dynamically constructed exploit payloads. To guarantee high entropy ASLR should be implemented on 64-bit architectures (or above). Additionally, every memory area must be randomized, including

In addition to ASLR the policy Control-flow Integrity intends to detect a diversion of the original control-flow. Established techniques are: *Shadow Stack* and Control-flow integrity (Abadi) (CFI) [\[15\]](#page-3-14). The idea of shadow stack is to push the saved return address to a separate shadow stack so that it is compared upon a function return. In addition, CFI also protects indirect calls and jumps as well. The original CFI creates a static control-flow graph by determining valid targets statically and give them a unique identity (ID). Afterwards, calls and returns are instrumented to compare the target address to the ID before jumping there. It is required to protect valid targets from overwrite by

A memory corruption can also be exploited to modify security critical data that is not related to control-flow data. For instance, exploiting a buffer overflow to alter a conditional construct can lead to unintended program behavior. Therewith the policy *Data Integrity* is violated. Techniques such as *Data Space Randomization* and *Write Integrity Testing* (WIT) makes it harder to perform such kinds of attacks but they are not established in

Memory corruption attacks are also used to leak memory contents. Therewith probabilistic countermeasure like ASLR can be circumvented by the knowledge of randomly

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

must support it.

W ⊕ X.

practice yet.

27 of 39

<span id="page-26-0"></span>**A.2.3.3 Data-only Attack**

<span id="page-26-1"></span>**A.2.3.4 Information Leak**

stack, heap, main code segment, and libraries.

generated data. As for the data-only attack *Data Space Randomization* might help to

In this section current state-of-the-art solutions of implemented countermeasures mentioned in the sections before are presented. For each approach the system level (compiler, operating system, or hardware) at which an approach is enforced is called and

The idea of this approach is to flag memory pages either writable or executable, but not both at the same time. Therewith code-injected attacks are mitigated. At the lowest system level a mechanism for fine-grained memory page permissions is required. Further the operating system must support the hardware mechanism or even emulate

x86 AMD64 [\[16,](#page-3-15) p. 56] No-eXecution bit (NX-bit), Page Table

ARM ARMv6 execute never bit (XN-bit), Page Table

**Examples of Hardware Support for Execution Prevention**

<sup>6</sup>[https://archives.fedoraproject.org/pub/archive/fedora/linux/core/1/x86\\_](https://archives.fedoraproject.org/pub/archive/fedora/linux/core/1/x86_64/os/RELEASE-NOTES.html)

— AUTOSAR CONFIDENTIAL —

<sup>8</sup>[https://www.redhat.com/f/pdf/rhel/WHP0006US\\_Execshield.pdf](https://www.redhat.com/f/pdf/rhel/WHP0006US_Execshield.pdf)

Linux Linux kernel Linux kernel mainline ≥ 2.6.8 [\[19\]](#page-3-18)

Intel64 eXecute Disable (XD-bit), Page Table

ARMv8-A PEN privileged execute never, PAN privileged access never

PaX Patch for the Linux kernel, uses hardware

mission [\[20\]](#page-4-1) Exec Shield Patch for the Linux kernel, part of Fedo-

prise Linux ≥ 3

Translation Storage Buffer (optional)

support or emulates memory page per-

ra Core 1 through 6[6](#page-27-1) and Red Hat Enter-

, uses hardware support

[78](#page-27-1)

Document ID 881: AUTOSAR\_RS\_SecurityManagement

or emulates memory page

Segment Lookaside Buffer (SLB)

<span id="page-27-1"></span>**A.2.4.1 W** ⊕ **X, Write xor Execute, Data Execution Prevention (DEP)**

which technical and security requirements are expected.

**Architecture Instruction Set Enforcement**

ture 2011

**Family Name Implementation**

p. 33]

<sup>7</sup><http://people.redhat.com/mingo/exec-shield/>

**System Level: Hardware, Operating System**

SPARC Oracle SPARC Architec-

PowerPC IBM PowerISA [\[17\]](#page-3-16) [\[18,](#page-3-17)

[64/os/RELEASE-NOTES.html](https://archives.fedoraproject.org/pub/archive/fedora/linux/core/1/x86_64/os/RELEASE-NOTES.html)

28 of 39

a memory page permission mechanism.

mitigate information leakage.

<span id="page-27-0"></span>**A.2.4 Existing Solutions**

grsecurity Patch for the Linux kernel, uses hardware

-fstack-protector Emit extra code to check for buffer over-

tions are protected.

flows, such as stack smashing attacks. This is done by adding a guard variable to functions with vulnerable objects. This includes functions that call alloca, and functions with buffers larger than 8 bytes. The guards are initialized when a function is entered and then checked when the function exits. If a guard check fails, an error message is printed and the program exits.

Like -fstack-protector except that all func-

Like -fstack-protector but includes additional functions to be protected – those that have local array definitions, or have references to local frame addresses.

Document ID 881: AUTOSAR\_RS\_SecurityManagement

mission[910](#page-27-1)

Android Android ≥ 2.3[11](#page-27-1)

NetBSD NetBSD ≥ 2.0[13](#page-27-1) FreeBSD FreeBSD ≥ 5.3

**Examples of Operating System Support for Execution Prevention**

Stack Smashing Protection (SSP) mechanisms place pseudo-random values (*Stack Canaries* or *Stack Cookie*) on the stack before the saved base pointer and the saved return address as part of the function prologue and compare the value again before a function returns. SSP is enforced at compile-time. Due to performance reasons, the compiler has to decide which function has to be protected. If the compiler implementation makes the wrong decision and the concerned function is vulnerable, SSP fails. Further, information leaks enable an attacker to read the pseudo-random value and

integrate it to her exploit so that the buffer is overwritten with the correct value.

-fstack-protector-

-fstack-protector-

<sup>9</sup>[https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity\\_and\\_PaX\\_](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Enforce_non-executable_kernel_pages)

<sup>10</sup>[https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity\\_and\\_PaX\\_](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Paging_based_non-executable_pages)

<sup>14</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Instrumentation-Options.](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Instrumentation-Options.html#Instrumentation-Options)

— AUTOSAR CONFIDENTIAL —

<sup>11</sup><https://source.android.com/security/#memory-management-security-enhancements>

**Compiler Option Description**

all

strong

[Configuration\\_Options#Enforce\\_non-executable\\_kernel\\_pages](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Enforce_non-executable_kernel_pages)

[Configuration\\_Options#Paging\\_based\\_non-executable\\_pages](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Paging_based_non-executable_pages)

<sup>13</sup><http://www.netbsd.org/docs/kernel/non-exec.html>

<sup>12</sup><http://www.openbsd.org/33.html>

[html#Instrumentation-Options](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Instrumentation-Options.html#Instrumentation-Options)

29 of 39

Unix OpenBSD OpenBSD ≥ 3.3[12](#page-27-1)

<span id="page-28-0"></span>**A.2.4.2 Stack Smashing Protection (SSP)**

**System Level: Compiler**

GNU Compiler Collection

(GCC)[14](#page-28-0)

AUTOSAR AP Release 17-10

support or emulates memory page per-

functions.

tack\_protect attribute.

tectors to functions. -fstack-protector Enable stack protectors for functions po-

buffer size restrictions.

-protect\_stack Use -protect\_stack to enable

-protect\_stack\_all The -protect\_stack\_all option adds

**Examples of Stack Smashing Protection Compiler Support**

Address Space Layout Randomization (ASLR) obfuscates the address space layout of a process. Therewith the locations of various memory segments get randomized which makes it harder to predict the correct target address which is needed to perform a codereuse attack. ASLR requires high entropy to prevent brute-force de-randomization attacks and depends on the prevention of unintended Information Leak (Section [A.2.3.4\)](#page-26-1) that are used by dynamically constructed exploit payloads. To guarantee high entropy ASLR should be implemented on 64-bit architectures (or above). Additionally, ASLR requires position-independent executables (PIE) which implements a random base ad-

ASLR is enforced by the operating system primarily but requires position-independent executables for binaries and position independent code for shared libraries generated

<sup>17</sup>[http://www.keil.com/support/man/docs/armcc/armcc\\_chr1359124940593.htm](http://www.keil.com/support/man/docs/armcc/armcc_chr1359124940593.htm)

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

**Family Name Implementation**

<sup>16</sup><https://software.intel.com/en-us/node/523162>

<sup>15</sup>[https://clang.llvm.org/docs/ClangCommandLineReference.html#](https://clang.llvm.org/docs/ClangCommandLineReference.html#cmdoption-clang-fstack-protector)

of their vulnerability.

-fstack-protector-

-fstack-protector-

explicit

Clang[15](#page-28-0) -fstack-protector-

Intel C++ Compiler[16](#page-28-0) -fstack-security-

Keil ARM C/C++ Compil-

er[17](#page-28-0)

all

strong

check

<span id="page-29-0"></span>**A.2.4.3 Address Space Layout Randomization (ASLR)**

**System Level: Compiler, Operating System**

dress for the main executable binary.

[cmdoption-clang-fstack-protector](https://clang.llvm.org/docs/ClangCommandLineReference.html#cmdoption-clang-fstack-protector)

by the complier.

30 of 39

AUTOSAR AP Release 17-10

Like -fstack-protector but only protects those functions which have the s-

Force the usage of stack protectors for all

Use a strong heuristic to apply stack pro-

tentially vulnerable to stack smashing.

This option determines whether the compiler generates code that detects some buffer overruns that overwrite the return address. This is a common technique for exploiting code that does not enforce

the stack protection feature. Use no\_protect\_stack to explicitly disable this feature. If both options are specified, the last option specified takes effect.

this protection to all functions regardless

for the kernel itself.

-fpie, -fPIE These options are similar to -fpic and

braries (via their -fPIC).

Document ID 881: AUTOSAR\_RS\_SecurityManagement

-fPIC If supported for the target machine, emit

machines.

Linux Linux kernel Linux kernel mainline ≥ 3.14[18](#page-29-0). ASLR for

Android Android ≥ 4.1[23](#page-29-0)

NetBSD NetBSD ≥ 5.0[25](#page-29-0) FreeBSD FreeBSD as patch[26](#page-29-0)

**Examples of ASLR Operating System Support**

BSD OpenBSD OpenBSD ≥ 4.4[24](#page-29-0)

**Compiler Option Description**

Clang[29](#page-29-0) -fpie, -fPIE See GCC.

<sup>19</sup>[http://selinuxproject.org/~jmorris/lss2013\\_slides/cook\\_kaslr.pdf](http://selinuxproject.org/~jmorris/lss2013_slides/cook_kaslr.pdf)

<sup>23</sup><https://source.android.com/security/enhancements/enhancements41>

<sup>22</sup>[https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity\\_and\\_PaX\\_](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Restrict_mprotect.28.29)

<sup>27</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

— AUTOSAR CONFIDENTIAL —

<sup>26</sup><https://hardenedbsd.org/content/freebsd-and-hardenedbsd-feature-comparisons>

<sup>21</sup>[http://www.redhat.com/f/pdf/rhel/WHP0006US\\_Execshield.pdf](http://www.redhat.com/f/pdf/rhel/WHP0006US_Execshield.pdf)

<sup>25</sup><https://netbsd.org/releases/formal-5/NetBSD-5.0.html>

<sup>28</sup>[https://wiki.debian.org/Hardening#gcc\\_-pie\\_-fPIE](https://wiki.debian.org/Hardening#gcc_-pie_-fPIE) <sup>29</sup><https://clang.llvm.org/docs/ControlFlowIntegrity.html>

<sup>18</sup><https://lwn.net/Articles/569635/>

<sup>20</sup><https://pax.grsecurity.net/docs/aslr.txt>

[Configuration\\_Options#Restrict\\_mprotect.28.29](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Restrict_mprotect.28.29)

<sup>24</sup><https://www.openbsd.org/plus44.html>

[Code-Gen-Options](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

31 of 39

GNU Compiler Collection

(GCC)[2728](#page-29-0)

PaX Patch for the Linux kernel[20](#page-29-0) Exec Shield Patch for the Linux kernel[21](#page-29-0) grsecurity Patch for Linux kernel[22](#page-29-0)

AUTOSAR AP Release 17-10

user-space programs and Kernel Address Space Layout Randomization (KASLR)[19](#page-29-0)

-fPIC, but generated position independent code can be only linked into executables. Usually these options are used when -pie GCC option is used during linking. This is especially difficult to plumb into packaging in a safe way, since it requires the executable be built with -fPIE for any .o files that are linked at the end with -pie. There is some amount of performance loss, but only due to the -fPIE, which is already true for all the linked li-

position-independent code, suitable for dynamic linking and avoiding any limit on the size of the global offset table. This option makes a difference on AArch64, m68k, PowerPC and SPARC. Positionindependent code requires special support, and therefore works only on certain

-fpic Determines whether the compiler gener-

-bare\_metal\_pie (Bare-metal PIE support is deprecated.

-fropi, -fno-ropi Enables or disables the generation of

code. -frwpi, -fno-rwpi Enables or disables the generation of

code.

**Examples of ASLR Compiler Support**

Control-flow Integrity (CFI) is a current research topic. However, Clang includes an implementation of a number of control flow integrity (CFI) schemes, which are designed to abort the program upon detecting certain forms of undefined behavior that can potentially allow attackers to subvert the program's control flow. These schemes have been optimized for performance, allowing developers to enable them in release builds. The CFI implementation in Clang has a performance overhead of ca. 1% and a binary

**Compiler Option Description**

<sup>32</sup>[http://www.keil.com/support/man/docs/armclang\\_dev/armclang\\_dev\\_](http://www.keil.com/support/man/docs/armclang_dev/armclang_dev_chr1405439371691.htm)

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

<span id="page-31-1"></span><sup>33</sup><https://clang.llvm.org/docs/ControlFlowIntegrity.html>

.

-fPIC See GCC. Intel C++ Compiler[3031](#page-29-0) -pie Determines whether the compiler gener-

Keil ARM C/C++ Compil-

<span id="page-31-0"></span>**A.2.4.4 Control-flow Integrity (CFI)**

size overhead of ca. 15% (only forward-edges)[33](#page-31-1)

<sup>30</sup><https://software.intel.com/en-us/node/523278> <sup>31</sup><https://software.intel.com/en-us/node/523158>

**System Level: Compiler**

[chr1405439371691.htm](http://www.keil.com/support/man/docs/armclang_dev/armclang_dev_chr1405439371691.htm)

32 of 39

er[32](#page-29-0)

AUTOSAR AP Release 17-10

ates position-independent code that will

There is support for -fropi and -frwpi in armclang. You can use these options to create bare-metal position independent executables. ) A bare-metal Position Independent Executable (PIE) is an executable that does not need to be executed at a specific address but can be executed

Read-Only Position-Independent (ROPI)

Read/Write Position-Independent (RWPI)

be linked into an executable.

ates position-independent code.

at any suitably aligned address.

GNU Compiler Collection

-fvtable-

verify=[std|preinit|none]

Clang[35](#page-31-0) -fsanitize=cfi-cast-strict Enables strict cast checks. -fsanitize=cfi-derived-

-fsanitize=cfi-unrelated-

<sup>34</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

— AUTOSAR CONFIDENTIAL —

cast

cast

<sup>35</sup><https://clang.llvm.org/docs/ControlFlowIntegrity.html>

[Code-Gen-Options](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

33 of 39

(GCC)[34](#page-31-0)

AUTOSAR AP Release 17-10

This option is only available when compiling C++ code. It turns on (or off, if using fvtable-verify=none) the security feature that verifies at run time, for every virtual call, that the vtable pointer through which the call is made is valid for the type of the object, and has not been corrupted or overwritten. If an invalid vtable pointer is detected at run time, an error is reported and execution of the program is immedi-

This option causes run-time data structures to be built at program startup, which are used for verifying the vtable pointers. The options std and preinit control the timing of when these data structures are built. In both cases the data structures are built before execution reaches main. Using -fvtable-verify=std causes the data structures to be built after shared libraries have been loaded and initialized. -fvtableverify=preinit causes them to be built before shared libraries have been loaded and

If this option appears multiple times in the command line with different values specified, none takes highest priority over both std and preinit; preinit takes priority over

Base-to-derived cast to the

Cast from void\* or another unrelated type to the wrong dy-

t whose vptr is of the wrong dy-

wrong dynamic type.

namic type.

namic type.

Document ID 881: AUTOSAR\_RS\_SecurityManagement

ately halted.

initialized.

std.

-fsanitize=cfi-nvcall Non-virtual call via an objec-

-fsanitize=cfi-vcall Virtual call via an object whose

-fsanitize=cfi-icall Indirect call of a function with

-fsanitize=cfi Enable all the schemes.

**Examples of CFI Compiler Support**

Code-Pointer Integrity (CPI) is a property of C/C++ programs that guarantees absence of control-flow hijack attacks by requiring integrity of all direct and indirect pointers to code. Code-Pointer Separation (CPS) is a simplified version of CPI that provides strong protection against such attacks in practice. SafeStack is a component of CPI/CPS, which can be used independently and protects against stack-based control-flow hijack-

CPI/CPS/SafeStack can be automatically enforced for C/C++ programs through compile-time instrumentation with low performance overheads of 8.5% / 1.9% / 0.05% correspondingly. The SafeStack enforcement mechanism is now part of the Clang compiler, while CPI and CPS are available as research prototypes. For the current

**Examples of CPI and CPS Compiler Support**

— AUTOSAR CONFIDENTIAL —

<span id="page-33-0"></span>**A.2.4.5 Code Pointer Integrity (CPI), Code Pointer Separation (CPS)**

**Compiler Option Description**

stack

Clang[3637](#page-33-0) -fsanitize=safe-

<sup>36</sup><http://dslab.epfl.ch/proj/cpi/>

<sup>37</sup><https://clang.llvm.org/docs/SafeStack.html>

**System Level: Compiler**

status please see [\[21\]](#page-4-2).

s.

34 of 39

type.

AUTOSAR AP Release 17-10

vptr is of the wrong dynamic

wrong dynamic type.

SafeStack is an instrumentation pass that protects programs against attacks based on stack buffer overflows, without introducing any measurable performance overhead. It works by separating the program stack into two distinct regions: the safe stack and the unsafe stack. The safe stack stores return addresses, register spills, and local variables that are always accessed in a safe way, while the unsafe stack stores everything else. This separation ensures that buffer overflows on the unsafe stack cannot be used to overwrite anything on the safe stack.

Document ID 881: AUTOSAR\_RS\_SecurityManagement

.

Select the function scope on which return address signing will be applied. Permissible values are none, which disables return address signing, non-leaf, which enables pointer signing for functions which are not leaf functions, and all, which enables pointer signing for all functions. The default value is none.

Pointer Authentication uses cryptographic functions to authenticate and verify pointers before dereferencing [\[13\]](#page-3-12). Pointers are replaced by a generated signature and cannot be dereferenced directly. This requires compiler and instruction set support. ARM recently introduces the Pointer Authentication extensions in ARMv8.3-A specification[38](#page-34-2). The GCC introduces basic support for pointer authentication in version 7[39](#page-34-3) for the *AArch64* target (ARMv8.3-A architecture). The overhead is negligible because

**Examples of Pointer Authentication Compiler Support**

Isolating software components within a system is a common protection measure to protect other components from erroneous ones, either through unintentional programming errors, or intentional harm caused by an attacker taking over a corruptible component. While the protective measures detailed in section [A.2](#page-21-2) are a preventive measure, intended to impede an attacker from taking over a software component by exploiting programming errors, isolation intends to limit the influence an attacker might have to other software components *after* taking over a software component. As such, isolation is only an effective measure, if the architecture of the system is appropriately designed, dividing and isolating different functional aspects of the system accordingly. Note that this guide does not cover this architectural aspect of isolation, but the technical aspect,

The following sections describe two approaches to isolation: the isolation of multiple software components between each other, and the isolation of software components and the operating system itself. These two approaches are orthogonal – i.e. horizontal

<sup>41</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.1.0/gcc/AArch64-Options.html#](https://gcc.gnu.org/onlinedocs/gcc-7.1.0/gcc/AArch64-Options.html#AArch64-Options)

— AUTOSAR CONFIDENTIAL —

<span id="page-34-2"></span><sup>38</sup><https://community.arm.com/processors/b/blog/posts/armv8-a-architecture-2016-additions>

Document ID 881: AUTOSAR\_RS\_SecurityManagement

<span id="page-34-0"></span>**A.2.4.6 Pointer Authentication**

GNU Compiler Collection

(GCC)[41](#page-34-0)

<span id="page-34-1"></span>**A.3 Isolation**

[AArch64-Options](https://gcc.gnu.org/onlinedocs/gcc-7.1.0/gcc/AArch64-Options.html#AArch64-Options)

35 of 39

i.e. *how* isolation can be implemented.

<span id="page-34-3"></span><sup>39</sup><https://gcc.gnu.org/gcc-7/changes.html>

<span id="page-34-4"></span><sup>40</sup><https://lwn.net/Articles/719270/>

**System Level: Hardware, Compiler**

of hardware acceleration for the cryptographic primitives[40](#page-34-4)

scope

**Compiler Option Description**

-msign-return-address=

isolation between applications and vertical isolation between applications and the OS

The oldest and most prevalent isolation mechanism is the concept of virtual memory, i.e. presenting each running software component of a system with its own virtual address space, which is mapped to the available physical memory by the operating system. The origins date back to the 1950s, with the original intention of hiding the fragmentation of physical memory, but offers the possibility of isolating software components. As each component operates in a virtual address space, it cannot access the memory of other components (unless explicitly allowed by the operating system). This feature requires hardware support, e.g. by a Memory Management Unit (MMU), but this support is nearly ubiquitous in most computer systems except very small micro-

An extension of this concept is that of *virtual machines* (or *virtualization*), whereby multiple virtual machines (VM) are emulated by a *hypervisor*. Each VM may run a complete operating system, depending on the degree of virtualization even in an unmodified state. The hypervisor controls the access of each VM to the physical hardware components, or even emulate certain components such as network interfaces. Similar to virtual memory, the virtualization requires dedicated hardware support to achieve an

Note that both approaches have limitations. The isolation provided by virtual memory or virtualization is only as strong as the operating system or hypervisor itself, as a malicious application might take control over the OS or hypervisor through a programming error (the measures described in section [A.4](#page-36-1) intend to minimize this attack surface). Similarly, a malicious application might use its access to other hardware components to circumvent the isolation, as some hardware components may have unrestricted access to the systems memory. "IOMMUs", a technique which presents hardware components with a virtual address space, can be used to counter this. Lastly, an attacker might use the volatile properties of physical memory itself to circumvent the isolation. For example, in [\[22\]](#page-4-3) the "rowhammer" attack is described, which is capable of flipping bits in memory locations usually inaccessible to an application. The attack uses prolonged reads to a memory location performed in quick succession, which in the case of "DRAM" memory will cause neighboring memory cells to change state. This effect has been shown to be capable of raising the privileges of an application in Linux and Android (cf. [\[23\]](#page-4-4)) systems. System designers must consider using one or more mitigations to such attacks, for example, by using memory with error correction, or software

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

– and can be combined accordingly.

appropriate level of performance and security.

mitigations as shown in [\[24\]](#page-4-5).

36 of 39

<span id="page-35-0"></span>**A.3.1 Horizontal Isolation**

<span id="page-35-1"></span>**A.3.1.1 Virtual Memory**

controllers.

fect the system

ing the rest of the system.

A more lightweight form of virtualization, often called operating-system-level virtualization or *containerization*, is available in modern OS. Prominent examples are "LXC["](#page-36-2) [42](#page-36-2), which is built on top of the Linux Kernel Namespacing functionality, or the "Jail"[43](#page-36-3) functionality provided by the FreeBSD operating system. These tools only virtualize certain resources of an operating system, for example, file system, the process tree, or the network stack. This way, the operating system creates a *container* with a tightly controlled access to system resources or other containers. In contrast to full virtualization, these containers cannot execute a different operating system, albeit a completely

UNIX chroot This is a system call available in many U-

FreeBSD Jails A solution similar to chroot, except for im-

**Operating System Virtualization / Container Implementations**

Isolating the operating system from applications, often called *sandboxing* is an another important aspect of a protected runtime environment. The basic idea is to limit the

— AUTOSAR CONFIDENTIAL —

<span id="page-36-0"></span>**A.3.2 OS-Level Virtualization**

separate user-space instance can be run side-by-side.

Linux Namespaces, LXC, Dock-

<span id="page-36-1"></span>**A.4 Vertical Isolation**

<span id="page-36-2"></span><sup>42</sup>https://linuxcontainers.org/

37 of 39

<span id="page-36-3"></span><sup>43</sup>https://www.freebsd.org/doc/handbook/jails.html

**OS Family Solution Description**

er, systemd-nspawn

AUTOSAR AP Release 17-10

NIX alike systems, which can be used to set up a an execution environment with a different root filesystem. As such, it only isolates the filesystem of the host from the container. If the container contains privileged processes, they can easily af-

Many solutions building upon the Linux Namespacing functionality exist, many allowing the setup of isolated containers. Resources of other containers or the host are not visible to the processes running inside these containers, unless assigned. This way, even privileged processes inside a container are not capable of affect-

proved security. For example, these containers (or called "jails" in this context) offer an isolated network, as well as restricting the capabilities of privileged processes inside (e.g. privileged processes can-

not affect the rest of the system).

Document ID 881: AUTOSAR\_RS\_SecurityManagement

capabilities of a process, i.e. restricting what a process can do[44](#page-37-0). The classic way to do this is by dropping privileges as soon as they are not needed anymore, i.e. *priviledge revocation*. For example, the ping command requires root privileges on UNIX systems to create a raw network socket, but will drop its privileges to a regular user after creating it. Ideally, a software component should drop (or never be given) any privileges it does not require, or drop them as soon as they are no longer required. As with the example of ping, any software component must then be structured with a setup phase, in which all advanced privileges are used and subsequently dropped. The following shows a few examples of operating system functionalities, which allow an application to drop

**OS Family Solution Description**

Linux Seccomp Mode 1 (Strict) [\[25\]](#page-4-6)

Linux Seccomp Mode 2 (Filter) [\[25\]](#page-4-6)

FreeBSD Securelevel [\[26,](#page-4-7) chapter 13]

attack.

38 of 39

capabilities or privileges.

AUTOSAR AP Release 17-10

Processes on the Linux operating system can limit their set of allowed system calls in a very easy manner. The allowed subset is extremely strict, limiting the process to read, write, exit and sigreturn. Once activated, this Seccomp mode can-

A more recent version of the Seccomp mode, the seccomp filter mode, allows a much more fine-grained control. The concept is to allow a process to attach a small filter program, which will check each system call. This filter program must be a "Berkley Packet Filter" (BPF), a very restricted form of byte-code, which will be executed by the kernel before each system call. This filter can than examine each system call, for example, check which system call is made or what the parameters are set. The filter then returns a decision as to what the kernel should do. The system call can be allowed or blocked and if the call is blocked, several choices can be made as to how it is blocked. The filter may decide to immediately kill the process, to simply let the system call return an error, send a signal to the offending process or to notify a tracer attached to the program (such as a debugger). A notable property of these filters is, that they are inherited by the spawned child processes, which enables a setup of a filter before a potentially dan-

not be deactivated again.

gerous process is started.

Document ID 881: AUTOSAR\_RS\_SecurityManagement

system).

<span id="page-37-0"></span><sup>44</sup>Not to be confused with "what a process does", as the behaviour of a process is changed by an

— AUTOSAR CONFIDENTIAL —

This functionality limits the possibilities of all processes running on a system in incremental levels, which cannot be lowered once entered (until a reboot of the

again.

OpenBSD Pledge [\[27\]](#page-4-8) This functionality can be used to limit a

**Sandoxing Mechanisms in Operating Systems**

— AUTOSAR CONFIDENTIAL —

Document ID 881: AUTOSAR\_RS\_SecurityManagement

39 of 39

AUTOSAR AP Release 17-10

processes system calls. Certain system calls can be prohibited completely, others can be restricted in their functionality. For example, the open system call can be limited to only open a small set of system files, or the mprotect cannot set memory to be executable. Once the limitations are in place, the process cannot lift them