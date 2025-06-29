**Document Title** Requirements on Manifest

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 712

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 20

Specification

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Added requirements for

• Signal-based communication

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

• Security and Safety

• REST

• Initial release

• Software Component System Design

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

2 of 20

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Requirements Specification](#page-3-2) 4

[3.1 Application Manifest Overview](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . 5 [3.1.1 Application Manifest Requirements](#page-4-1) . . . . . . . . . . . . . . 5 [3.1.1.1 Application Design](#page-4-2) . . . . . . . . . . . . . . . . . . . 5 [3.1.1.2 Execution](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.2 Deployment Manifest Overview](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . 10 [3.2.1 Deployment Manifest Requirements](#page-9-1) . . . . . . . . . . . . . . 10 [3.3 Machine Manifest Overview](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3.1 Machine Manifest Requirements](#page-12-1) . . . . . . . . . . . . . . . . 13 [3.4 System Design Overview](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.4.1 System Design Requirements](#page-14-1) . . . . . . . . . . . . . . . . . 15

[4 Requirements Tracing](#page-15-0) 16

[5 References](#page-16-0) 17

[6 Change History of this Document](#page-18-0) 19

[6.2 Change History of this document according to AUTOSAR Release 17-10](#page-18-2) 19 [6.2.1 Added Traceables in 17-10](#page-18-3) . . . . . . . . . . . . . . . . . . . 19 [6.2.2 Changed Traceables in 17-10](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [6.2.3 Deleted Traceables in 17-10](#page-19-1) . . . . . . . . . . . . . . . . . . 20

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[the Document](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[6.1 Change History of this Document according to the original version of](#page-18-1)

**Table of Contents**

3 of 20

<span id="page-3-0"></span>**1 Scope of Document**

the machine.

Traceability.

for Traceability.

S\_ManifestSpecification [\[2\]](#page-16-2).

*Type:* draft

*Dependencies:* –

*Material:* –

*Rationale:*

*Supporting*

4 of 20

This document specifies requirements on the Manifest of the Adaptive Platform.

piece of software and is used to deploy the software in the field.

The Manifest content can be divided into two areas:

also be used in the design of the software.

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Requirements Specification**

<span id="page-3-3"></span>**[RS\_MANI\_00015] Definition of the nature of a manifest** d

*Description:* AUTOSAR shall define the term "manifest"

specification.

c*[\(RS\\_Main\\_00002,](#page-15-1) [RS\\_Main\\_00503\)](#page-16-3)*

The Manifest is a formal specification of configuration content that ships along a given

• The Application-related Manifest can be taken to configure the deployment of software, but on the other hand, the same piece of configuration information can

• The machine-related Manifest content describes the configuration of a machine that runs an AUTOSAR adaptive platform, i.e. without any application running on

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-16-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-16-1), chapter Support

This chapter describes all requirements driving the work to define the TP-

adaptive platform it is important to provide a proper definition.

— AUTOSAR CONFIDENTIAL —

*Use Case:* Readers want to be able to fully grasp the meaning of the AUTOSAR

A unique understanding of the term "manifest" is an immediate prerequisite for the usage of a manifest. Since the term is so prominent on the AUTOSAR

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-4-0"></span>**3.1 Application Manifest Overview**

<span id="page-4-1"></span>**3.1.1 Application Manifest Requirements**

model.

<span id="page-4-4"></span>**[RS\_MANI\_00001] Adaptive AUTOSAR Application** d

<span id="page-4-3"></span>**[RS\_MANI\_00004] Support of application design** d

*Rationale:* Standardized software component design description.

*Description:* AUTOSAR shall be able to describe an Adaptive AUTOSAR Application.

*Use Case:* Software that is taken as an input for an integration step to configure the

software for an instance of the *AUTOSAR adaptive platform*.

*Description:* AUTOSAR shall provide design elements that are necessary to develop and to describe software for the Adaptive AUTOSAR platform.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The description of the Adaptive AUTOSAR Application represents the prerequisite for the creation of a manifest, i.e. the information the Adaptive Platform needs to integrate the application into the middleware and execution

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00150\)](#page-15-2)*

<span id="page-4-2"></span>**3.1.1.1 Application Design**

*Type:* draft

*Description:*

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

5 of 20

c*()*

is necessary for the configuration of the middleware.

platform can be formalized.

The manifest contains all necessary information about an AUTOSAR application that

The meta-model shall support the definition of an uploadable software package such that the content of a real software configuration uploaded to a target

An integrator takes application software delivered by software developers and executes the integration to the intended target platform. This process creates a bunch of new model elements that are required to configure the target platform such that the uploaded software can work. The integrator therefore needs a means to identify all related model content needed for configuration on the target platform. This approach also needs to be formalized in the meta-model.

<span id="page-4-5"></span>**[RS\_MANI\_00035] Definition of an uploadable software package** d

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00080\)](#page-15-4)*

*Description:*

*Rationale:*

6 of 20

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting*

defined.

*Supporting*

*Description:*

*Supporting*

**tion** d

*Use Case:* Development of Application Software Components.

c*[\(RS\\_Main\\_00150,](#page-15-2) [RS\\_Main\\_00300,](#page-15-3) [RS\\_Main\\_00080,](#page-15-4) [RS\\_Main\\_00310\)](#page-16-4)*

c*[\(RS\\_Main\\_00150,](#page-15-2) [RS\\_Main\\_00140,](#page-15-5) [RS\\_Main\\_00330,](#page-16-5) [RS\\_Main\\_00080\)](#page-15-4)*

<span id="page-5-0"></span>**[RS\_MANI\_00003] Specification of service interfaces** d

service functionality.

exchange information.

application.

model author.

<span id="page-5-1"></span>**[RS\_MANI\_00002] Declaration of provided and required services in an applica-**

an application with other applications and the platform. *Rationale:* A contract between service consumers and service providers needs to be

*Use Case:* The declaration of services allows service consumers to discover services and

*Description:* AUTOSAR shall allow the specification of service interfaces that define the

*Rationale:* A service interface defines the way in which applications can interact and

AUTOSAR shall support the declaration of services that the application implements and uses. This shall be the only way to describe the interaction of

to use them. Only the Service description is visible to the outside world.

Application Design, generation of C++ proxies and skeletons from the service

AUTOSAR shall allow the specification of a mapping of service interfaces such that the granularity of service-oriented communication can be controlled by the

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

A service interface defines the way in which an application can interact and exchange information. However, there are cases where the choice made by application developers is not met by the designers of external communication.

interface description in order to implement the service interface of an

c*[\(RS\\_Main\\_00150,](#page-15-2) [RS\\_Main\\_00060,](#page-15-6) [RS\\_Main\\_00190,](#page-15-7) [RS\\_Main\\_00330,](#page-16-5)*

*Use Case:* Application designers and designers of external communication have different

— AUTOSAR CONFIDENTIAL —

approaches onto granularity of service definition.

<span id="page-5-2"></span>**[RS\_MANI\_00017] Specification of the mapping of Service Interfaces** d

<span id="page-6-0"></span>**[RS\_MANI\_00005] Configuration of diagnostic capabilities of an application** d

*Description:* AUTOSAR shall support the configuration of diagnostic capabilities of an

*Rationale:* Each application shall be able to describe how it interacts with the Diagnostic

*Use Case:* Description of diagnostic services the application implements and provides to

<span id="page-6-2"></span>**[RS\_MANI\_00016] Usage of data types specifically on the AUTOSAR adaptive**

types natively available on the AUTOSAR adaptive platform. *Rationale:* An application on the AUTOSAR adaptive platform shall be able to describe the

*Use Case:* Usages of data types that are natively available on the AUTOSAR adaptive

*Description:* AUTOSAR shall allow to define and configure the serialization in the application

*Rationale:* Serialization code is generated out of the service description and is linked with the application component object file to an application binary.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Use Case:* SOME/IP serialization properties like length fields that are put in front of

The AUTOSAR Adpative platform shall support the usage of data types as defined in classic AUTOSAR and shall also support additional or deviating data

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00320\)](#page-16-6)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00513\)](#page-16-7)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

c*()*

7 of 20

design.

variable data.

<span id="page-6-1"></span>**[RS\_MANI\_00027] Support for access to persistent data** d

*Supporting*

**platform** d

*Description:*

*Supporting*

application.

c*[\(RS\\_Main\\_00260,](#page-15-8) [RS\\_Main\\_00080\)](#page-15-4)*

Management.

the Diagnostic Management.

usage of data types.

platform, e.g. vector or string.

<span id="page-6-3"></span>**[RS\_MANI\_00025] Definition and configuration of serialization** d

*Description:* AUTOSAR shall allow application software on the *AUTOSAR adaptive Platform*

In many cases it is necessary to let a subset of the data managed by a given application survive a restart of either the application itself or the underlying

*Platform* means to interact with the platform health management (PHM).

In order to allow supervision and health management of application software the application software has to provide information about the supervision,

to access persistently stored data.

*Use Case:* Application software needs access to mileage counter.

<span id="page-7-0"></span>**[RS\_MANI\_00032] Support for platform health management** d

checkpoints and health channels.

*Description:* AUTOSAR shall provide application software on the *AUTOSAR adaptive*

*Use Case:* Application software needs to report its progress such that the progress can be

<span id="page-7-1"></span>**[RS\_MANI\_00030] Definition of optional elements in composite data structures** d

*Description:* The manifest shall support the configuration of optional elements for composite

the composite data structure is only partially available.

*Description:* The manifest shall support the interaction of application software with crypto

— AUTOSAR CONFIDENTIAL —

The sender of a composite data structure is unable to fill the entire data structure with meaningful values. The sender renders specific elements of the composite data as unavailable and the receiver is able to deal with the fact that

may not exist depending on the location where the information in the

An example for such a complex data structure could be an environment model where specific characteristic parts of the environment, e.g. a traffic sign may or

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

monitored by the platform health management.

c*[\(RS\\_Main\\_00001,](#page-15-9) [RS\\_Main\\_00010,](#page-15-10) [RS\\_Main\\_00011,](#page-15-11) [RS\\_Main\\_00340\)](#page-16-9)*

data structures used for communication.

environment model is captured.

software on the adaptive platform.

<span id="page-7-2"></span>**[RS\_MANI\_00031] Interaction with Crypto Software** d

operating system.

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-16-8)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00300\)](#page-15-3)*

*Type:* draft

*Dependencies:* –

8 of 20

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

The application software owns data with a certain level of confidentiality (e.g.

The application software on the *AUTOSAR adaptive platform* interacts with a web service inside or outside the vehicle. Since the web service is not necessarily prepared to talk to the application software on AUTOSAR's terms the application software needs to interact with the web service on the web service's terms. For this purpose, the application software shall be able to

cryptographically secured. For this purpose, the application software needs the ability to provide an API for the interaction with platform-level crypto software to

personally identifiable information, payment data) that needs to be

achieve the encryption of sensitive information.

<span id="page-8-2"></span>**[RS\_MANI\_00033] Interaction with web services based on the REST pattern** d

REST-based web services inside and outside the vehicle.

utilize a REST-based communication with the web service.

*Description:* The manifest shall support the definition of capabilities where application

software can declare the intended usage of service elements.

the creation of a security model for the overall functionality.

*Description:* The manifest shall support a connection between application design and

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Definition of an executable that at runtime makes a POSIX process.

The application software uses a specific ServiceInterface for its interaction with the outside world. However, the application software intends to restrict its usage of the ServiceInterface to certain elements of the ServiceInterface. This information is helpful for the definition of access control and also contributes to

*Description:* The manifest shall support the interaction of application software with

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00445\)](#page-16-10)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

<span id="page-8-0"></span>**3.1.1.2 Execution**

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting*

c*()*

9 of 20

<span id="page-8-3"></span>**[RS\_MANI\_00034] Specification of capabilities** d

<span id="page-8-1"></span>**[RS\_MANI\_00006] Support of application deployment** d

application deployment.

*Use Case:*

*Supporting*

c*()*

*Use Case:* The Execution Manager uses the manifest content to start up and configure

*Description:* The manifest shall support the configuration of an application startup that is

*Use Case:* The Execution Manager uses the manifest content to start up and shutdown each process depending on the available machine state.

The Manifest contains all necessary information about the deployment of an AUTOSAR application onto the adaptive AUTOSAR platform that is necessary for the configuration

<span id="page-9-4"></span>**[RS\_MANI\_00011] Instantiation of provided and required services in an applica-**

*Use Case:* Camera Service may be instantiated as FrontCamera and RearCamera

c*[\(RS\\_Main\\_00280,](#page-15-14) [RS\\_Main\\_00505,](#page-16-11) [RS\\_Main\\_00320,](#page-16-6) [RS\\_Main\\_01005\)](#page-16-12)*

<span id="page-9-3"></span>**[RS\_MANI\_00009] Service instance configuration on the network-level** d

— AUTOSAR CONFIDENTIAL —

The manifest shall support the instantiation of provided and required services in an application by defining service instances and assigning these to the

Each time an application is instantiated on a machine for each provided service and for each required service a service instance shall be defined. Each time a single service is used in different roles within a single application different

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Different machine states require a different set of (executed) applications.

each process individually.

c*[\(RS\\_Main\\_00320,](#page-16-6) [RS\\_Main\\_00049,](#page-15-12) [RS\\_Main\\_00050\)](#page-15-13)*

c*[\(RS\\_Main\\_00320,](#page-16-6) [RS\\_Main\\_00049,](#page-15-12) [RS\\_Main\\_00050\)](#page-15-13)*

<span id="page-9-0"></span>**3.2 Deployment Manifest Overview**

<span id="page-9-1"></span>**3.2.1 Deployment Manifest Requirements**

respective services.

instances.

instances shall be defined.

<span id="page-9-2"></span>**[RS\_MANI\_00007] Configuration of application startup behavior** d

dependent on the current machine state.

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

of the middleware.

*Type:* draft

*Dependencies:* –

*Material:* –

*Description:*

*Rationale:*

*Supporting*

10 of 20

**tion** d

*Supporting*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_01001,](#page-16-13) [RS\\_Main\\_01005\)](#page-16-12)*

mechanism.

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

11 of 20

*Supporting*

d

shall be defined.

component model.

*Description:* The manifest shall support the configuration of service instances on the

c*[\(RS\\_Main\\_00280,](#page-15-14) [RS\\_Main\\_00505,](#page-16-11) [RS\\_Main\\_00320,](#page-16-6) [RS\\_Main\\_01005\)](#page-16-12)*

c*[\(RS\\_Main\\_00280,](#page-15-14) [RS\\_Main\\_00505,](#page-16-11) [RS\\_Main\\_00320,](#page-16-6) [RS\\_Main\\_01005\)](#page-16-12)*

<span id="page-10-2"></span>**[RS\_MANI\_00014] User defined transport layer mechanisms** d

not standardized by AUTOSAR.

<span id="page-10-1"></span>**[RS\_MANI\_00024] SOME/IP transport layer mechanisms** d

several transport layer mechanisms.

deployment decisions.

mechanisms.

*Rationale:* For each service that is provided or requested on a machine a service instance

*Use Case:* Facilitate the definition of service instances without requiring the definition of a

<span id="page-10-0"></span>**[RS\_MANI\_00008] Service interface deployment to a transport layer mechanism**

*Description:* The manifest shall support the deployment of a service interface to one or

*Rationale:* Different service interfaces support different transport mechanisms because of

*Use Case:* Offering of a service interface via SOME/IP and/or user-defined transport layer

*Description:* The manifest shall support the usage of transport layer mechanisms that are

transport layers that are not standardized by AUTOSAR.

*Use Case:* Usage of shared memory based IPC transport mechanism not standardized by AUTOSAR. Interaction with DDS-based systems/ECUs.

*Description:* The manifest shall support the usage of the SOME/IP transport layer

— AUTOSAR CONFIDENTIAL —

SOME/IP transport layer mechanisms.

Adaptive AUTOSAR applications shall be able to communicate with

non-AUTOSAR applications located on the same or on remote ECUs using

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications located on remote ECUs using

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

network-level and the assignment of these service instances to a machine.

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00010\)](#page-15-10)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

12 of 20

*Use Case:* Standardized service-oriented communication.

c*[\(RS\\_Main\\_00280,](#page-15-14) [RS\\_Main\\_00505,](#page-16-11) [RS\\_Main\\_01005\)](#page-16-12)*

port number.

safe way.

channel.

authenticated way.

c*[\(RS\\_Main\\_00514,](#page-16-14) [RS\\_Main\\_00510,](#page-16-15) [RS\\_Main\\_01008\)](#page-16-16)*

*Use Case:* SOME/IP service discovery configuration.

c*[\(RS\\_Main\\_00280,](#page-15-14) [RS\\_Main\\_00505,](#page-16-11) [RS\\_Main\\_01005\)](#page-16-12)*

<span id="page-11-0"></span>**[RS\_MANI\_00028] Configuration of Safety protection** d

specified in a Service Interface.

<span id="page-11-2"></span>**[RS\_MANI\_00036] Configuration of security protection** d

specified in a Service Interface.

<span id="page-11-1"></span>**[RS\_MANI\_00019] Service discovery message exchange configuration** d

*Description:* The manifest shall provide means to configure the service discovery message exchange for the different supported transport layer mechanisms.

*Description:* The manifest shall provide means to configure the Safety protection of data

*Use Case:* Sending and receiving of End-to-End protected Events over SOME/IP.

*Description:* The manifest shall provide means to configure the security protection of data

— AUTOSAR CONFIDENTIAL —

*Use Case:* Sending and Receiving of Events over SOME/IP in an encrypted or

Service discovery messages are exchanged in the System with multicast addressing to a specific configured IP multicast address at a specific configured

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a communication path in a

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a secured communication

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-12-0"></span>**3.3 Machine Manifest Overview**

<span id="page-12-1"></span>**3.3.1 Machine Manifest Requirements**

machine.

*Use Case:* IPv4 and IPv6 configuration.

machine.

c*[\(RS\\_Main\\_00503,](#page-16-3) [RS\\_Main\\_00435\)](#page-16-17)*

c*[\(RS\\_Main\\_00002,](#page-15-1) [RS\\_Main\\_00460\)](#page-16-18)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00230\)](#page-15-15)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

13 of 20

*Supporting*

*Supporting*

<span id="page-12-4"></span>**[RS\_MANI\_00018] Network connections of the machine** d

<span id="page-12-5"></span>**[RS\_MANI\_00020] Hardware resources of the machine** d

are allocated to the machine.

<span id="page-12-2"></span>**[RS\_MANI\_00021] Description of machine states** d

*Use Case:* Application is running only in a given machine state.

<span id="page-12-3"></span>**[RS\_MANI\_00022] Adaptive Platform configuration** d

specific machine.

conditions.

*Rationale:* Configure the network connections for in-vehicle usage.

The Manifest contains all necessary information about the configuration of a machine.

*Description:* The manifest shall provide means to configure the network connections of a

*Description:* The manifest shall provide means to describe the hardware resources of a

*Use Case:* Description of available RAM. Description of available CPU power.

*Description:* The manifest shall provide means to describe available machine states. *Rationale:* Provides mechanism to define machine states for various operational

*Description:* The manifest shall provide means to configure the adaptive platform on a

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* The knowledge of existing hardware resources is essential if new applications

*Rationale:* Decision which Adaptive Modules and their respective configuration are

*Description:* The manifest shall provide means to configure the instance of a module on a

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

WatchdogManagement, but not Diagnostics.

For one dedicated Platform Instance the following Adaptive Modules are deployed: ExecutionManagment, CommunicationManagement and

deployed to a specific machine.

<span id="page-13-0"></span>**[RS\_MANI\_00023] Adaptive Module configuration** d

specific machine. *Rationale:* Configuration of Watchdog and OS.

*Use Case:* Configure the effective access role of OS.

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00002\)](#page-15-1)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00002\)](#page-15-1)*

*Supporting*

14 of 20

*Use Case:*

*Supporting*

<span id="page-14-0"></span>**3.4 System Design Overview**

<span id="page-14-1"></span>**3.4.1 System Design Requirements**

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00012\)](#page-15-17)*

c*[\(RS\\_Main\\_00161,](#page-15-16) [RS\\_Main\\_00310\)](#page-16-4)*

**and Service-Oriented communication** d

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

15 of 20

Autosar Platforms that will be used in a System.

<span id="page-14-3"></span>**[RS\_MANI\_00026] Software Component System Design** d

The AUTOSAR model description supports the software component system design for the entire vehicle with the possibility to describe all Software Components of both

AUTOSAR shall support the system (vehicle) software component design with

the possibility to describe software components of different AUTOSAR platforms (Classic Platform and Adaptive Platform) in a common model.

entire vehicle shall be supported by AUTOSAR.

an Adaptive Platform Software Component.

the Service-Oriented communication.

according to a provided mapping description.

*Use Case:* Modeling of a Classic Platform Software Component that communicates with

<span id="page-14-2"></span>**[RS\_MANI\_00029] Mapping description between Signal-based communication**

AUTOSAR shall support the communication description between Classic Platform Software Components that are available on an ECU that only supports the Signal-based communication and Adaptive Applications that only support

An application shall be able to access received Signals and map their content to service oriented communication that is used on the Adaptive Platform

Integration of an application on Adaptive platform that is communicating with a Software Component on Classic Platform that is available on an ECU that is

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

only connected to a CAN bus and sends and receives Signals.

— AUTOSAR CONFIDENTIAL —

A typical vehicle will most likely be equipped with ECUs developed on the AUTOSAR classic platform and ECUs developed on the AUTOSAR adaptive platform. Therefore a software component system design modeling for the

<span id="page-15-0"></span>**4 Requirements Tracing**

of these.

The following table references the features specified in [\[3\]](#page-17-0) and links to the fulfillments

**Feature Description Satisfied by**

high performance computing platforms

support the development of highly available

Management for running multiple applications

towards applications to implement concurrent

component model for Application Software

communication mechanisms for applications

reallocation of AUTOSAR Application Software

software systems deployed to Adaptive and / or

non-AUTOSAR software on the same ECU

runtime, for production and services purposes

communication interfaces for the onboard data exchange between ECUs with different software

support work-share in large inter and intra

— AUTOSAR CONFIDENTIAL —

interface for communication between Applications

<span id="page-15-9"></span>**[RS\_Main\_00001]** AUTOSAR shall provide a software platform for deeply embedded systems

<span id="page-15-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

<span id="page-15-10"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

related systems.

<span id="page-15-12"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

systems.

<span id="page-15-11"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-15-17"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a software platform to

<span id="page-15-13"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-15-6"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-15-4"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-15-5"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-15-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

Classic platforms.

<span id="page-15-14"></span>**[RS\_Main\_00280]** AUTOSAR shall provide standardized

platforms

16 of 20

<span id="page-15-7"></span>**[RS\_Main\_00190]** AUTOSAR shall support interoperability with

<span id="page-15-15"></span>**[RS\_Main\_00230]** AUTOSAR shall support network topologies including gateways

<span id="page-15-16"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way to describe

<span id="page-15-8"></span>**[RS\_Main\_00260]** AUTOSAR shall provide diagnostics means during

<span id="page-15-3"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

application internal control flows.

AUTOSAR AP Release 17-10

[\[RS\\_MANI\\_00032\]](#page-7-0)

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00021\]](#page-12-2) [\[RS\\_MANI\\_00022\]](#page-12-3) [\[RS\\_MANI\\_00023\]](#page-13-0)

[\[RS\\_MANI\\_00028\]](#page-11-0) [\[RS\\_MANI\\_00032\]](#page-7-0)

[\[RS\\_MANI\\_00032\]](#page-7-0)

[\[RS\\_MANI\\_00029\]](#page-14-2)

[\[RS\\_MANI\\_00006\]](#page-8-1) [\[RS\\_MANI\\_00007\]](#page-9-2)

[\[RS\\_MANI\\_00006\]](#page-8-1) [\[RS\\_MANI\\_00007\]](#page-9-2)

[\[RS\\_MANI\\_00003\]](#page-5-0)

[\[RS\\_MANI\\_00002\]](#page-5-1) [\[RS\\_MANI\\_00003\]](#page-5-0) [\[RS\\_MANI\\_00004\]](#page-4-3) [\[RS\\_MANI\\_00005\]](#page-6-0)

[\[RS\\_MANI\\_00002\]](#page-5-1)

[\[RS\\_MANI\\_00001\]](#page-4-4) [\[RS\\_MANI\\_00002\]](#page-5-1) [\[RS\\_MANI\\_00003\]](#page-5-0) [\[RS\\_MANI\\_00004\]](#page-4-3)

[\[RS\\_MANI\\_00026\]](#page-14-3)

[\[RS\\_MANI\\_00003\]](#page-5-0)

[\[RS\\_MANI\\_00018\]](#page-12-4)

[\[RS\\_MANI\\_00005\]](#page-6-0)

[\[RS\\_MANI\\_00008\]](#page-10-0) [\[RS\\_MANI\\_00009\]](#page-9-3) [\[RS\\_MANI\\_00011\]](#page-9-4) [\[RS\\_MANI\\_00019\]](#page-11-1) [\[RS\\_MANI\\_00024\]](#page-10-1)

[\[RS\\_MANI\\_00004\]](#page-4-3) [\[RS\\_MANI\\_00030\]](#page-7-1)

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-16-4"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

<span id="page-16-6"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify system

development

<span id="page-16-5"></span>**[RS\_Main\_00330]** AUTOSAR shall support the principle of information hiding

<span id="page-16-17"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-16-10"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

System level

after production

<span id="page-16-15"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure onboard communication

<span id="page-16-7"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

<span id="page-16-12"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

<span id="page-16-16"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure communication with off-board entities

<span id="page-16-14"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

dynamically

<span id="page-16-1"></span>[1] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

<span id="page-16-0"></span>**5 References**

17 of 20

<span id="page-16-2"></span>[2] Specification of Manifest

different programming languages

memory

<span id="page-16-9"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

<span id="page-16-8"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

crypto-specific HW and SW

<span id="page-16-18"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-16-3"></span>**[RS\_Main\_00503]** AUTOSAR shall provide a Software Platform that

<span id="page-16-11"></span>**[RS\_Main\_00505]** AUTOSAR support the interaction of onboard

mode management on Application, ECU and

supports adaptation of communication topology

<span id="page-16-13"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_MANI\\_00014\]](#page-10-2)

— AUTOSAR CONFIDENTIAL —

application software with offboard systems.

AUTOSAR AP Release 17-10

[\[RS\\_MANI\\_00004\]](#page-4-3) [\[RS\\_MANI\\_00026\]](#page-14-3)

[\[RS\\_MANI\\_00006\]](#page-8-1) [\[RS\\_MANI\\_00007\]](#page-9-2) [\[RS\\_MANI\\_00008\]](#page-10-0) [\[RS\\_MANI\\_00009\]](#page-9-3) [\[RS\\_MANI\\_00011\]](#page-9-4) [\[RS\\_MANI\\_00017\]](#page-5-2)

[\[RS\\_MANI\\_00002\]](#page-5-1) [\[RS\\_MANI\\_00003\]](#page-5-0)

[\[RS\\_MANI\\_00032\]](#page-7-0)

[\[RS\\_MANI\\_00020\]](#page-12-5)

[\[RS\\_MANI\\_00027\]](#page-6-1)

[\[RS\\_MANI\\_00031\]](#page-7-2)

[\[RS\\_MANI\\_00021\]](#page-12-2)

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00020\]](#page-12-5)

[\[RS\\_MANI\\_00008\]](#page-10-0) [\[RS\\_MANI\\_00009\]](#page-9-3) [\[RS\\_MANI\\_00011\]](#page-9-4) [\[RS\\_MANI\\_00019\]](#page-11-1) [\[RS\\_MANI\\_00024\]](#page-10-1)

[\[RS\\_MANI\\_00036\]](#page-11-2)

[\[RS\\_MANI\\_00016\]](#page-6-2)

[\[RS\\_MANI\\_00036\]](#page-11-2)

[\[RS\\_MANI\\_00008\]](#page-10-0) [\[RS\\_MANI\\_00009\]](#page-9-3) [\[RS\\_MANI\\_00011\]](#page-9-4) [\[RS\\_MANI\\_00014\]](#page-10-2) [\[RS\\_MANI\\_00019\]](#page-11-1) [\[RS\\_MANI\\_00024\]](#page-10-1)

[\[RS\\_MANI\\_00036\]](#page-11-2)

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-17-0"></span>[3] Main Requirements

18 of 20

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

AUTOSAR\_RS\_Main

<span id="page-18-0"></span>**6 Change History of this Document**

**version of the Document**

[\[RS\\_MANI\\_00001\]](#page-4-4) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00003\]](#page-5-0) Specification of service interfaces [\[RS\\_MANI\\_00004\]](#page-4-3) Support of application design

[\[RS\\_MANI\\_00006\]](#page-8-1) Support of application deployment

[\[RS\\_MANI\\_00007\]](#page-9-2) Configuration of application startup behavior

[\[RS\\_MANI\\_00014\]](#page-10-2) User defined transport layer mechanisms [\[RS\\_MANI\\_00015\]](#page-3-3) Definition of the nature of a manifest

[\[RS\\_MANI\\_00018\]](#page-12-4) Network connections of the machine

[\[RS\\_MANI\\_00020\]](#page-12-5) Hardware resources of the machine

[\[RS\\_MANI\\_00024\]](#page-10-1) SOME/IP transport layer mechanisms [\[RS\\_MANI\\_00025\]](#page-6-3) Definition and configuration of serialization

[\[RS\\_MANI\\_00026\]](#page-14-3) Software Component System Design [\[RS\\_MANI\\_00027\]](#page-6-1) Support for access to persistent data [\[RS\\_MANI\\_00028\]](#page-11-0) Configuration of Safety protection

Oriented communication

[\[RS\\_MANI\\_00021\]](#page-12-2) Description of machine states [\[RS\\_MANI\\_00022\]](#page-12-3) Adaptive Platform configuration [\[RS\\_MANI\\_00023\]](#page-13-0) Adaptive Module configuration

**lease 17-10**

<span id="page-18-3"></span>**6.2.1 Added Traceables in 17-10**

**Number Heading**

[\[RS\\_MANI\\_00029\]](#page-14-2)

19 of 20

[\[RS\\_MANI\\_00009\]](#page-9-3) Service instance configuration on the network-level

[\[RS\\_MANI\\_00017\]](#page-5-2) Specification of the mapping of Service Interfaces

[\[RS\\_MANI\\_00019\]](#page-11-1) Service discovery message exchange configuration

**Number Heading**

<span id="page-18-1"></span>**6.1 Change History of this Document according to the original**

[\[RS\\_MANI\\_00002\]](#page-5-1) Declaration of provided and required services in an application

[\[RS\\_MANI\\_00005\]](#page-6-0) Configuration of diagnostic capabilities of an application

[\[RS\\_MANI\\_00008\]](#page-10-0) Service interface deployment to a transport layer mechanism

[\[RS\\_MANI\\_00011\]](#page-9-4) Instantiation of provided and required services in an application

[\[RS\\_MANI\\_00016\]](#page-6-2) Usage of data types specifically on the AUTOSAR adaptive platform

**Table 6.1: Added Requirements in original Version**

<span id="page-18-2"></span>**6.2 Change History of this document according to AUTOSAR Re-**

— AUTOSAR CONFIDENTIAL —

Mapping description between Signal-based communication and Service-

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**Number Heading**

[\[RS\\_MANI\\_00031\]](#page-7-2) Interaction with Crypto Software

[\[RS\\_MANI\\_00036\]](#page-11-2) Configuration of security protection

[\[RS\\_MANI\\_00001\]](#page-4-4) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00034\]](#page-8-3) Specification of capabilities

<span id="page-19-0"></span>**6.2.2 Changed Traceables in 17-10**

<span id="page-19-1"></span>**6.2.3 Deleted Traceables in 17-10**

**Number Heading**

none

20 of 20

[\[RS\\_MANI\\_00030\]](#page-7-1) Definition of optional elements in composite data structures

**Table 6.2: Added Traceables in 17-10**

**Table 6.3: Changed Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00032\]](#page-7-0) Support for platform health management supervision [\[RS\\_MANI\\_00033\]](#page-8-2) Interaction with web services based on the REST pattern

[\[RS\\_MANI\\_00035\]](#page-4-5) Definition of an uploadable software package