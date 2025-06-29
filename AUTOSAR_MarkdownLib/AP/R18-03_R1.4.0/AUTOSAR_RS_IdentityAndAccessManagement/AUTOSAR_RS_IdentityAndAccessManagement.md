**Document Title** Requirements on Identity and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 899

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

1 of 11

Access Management

• Initial release

AUTOSAR AP Release 18-03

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

2 of 11

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Scope of Document](#page-3-0) 4

[2 Acronyms and abbreviations](#page-3-1) 4

[3 Requirements Specification](#page-4-0) 5

[4 Requirements Tracing](#page-10-0) 11

[5 References](#page-10-1) 11

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

[3.1 Functional Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [3.2 Functional Requirements](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 11

AUTOSAR AP Release 18-03

<span id="page-3-0"></span>**1 Scope of Document**

security in Adaptive Applications.

Identity and Access Manage-

ment (IAM)

Application ID

4 of 11

<span id="page-3-1"></span>**2 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

This document specifies the requirements of Identity and Access Management to the AUTOSAR Adaptive Platform. The motivation is to provide standardized and portable

The glossary below includes acronyms and abbreviations relevant to Identity and Ac-

Policy Decision Point (PDP) The PDP represents the logic in which the access control deci-

Policy Enforcement Point (PEP) The PEP represents the logic in which the Access Control Deci-

Access control Policy Access Control Policies are bound to the targets of calls (i.e. Ser-

Access Control Decision The Access Control Decision is a Boolean value indicating if the

Identity Information represents properties of the Adaptive Applications

AUTOSAR Resource The term AUTOSAR Resource covers interfaces that are under

/ Application Instance ID Application ID is a unique identifier for Adaptive Applications.

Capability A capability is a property of an Adaptive Application. Access to

**Table 2.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

source.

PDP to receive the Access Control Decision.

are necessary to access those interfaces.

of the caller and the Access Control Policy.

the scope of IAM, i.e. Service Interfaces.

the access control is decided / enforced upon.

fined. Both terms may change in future releases.

the requested task.

IAM is about managing access rights of Adaptive Applications to interfaces of the Adaptive Platform Foundation and Services.

sion is made. It determines if the application is allowed to perform

sion is enforced. It communicates directly with the corresponding

vice interfaces) and are used to express what Identity Information

requested operation is permitted or not. It is based on the identity

In order to enable multiple instances of Applications with different Startup-Configurations Application Instance IDs might be de-

an AUTOSAR resource is granted if a requesting AA possesses all capabilities that are necessary for that specific AUTOSAR Re-

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

cess Management that are not included in the AUTOSAR Glossary [\[1\]](#page-10-2).

AUTOSAR AP Release 18-03

<span id="page-4-0"></span>**3 Requirements Specification**

clusters in the AUTOSAR Adaptive Platform.

Services.

<span id="page-4-2"></span>**3.2 Functional Requirements**

**Foundation and Services.** d

*Dependencies:* RS\_IAM\_00010

*Type:* draft

*Rationale:* –

*Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

**Platform Foundation** d

*Dependencies:* RS\_SEC\_03004

*Type:* draft

*Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

**AUTOSAR PEP** d

*Description:*

5 of 11

*Type:* draft

*Use Case:* –

*Supporting*

*Description:*

*Supporting*

Identity and Access Management provides services for Adaptive Applications and other

<span id="page-4-3"></span>**[RS\_IAM\_00001] Limit Adaptive Application access to the Adaptive Platform**

<span id="page-4-4"></span>**[RS\_IAM\_00002] Enforcement of access control shall happen within Adaptive**

*Description:* Access control shall be enforced by the Adaptive Platform Foundation

<span id="page-4-5"></span>**[RS\_IAM\_00003] Applications shall be prevented from taking control over the**

*Rationale:* Enforcement to AUTOSAR Resources should happen within the Adaptive

— AUTOSAR CONFIDENTIAL —

The Adaptive Platform Foundation shall prevent Applications from taking control over the AUTOSAR PEP that is part of the AUTOSAR Runtime

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

and not by the application.

for Adaptive Applications.

Platform Foundation.

*Dependencies:* RS\_SEC\_5019, RS\_SEC\_5018

*Rationale:* Applications are considered to potentially being compromised.

An Adaptive Platform Instance shall provide means to limit access from Adaptive Applications to interfaces of the Adaptive Platform Foundation and

<span id="page-4-1"></span>**3.1 Functional Overview**

AUTOSAR AP Release 18-03

<span id="page-5-0"></span>**[RS\_IAM\_00004] Circumvention of AUTOSAR PEP interfaces by Applications**

*Rationale:* If IAM access control is utilized the PEP has to ensure that the APIs are

<span id="page-5-1"></span>**[RS\_IAM\_00005] Adaptive Platform Foundation shall enforce that only Applications that are configured accordingly are able to gain information about the**

<span id="page-5-2"></span>**[RS\_IAM\_00006] Access control policies shall be available to the PDP** d

<span id="page-5-3"></span>**[RS\_IAM\_00007] The Adaptive Platform Foundation shall provide access**

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

*Description:* Access control policies shall be available to the PDP.

The Adaptive Platform Foundation must prevent applications from gaining information about the permissions of other applications unless explicitly configured to be allowed to access this information, i.e. for implementing a PDP

Adaptive Platform Foundation shall prevent Applications from circumventing AUTOSAR PEPs by using other APIs than the AUTOSAR

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

**shall be prevented.** d

*Type:* draft

*Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

**control decisions** d

*Type:* draft

*Supporting*

6 of 11

defined APIs.

**permissions of other applications** d

exclusive to IAM. *Dependencies:* RS\_SEC\_5019, RS\_SEC\_5018

in this specific Application.

AUTOSAR AP Release 18-03

The adaptive Adaptive Platform Foundation shall provide access control decisions based on access control policies and capabilities that are

The adaptive Adaptive Platform Foundation shall provide an interface to Adaptive Application to facilitate access control decisions based on access control policies and capabilities that are stored in the corresponding

<span id="page-6-2"></span>**[RS\_IAM\_00009] An Adaptive Application may provide access control deci-**

<span id="page-6-1"></span>**[RS\_IAM\_00008] Access control decisions must be denied by the PEP if the cor-**

*Description:* Access control decisions must be denied by the PEP if the corresponding PDP

*Rationale:* Applications that depend on access control during startup have to be covered by IAM. Therefore IAM should be available as soon as possible.

<span id="page-6-0"></span>**[RS\_IAM\_00010] Adaptive applications shall only be able to use AUTOSAR Re-**

— AUTOSAR CONFIDENTIAL —

The Adaptive Platform Foundation must ensure that adaptive

applications shall only be able use a AUTOSAR Resource if an existing policy

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

stored in the corresponding manifests.

*Description:*

*Supporting*

*Description:*

*Supporting*

**sions** d

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

**sources when authorized** d

*Dependencies:* RS\_SEC\_00001

*Type:* draft

*Rationale:* –

*Use Case:* –

*Supporting*

*Description:*

7 of 11

manifests.

**responding PDP is not available** d

is not available.

authorizes them to do so.

AUTOSAR AP Release 18-03

*Supporting*

**Foundation** d

*Description:*

*Supporting*

**specifiable** d

*Supporting*

*Description:*

*Supporting*

8 of 11

*Material:* –

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

**AUTOSAR Resource** d

*Type:* draft

*Rationale:* –

*Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Type:* draft

*Dependencies:* RS\_IAM\_00013

<span id="page-7-0"></span>**[RS\_IAM\_00014] Unique Adaptive Application ID** d

c*[\(RS\\_Main\\_00060,](#page-10-4) [RS\\_Main\\_00514\)](#page-10-3)*

requesting application.

<span id="page-7-1"></span>**[RS\_IAM\_00011] Policies shall be enforced by the local Adaptive Platform**

<span id="page-7-2"></span>**[RS\_IAM\_00012] For each AUTOSAR Resource an access control policy shall be**

*Description:* For each AUTOSAR Resource an access control policy shall be specifiable which describes what is needed to use that interface.

<span id="page-7-3"></span>**[RS\_IAM\_00013] The manifest shall provide a way to state the policy for each**

*Description:* An Adaptive Application ID shall be unique regarding the local machine.

— AUTOSAR CONFIDENTIAL —

The manifest shall provide a way to state the policy for each AUTOSAR Resource defining necessary capabilities for access. The Adaptive

Platform Foundation shall deny access to the AUTOSAR Resource, if the application's capability does not match the policy of the AUTOSAR Resource.

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

Policies shall be enforced by the local Adaptive Platform Foundation, i.e., that Adaptive Platform Foundation that runs on the machine of the

AUTOSAR AP Release 18-03

*Rationale:* Adaptive Applications shall be linked to and held responsible for their actions.

*Description:* An Application Instance ID shall be unique regarding the local machine. *Rationale:* Applications shall be linked to and held responsible for their actions.

*Use Case:* The IAM framework uses the application ID to verify requests and grant access to certain AUTOSAR Resources based on the defined polices.

<span id="page-8-1"></span>**[RS\_IAM\_00017] Identity information shall be stored and handled tamper-proof**

*Description:* The generation, transmission and storage of the Application ID and Application

*Rationale:* Application identity integrity is a fundamental component for enforcing access

<span id="page-8-2"></span>**[RS\_IAM\_00018] Set of capabilities shall be provided in the corresponding man-**

— AUTOSAR CONFIDENTIAL —

Capabilities defined for an Adaptive Application shall be determined by the corresponding manifest. If an Adaptive Application is compromised, we need the manifest with the capabilities to actually enforce the restrictions implied by the capabilities. We cannot solely rely on the correct behavior of each Adaptive Application. Adaptive Platform Foundation shall not provide any interface that allows applications to change its capabilites defined in the

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

*Description:* The set of capabilities of an Adaptive Application shall be provided in the

corresponding manifest.

manifest during runtime.

Instance ID must be handled tamper-proof throughout the life cycle.

The IAM framework uses the application ID of Adaptive Applications to verify requests and grant access to certain AUTOSAR Resources based on the

*Dependencies:* RS\_IAM\_00012

c*[\(RS\\_Main\\_00510,](#page-10-5) [RS\\_Main\\_00514\)](#page-10-3)*

c*[\(RS\\_Main\\_00510,](#page-10-5) [RS\\_Main\\_00514\)](#page-10-3)*

controls.

c*[\(RS\\_Main\\_00510,](#page-10-5) [RS\\_Main\\_00514\)](#page-10-3)*

defined polices.

<span id="page-8-0"></span>**[RS\_IAM\_00015] Unique Application Instance ID** d

*Use Case:*

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

**throughout its lifecycle.** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting*

**ifest** d

*Rationale:*

9 of 11

*Supporting*

AUTOSAR AP Release 18-03

<span id="page-9-0"></span>**[RS\_IAM\_00019] Capabilities of an Adaptive Application shall be authentically**

*Description:* The set of capabilities of an Adaptive Application shall be authentically linked to the Adaptive Application in the corresponding application manifest.

<span id="page-9-1"></span>**[RS\_IAM\_00020] Adaptive Platform Foundation stack must allow to specify**

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

*Description:* Adaptive Platform Foundation must allow to specify a superset

manifest file of capabilities.

possess the same capabilities as originally intended.

An Adaptive Application is provided with a set of capabilities. It shall not be possible to extend or restrict this set. The Adaptive Application should always

*Supporting*

*Rationale:*

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

**linked to the manifest** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-10-3)*

*Supporting*

10 of 11

**a superset manifest file of capabilities** d

AUTOSAR AP Release 18-03

<span id="page-10-0"></span>**4 Requirements Tracing**

of these.

<span id="page-10-1"></span>**5 References**

<span id="page-10-6"></span>[2] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TR\_Glossary

<span id="page-10-2"></span>[1] Glossary

11 of 11

The following table references the features specified in [\[2\]](#page-10-6) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

Document ID 899: AUTOSAR\_RS\_IdentityAndAccessManagement

**Feature Description Satisfied by**

interface for communication between Applications

<span id="page-10-4"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-10-5"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure onboard communication

<span id="page-10-3"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

AUTOSAR AP Release 18-03

[\[RS\\_IAM\\_00010\]](#page-6-0)

[\[RS\\_IAM\\_00014\]](#page-7-0) [\[RS\\_IAM\\_00015\]](#page-8-0) [\[RS\\_IAM\\_00017\]](#page-8-1)

[\[RS\\_IAM\\_00001\]](#page-4-3) [\[RS\\_IAM\\_00002\]](#page-4-4) [\[RS\\_IAM\\_00003\]](#page-4-5) [\[RS\\_IAM\\_00004\]](#page-5-0) [\[RS\\_IAM\\_00005\]](#page-5-1) [\[RS\\_IAM\\_00006\]](#page-5-2) [\[RS\\_IAM\\_00007\]](#page-5-3) [\[RS\\_IAM\\_00008\]](#page-6-1) [\[RS\\_IAM\\_00009\]](#page-6-2) [\[RS\\_IAM\\_00010\]](#page-6-0) [\[RS\\_IAM\\_00011\]](#page-7-1) [\[RS\\_IAM\\_00012\]](#page-7-2) [\[RS\\_IAM\\_00013\]](#page-7-3) [\[RS\\_IAM\\_00014\]](#page-7-0) [\[RS\\_IAM\\_00015\]](#page-8-0) [\[RS\\_IAM\\_00017\]](#page-8-1) [\[RS\\_IAM\\_00018\]](#page-8-2) [\[RS\\_IAM\\_00019\]](#page-9-0) [\[RS\\_IAM\\_00020\]](#page-9-1)