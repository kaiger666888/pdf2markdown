**Document Title** Requirements on Manifest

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

**Document Identification No** 712

Specification

**Document Change History**

Added requirement for

Removed requirement for

Added requirements for

Added requirements for • Service Versioning

Final to published

• editorial changes;

Added requirements for

• Time Synchronization

• DDS

1 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

• Raw Data Stream Deployment

• Signal-To-Service Translation • Changed Document Status from

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

• Configuration of logging and tracing

• Configuration of function groups

• SOVD

• REST

• Software Component System Design

Added requirements for

• Signal-based communication

• Security and Safety

• REST

2 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

• Initial release

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Requirements Specification](#page-7-0) 8

[3.1 Execution Manifest Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.1.1 Execution Manifest Requirements](#page-8-0) . . . . . . . . . . . . . . . 9 [3.1.1.1 Application Design](#page-9-0) . . . . . . . . . . . . . . . . . . . 10 [3.1.1.2 Execution](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.2 Deployment Manifest Overview](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [3.2.1 Deployment Manifest Requirements](#page-16-0) . . . . . . . . . . . . . . 17 [3.3 Machine Manifest Overview](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.3.1 Machine Manifest Requirements](#page-22-1) . . . . . . . . . . . . . . . . 23 [3.4 System Design Overview](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [3.4.1 System Design Requirements](#page-25-1) . . . . . . . . . . . . . . . . . 26

[4 Requirements Tracing](#page-27-0) 28

[5 References](#page-29-0) 30

[6 Change History of this Document](#page-30-0) 31

[6.2 Change History of this document according to AUTOSAR Release 17-10](#page-31-0) 32 [6.2.1 Added Traceables in 17-10](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [6.2.2 Changed Traceables in 17-10](#page-31-2) . . . . . . . . . . . . . . . . . . 32 [6.2.3 Deleted Traceables in 17-10](#page-31-3) . . . . . . . . . . . . . . . . . . 32 [6.3 Change History of this document according to AUTOSAR Release 18-03](#page-32-0) 33 [6.3.1 Added Traceables in 18-03](#page-32-1) . . . . . . . . . . . . . . . . . . . 33 [6.3.2 Changed Traceables in 18-03](#page-32-2) . . . . . . . . . . . . . . . . . . 33 [6.3.3 Deleted Traceables in 18-03](#page-32-3) . . . . . . . . . . . . . . . . . . 33 [6.4 Change History of this document according to AUTOSAR Release 18-10](#page-32-4) 33 [6.4.1 Added Traceables in 18-10](#page-32-5) . . . . . . . . . . . . . . . . . . . 33 [6.4.2 Changed Traceables in 18-10](#page-32-6) . . . . . . . . . . . . . . . . . . 33 [6.4.3 Deleted Traceables in 18-10](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [6.5 Change History of this document according to AUTOSAR Release 19-03](#page-33-1) 34 [6.5.1 Added Traceables in 19-03](#page-33-2) . . . . . . . . . . . . . . . . . . . 34 [6.5.2 Changed Traceables in 19-03](#page-33-3) . . . . . . . . . . . . . . . . . . 34 [6.5.3 Deleted Traceables in 19-03](#page-33-4) . . . . . . . . . . . . . . . . . . 34 [6.6 Change History of this document according to AUTOSAR Release 19-11](#page-33-5) 34 [6.6.1 Added Traceables in 19-11](#page-33-6) . . . . . . . . . . . . . . . . . . . 34 [6.6.2 Changed Traceables in 19-11](#page-34-0) . . . . . . . . . . . . . . . . . . 35 [6.6.3 Deleted Traceables in 19-11](#page-34-1) . . . . . . . . . . . . . . . . . . 35

4 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[the Document](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[6.1 Change History of this Document according to the original version of](#page-30-1)

**Contents**

[6.7 Change History of this document according to AUTOSAR Release](#page-34-2)

[6.8 Change History of this document according to AUTOSAR Release](#page-34-6)

[6.9 Change History of this document according to AUTOSAR Release](#page-35-2)

5 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[R20-11](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.7.1 Added Traceables in R20-11](#page-34-3) . . . . . . . . . . . . . . . . . . 35 [6.7.2 Changed Traceables in R20-11](#page-34-4) . . . . . . . . . . . . . . . . . 35 [6.7.3 Deleted Traceables in R20-11](#page-34-5) . . . . . . . . . . . . . . . . . 35

[R21-11](#page-34-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.8.1 Added Traceables in R21-11](#page-34-7) . . . . . . . . . . . . . . . . . . 35 [6.8.2 Changed Traceables in R21-11](#page-35-0) . . . . . . . . . . . . . . . . . 36 [6.8.3 Deleted Traceables in R21-11](#page-35-1) . . . . . . . . . . . . . . . . . 36

[R22-11](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.9.1 Added Traceables in R22-11](#page-35-3) . . . . . . . . . . . . . . . . . . 36 [6.9.2 Changed Traceables in R22-11](#page-35-4) . . . . . . . . . . . . . . . . . 36 [6.9.3 Deleted Traceables in R22-11](#page-36-0) . . . . . . . . . . . . . . . . . 37

<span id="page-5-0"></span>**1 Scope of Document**

the machine.

This document specifies requirements on the Manifest of the Adaptive Platform.

piece of software and is used to deploy the software in the field.

The Manifest content can be divided into two areas:

also be used in the design of the software.

The Manifest is a formal specification of configuration content that ships along a given

• The Application-related Manifest can be taken to configure the deployment of software, but on the other hand, the same piece of configuration information can

• The machine-related Manifest content describes the configuration of a machine that runs an AUTOSAR adaptive platform, i.e. without any application running on

6 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-6-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-29-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-29-1), chapter Support

7 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-7-0"></span>**3 Requirements Specification**

specification.

–

c*[\(RS\\_Main\\_00002,](#page-27-1) [RS\\_Main\\_00503\)](#page-28-0)*

–

<span id="page-7-1"></span>**3.1 Execution Manifest Overview**

is necessary for the configuration of the middleware.

TPS\_ManifestSpecification [\[2\]](#page-29-2).

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-27-2)*

*Dependencies:* –

*Dependencies:* –

This chapter describes all requirements driving the work to define the

adaptive platform it is important to provide a proper definition.

The manifest contains all necessary information about an AUTOSAR application that

8 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall support the definition of an uploadable software package such that the content of a real software configuration

An integrator takes application software delivered by software developers and executes the integration to the intended target platform. This process creates a bunch of new model elements that are required to configure the target platform such that the uploaded software can work. The integrator therefore needs a means to identify all related model content needed for configuration on the target platform. This approach also needs to be formalized in the meta-model.

<span id="page-7-3"></span>**[RS\_MANI\_00035]**{DRAFT} **Definition of an uploadable software package** d

uploaded to a target platform can be formalized.

*Use Case:* Readers want to be able to fully grasp the meaning of the AUTOSAR

A unique understanding of the term "manifest" is an immediate prerequisite for the usage of a manifest. Since the term is so prominent on the AUTOSAR

<span id="page-7-2"></span>**[RS\_MANI\_00015]**{DRAFT} **Definition of the nature of a manifest** d

*Description:* The Manifest specification shall define the term "manifest".

<span id="page-8-0"></span>**3.1.1 Execution Manifest Requirements**

Application.

model.

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-27-2)*

<span id="page-8-1"></span>**[RS\_MANI\_00001]**{DRAFT} **Adaptive AUTOSAR Application** d

*Description:* The Manifest specification shall be able to describe an Adaptive AUTOSAR

*Use Case:* Software that is taken as an input for an integration step to configure the

see also definition of Adaptive Application in [\[3\]](#page-29-3)

software for an instance of the *AUTOSAR adaptive platform*.

9 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The description of the Adaptive AUTOSAR Application represents the prerequisite for the creation of a manifest, i.e. the information the Adaptive Platform needs to integrate the application into the middleware and execution

<span id="page-9-0"></span>**3.1.1.1 Application Design**

–

defined.

–

c*[\(RS\\_Main\\_00150,](#page-27-2) [RS\\_Main\\_00080\)](#page-27-4)*

*Dependencies:* –

*Supporting Material:*

**application** d

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-9-3"></span>**[RS\_MANI\_00004]**{DRAFT} **Support of application design** d

*Rationale:* Standardized software component design description.

*Use Case:* Development of Application Software Components.

c*[\(RS\\_Main\\_00150,](#page-27-2) [RS\\_Main\\_00300,](#page-27-3) [RS\\_Main\\_00080,](#page-27-4) [RS\\_Main\\_00310\)](#page-27-5)*

*Description:* The Manifest specification shall provide design elements that are necessary to

<span id="page-9-2"></span>**[RS\_MANI\_00002]**{DRAFT} **Declaration of provided and required services in an**

*Rationale:* A contract between service consumers and service providers needs to be

<span id="page-9-1"></span>**[RS\_MANI\_00003]**{DRAFT} **Specification of service interfaces** d

define the service functionality.

exchange information.

application.

–

*Use Case:* The declaration of services allows service consumers to discover services and

*Description:* The Manifest specification shall allow the specification of service interfaces that

10 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* A service interface defines the way in which applications can interact and

c*[\(RS\\_Main\\_00150,](#page-27-2) [RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_00190,](#page-27-7) [RS\\_Main\\_00080\)](#page-27-4)*

The Manifest specification shall support the declaration of services that the application implements and uses. This shall be the only way to describe the

interaction of an application with other applications and the platform.

to use them. Only the Service description is visible to the outside world.

Application Design, generation of C++ proxies and skeletons from the service

interface description in order to implement the service interface of an

develop and to describe software for the Adaptive AUTOSAR platform.

<span id="page-10-2"></span>**[RS\_MANI\_00017]**{DRAFT} **Specification of the mapping of Service Interfaces** d

*Use Case:* Application designers and designers of external communication have different

<span id="page-10-1"></span>**[RS\_MANI\_00005]**{DRAFT} **Configuration of diagnostic capabilities of an appli-**

approaches onto granularity of service definition.

*Description:* The Manifest specification shall support the configuration of diagnostic

*Rationale:* Each application shall be able to describe how it interacts with the Diagnostic

*Use Case:* Description of diagnostic services the application implements and provides to

<span id="page-10-0"></span>**[RS\_MANI\_00016]**{DRAFT} **Usage of data types specifically on the AUTOSAR**

natively available on the AUTOSAR adaptive platform.

*Use Case:* Usages of data types that are natively available on the AUTOSAR adaptive

*Rationale:* An application on the AUTOSAR adaptive platform shall be able to describe the

11 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall support the usage of data types as defined in classic AUTOSAR and shall also support additional or deviating data types

controlled by the model author.

capabilities of an application.

the Diagnostic Management.

usage of data types.

platform, e.g. vector or string.

Management.

–

c*[\(RS\\_Main\\_00260,](#page-27-9) [RS\\_Main\\_00080\)](#page-27-4)*

–

c*[\(RS\\_Main\\_00002,](#page-27-1) [RS\\_Main\\_00190\)](#page-27-7)*

The Manifest specification shall allow the specification of a mapping of service interfaces such that the granularity of service-oriented communication can be

A service interface defines the way in which an application can interact and exchange information. However, there are cases where the choice made by application developers is not met by the designers of external communication.

*Description:*

*Rationale:*

*Supporting Material:*

**cation** d

*Dependencies:* –

c*[\(RS\\_Main\\_00320\)](#page-27-8)*

*Dependencies:* –

**adaptive platform** d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

–

<span id="page-11-2"></span>**[RS\_MANI\_00039]**{DRAFT} **Usage of implementation specific data types** d

data types in the model.

in the application design.

variable data.

operating system.

–

–

binding.

–

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-27-10)*

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-28-1)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:* The Manifest specification shall support the usage of implementation specific

*Use Case:* Generation of C++ proxies and skeletons from the service interface description in order to implement the service interface of an application.

<span id="page-11-0"></span>**[RS\_MANI\_00025]**{DRAFT} **Definition and configuration of serialization** d

*Description:* The Manifest specification shall allow to define and configure the serialization

*Rationale:* Serialization code is generated out of the service description and is linked with the application component object file to an application binary.

*Use Case:* SOME/IP serialization properties like length fields that are put in front of

*Description:* The Manifest specification shall allow application software on the *AUTOSAR adaptive Platform* to access persistently stored data.

12 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

In many cases it is necessary to let a subset of the data managed by a given application survive a restart of either the application itself or the underlying

<span id="page-11-1"></span>**[RS\_MANI\_00027]**{DRAFT} **Support for access to persistent data** d

*Use Case:* Application software needs access to mileage counter.

Implementation specific data types in the model correspond to data types of a supported programming language. The translation is described in the language

<span id="page-12-1"></span>**[RS\_MANI\_00040]**{DRAFT} **Support for access to synchronized time** d

*adaptive Platform* to access synchronized time.

<span id="page-12-0"></span>**[RS\_MANI\_00032]**{DRAFT} **Support for platform health management** d

software needs access to GPS time.

checkpoints and health channels.

*Dependencies:* –

*[00491,](#page-28-4) [RS\\_Main\\_00280\)](#page-27-10)*

–

(PHM).

–

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**structures** d

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00300\)](#page-27-3)*

*Dependencies:* –

*Dependencies:* –

*Description:* The Manifest specification shall allow application software on the *AUTOSAR*

*Rationale:* Application software shall be able to interact with synchronized time bases.

*Use Case:* Application software needs access to operation hours counter. Application

c*[\(RS\\_Main\\_00010,](#page-27-11) [RS\\_Main\\_00420,](#page-27-12) [RS\\_Main\\_00514,](#page-28-2) [RS\\_Main\\_00510,](#page-28-3) [RS\\_Main\\_-](#page-28-4)*

*Use Case:* Application software needs to report its progress such that the progress can be

<span id="page-12-2"></span>**[RS\_MANI\_00030]**{DRAFT} **Definition of optional elements in composite data**

*Description:* The Manifest specification shall support the configuration of optional elements for composite data structures used for communication.

the composite data structure is only partially available.

environment model is captured.

The sender of a composite data structure is unable to fill the entire data structure with meaningful values. The sender renders specific elements of the composite data as unavailable and the receiver is able to deal with the fact that

may not exist depending on the location where the information in the

13 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

An example for such a complex data structure could be an environment model where specific characteristic parts of the environment, e.g. a traffic sign may or

monitored by the platform health management.

c*[\(RS\\_Main\\_00001,](#page-27-13) [RS\\_Main\\_00010,](#page-27-11) [RS\\_Main\\_00011,](#page-27-14) [RS\\_Main\\_00340\)](#page-27-15)*

The Manifest specification shall provide application software on the *AUTOSAR adaptive Platform* means to interact with the platform health management

In order to allow supervision and health management of application software the application software has to provide information about the supervision,

<span id="page-13-0"></span>**[RS\_MANI\_00031]**{DRAFT} **Interaction with Crypto Software** d

*Dependencies:* –

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00514\)](#page-28-2)*

–

–

c*[\(RS\\_Main\\_00445,](#page-28-5) [RS\\_Main\\_00514,](#page-28-2) [RS\\_Main\\_00510\)](#page-28-3)*

<span id="page-13-1"></span>**[RS\_MANI\_00034]**{DRAFT} **Specification of intents** d

*Use Case:*

*Supporting Material:*

*Description:* The Manifest specification shall support the interaction of application software

The application software owns data with a certain level of confidentiality (e.g.

application software can declare the intended usage of service elements.

The application software uses a specific ServiceInterface for its interaction with the outside world. However, the application software intends to restrict its usage of the ServiceInterface to certain elements of the ServiceInterface. This information is helpful for the definition of access control and also contributes to

cryptographically secured. For this purpose, the application software needs the ability to provide an API for the interaction with platform-level crypto software to

personally identifiable information, payment data) that needs to be

with crypto software on the adaptive platform.

achieve the encryption of sensitive information.

*Description:* The Manifest specification shall support the definition of intents where

the creation of a security model for the overall functionality.

14 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-14-3"></span>**[RS\_MANI\_00068]**{DRAFT} **Support for security event reporting interface defini-**

*Rationale:* Detection and reporting of possible security events is a security feature with high market need due to future legal enforcements.

*Use Case:* Detection and reporting of a malicious network intruder.

<span id="page-14-1"></span>**[RS\_MANI\_00006]**{DRAFT} **Support of application deployment** d

design and application deployment.

each process individually.

c*[\(RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_00049,](#page-27-16) [RS\\_Main\\_00050\)](#page-27-17)*

c*[\(RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_00049,](#page-27-16) [RS\\_Main\\_00050\)](#page-27-17)*

*Description:* The Manifest specification shall support a connection between application

*Use Case:* The Execution Manager uses the manifest content to start up and configure

<span id="page-14-2"></span>**[RS\_MANI\_00007]**{DRAFT} **Configuration of application startup behavior** d

*Description:* The Manifest specification shall support the configuration of an application startup that is dependent on the current machine state. *Rationale:* Different machine states require a different set of (executed) applications.

*Use Case:* The Execution Manager uses the manifest content to start up and shutdown each process depending on the available machine state.

15 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Definition of an executable that at runtime makes a POSIX process.

The Manifest specification shall support the configuration of service interfaces to report security events to the Intrusion Detection System Manager. These

interfaces shall be usable by both application and platform software.

**tions** d

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-28-2)*

<span id="page-14-0"></span>**3.1.1.2 Execution**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

–

–

<span id="page-15-1"></span>**[RS\_MANI\_00050]**{DRAFT} **Support of Deterministic Client** d

for e.g. highly automated driving.

Identity and Access Manager (IAM).

of intended usage and actual grants.

<span id="page-15-2"></span>**[RS\_MANI\_00061]**{DRAFT} **Support of Diagnostic Interfaces** d

implementation to a large extent.

*Use Case:* Application software interacts with the Diagnostic Manager.

Deterministic Client.

the configuration.

c*[\(RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_00049,](#page-27-16) [RS\\_Main\\_00050\)](#page-27-17)*

–

–

c*[\(RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_00514\)](#page-28-2)*

–

interfaces.

<span id="page-15-0"></span>**3.2 Deployment Manifest Overview**

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-27-9)*

of the middleware.

*Dependencies:* –

*Description:* The Manifest specification shall support the configuration of the so-called

*Rationale:* The Deterministic Client supports the implementation of ASIL-C/D applications

*Use Case:* The Execution Manager is able to set up the Deterministic Client according to

<span id="page-15-3"></span>**[RS\_MANI\_00060]**{DRAFT} **Support of Identity and Access Management** d

*Description:* The Manifest specification shall support the configuration of the so-called

*Use Case:* The IAM blocks access to specific APIs according to the configuration.

*Description:* The Manifest specification shall support the configuration of diagnostic

The Identity and Access Manager supports the security concept of the

The interaction with the Diagnostic Manager can be quite complex if implemented directly on top of ara::com. By introducing dedicated

The Manifest contains all necessary information about the deployment of an AUTOSAR application onto the adaptive AUTOSAR platform that is necessary for the configuration

16 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

PortInterfaces for diagnostic purposes the complexity can be hidden behind the

AUTOSAR adaptive platform by formalizing the access to specific APIs in terms

<span id="page-16-0"></span>**3.2.1 Deployment Manifest Requirements**

instances.

–

these to the respective services.

instances shall be defined.

c*[\(RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_01005\)](#page-28-6)*

**application** d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-16-1"></span>**[RS\_MANI\_00011]**{DRAFT} **Instantiation of provided and required services in an**

*Use Case:* Camera Service may be instantiated as FrontCamera and RearCamera

17 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall support the instantiation of provided and required services in an application by defining service instances and assigning

Each time an application is instantiated on a machine for each provided service and for each required service a service instance shall be defined. Each time a single service is used in different roles within a single application different

<span id="page-17-1"></span>**[RS\_MANI\_00009]**{DRAFT} **Service instance configuration on the network-level** d

*Rationale:* For each service that is provided or requested on a machine a service instance

*Use Case:* Facilitate the definition of service instances without requiring the definition of a

<span id="page-17-0"></span>**[RS\_MANI\_00008]**{DRAFT} **Service interface deployment to a transport layer**

*Description:* The Manifest specification shall support the deployment of a service interface

*Rationale:* Different service interfaces support different transport mechanisms because of

*Use Case:* Offering of a service interface via SOME/IP and/or user-defined transport layer

Adaptive AUTOSAR applications shall be able to communicate with

non-AUTOSAR applications located on the same or on remote ECUs using

to one or several transport layer mechanisms.

<span id="page-17-2"></span>**[RS\_MANI\_00014]**{DRAFT} **User defined transport layer mechanisms** d

*Description:* The Manifest specification shall support the usage of transport layer mechanisms that are not standardized by AUTOSAR.

transport layers that are not standardized by AUTOSAR.

*Use Case:* Usage of shared memory based IPC transport mechanism not standardized by

18 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall support the configuration of service instances on the network-level and the assignment of these service instances to a

*Description:*

*Supporting Material:*

**mechanism** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

machine.

–

shall be defined.

component model.

c*[\(RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_01005\)](#page-28-6)*

deployment decisions.

c*[\(RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_01005\)](#page-28-6)*

mechanisms.

AUTOSAR.

–

c*[\(RS\\_Main\\_01001,](#page-28-7) [RS\\_Main\\_01005\)](#page-28-6)*

–

<span id="page-18-1"></span>**[RS\_MANI\_00024]**{DRAFT} **SOME/IP transport layer mechanisms** d

SOME/IP transport layer mechanisms.

<span id="page-18-2"></span>**[RS\_MANI\_00038]**{DRAFT} **DDS transport layer mechanisms** d

*Use Case:* Standardized service-oriented communication.

layer mechanism.

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

–

c*[\(RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_01005\)](#page-28-6)*

–

c*[\(RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_01005\)](#page-28-6)*

–

c*[\(RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_01005\)](#page-28-6)*

mechanism.

layer mechanisms.

*Use Case:* Standardized DDS communication.

mechanisms.

port number.

*Use Case:* SOME/IP service discovery configuration.

*Description:* The Manifest specification shall support the usage of the SOME/IP transport

*Description:* The Manifest specification shall support the usage of the DDS transport layer

<span id="page-18-0"></span>**[RS\_MANI\_00019]**{DRAFT} **Service discovery message exchange configuration** d

19 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall provide means to configure the service discovery message exchange for the different supported transport layer

Service discovery messages are exchanged in the System with multicast addressing to a specific configured IP multicast address at a specific configured

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications located on remote ECUs using

Adaptive AUTOSAR applications shall be able to communicate with other adaptive AUTOSAR applications located on remote ECUs using DDS transport

<span id="page-19-0"></span>**[RS\_MANI\_00028]**{DRAFT} **Configuration of Safety protection** d

safe way.

channel.

–

authenticated way.

c*[\(RS\\_Main\\_00514,](#page-28-2) [RS\\_Main\\_00510,](#page-28-3) [RS\\_Main\\_01008\)](#page-28-8)*

–

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-27-11)*

*Dependencies:* –

*Description:* The Manifest specification shall provide means to configure the Safety protection of data specified in a Service Interface.

*Use Case:* Sending and receiving of End-to-End protected Events over SOME/IP.

*Description:* The Manifest specification shall provide means to configure the security protection of data specified in a Service Interface.

*Use Case:* Sending and Receiving of Events over SOME/IP in an encrypted or

20 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-19-1"></span>**[RS\_MANI\_00036]**{DRAFT} **Configuration of security protection** d

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a communication path in a

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications over a secured communication

<span id="page-20-1"></span>**[RS\_MANI\_00037]**{DRAFT} **Configuration of logging and tracing** d

*Rationale:* Applications shall have the possibility to send log or trace messages.

sort or filter the received logging messages.

**tion between signal-based and service-oriented communication** d

and service-oriented communication.

necessary configuration settings.

The Manifest specification shall support applications that provide logging information onto the communication bus, the console, or to the file system with

meta-information into the logging message, so that clients are able to relate,

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The translation may be implemented on an Adaptive

The Manifest specification shall support the definition of a service contract version number for a service interface to allow multiple versions of the same

time (meaning changes of the Service interface and/or behavior over time).

A Service Interface is extended with an additional method. The version change that indicates a backward compatible change eliminates the need of rebuilding

therefore a translation of these two approaches has to be performed.

Application Identification from the Manifest is added as additional

<span id="page-20-2"></span>**[RS\_MANI\_00063]**{DRAFT} **The Manifest specification shall support the transla-**

*Description:* The Manifest specification shall support the translation between signal-based

*Dependencies:* As an alternative the translation may be implemented on a Classic platform

<span id="page-20-0"></span>**[RS\_MANI\_00064]**{DRAFT} **Service contract version for a service interface** d

*Rationale:* Service Interface contract versioning indicates the service development over

21 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

service to be operational at the same time.

all clients that are using this service.

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00491\)](#page-28-4)*

–

gateway Ecu.

–

c*[\(RS\\_Main\\_01002,](#page-28-9) [RS\\_Main\\_01003\)](#page-28-10)*

–

c*[\(RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_01002\)](#page-28-9)*

platform Machine.

<span id="page-21-0"></span>**[RS\_MANI\_00065]**{DRAFT} **Service contract versioning for all Transport Deploy-**

*Description:* The Manifest specification shall support the service contract versioning on the

*Rationale:* To delegate the service contract information from design phase to deployment

*Description:* The Manifest specification shall provide mechanisms to influence the service search and to block connections to particular service providers.

*Description:* The Manifest specification shall support the deployment of raw data streams defined on the application level to a transport technology.

<span id="page-21-3"></span>**[RS\_MANI\_00069]**{DRAFT} **Support for deployment definition of the Intrusion De-**

enable detection and reporting of security events.

*Rationale:* Detection and reporting of possible security events is a security feature with high market need due to future legal enforcements.

5

22 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

The Manifest specification shall support the definition of deployment of the Intrusion Detection System Manager together with its network configuration to

*Rationale:* Adaptive AUTOSAR Applications sends and receives byte streams over Ethernet to and from sensors in an ADAS System.

*Rationale:* This feature enables last minute changes to block provider versions.

phase the transport deployment protocols need to support versioning.

level of transport layer deployment protocols.

*Use Case:* Support of service contract versioning of SOME/IP

<span id="page-21-1"></span>**[RS\_MANI\_00066]**{DRAFT} **Service Versioning Blocklist** d

*Use Case:* Last minute changes/patches on OEM site.

*Use Case:* Write raw data to a TCP/IP Socket.

<span id="page-21-2"></span>**[RS\_MANI\_00067]**{DRAFT} **Raw data stream deployment** d

**ment Protocols** d

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_01002\)](#page-28-9)*

–

c*[\(RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_01002\)](#page-28-9)*

–

c*[\(RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_00280\)](#page-27-10)*

**tection System Manager** d

*Supporting Material:*

4

*Description:* The Manifest specification shall support the configuration of Service-Oriented Vehicle Diagnostics (SOVD) on the AUTOSAR adaptive platform.

*Rationale:* SOVD is an emerging standard for the execution of a diagnostic session.

see also definition of the ASAM SOVD standard [\[4\]](#page-29-4)

The Manifest contains all necessary information about the configuration of a machine.

*Use Case:* Detection and reporting of a malicious network intruder.

*Use Case:* The user wants to run a diagnostic session over SOVD.

<span id="page-22-2"></span>**[RS\_MANI\_00018]**{DRAFT} **Network connections of the machine** d

*Rationale:* Configure the network connections for in-vehicle usage.

connections of a machine.

*Description:* The Manifest specification shall provide means to configure the network

23 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-28-2)*

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-27-9)*

*Dependencies:* –

c*[\(RS\\_Main\\_00230\)](#page-27-18)*

*Supporting Material:*

*Supporting Material:*

–

<span id="page-22-3"></span>**[RS\_MANI\_00070]**{DRAFT} **Support for SOVD** d

<span id="page-22-0"></span>**3.3 Machine Manifest Overview**

<span id="page-22-1"></span>**3.3.1 Machine Manifest Requirements**

*Use Case:* IPv4 and IPv6 configuration.

–

*Supporting Material:*

<span id="page-23-2"></span>**[RS\_MANI\_00020]**{DRAFT} **Hardware resources of the machine** d

resources of a machine.

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00002\)](#page-27-1)*

*Use Case:*

*Supporting Material:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00503,](#page-28-0) [RS\\_Main\\_00435\)](#page-27-19)*

states.

–

c*[\(RS\\_Main\\_00002,](#page-27-1) [RS\\_Main\\_00460\)](#page-28-11)*

–

conditions.

*Supporting Material:*

are allocated to the machine.

<span id="page-23-0"></span>**[RS\_MANI\_00021]**{DRAFT} **Description of machine states** d

*Use Case:* Application is running only in a given machine state.

<span id="page-23-1"></span>**[RS\_MANI\_00022]**{DRAFT} **Adaptive Platform configuration** d

platform on a specific machine.

deployed to a specific machine.

HealthManagement, but not Diagnostics.

*Description:* The Manifest specification shall provide means to describe the hardware

*Use Case:* Description of available RAM. Description of available CPU power.

*Rationale:* The knowledge of existing hardware resources is essential if new applications

*Description:* The Manifest specification shall provide means to describe available machine

*Rationale:* Provides mechanism to define machine states for various operational

*Description:* The Manifest specification shall provide means to configure the adaptive

*Rationale:* Decision which Adaptive Modules and their respective configuration are

24 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

For one dedicated Platform Instance the following Adaptive Modules are deployed: ExecutionManagment, CommunicationManagement and

<span id="page-24-0"></span>**[RS\_MANI\_00023]**{DRAFT} **Adaptive Module configuration** d

module on a specific machine.

<span id="page-24-1"></span>**[RS\_MANI\_00041]**{DRAFT} **Configuration of function groups** d

that are available on a machine.

functionally coherent applications.

*Rationale:* Configuration of Watchdog and OS.

–

–

*Use Case:* Configure the effective access role of OS.

*Dependencies:* –

c*[\(RS\\_Main\\_00002\)](#page-27-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-28-11)*

*Supporting Material:*

*Supporting Material:*

*Description:* The Manifest specification shall provide means to configure the instance of a

*Description:* The Manifest specification shall provide means to configure function groups

*Use Case:* Usage of function group to start and stop all diagnostic relevant applications.

25 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Function group states individually control starting and terminating of

<span id="page-25-0"></span>**3.4 System Design Overview**

<span id="page-25-1"></span>**3.4.1 System Design Requirements**

–

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00310\)](#page-27-5)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-12)*

*Supporting Material:*

Autosar Platforms that will be used in a System.

common model.

partial networks.

mechanism.

functions.

–

The AUTOSAR model description supports the software component system design for the entire vehicle with the possibility to describe all Software Components of both

> The Manifest specification shall support the system (vehicle) software component design with the possibility to describe software components of different AUTOSAR platforms (Classic Platform and Adaptive Platform) in a

A typical vehicle will most likely be equipped with ECUs developed on the AUTOSAR classic platform and ECUs developed on the AUTOSAR adaptive platform. Therefore a software component system design modeling for the

<span id="page-25-2"></span>**[RS\_MANI\_00026]**{DRAFT} **Software Component System Design** d

entire vehicle shall be supported by AUTOSAR.

an Adaptive Platform Software Component.

<span id="page-25-3"></span>**[RS\_MANI\_00062]**{DRAFT} **Support for Partial Networking** d

*Use Case:* Modeling of a Classic Platform Software Component that communicates with

*Description:* The Manifest specification shall support the definition and configuration of

*Rationale:* Power saving during vehicle operation time with the partial networking

*Use Case:* The power consumption is reduced by e.g shutting down of seat control

26 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-26-0"></span>**[RS\_MANI\_00029]**{DRAFT} **Mapping description between Signal-based commu-**

that only support the Service-Oriented communication.

only connected to a CAN bus and sends and receives Signals.

27 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

according to a provided mapping description.

The Manifest specification shall support the communication description between Classic Platform Software Components that are available on an ECU that only supports the Signal-based communication and Adaptive Applications

An application shall be able to access received Signals and map their content to service oriented communication that is used on the Adaptive Platform

Integration of an application on Adaptive platform that is communicating with a Software Component on Classic Platform that is available on an ECU that is

**nication and Service-Oriented communication** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-28-9) [RS\\_Main\\_01003\)](#page-28-10)*

[\[RS\\_MANI\\_00015\]](#page-7-2) [\[RS\\_MANI\\_00016\]](#page-10-0) [\[RS\\_MANI\\_00021\]](#page-23-0) [\[RS\\_MANI\\_00022\]](#page-23-1)

[\[RS\\_MANI\\_00006\]](#page-14-1) [\[RS\\_MANI\\_00007\]](#page-14-2)

[\[RS\\_MANI\\_00006\]](#page-14-1) [\[RS\\_MANI\\_00007\]](#page-14-2)

[\[RS\\_MANI\\_00003\]](#page-9-1) [\[RS\\_MANI\\_00064\]](#page-20-0) [\[RS\\_MANI\\_00065\]](#page-21-0) [\[RS\\_MANI\\_00066\]](#page-21-1)

[\[RS\\_MANI\\_00004\]](#page-9-3) [\[RS\\_MANI\\_00005\]](#page-10-1)

[\[RS\\_MANI\\_00001\]](#page-8-1) [\[RS\\_MANI\\_00002\]](#page-9-2) [\[RS\\_MANI\\_00003\]](#page-9-1) [\[RS\\_MANI\\_00004\]](#page-9-3)

[\[RS\\_MANI\\_00008\]](#page-17-0) [\[RS\\_MANI\\_00009\]](#page-17-1) [\[RS\\_MANI\\_00011\]](#page-16-1) [\[RS\\_MANI\\_00019\]](#page-18-0) [\[RS\\_MANI\\_00024\]](#page-18-1) [\[RS\\_MANI\\_00025\]](#page-11-0) [\[RS\\_MANI\\_00038\]](#page-18-2) [\[RS\\_MANI\\_00040\]](#page-12-1)

[\[RS\\_MANI\\_00004\]](#page-9-3) [\[RS\\_MANI\\_00030\]](#page-12-2)

[\[RS\\_MANI\\_00004\]](#page-9-3) [\[RS\\_MANI\\_00026\]](#page-25-2)

[\[RS\\_MANI\\_00006\]](#page-14-1) [\[RS\\_MANI\\_00007\]](#page-14-2) [\[RS\\_MANI\\_00008\]](#page-17-0) [\[RS\\_MANI\\_00009\]](#page-17-1) [\[RS\\_MANI\\_00011\]](#page-16-1) [\[RS\\_MANI\\_00017\]](#page-10-2) [\[RS\\_MANI\\_00050\]](#page-15-1) [\[RS\\_MANI\\_00060\]](#page-15-3)

[\[RS\\_MANI\\_00040\]](#page-12-1) [\[RS\\_MANI\\_00062\]](#page-25-3)

[\[RS\\_MANI\\_00023\]](#page-24-0)

[\[RS\\_MANI\\_00040\]](#page-12-1)

[\[RS\\_MANI\\_00050\]](#page-15-1)

[\[RS\\_MANI\\_00050\]](#page-15-1)

[\[RS\\_MANI\\_00067\]](#page-21-2)

[\[RS\\_MANI\\_00035\]](#page-7-3)

[\[RS\\_MANI\\_00070\]](#page-22-3)

[\[RS\\_MANI\\_00067\]](#page-21-2)

[\[RS\\_MANI\\_00032\]](#page-12-0)

[\[RS\\_MANI\\_00020\]](#page-23-2)

5

28 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-27-0"></span>**4 Requirements Tracing**

<span id="page-27-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-27-16"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

applications

<span id="page-27-6"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-27-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-27-10"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-27-17"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

internal control flows

Communication Interface

deployment and reallocation of AUTOSAR Application Software

Communication Protocols

<span id="page-27-3"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange

groups

<span id="page-27-5"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-27-8"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

<span id="page-27-15"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-27-12"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-27-19"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-27-18"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_MANI\\_00018\]](#page-22-2)

formats to support work-share in large inter and intra company development

Application Software design methods

continuous timing requirement analysis

software standards and consolidate de-facto standards for basic software

specify system development

<span id="page-27-13"></span>**Requirement Description Satisfied by [RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_MANI\\_00032\]](#page-12-0)

> platform for high performance computing platforms

<span id="page-27-14"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_MANI\\_00032\]](#page-12-0)

Management for running multiple

Framework towards applications to implement concurrent application

<span id="page-27-11"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_MANI\\_00028\]](#page-19-0) [\[RS\\_MANI\\_00032\]](#page-12-0)

<span id="page-27-4"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_MANI\\_00002\]](#page-9-2) [\[RS\\_MANI\\_00003\]](#page-9-1)

<span id="page-27-7"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_MANI\\_00003\]](#page-9-1) [\[RS\\_MANI\\_00016\]](#page-10-0)

<span id="page-27-9"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_MANI\\_00005\]](#page-10-1) [\[RS\\_MANI\\_00061\]](#page-15-2)

ment of these.

The following table references the requirements specified in [\[5\]](#page-29-5) and links to the fulfill-

4

[\[RS\\_MANI\\_00027\]](#page-11-1)

[\[RS\\_MANI\\_00031\]](#page-13-0)

[\[RS\\_MANI\\_00040\]](#page-12-1)

[\[RS\\_MANI\\_00069\]](#page-21-3)

[\[RS\\_MANI\\_00066\]](#page-21-1)

[\[RS\\_MANI\\_00038\]](#page-18-2)

[\[RS\\_MANI\\_00036\]](#page-19-1)

**Table 4.1: RequirementsTracing**

29 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00021\]](#page-23-0) [\[RS\\_MANI\\_00041\]](#page-24-1)

[\[RS\\_MANI\\_00015\]](#page-7-2) [\[RS\\_MANI\\_00020\]](#page-23-2)

[\[RS\\_MANI\\_00036\]](#page-19-1) [\[RS\\_MANI\\_00040\]](#page-12-1) [\[RS\\_MANI\\_00060\]](#page-15-3) [\[RS\\_MANI\\_00068\]](#page-14-3)

[\[RS\\_MANI\\_00029\]](#page-26-0) [\[RS\\_MANI\\_00063\]](#page-20-2) [\[RS\\_MANI\\_00064\]](#page-20-0) [\[RS\\_MANI\\_00065\]](#page-21-0)

[\[RS\\_MANI\\_00029\]](#page-26-0) [\[RS\\_MANI\\_00063\]](#page-20-2)

[\[RS\\_MANI\\_00008\]](#page-17-0) [\[RS\\_MANI\\_00009\]](#page-17-1) [\[RS\\_MANI\\_00011\]](#page-16-1) [\[RS\\_MANI\\_00014\]](#page-17-2) [\[RS\\_MANI\\_00019\]](#page-18-0) [\[RS\\_MANI\\_00024\]](#page-18-1)

**Requirement Description Satisfied by**

crypto-specific HW and SW

to organize mode management on Application, ECU and System level

communication and application

<span id="page-28-7"></span>**[RS\_Main\_01001]** Intra ECU Communication Support [\[RS\\_MANI\\_00014\]](#page-17-2)

service-oriented communication

communication paths dynamically

communication with off-board entities

<span id="page-28-4"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_MANI\\_00037\]](#page-20-1) [\[RS\\_MANI\\_00040\]](#page-12-1)

<span id="page-28-3"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_MANI\\_00031\]](#page-13-0) [\[RS\\_MANI\\_00036\]](#page-19-1)

<span id="page-28-2"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_MANI\\_00031\]](#page-13-0) [\[RS\\_MANI\\_00034\]](#page-13-1)

<span id="page-28-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile memory

<span id="page-28-5"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

<span id="page-28-11"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-28-0"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

<span id="page-28-9"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-28-6"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

<span id="page-28-8"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

<span id="page-28-10"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

software at runtime.

<span id="page-29-0"></span>**5 References**

<span id="page-29-3"></span>[3] Glossary

<span id="page-29-1"></span>[1] Standardization Template

<span id="page-29-2"></span>[2] Specification of Manifest

<http://www.asam.net>

AUTOSAR\_RS\_Main

<span id="page-29-5"></span>[5] Main Requirements

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-29-4"></span>[4] ASAM Service Oriented Vehicle Diagnostics V1.0.0

30 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

AUTOSAR\_TPS\_ManifestSpecification

ASAM\_SOVD\_BS\_V1-0-0\_PR.pdf

<span id="page-30-0"></span>**6 Change History of this Document**

**version of the Document**

[\[RS\\_MANI\\_00001\]](#page-8-1) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00003\]](#page-9-1) Specification of service interfaces [\[RS\\_MANI\\_00004\]](#page-9-3) Support of application design

[\[RS\\_MANI\\_00006\]](#page-14-1) Support of application deployment

[\[RS\\_MANI\\_00007\]](#page-14-2) Configuration of application startup behavior

[\[RS\\_MANI\\_00014\]](#page-17-2) User defined transport layer mechanisms [\[RS\\_MANI\\_00015\]](#page-7-2) Definition of the nature of a manifest

[\[RS\\_MANI\\_00018\]](#page-22-2) Network connections of the machine

[\[RS\\_MANI\\_00020\]](#page-23-2) Hardware resources of the machine

[\[RS\\_MANI\\_00024\]](#page-18-1) SOME/IP transport layer mechanisms [\[RS\\_MANI\\_00025\]](#page-11-0) Definition and configuration of serialization

[\[RS\\_MANI\\_00021\]](#page-23-0) Description of machine states [\[RS\\_MANI\\_00022\]](#page-23-1) Adaptive Platform configuration [\[RS\\_MANI\\_00023\]](#page-24-0) Adaptive Module configuration

[\[RS\\_MANI\\_00009\]](#page-17-1) Service instance configuration on the network-level

[\[RS\\_MANI\\_00017\]](#page-10-2) Specification of the mapping of Service Interfaces

[\[RS\\_MANI\\_00019\]](#page-18-0) Service discovery message exchange configuration

**Number Heading**

<span id="page-30-1"></span>**6.1 Change History of this Document according to the original**

[\[RS\\_MANI\\_00002\]](#page-9-2) Declaration of provided and required services in an application

[\[RS\\_MANI\\_00005\]](#page-10-1) Configuration of diagnostic capabilities of an application

[\[RS\\_MANI\\_00008\]](#page-17-0) Service interface deployment to a transport layer mechanism

[\[RS\\_MANI\\_00011\]](#page-16-1) Instantiation of provided and required services in an application

[\[RS\\_MANI\\_00016\]](#page-10-0) Usage of data types specifically on the AUTOSAR adaptive platform

**Table 6.1: Added Requirements in original Version**

31 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-31-0"></span>**6.2 Change History of this document according to AUTOSAR Re-**

Mapping description between Signal-based communication and Service-

**lease 17-10**

<span id="page-31-1"></span>**6.2.1 Added Traceables in 17-10**

[\[RS\\_MANI\\_00026\]](#page-25-2) Software Component System Design [\[RS\\_MANI\\_00027\]](#page-11-1) Support for access to persistent data [\[RS\\_MANI\\_00028\]](#page-19-0) Configuration of Safety protection

[\[RS\\_MANI\\_00031\]](#page-13-0) Interaction with Crypto Software

[\[RS\\_MANI\\_00036\]](#page-19-1) Configuration of security protection

[\[RS\\_MANI\\_00001\]](#page-8-1) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00034\]](#page-13-1) Specification of capabilities

<span id="page-31-2"></span>**6.2.2 Changed Traceables in 17-10**

<span id="page-31-3"></span>**6.2.3 Deleted Traceables in 17-10**

none

**Number Heading**

Oriented communication

[\[RS\\_MANI\\_00032\]](#page-12-0) Support for platform health management supervision [RS\_MANI\_00033] Interaction with web services based on the REST pattern

[\[RS\\_MANI\\_00035\]](#page-7-3) Definition of an uploadable software package

[\[RS\\_MANI\\_00030\]](#page-12-2) Definition of optional elements in composite data structures

**Table 6.2: Added Traceables in 17-10**

**Table 6.3: Changed Traceables in 17-10**

32 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**Number Heading**

[\[RS\\_MANI\\_00029\]](#page-26-0)

<span id="page-32-0"></span>**6.3 Change History of this document according to AUTOSAR Re-**

**Table 6.4: Added Traceables in 18-03**

**Table 6.5: Changed Traceables in 18-03**

<span id="page-32-4"></span>**6.4 Change History of this document according to AUTOSAR Re-**

**Table 6.6: Added Traceables in 18-10**

33 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**lease 18-03**

<span id="page-32-1"></span>**6.3.1 Added Traceables in 18-03**

<span id="page-32-2"></span>**6.3.2 Changed Traceables in 18-03**

<span id="page-32-3"></span>**6.3.3 Deleted Traceables in 18-03**

**lease 18-10**

<span id="page-32-5"></span>**6.4.1 Added Traceables in 18-10**

<span id="page-32-6"></span>**6.4.2 Changed Traceables in 18-10**

[\[RS\\_MANI\\_00050\]](#page-15-1) Support of Deterministic Client

**Number Heading**

none

none

**Number Heading**

[\[RS\\_MANI\\_00037\]](#page-20-1) Configuration of logging and tracing [\[RS\\_MANI\\_00038\]](#page-18-2) DDS transport layer mechanisms

[\[RS\\_MANI\\_00041\]](#page-24-1) Configuration of function groups

[\[RS\\_MANI\\_00039\]](#page-11-2) Usage of implementation specific data types [\[RS\\_MANI\\_00040\]](#page-12-1) Support for access to synchronized time

[\[RS\\_MANI\\_00014\]](#page-17-2) User defined transport layer mechanisms

**Number Heading**

<span id="page-33-0"></span>**6.4.3 Deleted Traceables in 18-10**

**lease 19-03**

<span id="page-33-2"></span>**6.5.1 Added Traceables in 19-03**

<span id="page-33-3"></span>**6.5.2 Changed Traceables in 19-03**

<span id="page-33-4"></span>**6.5.3 Deleted Traceables in 19-03**

**lease 19-11**

<span id="page-33-6"></span>**6.6.1 Added Traceables in 19-11**

**Number Heading**

[\[RS\\_MANI\\_00063\]](#page-20-2)

[\[RS\\_MANI\\_00060\]](#page-15-3) Support of Identity and Access Management

[\[RS\\_MANI\\_00061\]](#page-15-2) Support of Diagnostic Interfaces [\[RS\\_MANI\\_00062\]](#page-25-3) Support for Partial Networking

**Number Heading**

<span id="page-33-1"></span>**6.5 Change History of this document according to AUTOSAR Re-**

**Table 6.7: Added Traceables in 19-03**

<span id="page-33-5"></span>**6.6 Change History of this document according to AUTOSAR Re-**

and service-oriented communication

[\[RS\\_MANI\\_00065\]](#page-21-0) Service contract versioning for all Transport Deployment Protocols

**Table 6.8: Added Traceables in 19-11**

34 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00064\]](#page-20-0) Service contract version for a service interface

[\[RS\\_MANI\\_00066\]](#page-21-1) Service Versioning Blacklist

The Manifest specification shall support the translation between signal-based

none

none

none

<span id="page-34-0"></span>**6.6.2 Changed Traceables in 19-11**

<span id="page-34-1"></span>**6.6.3 Deleted Traceables in 19-11**

<span id="page-34-3"></span>**6.7.1 Added Traceables in R20-11**

<span id="page-34-4"></span>**6.7.2 Changed Traceables in R20-11**

[\[RS\\_MANI\\_00034\]](#page-13-1) Specification of intents

<span id="page-34-5"></span>**6.7.3 Deleted Traceables in R20-11**

**Number Heading**

**lease R21-11**

<span id="page-34-7"></span>**6.8.1 Added Traceables in R21-11**

[\[RS\\_MANI\\_00067\]](#page-21-2) Raw data stream deployment

[\[RS\\_MANI\\_00068\]](#page-14-3) Support for security event reporting interface definitions

**lease R20-11**

**Number Heading**

<span id="page-34-2"></span>**6.7 Change History of this document according to AUTOSAR Re-**

[\[RS\\_MANI\\_00069\]](#page-21-3) Support for deployment definition of the Intrusion Detection System Manager **Table 6.9: Added Traceables in R20-11**

**Table 6.10: Changed Traceables in R20-11**

<span id="page-34-6"></span>**6.8 Change History of this document according to AUTOSAR Re-**

35 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

none

none

none

none

<span id="page-35-0"></span>**6.8.2 Changed Traceables in R21-11**

<span id="page-35-1"></span>**6.8.3 Deleted Traceables in R21-11**

[RS\_MANI\_00033] Interaction with web services based on the REST pattern

**Table 6.11: Deleted Traceables in R21-11**

<span id="page-35-2"></span>**6.9 Change History of this document according to AUTOSAR Re-**

**Table 6.12: Added Traceables in R22-11**

Mapping description between Signal-based communication and

The Manifest specification shall support the translation between

signal-based and service-oriented communication

**Table 6.13: Changed Traceables in R22-11**

36 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00065\]](#page-21-0) Service contract versioning for all Transport Deployment Protocols

[\[RS\\_MANI\\_00002\]](#page-9-2) Declaration of provided and required services in an application

Service-Oriented communication

**Number Heading**

**lease R22-11**

**Number Heading**

**Number Heading**

[\[RS\\_MANI\\_00029\]](#page-26-0)

[\[RS\\_MANI\\_00063\]](#page-20-2)

<span id="page-35-3"></span>**6.9.1 Added Traceables in R22-11**

[\[RS\\_MANI\\_00070\]](#page-22-3) Support for SOVD

<span id="page-35-4"></span>**6.9.2 Changed Traceables in R22-11**

[\[RS\\_MANI\\_00026\]](#page-25-2) Software Component System Design

[\[RS\\_MANI\\_00066\]](#page-21-1) Service Versioning Blocklist

[\[RS\\_MANI\\_00039\]](#page-11-2) Usage of implementation specific data types

[\[RS\\_MANI\\_00064\]](#page-20-0) Service contract version for a service interface

none

<span id="page-36-0"></span>**6.9.3 Deleted Traceables in R22-11**

37 of 37 Document ID 712: AUTOSAR\_RS\_ManifestSpecification

none