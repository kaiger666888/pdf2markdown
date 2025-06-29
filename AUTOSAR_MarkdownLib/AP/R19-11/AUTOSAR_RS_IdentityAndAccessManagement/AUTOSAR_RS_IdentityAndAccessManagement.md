**Document Title** Requirements on Identity and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 15

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 899

Access Management

• No content changes

Final to published

• Changed Document Status from

• Introduction of [Grant](#page-3-0) concept

Control for Inter-Platform

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

Communication

• Initial release

• Functional Description of Capabilities • Functional Description of Access

• Requirement for Superset Manifests

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 15

writing from the publisher.

Management

[1 Scope of Document](#page-3-1) 4

[2 Acronyms and abbreviations](#page-3-2) 4

[3 Requirements Tracing](#page-4-0) 5

[4 Functional Overview](#page-4-1) 5

[5 Requirements Specification](#page-7-0) 8

[6 References](#page-14-0) 15

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

[5.1 Functional Requirements](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 15

Management

<span id="page-3-1"></span>**1 Scope of Document**

security in Adaptive Applications.

Identity and Access Manage-

ment (IAM)

4 of 15

<span id="page-3-2"></span>**2 Acronyms and abbreviations**

**Term: Description:**

This document specifies the requirements of Identity and Access Management to the AUTOSAR Adaptive Platform. The motivation is to provide standardized and portable

The glossary below includes acronyms and abbreviations relevant to Identity and Ac-

Foundation and Services. Policy Decision Point (PDP) The PDP represents the logic in which the access control deci-

Policy Enforcement Point (PEP) The PEP represents the logic in which the Access Control Deci-

Access control Policy Access Control Policies are bound to the targets of calls (i.e. Ser-

Access Control Decision The Access Control Decision is a Boolean value indicating if the

Identity Identity represents properties of an Adaptive Application

AUTOSAR Resource The term AUTOSAR Resource covers interfaces that are under

Application ID Application ID is a unique identifier of an Adaptive Applica-

Capability A capability is a property of an Adaptive Application. Ac-

ComFieldGrantDesign).

<span id="page-3-0"></span>Grant The integrator acknowledges an Adaptive Application's

lists for the PDP implementation.

**Table 2.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

resented by Process.

PDP to receive the Access Control Decision.

are necessary to access those interfaces.

of the caller and the Access Control Policy.

the scope of IAM, i.e. Service Interfaces.

the access control is decided / enforced upon.

the requested task.

IAM is about managing access rights of an Adaptive Application to interfaces and resources of the Adaptive Platform

sion is made. It determines if the application is allowed to perform

sion is enforced. It communicates directly with the corresponding

vice interfaces) and are used to express what Identity Information

requested operation is permitted or not. It is based on the identity

tion. In the meta-model an Adaptive Application is rep-

cess to an AUTOSAR resource is granted if a requesting AA possesses all capabilities that are necessary for that specific AUTOSAR Resource. Capabilities are assigned to Adaptive Applications within their Application Manifest by means of ComSpecs (e.g. ClientComSpec) and GrantDesigns (e.g.

capabilities by transferring GrantDesigns to a [Grant](#page-3-0) in deployment. [Grant](#page-3-0) elements may be processed into access control

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

cess Management that are not included in the AUTOSAR Glossary [\[1\]](#page-14-1).

Management

<span id="page-4-0"></span>**3 Requirements Tracing**

<span id="page-4-1"></span>**4 Functional Overview**

of these.

integrator.

service.

5 of 15

The following table references the features specified in [\[2\]](#page-14-2) and links to the fulfillments

Identity and Access Management (IAM) provides services for Adaptive Applications and other clusters in the AUTOSAR Adaptive Platform. The goal of IAM is to prevent an erroneous or a compromised Adaptive Application to access a service or resource that was not intended to be accessed be the application's designer and the

We shortly discuss an example as motivation for IAM. We consider an infotainment application with internet access that has a high risk of being compromised. We assume that this application should never have access to a service allowing to brake the car, because the infotainment application is heavily exposed by its internet access. If somehow the infotainment gets compromised by an attacker, an AUTOSAR Adaptive Platform must prevent any access attempt of the infotainment application to the braking

For the AUTOSAR Adaptive Platform the concept is to derive access rights directly from the models. During the design phase of an Adaptive Application its capabilities

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

Another representation of access rights is an access matrix as shown in Fig. [4.1.](#page-5-0)

are modelled and acknowledged by the integrator during deployment.

**Feature Description Satisfied by**

interface for communication between Applications

<span id="page-4-3"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-4-4"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure onboard communication

<span id="page-4-2"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

Management

AUTOSAR AP R19-11

[\[RS\\_IAM\\_00004\]](#page-8-0) [\[RS\\_IAM\\_00010\]](#page-11-0)

[\[RS\\_IAM\\_00014\]](#page-12-0) [\[RS\\_IAM\\_00017\]](#page-12-1) [\[RS\\_IAM\\_00019\]](#page-13-0)

[\[RS\\_IAM\\_00001\]](#page-7-2) [\[RS\\_IAM\\_00002\]](#page-7-3) [\[RS\\_IAM\\_00003\]](#page-8-1) [\[RS\\_IAM\\_00004\]](#page-8-0) [\[RS\\_IAM\\_00005\]](#page-8-2) [\[RS\\_IAM\\_00006\]](#page-9-0) [\[RS\\_IAM\\_00007\]](#page-9-1) [\[RS\\_IAM\\_00008\]](#page-10-0) [\[RS\\_IAM\\_00009\]](#page-10-1) [\[RS\\_IAM\\_00010\]](#page-11-0) [\[RS\\_IAM\\_00011\]](#page-11-1) [\[RS\\_IAM\\_00014\]](#page-12-0) [\[RS\\_IAM\\_00017\]](#page-12-1) [\[RS\\_IAM\\_00018\]](#page-12-2) [\[RS\\_IAM\\_00019\]](#page-13-0) [\[RS\\_IAM\\_00020\]](#page-13-1)

Access List of β

Capabilities of C

Capabilities of B

Capabilities of A

Access List of α

Access List of A

This can be either another (part of) a process or a resource.

the right to access the service or resource as object.

deployment of a further application.

6 of 15

Subject

Service A

Service B

Service C

Object

Service A

Service B

Service C

Resource

Resource

β

α

Access List of B

<span id="page-5-0"></span>Access List of C

**Figure 4.1: Access Matrix**

The access matrix shows the access rights of subjects on objects. A *subject* is an artifact that wants to have access. Typically this is (part of) a process running on a system, but not a resource. An *object* is an artifact that access should be granted on.

The information about the access rights must deployed to the system using a *manifest*. There are two alternatives: For each service or application, provide an object list–its *capabilities*–, i.e., the access rights that this service or application has as a subject. Or, for each service or resource, provide its *access list*, i.e., the list of all subjects having

For the AUTOSAR Adaptive Platform we deploy capabilities together with an Adaptive Application. For one subject this list of accessible objects typically does not change over time. For an object, however, an access list likely has to be updated with the

On a running platform instance access rights need to be enforced as shown by Fig. [4.2.](#page-5-1)

PEP PEP

**Figure 4.2: Access Control by Policy Enforcement**

As previously declared in Fig. [4.1,](#page-5-0) service B is allowed to access service A – B has the capability to access A. However, service C does not have the capability to access A. A *Policy Enforcement Point* (PEP) must supervise the interaction and thus prevent the

— AUTOSAR CONFIDENTIAL —

A

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

C

<span id="page-5-1"></span>A

B

Management

3 1

PEP PEP

C A

access of C on A. The information, whether a capability is present or not, is provided by a *Policy Decision Point* (PDP). In order to provide this information, a PDP needs the *identity* of subject and object as well as further details on the kind of interaction

To provide a suitable level of security for this concept, there are some constraints that

• The capabilities provided in a manifest must be authenticated. An attacker should not be able to change the capabilities of an application to gain more access.

• The Policy Enforcement must be implemented outside the application that is supervised. An application compromised by an attacker shall not be able to simply circumvent the PEP. The PEP may not be executed in the process-context of an

In case, the interaction between applications crosses platform boundaries, actually two

PEP

**Figure 4.3: Double Access Control for Inter-Platform Communication**

Ideally the first PEP on the side of subject already correctly enforces access rights like shown on the left side of Fig. [4.3.](#page-6-0) B is granted access, C is not. The check on the side of the object is redundant in this case, as only valid interaction is passed to the object side. The right side of Fig. [4.3](#page-6-0) shows the case that the whole platform instance 3 of the subject has been compromised, i.e., the PEP is no longer effective. Then the object side 1 cannot rely on a correct enforcement by 3. Additionally 1 cannot rely on

If we assume that the channel between 3 and 1 is authentic, the second PEP on 1 at least can distinguish, whether any application on 3 has the capability to access A. If

In order to decide, whether any application of a different platform instance has a certain capability, the platform instance need to exchange their capability information. Each platform instance shall create a *superset manifest* containing all the manifests of each

The synchronization of superset manifests between platform instances is out of scope

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

between subject and object.

must be considered:

application.

PEPs have to be used as shown in Fig. [4.3.](#page-6-0)

C

 PEP

any identity information coming from 3.

of this standard.

7 of 15

<span id="page-6-0"></span>2 1

PEP

B A

yes, access is granted; if not, access is denied for all requests from 3.

application currently deployed on the platform instance.

Management

<span id="page-7-0"></span>**5 Requirements Specification**

**tive Platform Foundation and Services.** d

was originally designed to use.

permissions than App's initial permissions.

<span id="page-7-2"></span>**[RS\_IAM\_00001]**{DRAFT} **Limit Adaptive Application access to the Adap-**

*Rationale:* Privilege Escalation in case of an attack shall be prevented. Integrators shall be enabled to retrace and control intended tasks of Applications.

<span id="page-7-3"></span>**[RS\_IAM\_00002]**{DRAFT} **Enforcement of access control shall happen within**

An Adaptive Platform Instance shall provide means to actively restrict access of

Adaptive Platform Foundation and Services that the Adaptive Application

an Adaptive Application to those interfaces and resources of the

Designer of App declares intended usage of App. Integrator reviews set of requested actions and accepts by assigning GRANT elements to requested capabilities. Attacker controls App during runtime. Attacker gains no more

Access control to interfaces of the Adaptive Platform Foundation and Services shall be enforced by the Adaptive Platform Foundation and not by the

Adaptive Applications are considered to potentially being compromised thus their access shall be restricted by IAM. An Adaptive Application shall not be able to control policy decisions restricting their requests. The PEP shall be implemented and executed using a separate process not under control of the

Application from PEP. Access to Adaptive Platform Services are controlled by PEP in Adaptive Platform Foundation. For Functional Clusters that are executed in the process context of an Adaptive Application (e.g. Persisteny) the Operating System shall be incorporated for access control.

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

actual Adaptive Application. IPC must separate Adaptive

App requests a method on Service Interface. Language binding library implements isolation of processes. IAM identifies App, App cannot spoof its

5

— AUTOSAR CONFIDENTIAL —

identity. IAM enforces access restrictions.

<span id="page-7-1"></span>**5.1 Functional Requirements**

*Type:* draft

*Dependencies:* RS\_IAM\_00010

–

**Adaptive Platform Foundation** d

application.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

8 of 15

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

*Type:* draft

Management

4

<span id="page-8-1"></span>**[RS\_IAM\_00003]**{DRAFT} **Applications shall be prevented from taking control**

*Rationale:* Enforcement of access restrictions to AUTOSAR Resources should happen within the Adaptive Platform Foundation.

Requirements on Security Management for Adaptive Platform[\[3\]](#page-14-3)

**[RS\_IAM\_00004]**{DRAFT} **Circumvention of AUTOSAR PEP interfaces by Appli-**

<span id="page-8-2"></span>**[RS\_IAM\_00005]**{DRAFT} **Adaptive Platform Foundation shall enforce that only Applications that are configured accordingly are able to gain information**

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

AUTOSAR PEPs by using other APIs than the AUTOSAR defined APIs.

The runtime environment of the Adaptive Platform Foundation shall ensure that an Adaptive Application may not circumvent PEPs by selecting

Capabilites for access on Service Interface SIf provided by Service Instance SInst are not assigned to Application A. Communication Management exposes API to Adaptive Applications and forwards requests to local instances via IPC. A tries to open communication channel to SInst directly (implementation specific). Access control of runtime environment prevents direct access.

*Description:* Adaptive Platform shall prevent Applications from circumventing

alternative interfaces not under access control.

the Adaptive Platform Foundation.

A Policy Enforcement Point (PEP) must not run in the context of an Adaptive Application it shall enforce policies on. Therefore each PEP shall be part of

Attacker gains control over execution process of App. In the context of App the attacker requests access on resource. Access Control is enforced in context of Adaptive Platform Foundation and thus not under control of attacker.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

9 of 15

<span id="page-8-0"></span>c*[\(RS\\_Main\\_00514\)](#page-4-2)*

*Type:* draft

**cations shall be prevented.** d

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

**over the AUTOSAR PEP** d

*Type:* draft

–

*Dependencies:* RS\_SEC\_5019, RS\_SEC\_5018

*Dependencies:* RS\_SEC\_5019, RS\_SEC\_5018

–

c*[\(RS\\_Main\\_00514,](#page-4-2) [RS\\_Main\\_00060\)](#page-4-3)*

**about the permissions of other applications** d

Management

The Adaptive Platform Foundation must prevent applications from gaining information about the permissions of other applications unless explicitly configured to be allowed to access this information, i.e. for implementing a PDP

Application A implements PDP and provides according interface to PEPs. During a request A gains access on processed manifests of Adaptive Platform Foundation in order to provide the access control decision. Malicious Application B requests access on processed manifests. Since the application was not registered as PDP access on manifests is denied.

*Rationale:* Information about the overall-system that might help attackers to analyze the

**[RS\_IAM\_00006]**{DRAFT} **Access control policies shall be available to the PDP** d

<span id="page-9-1"></span>**[RS\_IAM\_00007]**{DRAFT} **The Adaptive Platform Foundation shall provide**

and policies specific to Functional Cluster.

are well-defined by AUTOSAR.

*Rationale:* Policies used by PDP implemented in Adaptive Platform Foundation

5

— AUTOSAR CONFIDENTIAL —

The Adaptive Platform Foundation shall provide access control decisions based on capabilities that are stored in the corresponding manifests

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

Policies are not part of the AUTOSAR meta-model.

Access control policies shall be available to the PDP. Policies are either modelled in implementation-specific ways or even represented by code.

The PDP shall provide actual decisions for access control. Those decisions are based on Applications's Capabilities and Policies, so both shall be available to

App requests access on resource. PEP identifies App and forwards request to PDP. PDP hsa to return binary decision, if identified App brings capabilities that

*Type:* draft

*Dependencies:* RS\_SEC\_5018

–

PDP.

–

fullfill policy.

in this specific Application.

system shall not be exposed by IAM.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

10 of 15

<span id="page-9-0"></span>c*[\(RS\\_Main\\_00514\)](#page-4-2)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

**access control decisions** d

*Type:* draft

Management

4

<span id="page-10-0"></span>**[RS\_IAM\_00008]**{DRAFT} **Access shall be denied by the PEP if the correspond-**

by IAM. Therefore IAM should be available as soon as possible.

<span id="page-10-1"></span>**[RS\_IAM\_00009]**{DRAFT} **An Adaptive Application may provide access con-**

Attacker requests access on resource. During the request the attacker exhausts RAM which leads to a time-out of the communication between PEP

*Rationale:* Attackers shall not gain access on resources by DoS-attacks on the PDP.

and PDP. The PEP blocks access on resource.

order to block or allow a current operation usage.

*Rationale:* Policies and Capabilities are well-defined by AUTOSAR. OEM-IAM enables the adaptive integration of OEM-specific acces control.

5

— AUTOSAR CONFIDENTIAL —

Application A requests access on public interface of Functional Cluster (FC). The manifest of Application A defines its capabilities. PEP forwards description of request to PDP via inter-functional-cluster interface. Policies used by PDP are predefined by AUTOSAR. The representation of policies is implementation-specific and may even be hard-coded. PDP checks processed manifests for capabilities of Application A. PDP returns access control decision

Access shall be denied by the PEP if the corresponding PDP is not available. Applications that depend on access control during startup have to be covered

The adaptive Adaptive Platform Foundation shall provide an interface to Adaptive Application to facilitate access control decisions based on access control policies and capabilities that are stored in the corresponding manifests. Adaptive Applications implementing a PDP are used for OEM-specific IAM. This interface is used at runtime during a operation restricted by access control. The specific PEP calls an OEM-specific PDP in

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

*Dependencies:* –

to PEP.

–

–

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

**ing PDP is not available** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

*Type:* draft

*Dependencies:* –

**trol decisions** d

*Description:*

11 of 15

Management

4

**[RS\_IAM\_00010]**{DRAFT} **Adaptive applications shall only be able to use**

*Rationale:* Fine grained modelling of types of access on resources shall be enabled.

<span id="page-11-1"></span>**[RS\_IAM\_00011]**{DRAFT} **Policies shall be enforced by the local Adaptive**

*Description:* Policies shall be enforced by the local Adaptive Platform, i.e., that

*Rationale:* Requests to remote machines shall be restricted on requesting side since Application's identity is available on local machine.

5

— AUTOSAR CONFIDENTIAL —

The Adaptive Platform Foundation must ensure that adaptive applications shall only be able to use an AUTOSAR Resource if an existing

App A uses a method derivateKey(sourceKey, targetkey). App A is defined as user of sourceKey and owner of targetKey. This prevents App A from writing to

Adaptive Platform that runs on the machine of the requesting application.

Scenario 1: Application Aa on Adaptive Platform P a requests access on Service Interface implemented by Application Ab on Adaptive Platform P b. Application Aa does not bring necessary capabilities. PEP of Communicaton Management denies access with the help of PDP and does not forward request

Scenario 2: Application Aa on Adaptive Platform P a requests access on Service Interface implemented by Application Ab on Adaptive Platform P b. Application Aa does bring necessary capabilities. PEP of Communicaton Management accepts the request with the help of PDP and forwards the request to P b. On P b an additional check based on the platform's identity (P a)

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

Decision based on vehicle state.

policy authorizes them to do so.

Access on Service Interface I depends on the vehicle state. This vehicle state is gathered by App A via Communication Management. App A provides Policy

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-11-0"></span>c*[\(RS\\_Main\\_00514\)](#page-4-2)*

*Type:* draft

*Dependencies:* –

–

**AUTOSAR Resources when authorized** d

sourceKey.

–

c*[\(RS\\_Main\\_00060,](#page-4-3) [RS\\_Main\\_00514\)](#page-4-2)*

to P b.

is executed.

**Platform Foundation** d

*Type:* draft

*Dependencies:* –

*Use Case:*

12 of 15

Management

4

*Description:* An Adaptive Application ID shall be unique regarding the local machine. *Rationale:* Adaptive Applications shall be linked to and held responsible for their actions.

<span id="page-12-1"></span>**[RS\_IAM\_00017]**{DRAFT} **Identity information shall be stored and handled**

*Description:* The generation, transmission and storage of the Application Identity shall be

*Rationale:* Application identity integrity is a fundamental component for enforcing access

<span id="page-12-2"></span>**[RS\_IAM\_00018]**{DRAFT} **Set of capabilities shall be provided in the correspond-**

*Description:* The set of capabilities of an Adaptive Application shall be provided in the

5

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

Application Designer defined Capabilities in manifest. The manifest is

cryptographically signed. During deployment the manifest is authenticated and

handled tamper-proof throughout the life cycle.

The IAM framework uses the application ID of Adaptive Applications to verify requests and grant access to certain AUTOSAR Resources based on the

<span id="page-12-0"></span>**[RS\_IAM\_00014]**{DRAFT} **Unique Adaptive Application ID** d

*Supporting Material:*

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**ing manifest** d

13 of 15

*Type:* draft

*Use Case:*

*Supporting Material:*

–

defined polices.

–

c*[\(RS\\_Main\\_00510,](#page-4-4) [RS\\_Main\\_00514\)](#page-4-2)*

**tamper-proof throughout its lifecycle.** d

controls.

–

c*[\(RS\\_Main\\_00510,](#page-4-4) [RS\\_Main\\_00514\)](#page-4-2)*

checked for integrity.

corresponding manifest.

Management

4

defined in the manifest during runtime.

permissions.

–

**authentically linked to the manifest** d

Capabilities defined for an Adaptive Application shall be determined by the corresponding manifest. If an Adaptive Application is compromised, we need the manifest with the capabilities to actually enforce the restrictions implied by the capabilities. We cannot solely rely on the correct behavior of each Adaptive Application. Adaptive Platform Foundation shall not provide any interface that allows applications to change its capabilites

The Application Designer defines the actions the Application will request. The

Integrator checks plausibility. The Integrator does not need to define

<span id="page-13-0"></span>**[RS\_IAM\_00019]**{DRAFT} **Capabilities of an Adaptive Application shall be**

*Description:* The set of capabilities of an Adaptive Application shall be authentically

<span id="page-13-1"></span>**[RS\_IAM\_00020]**{DRAFT} **Adaptive Platform Foundation must allow to**

5

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

*Description:* Adaptive Platform Foundation shall allow to specify a superset

defined by signed manifests.

is prevented.

**specify a superset manifest file of capabilities** d

manifest file of capabilities.

–

c*[\(RS\\_Main\\_00514,](#page-4-2) [RS\\_Main\\_00510\)](#page-4-4)*

linked to the Adaptive Application in the corresponding manifest.

be possible to extend or restrict this set except by signed updates. The Adaptive Application should always possess the same capabilities as

An Adaptive Application is provided with a set of capabilities. It shall not

Application designer cryptographically signes the corresponding manifest. The manifest is deployed. A) Attacker provides malicious update for Application. Authenticity-check prevents deployment. B) Attacker gains control of App during runtime. Capabilities of App are still determined and privilege escalation

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

14 of 15

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

*Type:* draft

*Dependencies:* –

*Type:* draft

Management

4

information is provided by the superset manifest of PA.

<span id="page-14-3"></span>[3] Requirements on Security Management for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

An Adaptive Platform Foundation must provide a collection of all its current manifests in one single superset manifest for exchange with a second Adaptive Platform Foundation. The second Adaptive Platform Foundation may want to confirm a capability of the first Adaptive

A service A on an Adaptive Platform P<sup>A</sup> may want to access service B on an Adaptive Platform PB. Normally, the identity and access management on P<sup>A</sup> will prevent access from A on B, if it does not have the corresponding capability. However, in case P<sup>A</sup> is compromised, P<sup>B</sup> cannot rely on correct decisions by PA. Therefore identity and access management on P<sup>B</sup> has to check, whether any service on P<sup>A</sup> has the capability to access B. This

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00514\)](#page-4-2)*

<span id="page-14-0"></span>**6 References**

<span id="page-14-2"></span>[2] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-14-1"></span>[1] Glossary

15 of 15

*Dependencies:* –

Platform.

–

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_SecurityManagement

Management