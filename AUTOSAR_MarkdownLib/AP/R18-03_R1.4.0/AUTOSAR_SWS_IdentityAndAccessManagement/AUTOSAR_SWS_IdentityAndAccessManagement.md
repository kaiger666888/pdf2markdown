Access Management

• Initial release

**Document Title** Specification of Identity and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 900

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

1 of 12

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

2 of 12

writing from the publisher.

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-3-1) 4

[3 Related documentation](#page-3-2) 4

[4 Constraints and assumptions](#page-4-0) 5

[5 Dependencies to other modules](#page-4-3) 5

[6 Requirements Tracing](#page-4-4) 5

[7 Functional specification](#page-5-0) 6

[8 API specification](#page-7-1) 8

[A Not applicable requirements](#page-11-0) 12

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

[7.1 Architectural concepts](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [7.2 Integration of Applications and Identity and Access Management](#page-7-0) . . . 8

[8.1 C++ language binding](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [8.1.1 Type Definitions](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [8.1.2 Class Definitions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [8.1.2.1 PolicyDecisionPoint](#page-8-1) . . . . . . . . . . . . . . . . . . . 9 [8.1.2.2 PolicyDecisionPointManagement](#page-9-0) . . . . . . . . . . . 10

[4.1 Known Limitations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Assumptions](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-3-3) . . . . . . . . . . . . 4 [3.2 Related standards and norms](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . 4 [3.3 Related specification](#page-3-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

3 of 12

<span id="page-3-0"></span>**1 Introduction and functional overview**

Security Management of the AUTOSAR Adaptive Platform.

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

4 of 12

access management operations.

This specification describes the functionality, API and the configuration for the AUTOSAR Adaptive Identity and Access Management as part of the functional cluster

The Identity and Access Management offers applications a standardized interface to

The glossary below includes acronyms and abbreviations relevant to the Identity and Access Management module that are not included in the AUTOSAR glossary [\[1\]](#page-3-6).

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

• The topic of providing identity information of Adaptive Applications to PEPs is still under discussion. Requirements and specification details regarding Application ID / Application Instance ID and providing application identity in general may be

• No complete description of IAM API parameters since the content of the param-

The integrator can configure a secure channel between Policy Decision Points and Policy Enforcement Points. This could be done through the operating sys-

The following tables reference the requirements specified in [\[2\]](#page-3-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

<span id="page-4-0"></span>**4 Constraints and assumptions**

affected by this discussion and may change accordingly.

<span id="page-4-1"></span>**4.1 Known Limitations**

<span id="page-4-2"></span>**4.2 Assumptions**

tem's access rights for example.

<span id="page-4-4"></span>**6 Requirements Tracing**

eters is still under discussion.

<span id="page-4-3"></span>**5 Dependencies to other modules**

There are currently no dependencies to other functional clusters.

ment this means that this requirement is not fulfilled by this document.

shall happen within Adaptive Platform Foundation

PEP interfaces by Applications

from taking control over the

<span id="page-4-6"></span>**Requirement Description Satisfied by [RS\_IAM\_0000]** No description [\[SWS\\_IAM\\_02001\]](#page-8-2)

<span id="page-4-7"></span>**[RS\_IAM\_00002]** Enforcement of access control

<span id="page-4-5"></span>**[RS\_IAM\_00003]** Applications shall be prevented

<span id="page-4-8"></span>**[RS\_IAM\_00004]** Circumvention of AUTOSAR

5 of 12

AUTOSAR PEP

shall be prevented.

AUTOSAR AP Release 18-03

[\[SWS\\_IAM\\_02009\]](#page-10-0) [\[SWS\\_IAM\\_02010\]](#page-11-1)

[\[SWS\\_IAM\\_01000\]](#page-7-4)

[\[SWS\\_IAM\\_02010\]](#page-11-1)

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

[\[SWS\\_IAM\\_02001\]](#page-8-2)

[\[SWS\\_IAM\\_02004\]](#page-8-3)

[\[SWS\\_IAM\\_02003\]](#page-8-4)

[\[SWS\\_IAM\\_02015\]](#page-9-4)

**Requirement Description Satisfied by**

permissions of other

be denied by the PEP if the corresponding PDP is not

may provide access control

be able to use AUTOSAR Resources when authorized

<span id="page-5-2"></span>**[RS\_IAM\_000107]** No description [\[SWS\\_IAM\\_02001\]](#page-8-2)

an access control policy shall be

<span id="page-5-8"></span><span id="page-5-7"></span>**[RS\_IAM\_00014]** Unique Adaptive Application ID [\[SWS\\_IAM\\_02013\]](#page-8-6) **[RS\_IAM\_00015]** Unique Application Instance ID [\[SWS\\_IAM\\_02013\]](#page-8-6)

The AUTOSAR Adaptive Platform organizes the software of the AUTOSAR Adaptive Foundation as functional clusters. These clusters offer common functionality as services to the applications. The Identity and Access Management (IAM) for AUTOSAR Adaptive Platform is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. The functional cluster may consist of multiple modules. It is responsible for verifying identities and managing access control to resources.

The Identity and Access Management provides the infrastructure to perform access control for intra-ECU and inter-ECU operations. This infrastructure consists of platform

This specification includes the syntax of the API to integrate an OEM-specific application, the relationship of the API to the model and describes the semantics and behavior. The specification does not pose constraints on the internal architecture and implemen-

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

local Adaptive Platform

applications

<span id="page-5-5"></span>**[RS\_IAM\_00008]** Access control decisions must

available

decisions

<span id="page-5-3"></span>**[RS\_IAM\_00010]** Adaptive applications shall only

<span id="page-5-4"></span>**[RS\_IAM\_00011]** Policies shall be enforced by the

<span id="page-5-6"></span>**[RS\_IAM\_00012]** For each AUTOSAR Resource

<span id="page-5-0"></span>**7 Functional specification**

tation.

6 of 12

specifiable

components and optionally of OEM-specific applications.

Foundation

<span id="page-5-9"></span>**[RS\_IAM\_00009]** An Adaptive Application

Foundation shall enforce that only Applications that are configured accordingly are able to gain information about the

<span id="page-5-1"></span>**[RS\_IAM\_00005]** Adaptive Platform

AUTOSAR AP Release 18-03

[\[SWS\\_IAM\\_01000\]](#page-7-4) [\[SWS\\_IAM\\_02000\]](#page-7-5)

[\[SWS\\_IAM\\_02005\]](#page-9-1) [\[SWS\\_IAM\\_02006\]](#page-10-1) [\[SWS\\_IAM\\_02007\]](#page-10-2) [\[SWS\\_IAM\\_02008\]](#page-10-3)

[\[SWS\\_IAM\\_02003\]](#page-8-4) [\[SWS\\_IAM\\_02005\]](#page-9-1) [\[SWS\\_IAM\\_02006\]](#page-10-1) [\[SWS\\_IAM\\_02007\]](#page-10-2) [\[SWS\\_IAM\\_02008\]](#page-10-3) [\[SWS\\_IAM\\_02011\]](#page-9-2) [\[SWS\\_IAM\\_02012\]](#page-8-5) [\[SWS\\_IAM\\_02013\]](#page-8-6) [\[SWS\\_IAM\\_02014\]](#page-9-3) [\[SWS\\_IAM\\_02015\]](#page-9-4)

[\[SWS\\_IAM\\_02011\]](#page-9-2) [\[SWS\\_IAM\\_02012\]](#page-8-5) [\[SWS\\_IAM\\_02013\]](#page-8-6) [\[SWS\\_IAM\\_02014\]](#page-9-3)

The Identity and Access Management of AUTOSAR Adaptive can be logically divided

The PEP is usually implemented in a functional cluster software component and will query a PDP for allowance to perform an operation and will block the opera-

The PDP may be implemented in several locations (e.g. an OEM-specific application, an application provided by the stack vendor) and manages access rights.

The related software components can be divided into the following components:

There are several types of interfaces available in the context of the Identity and Access

Part of the ARA and specified in this document. This is the standardized ara::iam

Used for interaction between functional clusters. This may be a custom API but it can also re-use the Public Interface. using the Public Interface is encouraged.

Used for interaction within the module. These interfaces are not described in the

• Support the independence of application software components from a specific

• Make the API as lean as possible, no specific use cases are supported which

• It uses a pure virtual API to integrate different PDP application through a unified

Therefore the API of the Identity and Access Management follows a specific set of

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-6-0"></span>**7.1 Architectural concepts**

• **Policy Enforcement Point (PEP)**

• **Policy Decision Point (PDP)**

• Optional OEM-specific PDP application

• Identity and Access Management daemon

specification and are implementation-specific.

could also be layered on top of the API

For the design of the ARA API the following constraints apply:

into the following components:

tion if necessary.

• Language binding

• **Public Interface**

• **Protected Interface**

• **Private Interface**

platform implementation

Management:

API.

design decisions:

interface

7 of 12

<span id="page-7-0"></span>**7.2 Integration of Applications and Identity and Access Manage-**

Any Application may implement a Policy Decision Point. This can be done by implementing the interface [PolicyDecisionPoint::Check](#page-8-7) and registering the implementation using [PolicyDecisionPointManage](#page-10-4)[ment::RegisterPolicyDecisionPoint](#page-10-4). This Application may then also be responsible for exchanging access rights information with remote Adaptive

Using a secure local channel the implemented Policy Enforcement Points can

**[SWS\_IAM\_01000] Secure local channel** d A secure local channel must be configured for integrating a Policy Decision Point with the implemented Policy Enforcement Points. The security of the local channel must be enforced by the operating system. It should enforce access control such that only authorized Applications can register Policy Decision Points. c*[\(RS\\_IAM\\_00003,](#page-4-5)*

The implementation of Policy Enforcement Points is specific to the Adaptive Platform implementation. However the Policy Enforcement Points need to format their query according to [\[SWS\\_IAM\\_02011\]](#page-9-2), [\[SWS\\_IAM\\_02012\]](#page-8-5),

Platform instances and locally managing access rights information.

[\[SWS\\_IAM\\_02013\]](#page-8-6), [\[SWS\\_IAM\\_02014\]](#page-9-3) and [\[SWS\\_IAM\\_02015\]](#page-9-4).

*Range:* kGranted 0 --

*Description:* Defines the decision made by a Policy Decision Point (see [7.1\)](#page-6-0).

<span id="page-7-9"></span><span id="page-7-8"></span><span id="page-7-7"></span>kDenied 1 --

**Table 8.1: PolicyDecision**

<span id="page-7-5"></span>**[SWS\_IAM\_02000] PolicyDecision Enumeration** d [Table](#page-7-6) [8.1](#page-7-6) describes the enumer-

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-7-4"></span>query registered Policy Decision Points.

**ment**

*[RS\\_IAM\\_00005\)](#page-5-1)*

<span id="page-7-1"></span>**8 API specification**

<span id="page-7-3"></span>**8.1.1 Type Definitions**

<span id="page-7-2"></span>**8.1 C++ language binding**

<span id="page-7-6"></span>*Name:* PolicyDecision

}; **Header file:** policy\_decision.hpp

8 of 12

*Type:* Scoped Enumeration of uint8\_t

kGranted = 0, kDenied = 1

ation [PolicyDecision](#page-7-7). c*[\(RS\\_IAM\\_00005\)](#page-5-1)*

*Syntax:* enum class PolicyDecision : uint8\_t {

<span id="page-8-0"></span>**8.1.2 Class Definitions**

<span id="page-8-1"></span>**8.1.2.1 PolicyDecisionPoint**

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

*[RS\\_IAM\\_000107\)](#page-5-2)*

<span id="page-8-4"></span>c*()*

9 of 12

<span id="page-8-8"></span>*Service name:* PolicyDecisionPoint::Check

);

*Syntax:* PolicyDecisionPoint Check(

**Return value:** [kGranted](#page-7-8) The request is granted.

*Description:* Interface for an Policy Decision Point.

varying implementation for stack vendors. It may be defined as:

is granted or not, [kDenied](#page-7-9) shall be returned. c*[\(RS\\_IAM\\_00008\)](#page-5-5)*

<sup>1</sup> using iam\_string = std::basic\_string<**char**>;

returned. c*[\(RS\\_IAM\\_00010,](#page-5-3) [RS\\_IAM\\_00011\)](#page-5-4)*

<span id="page-8-5"></span>*[RS\\_IAM\\_00012,](#page-5-6) [RS\\_IAM\\_00014,](#page-5-7) [RS\\_IAM\\_00015\)](#page-5-8)*

<span id="page-8-7"></span>iam\_string const& identity, iam\_string const& domain, iam\_string const& service, iam\_string const& resource, iam\_string const& operation

**Parameters (in):** identity Value of the requesting Applications identity.

[kDenied](#page-7-9) The request is denied.

**Table 8.2: PolicyDecisionPoint::Check**

<span id="page-8-2"></span>**[SWS\_IAM\_02001] PolicyDecision::Check API** d [Table](#page-8-8) [8.2](#page-8-8) describes the interface [PolicyDecisionPoint::Check](#page-8-7). c*[\(RS\\_IAM\\_00005,](#page-5-1) [RS\\_IAM\\_0000,](#page-4-6)*

**[SWS\_IAM\_02002] iam\_string type** d The iam\_string type is a type definition to allow

**[SWS\_IAM\_02003] Making a decision** d When the [PolicyDecision-](#page-8-7)[Point::Check](#page-8-7) is invoked the implementation shall check its internal rights database based on the inputs provided to decide whether the request is granted or not. If the request is granted, [kGranted](#page-7-8) shall be returned. Otherwise [kDenied](#page-7-9) shall be

<span id="page-8-3"></span>**[SWS\_IAM\_02004] Failing to make a decision** d When the [PolicyDecision-](#page-8-7)[Point::Check](#page-8-7) is invoked and the implementation cannot decide whether the request

<span id="page-8-6"></span>**[SWS\_IAM\_02013] Identity value** d The value of the parameter [identity](#page-8-9) shall be a string representation of the Application identity the request is originating from. This could for example be the name of the Adaptive Application. c*[\(RS\\_IAM\\_00011,](#page-5-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-8-13"></span><span id="page-8-12"></span><span id="page-8-11"></span><span id="page-8-10"></span><span id="page-8-9"></span>domain Domain of the requesting Application. service Service requested by the Application. resource Resource requested by the Application. operation Operation to be performed by the Application.

<span id="page-9-8"></span><span id="page-9-6"></span>In case the underlying IPC mechanism fails.

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

Identity and Access Managements communication channel (e.g. POSIX FIFO) for registering and offering policy decisions. Each Appli-

**[SWS\_IAM\_02012] Domain value** d The value of the parameter [domain](#page-8-10) shall be a string representation of the domain the request is originating from. This could for ex-

<span id="page-9-2"></span>**[SWS\_IAM\_02011] Service value** d The value of the parameter [service](#page-8-11) shall be a concatenation of the protocol and the hexadecimal representation of the service identifier separated by a colon. An example for the SOME/IP service 0x4711 could be "someip:0x4711". For REST could be "rest:hostname" c*[\(RS\\_IAM\\_00011,](#page-5-4)*

**[SWS\_IAM\_02014] Resource value** d The value of the parameter [resource](#page-8-12) shall be the representation of the resource on which the operation is requested. For SOME/IP this could be the hexadecimal representation of the method ID. For REST this could be the URI of the resource the operation is intended to be performed on. c

<span id="page-9-4"></span>**[SWS\_IAM\_02015] Operation value** d The value of the parameter [operation](#page-8-13) shall represent the operation that should be invoked. For SOME/IP this can be left empty since this is encoded in the method ID. For REST this could be any of the supported

<span id="page-9-5"></span>*Service name:* PolicyDecisionPointManagement::PolicyDecisionPointManagement *Syntax:* PolicyDecisionPoint::PolicyDecisionPointManagement();

*Description:* Creates an instance of PolicyDecisionPointManagement which opens the

cation shall create an instance of this class.

**Table 8.3: PolicyDecisionPointManagement::PolicyDecisionPointManagement**

**API** d [Table](#page-9-5) [8.3](#page-9-5) describes the interface [PolicyDecisionPointManage](#page-9-6)[ment::PolicyDecisionPointManagement](#page-9-6). c*[\(RS\\_IAM\\_00011,](#page-5-4) [RS\\_IAM\\_00009\)](#page-5-9)*

— AUTOSAR CONFIDENTIAL —

<span id="page-9-7"></span>*Service name:* PolicyDecisionPointManagement::~PolicyDecisionPointManagement *Syntax:* PolicyDecisionPoint::~PolicyDecisionPointManagement();

<span id="page-9-1"></span>**[SWS\_IAM\_02005] PolicyDecisionPointManagement::PolicyDecisionPointManagement**

ample be the name of the machine. c*[\(RS\\_IAM\\_00011,](#page-5-4) [RS\\_IAM\\_00012\)](#page-5-6)*

<span id="page-9-3"></span>*[RS\\_IAM\\_00012\)](#page-5-6)*

*[\(RS\\_IAM\\_00011,](#page-5-4) [RS\\_IAM\\_00012\)](#page-5-6)*

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

10 of 12

verbs e.g. "get". c*[\(RS\\_IAM\\_00011,](#page-5-4) [RS\\_IAM\\_00012\)](#page-5-6)*

<span id="page-9-0"></span>**8.1.2.2 PolicyDecisionPointManagement**

**Exceptions:** Implementation specific

<span id="page-10-4"></span>In case the underlying IPC mechanism fails.

<span id="page-10-7"></span>In case the underlying IPC mechanism fails.

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

**Table 8.4: PolicyDecisionPointManagement::~PolicyDecisionPointManagement**

**API** d [Table](#page-9-7) [8.4](#page-9-7) describes the interface [PolicyDecisionPointManage](#page-9-8)[ment::~PolicyDecisionPointManagement](#page-9-8). c*[\(RS\\_IAM\\_00011,](#page-5-4) [RS\\_IAM\\_00009\)](#page-5-9)*

**Parameters (in):** pdp An implementation of a Policy Decision Point.

**Table 8.5: PolicyDecisionPointManagement::RegisterPolicyDecisionPoint**

<span id="page-10-2"></span>**[SWS\_IAM\_02007] PolicyDecisionPointManagement::RegisterPolicyDecisionPoint API** d [Table](#page-10-5) [8.5](#page-10-5) describes the interface [PolicyDecisionPointManage](#page-10-4)[ment::RegisterPolicyDecisionPoint](#page-10-4). c*[\(RS\\_IAM\\_00011,](#page-5-4) [RS\\_IAM\\_00009\)](#page-5-9)*

**Parameters (in):** pdp An implementation of a Policy Decision Point.

**Table 8.6: PolicyDecisionPointManagement::DeregisterPolicyDecisionPoint**

— AUTOSAR CONFIDENTIAL —

<span id="page-10-3"></span><span id="page-10-0"></span>**[SWS\_IAM\_02008] PolicyDecisionPointManagement::DeregisterPolicyDecisionPoint API** d [Table](#page-10-6) [8.6](#page-10-6) describes the interface [PolicyDecisionPointManage](#page-10-7)[ment::DeregisterPolicyDecisionPoint](#page-10-7). c*[\(RS\\_IAM\\_00011,](#page-5-4) [RS\\_IAM\\_00009\)](#page-5-9)*

<span id="page-10-5"></span>*Service name:* PolicyDecisionPointManagement::RegisterPolicyDecisionPoint

PolicyDecisionPoint const& pdp

*Description:* Registers an actual implementation to perform policy decisions.

<span id="page-10-6"></span>*Service name:* PolicyDecisionPointManagement::DeregisterPolicyDecisionPoint

PolicyDecisionPoint const& pdp

*Syntax:* void RegisterPolicyDecisionPoint(

*Description:* Deregisters an actual implementation.

);

**Exceptions:** Implementation specific

*Syntax:* void RegisterPolicyDecisionPoint(

<span id="page-10-1"></span>**[SWS\_IAM\_02006] PolicyDecisionPointManagement::~PolicyDecisionPointManagement**

**Exceptions:** None

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

11 of 12

*Description:* Deletes the instance.

);

**Exceptions:** Implementation specific

**[SWS\_IAM\_02009] Policy Decision Point and Enforcement Point communication** d The local communication shall be facilitated by the Application's PolicyDecision-

<span id="page-11-1"></span>**[SWS\_IAM\_02010] Policy Decision Point registration** d By Registering a Policy Decision Point all queries will be routed to the registered Policy Decision Point's [PolicyDecisionPoint::Check](#page-8-7) method. A platform may support registering multiple Policy Decision Points or return an appropriate exception when attempting to register multiple Policy Decision Points. c*[\(RS\\_IAM\\_00004,](#page-4-8)*

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

PointManagement implementation. c*[\(RS\\_IAM\\_00002\)](#page-4-7)*

<span id="page-11-0"></span>**A Not applicable requirements**

All mentioned requirements are applicable.

*[RS\\_IAM\\_00002\)](#page-4-7)*

12 of 12