Access Management

• No content changes

• No content changes

Management

• No content changes

Final to published

general rework

• Initial release

1 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

new concept of [Grants](#page-4-0)

Adaptive Applications

• Introduced policy enforcement in

• Added IAM for Platform Health

• Changed Document Status from

• Reworked chapter 7 to incorporate

• Incorporation of several bug tickets

• Reworked functional specification • Removed API specification for

**Document Title** Specification of Identity and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 900

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-4-1) 5

[3 Related documentation](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Dependencies to other modules](#page-7-0) 8

[6 Requirements traceability](#page-8-0) 9

[7 Functional specification](#page-9-0) 10

[8 API specification](#page-12-0) 13

[9 Service Interfaces](#page-13-0) 14

[A Mentioned Manifest Elements](#page-14-0) 15

[B Interfaces to other Functional Clusters](#page-15-0) 16

3 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

[7.1 Functional cluster life-cycle](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.1.1 Startup](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.1.2 Shutdown](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.2 Terms](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.3 Modeling](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4 Runtime](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . 6 [3.2 Further applicable specification](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . 6

[4.1 Known Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Assumptions](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[5.1 Protocol layer dependencies](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

<span id="page-3-0"></span>**1 Introduction and functional overview**

access management operations.

This specification describes the functionality, API and the configuration for the Identity

The Identity and Access Management offers applications a standardized interface to

4 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

and Access Management functional cluster of the AUTOSAR Adaptive Platform.

Functional clusters provide APIs and can communicate with each

decide if a requested access to resources may be granted or not.

transferring GrantDesign to a [Grant](#page-4-0) in deployment. [Grant](#page-4-0) elements may be processed into access control lists for the PDP

<span id="page-4-1"></span>**2 Acronyms and Abbreviations**

PDP Policy Decision Point PEP Policy Enforcement Point

IPC Inter-Process Communication

other.

access.

implementation.

Inter-Process Communication Inter-Process Communication...

**Abbreviation / Acronym: Description:**

**Terms: Description:**

The glossary below includes acronyms and abbreviations relevant to the Identity and Access Management module that are not included in the AUTOSAR glossary [\[1\]](#page-5-3).

<span id="page-4-4"></span>Functional Cluster The SW functionality of ARA is divided into functional clusters.

<span id="page-4-3"></span>Policy Decision Point A PDP defines which item (process, application, function) can

<span id="page-4-2"></span>Policy Enforcement Point A PEP is the point a policy decision is used to grant or deny the

<span id="page-4-0"></span>Grant The integrator acknowledges an Adaptive Applications intent by

5 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-5-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-5-3"></span>[1] Glossary

See chapter [3.1.](#page-5-1)

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

6 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-5-4"></span>[2] Requirements on Identity and Access Management AUTOSAR\_RS\_IdentityAndAccessManagement

<span id="page-5-2"></span>**3.2 Further applicable specification**

<span id="page-6-0"></span>**4 Constraints and assumptions**

• A detailed API will be added in a future release

• For other Functional Clusters, implementation on Policy Enforcement Points are

The integrator can configure an authentic channel between [Policy Decision](#page-4-2) [Points](#page-4-2) and [Policy Enforcement Points](#page-4-3). This could be done through the op-

7 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-6-1"></span>**4.1 Known Limitations**

<span id="page-6-2"></span>**4.2 Assumptions**

• Currently limited to ara::com

envisaged for a future release.

erating system's access rights for example.

<span id="page-7-0"></span>**5 Dependencies to other modules**

is defined in the corresponding software specification.

• Communication Management (Section 7.5 Security)

The following implementations are defined:

<span id="page-7-1"></span>**5.1 Protocol layer dependencies**

• Platform Health Management

The implementation of a [Policy Enforcement Point](#page-4-3) in a [Functional Cluster](#page-4-4)

Identity and Access Management (IAM) prevents unauthorized usage of APIs of Functional Clusters. IAM does not introduce additional dependencies from the perspective of Adaptive Applications. The implementation of IAM itself is not specified by

8 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

AUTOSAR AP. Accordingly additional dependencies are not mandatory.

[\[SWS\\_IAM\\_01002\]](#page-11-1)

The following tables reference the requirements specified in [\[2\]](#page-5-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

9 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

be able to use AUTOSAR Resources when authorized

<span id="page-8-0"></span>**6 Requirements traceability**

<span id="page-8-1"></span>**[RS\_IAM\_00010]** Adaptive applications shall only

The functional specifications provides a technical overview to elaborate the generic approach to modeling and implementing Identity and Access Management features in

The technical concept of IAM shall be discussed from a modeling and a runtime perspective. The modeling perspective shall elaborate the concept from the view of an application designer and an integrator. The runtime perspective shall outline the inte-

IAM is specified by additional requirements for a specific [Functional Cluster](#page-4-4). Methods under access control shall not be executed without IAM being active. Still the life-cycle is specific to the affected [Functional Cluster](#page-4-4). The implementation of IAM itself is not specified by AUTOSAR and thus a common life-cycle is not specifi-

Dependencies to interfaces and objects involved in the IAM implementation have to be fulfilled, i.e. processes and databases have to be available to PEP and PDP. Those

Dependencies to interfaces and objects involved in the IAM implementation have to be fulfilled, i.e. processes and databases have to be available to PEP and PDP. Those

Before discussing concept of Identity and Access Management the employed terminol-

10 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

• **Intent -** An Intent is a property of an Adaptive Application. Access to an AUTOSAR resource (e.g. ServiceInterface and its members Method, Event and Field) is granted only if a requesting Adaptive Application possesses all acknowledged intents that are mandatory for that specific resource. Intents are assigned to Adaptive Applications within their Application Manifest by

gration of the concept into the Adaptive Platform functional clusters.

<span id="page-9-0"></span>**7 Functional specification**

<span id="page-9-1"></span>**7.1 Functional cluster life-cycle**

services should be available early.

services should be shutdown last.

the Adaptive Platform.

able.

<span id="page-9-2"></span>**7.1.1 Startup**

<span id="page-9-3"></span>**7.1.2 Shutdown**

<span id="page-9-4"></span>**7.2 Terms**

ogy shall be elaborated.

means of ComSpecs (e.g. ClientComSpec) and GrantDesigns (e.g. Com-

• **Grant -** The integrator acknowledges an Adaptive Application's intent by transferring GrantDesigns to a [Grant](#page-4-0) in deployment. [Grant](#page-4-0) elements may be

• **Process -** A Process is the meta model's runtime instance of an Adaptive Application and represents its runtime identity. A Process may be identified during

• **Policy Enforcement Point (PEP) -** The PEP is usually implemented within a functional cluster and will query a PDP for allowance to perform an operation and

• **Policy Decision Point (PDP) -** The PDP should be implemented in a single locations (e.g. an OEM-specific application or an application provided by the stack vendor) and serve the PEP with authorization decisions. Furthermore, the PDP

The application designer shall model each interaction point of an application with the ARA API. Therefore, every functional cluster shall define PortInterfacesrepresenting its ARA API features as well as a set of sensible GrantDesigns. The GrantDesigns shall be structured such that security critical portions of the ARA API can be restricted. For example the ara::com API uses the ServiceInterface to represent its interaction points. The ServiceInterface itself consists of Method, Event and Field entities. Each of these entities may be subject to fine-grained access control restrictions. Hence, there are GrantDesigns for each of these entities.

Using a functional cluster's available meta model design elements, the application de-

• PortPrototypes referencing a functional cluster's PortInterfaces to ex-

• GrantDesigns to request access to specific elements within a functional clus-

The integrator shall accept each requested access by creating an explicit [Grant](#page-4-0) entity in the deployment model. The [Grant](#page-4-0) shall reference the application designer's GrantDesign, a Process, and the functional cluster's respective deployment model entities (e.g. SomeipServiceInterfaceDeployment). If an integrator does not accept a requested access, a valid model cannot be created and therefore the integrator and the application designer shall reconsider requesting the access or granting the

11 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

processed into access control lists for the PDP implementation.

runtime by an uniquely assigned identifier (e.g. a Unix user).

FieldGrantDesign).

<span id="page-10-0"></span>**7.3 Modeling**

will block the operation if necessary.

manages the authorization database(s).

signer shall create a model consisting of:

press the need for using an ARA API

ter's PortInterface or to the PortInterface itself

access. This prevents using the IAM concept to achieve variant modeling.

Using the functional cluster's available meta model deployment elements, the integrator

• The functional cluster's [Grants](#page-4-0) linking the runtime instance to the protected as-

Given the deployment model the IAM-related entities can be transformed into a Processed Manifest for deployment to an ECU or for an integration into a software update

There are several approaches to implementing the proposed Identity and Access Management concept. An exemplary approach will be outlined to provide a better under-

<span id="page-11-1"></span>**[SWS\_IAM\_01002]**{DRAFT} **Identification of an application** dAn application's run-

One mechanism for identifying a runtime instance of an application is to run the process as a distinct operating system user (e.g. Unix users). Given that example, Execution Management shall start application processes as distinct operating system users. Operating systems provide functionality to query peer credentials on an IPC channel (e.g. getpeereid() with Unix domain sockets). The Adaptive Platform implementation's IPC mechanism can encapsulate this functionality and transfer the information to the Policy Enforcement Point. The Policy Enforcement Point shall translate the actual runtime identity (i.e. the Unix user ID) to the model's representation (i.e. the Process). The Policy Decision Point shall use the reference to the model's runtime instance and

12 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

time instance shall be identifiable by the local PEP.c*[\(RS\\_IAM\\_00010\)](#page-8-1)*

shall create a model consisting of:

set

<span id="page-11-0"></span>**7.4 Runtime**

package.

standing.

• The application's runtime instances (Process)

• The functional cluster's deployment model

the referencing Grants to allow or deny access.

13 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-12-0"></span>**8 API specification**

No API specified for IAM.

14 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-13-0"></span>**9 Service Interfaces**

No interfaces specified.

<span id="page-14-0"></span>**A Mentioned Manifest Elements**

15 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

No content.

<span id="page-15-0"></span>**B Interfaces to other Functional Clusters**

16 of 16 Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

No content.