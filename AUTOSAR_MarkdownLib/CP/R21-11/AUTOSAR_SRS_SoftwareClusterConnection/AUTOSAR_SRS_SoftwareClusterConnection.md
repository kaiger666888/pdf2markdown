• Support of Signal and SOME/IP

• Support of Diagnostic Services

based communication

Intitial release

Cluster Connection module

**Document Title** Requirements on Software

**Document Change History**

1 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 973

module

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

module

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-4) 4

[4 Requirements Specification](#page-4-0) 5

[5 Requirements Tracing](#page-18-2) 19

[6 References](#page-18-3) 19

3 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

[4.1 Functional Overview](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Functional Requirements](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2.1 Requirements on Binary Manifest](#page-5-2) . . . . . . . . . . . . . . . 6 [4.2.2 Requirements on Cross Software Cluster Communication](#page-10-0) . . 11 [4.2.3 Requirements on Proxy Modules](#page-13-0) . . . . . . . . . . . . . . . . 14 [4.2.4 Requirements on workflow integration](#page-18-0) . . . . . . . . . . . . . 19 [4.3 Non-Functional Requirements \(Qualities\)](#page-18-1) . . . . . . . . . . . . . . . . . 19

[2.1 Document Conventions](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.2 Requirements Guidelines](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

module

The goal of AUTOSAR and of this document is to define the requirements on the soft-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

As described in section [4.1](#page-5-0) the Software Cluster Connection has several logical sub-

The glossary below includes acronyms and abbreviations relevant to Requirements on Software Cluster Connection that are not included in the AUTOSAR Glossary [\[2\]](#page-19-0).

**Table 3.1: Acronyms and Abbreviations**

4 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

units which is expressed by the different nouns in the requirements.

<span id="page-3-0"></span>**1 Scope of Document**

ware clusters connection in the Classic Platform.

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**2.1 Document Conventions**

<span id="page-3-3"></span>**2.2 Requirements Guidelines**

• Cross Cluster Communication

**–** High Proxy Module

**–** Low Proxy Module

<span id="page-3-4"></span>**3 Acronyms and abbreviations**

SwCluC Software Cluster Connection

**Abbreviation / Acronym: Description:**

**Terms: Description:** binary-identical Bit for Bit identical

([\[1\]](#page-18-4)).

Traceability ([\[1\]](#page-18-4)).

• Binary Manifest

• Proxy Module

module

This binary executable code and data will not be modified again

Cluster's Binary Object providing the meta information of a resources and information - so called handles - to access such a

nents only selected BSW modules (e.g. a Service module, trans-

especially the micro controller dependent lower layer BSW Mod-

ware Cluster. A Proxy module itself is split into High Proxy Module and Low Proxy Module. The High Proxy Module provides dedicated interfaces for modules in higher layers or same layer and the functionality to connect them via the Binary Manifest to

implementation which is not provided by the RTE Generator but from an additional source (e.g. a Plug-In Generator or a manually

A [Local Software Cluster Communication Plug-In](#page-4-2) is an [RTE Implementation Plug-In](#page-4-1) which handles the communication locally inside a Software Cluster. This includes the Transformer handling if a DataMapping exist for the accord-

A [Cross Software Cluster Communication Plug-In](#page-4-3) is an [RTE Implementation Plug-In](#page-4-1) which handles the communication towards other Software Cluster. This includes the Transformer handling if intra ECU transformation is config-

**Terms: Description:**

<span id="page-4-4"></span>Binary Object A set of files which contains the binary executable code and data.

<span id="page-4-7"></span>Binary Manifest The Binary Manifest is the well-defined interface of the Software

<span id="page-4-5"></span>Applicative Software Cluster The Software Cluster which contains mainly software compo-

Host Software Cluster The Software Cluster which contains major part of the BSW and

<span id="page-4-6"></span>Proxy Module A Proxy Module substitutes a BSW module in an Applicative Soft-

High Proxy Module A part of the Proxy Module residing in the Applicative Software

Low Proxy Module The part of the Proxy Module residing in the Host Software Clus-

<span id="page-4-1"></span>RTE Implementation Plug-In A [RTE Implementation Plug-In](#page-4-1) is a part of the overall RTE

implemented source code).

ing Communication Graph

**Table 3.2: Terms**

This chapter describes all requirements driving the work to define the Software Cluster

5 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

ules, e.g. OS and MCAL. Substitution Software Cluster A Software Cluster which can override the provided resources of

resource.

Cluster.

ter.

ured.

<span id="page-4-0"></span>**4 Requirements Specification**

<span id="page-4-2"></span>Local Software Cluster Commu-

<span id="page-4-3"></span>Cross Software Cluster Commu-

nication Plug-In

nication Plug-In

Connection.

formers, e.t.c.)

before programming it on the target ECU.

other Software Clusters for bug fixing purpose.

the Low Proxy Module in the Host Software Cluster.

module

The overall software of a Classic Platform Architecture can be split into Software Clusters. Each Software Cluster is an independent Build Unit and the result of the cluster specific build processes are the [Binary Object](#page-4-4)s. The Software Cluster

• substitute not locally available BSW modules in an [Applicative Software](#page-4-5) [Cluster](#page-4-5), which interfaces are required for the integrated SW, by so called

• implement the VFB communication features between Software Clusters together with RTE with the means of an [RTE Implementation Plug-In](#page-4-1)

This section contains the requirements on the [Binary Manifest](#page-4-7) enabling the con-

*Description:* The Binary Manifest of the Software Cluster Connection shall be interpretable

*Use Case:* Connect Binary Objects after reprogramming of a single Software Cluster on

**[SRS\_SwCluC\_00014]**{DRAFT} **Standardized persistence in memory** d

*Description:* The Binary Manifest of the Software Cluster Connection shall have a

*Rationale:* Support utilization of Software Cluster Connector tools and implementations

5

6 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

standardized persistence in memory.

from different vendors.

on the target machine with low resource consumption (ROM, RAM, runtime)

the target machine, which is a micro controller with limited resources.

• connect the [Binary Object](#page-4-4)s deployed on the same machine

<span id="page-5-0"></span>**4.1 Functional Overview**

Connection provides the ability to

[Proxy Module](#page-4-6)s.

*Rationale:* – *Dependencies:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

<span id="page-5-1"></span>**4.2 Functional Requirements**

–

<span id="page-5-2"></span>**4.2.1 Requirements on Binary Manifest**

nection of software clusters on the basis of [Binary Objects](#page-4-4).

**[SRS\_SwCluC\_00001]**{DRAFT} **Easy target machine interpretation** d

module

4

**[SRS\_SwCluC\_00002]**{DRAFT} **Identification of intended connections by unique**

identification of to be connected provided and required resources by unique IDs

Binary Manifest shall be very compact (UUIDs are too memory consuming) Short hashes are not sufficiently deterministic to avoid unintended number

The Binary Manifest of the Software Cluster Connection shall support bidirectional exchange of handles between a resource provider and resource

The interfacing between a user of a BSW Service in one Software Cluster and the BSW Service module in another Software Cluster requires on the one hand the knowledge about interface IDs of the BSW module by the service user and on the other hand the service user has to provide the information about callback functions towards the Software Cluster of the BSW Module.

The Binary Manifest of the Software Cluster Connection shall support following connection multiplicities: A resource is provided and can be required by at most one SWCL A resource is provided and can be required by n (n=>1) Software

Clusters. In this case the resource can serve for multiple requesters.

5

7 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

*Description:* The Binary Manifest of the Software Cluster Connection shall support the

*Supporting Material:*

c*()*

**IDs** d

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:* – *Dependencies:* –

c*()*

*Rationale:* – *Dependencies:* –

c*()*

*Dependencies:* – *Use Case:* –

–

collisions.

requester.

–

**[SRS\_SwCluC\_00003]**{DRAFT} **Bidirectional connections** d

**[SRS\_SwCluC\_00004]**{DRAFT} **Connection multiplicity** d

–

module

4

**[SRS\_SwCluC\_00005]**{DRAFT} **Substitute Resource Providers** d

*Description:* The Binary Manifest of the Software Cluster Connection shall support that a

The interfacing between a user of a BSW Service in one Software Cluster and the BSW Service module in another Software Cluster requires on the one hand the knowledge about interface IDs of the BSW module by the service user and on the other hand the service user has to provide the information about callback functions towards the Software Cluster of the BSW Module.

Resource is provided by a substitute instead of the original Resource Provider

Allows patching of signals without updating the originally providing Software Cluster by just by adding a Software Cluster providing sane value or calculating a replacement value and rerouting those signals (i.e. data elements on ports)

The Binary Manifest of the Software Cluster Connection shall provide a well-defined C Interface towards other sub-units of the Software Cluster

• Get handles of resources from the Binary Manifest

• Provide an indexed access for a group of handles

*Use Case:* Create a project specific Complex Driver which is Software Cluster aware.

8 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

**[SRS\_SwCluC\_00007]**{DRAFT} **Standardized configuration** d

• Get information weather and which SWCL is connected

• Get informative fields of resources from the Binary Manifest

propagated into the other functional sub-units of the Software Cluster Connection. Modular design of the Software Cluster Connection.

Connection and Complex Drivers in the Software Cluster. The C-Interface shall

The inner structure of the Binary Manifest is driven by the connection use case and may change for different target machines. Such dependencies shall not be

*Use Case:*

*Supporting Material:*

*Rationale:* – *Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

–

c*()*

c*()*

–

–

**[SRS\_SwCluC\_00006]**{DRAFT} **C API** d

support following features:

module

The Binary Manifest of the Software Cluster Connection shall provide a standardized configuration towards other sub-units of the Software Cluster

Create a project specific Complex Driver which is Software Cluster aware and

Connection and Complex Drivers in the Software Cluster.

Modular design of the Software Cluster Connection.

*Use Case:* Create a project specific Complex Driver which is Software Cluster aware.

**[SRS\_SwCluC\_00008]**{DRAFT} **Retrieve connection status and connected Soft-**

Disabling scheduling of a specific Software Cluster.

**[SRS\_SwCluC\_00009]**{DRAFT} **Support missing interface partners** d

handles shall substitute the missing interface partner.

Support Software Clusters with a super-set of interfaces.

9 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

Support stepwise introduction of new interfaces.

The Binary Manifest of the Software Cluster Connection shall support to retrieve whether an interface is connected to a software cluster and to which

RTE shall return unconnected information in case a required port stays unconnected. Disabling scheduling of a specific Software Cluster. RTE shall return unconnected information in case a required port stays unconnected.

The Binary Manifest of the Software Cluster Connection shall support that required and provided resources stay unconnected. In this case default

Support independent development and stepwise integration of Software

requires entries in the Binary Manifest.

Software Cluster it is connected.

*Description:*

*Rationale:*

*Supporting Material:*

**ware Cluster** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

*Rationale:* – *Dependencies:* –

c*()*

*Rationale:* – *Dependencies:* –

c*()*

*Dependencies:* –

–

–

Clusters.

–

module

<span id="page-9-0"></span>**[SRS\_SwCluC\_00010]**{DRAFT} **Static safeguard of Software Cluster connec-**

Such information can be hash values or readable values.

**[SRS\_SwCluC\_00011]**{DRAFT} **Separation of immutable memory and memory**

*Rationale:* Limit the impact of the Binary Software Cluster connections to a limited and

(functions declarations, variable declarations, symbols)

a high amount of connections is expected.

*Rationale:* Keep interfacing between Software Clusters lean. Especially for data interfaces

10 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The Binary Manifest of the Software Cluster Connection shall strictly separate immutable memory which only needs to be read and memory which needs to

The Binary Manifest of the Software Cluster Connection shall support the direct linkage between the inner tables of the Binary Manifest and the implementation of the resource provider and requesters. This is a bidirectional dependency since the using code of the Binary Manifest expects to get some handles (pointers, ID values) from the Binary Manifest and the initialization of the Binary Manifest tables requires some static initializes from the manifest using code

if the fundamental properties are equal.

be modified during the connection phase.

well-defined memory area.

**[SRS\_SwCluC\_00012]**{DRAFT} **direct linkage** d

*Use Case:* Ensure that only compatible interfaces are connected.

The Binary Manifest of the Software Cluster Connection shall support to safeguard the connections between Software Clusters. This means the Binary Manifest shall enable the storage of information which can be used to ensure that only required and provided resources of Software Clusters are connected,

**tions** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

*Dependencies:* – *Use Case:* –

c*()*

*Dependencies:* – *Use Case:* –

c*()*

*Rationale:* – *Dependencies:* –

**modifiable at the connection phase** d

–

–

module

**[SRS\_SwCluC\_00013]**{DRAFT} **Initialization with C-compiler and linker means** d

This section contains the requirements on the Cross Software Cluster Commu-

**[SRS\_SwCluC\_00100]**{DRAFT} **Cross Software Cluster Communication Plug-Ins**

*Rationale:* The cross cluster communication is implemented by another vendor than the

The Cross Software Cluster Communication of the Software Cluster

Connection shall implement the APIs and functionality of a [Cross Software](#page-4-3)

initialization of its immutable tables by the C-compiler and linker.

*Description:* The Binary Manifest of the Software Cluster Connection shall support the

*Rationale:* Support standard build tools for Binary Manifest implementation.

<span id="page-10-0"></span>**4.2.2 Requirements on Cross Software Cluster Communication**

[Cluster Communication Plug-In](#page-4-3)

**[SRS\_SwCluC\_00101]**{DRAFT} **'1:n' Sender-receiver communication** d

*Description:* The Cross Software Cluster Communication of the Software Cluster

**[SRS\_SwCluC\_00102]**{DRAFT} **'n:1' Sender-receiver communication** d

11 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

Connection shall support '1:n' sender-receiver communication.

*Rationale:* VFB Specification requires support for single-sender-multiple-receiver ('1:n')

nication enabling the VFB communication between Software Clusters.

*Dependencies:* – *Use Case:* –

–

RTE

–

–

*Supporting Material:*

c*()*

d

*Description:*

*Supporting Material:*

c*()*

c*()*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

module

*Description:* The Cross Software Cluster Communication of the Software Cluster

**[SRS\_SwCluC\_00103]**{DRAFT} **'n:1' Client-server communication** d

configuration of another Software Cluster.

**[SRS\_SwCluC\_00104]**{DRAFT} **'1:n' Mode Switch Communication** d

*Description:* The Cross Software Cluster Communication of the Software Cluster

**[SRS\_SwCluC\_00105]**{DRAFT} **'1:n' External Trigger communication** d

12 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

Connection shall support '1:n' Mode Switch Communication.

*Rationale:* VFB Specification requires support for single mode managers multiple mode

*Dependencies:* – *Use Case:* –

–

–

users ('1:n')

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

c*()*

Connection shall support 'n:1' sender-receiver communication.

strictly decouple the call contexts between clients and servers.

require to support single-client-multiple-server ('1:n') communication. One Software Cluster shall not depend on the implementation and

The Cross Software Cluster Communication of the Software Cluster Connection shall support multiple-client-single-server ('n:1') client-server communication. Individual clients are independent - there is no coordination of requests between clients. In addition, the Cross Software Cluster Communication shall

VFB requires support multiple-clients-one-server ('n:1') but explicitly does not

*Rationale:* VFB Specification requires support for multiple-sender-single-receiver ('n:1')

module

The Cross Software Cluster Communication of the Software Cluster

*Rationale:* Sporadic and non timing based periodic activation of Runnable Entities in

**[SRS\_SwCluC\_00106]**{DRAFT} **'1:n' Parameter Communication** d

*Use Case:* Share calibration parameters between Software Clusters

connection of software clusters.

*Description:* The Cross Software Cluster Communication of the Software Cluster

Connection shall support '1:n' Parameter Communication. *Rationale:* VFB Specification requires support for single mode managers multiple mode

**[SRS\_SwCluC\_00107]**{DRAFT} **Support unspecific preemption scenarios** d

*Rationale:* The preemption scenario on communication graphs is only known after the

**[SRS\_SwCluC\_00108]**{DRAFT} **Prevent from writing directly to memory of other**

13 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The Cross Software Cluster Communication of the Software Cluster Connection

shall ensure data consistency for any communication between software clusters. Furthermore, the implementation has to work for all preemption scenarios, since the execution order is only known after the connection phase.

different Software Components in different Software Clusters.

Connection shall support the communication of External Trigger events from one trigger source to multiple trigger sinks ('1:n') in different software clusters.

*Description:*

*Supporting Material:*

c*()*

*Dependencies:* – *Use Case:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

*Dependencies:* – *Use Case:* –

**Software Clusters** d

c*()*

–

users ('1:n')

–

–

module

*Description:* The Cross Software Cluster Communication of the Software Cluster

memory of other software clusters.

*Dependencies:* – *Use Case:* –

<span id="page-13-0"></span>**4.2.3 Requirements on Proxy Modules**

BSW module in the Host Software Cluster.

–

substituted by the proxy.

*Supporting Material:*

**components** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:*

c*()*

*Rationale:* – *Dependencies:*

c*()*

*Rationale:* The implementation of a software cluster shall not assume any writability of

This section contains the requirements on the [Proxy Modules](#page-4-6) enabling the substitution of BSW modules in Applicative Software Clusters and the connection to the real

**[SRS\_SwCluC\_00201]**{DRAFT} **Standardized AUTOSAR Interfaces for software**

**[SRS\_SwCluC\_00202]**{DRAFT} **Standardized Interfaces for local BSW modules** d

*Use Case:* Provide Standardized AUTOSAR Interfaces for software components

Software Cluster Connection commonly.

software cluster

–

*Use Case:* Provide Standardized Interfaces for a subset of local BSW modules in a

14 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The High Proxy Module of the Software Cluster Connection shall implement the

The High Proxy Module of the Software Cluster Connection shall implement the Standardized Interfaces of the BSW module substituted by the proxy which are relevant for modules in higher layers or same layer. Interfaces for initialization and de-initialization are excluded since those can be implemented for the

Standardized AUTOSAR Interfaces of the according AUTOSAR Service

Connection shall prevent from writing directly to memory of other SWCLs.

Strict usage of pull patterns or implementation of memory access via Host.

module

The Proxy Module functionality of the Software Cluster Connection shall support that the Ids - identifying a specific channel - passed to the BSW module of Host Software Cluster can change without reconfiguration or rebuild

The Proxy Module functionality of the Software Cluster Connection shall support the deactivation of specific Proxy Modules. This means in case of deactivation neither the static code nor any code generation, model generation,

of the Applicative Software Cluster using the specific channel.

*Rationale:* Ids configured in BSW modules can change arbitrarily from one integration to another since those values needs to be continuous.

*Use Case:* Independent development and integration of Software Clusters

**[SRS\_SwCluC\_00204]**{DRAFT} **Modular Software Cluster Connection** d

or validation for this specific Proxy Module is active.

*Use Case:* Deactivate specific Proxy Modules in order to substitute it by a platform specific

**[SRS\_SwCluC\_00205]**{DRAFT} **Safeguarding connections between Software**

The Proxy Module of the Software Cluster Connection shall safeguard the individual connections between High Proxy Module(s) and Low Proxy Module by aggregation of the essential functional properties in the static safeguard of

c*()*

*Description:*

*Dependencies:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**Clusters** d

*Description:*

*Dependencies:*

*Supporting Material:*

c*()*

c*()*

*Rationale:* – *Dependencies:*

c*()*

**[SRS\_SwCluC\_00203]**{DRAFT} **Id abstraction** d

–

CDD

the Binary Manifest.

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

*Rationale:* Ensure that only compatible interfaces are connected.

*Use Case:* Independent development and integration of Software Clusters

**[SRS\_SwCluC\_00206]**{DRAFT} **NV blocks in Applicative Software Cluster** d

15 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

–

module

The Proxy Module of the Software Cluster Connection shall enable the usage of NV blocks in Applicative Software Cluster including the usage of the related

API for single block requests

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

*Use Case:* LdCom usage by Applicative Software Cluster

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

*Use Case:* Non volatile memory usage by Applicative Software Cluster

**[SRS\_SwCluC\_00207]**{DRAFT} **LdCom Invocation from Applicative Software**

**[SRS\_SwCluC\_00208]**{DRAFT} **Dcm contribution by Applicative Software Clus-**

16 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The Proxy Module of the Software Cluster Connection shall enable the invocation of the LdCom from the Applicative Software Cluster including the

usage of the related Callback APIs for transmission and reception

*Description:*

*Supporting Material:*

**Cluster** d

*Description:*

*Supporting Material:*

c*()*

**ter** d

*Rationale:* – *Dependencies:*

c*()*

*Rationale:* – *Dependencies:*

module

The Proxy Module of the Software Cluster Connection shall enable the

diagnostic communication w.r.t following services:

• 0x24 ReadScalingDataByIdentifier • 0x2A ReadDataByPeriodicIdentifier • 0x2C DynamicallyDefineDataIdentifier

• 0x2F InputOutputControlByIdentifier

• 0x31 RoutineControl Supported

• 0x22 ReadDataByIdentifier • 0x23 ReadMemoryByAddress

• 0x2E WriteDataByIdentifier

• 0x34 RequestDownload • 0x35 RequestUpload • 0x36 TransferData

• 0x37 RequestTransferExit • 0x38 RequestFileTransfer

• 0x3D WriteMemoryByAddress

5

17 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

implementation of diagnostic capabilities in Applicative Software Cluster for the

*Description:*

module

4 *Rationale:* Execution of diagnostic services require interaction with Applicative Software

**[SRS\_SwCluC\_00209]**{DRAFT} **Diagnostic Monitors in Applicative Software**

**[SRS\_SwCluC\_00210]**{DRAFT} **Usage of Function Inhibitions in Applicative Soft-**

*Description:* The Proxy Module of the Software Cluster Connection shall enable the usage of Function Inhibitions in Applicative Software Cluster.

*Use Case:* A Diagnostic Monitor uses Function Inhibitions to suppress subsequent faults

**[SRS\_SwCluC\_00211]**{DRAFT} **Com Invocation from Applicative Software Clus-**

5

18 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

The Proxy Module of the Software Cluster Connection shall enable the invocation of the Com from the Applicative Software Cluster including the

usage of the related Callback APIs for transmission and reception

implementation of Diagnostic Monitors in Applicative Software Cluster.

*Description:* The Proxy Module of the Software Cluster Connection shall enable the

*Rationale:* Diagnostic Monitors are closely coupled to the regular functionality of

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

Applicative Software

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

*Use Case:* Com usage by Applicative Software Cluster

*Dependencies: Use Case:* –

*Supporting Material:*

**Cluster** d

*Dependencies: Use Case:* –

*Supporting Material:*

**ware Cluster** d

*Supporting Material:*

*Description:*

*Rationale:* – *Dependencies:*

c*()*

**ter** d

*Rationale:* – *Dependencies:*

c*()*

c*()*

module

4

This section contains the requirements on the Cross Software Cluster Commu-

The following table references the features specified in [\[3\]](#page-19-1) and links to the fulfillments

19 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

**Feature Description Satisfied by**

information in order to support the later generation of a complete A2L file.

In case Software Cluster Connection is allocating the variables which shall be measurable or constants which shall be calibratable, the information about the allocated variables/constants shall be exported for further usage by subsequent

*Description:* The Software Cluster Connection shall support the generation of output

[\[SRS\\_SwCluC\\_00010\]](#page-9-0)

<span id="page-18-0"></span>**4.2.4 Requirements on workflow integration**

tools.

–

<span id="page-18-2"></span>**5 Requirements Tracing**

nication enabling the integration in development workflows.

**[SRS\_SwCluC\_00300]**{DRAFT} **A2L Generation Support** d

*Use Case:* Make default values calibratable via measurement tools.

<span id="page-18-1"></span>**4.3 Non-Functional Requirements (Qualities)**

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

of these.

<span id="page-18-3"></span>**6 References**

<span id="page-18-4"></span>[1] Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate

*Dependencies:* –

c*()*

module

<span id="page-19-0"></span>[2] Glossary

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-19-1"></span>[3] Requirements on AUTOSAR Features

20 of 20 Document ID 973: AUTOSAR\_SRS\_SoftwareClusterConnection

module