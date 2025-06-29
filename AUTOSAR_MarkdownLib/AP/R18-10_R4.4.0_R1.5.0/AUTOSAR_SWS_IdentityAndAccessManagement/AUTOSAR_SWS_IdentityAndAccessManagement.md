• Reworked functional specification • Removed API specification for

general rework

• Initial release

Access Management

<span id="page-0-0"></span>**Document Title** Specification of Identity and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 900

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

1 of 10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 10

writing from the publisher.

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-3-1) 4

[3 Related documentation](#page-3-2) 4

[4 Constraints and assumptions](#page-4-0) 5

[5 Dependencies to other modules](#page-4-3) 5

[6 Requirements Tracing](#page-4-4) 5

[7 Functional specification](#page-5-0) 6

[A Not applicable requirements](#page-9-0) 10

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

[7.1 Architectural concepts](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [7.2 Identity and Access Management Concept and Functional Cluster](#page-6-0) . . 7 [7.3 Integration of Applications and Identity and Access Management](#page-8-0) . . . 9

[4.1 Known Limitations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Assumptions](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-3-3) . . . . . . . . . . . . 4 [3.2 Related standards and norms](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . 4 [3.3 Related specification](#page-3-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

3 of 10

<span id="page-3-0"></span>**1 Introduction and functional overview**

access management operations.

<span id="page-3-1"></span>**2 Acronyms and Abbreviations**

PDP Policy Decision Point PEP Policy Enforcement Point IPC Inter-Process Communication

<span id="page-3-3"></span>**3.1 Input documents & related standards and norms**

<span id="page-3-7"></span>[2] Requirements on Identity and Access Management AUTOSAR\_RS\_IdentityAndAccessManagement

**Abbreviation / Acronym: Description:**

<span id="page-3-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-3-5"></span>**3.3 Related specification**

<span id="page-3-4"></span>**3.2 Related standards and norms**

<span id="page-3-6"></span>[1] Glossary

See chapter [3.1.](#page-3-3)

See chapter [3.1.](#page-3-3)

4 of 10

This specification describes the functionality, API and the configuration for the Identity

The Identity and Access Management offers applications a standardized interface to

The glossary below includes acronyms and abbreviations relevant to the Identity and Access Management module that are not included in the AUTOSAR glossary [\[1\]](#page-3-6).

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

and Access Management functional cluster of the AUTOSAR Adaptive Platform.

• The topic of providing identity information of Adaptive Applications to PEPs is still under discussion. Requirements and specification details regarding Application ID / Application Instance ID and providing application identity in general may be

The integrator can configure a secure channel between Policy Decision Points and Policy Enforcement Points. This could be done through the operating sys-

The following tables reference the requirements specified in [\[2\]](#page-3-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

<span id="page-4-0"></span>**4 Constraints and assumptions**

• No API since there was no consensus.

<span id="page-4-3"></span>**5 Dependencies to other modules**

There are currently no dependencies to other functional clusters.

ment this means that this requirement is not fulfilled by this document.

shall happen within Adaptive Platform Foundation

PEP interfaces by Applications

Foundation shall enforce that only Applications that are configured accordingly are able to gain information about the

from taking control over the

**Requirement Description Satisfied by**

<span id="page-4-5"></span>**[RS\_IAM\_00002]** Enforcement of access control

<span id="page-4-6"></span>**[RS\_IAM\_00003]** Applications shall be prevented

**[RS\_IAM\_00004]** Circumvention of AUTOSAR

<span id="page-4-7"></span>**[RS\_IAM\_00005]** Adaptive Platform

5 of 10

AUTOSAR PEP

shall be prevented.

permissions of other

applications

affected by this discussion and may change accordingly.

<span id="page-4-1"></span>**4.1 Known Limitations**

<span id="page-4-2"></span>**4.2 Assumptions**

tem's access rights for example.

<span id="page-4-4"></span>**6 Requirements Tracing**

AUTOSAR AP Release 18-10

[\[SWS\\_IAM\\_01001\]](#page-8-1) [\[SWS\\_IAM\\_02009\]](#page-0-0)

[\[SWS\\_IAM\\_01000\]](#page-8-2) [\[SWS\\_IAM\\_02000\]](#page-0-0)

[\[SWS\\_IAM\\_01000\]](#page-8-2)

[\[SWS\\_IAM\\_02010\]](#page-0-0)

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

[\[SWS\\_IAM\\_02004\]](#page-0-0)

[\[SWS\\_IAM\\_02015\]](#page-0-0)

[\[SWS\\_IAM\\_02013\]](#page-0-0)

**Requirement Description Satisfied by**

may provide access control

be able to use AUTOSAR Resources when authorized

local Adaptive Platform

**[RS\_IAM\_00015]** No description [\[SWS\\_IAM\\_02013\]](#page-0-0)

**[RS\_IAM\_00012]** No description [\[SWS\\_IAM\\_02011\]](#page-0-0) [\[SWS\\_IAM\\_02012\]](#page-0-0)

The AUTOSAR Adaptive Platform organizes the software of the AUTOSAR Adaptive Foundation as functional clusters. These clusters offer common functionality as services to the applications. The Identity and Access Management (IAM) for AUTOSAR Adaptive Platform is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. The functional cluster may consist of multiple modules. It is responsible for verifying identities and managing access control to resources.

The Identity and Access Management provides the infrastructure to perform access control for intra-ECU and inter-ECU operations. This infrastructure consists of platform

This specification includes the syntax of the API to integrate an OEM-specific application, the relationship of the API to the model and describes the semantics and behavior. The specification does not pose constraints on the internal architecture and implemen-

The Identity and Access Management of AUTOSAR Adaptive Platform can be logically

— AUTOSAR CONFIDENTIAL —

The PEP is usually implemented in a functional cluster software component and

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

PEP if the corresponding PDP is

**[RS\_IAM\_00008]** Access shall be denied by the

**[RS\_IAM\_00009]** An Adaptive Application

decisions

**[RS\_IAM\_00010]** Adaptive applications shall only

**[RS\_IAM\_00011]** Policies shall be enforced by the

**[RS\_IAM\_00014]** Unique Adaptive

<span id="page-5-0"></span>**7 Functional specification**

<span id="page-5-1"></span>**7.1 Architectural concepts**

divided into the following components:

• **Policy Enforcement Point (PEP)**

tation.

6 of 10

Foundation

Application ID

components and optionally of OEM-specific applications.

not available

AUTOSAR AP Release 18-10

[\[SWS\\_IAM\\_02001\]](#page-0-0) [\[SWS\\_IAM\\_02005\]](#page-0-0) [\[SWS\\_IAM\\_02006\]](#page-0-0) [\[SWS\\_IAM\\_02007\]](#page-0-0) [\[SWS\\_IAM\\_02008\]](#page-0-0) [\[SWS\\_IAM\\_02011\]](#page-0-0)

[\[SWS\\_IAM\\_02001\]](#page-0-0) [\[SWS\\_IAM\\_02003\]](#page-0-0)

[\[SWS\\_IAM\\_02003\]](#page-0-0) [\[SWS\\_IAM\\_02005\]](#page-0-0) [\[SWS\\_IAM\\_02006\]](#page-0-0) [\[SWS\\_IAM\\_02007\]](#page-0-0) [\[SWS\\_IAM\\_02008\]](#page-0-0) [\[SWS\\_IAM\\_02011\]](#page-0-0) [\[SWS\\_IAM\\_02012\]](#page-0-0) [\[SWS\\_IAM\\_02013\]](#page-0-0) [\[SWS\\_IAM\\_02014\]](#page-0-0) [\[SWS\\_IAM\\_02015\]](#page-0-0)

[\[SWS\\_IAM\\_02013\]](#page-0-0) [\[SWS\\_IAM\\_02014\]](#page-0-0)

will query a PDP for allowance to perform an operation and will block the opera-

The PDP may be implemented in several locations (e.g. an OEM-specific application, an application provided by the stack vendor, within another Functional Cluster or as a standalone Functional Cluster) and manages

The related software components can be divided into the following components:

There are several types of interfaces available in the context of the Identity and Access

The public interface is specified in this document and part of the ARA namespace

The protected interface is used for interaction between functional clusters. It could be implemented as a custom API or by re-using the public interface. Note:

• Support the independence of application software components from a specific

• Make the API as lean as possible, no specific use cases are supported which

• It uses a pure virtual API to integrate different PDP application through a unified

Therefore the API of the Identity and Access Management follows a specific set of

<span id="page-6-0"></span>**7.2 Identity and Access Management Concept and Functional**

The Identity and Access Management Functional Cluster is a component in the AUTOSAR Adaptive Platform interacting with other Functional Clusters manag-

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

ing resources. These resources may be any of the following non-exhaustive list:

tion if necessary.

access rights.

• Language binding

• **Public Interface**

• **Protected Interface**

platform implementation

Management:

design decisions:

interface

**Cluster**

• Cryptographic keys

7 of 10

• **Policy Decision Point (PDP)**

• Optional OEM-specific PDP application

(ara::iam) as a standardized API.

• Identity and Access Management daemon

using the public interface is encouraged.

could also be layered on top of the API

For the design of the ARA API the following constraints apply:

The purpose of the interaction is to restrict access to these resources based on the modeling within the Application Design and the Deployment Design. This generally

• A collection of rules describing the allowed operations per resource and Appli-

• Using individual UIDs per Application that can be queried by a Functional

• Using an identification token generated by the Execution Management and

The kind of operation that shall be performed is defined by the Functional Cluster's API. Operations may also be clustered into a group of operations depending on the functional specification of the respective Functional Cluster (e.g. Modifying operation on cryptographic keys vs. operations using a cryptographic key). The

The resource an operation shall be performed upon is defined by the Functional Cluster's modeling. All interactions are described by PortPrototype in the Application Design model. This PortPrototype references a Functional Clusterspecific PortInterface describing the resource on Application Design level. Each Functional Cluster's Deployment Design model assign the Application Design

The aforementioned information regarding operations and resources can be compiled into a set of rules per Application hosted in a Process. Therefore, the Identity and Access Management Functional Cluster can aggregate all the information. The Functional Cluster managing the resource can identify an Application at runtime. The interaction between the Functional Cluster managing the resource and Identity and Access Management Functional Cluster shall include the Application's identity, the operation (group) and the resource. Given this information the Identity and Access Management Functional Cluster can grant or deny the access based on its compiled information from the model. Therefore, the Func-

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

identification of these operations or operation groups is implementation-specific.

The identity of an Application can be derived from the Deployment Design model since each Application is executed in its own Process. The identification of a Process can be achieved in different ways and generally depends on the used operating

• The identity of the Application requesting the operation

• The resource(s) on which the operation shall be performed

system. The following non-exhaustive list provides some suggestions:

passed to a Functional Cluster during the interaction

model's reference a concrete instance of each resource.

• The kind of operation that shall be performed

• Service instances

• Key-Value-Stores

cation

Cluster

8 of 10

requires the following information:

• Files

tional Cluster managing the resource is the Policy Enforcement Point and the Identity and Access Management Functional Cluster is the Policy Deci-

The execution of an Application and a Functional Cluster managing a resource shall be isolated. A possible isolation model is isolation by process separation.

<span id="page-8-1"></span>**[SWS\_IAM\_01001] Isolation of an Application from a Functional Cluster** d The Application and the Functional Cluster shall be isolated from each other. c

This kind of isolation is however not applicable to all Functional Clusters. In these cases the entire Functional Cluster's implementation is hosted within the Application's process. The Identity and Access Management concept generalizes the idea of the Identity and Access Management functional cluster to apply to the cases. Resources falling into this category may be any of the following non-exhaustive

Since the restriction cannot be securely enforced within the Functional Cluster, the underlying operating system's mechanisms should be used. An example for such a solution is employing the aforementioned usage of UIDs per Application and the subsequent configuration of file system permissions for the resource instances. This approach requires implementation-specific extensions of the Execution Manage-

<span id="page-8-0"></span>**7.3 Integration of Applications and Identity and Access Manage-**

Any Application may implement a Policy Decision Point. This can be done by implementing the interface PolicyDecisionPoint::Check and registering the implementation using PolicyDecisionPointManagement::RegisterPolicyDecisionPoint. This Application may then also be responsible for exchanging access rights information with remote Adaptive Platform instances and locally managing access rights information. Implementing a separate Application enables the integration of more flexible Policy Decision Points without the need to change the Adaptive Platform implementation. This might be used to update the local access rights configuration after installing an update

Using a secure local channel the implemented Policy Enforcement Points can query registered Policy Decision Points. The underlying implementation of the secure local channel is implementation-specific and hidden within PolicyDecision-PointManagement implementation. Thus, the PolicyDecisionPoint implemen-

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-8-2"></span>tation shall only implement managing access rules and making policy decisions.

ment and the Update and Configuration Management.

sion Point.

*[\(RS\\_IAM\\_00002\)](#page-4-5)*

list:

• Files

• Key-Value-Stores

**ment**

on a remote ECU.

9 of 10

**[SWS\_IAM\_01000] Secure local channel** d A secure local channel must be configured for integrating a Policy Decision Point with the implemented Policy Enforcement Points. The security of the local channel must be enforced by the operating system. It shall enforce access control such that only authorized Applications

The implementation of Policy Enforcement Points is specific to the AUTOSAR Adaptive Platform implementation. However the Policy Enforcement Points need to format their query according to [\[SWS\\_IAM\\_02011\]](#page-0-0), [\[SWS\\_IAM\\_02012\]](#page-0-0), [\[SWS\\_IAM\\_02013\]](#page-0-0), [\[SWS\\_IAM\\_02014\]](#page-0-0)

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

can register Policy Decision Points. c*[\(RS\\_IAM\\_00003,](#page-4-6) [RS\\_IAM\\_00005\)](#page-4-7)*

and [\[SWS\\_IAM\\_02015\]](#page-0-0).

10 of 10

<span id="page-9-0"></span>**A Not applicable requirements**

All mentioned requirements are applicable.