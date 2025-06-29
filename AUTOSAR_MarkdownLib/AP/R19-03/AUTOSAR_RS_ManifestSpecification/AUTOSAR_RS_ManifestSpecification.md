**Document Title** Requirements on Manifest

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 712

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 27

Specification

**Document Change History**

• editorial changes;

Added requirements for

• Time Synchronization

Added requirements for

• Security and Safety

• DDS

• REST

— AUTOSAR CONFIDENTIAL —

• Initial release

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

• Configuration of logging and tracing

• Software Component System Design

• Configuration of function groups

• Signal-based communication

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 27

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Requirements Specification](#page-3-2) 4

[3.1 Execution Manifest Overview](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . 5 [3.1.1 Execution Manifest Requirements](#page-4-1) . . . . . . . . . . . . . . . 5 [3.1.1.1 Application Design](#page-5-0) . . . . . . . . . . . . . . . . . . . 6 [3.1.1.2 Execution](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.2 Deployment Manifest Overview](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [3.2.1 Deployment Manifest Requirements](#page-12-1) . . . . . . . . . . . . . . 13 [3.3 Machine Manifest Overview](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.3.1 Machine Manifest Requirements](#page-16-1) . . . . . . . . . . . . . . . . 17 [3.4 System Design Overview](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.4.1 System Design Requirements](#page-19-1) . . . . . . . . . . . . . . . . . 20

[4 Requirements Tracing](#page-20-0) 21

[5 References](#page-22-0) 23

[6 Change History of this Document](#page-23-0) 24

[6.2 Change History of this document according to AUTOSAR Release 17-10](#page-24-0) 25 [6.2.1 Added Traceables in 17-10](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [6.2.2 Changed Traceables in 17-10](#page-24-2) . . . . . . . . . . . . . . . . . . 25 [6.2.3 Deleted Traceables in 17-10](#page-24-3) . . . . . . . . . . . . . . . . . . 25 [6.3 Change History of this document according to AUTOSAR Release 18-03](#page-25-0) 26 [6.3.1 Added Traceables in 18-03](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [6.3.2 Changed Traceables in 18-03](#page-25-2) . . . . . . . . . . . . . . . . . . 26 [6.3.3 Deleted Traceables in 18-03](#page-25-3) . . . . . . . . . . . . . . . . . . 26 [6.4 Change History of this document according to AUTOSAR Release 18-10](#page-25-4) 26 [6.4.1 Added Traceables in 18-10](#page-25-5) . . . . . . . . . . . . . . . . . . . 26 [6.4.2 Changed Traceables in 18-10](#page-25-6) . . . . . . . . . . . . . . . . . . 26 [6.4.3 Deleted Traceables in 18-10](#page-25-7) . . . . . . . . . . . . . . . . . . 26 [6.5 Change History of this document according to AUTOSAR Release 19-03](#page-26-0) 27 [6.5.1 Added Traceables in 19-03](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [6.5.2 Changed Traceables in 19-03](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [6.5.3 Deleted Traceables in 19-03](#page-26-3) . . . . . . . . . . . . . . . . . . 27

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[the Document](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[6.1 Change History of this Document according to the original version of](#page-23-1)

**Table of Contents**

3 of 27

<span id="page-3-0"></span>**1 Scope of Document**

the machine.

Traceability.

for Traceability.

This document specifies requirements on the Manifest of the Adaptive Platform.

piece of software and is used to deploy the software in the field.

The Manifest content can be divided into two areas:

also be used in the design of the software.

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Requirements Specification**

**[RS\_MANI\_00015] Definition of the nature of a manifest** d

*Description:* AUTOSAR shall define the term "manifest"

specification.

<span id="page-3-3"></span>TPS\_ManifestSpecification [\[2\]](#page-22-2).

*Type:* draft

*Dependencies:* –

*Rationale:*

4 of 27

The Manifest is a formal specification of configuration content that ships along a given

• The Application-related Manifest can be taken to configure the deployment of software, but on the other hand, the same piece of configuration information can

• The machine-related Manifest content describes the configuration of a machine that runs an AUTOSAR adaptive platform, i.e. without any application running on

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-22-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-22-1), chapter Support

This chapter describes all requirements driving the work to define the

adaptive platform it is important to provide a proper definition.

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* Readers want to be able to fully grasp the meaning of the AUTOSAR

A unique understanding of the term "manifest" is an immediate prerequisite for the usage of a manifest. Since the term is so prominent on the AUTOSAR

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

4

The manifest contains all necessary information about an AUTOSAR application that

The meta-model shall support the definition of an uploadable software package such that the content of a real software configuration uploaded to a target

An integrator takes application software delivered by software developers and executes the integration to the intended target platform. This process creates a bunch of new model elements that are required to configure the target platform such that the uploaded software can work. The integrator therefore needs a means to identify all related model content needed for configuration on the target platform. This approach also needs to be formalized in the meta-model.

**[RS\_MANI\_00035] Definition of an uploadable software package** d

*Supporting Material:*

–

c*[\(RS\\_Main\\_00002,](#page-20-1) [RS\\_Main\\_00503\)](#page-22-3)*

–

<span id="page-4-1"></span>**3.1.1 Execution Manifest Requirements**

model.

<span id="page-4-2"></span>**[RS\_MANI\_00001] Adaptive AUTOSAR Application** d

*Description:* AUTOSAR shall be able to describe an Adaptive AUTOSAR Application.

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The description of the Adaptive AUTOSAR Application represents the prerequisite for the creation of a manifest, i.e. the information the Adaptive Platform needs to integrate the application into the middleware and execution

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-21-0)*

*Type:* draft

*Dependencies:* –

*Rationale:*

5 of 27

<span id="page-4-0"></span>**3.1 Execution Manifest Overview**

<span id="page-4-3"></span>is necessary for the configuration of the middleware.

platform can be formalized.

4

software for an instance of the *AUTOSAR adaptive platform*.

*Description:* AUTOSAR shall provide design elements that are necessary to develop and to describe software for the Adaptive AUTOSAR platform.

<span id="page-5-2"></span>**[RS\_MANI\_00002] Declaration of provided and required services in an applica-**

an application with other applications and the platform. *Rationale:* A contract between service consumers and service providers needs to be

*Use Case:* The declaration of services allows service consumers to discover services and

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

c*[\(RS\\_Main\\_00150,](#page-21-0) [RS\\_Main\\_00140,](#page-20-3) [RS\\_Main\\_00330,](#page-21-3) [RS\\_Main\\_00080\)](#page-20-2)*

<span id="page-5-1"></span>**[RS\_MANI\_00003] Specification of service interfaces** d

AUTOSAR shall support the declaration of services that the application implements and uses. This shall be the only way to describe the interaction of

to use them. Only the Service description is visible to the outside world.

*Use Case:* Software that is taken as an input for an integration step to configure the

see also definition of Adaptive Application in [\[3\]](#page-22-4)

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-21-0)*

<span id="page-5-0"></span>**3.1.1.1 Application Design**

–

defined.

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

6 of 27

**tion** d

<span id="page-5-3"></span>**[RS\_MANI\_00004] Support of application design** d

*Rationale:* Standardized software component design description.

*Use Case:* Development of Application Software Components.

c*[\(RS\\_Main\\_00150,](#page-21-0) [RS\\_Main\\_00300,](#page-21-1) [RS\\_Main\\_00080,](#page-20-2) [RS\\_Main\\_00310\)](#page-21-2)*

*Description:* AUTOSAR shall allow the specification of service interfaces that define the

*Rationale:* A service interface defines the way in which applications can interact and

Application Design, generation of C++ proxies and skeletons from the service

AUTOSAR shall allow the specification of a mapping of service interfaces such that the granularity of service-oriented communication can be controlled by the

A service interface defines the way in which an application can interact and exchange information. However, there are cases where the choice made by application developers is not met by the designers of external communication.

interface description in order to implement the service interface of an

c*[\(RS\\_Main\\_00150,](#page-21-0) [RS\\_Main\\_00060,](#page-20-4) [RS\\_Main\\_00190,](#page-21-4) [RS\\_Main\\_00330,](#page-21-3)*

*Use Case:* Application designers and designers of external communication have different

<span id="page-6-1"></span>**[RS\_MANI\_00005] Configuration of diagnostic capabilities of an application** d

*Description:* AUTOSAR shall support the configuration of diagnostic capabilities of an

*Rationale:* Each application shall be able to describe how it interacts with the Diagnostic

*Use Case:* Description of diagnostic services the application implements and provides to

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

approaches onto granularity of service definition.

**[RS\_MANI\_00017] Specification of the mapping of Service Interfaces** d

service functionality.

exchange information.

application.

model author.

–

application.

Management.

–

<span id="page-6-0"></span>c*[\(RS\\_Main\\_00260,](#page-21-6) [RS\\_Main\\_00080\)](#page-20-2)*

the Diagnostic Management.

–

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-6-2"></span>*[RS\\_Main\\_00080\)](#page-20-2)*

*Description:*

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00320\)](#page-21-5)*

*Type:* draft

*Dependencies:* –

*Supporting Material:*

7 of 27

**[RS\_MANI\_00016] Usage of data types specifically on the AUTOSAR adaptive**

types natively available on the AUTOSAR adaptive platform. *Rationale:* An application on the AUTOSAR adaptive platform shall be able to describe the

*Use Case:* Usages of data types that are natively available on the AUTOSAR adaptive

*Description:* The AUTOSAR Adaptive platform shall support the usage of implementation

*Use Case:* Generation of C++ proxies and skeletons from the service interface description in order to implement the service interface of an application.

*Description:* AUTOSAR shall allow to define and configure the serialization in the application

*Rationale:* Serialization code is generated out of the service description and is linked with the application component object file to an application binary.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Use Case:* SOME/IP serialization properties like length fields that are put in front of

Implementation specific data types in the model correspond to data types of a supported programming language. The translation is described in the language

usage of data types.

platform, e.g. vector or string.

<span id="page-7-2"></span>**[RS\_MANI\_00039] Usage of implementation specific data types** d

specific data types in the model.

<span id="page-7-0"></span>**[RS\_MANI\_00025] Definition and configuration of serialization** d

The AUTOSAR Adaptive platform shall support the usage of data types as defined in classic AUTOSAR and shall also support additional or deviating data

**platform** d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00513\)](#page-22-5)*

*Type:* draft

*Dependencies:* –

<span id="page-7-1"></span>c*[\(RS\\_Main\\_00280\)](#page-21-7)*

*Supporting Material:*

8 of 27

–

c*[\(RS\\_Main\\_00002,](#page-20-1) [RS\\_Main\\_00190\)](#page-21-4)*

binding.

design.

variable data.

–

–

**[RS\_MANI\_00027] Support for access to persistent data** d

operating system.

–

–

*[RS\\_Main\\_00491,](#page-21-10) [RS\\_Main\\_00280\)](#page-21-7)*

–

to access persistently stored data.

*Use Case:* Application software needs access to mileage counter.

<span id="page-8-1"></span>**[RS\_MANI\_00040] Support for access to synchronized time** d

software needs access to GPS time.

<span id="page-8-0"></span>**[RS\_MANI\_00032] Support for platform health management** d

checkpoints and health channels.

to access synchronized time.

*Description:* AUTOSAR shall allow application software on the *AUTOSAR adaptive Platform*

*Description:* AUTOSAR shall allow application software on the *AUTOSAR adaptive Platform*

*Rationale:* Application software shall be able to interact with synchronized time bases.

*Use Case:* Application software needs access to operation hours counter. Application

c*[\(RS\\_Main\\_00010,](#page-20-5) [RS\\_Main\\_00420,](#page-21-9) [RS\\_Main\\_00514,](#page-22-6) [RS\\_Main\\_00510,](#page-22-7)*

*Description:* AUTOSAR shall provide application software on the *AUTOSAR adaptive*

*Use Case:* Application software needs to report its progress such that the progress can be

<span id="page-8-2"></span>**[RS\_MANI\_00030] Definition of optional elements in composite data structures** d

— AUTOSAR CONFIDENTIAL —

monitored by the platform health management.

c*[\(RS\\_Main\\_00001,](#page-20-6) [RS\\_Main\\_00010,](#page-20-5) [RS\\_Main\\_00011,](#page-20-7) [RS\\_Main\\_00340\)](#page-21-11)*

*Platform* means to interact with the platform health management (PHM).

In order to allow supervision and health management of application software the application software has to provide information about the supervision,

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

In many cases it is necessary to let a subset of the data managed by a given application survive a restart of either the application itself or the underlying

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-21-8)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

9 of 27

*Rationale:*

*Supporting Material:*

*Description:* The manifest shall support the configuration of optional elements for composite

the composite data structure is only partially available.

*Description:* The manifest shall support the interaction of application software with crypto

achieve the encryption of sensitive information.

**[RS\_MANI\_00033] Interaction with web services based on the REST pattern** d

REST-based web services inside and outside the vehicle.

utilize a REST-based communication with the web service. 5

— AUTOSAR CONFIDENTIAL —

*Description:* The manifest shall support the interaction of application software with

The sender of a composite data structure is unable to fill the entire data structure with meaningful values. The sender renders specific elements of the composite data as unavailable and the receiver is able to deal with the fact that

may not exist depending on the location where the information in the

An example for such a complex data structure could be an environment model where specific characteristic parts of the environment, e.g. a traffic sign may or

The application software owns data with a certain level of confidentiality (e.g.

The application software on the *AUTOSAR adaptive platform* interacts with a web service inside or outside the vehicle. Since the web service is not necessarily prepared to talk to the application software on AUTOSAR's terms the application software needs to interact with the web service on the web service's terms. For this purpose, the application software shall be able to

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

cryptographically secured. For this purpose, the application software needs the ability to provide an API for the interaction with platform-level crypto software to

personally identifiable information, payment data) that needs to be

data structures used for communication.

environment model is captured.

**[RS\_MANI\_00031] Interaction with Crypto Software** d

<span id="page-9-0"></span>c*[\(RS\\_Main\\_00445,](#page-21-12) [RS\\_Main\\_00514,](#page-22-6) [RS\\_Main\\_00510\)](#page-22-7)*

software on the adaptive platform.

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-9-1"></span>c*[\(RS\\_Main\\_00300\)](#page-21-1)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

10 of 27

*Use Case:*

*Supporting Material:*

–

–

4

*Description:* The manifest shall support the definition of capabilities where application

software can declare the intended usage of service elements.

the creation of a security model for the overall functionality.

*Description:* The manifest shall support a connection between application design and

*Use Case:* The Execution Manager uses the manifest content to start up and configure

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Definition of an executable that at runtime makes a POSIX process.

<span id="page-10-2"></span>**[RS\_MANI\_00007] Configuration of application startup behavior** d

The application software uses a specific ServiceInterface for its interaction with the outside world. However, the application software intends to restrict its usage of the ServiceInterface to certain elements of the ServiceInterface. This information is helpful for the definition of access control and also contributes to

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-21-7)*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00514\)](#page-22-6)*

<span id="page-10-0"></span>**3.1.1.2 Execution**

*Type:* draft

*Dependencies:* –

*Supporting Material:*

11 of 27

–

–

–

<span id="page-10-3"></span>**[RS\_MANI\_00034] Specification of capabilities** d

<span id="page-10-1"></span>**[RS\_MANI\_00006] Support of application deployment** d

application deployment.

each process individually.

c*[\(RS\\_Main\\_00320,](#page-21-5) [RS\\_Main\\_00049,](#page-20-8) [RS\\_Main\\_00050\)](#page-20-9)*

*Description:* The manifest shall support the configuration of an application startup that is

*Rationale:* Different machine states require a different set of (executed) applications.

*Use Case:* The Execution Manager uses the manifest content to start up and shutdown each process depending on the available machine state.

*Description:* The manifest shall support the configuration of the so-called Deterministic

*Rationale:* The Deterministic Client supports the implementation of ASIL-C/D applications

*Use Case:* The Execution Manager is able to set up the Deterministic Client according to

dependent on the current machine state.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

12 of 27

–

Client

–

–

c*[\(RS\\_Main\\_00320,](#page-21-5) [RS\\_Main\\_00514\)](#page-22-6)*

c*[\(RS\\_Main\\_00320,](#page-21-5) [RS\\_Main\\_00049,](#page-20-8) [RS\\_Main\\_00050\)](#page-20-9)*

<span id="page-11-0"></span>**[RS\_MANI\_00050] Support of Deterministic Client** d

the configuration.

c*[\(RS\\_Main\\_00320,](#page-21-5) [RS\\_Main\\_00049,](#page-20-8) [RS\\_Main\\_00050\)](#page-20-9)*

Access Manager (IAM)

<span id="page-11-1"></span>**[RS\_MANI\_00061] Support of Diagnostic Interfaces** d

for e.g. highly automated driving.

<span id="page-11-2"></span>**[RS\_MANI\_00060] Support of Identity and Access Management** d

of intended usage and actual grants

*Description:* The manifest shall support the configuration of the so-called Identity and

*Use Case:* The IAM blocks access to specific APIs according to the configuration.

— AUTOSAR CONFIDENTIAL —

The Identity and Access Manager supports the security concept of the

AUTOSAR adaptive platform by formalizing the access to specific APIs in terms

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Supporting Material:*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-21-6)*

of the middleware.

*Type:* draft

*Dependencies:* –

*Description:*

*Rationale:*

*Supporting Material:*

13 of 27

**tion** d

–

<span id="page-12-0"></span>**3.2 Deployment Manifest Overview**

<span id="page-12-1"></span>**3.2.1 Deployment Manifest Requirements**

respective services.

instances.

–

instances shall be defined.

*Rationale:*

*Supporting Material:*

*Description:* The manifest shall support the configuration of diagnostic interfaces.

implementation to a large extent.

*Use Case:* Application software interacts with the Diagnostic Manager.

The interaction with the Diagnostic Manager can be quite complex if implemented directly on top of ara::com. By introducing dedicated

The Manifest contains all necessary information about the deployment of an AUTOSAR application onto the adaptive AUTOSAR platform that is necessary for the configuration

<span id="page-12-3"></span>**[RS\_MANI\_00011] Instantiation of provided and required services in an applica-**

*Use Case:* Camera Service may be instantiated as FrontCamera and RearCamera

<span id="page-12-2"></span>c*[\(RS\\_Main\\_00280,](#page-21-7) [RS\\_Main\\_00505,](#page-22-8) [RS\\_Main\\_00320,](#page-21-5) [RS\\_Main\\_01005\)](#page-22-9)*

**[RS\_MANI\_00009] Service instance configuration on the network-level** d

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The manifest shall support the instantiation of provided and required services in an application by defining service instances and assigning these to the

Each time an application is instantiated on a machine for each provided service and for each required service a service instance shall be defined. Each time a single service is used in different roles within a single application different

PortInterfaces for diagnostic purposes the complexity can be hidden behind the

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

14 of 27

*Supporting Material:*

d

shall be defined.

component model.

–

*Description:* The manifest shall support the configuration of service instances on the

<span id="page-13-0"></span>c*[\(RS\\_Main\\_00280,](#page-21-7) [RS\\_Main\\_00505,](#page-22-8) [RS\\_Main\\_00320,](#page-21-5) [RS\\_Main\\_01005\)](#page-22-9)*

several transport layer mechanisms.

deployment decisions.

mechanisms.

AUTOSAR.

–

c*[\(RS\\_Main\\_01001,](#page-22-10) [RS\\_Main\\_01005\)](#page-22-9)*

–

*Rationale:* For each service that is provided or requested on a machine a service instance

*Use Case:* Facilitate the definition of service instances without requiring the definition of a

**[RS\_MANI\_00008] Service interface deployment to a transport layer mechanism**

*Description:* The manifest shall support the deployment of a service interface to one or

*Rationale:* Different service interfaces support different transport mechanisms because of

*Use Case:* Offering of a service interface via SOME/IP and/or user-defined transport layer

*Description:* The manifest shall support the usage of transport layer mechanisms that are

transport layers that are not standardized by AUTOSAR.

*Use Case:* Usage of shared memory based IPC transport mechanism not standardized by

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

Adaptive AUTOSAR applications shall be able to communicate with

non-AUTOSAR applications located on the same or on remote ECUs using

c*[\(RS\\_Main\\_00280,](#page-21-7) [RS\\_Main\\_00505,](#page-22-8) [RS\\_Main\\_00320,](#page-21-5) [RS\\_Main\\_01005\)](#page-22-9)*

<span id="page-13-2"></span>**[RS\_MANI\_00014] User defined transport layer mechanisms** d

not standardized by AUTOSAR.

<span id="page-13-1"></span>**[RS\_MANI\_00024] SOME/IP transport layer mechanisms** d

network-level and the assignment of these service instances to a machine.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

15 of 27

mechanism.

–

*Description:* The manifest shall support the usage of the SOME/IP transport layer

*Description:* The manifest shall support the usage of the DDS transport layer mechanism.

<span id="page-14-1"></span>**[RS\_MANI\_00019] Service discovery message exchange configuration** d

*Description:* The manifest shall provide means to configure the service discovery message exchange for the different supported transport layer mechanisms.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

Service discovery messages are exchanged in the System with multicast addressing to a specific configured IP multicast address at a specific configured

Adaptive AUTOSAR applications shall be able to communicate with other adaptive AUTOSAR applications located on remote ECUs using DDS transport

SOME/IP transport layer mechanisms.

*Use Case:* Standardized service-oriented communication.

<span id="page-14-2"></span>c*[\(RS\\_Main\\_00280,](#page-21-7) [RS\\_Main\\_00505,](#page-22-8) [RS\\_Main\\_01005\)](#page-22-9)*

**[RS\_MANI\_00038] DDS transport layer mechanisms** d

layer mechanisms.

c*[\(RS\\_Main\\_00280,](#page-21-7) [RS\\_Main\\_00505,](#page-22-8) [RS\\_Main\\_01005\)](#page-22-9)*

*Use Case:* Standardized DDS communication.

port number.

–

*Use Case:* SOME/IP service discovery configuration.

c*[\(RS\\_Main\\_00280,](#page-21-7) [RS\\_Main\\_00505,](#page-22-8) [RS\\_Main\\_01005\)](#page-22-9)*

<span id="page-14-0"></span>**[RS\_MANI\_00028] Configuration of Safety protection** d

–

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications located on remote ECUs using

*Description:* The manifest shall provide means to configure the Safety protection of data

*Use Case:* Sending and receiving of End-to-End protected Events over SOME/IP.

*Description:* The manifest shall provide means to configure the security protection of data

*Use Case:* Sending and Receiving of Events over SOME/IP in an encrypted or

*Rationale:* Applications shall have the possibility to send log or trace messages.

sort or filter the received logging messages.

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a secured communication

The manifest shall support applications that provide logging information onto the communication bus, the console, or to the file system with necessary

meta-information into the logging message, so that clients are able to relate,

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

Application Identification from the Manifest is added as additional

— AUTOSAR CONFIDENTIAL —

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a communication path in a

specified in a Service Interface.

**[RS\_MANI\_00036] Configuration of security protection** d

specified in a Service Interface.

safe way.

channel.

–

–

authenticated way.

<span id="page-15-0"></span>c*[\(RS\\_Main\\_00514,](#page-22-6) [RS\\_Main\\_00510,](#page-22-7) [RS\\_Main\\_01008\)](#page-22-11)*

configuration settings.

**[RS\_MANI\_00037] Configuration of logging and tracing** d

–

*Type:* draft

*Dependencies:* –

<span id="page-15-1"></span>c*[\(RS\\_Main\\_00010\)](#page-20-5)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00491\)](#page-21-10)*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

16 of 27

<span id="page-16-0"></span>**3.3 Machine Manifest Overview**

<span id="page-16-1"></span>**3.3.1 Machine Manifest Requirements**

machine.

*Use Case:* IPv4 and IPv6 configuration.

machine.

–

<span id="page-16-2"></span>c*[\(RS\\_Main\\_00503,](#page-22-3) [RS\\_Main\\_00435\)](#page-21-14)*

–

*Type:* draft

*Dependencies:* –

<span id="page-16-4"></span>c*[\(RS\\_Main\\_00230\)](#page-21-13)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

17 of 27

*Supporting Material:*

*Supporting Material:*

<span id="page-16-3"></span>**[RS\_MANI\_00018] Network connections of the machine** d

**[RS\_MANI\_00020] Hardware resources of the machine** d

are allocated to the machine.

**[RS\_MANI\_00021] Description of machine states** d

*Use Case:* Application is running only in a given machine state.

conditions.

*Rationale:* Configure the network connections for in-vehicle usage.

The Manifest contains all necessary information about the configuration of a machine.

*Description:* The manifest shall provide means to configure the network connections of a

*Description:* The manifest shall provide means to describe the hardware resources of a

*Use Case:* Description of available RAM. Description of available CPU power.

*Description:* The manifest shall provide means to describe available machine states. *Rationale:* Provides mechanism to define machine states for various operational

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* The knowledge of existing hardware resources is essential if new applications

4

*Description:* The manifest shall provide means to configure the adaptive platform on a

*Rationale:* Decision which Adaptive Modules and their respective configuration are

*Description:* The manifest shall provide means to configure the instance of a module on a

*Description:* The manifest shall provide means to configure function groups that are

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Function group states individually control starting and terminating of

For one dedicated Platform Instance the following Adaptive Modules are deployed: ExecutionManagment, CommunicationManagement and

*Supporting Material:*

–

c*[\(RS\\_Main\\_00002,](#page-20-1) [RS\\_Main\\_00460\)](#page-21-15)*

–

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00002\)](#page-20-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00002\)](#page-20-1)*

*Type:* draft

*Dependencies:* –

18 of 27

*Supporting Material:*

*Use Case:*

*Supporting Material:*

<span id="page-17-0"></span>**[RS\_MANI\_00022] Adaptive Platform configuration** d

deployed to a specific machine.

HealthManagement, but not Diagnostics.

specific machine.

<span id="page-17-1"></span>**[RS\_MANI\_00023] Adaptive Module configuration** d

specific machine. *Rationale:* Configuration of Watchdog and OS.

*Use Case:* Configure the effective access role of OS.

<span id="page-17-2"></span>**[RS\_MANI\_00041] Configuration of function groups** d

available on a machine.

functionally coherent applications.

4 *Use Case:* Usage of function group to start and stop all diagnostic relevant applications.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Supporting Material:*

19 of 27

c*[\(RS\\_Main\\_00460\)](#page-21-15)*

–

<span id="page-19-0"></span>**3.4 System Design Overview**

<span id="page-19-1"></span>**3.4.1 System Design Requirements**

–

c*[\(RS\\_Main\\_00161,](#page-21-16) [RS\\_Main\\_00310\)](#page-21-2)*

<span id="page-19-4"></span>**[RS\_MANI\_00062] Support for Partial Networking** d

mechanism

functions

**and Service-Oriented communication** d

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-21-9)*

*Supporting Material:*

20 of 27

*Description:*

*Rationale:*

*Supporting Material:*

Autosar Platforms that will be used in a System.

<span id="page-19-2"></span>**[RS\_MANI\_00026] Software Component System Design** d

The AUTOSAR model description supports the software component system design for the entire vehicle with the possibility to describe all Software Components of both

AUTOSAR shall support the system (vehicle) software component design with

the possibility to describe software components of different AUTOSAR platforms (Classic Platform and Adaptive Platform) in a common model.

entire vehicle shall be supported by AUTOSAR.

an Adaptive Platform Software Component.

*Use Case:* Modeling of a Classic Platform Software Component that communicates with

*Description:* AUTOSAR shall support the definition and configuration of partial networks

*Rationale:* Power saving during vehicle operation time with the partial networking

*Use Case:* The power consumption is reduced by e.g shutting down of seat control

<span id="page-19-3"></span>**[RS\_MANI\_00029] Mapping description between Signal-based communication**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

A typical vehicle will most likely be equipped with ECUs developed on the AUTOSAR classic platform and ECUs developed on the AUTOSAR adaptive platform. Therefore a software component system design modeling for the

AUTOSAR shall support the communication description between Classic Platform Software Components that are available on an ECU that only supports the Signal-based communication and Adaptive Applications that only support

An application shall be able to access received Signals and map their content to service oriented communication that is used on the Adaptive Platform

Integration of an application on Adaptive platform that is communicating with a Software Component on Classic Platform that is available on an ECU that is

only connected to a CAN bus and sends and receives Signals.

The following table references the features specified in [\[4\]](#page-22-12) and links to the fulfillments

**Feature Description Satisfied by**

Management for running multiple applications

towards applications to implement concurrent

component model for Application Software

communication mechanisms for applications

— AUTOSAR CONFIDENTIAL —

interface for communication between Applications

high performance computing platforms

<span id="page-20-6"></span>**[RS\_Main\_00001]** AUTOSAR shall provide a software platform for embedded real-time systems

<span id="page-20-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

<span id="page-20-5"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-20-9"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-20-4"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-20-2"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-20-3"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

application internal control flows

related systems

<span id="page-20-8"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-20-7"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

the Service-Oriented communication.

according to a provided mapping description.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-21-16)*

–

<span id="page-20-0"></span>**4 Requirements Tracing**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

of these.

21 of 27

AUTOSAR AP Release 19-03

[\[RS\\_MANI\\_00032\]](#page-8-0)

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00016\]](#page-6-0) [\[RS\\_MANI\\_00021\]](#page-16-2) [\[RS\\_MANI\\_00022\]](#page-17-0) [\[RS\\_MANI\\_00023\]](#page-17-1)

[\[RS\\_MANI\\_00028\]](#page-14-0) [\[RS\\_MANI\\_00032\]](#page-8-0) [\[RS\\_MANI\\_00040\]](#page-8-1)

[\[RS\\_MANI\\_00032\]](#page-8-0)

[\[RS\\_MANI\\_00006\]](#page-10-1) [\[RS\\_MANI\\_00007\]](#page-10-2) [\[RS\\_MANI\\_00050\]](#page-11-0)

[\[RS\\_MANI\\_00006\]](#page-10-1) [\[RS\\_MANI\\_00007\]](#page-10-2) [\[RS\\_MANI\\_00050\]](#page-11-0)

[\[RS\\_MANI\\_00003\]](#page-5-1)

[\[RS\\_MANI\\_00002\]](#page-5-2) [\[RS\\_MANI\\_00003\]](#page-5-1) [\[RS\\_MANI\\_00004\]](#page-5-3) [\[RS\\_MANI\\_00005\]](#page-6-1)

[\[RS\\_MANI\\_00002\]](#page-5-2)

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-21-0"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-21-16"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way to describe

<span id="page-21-6"></span>**[RS\_Main\_00260]** AUTOSAR shall provide diagnostics means during

<span id="page-21-7"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

<span id="page-21-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-21-2"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

<span id="page-21-5"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify system

<span id="page-21-11"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

basic software functionality

<span id="page-21-8"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

crypto-specific HW and SW

<span id="page-21-15"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-21-9"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

<span id="page-21-14"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-21-12"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

System level

22 of 27

memory

development

support work-share in large inter and intra

<span id="page-21-3"></span>**[RS\_Main\_00330]** No description [\[RS\\_MANI\\_00002\]](#page-5-2)

standards and consolidate de-facto standards for

mode management on Application, ECU and

<span id="page-21-10"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging [\[RS\\_MANI\\_00037\]](#page-15-0)

— AUTOSAR CONFIDENTIAL —

Classic platforms

<span id="page-21-13"></span>**[RS\_Main\_00230]** AUTOSAR shall support network topologies including gateways

<span id="page-21-4"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

reallocation of AUTOSAR Application Software

software systems deployed to Adaptive and / or

interoperability with non-AUTOSAR software

runtime, for production and services purposes

AUTOSAR AP Release 19-03

[\[RS\\_MANI\\_00001\]](#page-4-2) [\[RS\\_MANI\\_00002\]](#page-5-2) [\[RS\\_MANI\\_00003\]](#page-5-1) [\[RS\\_MANI\\_00004\]](#page-5-3) [\[RS\\_MANI\\_00035\]](#page-4-3)

[\[RS\\_MANI\\_00026\]](#page-19-2) [\[RS\\_MANI\\_00029\]](#page-19-3)

[\[RS\\_MANI\\_00003\]](#page-5-1) [\[RS\\_MANI\\_00016\]](#page-6-0)

[\[RS\\_MANI\\_00018\]](#page-16-3)

[\[RS\\_MANI\\_00005\]](#page-6-1) [\[RS\\_MANI\\_00061\]](#page-11-1)

[\[RS\\_MANI\\_00008\]](#page-13-0) [\[RS\\_MANI\\_00009\]](#page-12-2) [\[RS\\_MANI\\_00011\]](#page-12-3) [\[RS\\_MANI\\_00019\]](#page-14-1) [\[RS\\_MANI\\_00024\]](#page-13-1) [\[RS\\_MANI\\_00025\]](#page-7-0) [\[RS\\_MANI\\_00033\]](#page-9-0) [\[RS\\_MANI\\_00038\]](#page-14-2) [\[RS\\_MANI\\_00040\]](#page-8-1)

[\[RS\\_MANI\\_00004\]](#page-5-3) [\[RS\\_MANI\\_00030\]](#page-8-2)

[\[RS\\_MANI\\_00004\]](#page-5-3) [\[RS\\_MANI\\_00026\]](#page-19-2)

[\[RS\\_MANI\\_00006\]](#page-10-1) [\[RS\\_MANI\\_00007\]](#page-10-2) [\[RS\\_MANI\\_00008\]](#page-13-0) [\[RS\\_MANI\\_00009\]](#page-12-2) [\[RS\\_MANI\\_00011\]](#page-12-3) [\[RS\\_MANI\\_00017\]](#page-6-2) [\[RS\\_MANI\\_00050\]](#page-11-0) [\[RS\\_MANI\\_00060\]](#page-11-2)

[\[RS\\_MANI\\_00003\]](#page-5-1)

[\[RS\\_MANI\\_00032\]](#page-8-0)

[\[RS\\_MANI\\_00040\]](#page-8-1) [\[RS\\_MANI\\_00062\]](#page-19-4)

[\[RS\\_MANI\\_00020\]](#page-16-4)

[\[RS\\_MANI\\_00027\]](#page-7-1)

[\[RS\\_MANI\\_00031\]](#page-9-1)

[\[RS\\_MANI\\_00021\]](#page-16-2) [\[RS\\_MANI\\_00041\]](#page-17-2)

[\[RS\\_MANI\\_00040\]](#page-8-1)

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-22-3"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-22-7"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure onboard communication

<span id="page-22-5"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

<span id="page-22-9"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

<span id="page-22-11"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure communication with off-board entities

dynamically

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-22-0"></span>**5 References**

<span id="page-22-4"></span>[3] Glossary

23 of 27

<span id="page-22-1"></span>[1] Standardization Template

<span id="page-22-2"></span>[2] Specification of Manifest

<span id="page-22-12"></span>[4] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TR\_Glossary

<span id="page-22-6"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

different programming languages

<span id="page-22-8"></span>**[RS\_Main\_00505]** No description [\[RS\\_MANI\\_00008\]](#page-13-0)

<span id="page-22-10"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_MANI\\_00014\]](#page-13-2)

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

AUTOSAR AP Release 19-03

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00020\]](#page-16-4)

[\[RS\\_MANI\\_00009\]](#page-12-2) [\[RS\\_MANI\\_00011\]](#page-12-3) [\[RS\\_MANI\\_00019\]](#page-14-1) [\[RS\\_MANI\\_00024\]](#page-13-1) [\[RS\\_MANI\\_00038\]](#page-14-2)

[\[RS\\_MANI\\_00031\]](#page-9-1) [\[RS\\_MANI\\_00036\]](#page-15-1) [\[RS\\_MANI\\_00040\]](#page-8-1)

[\[RS\\_MANI\\_00039\]](#page-7-2)

[\[RS\\_MANI\\_00031\]](#page-9-1) [\[RS\\_MANI\\_00034\]](#page-10-3) [\[RS\\_MANI\\_00036\]](#page-15-1) [\[RS\\_MANI\\_00040\]](#page-8-1) [\[RS\\_MANI\\_00060\]](#page-11-2)

[\[RS\\_MANI\\_00008\]](#page-13-0) [\[RS\\_MANI\\_00009\]](#page-12-2) [\[RS\\_MANI\\_00011\]](#page-12-3) [\[RS\\_MANI\\_00014\]](#page-13-2) [\[RS\\_MANI\\_00019\]](#page-14-1) [\[RS\\_MANI\\_00024\]](#page-13-1) [\[RS\\_MANI\\_00038\]](#page-14-2)

[\[RS\\_MANI\\_00036\]](#page-15-1)

<span id="page-23-0"></span>**6 Change History of this Document**

**version of the Document**

[\[RS\\_MANI\\_00001\]](#page-4-2) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00003\]](#page-5-1) Specification of service interfaces [\[RS\\_MANI\\_00004\]](#page-5-3) Support of application design

[\[RS\\_MANI\\_00006\]](#page-10-1) Support of application deployment

[\[RS\\_MANI\\_00007\]](#page-10-2) Configuration of application startup behavior

[\[RS\\_MANI\\_00014\]](#page-13-2) User defined transport layer mechanisms [\[RS\\_MANI\\_00015\]](#page-3-3) Definition of the nature of a manifest

[\[RS\\_MANI\\_00018\]](#page-16-3) Network connections of the machine

[\[RS\\_MANI\\_00020\]](#page-16-4) Hardware resources of the machine

[\[RS\\_MANI\\_00024\]](#page-13-1) SOME/IP transport layer mechanisms [\[RS\\_MANI\\_00025\]](#page-7-0) Definition and configuration of serialization

[\[RS\\_MANI\\_00021\]](#page-16-2) Description of machine states [\[RS\\_MANI\\_00022\]](#page-17-0) Adaptive Platform configuration [\[RS\\_MANI\\_00023\]](#page-17-1) Adaptive Module configuration

24 of 27

[\[RS\\_MANI\\_00009\]](#page-12-2) Service instance configuration on the network-level

[\[RS\\_MANI\\_00017\]](#page-6-2) Specification of the mapping of Service Interfaces

[\[RS\\_MANI\\_00019\]](#page-14-1) Service discovery message exchange configuration

**Number Heading**

<span id="page-23-1"></span>**6.1 Change History of this Document according to the original**

[\[RS\\_MANI\\_00002\]](#page-5-2) Declaration of provided and required services in an application

[\[RS\\_MANI\\_00005\]](#page-6-1) Configuration of diagnostic capabilities of an application

[\[RS\\_MANI\\_00008\]](#page-13-0) Service interface deployment to a transport layer mechanism

[\[RS\\_MANI\\_00011\]](#page-12-3) Instantiation of provided and required services in an application

[\[RS\\_MANI\\_00016\]](#page-6-0) Usage of data types specifically on the AUTOSAR adaptive platform

**Table 6.1: Added Requirements in original Version**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-24-0"></span>**6.2 Change History of this document according to AUTOSAR Re-**

**Table 6.2: Added Traceables in 17-10**

**Table 6.3: Changed Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

Mapping description between Signal-based communication and Service-

**lease 17-10**

<span id="page-24-1"></span>**6.2.1 Added Traceables in 17-10**

[\[RS\\_MANI\\_00026\]](#page-19-2) Software Component System Design [\[RS\\_MANI\\_00027\]](#page-7-1) Support for access to persistent data [\[RS\\_MANI\\_00028\]](#page-14-0) Configuration of Safety protection

[\[RS\\_MANI\\_00031\]](#page-9-1) Interaction with Crypto Software

[\[RS\\_MANI\\_00036\]](#page-15-1) Configuration of security protection

[\[RS\\_MANI\\_00001\]](#page-4-2) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00034\]](#page-10-3) Specification of capabilities

<span id="page-24-2"></span>**6.2.2 Changed Traceables in 17-10**

<span id="page-24-3"></span>**6.2.3 Deleted Traceables in 17-10**

**Number Heading**

none

25 of 27

Oriented communication

[\[RS\\_MANI\\_00032\]](#page-8-0) Support for platform health management supervision [\[RS\\_MANI\\_00033\]](#page-9-0) Interaction with web services based on the REST pattern

[\[RS\\_MANI\\_00035\]](#page-4-3) Definition of an uploadable software package

[\[RS\\_MANI\\_00030\]](#page-8-2) Definition of optional elements in composite data structures

**Number Heading**

[\[RS\\_MANI\\_00029\]](#page-19-3)

<span id="page-25-0"></span>**6.3 Change History of this document according to AUTOSAR Re-**

**Table 6.4: Added Traceables in 18-03**

**Table 6.5: Changed Traceables in 18-03**

<span id="page-25-4"></span>**6.4 Change History of this document according to AUTOSAR Re-**

**Table 6.6: Added Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**lease 18-03**

<span id="page-25-1"></span>**6.3.1 Added Traceables in 18-03**

<span id="page-25-2"></span>**6.3.2 Changed Traceables in 18-03**

<span id="page-25-3"></span>**6.3.3 Deleted Traceables in 18-03**

**Number Heading**

**lease 18-10**

<span id="page-25-5"></span>**6.4.1 Added Traceables in 18-10**

<span id="page-25-6"></span>**6.4.2 Changed Traceables in 18-10**

<span id="page-25-7"></span>**6.4.3 Deleted Traceables in 18-10**

[\[RS\\_MANI\\_00050\]](#page-11-0) Support of Deterministic Client

**Number Heading**

none

none

none

26 of 27

[\[RS\\_MANI\\_00037\]](#page-15-0) Configuration of logging and tracing [\[RS\\_MANI\\_00038\]](#page-14-2) DDS transport layer mechanisms

[\[RS\\_MANI\\_00041\]](#page-17-2) Configuration of function groups

[\[RS\\_MANI\\_00039\]](#page-7-2) Usage of implementation specific data types [\[RS\\_MANI\\_00040\]](#page-8-1) Support for access to synchronized time

[\[RS\\_MANI\\_00014\]](#page-13-2) User defined transport layer mechanisms

**Number Heading**

<span id="page-26-0"></span>**6.5 Change History of this document according to AUTOSAR Re-**

**Table 6.7: Added Traceables in 19-03**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**lease 19-03**

<span id="page-26-1"></span>**6.5.1 Added Traceables in 19-03**

<span id="page-26-2"></span>**6.5.2 Changed Traceables in 19-03**

<span id="page-26-3"></span>**6.5.3 Deleted Traceables in 19-03**

none

none

27 of 27

[\[RS\\_MANI\\_00060\]](#page-11-2) Support of Identity and Access Management

[\[RS\\_MANI\\_00061\]](#page-11-1) Support of Diagnostic Interfaces [\[RS\\_MANI\\_00062\]](#page-19-4) Support for Partial Networking

**Number Heading**