**Document Title** Requirements on Identity and

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 899

Access Management

• No content changes

• No content changes

• Updated (req. text): [\[RS\\_IAM\\_00017\]](#page-15-0)

• No content changes

• No content changes

document

published

5

1 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

• Capability renamed to Intent

• Changes in architecture regarding process separation reflected in

• Introduction of [Grant](#page-6-0) concept

• Changed Document Status from Final to

Management

• Functional Description of Capabilities

• Requirement for Superset Manifests

• Initial release

• Functional Description of Access Control for Inter-Platform Communication

4

2 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 18-10

2018-03-29 18-03

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-1) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-18-0) 19

[6 References](#page-19-0) 20

[A Change history of AUTOSAR traceable items](#page-20-0) 21

[lease R24-11](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.1.1 Added Requirements in R24-11](#page-20-2) . . . . . . . . . . . . . . . . . 21 [A.1.2 Changed Requirements in R24-11](#page-20-3) . . . . . . . . . . . . . . . . 21 [A.1.3 Deleted Requirements in R24-11](#page-20-4) . . . . . . . . . . . . . . . . . 21

[lease R23-11](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.2.1 Added Requirements in R23-11](#page-20-6) . . . . . . . . . . . . . . . . . 21 [A.2.2 Changed Requirements in R23-11](#page-20-7) . . . . . . . . . . . . . . . . 21 [A.2.3 Deleted Requirements in R23-11](#page-20-8) . . . . . . . . . . . . . . . . . 21

[lease R22-11](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.3.1 Added Requirements in R22-11](#page-21-1) . . . . . . . . . . . . . . . . . 22 [A.3.2 Changed Requirements in R22-11](#page-21-2) . . . . . . . . . . . . . . . . 22 [A.3.3 Deleted Requirements in R22-11](#page-21-3) . . . . . . . . . . . . . . . . . 22

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-20-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-20-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-21-0)

4 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Non-Functional Requirements \(Qualities\)](#page-17-0) . . . . . . . . . . . . . . . . . . 18

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Requirements quality](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.2 Requirements identification](#page-5-3) . . . . . . . . . . . . . . . . . . . . 6 [2.1.3 Requirements status](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

Management

<span id="page-4-0"></span>**1 Scope of Document**

security in Adaptive Applications.

This document specifies the requirements of Identity and Access Management to the AUTOSAR Adaptive Platform. The motivation is to provide standardized and portable

5 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

Management

<span id="page-5-0"></span>**2 Conventions to be used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

No content, including subchapters.

<span id="page-5-3"></span>**2.1.2 Requirements identification**

<span id="page-5-2"></span>**2.1.1 Requirements quality**

<span id="page-5-4"></span>**2.1.3 Requirements status**

([\[1\]](#page-19-1)).

Traceability ([\[1\]](#page-19-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

Management

IAM is about managing access rights of an Adaptive Application to interfaces and resources of the Adaptive Platform Foundation

sion is made. It determines if the application is allowed to perform

sion is enforced. It communicates directly with the corresponding

vice interfaces) and are used to express what Identity Information

requested operation is permitted or not. It is based on the identity

the meta-model an Adaptive Application is represented by Pro-

AUTOSAR resource is granted if a requesting AA possesses all acknowledged intents that are necessary for that specific AUTOSAR Resource. Intents are assigned to Adaptive Applications within their Application Manifest by means of ComSpec's (e.g. ClientComSpec) and GrantDesign (e.g. ComFieldGrantDe-

transferring GrantDesign to a [Grant](#page-6-0) in deployment. [Grant](#page-6-0) elements may be processed into access control lists for the PDP

<span id="page-6-1"></span>**3 Acronyms and abbreviations**

**Term: Description:**

Identity and Access Manage-

ment (IAM)

The glossary below includes acronyms and abbreviations relevant to Identity and Ac-

Policy Decision Point (PDP) The PDP represents the logic in which the access control deci-

Policy Enforcement Point (PEP) The PEP represents the logic in which the Access Control Deci-

Access control Policy Access Control Policies are bound to the targets of calls (i.e. Ser-

Access Control Decision The Access Control Decision is a Boolean value indicating if the

Identity Identity represents properties of an Adaptive Application the ac-

AUTOSAR Resource The term AUTOSAR Resource covers interfaces that are under

Application ID Application ID is a unique identifier of an Adaptive Application. In

Intent A Intent is a property of an Adaptive Application. Access to an

<span id="page-6-0"></span>Grant The integrator acknowledges an Adaptive Applications intent by

**Table 3.1: Acronyms and Abbreviations**

7 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

cess.

sign).

implementation.

PDP to receive the Access Control Decision.

are necessary to access those interfaces.

of the caller and the Access Control Policy.

cess control is decided / enforced upon.

the scope of IAM, i.e. Service Interfaces.

cess Management that are not included in the AUTOSAR Glossary [\[2\]](#page-19-2).

and Services.

the requested task.

Management

<span id="page-7-0"></span>**4 Requirements Specification**

Identity and Access Management (IAM) provides services for Adaptive Applications and other clusters in the AUTOSAR Adaptive Platform. The goal of IAM is to prevent an erroneous or a compromised Adaptive Application to access a service or resource that was not intended to be accessed be the application's designer and the

We shortly discuss an example as motivation for IAM. We consider an infotainment application with internet access that has a high risk of being compromised. We assume that this application should never have access to a service allowing to brake the car, because the infotainment application is heavily exposed by its internet access. If somehow the infotainment gets compromised by an attacker, an AUTOSAR Adaptive Platform must prevent any access attempt of the infotainment application to the braking

For the AUTOSAR Adaptive Platform the concept is to derive access rights directly from the models. During the design phase of an Adaptive Application its intents

<span id="page-7-2"></span>**Figure 4.1: Access Matrix**

The access matrix shows the access rights of subjects on objects. A *subject* is an artifact that wants to have access. Typically this is (part of) a process running on a system, but not a resource. An *object* is an artifact that access should be granted on.

The information about the access rights must deployed to the system using a *manifest*. There are two alternatives: For each service or application, provide an object list–its

8 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

This can be either another (part of) a process or a resource.

Another representation of access rights is an access matrix as shown in Fig. [4.1.](#page-7-2)

are modelled and acknowledged by the integrator during deployment.

<span id="page-7-1"></span>**4.1 Functional Overview**

integrator.

service.

Management

*Intents*–, i.e., the access rights that this service or application has as a subject. Or, for each service or resource, provide its *access list*, i.e., the list of all subjects having the

For the AUTOSAR Adaptive Platform we deploy intents together with an Adaptive Application. For one subject this list of accessible objects typically does not change over time. For an object, however, an access list likely has to be updated with the deploy-

On a running platform instance access rights need to be enforced as shown by Fig. [4.2.](#page-8-0)

PEP PEP

**Figure 4.2: Access Control by Policy Enforcement**

As previously declared in Fig. [4.1,](#page-7-2) service B is allowed to access service A – B has the intent to access A. However, service C does not have the intent to access A. A *Policy Enforcement Point* (PEP) must supervise the interaction and thus prevent the access of C on A. The information, whether an intent is present or not, is provided by a *Policy Decision Point* (PDP). In order to provide this information, a PDP needs the *identity* of subject and object as well as further details on the kind of interaction between subject

To provide a suitable level of security for this concept, there are some constraints that

be able to change the intents of an application to gain more access.

• The intents provided in a manifest must be authenticated. An attacker should not

• The Policy Enforcement must be implemented outside the application that is supervised. An application compromised by an attacker shall not be able to simply circumvent the PEP. The PEP may not be executed in the process-context of an

In case, the interaction between applications crosses platform boundaries, actually two

PEP

**Figure 4.3: Double Access Control for Inter-Platform Communication**

9 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

3 1

PEP PEP

C A

A

C

<span id="page-8-0"></span>A

B

right to access the service or resource as object.

ment of a further application.

and object.

must be considered:

application.

PEPs have to be used as shown in Fig. [4.3.](#page-8-1)

C

 PEP

<span id="page-8-1"></span>2 1

PEP

B A

Management

Ideally the first PEP on the side of subject already correctly enforces access rights like shown on the left side of Fig. [4.3.](#page-8-1) B is granted access, C is not. The check on the side of the object is redundant in this case, as only valid interaction is passed to the object side. The right side of Fig. [4.3](#page-8-1) shows the case that the whole platform instance 3 of the subject has been compromised, i.e., the PEP is no longer effective. Then the object side 1 cannot rely on a correct enforcement by 3. Additionally 1 cannot rely on

If we assume that the channel between 3 and 1 is authentic, the second PEP on 1 at least can distinguish, whether any application on 3 has the intent to access A. If yes,

In order to decide, whether any application of a different platform instance has a certain intent, the platform instance need to exchange their information on intents. Each platform instance shall create a *superset manifest* containing all the manifests of each

The synchronization of superset manifests between platform instances is out of scope

<span id="page-9-1"></span>**[RS\_IAM\_00001] Limit Adaptive Application access to the Adaptive Plat-**

*Rationale:* Privilege Escalation in case of an attack shall be prevented. Integrators shall be enabled to retrace and control intended tasks of Applications.

10 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

An Adaptive Platform Instance shall provide means to actively restrict access of

Adaptive Platform Foundation and Services that the Adaptive Application

an Adaptive Application to those interfaces and resources of the

Designer of App declares intended usage of App. Integrator reviews set of requested actions and accepts by assigning GRANT elements to requested intents. Attacker controls App during runtime. Attacker gains no more

access is granted; if not, access is denied for all requests from 3.

application currently deployed on the platform instance.

was originally designed to use.

permissions than App's initial permissions.

any identity information coming from 3.

<span id="page-9-0"></span>**4.2 Functional Requirements**

**form Foundation and Services.** *Status:* DRAFT

*Dependencies:* RS\_IAM\_00010

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

of this standard.

d

*Description:*

*Use Case:*

*Supporting Material:*

c

Management

Access control to interfaces of the Adaptive Platform Foundation and Services

operating system, and/or (c) a process of the Adaptive Platform Foundation. A PEP that runs in the context of the subject Adaptive Application must not be used for enforcement of access control on requests by the subject itself.

Adaptive Applications are considered to potentially being compromised thus their access shall be restricted by IAM. An Adaptive Application shall not be able to control policy decisions restricting their own requests. The PEP that restricts the requesting Adaptive Application shall be implemented and executed using a separate process not under control of the requesting

Adaptive Application. IPC and/or network communication must separate

Application requests a method on Service Interface. IAM (located in, e.g., process of Adaptive Platform Foundation or process of the service provider) identifies app and enforces access restrictions. Due to process separation, application cannot spoof its identity or manipulate policy enforcement.

the subject Adaptive Application from the PEP.

<span id="page-10-0"></span>**[RS\_IAM\_00004] Circumvention of AUTOSAR Policy Enforcement by Applica-**

alternative interfaces not under access control.

11 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

Adaptive Platform shall prevent Applications from circumventing

AUTOSAR policy enforcement by using other APIs than the AUTOSAR defined

The runtime environment of the Adaptive Platform Foundation shall ensure that an Adaptive Application may not circumvent PEPs by selecting

Intents for access on Service Interface SIf provided by Service Instance SInst are not assigned to Application A. Communication Management exposes API to Adaptive Applications and forwards requests to local instances via IPC. A tries to open communication channel to SInst directly (implementation specific). Access control of runtime environment prevents direct access.

shall be enforced by PEP(s) located in (a) the object's process, (b) the

<span id="page-10-1"></span>**[RS\_IAM\_00002] Position of Policy Enforcement**

*Status:* DRAFT

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

–

APIs.

–

*Dependencies:* RS\_SEC\_5019, RS\_SEC\_5018

*Upstream requirements:* [RS\\_Main\\_00514,](#page-18-1) [RS\\_Main\\_00060](#page-18-2)

**tions shall be prevented.** *Status:* DRAFT Management

<span id="page-11-0"></span>**[RS\_IAM\_00005] Adaptive Platform Foundation shall enforce that only Applications that are configured accordingly are able to gain information about the**

*Rationale:* Information about the overall-system that might help attackers to analyze the

The Adaptive Platform Foundation must prevent applications from gaining information about the permissions of other applications unless explicitly configured to be allowed to access this information, i.e. for implementing a PDP

Application A implements PDP and provides according interface to PEPs. During a request A gains access on processed manifests of Adaptive Platform Foundation in order to provide the access control decision. Malicious Application B requests access on processed manifests. Since the application was not registered as PDP access on manifests is denied.

Access control policies shall be available to the PDP. Policies are either modelled in implementation-specific ways or even represented by code.

based on Application's Intents and Policies, so both shall be available to PDP.

App requests access on resource. PEP identifies App and forwards request to PDP. PDP has to return binary decision, if identified App brings the required

**permissions of other applications**

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

in this specific Application.

system shall not be exposed by IAM.

<span id="page-11-1"></span>**[RS\_IAM\_00006] Access control policies shall be available to the PDP**

Policies are not part of the AUTOSAR meta-model.

intents that fullfill the policy.

*Rationale:* The PDP shall provide actual decisions for access control. Those decisions are

12 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

*Status:* DRAFT

*Dependencies:* RS\_SEC\_5018

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

–

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c

d

c

Management

<span id="page-12-0"></span>**[RS\_IAM\_00007] The Adaptive Platform Foundation shall provide access**

policies specific to Functional Cluster.

are well-defined by AUTOSAR.

*Rationale:* Policies used by PDP implemented in Adaptive Platform Foundation

<span id="page-12-1"></span>**[RS\_IAM\_00008] Access shall be denied by the PEP if the corresponding PDP is**

by IAM. Therefore IAM should be available as soon as possible.

13 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

Attacker requests access on resource. During the request the attacker exhausts RAM which leads to a time-out of the communication between PEP

*Rationale:* Attackers shall not gain access on resources by DoS-attacks on the PDP.

and PDP. The PEP blocks access on resource.

The Adaptive Platform Foundation shall provide access control decisions based on intents that are stored in the corresponding manifests and

Application A requests access on public interface of Functional Cluster

Access shall be denied by the PEP if the corresponding PDP is not available. Applications that depend on access control during startup have to be covered

(FC). The manifest of Application A defines its intents. PEP forwards description of request to PDP via inter-functional-cluster interface. Policies used by PDP are predefined by AUTOSAR. The representation of policies is implementation-specific and may even be hard-coded. PDP checks processed manifests for intents of Application A. PDP returns access control decision to

**control decisions**

*Description:*

*Use Case:*

*Supporting Material:*

**not available**

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

PEP.

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

–

Management

<span id="page-13-1"></span>**[RS\_IAM\_00009] An Adaptive Application may provide access control deci-**

order to block or allow a current operation usage.

Decision based on vehicle state.

*Upstream requirements:* [RS\\_Main\\_00060,](#page-18-2) [RS\\_Main\\_00514](#page-18-1)

policy authorizes them to do so.

*Rationale:* Policies and Intents are well-defined by AUTOSAR. OEM-IAM enables the adaptive integration of OEM-specific access control.

<span id="page-13-0"></span>**[RS\_IAM\_00010] Adaptive applications shall only be able to use AUTOSAR Re-**

*Rationale:* Fine grained modelling of types of access on resources shall be enabled.

14 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

The Adaptive Platform Foundation must ensure that adaptive applications shall only be able to use an AUTOSAR Resource if an existing

App A uses a method derivateKey(sourceKey, targetkey). App A is defined as user of sourceKey and owner of targetKey. This prevents App A from writing to

The adaptive Adaptive Platform Foundation shall provide an interface to Adaptive Application to facilitate access control decisions based on access control policies and intents that are stored in the corresponding manifests. Adaptive Applications implementing a PDP are used for OEM-specific IAM. This interface is used at runtime during a operation restricted by access control. The specific PEP calls an OEM-specific PDP in

Access on Service Interface I depends on the vehicle state. This vehicle state is gathered by App A via Communication Management. App A provides Policy

**sions**

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

–

**sources when authorized** *Status:* DRAFT

*Dependencies:* RS\_IAM\_00001

–

sourceKey.

Management

<span id="page-14-1"></span>**[RS\_IAM\_00011] Multiple PEPs** *Status:* DRAFT

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

–

*Status:* DRAFT

*Dependencies:* –

*Use Case:*

*Supporting Material:*

by an adaptive application

<span id="page-14-0"></span>**[RS\_IAM\_00014] Unique Adaptive Application ID**

*Upstream requirements:* [RS\\_Main\\_00510,](#page-18-3) [RS\\_Main\\_00514](#page-18-1)

defined polices.

–

*Description:* IAM should support policy enforcement by multiple PEPs for one single request

If access control cannot be enforced at the object's ECUs (e.g., because it is a legacy ECU or because its PEP has been compromised), an uncompromised PEP on the subject's ECU can prevent unauthorized access. If access control cannot be enforced at the subject's ECUs (e.g., because it is a legacy ECU or because its PEP has been compromised), an uncompromised PEP at the

*Rationale:* If multiple PEPs enforce a policy, all PEPs have to be compromised or

object's ECU can prevent unauthorized access.

*Description:* An Adaptive Application ID shall be unique regarding the local machine. *Rationale:* Adaptive Applications shall be linked to and held responsible for their actions.

15 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

The IAM framework uses the application ID of Adaptive Applications to verify requests and grant access to certain AUTOSAR Resources based on the

circumvented for a successful attack.

Management

<span id="page-15-0"></span>**[RS\_IAM\_00017] The adaptive application ID shall be stored and handled tamper-**

*Description:* The generation, transmission and storage of the Application Identity shall be

*Rationale:* Application identity integrity is a fundamental component for enforcing access

<span id="page-15-1"></span>**[RS\_IAM\_00018] Set of intents shall be provided in the corresponding manifest**

*Description:* The set of intents of an Adaptive Application shall be provided in the

Application Designer defined Intents in manifest. The manifest is

cryptographically signed. During deployment the manifest is authenticated and

Intents defined for an Adaptive Application shall be determined by the corresponding manifest. If an Adaptive Application is compromised, we need the manifest with the intents to actually enforce the restrictions implied by the intents. We cannot solely rely on the correct behavior of each Adaptive Application. Adaptive Platform Foundation shall not provide any interface that allows applications to change its intents defined in the manifest

The Application Designer defines the actions the Application will request. The

Integrator checks plausibility. The Integrator does not need to define

16 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

handled tamper-proof throughout the life cycle.

**proof throughout its lifecycle.** *Status:* DRAFT

*Dependencies:* RS\_IAM\_00014

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

–

d

c

d

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00510,](#page-18-3) [RS\\_Main\\_00514](#page-18-1)

checked for integrity.

corresponding manifest.

during runtime.

permissions.

–

controls.

Management

<span id="page-16-0"></span>**[RS\_IAM\_00019] Intents of an Adaptive Application shall be authentically**

*Description:* The set of intents of an Adaptive Application shall be authentically linked to the Adaptive Application in the corresponding manifest.

<span id="page-16-1"></span>**[RS\_IAM\_00020] Adaptive Platform Foundation must allow to specify a su-**

*Description:* Adaptive Platform Foundation shall allow to specify a superset

is provided by the superset manifest of PA.

17 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

An Adaptive Application is provided with a set of intents. It shall not be possible to extend or restrict this set except by signed updates. The Adaptive Application should always possess the same intents as defined by signed

Application designer cryptographically signes the corresponding manifest. The manifest is deployed. A) Attacker provides malicious update for Application. Authenticity-check prevents deployment. B) Attacker gains control of App during runtime. Intents of an App are still determined and privilege escalation is

An Adaptive Platform Foundation must provide a collection of all its current manifests in one single superset manifest for exchange with a second Adaptive Platform Foundation. The second Adaptive Platform Foundation may want to confirm an intent of the first Adaptive Platform.

A service A on an Adaptive Platform P<sup>A</sup> may want to access service B on an Adaptive Platform PB. Normally, the identity and access management on P<sup>A</sup> will prevent access from A on B, if it does not have the corresponding intent. However, in case P<sup>A</sup> is compromised, P<sup>B</sup> cannot rely on correct decisions by PA. Therefore identity and access management on P<sup>B</sup> has to check, whether any service on P<sup>A</sup> has the intent to access B. This information

**linked to the manifest**

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514,](#page-18-1) [RS\\_Main\\_00510](#page-18-3)

manifests.

prevented.

–

**perset manifest file of intents** *Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-18-1)

–

manifest file of intents.

Management

<span id="page-17-0"></span>**4.3 Non-Functional Requirements (Qualities)**

18 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

No content.

Management

[\[RS\\_IAM\\_00004\]](#page-10-0) [\[RS\\_IAM\\_00010\]](#page-13-0)

[\[RS\\_IAM\\_00005\]](#page-11-0) [\[RS\\_IAM\\_00006\]](#page-11-1) [\[RS\\_IAM\\_00007\]](#page-12-0) [\[RS\\_IAM\\_00008\]](#page-12-1) [\[RS\\_IAM\\_00009\]](#page-13-1) [\[RS\\_IAM\\_00010\]](#page-13-0) [\[RS\\_IAM\\_00011\]](#page-14-1) [\[RS\\_IAM\\_00014\]](#page-14-0) [\[RS\\_IAM\\_00017\]](#page-15-0) [\[RS\\_IAM\\_00018\]](#page-15-1) [\[RS\\_IAM\\_00019\]](#page-16-0) [\[RS\\_IAM\\_00020\]](#page-16-1)

<span id="page-18-0"></span>**5 Requirements Tracing**

<span id="page-18-2"></span>**[RS\_Main\_00060]** Standardized Application

**Requirement Description Satisfied by**

Communication Interface

of these.

The following table references the features specified in [\[3\]](#page-19-3) and links to the fulfillments

<span id="page-18-3"></span><span id="page-18-1"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_IAM\\_00014\]](#page-14-0) [\[RS\\_IAM\\_00017\]](#page-15-0) [\[RS\\_IAM\\_00019\]](#page-16-0) **[RS\_Main\_00514]** System Security Support [\[RS\\_IAM\\_00001\]](#page-9-1) [\[RS\\_IAM\\_00002\]](#page-10-1) [\[RS\\_IAM\\_00004\]](#page-10-0)

**Table 5.1: Requirements Tracing**

19 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

Management

<span id="page-19-0"></span>**6 References**

<span id="page-19-2"></span>[2] Glossary

<span id="page-19-1"></span>[1] Standardization Template

<span id="page-19-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

20 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

Management

<span id="page-20-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-20-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-20-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-20-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-20-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-20-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-20-8"></span>**A.2.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-20-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-20-5"></span>**A.2 Traceable item history of this document according to**

21 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

Management

<span id="page-21-0"></span>**A.3 Traceable item history of this document according to**

Adaptive applications shall only be able to use AUTOSAR Resources when

The adaptive application ID shall be stored and handled tamper-proof

**Table A.1: Changed Requirements in R22-11**

22 of 22 Document ID 899: AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

**AUTOSAR Release R22-11**

<span id="page-21-1"></span>**A.3.1 Added Requirements in R22-11**

<span id="page-21-2"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-21-3"></span>**A.3.3 Deleted Requirements in R22-11**

authorized

throughout its lifecycle.

**Number Heading**

[\[RS\\_IAM\\_00010\]](#page-13-0)

[\[RS\\_IAM\\_00017\]](#page-15-0)

none

none

Management