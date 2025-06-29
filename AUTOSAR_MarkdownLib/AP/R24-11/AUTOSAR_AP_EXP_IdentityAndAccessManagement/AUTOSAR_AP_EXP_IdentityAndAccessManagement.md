Access Management

• No content changes

• Initial release

**Document Title** Explanation of Identity and

**Document Change History**

1 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1071

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-4-0) 5

[3 AUTOSAR IAM](#page-5-0) 6

[4 Modelling](#page-9-0) 10

[5 References](#page-11-0) 12

[6 Assumptions](#page-12-0) 13

3 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

[5.1 Contents of the AUTOSAR specification](#page-11-1) . . . . . . . . . . . . . . . . . . 12 [5.2 PEP Implementation](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Model description](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Remote IAM](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Identification of applications](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 IAM Integration](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Errors](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

This document describes the Identity and Access Management (IAM) model used in the AUTOSAR Adaptive Platform. IAM offers a standardized model for AUTOSAR AP

This document also discusses modelling and integration within Adaptive AUTOSAR's Functional Clusters. The Requirement Specifications are referenced in section 5.1.

Note that IAM is not a Functional Cluster nor an API. The functionality described in this document must then be implemented by Functional Clusters and APIs requiring access control. Additional support is provided by the AP Foundation and Services,

4 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

components to manage authentication and access operations.

<span id="page-3-0"></span>**1 Introduction**

e.g., Execution Management.

<span id="page-4-0"></span>**2 Acronyms and Abbreviations**

**Term Description**

The glossary below includes acronyms and abbreviations relevant to Identity and Ac-

sion is made. It determines if the application is allowed to perform the requested task. The PDP implementation and setup are not

sions are enforced. It communicates directly with the associated

vice interfaces) and are used to express what Identity Information

requested operation is permitted or not. It is based on the identity

cess control is decided / enforced upon. In the case of Remote IAM, Identity can also mean properties of a remote ECU the ac-

the scope of IAM (e.g., Service Interfaces, Crypto Key Slots,

AUTOSAR Resource (e.g., CryptoKeySlot, ServiceInterface and its members Method, Event, and Field) is granted if the requesting Application possesses all acknowledged intents that are necessary for that specific resource. An Intent could also describe the type of the access the Application is requesting (e.g., Read or write access to a CryptoCertificate). Intents are assigned to Adaptive Applications within their Application Manifest by means of AUTOSAR Resource specific modelling(e.g., ComFieldGrant-

transferring GrantDesigns to a Grant in the deployment phase. Grant elements may be processed into access control lists for

In the meta-model an Adaptive Application is represented by a

Application and represents its runtime identity. A Process may be identified during runtime by a uniquely assigned identifier (e.g., a

5 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

PDP to receive the Access Control Decision.

are necessary to access those interfaces.

of the caller and the Access Control Policy.

cess control is decided / enforced upon.

cess Management that are not included in the AUTOSAR Glossary.

Policy Decision Point (PDP) The PDP represents the logic in which the access control deci-

Access control Policy Access Control Policies are bound to the targets of calls (i.e., Ser-

Access Control Decision The Access Control Decision is a Boolean value indicating if the

Identity Identity represents properties of an Adaptive Application the ac-

AUTOSAR Resource The term AUTOSAR Resource covers interfaces that are under

Intent An Intent is a property of an Adaptive Application. Access to an

Grant The integrator acknowledges an Adaptive Application's intent by

Process A Process is the meta model's runtime instance of an Adaptive

**Table 2.1: Acronyms and Abbreviations**

the PDP implementation. Application ID Application ID is a unique identifier of an Adaptive Application.

Crypto certificates).

Design)

Process.

Unix user).

IPC Inter-Process Communication

specified in AUTOSAR. Policy Enforcement Point (PEP) The PEP represents the logic in which the Access Control Deci-

Identity and Access Management ensures that only the right authorized *identities* can access the right *resources*. In the context of AUTOSAR AP, *identities* would refer to Adaptive Applications, or their hosts, and *resources* to any functionality supported and

More broadly, IAM shall offer a framework that includes processes, policies, and technologies supporting the management of both identities and resources, via authentica-

**Figure 3.1: AUTOSAR IAM**

The objective of IAM in AUTOSAR AP is essentially to prevent a malfunctioning or compromised Adaptive Application from accessing services or resources that were not

As a motivating example, consider an infotainment application, with Internet access, which has a high risk of being compromised. We assume that this application should never have access to a service allowing to brake the car for instance. If the infotainment application gets compromised by an attacker, the AUTOSAR Adaptive Platform must prevent any access attempt of the said application to the braking service functionality.

During the design phase of an Adaptive Application, its intended access (referred to as intents) is modelled and acknowledged by the integrator during the deployment phase.

6 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

intended to be accessed by the application's designer and the integrator.

A representation of access rights as an access matrix is shown in Fig. 3.2.

<span id="page-5-0"></span>**3 AUTOSAR IAM**

<span id="page-5-1"></span>**3.1 Model description**

exposed by Functional Clusters APIs within AP.

tion and the control of access and permissions.

**Figure 3.2: Access Matrix**

The access matrix shows the access rights of *subjects* on *objects*. A *subject* is an artifact that wants to have access. Typically, this is (part of) a process running on a system, but not a resource. An *object* is an artifact that the access should be granted

The information about access rights must be deployed to the system using a *manifest*. There are two options: For each application, provide an object list -its intents-, i.e., the access rights that this application has as a subject. Alternatively, for each service or resource, provide its access list, i.e., the list of all subjects having the right to access it

For the AUTOSAR Adaptive Platform we deploy intents together with an Adaptive Application. For one subject, the list of accessible objects does not typically change over time. For an object, however, an access list is likely to be updated with the deployment

On a running platform instance, access rights need to be enforced as shown in Fig. 3.3. As shown in Fig. 3.2, Application B is allowed to access service A - B has the intent to access A. However, service C does not have the intent to access A. A Policy Enforcement Point (PEP) must supervise the interaction and thus prevent the access of C to A. The information, whether the intent is present or not, is provided by a Policy Decision Point (PDP). To provide this information, a PDP needs the identity of both the subject and the object, as well as further details on the kind of interaction between them. More detailed interaction between a Subject and an Object can be found in Fig.

7 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

to. This can be either another (part of) a process or a resource.

as object.

3.4.

of further applications.

**Figure 3.3: Access Control by Policy Enforcement**

The authorizing entities are logically divided into an entity that decides whether an Adaptive Application is allowed to access a resource (PDP) and an entity that enforces the access control decision (PEP). Functional Clusters that need to restrict access to their application interfaces need to implement the PEP that enforces the access control decision provided by a PDP. For that, the PEP will communicate with the PDP if an Adaptive Application requests access to such an interface. Access control decisions are sent back to the PEP based on the request and the application's intents. The necessary information for the access control decision is based on the intents found in the Application Manifest of the Adaptive Application that initiated the request as well as the policies. Policies represent the rules that apply for the interfaces, i.e. the preliminaries that an Adaptive Application must fulfill in order to gather access. For each resource under access control, policies will be defined within the specification of

To avoid an attacker abusing the model, the following must be considered:

• The intents provided in a manifest must be authenticated. An attacker should not be able to change the intents of an application, after compromise, to gain further

• Policy Enforcement must be implemented outside of the subject. A compromised application shall not be able to circumvent the PEP. Consequently, the PEP may not be executed in the process-context of the requesting application.

8 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

Functional Clusters.

access. (RS\_IAM\_00019 [1])

(RS\_IAM\_00002 [1])

**Figure 3.4: IAM Sequence**

The interaction between applications might need to happen across platform boundaries. Remote IAM, called SCREIAM , introduces host identity and access rights for when services and applications reside on different hosts. It provides means to resolve identities and authenticate remote hosts based on several secure channels, including

In the local IAM description, applications running on the same platform can be reliably identified, e.g., with process ID. In the case of remote calling applications, this is done via network binding. When a secure channel is used, the remote host can be considered as authenticated and its identity known for IAM to apply the access policy as per

9 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

<span id="page-8-0"></span>**3.2 Remote IAM**

the model described above.

TLS or IPSec.

The application designer can model each interaction point of an application with the ARA API. For instance, ara::com can define PortInterfaces representing its ARA API features, as well as a set of GrantDesigns. These GrantDesigns shall be structured so that security-critical portions of the ARA API can be restricted. The ara::com API uses the ServiceInterface to represent its interaction points. The ServiceInterface itself consists of Method, Event, and Field entities. Each of these entities may be subject to fine-grained access control restrictions. Hence, there

Using ara::com 's available meta-model design elements, the application designer

• PortPrototypes referencing a Functional Cluster's PortInterfaces to ex-

• GrantDesigns to request access to specific elements within a Functional Clus-

The integrator shall accept each requested intent by creating an explicit Grant entity in the deployment model. The Grant shall reference the application designer's GrantDesign, a Process, and ara::com 's respective deployment model entities (e.g., SomeipServiceInterfaceDeployment). If an integrator does not accept requested intent, a valid model cannot be created, and therefore the integrator and the application designer shall reconsider requesting the intent or granting the access.

Using ara::com 's available meta-model deployment elements, the integrator shall

• ara::com 's Grants linking the runtime instance to the protected assets.

Given a deployment model, IAM entities will be transformed into a manifest for deploy-

In use cases where granularity in access control is not needed (e.g., specific access control for each event/field), the intents can be modelled in other ways as to specify access to the whole resource at once (e.g., Write or Read access specified for an entire

The accurate identification of applications by the PEP is crucial to the IAM model. One mechanism for identifying a runtime instance of an application is to run the process as a distinct operating system user (e.g., POSIX users). In that case, Execution Manage-

10 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

<span id="page-9-0"></span>**4 Modelling**

are GrantDesigns for each of these entities.

press the need for using an ARA API,

• The application's runtime instances (Process),

ment into an ECU or for integration into a software update package.

can create a model consisting of:

ter's PortInterface.

create a model consisting of:

• ara::com 's deployment model,

CryptoKeySlot or CryptoCertificate).

<span id="page-9-1"></span>**4.1 Identification of applications**

ment shall start application processes as distinct operating system users. Operating systems provide the functionality to query peer credentials on an IPC channel (e.g.,

AUTOSAR does not fully specify the identification of Adaptive Applications. The most appropriate solution depends on the operating system and platform a vendor chooses.

The Adaptive Platform implementation's IPC mechanism can encapsulate this functionality and transfer the information to the Policy Enforcement Point. The Policy Enforcement Point shall translate the actual runtime identity (i.e., the Unix user ID) to the model's representation (i.e., the Process). The Policy Decision Point shall then use the reference to the model's runtime instance and the associated Grants to allow or deny

The IAM model presented above describes the necessary elements needed to enable the description of permissions by developers, and their acknowledgment by integrators during deployment. This, however, will be adapted to each Functional Cluster, and new modelling elements might be specified. Solutions for both *Communication Management (COM)*, and *Platform Health Management (PHM)* have been developed. Further integration work is ongoing with the associated Functional Clusters' teams, like

During the process of granting access to resources, the inability of the PDP to allow access or the subject to reach the PDP or PEP might be the result of insufficient access permissions, invalid requests, unexpected input data, or the non-availability of supporting services. These errors should be specified in ara::core or the Operating

System Interface to be applicable in a consistent way across the board.

the requested resource.

reached.

AccessDenied The application does not have permission to either access or perform a task on

ServiceUnavailable The authorization process cannot be completed, e.g., PDP or PEP cannot be

**Table 4.1: IAM Errors**

11 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

getpeereid() with Unix domain sockets).

access.

*Cryptography*.

<span id="page-10-1"></span>**4.3 Errors**

**Errors Description**

<span id="page-10-0"></span>**4.2 IAM Integration**

AUTOSAR Specification EXP\_IdentityAndAccessManagement

AUTOSAR Specification EXP\_IdentityAndAccessManagement

AUTOSAR Specification TPS\_Manifest\_Specification

<span id="page-11-0"></span>**5 References**

Behavioral description of the IAM framework (re-

API for communication between Functional clusters implementing a PDP and the PEP in the

The application intents and Access control poli-

Warnings/error messages that the applications

Interface between Adaptive Application and

Identification of Adaptive Applications during run-

<span id="page-11-2"></span>**5.2 PEP Implementation**

updated in future releases):

the corresponding software specification.

• Platform Health Management

• Communication Management (Section 7.6.1 IAM)

garding interfaces)

Adaptive Platform.

Functional Clusters

time

cies (Manifest file information).

receive on failed authorization.

Documents which contain IAM specific information are referenced here.

AUTOSAR and which parts are up to the developer implementation-wise.

The following table represents which parts of the IAM framework will be defined by

Not specified by AU-

Not specified by AU-

Not specified by AU-

**Table 5.1: AUTOSAR IAM References**

The implementation of a Policy Enforcement Point in a Functional Cluster is defined in

The following implementations are defined as of now (more Functional Clusters will be

12 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

Requirement specification for IAM AUTOSAR Specification RS\_IdentityAndAccessManagement [1]

TOSAR

TOSAR

TOSAR

<span id="page-11-1"></span>**5.1 Contents of the AUTOSAR specification**

**Description Affiliated to Part of**

API for activity logging. AUTOSAR Specification Not yet decided Contents of the logging information. AUTOSAR Specification Not yet decided

• The integrator can configure an authentic channel between Policy Decision Points and Policy Enforcement Points. This could be done through the operating sys-

• Applications are designed/configured to have intents (properties that allow them

• Applications are deployed together with an Application Manifest containing in-

• An Adaptive Application that wants to access a resource protected by IAM has to be started authentically, and its manifest has to be authenticated during deploy-

• The PEP and PDP should not be a part of the Subject ( Adaptive Application that

13 of 13 Document ID 1071: AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

<span id="page-12-0"></span>**6 Assumptions**

tents.

ment.

tem's access rights for example.

• Each intent will be acknowledged during deployment.

is requesting a resource protected by IAM).

to access certain resources).