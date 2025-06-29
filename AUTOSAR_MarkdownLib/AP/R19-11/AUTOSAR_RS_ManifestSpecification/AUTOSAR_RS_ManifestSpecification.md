**Document Title** Requirements on Manifest

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 29

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 712

Specification

**Document Change History**

Added requirements for • Service Versioning

Final to published

• editorial changes;

Added requirements for

• Time Synchronization

Added requirements for

• Security and Safety

• DDS

• REST

— AUTOSAR CONFIDENTIAL —

• Initial release

• Signal-To-Service Translation • Changed Document Status from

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

2 of 29

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Requirements Specification](#page-3-2) 4

[3.1 Execution Manifest Overview](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . 5 [3.1.1 Execution Manifest Requirements](#page-4-1) . . . . . . . . . . . . . . . 5 [3.1.1.1 Application Design](#page-5-0) . . . . . . . . . . . . . . . . . . . 6 [3.1.1.2 Execution](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.2 Deployment Manifest Overview](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [3.2.1 Deployment Manifest Requirements](#page-12-1) . . . . . . . . . . . . . . 13 [3.3 Machine Manifest Overview](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3.1 Machine Manifest Requirements](#page-18-1) . . . . . . . . . . . . . . . . 19 [3.4 System Design Overview](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.4.1 System Design Requirements](#page-21-1) . . . . . . . . . . . . . . . . . 22

[4 Requirements Tracing](#page-22-0) 23

[5 References](#page-24-0) 25

[6 Change History of this Document](#page-25-0) 26

[6.2 Change History of this document according to AUTOSAR Release 17-10](#page-26-0) 27 [6.2.1 Added Traceables in 17-10](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [6.2.2 Changed Traceables in 17-10](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [6.2.3 Deleted Traceables in 17-10](#page-26-3) . . . . . . . . . . . . . . . . . . 27 [6.3 Change History of this document according to AUTOSAR Release 18-03](#page-27-0) 28 [6.3.1 Added Traceables in 18-03](#page-27-1) . . . . . . . . . . . . . . . . . . . 28 [6.3.2 Changed Traceables in 18-03](#page-27-2) . . . . . . . . . . . . . . . . . . 28 [6.3.3 Deleted Traceables in 18-03](#page-27-3) . . . . . . . . . . . . . . . . . . 28 [6.4 Change History of this document according to AUTOSAR Release 18-10](#page-27-4) 28 [6.4.1 Added Traceables in 18-10](#page-27-5) . . . . . . . . . . . . . . . . . . . 28 [6.4.2 Changed Traceables in 18-10](#page-27-6) . . . . . . . . . . . . . . . . . . 28 [6.4.3 Deleted Traceables in 18-10](#page-27-7) . . . . . . . . . . . . . . . . . . 28 [6.5 Change History of this document according to AUTOSAR Release 19-03](#page-28-0) 29 [6.5.1 Added Traceables in 19-03](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [6.5.2 Changed Traceables in 19-03](#page-28-2) . . . . . . . . . . . . . . . . . . 29 [6.5.3 Deleted Traceables in 19-03](#page-28-3) . . . . . . . . . . . . . . . . . . 29 [6.6 Change History of this document according to AUTOSAR Release 19-11](#page-28-4) 29 [6.6.1 Added Traceables in 19-11](#page-28-5) . . . . . . . . . . . . . . . . . . . 29 [6.6.2 Changed Traceables in 19-11](#page-28-6) . . . . . . . . . . . . . . . . . . 29 [6.6.3 Deleted Traceables in 19-11](#page-28-7) . . . . . . . . . . . . . . . . . . 29

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[the Document](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[6.1 Change History of this Document according to the original version of](#page-25-1)

**Table of Contents**

3 of 29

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

specification.

<span id="page-3-3"></span>TPS\_ManifestSpecification [\[2\]](#page-24-2).

*Type:* draft

*Dependencies:* –

*Rationale:*

4 of 29

The Manifest is a formal specification of configuration content that ships along a given

• The Application-related Manifest can be taken to configure the deployment of software, but on the other hand, the same piece of configuration information can

• The machine-related Manifest content describes the configuration of a machine that runs an AUTOSAR adaptive platform, i.e. without any application running on

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-24-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-24-1), chapter Support

This chapter describes all requirements driving the work to define the

adaptive platform it is important to provide a proper definition.

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* Readers want to be able to fully grasp the meaning of the AUTOSAR

A unique understanding of the term "manifest" is an immediate prerequisite for the usage of a manifest. Since the term is so prominent on the AUTOSAR

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**[RS\_MANI\_00015]**{DRAFT} **Definition of the nature of a manifest** d

*Description:* The Manifest specification shall define the term "manifest".

4

The manifest contains all necessary information about an AUTOSAR application that

The Manifest specification shall support the definition of an uploadable software package such that the content of a real software configuration

An integrator takes application software delivered by software developers and executes the integration to the intended target platform. This process creates a bunch of new model elements that are required to configure the target platform such that the uploaded software can work. The integrator therefore needs a means to identify all related model content needed for configuration on the target platform. This approach also needs to be formalized in the meta-model.

**[RS\_MANI\_00035]**{DRAFT} **Definition of an uploadable software package** d

uploaded to a target platform can be formalized.

*Supporting Material:*

–

c*[\(RS\\_Main\\_00002,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

<span id="page-4-1"></span>**3.1.1 Execution Manifest Requirements**

Application.

model.

<span id="page-4-2"></span>**[RS\_MANI\_00001]**{DRAFT} **Adaptive AUTOSAR Application** d

*Description:* The Manifest specification shall be able to describe an Adaptive AUTOSAR

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The description of the Adaptive AUTOSAR Application represents the prerequisite for the creation of a manifest, i.e. the information the Adaptive Platform needs to integrate the application into the middleware and execution

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-23-1)*

*Type:* draft

*Dependencies:* –

*Rationale:*

5 of 29

<span id="page-4-0"></span>**3.1 Execution Manifest Overview**

<span id="page-4-3"></span>is necessary for the configuration of the middleware.

4

software for an instance of the *AUTOSAR adaptive platform*.

*Description:* The Manifest specification shall provide design elements that are necessary to

<span id="page-5-2"></span>**[RS\_MANI\_00002]**{DRAFT} **Declaration of provided and required services in an**

*Rationale:* A contract between service consumers and service providers needs to be

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00140,](#page-23-4) [RS\\_Main\\_00330,](#page-23-5) [RS\\_Main\\_00080\)](#page-22-2)*

<span id="page-5-1"></span>**[RS\_MANI\_00003]**{DRAFT} **Specification of service interfaces** d

*Use Case:* The declaration of services allows service consumers to discover services and

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall support the declaration of services that the application implements and uses. This shall be the only way to describe the

interaction of an application with other applications and the platform.

to use them. Only the Service description is visible to the outside world.

develop and to describe software for the Adaptive AUTOSAR platform.

*Use Case:* Software that is taken as an input for an integration step to configure the

see also definition of Adaptive Application in [\[3\]](#page-24-3)

<span id="page-5-3"></span>**[RS\_MANI\_00004]**{DRAFT} **Support of application design** d

*Rationale:* Standardized software component design description.

*Use Case:* Development of Application Software Components.

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00300,](#page-23-2) [RS\\_Main\\_00080,](#page-22-2) [RS\\_Main\\_00310\)](#page-23-3)*

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-23-1)*

<span id="page-5-0"></span>**3.1.1.1 Application Design**

–

defined.

–

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**application** d

*Description:*

*Supporting Material:*

6 of 29

*Type:* draft

*Dependencies:* –

*Description:* The Manifest specification shall allow the specification of service interfaces that

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00060,](#page-22-3) [RS\\_Main\\_00190,](#page-23-6) [RS\\_Main\\_00330,](#page-23-5) [RS\\_Main\\_-](#page-22-2)*

**[RS\_MANI\_00017]**{DRAFT} **Specification of the mapping of Service Interfaces** d

*Use Case:* Application designers and designers of external communication have different

<span id="page-6-0"></span>**[RS\_MANI\_00005]**{DRAFT} **Configuration of diagnostic capabilities of an appli-**

*Description:* The Manifest specification shall support the configuration of diagnostic

*Rationale:* Each application shall be able to describe how it interacts with the Diagnostic

*Use Case:* Description of diagnostic services the application implements and provides to

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

capabilities of an application.

the Diagnostic Management.

Management.

approaches onto granularity of service definition.

Application Design, generation of C++ proxies and skeletons from the service

The Manifest specification shall allow the specification of a mapping of service interfaces such that the granularity of service-oriented communication can be

A service interface defines the way in which an application can interact and exchange information. However, there are cases where the choice made by application developers is not met by the designers of external communication.

interface description in order to implement the service interface of an

*Rationale:* A service interface defines the way in which applications can interact and

define the service functionality.

controlled by the model author.

exchange information.

application.

–

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00320\)](#page-23-7)*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**cation** d

7 of 29

<span id="page-6-1"></span>*[00080\)](#page-22-2)*

4

<span id="page-7-0"></span>**[RS\_MANI\_00016]**{DRAFT} **Usage of data types specifically on the AUTOSAR**

natively available on the AUTOSAR adaptive platform.

*Use Case:* Usages of data types that are natively available on the AUTOSAR adaptive

**[RS\_MANI\_00039]**{DRAFT} **Usage of implementation specific data types** d

*Description:* The Manifest specification shall support the usage of implementation specific

*Use Case:* Generation of C++ proxies and skeletons from the service interface description in order to implement the service interface of an application.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**[RS\_MANI\_00025]**{DRAFT} **Definition and configuration of serialization** d

*Rationale:* An application on the AUTOSAR adaptive platform shall be able to describe the

The Manifest specification shall support the usage of data types as defined in classic AUTOSAR and shall also support additional or deviating data types

Implementation specific data types in the model correspond to data types of a supported programming language. The translation is described in the language

*Supporting Material:*

**adaptive platform** d

*Dependencies:* –

*Type:* draft

*Dependencies:* –

<span id="page-7-1"></span>c*[\(RS\\_Main\\_00513\)](#page-24-4)*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

8 of 29

*Type:* draft

–

c*[\(RS\\_Main\\_00260,](#page-23-8) [RS\\_Main\\_00080\)](#page-22-2)*

–

<span id="page-7-2"></span>c*[\(RS\\_Main\\_00002,](#page-22-1) [RS\\_Main\\_00190\)](#page-23-6)*

binding.

–

usage of data types.

data types in the model.

platform, e.g. vector or string.

*Description:* The Manifest specification shall allow to define and configure the serialization

*Rationale:* Serialization code is generated out of the service description and is linked with the application component object file to an application binary.

*Use Case:* SOME/IP serialization properties like length fields that are put in front of

*Description:* The Manifest specification shall allow application software on the *AUTOSAR adaptive Platform* to access persistently stored data.

> In many cases it is necessary to let a subset of the data managed by a given application survive a restart of either the application itself or the underlying

<span id="page-8-2"></span>**[RS\_MANI\_00027]**{DRAFT} **Support for access to persistent data** d

*Use Case:* Application software needs access to mileage counter.

<span id="page-8-1"></span>**[RS\_MANI\_00040]**{DRAFT} **Support for access to synchronized time** d

*adaptive Platform* to access synchronized time.

**[RS\_MANI\_00032]**{DRAFT} **Support for platform health management** d

software needs access to GPS time.

*Description:* The Manifest specification shall allow application software on the *AUTOSAR*

*Rationale:* Application software shall be able to interact with synchronized time bases.

*Use Case:* Application software needs access to operation hours counter. Application

c*[\(RS\\_Main\\_00010,](#page-22-4) [RS\\_Main\\_00420,](#page-23-11) [RS\\_Main\\_00514,](#page-24-5) [RS\\_Main\\_00510,](#page-24-6) [RS\\_Main\\_-](#page-23-12)*

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

in the application design.

variable data.

operating system.

–

–

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-23-9)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-23-10)*

*Type:* draft

*Dependencies:* –

<span id="page-8-0"></span>*[00491,](#page-23-12) [RS\\_Main\\_00280\)](#page-23-9)*

*Supporting Material:*

9 of 29

*Supporting Material:*

*Rationale:*

*Supporting Material:*

The Manifest specification shall provide application software on the *AUTOSAR adaptive Platform* means to interact with the platform health management

In order to allow supervision and health management of application software the application software has to provide information about the supervision,

*Use Case:* Application software needs to report its progress such that the progress can be

**[RS\_MANI\_00030]**{DRAFT} **Definition of optional elements in composite data**

*Description:* The Manifest specification shall support the configuration of optional elements for composite data structures used for communication.

the composite data structure is only partially available.

*Description:* The Manifest specification shall support the interaction of application software

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

with crypto software on the adaptive platform.

environment model is captured.

<span id="page-9-1"></span>**[RS\_MANI\_00031]**{DRAFT} **Interaction with Crypto Software** d

The sender of a composite data structure is unable to fill the entire data structure with meaningful values. The sender renders specific elements of the composite data as unavailable and the receiver is able to deal with the fact that

may not exist depending on the location where the information in the

An example for such a complex data structure could be an environment model where specific characteristic parts of the environment, e.g. a traffic sign may or

monitored by the platform health management.

<span id="page-9-0"></span>c*[\(RS\\_Main\\_00001,](#page-22-5) [RS\\_Main\\_00010,](#page-22-4) [RS\\_Main\\_00011,](#page-22-6) [RS\\_Main\\_00340\)](#page-23-13)*

*Type:* draft

*Dependencies:* –

(PHM).

–

–

checkpoints and health channels.

*Description:*

*Rationale:*

*Supporting Material:*

**structures** d

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00300\)](#page-23-2)*

*Type:* draft

*Dependencies:* –

10 of 29

*Type:* draft

*Dependencies:* –

4

**[RS\_MANI\_00033]**{DRAFT} **Interaction with web services based on the REST pat-**

*Description:* The Manifest specification shall support the interaction of application software with REST-based web services inside and outside the vehicle.

utilize a REST-based communication with the web service.

*Description:* The Manifest specification shall support the definition of capabilities where

the creation of a security model for the overall functionality.

— AUTOSAR CONFIDENTIAL —

application software can declare the intended usage of service elements.

The application software uses a specific ServiceInterface for its interaction with the outside world. However, the application software intends to restrict its usage of the ServiceInterface to certain elements of the ServiceInterface. This information is helpful for the definition of access control and also contributes to

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

achieve the encryption of sensitive information.

personally identifiable information, payment data) that needs to be

The application software owns data with a certain level of confidentiality (e.g.

The application software on the *AUTOSAR adaptive platform* interacts with a web service inside or outside the vehicle. Since the web service is not necessarily prepared to talk to the application software on AUTOSAR's terms the application software needs to interact with the web service on the web service's terms. For this purpose, the application software shall be able to

cryptographically secured. For this purpose, the application software needs the ability to provide an API for the interaction with platform-level crypto software to

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-23-9)*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

11 of 29

c*[\(RS\\_Main\\_00514\)](#page-24-5)*

**tern** d

–

–

–

<span id="page-10-0"></span>c*[\(RS\\_Main\\_00445,](#page-23-14) [RS\\_Main\\_00514,](#page-24-5) [RS\\_Main\\_00510\)](#page-24-6)*

<span id="page-10-1"></span>**[RS\_MANI\_00034]**{DRAFT} **Specification of capabilities** d

<span id="page-11-0"></span>**3.1.1.2 Execution**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

12 of 29

*Supporting Material:*

–

–

*Supporting Material:*

<span id="page-11-1"></span>**[RS\_MANI\_00006]**{DRAFT} **Support of application deployment** d

design and application deployment.

each process individually.

c*[\(RS\\_Main\\_00320,](#page-23-7) [RS\\_Main\\_00049,](#page-22-7) [RS\\_Main\\_00050\)](#page-22-8)*

c*[\(RS\\_Main\\_00320,](#page-23-7) [RS\\_Main\\_00049,](#page-22-7) [RS\\_Main\\_00050\)](#page-22-8)*

Deterministic Client.

the configuration.

<span id="page-11-4"></span>c*[\(RS\\_Main\\_00320,](#page-23-7) [RS\\_Main\\_00049,](#page-22-7) [RS\\_Main\\_00050\)](#page-22-8)*

–

<span id="page-11-3"></span>**[RS\_MANI\_00050]**{DRAFT} **Support of Deterministic Client** d

for e.g. highly automated driving.

*Description:* The Manifest specification shall support a connection between application

*Use Case:* The Execution Manager uses the manifest content to start up and configure

<span id="page-11-2"></span>**[RS\_MANI\_00007]**{DRAFT} **Configuration of application startup behavior** d

*Description:* The Manifest specification shall support the configuration of an application startup that is dependent on the current machine state. *Rationale:* Different machine states require a different set of (executed) applications.

*Use Case:* The Execution Manager uses the manifest content to start up and shutdown each process depending on the available machine state.

*Description:* The Manifest specification shall support the configuration of the so-called

*Rationale:* The Deterministic Client supports the implementation of ASIL-C/D applications

*Use Case:* The Execution Manager is able to set up the Deterministic Client according to

**[RS\_MANI\_00060]**{DRAFT} **Support of Identity and Access Management** d

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Definition of an executable that at runtime makes a POSIX process.

*Description:* The Manifest specification shall support the configuration of the so-called

*Use Case:* The IAM blocks access to specific APIs according to the configuration.

*Description:* The Manifest specification shall support the configuration of diagnostic

The interaction with the Diagnostic Manager can be quite complex if implemented directly on top of ara::com. By introducing dedicated

The Manifest contains all necessary information about the deployment of an AUTOSAR application onto the adaptive AUTOSAR platform that is necessary for the configuration

<span id="page-12-3"></span>**[RS\_MANI\_00011]**{DRAFT} **Instantiation of provided and required services in an**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

PortInterfaces for diagnostic purposes the complexity can be hidden behind the

The Identity and Access Manager supports the security concept of the

AUTOSAR adaptive platform by formalizing the access to specific APIs in terms

Identity and Access Manager (IAM).

of intended usage and actual grants.

<span id="page-12-2"></span>**[RS\_MANI\_00061]**{DRAFT} **Support of Diagnostic Interfaces** d

implementation to a large extent.

*Use Case:* Application software interacts with the Diagnostic Manager.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-23-8)*

of the middleware.

**application** d

13 of 29

–

c*[\(RS\\_Main\\_00320,](#page-23-7) [RS\\_Main\\_00514\)](#page-24-5)*

–

interfaces.

<span id="page-12-0"></span>**3.2 Deployment Manifest Overview**

<span id="page-12-1"></span>**3.2.1 Deployment Manifest Requirements**

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

The Manifest specification shall support the instantiation of provided and required services in an application by defining service instances and assigning

Each time an application is instantiated on a machine for each provided service and for each required service a service instance shall be defined. Each time a single service is used in different roles within a single application different

The Manifest specification shall support the configuration of service instances on the network-level and the assignment of these service instances to a

these to the respective services.

*Use Case:* Camera Service may be instantiated as FrontCamera and RearCamera

<span id="page-13-1"></span>c*[\(RS\\_Main\\_00280,](#page-23-9) [RS\\_Main\\_00505,](#page-23-15) [RS\\_Main\\_00320,](#page-23-7) [RS\\_Main\\_01005\)](#page-24-7)*

**[RS\_MANI\_00009]**{DRAFT} **Service instance configuration on the network-level**

*Rationale:* For each service that is provided or requested on a machine a service instance

*Use Case:* Facilitate the definition of service instances without requiring the definition of a

**[RS\_MANI\_00008]**{DRAFT} **Service interface deployment to a transport layer**

*Description:* The Manifest specification shall support the deployment of a service interface

*Rationale:* Different service interfaces support different transport mechanisms because of

*Use Case:* Offering of a service interface via SOME/IP and/or user-defined transport layer

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-13-0"></span>c*[\(RS\\_Main\\_00280,](#page-23-9) [RS\\_Main\\_00505,](#page-23-15) [RS\\_Main\\_00320,](#page-23-7) [RS\\_Main\\_01005\)](#page-24-7)*

to one or several transport layer mechanisms.

instances shall be defined.

instances.

machine.

–

shall be defined.

component model.

deployment decisions.

mechanisms.

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**mechanism** d

*Type:* draft

*Dependencies:* –

14 of 29

d

4

c*[\(RS\\_Main\\_00280,](#page-23-9) [RS\\_Main\\_00505,](#page-23-15) [RS\\_Main\\_00320,](#page-23-7) [RS\\_Main\\_01005\)](#page-24-7)*

<span id="page-14-2"></span>**[RS\_MANI\_00014]**{DRAFT} **User defined transport layer mechanisms** d

*Description:* The Manifest specification shall support the usage of transport layer mechanisms that are not standardized by AUTOSAR.

<span id="page-14-0"></span>**[RS\_MANI\_00024]**{DRAFT} **SOME/IP transport layer mechanisms** d

SOME/IP transport layer mechanisms.

<span id="page-14-1"></span>**[RS\_MANI\_00038]**{DRAFT} **DDS transport layer mechanisms** d

*Use Case:* Standardized service-oriented communication.

c*[\(RS\\_Main\\_00280,](#page-23-9) [RS\\_Main\\_00505,](#page-23-15) [RS\\_Main\\_01005\)](#page-24-7)*

mechanism.

transport layers that are not standardized by AUTOSAR.

*Use Case:* Usage of shared memory based IPC transport mechanism not standardized by

*Description:* The Manifest specification shall support the usage of the SOME/IP transport

*Description:* The Manifest specification shall support the usage of the DDS transport layer

5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications located on remote ECUs using

Adaptive AUTOSAR applications shall be able to communicate with

non-AUTOSAR applications located on the same or on remote ECUs using

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

15 of 29

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

–

AUTOSAR.

layer mechanism.

–

c*[\(RS\\_Main\\_01001,](#page-24-8) [RS\\_Main\\_01005\)](#page-24-7)*

–

4

<span id="page-15-1"></span>**[RS\_MANI\_00019]**{DRAFT} **Service discovery message exchange configuration**

The Manifest specification shall provide means to configure the service discovery message exchange for the different supported transport layer

Service discovery messages are exchanged in the System with multicast addressing to a specific configured IP multicast address at a specific configured

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a communication path in a

layer mechanisms.

c*[\(RS\\_Main\\_00280,](#page-23-9) [RS\\_Main\\_00505,](#page-23-15) [RS\\_Main\\_01005\)](#page-24-7)*

*Use Case:* Standardized DDS communication.

mechanisms.

port number.

safe way.

–

–

*Use Case:* SOME/IP service discovery configuration.

c*[\(RS\\_Main\\_00280,](#page-23-9) [RS\\_Main\\_00505,](#page-23-15) [RS\\_Main\\_01005\)](#page-24-7)*

<span id="page-15-0"></span>**[RS\_MANI\_00028]**{DRAFT} **Configuration of Safety protection** d

*Description:* The Manifest specification shall provide means to configure the Safety protection of data specified in a Service Interface.

*Use Case:* Sending and receiving of End-to-End protected Events over SOME/IP.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-15-2"></span>**[RS\_MANI\_00036]**{DRAFT} **Configuration of security protection** d

–

Adaptive AUTOSAR applications shall be able to communicate with other adaptive AUTOSAR applications located on remote ECUs using DDS transport

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

16 of 29

d

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-22-4)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

<span id="page-16-1"></span>c*[\(RS\\_Main\\_00491\)](#page-23-12)*

*Type:* draft

channel.

–

–

authenticated way.

<span id="page-16-0"></span>c*[\(RS\\_Main\\_00514,](#page-24-5) [RS\\_Main\\_00510,](#page-24-6) [RS\\_Main\\_01008\)](#page-24-9)*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

17 of 29

*Description:* The Manifest specification shall provide means to configure the security protection of data specified in a Service Interface.

*Use Case:* Sending and Receiving of Events over SOME/IP in an encrypted or

**[RS\_MANI\_00037]**{DRAFT} **Configuration of logging and tracing** d

*Rationale:* Applications shall have the possibility to send log or trace messages.

sort or filter the received logging messages.

**tion between signal-based and service-oriented communication** d

and service-oriented communication.

gateway Ecu.

platform Machine.

necessary configuration settings.

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a secured communication

The Manifest specification shall support applications that provide logging information onto the communication bus, the console, or to the file system with

meta-information into the logging message, so that clients are able to relate,

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The translation may be implemented on an Adaptive

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

therefore a translation of these two approaches has to be performed.

Application Identification from the Manifest is added as additional

**[RS\_MANI\_00063]**{DRAFT} **The Manifest specification shall support the transla-**

*Description:* The Manifest specification shall support the translation between signal-based

*Dependencies:* As an alternative the translation may be implemented on a Classic platform

5

— AUTOSAR CONFIDENTIAL —

4

<span id="page-17-0"></span>**[RS\_MANI\_00064]**{DRAFT} **Service contract version for a service interface** d

*Rationale:* Service Interface contract versioning indicates the service development over

<span id="page-17-1"></span>**[RS\_MANI\_00065]**{DRAFT} **Service contract versioning for all Transport Deploy-**

*Description:* The Manifest specification shall support the service contract versioning on the

*Rationale:* To delegate the service contract information from design phase to deployment

*Description:* The Manifest specification shall provide mechanisms to influence the service search and to block connections to particular service providers. 5

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

phase the transport deployment protocols need to support versioning.

level of transport layer deployment protocols.

*Use Case:* Support of service contract versioning of SOME/IP

<span id="page-17-2"></span>**[RS\_MANI\_00066]**{DRAFT} **Service Versioning Blacklist** d

c*[\(RS\\_Main\\_00060,](#page-22-3) [RS\\_Main\\_01002,](#page-24-11) [RS\\_Main\\_00140\)](#page-23-4)*

service to be operational at the same time.

all clients that are using this service.

c*[\(RS\\_Main\\_00060,](#page-22-3) [RS\\_Main\\_01002,](#page-24-11) [RS\\_Main\\_00140\)](#page-23-4)*

The Manifest specification shall support the definition of a service contract version number for a service interface to allow multiple versions of the same

time (meaning changes of the Service interface and/or behavior over time).

A Service Interface is extended with an additional method. The version change that indicates a backward compatible change eliminates the need of rebuilding

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

**ment Protocols** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Supporting Material:*

18 of 29

c*[\(RS\\_Main\\_00652\)](#page-24-10)*

*Type:* draft

*Dependencies:* –

–

–

–

4

The Manifest contains all necessary information about the configuration of a machine.

<span id="page-18-3"></span>**[RS\_MANI\_00018]**{DRAFT} **Network connections of the machine** d

connections of a machine.

resources of a machine.

are allocated to the machine.

<span id="page-18-2"></span>**[RS\_MANI\_00021]**{DRAFT} **Description of machine states** d

*Rationale:* Configure the network connections for in-vehicle usage.

<span id="page-18-4"></span>**[RS\_MANI\_00020]**{DRAFT} **Hardware resources of the machine** d

*Description:* The Manifest specification shall provide means to describe the hardware

*Use Case:* Description of available RAM. Description of available CPU power.

*Rationale:* The knowledge of existing hardware resources is essential if new applications

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Description:* The Manifest specification shall provide means to configure the network

*Rationale:* This feature enables last minute changes to block provider versions.

*Use Case:* Last minute changes/patches on OEM site.

c*[\(RS\\_Main\\_00060,](#page-22-3) [RS\\_Main\\_01002,](#page-24-11) [RS\\_Main\\_00140\)](#page-23-4)*

–

<span id="page-18-0"></span>**3.3 Machine Manifest Overview**

<span id="page-18-1"></span>**3.3.1 Machine Manifest Requirements**

*Use Case:* IPv4 and IPv6 configuration.

–

–

c*[\(RS\\_Main\\_00503,](#page-23-0) [RS\\_Main\\_00435\)](#page-23-17)*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00230\)](#page-23-16)*

*Type:* draft

*Dependencies:* –

*Supporting Material:*

19 of 29

*Supporting Material:*

*Supporting Material:*

*Description:* The Manifest specification shall provide means to describe available machine

*Rationale:* Provides mechanism to define machine states for various operational

*Description:* The Manifest specification shall provide means to configure the adaptive

*Rationale:* Decision which Adaptive Modules and their respective configuration are

*Description:* The Manifest specification shall provide means to configure the instance of a

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

For one dedicated Platform Instance the following Adaptive Modules are deployed: ExecutionManagment, CommunicationManagement and

*Use Case:* Application is running only in a given machine state.

**[RS\_MANI\_00022]**{DRAFT} **Adaptive Platform configuration** d

platform on a specific machine.

deployed to a specific machine.

**[RS\_MANI\_00023]**{DRAFT} **Adaptive Module configuration** d

module on a specific machine.

<span id="page-19-2"></span>**[RS\_MANI\_00041]**{DRAFT} **Configuration of function groups** d

*Rationale:* Configuration of Watchdog and OS.

*Use Case:* Configure the effective access role of OS.

HealthManagement, but not Diagnostics.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

<span id="page-19-1"></span>c*[\(RS\\_Main\\_00002\)](#page-22-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00002\)](#page-22-1)*

*Supporting Material:*

20 of 29

*Use Case:*

*Supporting Material:*

*Supporting Material:*

states.

–

<span id="page-19-0"></span>c*[\(RS\\_Main\\_00002,](#page-22-1) [RS\\_Main\\_00460\)](#page-23-18)*

–

–

conditions.

*Description:* The Manifest specification shall provide means to configure function groups

*Use Case:* Usage of function group to start and stop all diagnostic relevant applications.

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Function group states individually control starting and terminating of

that are available on a machine.

functionally coherent applications.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-23-18)*

–

*Supporting Material:*

21 of 29

<span id="page-21-0"></span>**3.4 System Design Overview**

<span id="page-21-1"></span>**3.4.1 System Design Requirements**

–

c*[\(RS\\_Main\\_00161,](#page-23-19) [RS\\_Main\\_00310\)](#page-23-3)*

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-23-11)*

*Supporting Material:*

22 of 29

Autosar Platforms that will be used in a System.

common model.

The AUTOSAR model description supports the software component system design for the entire vehicle with the possibility to describe all Software Components of both

> The Manifest specification shall support the system (vehicle) software component design with the possibility to describe software components of different AUTOSAR platforms (Classic Platform and Adaptive Platform) in a

A typical vehicle will most likely be equipped with ECUs developed on the AUTOSAR classic platform and ECUs developed on the AUTOSAR adaptive platform. Therefore a software component system design modeling for the

<span id="page-21-2"></span>**[RS\_MANI\_00026]**{DRAFT} **Software Component System Design** d

entire vehicle shall be supported by AUTOSAR.

an Adaptive Platform Software Component.

<span id="page-21-4"></span>**[RS\_MANI\_00062]**{DRAFT} **Support for Partial Networking** d

partial networks.

**nication and Service-Oriented communication** d

mechanism.

functions.

–

*Use Case:* Modeling of a Classic Platform Software Component that communicates with

*Description:* The Manifest specification shall support the definition and configuration of

*Rationale:* Power saving during vehicle operation time with the partial networking

*Use Case:* The power consumption is reduced by e.g shutting down of seat control

<span id="page-21-3"></span>**[RS\_MANI\_00029]**{DRAFT} **Mapping description between Signal-based commu-**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall support the communication description between Classic Platform Software Components that are available on an ECU that only supports the Signal-based communication and Adaptive Applications

An application shall be able to access received Signals and map their content to service oriented communication that is used on the Adaptive Platform

Integration of an application on Adaptive platform that is communicating with a Software Component on Classic Platform that is available on an ECU that is

[\[RS\\_MANI\\_00032\]](#page-8-0)

[\[RS\\_MANI\\_00032\]](#page-8-0)

[\[RS\\_MANI\\_00066\]](#page-17-2)

[\[RS\\_MANI\\_00005\]](#page-6-0)

5

— AUTOSAR CONFIDENTIAL —

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00016\]](#page-7-0) [\[RS\\_MANI\\_00021\]](#page-18-2)

[\[RS\\_MANI\\_00028\]](#page-15-0) [\[RS\\_MANI\\_00032\]](#page-8-0) [\[RS\\_MANI\\_00040\]](#page-8-1)

[\[RS\\_MANI\\_00006\]](#page-11-1) [\[RS\\_MANI\\_00007\]](#page-11-2) [\[RS\\_MANI\\_00050\]](#page-11-3)

[\[RS\\_MANI\\_00006\]](#page-11-1) [\[RS\\_MANI\\_00007\]](#page-11-2) [\[RS\\_MANI\\_00050\]](#page-11-3)

[\[RS\\_MANI\\_00003\]](#page-5-1) [\[RS\\_MANI\\_00064\]](#page-17-0) [\[RS\\_MANI\\_00065\]](#page-17-1)

[\[RS\\_MANI\\_00002\]](#page-5-2) [\[RS\\_MANI\\_00003\]](#page-5-1) [\[RS\\_MANI\\_00004\]](#page-5-3)

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00022\]](#page-19-0) [\[RS\\_MANI\\_00023\]](#page-19-1)

that only support the Service-Oriented communication.

only connected to a CAN bus and sends and receives Signals.

The following table references the requirements specified in [\[4\]](#page-24-12) and links to the fulfill-

according to a provided mapping description.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-23-19)*

ment of these.

23 of 29

–

<span id="page-22-0"></span>**4 Requirements Tracing**

<span id="page-22-5"></span>**[RS\_Main\_00001]** AUTOSAR shall provide a software

<span id="page-22-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-22-7"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-22-8"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

<span id="page-22-3"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized

<span id="page-22-2"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to

internal control flows

between Applications

Application Software

applications

systems

<span id="page-22-4"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-22-6"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

**Requirement Description Satisfied by**

platform for embedded real-time

platform for high performance computing platforms

development of reliable systems

Management for running multiple

Framework towards applications to implement concurrent application

software interface for communication

describe a component model for

development of safety related systems

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

[\[RS\\_MANI\\_00002\]](#page-5-2) [\[RS\\_MANI\\_00064\]](#page-17-0) [\[RS\\_MANI\\_00065\]](#page-17-1)

[\[RS\\_MANI\\_00001\]](#page-4-2) [\[RS\\_MANI\\_00002\]](#page-5-2) [\[RS\\_MANI\\_00003\]](#page-5-1)

[\[RS\\_MANI\\_00008\]](#page-13-0) [\[RS\\_MANI\\_00009\]](#page-13-1) [\[RS\\_MANI\\_00011\]](#page-12-3) [\[RS\\_MANI\\_00019\]](#page-15-1) [\[RS\\_MANI\\_00024\]](#page-14-0) [\[RS\\_MANI\\_00025\]](#page-7-1) [\[RS\\_MANI\\_00033\]](#page-10-0) [\[RS\\_MANI\\_00038\]](#page-14-1) [\[RS\\_MANI\\_00040\]](#page-8-1)

[\[RS\\_MANI\\_00006\]](#page-11-1) [\[RS\\_MANI\\_00007\]](#page-11-2) [\[RS\\_MANI\\_00008\]](#page-13-0) [\[RS\\_MANI\\_00009\]](#page-13-1) [\[RS\\_MANI\\_00011\]](#page-12-3) [\[RS\\_MANI\\_00017\]](#page-6-1)

[\[RS\\_MANI\\_00004\]](#page-5-3) [\[RS\\_MANI\\_00035\]](#page-4-3)

[\[RS\\_MANI\\_00026\]](#page-21-2) [\[RS\\_MANI\\_00029\]](#page-21-3)

[\[RS\\_MANI\\_00003\]](#page-5-1) [\[RS\\_MANI\\_00016\]](#page-7-0)

[\[RS\\_MANI\\_00005\]](#page-6-0) [\[RS\\_MANI\\_00061\]](#page-12-2)

[\[RS\\_MANI\\_00004\]](#page-5-3) [\[RS\\_MANI\\_00030\]](#page-9-0)

[\[RS\\_MANI\\_00004\]](#page-5-3) [\[RS\\_MANI\\_00026\]](#page-21-2)

[\[RS\\_MANI\\_00050\]](#page-11-3) [\[RS\\_MANI\\_00060\]](#page-11-4)

[\[RS\\_MANI\\_00040\]](#page-8-1) [\[RS\\_MANI\\_00062\]](#page-21-4)

[\[RS\\_MANI\\_00021\]](#page-18-2) [\[RS\\_MANI\\_00041\]](#page-19-2)

[\[RS\\_MANI\\_00037\]](#page-16-0) [\[RS\\_MANI\\_00040\]](#page-8-1)

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00020\]](#page-18-4)

[\[RS\\_MANI\\_00019\]](#page-15-1) [\[RS\\_MANI\\_00024\]](#page-14-0) [\[RS\\_MANI\\_00038\]](#page-14-1)

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00032\]](#page-8-0)

[\[RS\\_MANI\\_00020\]](#page-18-4)

[\[RS\\_MANI\\_00027\]](#page-8-2)

[\[RS\\_MANI\\_00031\]](#page-9-1)

<span id="page-23-15"></span>**[RS\_Main\_00505]** No description [\[RS\\_MANI\\_00008\]](#page-13-0) [\[RS\\_MANI\\_00009\]](#page-13-1) [\[RS\\_MANI\\_00011\]](#page-12-3)

5

— AUTOSAR CONFIDENTIAL —

4

[\[RS\\_MANI\\_00066\]](#page-17-2)

[\[RS\\_MANI\\_00018\]](#page-18-3)

**Requirement Description Satisfied by**

independent communication mechanisms for applications

deployment and reallocation of AUTOSAR Application Software

to describe software systems deployed to Adaptive and / or Classic platforms

interoperability with non-AUTOSAR

means during runtime, for production

automotive communication protocols

formats to support work-share in large inter and intra company development

Application Software design methods

continuous timing requirement analysis

software standards and consolidate de-facto standards for basic software

<span id="page-23-5"></span>**[RS\_Main\_00330]** No description [\[RS\\_MANI\\_00002\]](#page-5-2) [\[RS\\_MANI\\_00003\]](#page-5-1)

specify system development

topologies including gateways

and services purposes

<span id="page-23-4"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-23-19"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way

<span id="page-23-6"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

software

<span id="page-23-16"></span>**[RS\_Main\_00230]** AUTOSAR shall support network

<span id="page-23-8"></span>**[RS\_Main\_00260]** AUTOSAR shall provide diagnostics

<span id="page-23-9"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized

<span id="page-23-2"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange

<span id="page-23-3"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-23-7"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

<span id="page-23-13"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-23-11"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-23-17"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-23-10"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile memory

<span id="page-23-14"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

<span id="page-23-18"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-23-12"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging

<span id="page-23-0"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

24 of 29

software at runtime.

crypto-specific HW and SW

to organize mode management on Application, ECU and System level

communication and application

groups

<span id="page-23-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

[\[RS\\_MANI\\_00031\]](#page-9-1) [\[RS\\_MANI\\_00036\]](#page-15-2) [\[RS\\_MANI\\_00040\]](#page-8-1)

[\[RS\\_MANI\\_00031\]](#page-9-1) [\[RS\\_MANI\\_00034\]](#page-10-1) [\[RS\\_MANI\\_00036\]](#page-15-2)

[\[RS\\_MANI\\_00064\]](#page-17-0) [\[RS\\_MANI\\_00065\]](#page-17-1) [\[RS\\_MANI\\_00066\]](#page-17-2)

[\[RS\\_MANI\\_00008\]](#page-13-0) [\[RS\\_MANI\\_00009\]](#page-13-1) [\[RS\\_MANI\\_00011\]](#page-12-3) [\[RS\\_MANI\\_00014\]](#page-14-2) [\[RS\\_MANI\\_00019\]](#page-15-1) [\[RS\\_MANI\\_00024\]](#page-14-0)

[\[RS\\_MANI\\_00040\]](#page-8-1) [\[RS\\_MANI\\_00060\]](#page-11-4)

4

**Table 4.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00039\]](#page-7-2)

[\[RS\\_MANI\\_00063\]](#page-16-1)

[\[RS\\_MANI\\_00014\]](#page-14-2)

[\[RS\\_MANI\\_00038\]](#page-14-1)

[\[RS\\_MANI\\_00036\]](#page-15-2)

**Requirement Description Satisfied by**

bindings for different programming

development of secure systems

service-oriented communication

communication paths dynamically

communication with off-board entities

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

between signal-based and service-oriented communication

onboard communication

<span id="page-24-6"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure

<span id="page-24-4"></span>**[RS\_Main\_00513]** AUTOSAR shall support language

languages

<span id="page-24-10"></span>**[RS\_Main\_00652]** AUTOSAR shall support the translation

<span id="page-24-8"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication

<span id="page-24-5"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-24-11"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-24-7"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

<span id="page-24-0"></span>**5 References**

<span id="page-24-3"></span>[3] Glossary

25 of 29

<span id="page-24-1"></span>[1] Standardization Template

<span id="page-24-2"></span>[2] Specification of Manifest

<span id="page-24-12"></span>[4] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TR\_Glossary

<span id="page-24-9"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

<span id="page-25-0"></span>**6 Change History of this Document**

**version of the Document**

[\[RS\\_MANI\\_00001\]](#page-4-2) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00003\]](#page-5-1) Specification of service interfaces [\[RS\\_MANI\\_00004\]](#page-5-3) Support of application design

[\[RS\\_MANI\\_00006\]](#page-11-1) Support of application deployment

[\[RS\\_MANI\\_00007\]](#page-11-2) Configuration of application startup behavior

[\[RS\\_MANI\\_00014\]](#page-14-2) User defined transport layer mechanisms [\[RS\\_MANI\\_00015\]](#page-3-3) Definition of the nature of a manifest

[\[RS\\_MANI\\_00018\]](#page-18-3) Network connections of the machine

[\[RS\\_MANI\\_00020\]](#page-18-4) Hardware resources of the machine

[\[RS\\_MANI\\_00024\]](#page-14-0) SOME/IP transport layer mechanisms [\[RS\\_MANI\\_00025\]](#page-7-1) Definition and configuration of serialization

[\[RS\\_MANI\\_00021\]](#page-18-2) Description of machine states [\[RS\\_MANI\\_00022\]](#page-19-0) Adaptive Platform configuration [\[RS\\_MANI\\_00023\]](#page-19-1) Adaptive Module configuration

26 of 29

[\[RS\\_MANI\\_00009\]](#page-13-1) Service instance configuration on the network-level

[\[RS\\_MANI\\_00017\]](#page-6-1) Specification of the mapping of Service Interfaces

[\[RS\\_MANI\\_00019\]](#page-15-1) Service discovery message exchange configuration

**Number Heading**

<span id="page-25-1"></span>**6.1 Change History of this Document according to the original**

[\[RS\\_MANI\\_00002\]](#page-5-2) Declaration of provided and required services in an application

[\[RS\\_MANI\\_00005\]](#page-6-0) Configuration of diagnostic capabilities of an application

[\[RS\\_MANI\\_00008\]](#page-13-0) Service interface deployment to a transport layer mechanism

[\[RS\\_MANI\\_00011\]](#page-12-3) Instantiation of provided and required services in an application

[\[RS\\_MANI\\_00016\]](#page-7-0) Usage of data types specifically on the AUTOSAR adaptive platform

**Table 6.1: Added Requirements in original Version**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-26-0"></span>**6.2 Change History of this document according to AUTOSAR Re-**

**Table 6.2: Added Traceables in 17-10**

**Table 6.3: Changed Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

Mapping description between Signal-based communication and Service-

**lease 17-10**

<span id="page-26-1"></span>**6.2.1 Added Traceables in 17-10**

[\[RS\\_MANI\\_00026\]](#page-21-2) Software Component System Design [\[RS\\_MANI\\_00027\]](#page-8-2) Support for access to persistent data [\[RS\\_MANI\\_00028\]](#page-15-0) Configuration of Safety protection

[\[RS\\_MANI\\_00031\]](#page-9-1) Interaction with Crypto Software

[\[RS\\_MANI\\_00036\]](#page-15-2) Configuration of security protection

[\[RS\\_MANI\\_00001\]](#page-4-2) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00034\]](#page-10-1) Specification of capabilities

<span id="page-26-2"></span>**6.2.2 Changed Traceables in 17-10**

<span id="page-26-3"></span>**6.2.3 Deleted Traceables in 17-10**

**Number Heading**

none

27 of 29

Oriented communication

[\[RS\\_MANI\\_00032\]](#page-8-0) Support for platform health management supervision [\[RS\\_MANI\\_00033\]](#page-10-0) Interaction with web services based on the REST pattern

[\[RS\\_MANI\\_00035\]](#page-4-3) Definition of an uploadable software package

[\[RS\\_MANI\\_00030\]](#page-9-0) Definition of optional elements in composite data structures

**Number Heading**

[\[RS\\_MANI\\_00029\]](#page-21-3)

<span id="page-27-0"></span>**6.3 Change History of this document according to AUTOSAR Re-**

**Table 6.4: Added Traceables in 18-03**

**Table 6.5: Changed Traceables in 18-03**

<span id="page-27-4"></span>**6.4 Change History of this document according to AUTOSAR Re-**

**Table 6.6: Added Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**lease 18-03**

<span id="page-27-1"></span>**6.3.1 Added Traceables in 18-03**

<span id="page-27-2"></span>**6.3.2 Changed Traceables in 18-03**

<span id="page-27-3"></span>**6.3.3 Deleted Traceables in 18-03**

**Number Heading**

**lease 18-10**

<span id="page-27-5"></span>**6.4.1 Added Traceables in 18-10**

<span id="page-27-6"></span>**6.4.2 Changed Traceables in 18-10**

<span id="page-27-7"></span>**6.4.3 Deleted Traceables in 18-10**

[\[RS\\_MANI\\_00050\]](#page-11-3) Support of Deterministic Client

**Number Heading**

none

none

none

28 of 29

[\[RS\\_MANI\\_00037\]](#page-16-0) Configuration of logging and tracing [\[RS\\_MANI\\_00038\]](#page-14-1) DDS transport layer mechanisms

[\[RS\\_MANI\\_00041\]](#page-19-2) Configuration of function groups

[\[RS\\_MANI\\_00039\]](#page-7-2) Usage of implementation specific data types [\[RS\\_MANI\\_00040\]](#page-8-1) Support for access to synchronized time

[\[RS\\_MANI\\_00014\]](#page-14-2) User defined transport layer mechanisms

**Number Heading**

<span id="page-28-0"></span>**6.5 Change History of this document according to AUTOSAR Re-**

**Table 6.7: Added Traceables in 19-03**

<span id="page-28-4"></span>**6.6 Change History of this document according to AUTOSAR Re-**

and service-oriented communication

[\[RS\\_MANI\\_00065\]](#page-17-1) Service contract versioning for all Transport Deployment Protocols

**Table 6.8: Added Traceables in 19-11**

— AUTOSAR CONFIDENTIAL —

[\[RS\\_MANI\\_00064\]](#page-17-0) Service contract version for a service interface

[\[RS\\_MANI\\_00066\]](#page-17-2) Service Versioning Blacklist

<span id="page-28-6"></span>**6.6.2 Changed Traceables in 19-11**

<span id="page-28-7"></span>**6.6.3 Deleted Traceables in 19-11**

The Manifest specification shall support the translation between signal-based

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**lease 19-03**

<span id="page-28-1"></span>**6.5.1 Added Traceables in 19-03**

<span id="page-28-2"></span>**6.5.2 Changed Traceables in 19-03**

<span id="page-28-3"></span>**6.5.3 Deleted Traceables in 19-03**

**lease 19-11**

<span id="page-28-5"></span>**6.6.1 Added Traceables in 19-11**

**Number Heading**

[\[RS\\_MANI\\_00063\]](#page-16-1)

none

none

none

none

29 of 29

[\[RS\\_MANI\\_00060\]](#page-11-4) Support of Identity and Access Management

[\[RS\\_MANI\\_00061\]](#page-12-2) Support of Diagnostic Interfaces [\[RS\\_MANI\\_00062\]](#page-21-4) Support for Partial Networking

**Number Heading**