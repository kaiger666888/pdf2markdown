Access Management

• No content changes

Final to published

general rework

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

• Initial release

new concept of Grants

• Changed Document Status from

• Reworked chapter 7 to incorporate

• Incorporation of several bug tickets

• Reworked functional specification • Removed API specification for

<span id="page-0-0"></span>**Document Title** Specification of Identity and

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

1 of 9

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 900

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

2 of 9

writing from the publisher.

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-3-1) 4

[3 Related documentation](#page-3-2) 4

[4 Constraints and assumptions](#page-4-0) 5

[5 Dependencies to other modules](#page-4-3) 5

[6 Requirements Tracing](#page-4-4) 5

[7 Functional specification](#page-5-0) 6

[A Not applicable requirements](#page-8-0) 9

[B History of Specification Items](#page-8-1) 9

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

[R19-03.](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [B.1.1 Added Traceables in R19-11](#page-8-3) . . . . . . . . . . . . . . . . . . 9 [B.1.2 Changed Traceables in R19-11](#page-8-4) . . . . . . . . . . . . . . . . . 9 [B.1.3 Deleted Traceables in R19-11](#page-8-5) . . . . . . . . . . . . . . . . . 9

[B.1 Specification Item History of this document compared to AUTOSAR](#page-8-2)

[7.1 Terms](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [7.2 Modeling](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [7.3 Runtime](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Known Limitations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Assumptions](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-3-3) . . . . . . . . . . . . 4 [3.2 Related standards and norms](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . 4 [3.3 Related specification](#page-3-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

3 of 9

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

4 of 9

This specification describes the functionality, API and the configuration for the Identity

The Identity and Access Management offers applications a standardized interface to

The glossary below includes acronyms and abbreviations relevant to the Identity and Access Management module that are not included in the AUTOSAR glossary [\[1\]](#page-3-6).

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

and Access Management functional cluster of the AUTOSAR Adaptive Platform.

<span id="page-4-0"></span>**4 Constraints and assumptions**

envisaged for the next release (R19-11).

<span id="page-4-3"></span>**5 Dependencies to other modules**

is defined in the corresponding software specification.

• Communication Management (Section 7.5 Security)

ment this means that this requirement is not fulfilled by this document.

shall happen within Adaptive Platform Foundation

PEP interfaces by Applications

**Requirement Description Satisfied by**

shall be prevented.

<span id="page-4-5"></span>**[RS\_IAM\_00002]** Enforcement of access control

**[RS\_IAM\_00004]** Circumvention of AUTOSAR

5 of 9

erating system's access rights for example.

The following implementations are defined:

<span id="page-4-4"></span>**6 Requirements Tracing**

• A detailed API will be added probably in Release R19-11.

• For other Functional Clusters, implementation on Policy Enforcement Points are

The integrator can configure an authentic channel between Policy Decision Points and Policy Enforcement Points. This could be done through the op-

The implementation of a Policy Enforcement Point in a Functional Cluster

The following tables reference the requirements specified in [\[2\]](#page-3-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_IAM\\_01001\]](#page-7-1) [\[SWS\\_IAM\\_02009\]](#page-0-0)

[\[SWS\\_IAM\\_02010\]](#page-0-0)

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-4-1"></span>**4.1 Known Limitations**

<span id="page-4-2"></span>**4.2 Assumptions**

• Currently limited to ara::com

[\[SWS\\_IAM\\_02000\]](#page-0-0)

[\[SWS\\_IAM\\_02004\]](#page-0-0)

[\[SWS\\_IAM\\_02003\]](#page-0-0)

[\[SWS\\_IAM\\_02015\]](#page-0-0)

[\[SWS\\_IAM\\_02013\]](#page-0-0)

[\[SWS\\_IAM\\_02001\]](#page-0-0) [\[SWS\\_IAM\\_02005\]](#page-0-0) [\[SWS\\_IAM\\_02006\]](#page-0-0) [\[SWS\\_IAM\\_02007\]](#page-0-0) [\[SWS\\_IAM\\_02008\]](#page-0-0) [\[SWS\\_IAM\\_02011\]](#page-0-0)

[\[SWS\\_IAM\\_01002\]](#page-7-2) [\[SWS\\_IAM\\_02001\]](#page-0-0)

[\[SWS\\_IAM\\_02003\]](#page-0-0) [\[SWS\\_IAM\\_02005\]](#page-0-0) [\[SWS\\_IAM\\_02006\]](#page-0-0) [\[SWS\\_IAM\\_02007\]](#page-0-0) [\[SWS\\_IAM\\_02008\]](#page-0-0) [\[SWS\\_IAM\\_02011\]](#page-0-0) [\[SWS\\_IAM\\_02012\]](#page-0-0) [\[SWS\\_IAM\\_02013\]](#page-0-0) [\[SWS\\_IAM\\_02014\]](#page-0-0) [\[SWS\\_IAM\\_02015\]](#page-0-0)

[\[SWS\\_IAM\\_02013\]](#page-0-0) [\[SWS\\_IAM\\_02014\]](#page-0-0)

**Requirement Description Satisfied by**

permissions of other

applications

not available

**[RS\_IAM\_00008]** Access shall be denied by the

**[RS\_IAM\_00009]** An Adaptive Application

decisions

<span id="page-5-2"></span>**[RS\_IAM\_00010]** Adaptive applications shall only

**[RS\_IAM\_00011]** Policies shall be enforced by the

**[RS\_IAM\_00014]** Unique Adaptive

<span id="page-5-0"></span>**7 Functional specification**

the Adaptive Platform.

<span id="page-5-1"></span>**7.1 Terms**

6 of 9

ogy shall be elaborated.

Foundation

Application ID

Foundation shall enforce that only Applications that are configured accordingly are able to gain information about the

PEP if the corresponding PDP is

may provide access control

be able to use AUTOSAR Resources when authorized

local Adaptive Platform

**[RS\_IAM\_00015]** No description [\[SWS\\_IAM\\_02013\]](#page-0-0)

gration of the concept into the Adaptive Platform functional clusters.

**[RS\_IAM\_00012]** No description [\[SWS\\_IAM\\_02011\]](#page-0-0) [\[SWS\\_IAM\\_02012\]](#page-0-0)

The functional specifications provides a technical overview to elaborate the generic approach to modeling and implementing Identity and Access Management features in

The technical concept of IAM shall be discussed from a modeling and a runtime perspective. The modeling perspective shall elaborate the concept from the view of an application designer and an integrator. The runtime perspective shall outline the inte-

Before discussing concept of Identity and Access Management the employed terminol-

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

• **Capability -** A capability is a property of an Adaptive Application. Access to an AUTOSAR resource (e.g. ServiceInterface and its members Method, Event and Field) is granted only if a requesting Adaptive Application pos-

**[RS\_IAM\_00005]** Adaptive Platform

sesses all Capabilities that are mandatory for that specific resource. Capabilities are assigned to Adaptive Applications within their Application Manifest by means of ComSpecs (e.g. ClientComSpec) and GrantDesigns (e.g. ComField-

• **Grant -** The integrator acknowledges an Adaptive Application's capabilities by transferring GrantDesigns to a Grant in deployment. Grant elements may be

• **Process -** A Process is the meta model's runtime instance of an Adaptive Application and represents its runtime identity. A Process may be identified during

• **Policy Enforcement Point (PEP) -** The PEP is usually implemented within a functional cluster and will query a PDP for allowance to perform an operation and

• **Policy Decision Point (PDP) -** The PDP should be implemented in a single locations (e.g. an OEM-specific application or an application provided by the stack vendor) and serve the PEP with authorization decisions. Furthermore, the PDP

The application designer shall model each interaction point of an application with the ARA API. Therefore, every functional cluster shall define PortInterfacesrepresenting its ARA API features as well as a set of sensible GrantDesigns. The GrantDesigns shall be structured such that security critical portions of the ARA API can be restricted. For example the ara::com API uses the ServiceInterface to represent its interaction points. The ServiceInterface itself consists of Method, Event and Field entities. Each of these entities may be subject to fine-grained access control restrictions. Hence, there are GrantDesigns for each of these entities.

Using a functional cluster's available meta model design elements, the application de-

• PortPrototypes referencing a functional cluster's PortInterfaces to ex-

• GrantDesigns to request access to specific elements within a functional clus-

The integrator shall accept each requested access by creating an explicit Grant entity in the deployment model. The Grant shall reference the application designer's GrantDesign, a Process, and the functional cluster's respective deployment model entities (e.g. SomeipServiceInterfaceDeployment). If an integrator does not accept a requested access, a valid model cannot be created and therefore the integra-

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

processed into access control lists for the PDP implementation.

runtime by an uniquely assigned identifier (e.g. a Unix user).

will block the operation if necessary.

manages the authorization database(s).

signer shall create a model consisting of:

press the need for using an ARA API

ter's PortInterface or to the PortInterface itself

GrantDesign).

• **-**

<span id="page-6-0"></span>**7.2 Modeling**

7 of 9

tor and the application designer shall reconsider requesting the access or granting the

Using the functional cluster's available meta model deployment elements, the integrator

• The functional cluster's Grants linking the runtime instance to the protected as-

Given the deployment model the IAM-related entities can be transformed into a Processed Manifest for deployment to an ECU or for an integration into a software update

There are several approaches to implementing the proposed Identity and Access Management concept. An exemplary approach will be outlined to provide a better under-

**[SWS\_IAM\_01001]**{DRAFT} **The Application and the Functional Cluster shall be isolated from each other.** dThe concept requires applications and PEPs to be sepa-

The PEP may be part of the functional cluster's implementation or the operating system. One mechanism for separating applications from PEPs is hosting the code of the application and the functional cluster including the PEP in different processes. Given that example, the Adaptive Platform's ARA API implementation shall therefore imple-

**[SWS\_IAM\_01002]**{DRAFT} **Identification of an application** dAn application's run-

One mechanism for identifying a runtime instance of an application is to run the process as a distinct operating system user (e.g. Unix users). Given that example, Execution Management shall start application processes as distinct operating system users. Operating systems provide functionality to query peer credentials on an IPC channel (e.g. getpeereid() with Unix domain sockets). The Adaptive Platform implementation's IPC mechanism can encapsulate this functionality and transfer the information to the Policy Enforcement Point. The Policy Enforcement Point shall translate the actual runtime identity (i.e. the Unix user ID) to the model's representation (i.e. the Process). The Policy Decision Point shall use the reference to the model's runtime instance and

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-7-2"></span>ment an IPC from the application's process to the functional cluster's process.

rated by some operating system mechanism.c*[\(RS\\_IAM\\_00002\)](#page-4-5)*

time instance shall be identifiable by the PEP.c*[\(RS\\_IAM\\_00010\)](#page-5-2)*

the referencing Grants to allow or deny access.

access. This prevents using the IAM concept to achieve variant modeling.

• The application's runtime instances (Process)

• The functional cluster's deployment model

shall create a model consisting of:

set

<span id="page-7-0"></span>**7.3 Runtime**

package.

<span id="page-7-1"></span>standing.

8 of 9

<span id="page-8-0"></span>**A Not applicable requirements**

<span id="page-8-1"></span>**B History of Specification Items**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-8-2"></span>**B.1 Specification Item History of this document compared to**

[\[SWS\\_IAM\\_01001\]](#page-7-1) The Application and the Functional Cluster shall be isolated from each other. **Table B.1: Changed Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 900: AUTOSAR\_SWS\_IdentityAndAccessManagement

All mentioned requirements are applicable.

appear as hyperlinks in the document.

**AUTOSAR R19-03.**

<span id="page-8-3"></span>**B.1.1 Added Traceables in R19-11**

<span id="page-8-4"></span>**B.1.2 Changed Traceables in R19-11**

<span id="page-8-5"></span>**B.1.3 Deleted Traceables in R19-11**

**Number Heading**

none

none

9 of 9