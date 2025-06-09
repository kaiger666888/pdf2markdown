Cluster Connection module

• No content changes

are set to valid

communication

• Intitial release

• Requirements of R20-11 functionality

• fixed the terminology by rephrasing Applicative Software Cluster to Application Software Cluster

• Support of Signal and SOME/IP based

• Support of Diagnostic Services

**Document Title** Requirements on Software

**Document Change History**

1 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 973

module

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

module

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-22-0) 23

[6 References](#page-23-0) 24

[A Change history of AUTOSAR traceable items](#page-24-0) 25

[lease R21-11](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[lease R22-11](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [A.2.1 Added Specification Items in R22-11](#page-24-3) . . . . . . . . . . . . . . . 25 [A.2.2 Changed Specification Items in R22-11](#page-24-4) . . . . . . . . . . . . . 25 [A.2.3 Deleted Specification Items in R22-11](#page-24-5) . . . . . . . . . . . . . . 25 [A.2.4 Added Constraints in R22-11](#page-24-6) . . . . . . . . . . . . . . . . . . . 25 [A.2.5 Changed Constraints in R22-11](#page-24-7) . . . . . . . . . . . . . . . . . 25 [A.2.6 Deleted Constraints in R22-11](#page-24-8) . . . . . . . . . . . . . . . . . . 25

[lease R23-11](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.3.1 Added Requirements in R23-11](#page-25-1) . . . . . . . . . . . . . . . . . 26 [A.3.2 Changed Requirements in R23-11](#page-25-2) . . . . . . . . . . . . . . . . 26 [A.3.3 Deleted Requirements in R23-11](#page-25-3) . . . . . . . . . . . . . . . . . 26

[lease R24-11](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.4.1 Added Requirements in R24-11](#page-25-5) . . . . . . . . . . . . . . . . . 26 [A.4.2 Changed Requirements in R24-11](#page-25-6) . . . . . . . . . . . . . . . . 26 [A.4.3 Deleted Requirements in R24-11](#page-25-7) . . . . . . . . . . . . . . . . . 26

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-24-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-24-2)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-25-0)

[A.4 Traceable item history of this document according to AUTOSAR Re-](#page-25-4)

3 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Requirements on Binary Manifest](#page-7-3) . . . . . . . . . . . . . . . . 8 [4.2.2 Requirements on Cross Software Cluster Communication](#page-12-0) . . . 13 [4.2.3 Requirements on Proxy Modules](#page-15-0) . . . . . . . . . . . . . . . . . 16 [4.2.4 Requirements on workflow integration](#page-21-0) . . . . . . . . . . . . . . 22 [4.3 Non-Functional Requirements \(Qualities\)](#page-21-1) . . . . . . . . . . . . . . . . . . 22

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

module

The goal of AUTOSAR and of this document is to define the requirements on the soft-

4 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

<span id="page-3-0"></span>**1 Scope of Document**

ware clusters connection in the Classic Platform.

module

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

As described in section [4.1](#page-7-1) the Software Cluster Connection has several logical sub-

5 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

units which is expressed by the different nouns in the requirements.

<span id="page-4-1"></span>**2.1 Document Conventions**

<span id="page-4-2"></span>**2.2 Requirements Guidelines**

• Cross Cluster Communication

**–** High Proxy Module

**–** Low Proxy Module

([\[1\]](#page-23-1)).

Traceability ([\[1\]](#page-23-1)).

• Binary Manifest

• Proxy Module

module

Interfaces, instantiated in PortPrototypes which are connected to each other; or the sum of all accesses from BswModuleEntitys to interface elements in a BswModuleDescrip-

This binary executable code and data will not be modified again

relevant to deploy software on a machine. The full definition is

Cluster's Binary Object providing the meta information of a resources and information - so called handles - to access such a

ponents only selected BSW modules (e.g. a Service module,

and especially the micro controller dependent lower layer BSW

sources of other [Software Clusters](#page-5-1) for bug fixing purpose.

[Software Cluster](#page-5-2). A Proxy module itself is split into High Proxy Module and Low Proxy Module. The High Proxy Module provides dedicated interfaces for modules in higher layers or same layer and the functionality to connect them via the Binary Manifest to the Low Proxy Module in the [Host Software](#page-5-3)

implementation which is not provided by the RTE Generator but from an additional source (e.g. a Plug-In Generator or a manually

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

SwCluC Software Cluster Connection

**Abbreviation / Acronym: Description:**

**Terms: Description:**

binary-identical Bit for Bit identical

The glossary below includes acronyms and abbreviations relevant to Requirements on Software Cluster Connection that are not included in the AUTOSAR Glossary [\[2\]](#page-23-2).

**Table 3.1: Acronyms and Abbreviations**

<span id="page-5-5"></span>Communication Graph The sum of all AbstractAccessPoints to elements of Port-

tions connected to each other.

before programming it on the target ECU.

<span id="page-5-6"></span>Binary Object A set of files which contains the binary executable code and data.

<span id="page-5-1"></span>Software Cluster A [Software Cluster](#page-5-1) groups all AUTOSAR artifacts that are

<span id="page-5-8"></span>Binary Manifest The Binary Manifest is the well-defined interface of the Software

<span id="page-5-2"></span>Application Software Cluster The [Software Cluster](#page-5-1) which contains mainly software com-

<span id="page-5-3"></span>Host Software Cluster The [Software Cluster](#page-5-1) which contains major part of the BSW

Modules, e.g. OS and MCAL. Substitution Software Cluster A [Software Cluster](#page-5-1) which can override the provided re-

<span id="page-5-7"></span>Proxy Module A Proxy Module substitutes a BSW module in an [Application](#page-5-2)

High Proxy Module A part of the Proxy Module residing in the [Application Soft-](#page-5-2)

Low Proxy Module The part of the Proxy Module residing in the [Host Software](#page-5-3)

<span id="page-5-4"></span>RTE Implementation Plug-In A [RTE Implementation Plug-In](#page-5-4) is a part of the overall RTE

implemented source code).

6 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

given in document [\[2\]](#page-23-2)

transformers, e.t.c.)

resource.

[Cluster](#page-5-3).

[Cluster](#page-5-3).

[ware Cluster](#page-5-2).

module

A [Local Software Cluster Communication Plug-In](#page-6-0) is an [RTE Implementation Plug-In](#page-5-4) which handles the communication locally inside a [Software Cluster](#page-5-1). This includes the Transformer handling if a DataMapping exist for the accord-

A [Cross Software Cluster Communication Plug-In](#page-6-1) is an [RTE Implementation Plug-In](#page-5-4) which handles the communication towards other [Software Cluster](#page-5-1). This includes the Transformer handling if intra ECU transformation is config-

ing [Communication Graph](#page-5-5)

**Table 3.2: Terms**

7 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

ured.

**Terms: Description:**

<span id="page-6-0"></span>Local Software Cluster Commu-

<span id="page-6-1"></span>Cross Software Cluster Commu-

nication Plug-In

nication Plug-In

module

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

Connection provides the ability to

[Proxy Module](#page-5-7)s.

*Rationale:* – *Dependencies:* –

*Supporting Material:*

c

<span id="page-7-2"></span>**4.2 Functional Requirements**

–

<span id="page-7-3"></span>**4.2.1 Requirements on Binary Manifest**

nection of software clusters on the basis of [Binary Objects](#page-5-6).

<span id="page-7-4"></span>**[SRS\_SwCluC\_00001] Easy target machine interpretation** d

Connection.

This chapter describes all requirements driving the work to define the Software Cluster

The overall software of a Classic Platform Architecture can be split into [Software](#page-5-1) [Cluster](#page-5-1)s. Each [Software Cluster](#page-5-1) is an independent Build Unit and the result of the cluster specific build processes are the [Binary Object](#page-5-6)s. The Software Cluster

• substitute not locally available BSW modules in an [Application Software](#page-5-2) [Cluster](#page-5-2), which interfaces are required for the integrated SW, by so called

• implement the VFB communication features between [Software Cluster](#page-5-1)s together with RTE with the means of an [RTE Implementation Plug-In](#page-5-4)

This section contains the requirements on the [Binary Manifest](#page-5-8) enabling the con-

*Description:* The Binary Manifest of the Software Cluster Connection shall be interpretable

*Use Case:* Connect Binary Objects after reprogramming of a single Software Cluster on

8 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

on the target machine with low resource consumption (ROM, RAM, runtime)

the target machine, which is a micro controller with limited resources.

• connect the [Binary Object](#page-5-6)s deployed on the same machine

module

<span id="page-8-2"></span>**[SRS\_SwCluC\_00014] Standardized persistence in memory** d

standardized persistence in memory.

from different vendors.

*Dependencies:* – *Use Case:* –

–

collisions.

<span id="page-8-1"></span>**[SRS\_SwCluC\_00003] Bidirectional connections** d

requester.

–

–

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:* –

c

*Dependencies:* – *Use Case:* –

c

*Description:* The Binary Manifest of the Software Cluster Connection shall have a

*Rationale:* Support utilization of Software Cluster Connector tools and implementations

<span id="page-8-0"></span>**[SRS\_SwCluC\_00002] Identification of intended connections by unique IDs** d

*Description:* The Binary Manifest of the Software Cluster Connection shall support the

identification of to be connected provided and required resources by unique IDs

Binary Manifest shall be very compact (UUIDs are too memory consuming) Short hashes are not sufficiently deterministic to avoid unintended number

The Binary Manifest of the Software Cluster Connection shall support bidirectional exchange of handles between a resource provider and resource

9 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

The interfacing between a user of a BSW Service in one Software Cluster and the BSW Service module in another Software Cluster requires on the one hand the knowledge about interface IDs of the BSW module by the service user and on the other hand the service user has to provide the information about callback functions towards the Software Cluster of the BSW Module.

module

The Binary Manifest of the Software Cluster Connection shall support following connection multiplicities: A resource is provided and can be required by at most one SWCL A resource is provided and can be required by n (n=>1) Software

The interfacing between a user of a BSW Service in one Software Cluster and the BSW Service module in another Software Cluster requires on the one hand the knowledge about interface IDs of the BSW module by the service user and on the other hand the service user has to provide the information about callback functions towards the Software Cluster of the BSW Module.

Resource is provided by a substitute instead of the original Resource Provider

Allows patching of signals without updating the originally providing Software Cluster by just by adding a Software Cluster providing sane value or calculating a replacement value and rerouting those signals (i.e. data elements on ports)

The Binary Manifest of the Software Cluster Connection shall provide a well-defined C Interface towards other sub-units of the Software Cluster

• Get handles of resources from the Binary Manifest

• Provide an indexed access for a group of handles

• Get information weather and which SWCL is connected

• Get informative fields of resources from the Binary Manifest

10 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

propagated into the other functional sub-units of the Software Cluster Connection. Modular design of the Software Cluster Connection. 5

Connection and Complex Drivers in the Software Cluster. The C-Interface shall

The inner structure of the Binary Manifest is driven by the connection use case and may change for different target machines. Such dependencies shall not be

Clusters. In this case the resource can serve for multiple requesters.

<span id="page-9-0"></span>**[SRS\_SwCluC\_00004] Connection multiplicity** d

<span id="page-9-1"></span>**[SRS\_SwCluC\_00005] Substitute Resource Providers** d

support following features:

*Description:* The Binary Manifest of the Software Cluster Connection shall support that a

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:* –

*Rationale:* – *Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

c

–

–

<span id="page-9-2"></span>**[SRS\_SwCluC\_00006] C API** d

module

4

The Binary Manifest of the Software Cluster Connection shall provide a standardized configuration towards other sub-units of the Software Cluster

Create a project specific Complex Driver which is Software Cluster aware and

Connection and Complex Drivers in the Software Cluster.

Modular design of the Software Cluster Connection.

*Use Case:* Create a project specific Complex Driver which is Software Cluster aware.

<span id="page-10-1"></span>**[SRS\_SwCluC\_00008] Retrieve connection status and connected Software Clus-**

Disabling scheduling of a specific Software Cluster.

handles shall substitute the missing interface partner. 5

11 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

The Binary Manifest of the Software Cluster Connection shall support to retrieve whether an interface is connected to a software cluster and to which

RTE shall return unconnected information in case a required port stays unconnected. Disabling scheduling of a specific Software Cluster. RTE shall return unconnected information in case a required port stays unconnected.

The Binary Manifest of the Software Cluster Connection shall support that required and provided resources stay unconnected. In this case default

requires entries in the Binary Manifest.

Software Cluster it is connected.

<span id="page-10-2"></span>**[SRS\_SwCluC\_00009] Support missing interface partners** d

*Use Case:* Create a project specific Complex Driver which is Software Cluster aware.

*Dependencies:* –

–

–

–

<span id="page-10-0"></span>**[SRS\_SwCluC\_00007] Standardized configuration** d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

c

*Rationale:* – *Dependencies:* –

c

**ter** d

*Dependencies:* –

c

module

4

Support Software Clusters with a super-set of interfaces.

<span id="page-11-0"></span>**[SRS\_SwCluC\_00010] Static safeguard of Software Cluster connections** d

Such information can be hash values or readable values.

<span id="page-11-1"></span>**[SRS\_SwCluC\_00011] Separation of immutable memory and memory modifiable**

*Rationale:* Limit the impact of the Binary Software Cluster connections to a limited and

12 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

The Binary Manifest of the Software Cluster Connection shall strictly separate immutable memory which only needs to be read and memory which needs to

if the fundamental properties are equal.

be modified during the connection phase.

well-defined memory area.

*Use Case:* Ensure that only compatible interfaces are connected.

Support independent development and stepwise integration of Software

The Binary Manifest of the Software Cluster Connection shall support to safeguard the connections between Software Clusters. This means the Binary Manifest shall enable the storage of information which can be used to ensure that only required and provided resources of Software Clusters are connected,

Support stepwise introduction of new interfaces.

*Rationale:* – *Dependencies:* –

Clusters.

–

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

c

*Rationale:* – *Dependencies:* –

**at the connection phase** d

–

c

module

The Binary Manifest of the Software Cluster Connection shall support the direct linkage between the inner tables of the Binary Manifest and the implementation of the resource provider and requesters. This is a bidirectional dependency since the using code of the Binary Manifest expects to get some handles (pointers, ID values) from the Binary Manifest and the initialization of the Binary Manifest tables requires some static initializes from the manifest using code

(functions declarations, variable declarations, symbols)

a high amount of connections is expected.

<span id="page-12-2"></span>**[SRS\_SwCluC\_00013] Initialization with C-compiler and linker means** d

*Rationale:* Support standard build tools for Binary Manifest implementation.

<span id="page-12-0"></span>**4.2.2 Requirements on Cross Software Cluster Communication**

[Cluster Communication Plug-In](#page-6-1)

nication enabling the VFB communication between Software Clusters.

<span id="page-12-3"></span>**[SRS\_SwCluC\_00100] Cross Software Cluster Communication Plug-Ins** d

*Rationale:* The cross cluster communication is implemented by another vendor than the

5

13 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

*Description:* The Binary Manifest of the Software Cluster Connection shall support the

initialization of its immutable tables by the C-compiler and linker.

This section contains the requirements on the Cross Software Cluster Commu-

The Cross Software Cluster Communication of the Software Cluster

Connection shall implement the APIs and functionality of a [Cross Software](#page-6-1)

*Rationale:* Keep interfacing between Software Clusters lean. Especially for data interfaces

<span id="page-12-1"></span>**[SRS\_SwCluC\_00012] direct linkage** d

–

–

RTE

*Description:*

*Supporting Material:*

c

c

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Dependencies:* – *Use Case:* – module

4

Connection shall support '1:n' sender-receiver communication.

Connection shall support 'n:1' sender-receiver communication.

strictly decouple the call contexts between clients and servers.

14 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

require to support single-client-multiple-server ('1:n') communication. One Software Cluster shall not depend on the implementation and

The Cross Software Cluster Communication of the Software Cluster Connection shall support multiple-client-single-server ('n:1') client-server communication. Individual clients are independent - there is no coordination of requests between clients. In addition, the Cross Software Cluster Communication shall

VFB requires support multiple-clients-one-server ('n:1') but explicitly does not

*Rationale:* VFB Specification requires support for multiple-sender-single-receiver ('n:1')

*Rationale:* VFB Specification requires support for single-sender-multiple-receiver ('1:n')

<span id="page-13-0"></span>**[SRS\_SwCluC\_00101] '1:n' Sender-receiver communication** d

<span id="page-13-1"></span>**[SRS\_SwCluC\_00102] 'n:1' Sender-receiver communication** d

<span id="page-13-2"></span>**[SRS\_SwCluC\_00103] 'n:1' Client-server communication** d

configuration of another Software Cluster.

*Description:* The Cross Software Cluster Communication of the Software Cluster

*Description:* The Cross Software Cluster Communication of the Software Cluster

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c

c

c

–

–

–

–

module

<span id="page-14-0"></span>**[SRS\_SwCluC\_00104] '1:n' Mode Switch Communication** d

<span id="page-14-1"></span>**[SRS\_SwCluC\_00105] '1:n' External Trigger communication** d

<span id="page-14-2"></span>**[SRS\_SwCluC\_00106] '1:n' Parameter Communication** d

*Use Case:* Share calibration parameters between Software Clusters

<span id="page-14-3"></span>**[SRS\_SwCluC\_00107] Support unspecific preemption scenarios** d

users ('1:n')

–

users ('1:n')

–

–

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

*Dependencies:* – *Use Case:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

c

*Description:* The Cross Software Cluster Communication of the Software Cluster

Connection shall support '1:n' Mode Switch Communication.

The Cross Software Cluster Communication of the Software Cluster

*Rationale:* Sporadic and non timing based periodic activation of Runnable Entities in

*Description:* The Cross Software Cluster Communication of the Software Cluster

Connection shall support '1:n' Parameter Communication. *Rationale:* VFB Specification requires support for single mode managers multiple mode

different Software Components in different Software Clusters.

Connection shall support the communication of External Trigger events from one trigger source to multiple trigger sinks ('1:n') in different software clusters.

The Cross Software Cluster Communication of the Software Cluster Connection

shall ensure data consistency for any communication between software clusters. Furthermore, the implementation has to work for all preemption scenarios, since the execution order is only known after the connection phase.

5

15 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

*Rationale:* VFB Specification requires support for single mode managers multiple mode

module

4

<span id="page-15-1"></span>**[SRS\_SwCluC\_00108] Prevent from writing directly to memory of other Software**

Connection shall prevent from writing directly to memory of other SWCLs.

Strict usage of pull patterns or implementation of memory access via Host.

*Description:* The Cross Software Cluster Communication of the Software Cluster

memory of other software clusters.

*Rationale:* The implementation of a software cluster shall not assume any writability of

This section contains the requirements on the [Proxy Modules](#page-5-7) enabling the substitution of BSW modules in Application Software Clusters and the connection to the real

<span id="page-15-2"></span>**[SRS\_SwCluC\_00201] Standardized AUTOSAR Interfaces for software compo-**

16 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

*Use Case:* Provide Standardized AUTOSAR Interfaces for software components

The High Proxy Module of the Software Cluster Connection shall implement the

Standardized AUTOSAR Interfaces of the according AUTOSAR Service

*Rationale:* The preemption scenario on communication graphs is only known after the

connection of software clusters.

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

<span id="page-15-0"></span>**4.2.3 Requirements on Proxy Modules**

BSW module in the Host Software Cluster.

–

substituted by the proxy.

*Supporting Material:*

**Clusters** d

*Supporting Material:*

c

**nents** d

*Description:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:*

c

module

<span id="page-16-1"></span>**[SRS\_SwCluC\_00202] Standardized Interfaces for local BSW modules** d

*Use Case:* Provide Standardized Interfaces for a subset of local BSW modules in a

Software Cluster Connection commonly.

software cluster

–

<span id="page-16-0"></span>**[SRS\_SwCluC\_00203] Id abstraction** d

–

CDD

–

The High Proxy Module of the Software Cluster Connection shall implement the Standardized Interfaces of the BSW module substituted by the proxy which are relevant for modules in higher layers or same layer. Interfaces for initialization and de-initialization are excluded since those can be implemented for the

The Proxy Module functionality of the Software Cluster Connection shall support that the Ids - identifying a specific channel - passed to the BSW module of Host Software Cluster can change without reconfiguration or rebuild

The Proxy Module functionality of the Software Cluster Connection shall support the deactivation of specific Proxy Modules. This means in case of deactivation neither the static code nor any code generation, model generation,

of the Application Software Cluster using the specific channel.

*Rationale:* Ids configured in BSW modules can change arbitrarily from one integration to another since those values needs to be continuous.

*Use Case:* Independent development and integration of Software Clusters

<span id="page-16-2"></span>**[SRS\_SwCluC\_00204] Modular Software Cluster Connection** d

or validation for this specific Proxy Module is active.

*Use Case:* Deactivate specific Proxy Modules in order to substitute it by a platform specific

17 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:*

c

c

*Rationale:* – *Dependencies:*

module

<span id="page-17-2"></span>**[SRS\_SwCluC\_00205] Safeguarding connections between Software Clusters** d

the Binary Manifest.

[\[SRS\\_SwCluC\\_00010\]](#page-11-0)

API for single block requests

[\[SRS\\_SwCluC\\_00010\]](#page-11-0)

*Use Case:* LdCom usage by Application Software Cluster

[\[SRS\\_SwCluC\\_00010\]](#page-11-0)

*Rationale:* Ensure that only compatible interfaces are connected.

*Use Case:* Independent development and integration of Software Clusters

<span id="page-17-0"></span>**[SRS\_SwCluC\_00206] NV blocks in Application Software Cluster** d

*Use Case:* Non volatile memory usage by Application Software Cluster

<span id="page-17-1"></span>**[SRS\_SwCluC\_00207] LdCom Invocation from Application Software Cluster**

The Proxy Module of the Software Cluster Connection shall enable the invocation of the LdCom from the Application Software Cluster including the

usage of the related Callback APIs for transmission and reception

18 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

The Proxy Module of the Software Cluster Connection shall safeguard the individual connections between High Proxy Module(s) and Low Proxy Module by aggregation of the essential functional properties in the static safeguard of

The Proxy Module of the Software Cluster Connection shall enable the usage of NV blocks in Application Software Cluster including the usage of the related

*Description:*

*Dependencies:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Status:* DRAFT

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:*

*Rationale:* – *Dependencies:*

c

c

d

c

module

<span id="page-18-0"></span>**[SRS\_SwCluC\_00208] Dcm contribution by Application Software Cluster**

diagnostic communication w.r.t following services:

• 0x22 ReadDataByIdentifier • 0x23 ReadMemoryByAddress

• 0x2E WriteDataByIdentifier

• 0x34 RequestDownload • 0x35 RequestUpload • 0x36 TransferData

• 0x37 RequestTransferExit • 0x38 RequestFileTransfer

[\[SRS\\_SwCluC\\_00010\]](#page-11-0)

Application Software

[\[SRS\\_SwCluC\\_00010\]](#page-11-0)

• 0x3D WriteMemoryByAddress

*Rationale:* Execution of diagnostic services require interaction with Application Software

<span id="page-18-1"></span>**[SRS\_SwCluC\_00209] Diagnostic Monitors in Application Software Cluster**

*Description:* The Proxy Module of the Software Cluster Connection shall enable the

*Rationale:* Diagnostic Monitors are closely coupled to the regular functionality of

19 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

implementation of Diagnostic Monitors in Application Software Cluster.

• 0x24 ReadScalingDataByIdentifier • 0x2A ReadDataByPeriodicIdentifier • 0x2C DynamicallyDefineDataIdentifier

• 0x2F InputOutputControlByIdentifier

• 0x31 RoutineControl Supported

The Proxy Module of the Software Cluster Connection shall enable the

implementation of diagnostic capabilities in Application Software Cluster for the

*Status:* DRAFT

*Description:*

*Dependencies: Use Case:* –

*Status:* DRAFT

*Dependencies: Use Case:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

d

module

<span id="page-19-1"></span>**[SRS\_SwCluC\_00210] Usage of Function Inhibitions in Application Software**

*Description:* The Proxy Module of the Software Cluster Connection shall enable the usage of Function Inhibitions in Application Software Cluster.

*Use Case:* A Diagnostic Monitor uses Function Inhibitions to suppress subsequent faults

<span id="page-19-2"></span>**[SRS\_SwCluC\_00211] Com Invocation from Application Software Cluster**

<span id="page-19-0"></span>**[SRS\_SwCluC\_00212] Post Build connection between Software Clusters** d

*Use Case:* Connect Binary Objects of Software Clusters after their independent

with a consistent and matching configuration on both sides.

20 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

The Proxy Module of the Software Cluster Connection shall enable the invocation of the Com from the Application Software Cluster including the

The Binary Manifest of the Software Cluster Connection shall support Post Build connections between Software Clusters which only connects interfaces

usage of the related Callback APIs for transmission and reception

[\[SRS\\_SwCluC\\_00010\]](#page-11-0)

*Use Case:* Com usage by Application Software Cluster

[\[SRS\\_SwCluC\\_00010\]](#page-11-0)

development and build.

–

**Cluster**

d

c

d

c

*Status:* DRAFT

*Rationale:* – *Dependencies:*

*Supporting Material:*

*Status:* DRAFT

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:*

*Rationale:* – *Dependencies:*

module

<span id="page-20-0"></span>**[SRS\_SwCluC\_00213] Support unconnected interfaces from other Software**

eligible error code shall be returned.

system design for certain configurations.

manufactured ECUs shall be possible.

<span id="page-20-1"></span>**[SRS\_SwCluC\_00214] Software Cluster local RTE** d

available.

–

The Software Cluster Connection shall support unconnected interfaces to other Software Clusters. The behavior of such unconnected Interfaces shall be well defined. For the related APIs input parameters shall be discarded, output parameters shall be set to an appropriate default value and if applicable an

Interface consumers can be implemented before interface providers in a distributed development. Unconnected interfaces can occur in a variant rich

A Software Cluster requires interfaces which are not yet provided by any other Software Cluster in this actual development phase. Nevertheless, software execution for test purpose shall be possible. A Software Cluster requires interfaces which are not provided by any other Software Cluster in this configured variant of the system. Nevertheless, software execution in

The Software Cluster Connection shall support the integration of a Software Cluster local RTE. For this a well-defined subset of OS APIs needs to be

*Rationale:* RTE is required to support cluster local integration of software components without side effects on other software cluster configurations.

21 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

**Clusters** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies: Use Case:* –

*Supporting Material:*

c

c

–

*Dependencies:*

module

<span id="page-21-0"></span>**4.2.4 Requirements on workflow integration**

tools.

–

*Rationale:*

*Supporting Material:*

No content.

c

*Dependencies:* –

<span id="page-21-2"></span>**[SRS\_SwCluC\_00300] A2L Generation Support** d

*Description:* The Software Cluster Connection shall support the generation of output

22 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

*Use Case:* Make default values calibratable via measurement tools.

<span id="page-21-1"></span>**4.3 Non-Functional Requirements (Qualities)**

information in order to support the later generation of a complete A2L file.

In case Software Cluster Connection is allocating the variables which shall be measurable or constants which shall be calibratable, the information about the allocated variables/constants shall be exported for further usage by subsequent

module

23 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

<span id="page-22-0"></span>**5 Requirements Tracing**

No content.

module

<span id="page-23-0"></span>**6 References**

<span id="page-23-2"></span>[2] Glossary

<span id="page-23-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

24 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

module

<span id="page-24-0"></span>**A Change history of AUTOSAR traceable items**

[\[SRS\\_SwCluC\\_00212\]](#page-19-0) [\[SRS\\_SwCluC\\_00213\]](#page-20-0) [\[SRS\\_SwCluC\\_00214\]](#page-20-1)

<span id="page-24-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-24-2"></span>**A.2 Traceable item history of this document according to**

[\[SRS\\_SwCluC\\_00203\]](#page-16-0) [\[SRS\\_SwCluC\\_00206\]](#page-17-0) [\[SRS\\_SwCluC\\_00207\]](#page-17-1) [\[SRS\\_-](#page-18-0) [SwCluC\\_00208\]](#page-18-0) [\[SRS\\_SwCluC\\_00209\]](#page-18-1) [\[SRS\\_SwCluC\\_00210\]](#page-19-1) [\[SRS\\_SwCluC\\_-](#page-19-2)

25 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

Please note that the document was intialy created in R20-11.

**AUTOSAR Release R21-11**

**AUTOSAR Release R22-11**

<span id="page-24-3"></span>**A.2.1 Added Specification Items in R22-11**

<span id="page-24-4"></span>**A.2.2 Changed Specification Items in R22-11**

<span id="page-24-5"></span>**A.2.3 Deleted Specification Items in R22-11**

<span id="page-24-6"></span>**A.2.4 Added Constraints in R22-11**

<span id="page-24-7"></span>**A.2.5 Changed Constraints in R22-11**

<span id="page-24-8"></span>**A.2.6 Deleted Constraints in R22-11**

[00211\]](#page-19-2)

none

none

none

none

module

<span id="page-25-0"></span>**A.3 Traceable item history of this document according to**

[\[SRS\\_SwCluC\\_00001\]](#page-7-4) [\[SRS\\_SwCluC\\_00002\]](#page-8-0) [\[SRS\\_SwCluC\\_00003\]](#page-8-1) [\[SRS\\_-](#page-9-0) [SwCluC\\_00004\]](#page-9-0) [\[SRS\\_SwCluC\\_00005\]](#page-9-1) [\[SRS\\_SwCluC\\_00006\]](#page-9-2) [\[SRS\\_SwCluC\\_-](#page-10-0) [00007\]](#page-10-0) [\[SRS\\_SwCluC\\_00008\]](#page-10-1) [\[SRS\\_SwCluC\\_00009\]](#page-10-2) [\[SRS\\_SwCluC\\_00010\]](#page-11-0) [\[SRS\\_-](#page-11-1) [SwCluC\\_00011\]](#page-11-1) [\[SRS\\_SwCluC\\_00012\]](#page-12-1) [\[SRS\\_SwCluC\\_00013\]](#page-12-2) [\[SRS\\_SwCluC\\_-](#page-8-2) [00014\]](#page-8-2) [\[SRS\\_SwCluC\\_00100\]](#page-12-3) [\[SRS\\_SwCluC\\_00101\]](#page-13-0) [\[SRS\\_SwCluC\\_00102\]](#page-13-1) [\[SRS\\_-](#page-13-2) [SwCluC\\_00103\]](#page-13-2) [\[SRS\\_SwCluC\\_00104\]](#page-14-0) [\[SRS\\_SwCluC\\_00105\]](#page-14-1) [\[SRS\\_SwCluC\\_-](#page-14-2) [00106\]](#page-14-2) [\[SRS\\_SwCluC\\_00107\]](#page-14-3) [\[SRS\\_SwCluC\\_00108\]](#page-15-1) [\[SRS\\_SwCluC\\_00201\]](#page-15-2) [\[SRS\\_-](#page-16-1) [SwCluC\\_00202\]](#page-16-1) [\[SRS\\_SwCluC\\_00203\]](#page-16-0) [\[SRS\\_SwCluC\\_00204\]](#page-16-2) [\[SRS\\_SwCluC\\_-](#page-17-2)

<span id="page-25-4"></span>**A.4 Traceable item history of this document according to**

26 of 26 Document ID 973: AUTOSAR\_CP\_RS\_SoftwareClusterConnection

[\[SRS\\_SwCluC\\_00212\]](#page-19-0) [\[SRS\\_SwCluC\\_00213\]](#page-20-0) [\[SRS\\_SwCluC\\_00214\]](#page-20-1)

**AUTOSAR Release R23-11**

<span id="page-25-1"></span>**A.3.1 Added Requirements in R23-11**

<span id="page-25-2"></span>**A.3.2 Changed Requirements in R23-11**

[00205\]](#page-17-2) [\[SRS\\_SwCluC\\_00206\]](#page-17-0) [\[SRS\\_SwCluC\\_00300\]](#page-21-2)

<span id="page-25-3"></span>**A.3.3 Deleted Requirements in R23-11**

**AUTOSAR Release R24-11**

<span id="page-25-5"></span>**A.4.1 Added Requirements in R24-11**

<span id="page-25-6"></span>**A.4.2 Changed Requirements in R24-11**

<span id="page-25-7"></span>**A.4.3 Deleted Requirements in R24-11**

none

none

none

none

module