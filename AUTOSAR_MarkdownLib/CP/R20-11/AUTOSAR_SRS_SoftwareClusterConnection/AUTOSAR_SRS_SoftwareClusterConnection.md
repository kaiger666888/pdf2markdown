**Document Title** Requirements on Software

**Document Change History**

1 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

Intitial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 973

Cluster Connection

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-3) 4

[4 Requirements Specification](#page-4-0) 5

[5 Requirements Tracing](#page-16-2) 17

[6 References](#page-17-0) 18

3 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

[4.1 Functional Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Functional Requirements](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2.1 Requirements on Binary Manifest](#page-5-1) . . . . . . . . . . . . . . . 6 [4.2.2 Requirements on Cross Software Cluster Communication](#page-10-0) . . 11 [4.2.3 Requirements on Proxy Modules](#page-14-0) . . . . . . . . . . . . . . . . 15 [4.2.4 Requirements on workflow integration](#page-16-0) . . . . . . . . . . . . . 17 [4.3 Non-Functional Requirements \(Qualities\)](#page-16-1) . . . . . . . . . . . . . . . . . 17

[2.1 Requirements Guidelines](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

The goal of AUTOSAR and of this document is to define the requirements on the soft-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-17-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-17-1), chapter Support

As described in section [4.1](#page-4-1) the Software Cluster Connection has several logical sub-

The glossary below includes acronyms and abbreviations relevant to Requirements on Software Cluster Connection that are not included in the AUTOSAR Glossary [\[2\]](#page-17-2).

**Table 3.1: Acronyms and Abbreviations**

<span id="page-3-4"></span>Binary Object A set of files which contains the binary executable code and data.

4 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

before programming it on the target ECU.

This binary executable code and data will not be modified again

units which is expressed by the different nouns in the requirements.

<span id="page-3-0"></span>**1 Scope of Document**

ware clusters connection in the Classic Platform.

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**2.1 Requirements Guidelines**

• Cross Cluster Communication

**–** High Proxy Module

**–** Low Proxy Module

<span id="page-3-3"></span>**3 Acronyms and abbreviations**

SwCluC Software Cluster Connection

**Abbreviation / Acronym: Description:**

**Terms: Description:** binary-identical Bit for Bit identical

Traceability.

for Traceability.

• Binary Manifest

• Proxy Module

Cluster's Binary Object providing the meta information of a resources and information - so called handles - to access such a

nents only selected BSW modules (e.g. a Service module, trans-

especially the micro controller dependent lower layer BSW Mod-

ware Cluster. A Proxy module itself is split into High Proxy Module and Low Proxy Module. The High Proxy Module provides dedicated interfaces for modules in higher layers or same layer and the functionality to connect them via the Binary Manifest to

implementation which is not provided by the RTE Generator but from an additional source (e.g. a Plug-In Generator or a manually

A [Local Software Cluster Communication Plug-In](#page-4-3) is an [RTE Implementation Plug-In](#page-4-2) which handles the communication locally inside a Software Cluster. This includes the Transformer handling if a DataMapping exist for the accord-

A [Cross Software Cluster Communication Plug-In](#page-4-4) is an [RTE Implementation Plug-In](#page-4-2) which handles the communication towards other Software Cluster. This includes the Transformer handling if intra ECU transformation is config-

other Software Clusters for bug fixing purpose.

the Low Proxy Module in the Host Software Cluster.

**Terms: Description:**

<span id="page-4-3"></span>Local Software Cluster Commu-

<span id="page-4-4"></span>Cross Software Cluster Commu-

<span id="page-4-1"></span>**4.1 Functional Overview**

nication Plug-In

nication Plug-In

Connection.

<span id="page-4-7"></span>Binary Manifest The Binary Manifest is the well-defined interface of the Software

<span id="page-4-5"></span>Applicative Software Cluster The Software Cluster which contains mainly software compo-

Host Software Cluster The Software Cluster which contains major part of the BSW and

<span id="page-4-6"></span>Proxy Module A Proxy Module substitutes a BSW module in an Applicative Soft-

High Proxy Module A part of the Proxy Module residing in the Applicative Software

Low Proxy Module The part of the Proxy Module residing in the Host Software Clus-

<span id="page-4-2"></span>RTE Implementation Plug-In A [RTE Implementation Plug-In](#page-4-2) is a part of the overall RTE

implemented source code).

ing Communication Graph

**Table 3.2: Terms**

This chapter describes all requirements driving the work to define the Software Cluster

The overall software of a Classic Platform Architecture can be split into Software Clusters. Each Software Cluster is an independent Build Unit and the result of

5 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

ules, e.g. OS and MCAL. Substitution Software Cluster A Software Cluster which can override the provided resources of

resource.

Cluster.

ter.

ured.

<span id="page-4-0"></span>**4 Requirements Specification**

formers, e.t.c.)

the cluster specific build processes are the [Binary Object](#page-3-4)s. The Software Cluster

• substitute not locally available BSW modules in an [Applicative Software](#page-4-5) [Cluster](#page-4-5), which interfaces are required for the integrated SW, by so called

• implement the VFB communication features between Software Clusters together with RTE with the means of an [RTE Implementation Plug-In](#page-4-2)

This section contains the requirements on the [Binary Manifest](#page-4-7) enabling the con-

*Description:* The Binary Manifest of the Software Cluster Connection shall be interpretable

*Use Case:* Connect Binary Objects after reprogramming of a single Software Cluster on

on the target machine with low resource consumption (ROM, RAM, runtime)

the target machine, which is a micro controller with limited resources.

• connect the [Binary Object](#page-3-4)s deployed on the same machine

Connection provides the ability to

[Proxy Module](#page-4-6)s.

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

<span id="page-5-0"></span>**4.2 Functional Requirements**

–

–

<span id="page-5-1"></span>**4.2.1 Requirements on Binary Manifest**

nection of software clusters on the basis of [Binary Objects](#page-3-4).

**[SRS\_SwCluC\_00001] Easy target machine interpretation** d

**[SRS\_SwCluC\_00014] Standardized persistence in memory** d

standardized persistence in memory.

from different vendors.

*Description:* The Binary Manifest of the Software Cluster Connection shall have a

*Rationale:* Support utilization of Software Cluster Connector tools and implementations

6 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

**[SRS\_SwCluC\_00002] Identification of intended connections by unique IDs** d

*Description:* The Binary Manifest of the Software Cluster Connection shall support the

identification of to be connected provided and required resources by unique IDs

Binary Manifest shall be very compact (UUIDs are too memory consuming) Short hashes are not sufficiently deterministic to avoid unintended number

The Binary Manifest of the Software Cluster Connection shall support bidirectional exchange of handles between a resource provider and resource

The interfacing between a user of a BSW Service in one Software Cluster and the BSW Service module in another Software Cluster requires on the one hand the knowledge about interface IDs of the BSW module by the service user and on the other hand the service user has to provide the information about callback functions towards the Software Cluster of the BSW Module.

The Binary Manifest of the Software Cluster Connection shall support following connection multiplicities: A resource is provided and can be required by at most one SWCL A resource is provided and can be required by n (n=>1) Software

Clusters. In this case the resource can serve for multiple requesters.

5

7 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

collisions.

**[SRS\_SwCluC\_00003] Bidirectional connections** d

requester.

–

**[SRS\_SwCluC\_00004] Connection multiplicity** d

–

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

c*()*

c*()*

4

*Description:* The Binary Manifest of the Software Cluster Connection shall support that a

The interfacing between a user of a BSW Service in one Software Cluster and the BSW Service module in another Software Cluster requires on the one hand the knowledge about interface IDs of the BSW module by the service user and on the other hand the service user has to provide the information about callback functions towards the Software Cluster of the BSW Module.

Resource is provided by a substitute instead of the original Resource Provider

Allows patching of signals without updating the originally providing Software Cluster by just by adding a Software Cluster providing sane value or calculating a replacement value and rerouting those signals (i.e. data elements on ports)

The Binary Manifest of the Software Cluster Connection shall provide a well-defined C Interface towards other sub-units of the Software Cluster

• Get handles of resources from the Binary Manifest

• Provide an indexed access for a group of handles

*Use Case:* Create a project specific Complex Driver which is Software Cluster aware. 5

8 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

• Get information weather and which SWCL is connected

• Get informative fields of resources from the Binary Manifest

propagated into the other functional sub-units of the Software Cluster Connection. Modular design of the Software Cluster Connection.

Connection and Complex Drivers in the Software Cluster. The C-Interface shall

The inner structure of the Binary Manifest is driven by the connection use case and may change for different target machines. Such dependencies shall not be

*Use Case:*

*Supporting Material:*

*Type:* draft

*Rationale:* – *Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

c*()*

c*()*

–

–

**[SRS\_SwCluC\_00006] C API** d

*Type:* draft

**[SRS\_SwCluC\_00005] Substitute Resource Providers** d

support following features:

4

Connection and Complex Drivers in the Software Cluster.

Modular design of the Software Cluster Connection.

*Use Case:* Create a project specific Complex Driver which is Software Cluster aware.

**[SRS\_SwCluC\_00008] Retrieve connection status and connected Software Clus-**

Disabling scheduling of a specific Software Cluster.

9 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The Binary Manifest of the Software Cluster Connection shall support to retrieve whether an interface is connected to a software cluster and to which

RTE shall return unconnected information in case a required port stays unconnected. Disabling scheduling of a specific Software Cluster. RTE shall return unconnected information in case a required port stays unconnected.

requires entries in the Binary Manifest.

Software Cluster it is connected.

**[SRS\_SwCluC\_00009] Support missing interface partners** d

The Binary Manifest of the Software Cluster Connection shall provide a standardized configuration towards other sub-units of the Software Cluster

Create a project specific Complex Driver which is Software Cluster aware and

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

c*()*

**ter** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

c*()*

–

–

–

**[SRS\_SwCluC\_00007] Standardized configuration** d

The Binary Manifest of the Software Cluster Connection shall support that required and provided resources stay unconnected. In this case default

Support independent development and stepwise integration of Software

The Binary Manifest of the Software Cluster Connection shall support to safeguard the connections between Software Clusters. This means the Binary Manifest shall enable the storage of information which can be used to ensure that only required and provided resources of Software Clusters are connected,

handles shall substitute the missing interface partner.

Support Software Clusters with a super-set of interfaces.

<span id="page-9-0"></span>**[SRS\_SwCluC\_00010] Static safeguard of Software Cluster connections** d

Such information can be hash values or readable values.

**[SRS\_SwCluC\_00011] Separation of immutable memory and memory modifiable**

*Rationale:* Limit the impact of the Binary Software Cluster connections to a limited and

5

10 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The Binary Manifest of the Software Cluster Connection shall strictly separate immutable memory which only needs to be read and memory which needs to

if the fundamental properties are equal.

be modified during the connection phase.

well-defined memory area.

*Use Case:* Ensure that only compatible interfaces are connected.

Support stepwise introduction of new interfaces.

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

**at the connection phase** d

*Type:* draft

*Dependencies:* – *Use Case:* –

Clusters.

–

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c*()*

c*()*

4

(functions declarations, variable declarations, symbols)

a high amount of connections is expected.

**[SRS\_SwCluC\_00013] Initialization with C-compiler and linker means** d

*Rationale:* Support standard build tools for Binary Manifest implementation.

<span id="page-10-0"></span>**4.2.2 Requirements on Cross Software Cluster Communication**

nication enabling the VFB communication between Software Clusters.

**[SRS\_SwCluC\_00100] Cross Software Cluster Communication Plug-Ins** d

*Description:* The Binary Manifest of the Software Cluster Connection shall support the

initialization of its immutable tables by the C-compiler and linker.

This section contains the requirements on the Cross Software Cluster Commu-

11 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

*Rationale:* Keep interfacing between Software Clusters lean. Especially for data interfaces

The Binary Manifest of the Software Cluster Connection shall support the direct linkage between the inner tables of the Binary Manifest and the implementation of the resource provider and requesters. This is a bidirectional dependency since the using code of the Binary Manifest expects to get some handles (pointers, ID values) from the Binary Manifest and the initialization of the Binary Manifest tables requires some static initializes from the manifest using code

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

c*()*

–

**[SRS\_SwCluC\_00012] direct linkage** d

–

–

The Cross Software Cluster Communication of the Software Cluster

*Rationale:* The cross cluster communication is implemented by another vendor than the

[Cluster Communication Plug-In](#page-4-4)

**[SRS\_SwCluC\_00101] '1:n' Sender-receiver communication** d

**[SRS\_SwCluC\_00102] 'n:1' Sender-receiver communication** d

**[SRS\_SwCluC\_00103] 'n:1' Client-server communication** d

*Description:* The Cross Software Cluster Communication of the Software Cluster

Connection shall support 'n:1' sender-receiver communication.

*Rationale:* VFB Specification requires support for multiple-sender-single-receiver ('n:1')

12 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

*Description:* The Cross Software Cluster Communication of the Software Cluster

Connection shall support '1:n' sender-receiver communication.

*Rationale:* VFB Specification requires support for single-sender-multiple-receiver ('1:n')

Connection shall implement the APIs and functionality of a [Cross Software](#page-4-4)

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

RTE

–

–

–

*Description:*

*Supporting Material:*

c*()*

The Cross Software Cluster Communication of the Software Cluster Connection shall support multiple-client-single-server ('n:1') client-server communication. Individual clients are independent - there is no coordination of requests between clients. In addition, the Cross Software Cluster Communication shall

VFB requires support multiple-clients-one-server ('n:1') but explicitly does not

strictly decouple the call contexts between clients and servers.

configuration of another Software Cluster.

**[SRS\_SwCluC\_00104] '1:n' Mode Switch Communication** d

**[SRS\_SwCluC\_00105] '1:n' External Trigger communication** d

**[SRS\_SwCluC\_00106] '1:n' Parameter Communication** d

*Description:* The Cross Software Cluster Communication of the Software Cluster

Connection shall support '1:n' Mode Switch Communication.

The Cross Software Cluster Communication of the Software Cluster

*Rationale:* Sporadic and non timing based periodic activation of Runnable Entities in

different Software Components in different Software Clusters.

13 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

Connection shall support the communication of External Trigger events from one trigger source to multiple trigger sinks ('1:n') in different software clusters.

*Rationale:* VFB Specification requires support for single mode managers multiple mode

require to support single-client-multiple-server ('1:n') communication. One Software Cluster shall not depend on the implementation and

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

c*()*

–

users ('1:n')

–

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

*Supporting Material:*

*Description:*

*Supporting Material:*

**Clusters** d

c*()*

c*()*

users ('1:n')

–

–

*Description:* The Cross Software Cluster Communication of the Software Cluster

*Use Case:* Share calibration parameters between Software Clusters

**[SRS\_SwCluC\_00107] Support unspecific preemption scenarios** d

connection of software clusters.

Connection shall support '1:n' Parameter Communication. *Rationale:* VFB Specification requires support for single mode managers multiple mode

The Cross Software Cluster Communication of the Software Cluster Connection

shall ensure data consistency for any communication between software clusters. Furthermore, the implementation has to work for all preemption scenarios, since the execution order is only known after the connection phase.

*Rationale:* The preemption scenario on communication graphs is only known after the

**[SRS\_SwCluC\_00108] Prevent from writing directly to memory of other Software**

Connection shall prevent from writing directly to memory of other SWCLs.

Strict usage of pull patterns or implementation of memory access via Host.

*Description:* The Cross Software Cluster Communication of the Software Cluster

memory of other software clusters.

*Rationale:* The implementation of a software cluster shall not assume any writability of

14 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

This section contains the requirements on the [Proxy Modules](#page-4-6) enabling the substitution of BSW modules in Applicative Software Clusters and the connection to the real

**[SRS\_SwCluC\_00201] Standardized AUTOSAR Interfaces for software compo-**

*Use Case:* Provide Standardized AUTOSAR Interfaces for software components

**[SRS\_SwCluC\_00202] Standardized Interfaces for local BSW modules** d

*Use Case:* Provide Standardized Interfaces for a subset of local BSW modules in a

Software Cluster Connection commonly.

software cluster

–

**[SRS\_SwCluC\_00203] Id abstraction** d

The High Proxy Module of the Software Cluster Connection shall implement the

The High Proxy Module of the Software Cluster Connection shall implement the Standardized Interfaces of the BSW module substituted by the proxy which are relevant for modules in higher layers or same layer. Interfaces for initialization and de-initialization are excluded since those can be implemented for the

The Proxy Module functionality of the Software Cluster Connection shall support that the Ids - identifying a specific channel - passed to the BSW module of Host Software Cluster can change without reconfiguration or rebuild

of the Applicative Software Cluster using the specific channel. 5

15 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

Standardized AUTOSAR Interfaces of the according AUTOSAR Service

<span id="page-14-0"></span>**4.2.3 Requirements on Proxy Modules**

BSW module in the Host Software Cluster.

–

substituted by the proxy.

**nents** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c*()*

c*()*

*Type:* draft

*Rationale:* – *Dependencies:*

*Type:* draft

*Rationale:* – *Dependencies:*

*Type:* draft

4

The Proxy Module functionality of the Software Cluster Connection shall support the deactivation of specific Proxy Modules. This means in case of deactivation neither the static code nor any code generation, model generation,

*Rationale:* Ids configured in BSW modules can change arbitrarily from one integration to another since those values needs to be continuous.

*Use Case:* Independent development and integration of Software Clusters

**[SRS\_SwCluC\_00204] Modular Software Cluster Connection** d

or validation for this specific Proxy Module is active.

*Use Case:* Deactivate specific Proxy Modules in order to substitute it by a platform specific

**[SRS\_SwCluC\_00205] Safeguarding connections between Software Clusters** d

The Proxy Module of the Software Cluster Connection shall safeguard the individual connections between High Proxy Module(s) and Low Proxy Module by aggregation of the essential functional properties in the static safeguard of

*Dependencies:*

*Type:* draft

*Rationale:* – *Dependencies:*

*Type:* draft

–

CDD

the Binary Manifest.

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

*Rationale:* Ensure that only compatible interfaces are connected.

*Use Case:* Independent development and integration of Software Clusters

**[SRS\_SwCluC\_00206] NV blocks in Applicative Software Cluster** d

16 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Supporting Material:*

c*()*

c*()*

c*()*

The Proxy Module of the Software Cluster Connection shall enable the usage of NV blocks in Applicative Software Cluster including the usage of the related

*Type:* draft

*Rationale:* – *Dependencies:*

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

c*()*

of these.

API for single block requests

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

<span id="page-16-0"></span>**4.2.4 Requirements on workflow integration**

**[SRS\_SwCluC\_00300] A2L Generation Support** d

tools.

–

<span id="page-16-2"></span>**5 Requirements Tracing**

nication enabling the integration in development workflows.

*Use Case:* Make default values calibratable via measurement tools.

<span id="page-16-1"></span>**4.3 Non-Functional Requirements (Qualities)**

*Use Case:* Non volatile memory usage by Applicative Software Cluster

This section contains the requirements on the Cross Software Cluster Commu-

The following table references the features specified in [\[3\]](#page-17-3) and links to the fulfillments

17 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

**Feature Description Satisfied by**

information in order to support the later generation of a complete A2L file.

In case Software Cluster Connection is allocating the variables which shall be measurable or constants which shall be calibratable, the information about the allocated variables/constants shall be exported for further usage by subsequent

*Description:* The Software Cluster Connection shall support the generation of output

*Description:*

*Supporting Material:*

c*()*

<span id="page-17-0"></span>**6 References**

<span id="page-17-1"></span>[1] System Template

<span id="page-17-2"></span>[2] Glossary

AUTOSAR\_TPS\_SystemTemplate

<span id="page-17-3"></span>[3] Requirements on AUTOSAR Features

18 of 18 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features