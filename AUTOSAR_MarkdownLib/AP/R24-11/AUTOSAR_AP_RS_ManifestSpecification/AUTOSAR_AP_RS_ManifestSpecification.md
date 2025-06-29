• Changed status of requirements to valid;

• Added requirement for Firewall

• minor corrections, clarifications and

configuration;

editorial changes;

Added requirement for

Removed requirement for

Added requirements for

Added requirements for • Service Versioning

published

5

1 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

• Raw Data Stream Deployment

• Signal-To-Service Translation

• Changed Document Status from Final to

• SOVD

• REST

Removed requirement for • Deterministic Client

**Document Title** Requirements on Manifest

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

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

4

• editorial changes;

Added requirements for

• Time Synchronization

Added requirements for

• Security and Safety

• DDS

• REST

2 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

• Initial release

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Configuration of logging and tracing

• Configuration of function groups

• Signal-based communication

• Software Component System Design

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Requirements Specification](#page-7-0) 8

[3.1 Execution Manifest Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.1.1 Execution Manifest Requirements](#page-8-0) . . . . . . . . . . . . . . . . 9 [3.1.1.1 Application Design](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9 [3.1.1.2 Execution](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.2 Target Configuration Overview](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1 Target configuration Requirements](#page-16-1) . . . . . . . . . . . . . . . . 17 [3.3 Machine Manifest Overview](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.3.1 Machine Manifest Requirements](#page-23-1) . . . . . . . . . . . . . . . . . 24 [3.4 System Design Overview](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [3.4.1 System Design Requirements](#page-25-1) . . . . . . . . . . . . . . . . . . 26

[4 Requirements Tracing](#page-27-0) 28

[5 References](#page-29-0) 30

[6 Change History of this Document](#page-30-0) 31

[6.2 Change History of this document according to AUTOSAR Release 17-10](#page-31-0) 32 [6.2.1 Added Requirements in 17-10](#page-31-1) . . . . . . . . . . . . . . . . . . 32 [6.2.2 Changed Requirements in 17-10](#page-31-2) . . . . . . . . . . . . . . . . . 32 [6.2.3 Deleted Requirements in 17-10](#page-31-3) . . . . . . . . . . . . . . . . . . 32 [6.3 Change History of this document according to AUTOSAR Release 18-03](#page-32-0) 33 [6.3.1 Added Requirements in 18-03](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [6.3.2 Changed Requirements in 18-03](#page-32-2) . . . . . . . . . . . . . . . . . 33 [6.3.3 Deleted Requirements in 18-03](#page-32-3) . . . . . . . . . . . . . . . . . . 33 [6.4 Change History of this document according to AUTOSAR Release 18-10](#page-32-4) 33 [6.4.1 Added Requirements in 18-10](#page-32-5) . . . . . . . . . . . . . . . . . . 33 [6.4.2 Changed Requirements in 18-10](#page-32-6) . . . . . . . . . . . . . . . . . 33 [6.4.3 Deleted Requirements in 18-10](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [6.5 Change History of this document according to AUTOSAR Release 19-03](#page-33-1) 34 [6.5.1 Added Requirements in 19-03](#page-33-2) . . . . . . . . . . . . . . . . . . 34 [6.5.2 Changed Requirements in 19-03](#page-33-3) . . . . . . . . . . . . . . . . . 34 [6.5.3 Deleted Requirements in 19-03](#page-33-4) . . . . . . . . . . . . . . . . . . 34 [6.6 Change History of this document according to AUTOSAR Release 19-11](#page-33-5) 34 [6.6.1 Added Requirements in 19-11](#page-33-6) . . . . . . . . . . . . . . . . . . 34 [6.6.2 Changed Requirements in 19-11](#page-34-0) . . . . . . . . . . . . . . . . . 35 [6.6.3 Deleted Requirements in 19-11](#page-34-1) . . . . . . . . . . . . . . . . . . 35

4 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

[the Document](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[6.1 Change History of this Document according to the original version of](#page-30-1)

**Contents**

[6.7 Change History of this document according to AUTOSAR Release](#page-34-2)

[6.8 Change History of this document according to AUTOSAR Release](#page-34-6)

[6.9 Change History of this document according to AUTOSAR Release](#page-35-2)

[6.10 Change History of this document according to AUTOSAR Release](#page-36-1)

[6.11 Change History of this document according to AUTOSAR Release](#page-36-5)

5 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

[R20-11](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.7.1 Added Requirements in R20-11](#page-34-3) . . . . . . . . . . . . . . . . . 35 [6.7.2 Changed Requirements in R20-11](#page-34-4) . . . . . . . . . . . . . . . . 35 [6.7.3 Deleted Requirements in R20-11](#page-34-5) . . . . . . . . . . . . . . . . . 35

[R21-11](#page-34-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.8.1 Added Requirements in R21-11](#page-34-7) . . . . . . . . . . . . . . . . . 35 [6.8.2 Changed Requirements in R21-11](#page-35-0) . . . . . . . . . . . . . . . . 36 [6.8.3 Deleted Requirements in R21-11](#page-35-1) . . . . . . . . . . . . . . . . . 36

[R22-11](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.9.1 Added Requirements in R22-11](#page-35-3) . . . . . . . . . . . . . . . . . 36 [6.9.2 Changed Requirements in R22-11](#page-35-4) . . . . . . . . . . . . . . . . 36 [6.9.3 Deleted Requirements in R22-11](#page-36-0) . . . . . . . . . . . . . . . . . 37

[R23-11](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [6.10.1 Added Requirements in R23-11](#page-36-2) . . . . . . . . . . . . . . . . . 37 [6.10.2 Changed Requirements in R23-11](#page-36-3) . . . . . . . . . . . . . . . . 37 [6.10.3 Deleted Requirements in R23-11](#page-36-4) . . . . . . . . . . . . . . . . . 37

[R24-11](#page-36-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [6.11.1 Added Requirements in R24-11](#page-36-6) . . . . . . . . . . . . . . . . . 37 [6.11.2 Changed Requirements in R24-11](#page-36-7) . . . . . . . . . . . . . . . . 37 [6.11.3 Deleted Requirements in R24-11](#page-37-0) . . . . . . . . . . . . . . . . . 38

<span id="page-5-0"></span>**1 Scope of Document**

This document specifies requirements on the Manifest of the Adaptive Platform.

piece of software and is used to deploy the software in the field.

The Manifest content can be divided into two areas:

used in the design of the software.

the machine.

The Manifest is a formal specification of configuration content that ships along a given

• The Application-related Manifest can be taken to define the target configuration, but on the other hand, the same piece of configuration information can also be

• The machine-related Manifest content describes the configuration of a machine that runs an AUTOSAR Adaptive Platform, i.e. without any application running on

6 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-6-0"></span>**2 Conventions to be used**

([\[1\]](#page-29-1)).

Traceability ([\[1\]](#page-29-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-7-0"></span>**3 Requirements Specification**

<span id="page-7-2"></span>**[RS\_MANI\_00015] Definition of the nature of a manifest**

*Description:* The Manifest specification shall define the term "manifest".

*Upstream requirements:* [RS\\_Main\\_00002,](#page-27-1) [RS\\_Main\\_00503](#page-28-0)

TPS\_ManifestSpecification [\[2\]](#page-29-2).

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

<span id="page-7-1"></span>**3.1 Execution Manifest Overview**

*Upstream requirements:* [RS\\_Main\\_00150](#page-27-2)

–

is necessary for the configuration of the middleware.

<span id="page-7-3"></span>**[RS\_MANI\_00035] Definition of an uploadable software package**

uploaded to a target platform can be formalized.

8 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

This chapter describes all requirements driving the work to define the

Adaptive Platform it is important to provide a proper definition.

The manifest contains all necessary information about an AUTOSAR application that

The Manifest specification shall support the definition of an uploadable software package such that the content of a real software configuration

An integrator takes application software delivered by software developers and executes the integration to the intended target platform. This process creates a bunch of new model elements that are required to configure the target platform such that the uploaded software can work. The integrator therefore needs a means to identify all related model content needed for configuration on the target platform. This approach also needs to be formalized in the meta-model.

A unique understanding of the term "manifest" is an immediate prerequisite for the usage of a manifest. Since the term is so prominent on the AUTOSAR

<span id="page-8-0"></span>**3.1.1 Execution Manifest Requirements**

Application.

<span id="page-8-2"></span>**[RS\_MANI\_00004] Support of application design**

model.

*Upstream requirements:* [RS\\_Main\\_00150](#page-27-2)

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-8-1"></span>**3.1.1.1 Application Design**

*Rationale:* – *Dependencies:* – *Use Case:* –

–

*Supporting Material:*

<span id="page-8-3"></span>**[RS\_MANI\_00001] Adaptive AUTOSAR Application**

*Description:* The Manifest specification shall be able to describe an Adaptive AUTOSAR

*Use Case:* Software that is taken as an input for an integration step to configure the

see also definition of Adaptive Application in [\[3\]](#page-29-3)

software for an instance of the *AUTOSAR Adaptive Platform*.

*Upstream requirements:* [RS\\_Main\\_00150,](#page-27-2) [RS\\_Main\\_00300,](#page-27-3) [RS\\_Main\\_00080,](#page-27-4) [RS\\_Main\\_00310](#page-27-5)

*Description:* The Manifest specification shall provide design elements that are necessary to

9 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

develop and to describe software for the AUTOSAR Adaptive Platform.

The description of the Adaptive AUTOSAR Application represents the prerequisite for the creation of a manifest, i.e. the information the Adaptive Platform needs to integrate the application into the middleware and execution

<span id="page-9-1"></span>**[RS\_MANI\_00002] Declaration of provided and required services in an applica-**

The Manifest specification shall support the declaration of services that the application implements and uses. This shall be the only way to describe the

interaction of an application with other applications and the platform.

to use them. Only the Service description is visible to the outside world.

The Manifest specification shall allow the specification of service interfaces that define the service functionality. Additional Information: A service interface defines the way in which applications can interact and exchange information.

The Manifest specification shall allow the specification of a mapping of service interfaces such that the granularity of service-oriented communication can be

5

10 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

*Rationale:* A contract between service consumers and service providers needs to be

*Use Case:* The declaration of services allows service consumers to discover services and

*Upstream requirements:* [RS\\_Main\\_00150,](#page-27-2) [RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_00190,](#page-27-7) [RS\\_Main\\_00080](#page-27-4)

<span id="page-9-2"></span>**[RS\_MANI\_00017] Specification of the mapping of Service Interfaces**

controlled by the model author.

*Upstream requirements:* [RS\\_Main\\_00150,](#page-27-2) [RS\\_Main\\_00080](#page-27-4)

<span id="page-9-0"></span>**[RS\_MANI\_00003] Specification of service interfaces**

defined.

–

–

*Upstream requirements:* [RS\\_Main\\_00320](#page-27-8)

**tion**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Dependencies:* –

d

c

d

c

d

4

approaches onto granularity of service definition.

<span id="page-10-1"></span>**[RS\_MANI\_00005] Configuration of diagnostic capabilities of an application**

*Description:* The Manifest specification shall support the configuration of diagnostic

*Rationale:* Each application needs to be able to describe how it interacts with the

<span id="page-10-0"></span>**[RS\_MANI\_00016] Usage of data types specifically on the AUTOSAR Adaptive**

natively available on the AUTOSAR Adaptive Platform.

11 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

The Manifest specification shall support the usage of data types as defined in classic AUTOSAR and shall also support additional or deviating data types

A service interface defines the way in which an application can interact and exchange information. However, there are cases where the choice made by application developers is not met by the designers of external communication. Application designers and designers of external communication have different

*Rationale:*

*Supporting Material:*

c

d

c

d

c

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

**Platform**

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

–

–

–

*Upstream requirements:* [RS\\_Main\\_00260,](#page-27-9) [RS\\_Main\\_00080](#page-27-4)

capabilities of an application.

Diagnostic Management.

*Upstream requirements:* [RS\\_Main\\_00002,](#page-27-1) [RS\\_Main\\_00190](#page-27-7)

<span id="page-11-2"></span>**[RS\_MANI\_00039] Usage of implementation specific data types** d

<span id="page-11-0"></span>**[RS\_MANI\_00025] Definition and configuration of serialization**

in the application design.

<span id="page-11-1"></span>**[RS\_MANI\_00027] Support for access to persistent data**

operating system.

variable data.

–

*Upstream requirements:* [RS\\_Main\\_00440](#page-28-1)

–

data types in the model.

binding.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-27-10)

*Rationale:*

*Supporting Material:*

c

d

c

d

c

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Description:* The Manifest specification shall support the usage of implementation specific

*Use Case:* Generation of C++ proxies and skeletons from the service interface description in order to implement the service interface of an application.

*Description:* The Manifest specification shall allow to define and configure the serialization

*Rationale:* Serialization code is generated out of the service description and is linked with the application component object file to an application binary.

*Use Case:* SOME/IP serialization properties like length fields that are put in front of

*Description:* The Manifest specification shall allow application software on the *AUTOSAR Adaptive Platform* to access persistently stored data.

12 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

In many cases it is necessary to let a subset of the data managed by a given application survive a restart of either the application itself or the underlying

Implementation specific data types in the model correspond to data types of a supported programming language. The translation is described in the language

<span id="page-12-1"></span>**[RS\_MANI\_00040] Support for access to synchronized time**

<span id="page-12-0"></span>**[RS\_MANI\_00032] Support for platform health management**

d

c

d

c

d

*Rationale:* – *Dependencies:* – *Use Case:* –

–

(PHM).

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-27-3)

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00010,](#page-27-11) [RS\\_Main\\_00420,](#page-27-12) [RS\\_Main\\_00514,](#page-28-2) [RS\\_Main\\_00510,](#page-28-3)

*Description:* The Manifest specification shall allow application software on the *AUTOSAR*

*Upstream requirements:* [RS\\_Main\\_00001,](#page-27-13) [RS\\_Main\\_00010,](#page-27-11) [RS\\_Main\\_00011,](#page-27-14) [RS\\_Main\\_00340](#page-27-15)

The Manifest specification shall provide application software on the *AUTOSAR Adaptive Platform* means to interact with the platform health management

In order to allow supervision and health management of application software the application software has to provide information about the supervision and checkpoints. Application software needs to report its progress such that the

progress can be monitored by the platform health management.

<span id="page-12-2"></span>**[RS\_MANI\_00030] Definition of optional elements in composite data structures**

*Description:* The Manifest specification shall support the configuration of optional elements for composite data structures used for communication.

5

13 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

[RS\\_Main\\_00491,](#page-28-4) [RS\\_Main\\_00280](#page-27-10)

*Adaptive Platform* to access synchronized time.

4

the composite data structure is only partially available.

*Description:* The Manifest specification shall support the interaction of application software

environment model is captured.

*Upstream requirements:* [RS\\_Main\\_00445,](#page-28-5) [RS\\_Main\\_00514,](#page-28-2) [RS\\_Main\\_00510](#page-28-3)

with crypto software on the adaptive platform.

achieve the encryption of sensitive information.

*Description:* The Manifest specification shall support the definition of intents where

the creation of a security model for the overall functionality.

14 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-13-0"></span>**[RS\_MANI\_00031] Interaction with Crypto Software**

The sender of a composite data structure is unable to fill the entire data structure with meaningful values. The sender renders specific elements of the composite data as unavailable and the receiver is able to deal with the fact that

may not exist depending on the location where the information in the

An example for such a complex data structure could be an environment model where specific characteristic parts of the environment, e.g. a traffic sign may or

The application software owns data with a certain level of confidentiality (e.g.

application software can declare the intended usage of service elements.

The application software uses a specific ServiceInterface for its interaction with the outside world. However, the application software intends to restrict its usage of the ServiceInterface to certain elements of the ServiceInterface. This information is helpful for the definition of access control and also contributes to

cryptographically secured. For this purpose, the application software needs the ability to provide an API for the interaction with platform-level crypto software to

personally identifiable information, payment data) that needs to be

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

d

c

d

c

–

–

<span id="page-13-1"></span>**[RS\_MANI\_00034] Specification of intents**

*Upstream requirements:* [RS\\_Main\\_00514](#page-28-2)

–

<span id="page-14-3"></span>**[RS\_MANI\_00068] Support for security event reporting interface definitions**

*Rationale:* Detection and reporting of possible security events is a security feature with high market need due to future legal enforcements.

*Use Case:* Detection and reporting of a malicious network intruder.

<span id="page-14-1"></span>**[RS\_MANI\_00006] Support of application target configuration** *Upstream requirements:* [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_00049,](#page-27-16) [RS\\_Main\\_00050](#page-27-17)

each process individually.

*Description:* The Manifest specification shall support a connection between application

*Use Case:* The Execution Manager uses the manifest content to start up and configure

*Description:* The Manifest specification shall support the configuration of an application startup that is dependent on the current machine state. *Rationale:* Different machine states require a different set of (executed) applications. 5

15 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

design and application target configuration. *Rationale:* Definition of an executable that at runtime makes a POSIX process.

<span id="page-14-2"></span>**[RS\_MANI\_00007] Configuration of application startup behavior** *Upstream requirements:* [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_00049,](#page-27-16) [RS\\_Main\\_00050](#page-27-17)

The Manifest specification shall support the configuration of service interfaces to report security events to the Intrusion Detection System Manager. These

interfaces shall be usable by both application and platform software.

*Upstream requirements:* [RS\\_Main\\_00514](#page-28-2)

–

d

c

d

c

d

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-14-0"></span>**3.1.1.2 Execution**

*Dependencies:* –

–

*Supporting Material:*

4

*Use Case:* The Execution Manager uses the manifest content to start up and shutdown each process depending on the available machine state.

*Description:* The Manifest specification shall support the configuration of the so-called

The Identity and Access Manager supports the security concept of the AUTOSAR Adaptive Platform by formalizing the access to specific APIs in

<span id="page-15-1"></span>**[RS\_MANI\_00060] Support of Identity and Access Management**

Identity and Access Manager (IAM).

terms of intended usage and actual grants.

*Use Case:* The IAM blocks access to specific APIs according to the configuration.

*Description:* The Manifest specification shall support the configuration of diagnostic

The interaction with the Diagnostic Manager can be quite complex if implemented directly on top of ara::com. By introducing dedicated

16 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

PortInterfaces for diagnostic purposes the complexity can be hidden behind the

*Upstream requirements:* [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_00514](#page-28-2)

<span id="page-15-0"></span>**[RS\_MANI\_00061] Support of Diagnostic Interfaces**

implementation to a large extent.

*Use Case:* Application software interacts with the Diagnostic Manager.

*Dependencies:* –

–

–

*Upstream requirements:* [RS\\_Main\\_00260](#page-27-9)

–

interfaces.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c

d

c

d

c

<span id="page-16-0"></span>**3.2 Target Configuration Overview**

<span id="page-16-1"></span>**3.2.1 Target configuration Requirements**

instances.

machine.

–

needs to be defined.

component model.

–

configuration of the middleware.

**tion**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

d

The Manifest contains all necessary information about the target configuration of an AUTOSAR application onto the AUTOSAR Adaptive Platform that is necessary for the

<span id="page-16-3"></span>**[RS\_MANI\_00011] Instantiation of provided and required services in an applica-**

The Manifest specification shall support the instantiation of provided and required services in an application by defining service instances and assigning

Each time an application is instantiated on a machine for each provided service and for each required service a service instance needs to be defined. Each time a single service is used in different roles within a single application,

The Manifest specification shall support the configuration of service instances on the network-level and the assignment of these service instances to a

*Upstream requirements:* [RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_01005](#page-28-6)

these to the respective services.

different instances need to be defined.

*Use Case:* Camera Service may be instantiated as FrontCamera and RearCamera

<span id="page-16-2"></span>**[RS\_MANI\_00009] Service instance configuration on the network-level**

*Rationale:* For each service that is provided or requested on a machine a service instance

*Use Case:* Facilitate the definition of service instances without requiring the definition of a

17 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

*Upstream requirements:* [RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_01005](#page-28-6)

<span id="page-17-0"></span>**[RS\_MANI\_00008] Service interface mapping to a transport layer mechanism**

*Description:* The Manifest specification shall support the mapping of a service interface to

*Rationale:* Different service interfaces support different transport mechanisms because of

*Use Case:* Offering of a service interface via SOME/IP and/or user-defined transport layer

*Upstream requirements:* [RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_00320,](#page-27-8) [RS\\_Main\\_01005](#page-28-6)

one or several transport layer mechanisms.

<span id="page-17-2"></span>**[RS\_MANI\_00014] User defined transport layer mechanisms**

*Description:* The Manifest specification shall support the usage of transport layer mechanisms that are not standardized by AUTOSAR.

transport layers that are not standardized by AUTOSAR.

*Use Case:* Usage of shared memory based IPC transport mechanism not standardized by

*Description:* The Manifest specification shall support the usage of the SOME/IP transport

5

18 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

Adaptive AUTOSAR applications have to be able to communicate with other adaptive (or classic) AUTOSAR applications located on remote ECUs using

Adaptive AUTOSAR applications have to be able to communicate with non-AUTOSAR applications located on the same or on remote ECUs using

*Upstream requirements:* [RS\\_Main\\_01001,](#page-28-7) [RS\\_Main\\_01005](#page-28-6)

AUTOSAR.

<span id="page-17-1"></span>**[RS\_MANI\_00024] SOME/IP transport layer mechanisms**

SOME/IP transport layer mechanisms.

*Upstream requirements:* [RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_01005](#page-28-6)

layer mechanism.

–

mapping decisions.

mechanisms.

–

d

c

d

c

d

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Dependencies:* – *Use Case:* –

*Dependencies:* –

4

*Description:* The Manifest specification shall support the usage of the DDS transport layer

<span id="page-18-0"></span>**[RS\_MANI\_00019] Service discovery message exchange configuration**

Adaptive AUTOSAR applications have to be able to communicate with other adaptive AUTOSAR applications located on remote ECUs using DDS transport

The Manifest specification shall provide means to configure the service discovery message exchange for the different supported transport layer

Service discovery messages are exchanged in the System with multicast addressing to a specific configured IP multicast address at a specific configured

19 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c

d

c

d

c

–

<span id="page-18-1"></span>**[RS\_MANI\_00038] DDS transport layer mechanisms** *Upstream requirements:* [RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_01005](#page-28-6)

mechanism.

layer mechanisms.

*Upstream requirements:* [RS\\_Main\\_00280,](#page-27-10) [RS\\_Main\\_01005](#page-28-6)

mechanisms.

port number.

–

*Use Case:* SOME/IP service discovery configuration.

*Use Case:* Standardized DDS communication.

–

<span id="page-19-0"></span>**[RS\_MANI\_00028] Configuration of Safety protection**

<span id="page-19-2"></span>**[RS\_MANI\_00036] Configuration of security protection**

*Upstream requirements:* [RS\\_Main\\_00514,](#page-28-2) [RS\\_Main\\_00510,](#page-28-3) [RS\\_Main\\_01008](#page-28-8)

*Description:* The Manifest specification shall provide means to configure the Safety protection of data specified in a Service Interface.

*Use Case:* Sending and receiving of End-to-End protected Events over SOME/IP.

*Description:* The Manifest specification shall provide means to configure the security protection of data specified in a Service Interface.

*Use Case:* Sending and Receiving of Events over SOME/IP in an encrypted or

Adaptive AUTOSAR applications have to be able to communicate with other adaptive (or classic) AUTOSAR applications over a communication path in a

Adaptive AUTOSAR applications have to be able to communicate with other adaptive (or classic) AUTOSAR applications over a secured communication

The Manifest specification shall support applications that provide logging information onto the communication bus, the console, or to the file system with

*Upstream requirements:* [RS\\_Main\\_00010](#page-27-11)

safe way.

channel.

–

*Upstream requirements:* [RS\\_Main\\_00491](#page-28-4)

authenticated way.

<span id="page-19-1"></span>**[RS\_MANI\_00037] Configuration of logging and tracing**

necessary configuration settings.

*Rationale:* Applications need to have the possibility to send log or trace messages.

5

20 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

–

d

c

d

c

d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

4

<span id="page-20-1"></span>**[RS\_MANI\_00063] The Manifest specification shall support the translation be-**

*Description:* The Manifest specification shall support the translation between signal-based

*Dependencies:* As an alternative the translation may be implemented on a Classic platform

sort or filter the received logging messages.

**tween signal-based and service-oriented communication**

and service-oriented communication.

an Adaptive platform Machine.

<span id="page-20-0"></span>**[RS\_MANI\_00064] Service contract version for a service interface**

service to be operational at the same time.

all clients that are using this service.

*Rationale:* Service Interface contract versioning indicates the service development over

21 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

gateway Ecu.

*Upstream requirements:* [RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_01002](#page-28-9)

–

–

*Upstream requirements:* [RS\\_Main\\_01002,](#page-28-9) [RS\\_Main\\_01003](#page-28-10)

Application Identification from the Manifest is added as additional

meta-information into the logging message, so that clients are able to relate,

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means therefore a translation of these two approaches has to be performed. For example: Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The translation may be implemented on

The Manifest specification shall support the definition of a service contract version number for a service interface to allow multiple versions of the same

time (meaning changes of the Service interface and/or behavior over time).

A Service Interface is extended with an additional method. The version change that indicates a backward compatible change eliminates the need of rebuilding

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Use Case:* –

c

d

–

<span id="page-21-0"></span>**[RS\_MANI\_00065] Service contract versioning for all Transport Protocols**

*Description:* The Manifest specification shall support the service contract versioning on the

*Description:* The Manifest specification shall provide mechanisms to influence the service search and to block connections to particular service providers.

*Description:* The Manifest specification shall support the target configuration of raw data

22 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

*Rationale:* Adaptive AUTOSAR Applications sends and receives byte streams over Ethernet to and from sensors in an ADAS System.

streams defined on the application level to a transport technology.

*Rationale:* This feature enables last minute changes to block provider versions.

configuration phase the transport protocols need to support versioning.

*Rationale:* To delegate the service contract information from design phase to target

*Upstream requirements:* [RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_01002](#page-28-9)

level of transport layer protocols.

*Use Case:* Support of service contract versioning of SOME/IP

<span id="page-21-1"></span>**[RS\_MANI\_00066] Service Versioning Blocklist** *Upstream requirements:* [RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_01002](#page-28-9)

*Use Case:* Last minute changes/patches on OEM site.

<span id="page-21-2"></span>**[RS\_MANI\_00067] Raw data stream target configuration**

*Upstream requirements:* [RS\\_Main\\_00060,](#page-27-6) [RS\\_Main\\_00280](#page-27-10)

*Use Case:* Write raw data to a TCP/IP Socket.

–

d

c

d

c

d

c

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

–

*Supporting Material:*

<span id="page-22-2"></span>**[RS\_MANI\_00069] Support for target configuration definition of the Intrusion De-**

to enable detection and reporting of security events.

*Use Case:* Detection and reporting of a malicious network intruder.

*Use Case:* The user wants to run a diagnostic session over SOVD.

*Rationale:* Detection and reporting of possible security events is a security feature with high market need due to future legal enforcements.

*Description:* The Manifest specification shall support the configuration of Service-Oriented

*Rationale:* SOVD is an emerging standard for the execution of a diagnostic session.

see also definition of the ASAM SOVD standard [\[4\]](#page-29-4)

Vehicle Diagnostics (SOVD) on the AUTOSAR Adaptive Platform.

The Manifest shall provide the means to describe network packet patterns that are checked by a Firewall and the respective actions that are carried out by the

Firewall in case that the pattern matches with the actual network traffic.

23 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

The Manifest specification shall support the definition of target configuration of the Intrusion Detection System Manager together with its network configuration

**tection System Manager**

d

c

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00514](#page-28-2)

–

<span id="page-22-1"></span>**[RS\_MANI\_00070] Support for SOVD** *Upstream requirements:* [RS\\_Main\\_00260](#page-27-9)

<span id="page-22-0"></span>**[RS\_MANI\_00071] Firewall configuration**

–

*Upstream requirements:* [RS\\_Main\\_01008,](#page-28-8) [RS\\_Main\\_00170](#page-27-18)

<span id="page-23-0"></span>**3.3 Machine Manifest Overview**

<span id="page-23-1"></span>**3.3.1 Machine Manifest Requirements**

*Upstream requirements:* [RS\\_Main\\_00230](#page-27-19)

*Use Case:* IPv4 and IPv6 configuration.

–

–

d

c

d

c

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-23-2"></span>**[RS\_MANI\_00018] Network connections of the machine**

connections of a machine.

<span id="page-23-3"></span>**[RS\_MANI\_00020] Hardware resources of the machine** *Upstream requirements:* [RS\\_Main\\_00503,](#page-28-0) [RS\\_Main\\_00435](#page-28-11)

resources of a machine.

are allocated to the machine.

*Rationale:* Configure the network connections for in-vehicle usage.

The Manifest contains all necessary information about the configuration of a machine.

*Description:* The Manifest specification shall provide means to configure the network

*Description:* The Manifest specification shall provide means to describe the hardware

*Use Case:* Description of available RAM. Description of available CPU power.

*Rationale:* The knowledge of existing hardware resources is essential if new applications

24 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-24-0"></span>**[RS\_MANI\_00021] Description of machine states** *Upstream requirements:* [RS\\_Main\\_00002,](#page-27-1) [RS\\_Main\\_00460](#page-28-12)

<span id="page-24-1"></span>**[RS\_MANI\_00022] Adaptive Platform configuration**

<span id="page-24-2"></span>**[RS\_MANI\_00023] Adaptive Module configuration**

states.

–

*Upstream requirements:* [RS\\_Main\\_00002](#page-27-1)

–

*Upstream requirements:* [RS\\_Main\\_00002](#page-27-1)

–

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Description:* The Manifest specification shall provide means to describe available machine

The Manifest specification shall provide means to configure the adaptive platform on a specific machine. Additional information: decide which Adaptive Modules and their respective configuration are deployed onto a Machine.

The Manifest specification shall provide means to configure the instance of a

module on a specific machine. Additional information: target specific configuration options are set for a specific Adaptive Platform module (e.g.

Execution Management) that is used on a specific machine.

25 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

d

c

d

c

d

c

The Manifest specification shall provide means to configure function groups that are available on a machine. Additional Information: Function group states

individually control starting and terminating of functionally coherent

*Use Case:* Usage of function group to start and stop all diagnostic relevant applications.

The AUTOSAR model description supports the software component system design for the entire vehicle with the possibility to describe all Software Components of both

> The Manifest specification shall support the system (vehicle) software component design with the possibility to describe software components of different AUTOSAR platforms (Classic Platform and Adaptive Platform) in a

A typical vehicle will most likely be equipped with ECUs developed on the AUTOSAR Classic Platform and ECUs developed on the AUTOSAR Adaptive Platform. Therefore a software component system design modeling for the

entire vehicle needs to be supported by AUTOSAR.

an Adaptive Platform Software Component.

*Use Case:* Modeling of a Classic Platform Software Component that communicates with

26 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-25-3"></span>**[RS\_MANI\_00041] Configuration of function groups**

*Upstream requirements:* [RS\\_Main\\_00460](#page-28-12)

–

<span id="page-25-0"></span>**3.4 System Design Overview**

<span id="page-25-1"></span>**3.4.1 System Design Requirements**

*Upstream requirements:* [RS\\_Main\\_00310](#page-27-5)

–

Autosar Platforms that will be used in a System.

common model.

<span id="page-25-2"></span>**[RS\_MANI\_00026] Software Component System Design**

applications.

d

c

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* –

<span id="page-26-0"></span>**[RS\_MANI\_00062] Support for Partial Networking**

partial networks.

mechanism.

functions.

–

**and Service-Oriented communication**

–

*Upstream requirements:* [RS\\_Main\\_01002,](#page-28-9) [RS\\_Main\\_01003](#page-28-10)

*Description:* The Manifest specification shall support the definition and configuration of

*Rationale:* Power saving during vehicle operation time with the partial networking

*Use Case:* The power consumption is reduced by e.g shutting down of seat control

<span id="page-26-1"></span>**[RS\_MANI\_00029] Mapping description between Signal-based communication**

that only support the Service-Oriented communication.

Platform according to a provided mapping description.

only connected to a CAN bus and sends and receives Signals.

27 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

The Manifest specification shall support the communication description between Classic Platform Software Components that are available on an ECU that only supports the Signal-based communication and Adaptive Applications

An application needs to be able to access received Signals and map their content to service oriented communication that is used on the Adaptive

Integration of an application on Adaptive platform that is communicating with a Software Component on Classic Platform that is available on an ECU that is

*Upstream requirements:* [RS\\_Main\\_00420](#page-27-12)

d

c

d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

[\[RS\\_MANI\\_00015\]](#page-7-2) [\[RS\\_MANI\\_00016\]](#page-10-0) [\[RS\\_MANI\\_00021\]](#page-24-0) [\[RS\\_MANI\\_00022\]](#page-24-1)

[\[RS\\_MANI\\_00006\]](#page-14-1) [\[RS\\_MANI\\_00007\]](#page-14-2)

[\[RS\\_MANI\\_00006\]](#page-14-1) [\[RS\\_MANI\\_00007\]](#page-14-2)

[\[RS\\_MANI\\_00003\]](#page-9-0) [\[RS\\_MANI\\_00064\]](#page-20-0) [\[RS\\_MANI\\_00065\]](#page-21-0) [\[RS\\_MANI\\_00066\]](#page-21-1)

[\[RS\\_MANI\\_00004\]](#page-8-2) [\[RS\\_MANI\\_00005\]](#page-10-1)

[\[RS\\_MANI\\_00001\]](#page-8-3) [\[RS\\_MANI\\_00002\]](#page-9-1) [\[RS\\_MANI\\_00003\]](#page-9-0) [\[RS\\_MANI\\_00004\]](#page-8-2)

[\[RS\\_MANI\\_00008\]](#page-17-0) [\[RS\\_MANI\\_00009\]](#page-16-2) [\[RS\\_MANI\\_00011\]](#page-16-3) [\[RS\\_MANI\\_00019\]](#page-18-0) [\[RS\\_MANI\\_00024\]](#page-17-1) [\[RS\\_MANI\\_00025\]](#page-11-0) [\[RS\\_MANI\\_00038\]](#page-18-1) [\[RS\\_MANI\\_00040\]](#page-12-1)

[\[RS\\_MANI\\_00004\]](#page-8-2) [\[RS\\_MANI\\_00030\]](#page-12-2)

[\[RS\\_MANI\\_00004\]](#page-8-2) [\[RS\\_MANI\\_00026\]](#page-25-2)

[\[RS\\_MANI\\_00006\]](#page-14-1) [\[RS\\_MANI\\_00007\]](#page-14-2) [\[RS\\_MANI\\_00008\]](#page-17-0) [\[RS\\_MANI\\_00009\]](#page-16-2) [\[RS\\_MANI\\_00011\]](#page-16-3) [\[RS\\_MANI\\_00017\]](#page-9-2)

[\[RS\\_MANI\\_00040\]](#page-12-1) [\[RS\\_MANI\\_00062\]](#page-26-0)

[\[RS\\_MANI\\_00023\]](#page-24-2)

[\[RS\\_MANI\\_00040\]](#page-12-1)

[\[RS\\_MANI\\_00067\]](#page-21-2)

[\[RS\\_MANI\\_00035\]](#page-7-3)

[\[RS\\_MANI\\_00071\]](#page-22-0)

[\[RS\\_MANI\\_00070\]](#page-22-1)

[\[RS\\_MANI\\_00067\]](#page-21-2)

[\[RS\\_MANI\\_00060\]](#page-15-1)

[\[RS\\_MANI\\_00032\]](#page-12-0)

5

28 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-27-0"></span>**4 Requirements Tracing**

<span id="page-27-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-27-16"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

applications

<span id="page-27-6"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-27-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-27-10"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-27-18"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure access

<span id="page-27-3"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange

groups

<span id="page-27-5"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-27-8"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

<span id="page-27-15"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-27-12"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-27-17"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

internal control flows

Communication Interface

deployment and reallocation of AUTOSAR Application Software

<span id="page-27-19"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_MANI\\_00018\]](#page-23-2)

formats to support work-share in large inter and intra company development

Application Software design methods

continuous timing requirement analysis

software standards and consolidate de-facto standards for basic software

specify system development

to ECU data and services

Communication Protocols

<span id="page-27-13"></span>**Requirement Description Satisfied by [RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_MANI\\_00032\]](#page-12-0)

> platform for high performance computing platforms

<span id="page-27-14"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_MANI\\_00032\]](#page-12-0)

Management for running multiple

Framework towards applications to implement concurrent application

<span id="page-27-11"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_MANI\\_00028\]](#page-19-0) [\[RS\\_MANI\\_00032\]](#page-12-0)

<span id="page-27-4"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_MANI\\_00002\]](#page-9-1) [\[RS\\_MANI\\_00003\]](#page-9-0)

<span id="page-27-7"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_MANI\\_00003\]](#page-9-0) [\[RS\\_MANI\\_00016\]](#page-10-0)

<span id="page-27-9"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_MANI\\_00005\]](#page-10-1) [\[RS\\_MANI\\_00061\]](#page-15-0)

ment of these.

The following table references the requirements specified in [\[5\]](#page-29-5) and links to the fulfill-

4

[\[RS\\_MANI\\_00020\]](#page-23-3)

[\[RS\\_MANI\\_00027\]](#page-11-1)

[\[RS\\_MANI\\_00031\]](#page-13-0)

[\[RS\\_MANI\\_00040\]](#page-12-1)

[\[RS\\_MANI\\_00069\]](#page-22-2)

[\[RS\\_MANI\\_00066\]](#page-21-1)

[\[RS\\_MANI\\_00038\]](#page-18-1)

**Table 4.1: Requirements Tracing**

29 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00021\]](#page-24-0) [\[RS\\_MANI\\_00041\]](#page-25-3)

[\[RS\\_MANI\\_00015\]](#page-7-2) [\[RS\\_MANI\\_00020\]](#page-23-3)

[\[RS\\_MANI\\_00036\]](#page-19-2) [\[RS\\_MANI\\_00040\]](#page-12-1) [\[RS\\_MANI\\_00060\]](#page-15-1) [\[RS\\_MANI\\_00068\]](#page-14-3)

[\[RS\\_MANI\\_00029\]](#page-26-1) [\[RS\\_MANI\\_00063\]](#page-20-1) [\[RS\\_MANI\\_00064\]](#page-20-0) [\[RS\\_MANI\\_00065\]](#page-21-0)

[\[RS\\_MANI\\_00029\]](#page-26-1) [\[RS\\_MANI\\_00063\]](#page-20-1)

[\[RS\\_MANI\\_00008\]](#page-17-0) [\[RS\\_MANI\\_00009\]](#page-16-2) [\[RS\\_MANI\\_00011\]](#page-16-3) [\[RS\\_MANI\\_00014\]](#page-17-2) [\[RS\\_MANI\\_00019\]](#page-18-0) [\[RS\\_MANI\\_00024\]](#page-17-1)

[\[RS\\_MANI\\_00036\]](#page-19-2) [\[RS\\_MANI\\_00071\]](#page-22-0)

**Requirement Description Satisfied by**

crypto-specific HW and SW

to organize mode management on Application, ECU and System level

communication and application

<span id="page-28-7"></span>**[RS\_Main\_01001]** Intra ECU Communication Support [\[RS\\_MANI\\_00014\]](#page-17-2)

service-oriented communication

communication paths dynamically

communication with off-board entities

<span id="page-28-4"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_MANI\\_00037\]](#page-19-1) [\[RS\\_MANI\\_00040\]](#page-12-1)

<span id="page-28-3"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_MANI\\_00031\]](#page-13-0) [\[RS\\_MANI\\_00036\]](#page-19-2)

<span id="page-28-2"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_MANI\\_00031\]](#page-13-0) [\[RS\\_MANI\\_00034\]](#page-13-1)

<span id="page-28-11"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-28-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile memory

<span id="page-28-5"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

<span id="page-28-12"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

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

AUTOSAR\_FO\_RS\_Main

<span id="page-29-5"></span>[5] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

ASAM\_SOVD\_BS\_V1-0-0\_PR.pdf

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-29-4"></span>[4] ASAM Service Oriented Vehicle Diagnostics V1.0.0

30 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-30-0"></span>**6 Change History of this Document**

**version of the Document**

[\[RS\\_MANI\\_00001\]](#page-8-3) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00003\]](#page-9-0) Specification of service interfaces [\[RS\\_MANI\\_00004\]](#page-8-2) Support of application design

[\[RS\\_MANI\\_00006\]](#page-14-1) Support of application deployment

[\[RS\\_MANI\\_00007\]](#page-14-2) Configuration of application startup behavior

[\[RS\\_MANI\\_00014\]](#page-17-2) User defined transport layer mechanisms [\[RS\\_MANI\\_00015\]](#page-7-2) Definition of the nature of a manifest

[\[RS\\_MANI\\_00018\]](#page-23-2) Network connections of the machine

[\[RS\\_MANI\\_00020\]](#page-23-3) Hardware resources of the machine

[\[RS\\_MANI\\_00024\]](#page-17-1) SOME/IP transport layer mechanisms [\[RS\\_MANI\\_00025\]](#page-11-0) Definition and configuration of serialization

[\[RS\\_MANI\\_00021\]](#page-24-0) Description of machine states [\[RS\\_MANI\\_00022\]](#page-24-1) Adaptive Platform configuration [\[RS\\_MANI\\_00023\]](#page-24-2) Adaptive Module configuration

[\[RS\\_MANI\\_00009\]](#page-16-2) Service instance configuration on the network-level

[\[RS\\_MANI\\_00017\]](#page-9-2) Specification of the mapping of Service Interfaces

[\[RS\\_MANI\\_00019\]](#page-18-0) Service discovery message exchange configuration

**Number Heading**

<span id="page-30-1"></span>**6.1 Change History of this Document according to the original**

[\[RS\\_MANI\\_00002\]](#page-9-1) Declaration of provided and required services in an application

[\[RS\\_MANI\\_00005\]](#page-10-1) Configuration of diagnostic capabilities of an application

[\[RS\\_MANI\\_00008\]](#page-17-0) Service interface deployment to a transport layer mechanism

[\[RS\\_MANI\\_00011\]](#page-16-3) Instantiation of provided and required services in an application

[\[RS\\_MANI\\_00016\]](#page-10-0) Usage of data types specifically on the AUTOSAR Adaptive Platform

**Table 6.1: Added Requirements in original Version**

31 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-31-0"></span>**6.2 Change History of this document according to AUTOSAR Re-**

Mapping description between Signal-based communication and Service-

**lease 17-10**

**Number Heading**

[\[RS\\_MANI\\_00029\]](#page-26-1)

<span id="page-31-1"></span>**6.2.1 Added Requirements in 17-10**

[\[RS\\_MANI\\_00026\]](#page-25-2) Software Component System Design [\[RS\\_MANI\\_00027\]](#page-11-1) Support for access to persistent data [\[RS\\_MANI\\_00028\]](#page-19-0) Configuration of Safety protection

[\[RS\\_MANI\\_00031\]](#page-13-0) Interaction with Crypto Software

[\[RS\\_MANI\\_00036\]](#page-19-2) Configuration of security protection

[\[RS\\_MANI\\_00034\]](#page-13-1) Specification of capabilities

<span id="page-31-2"></span>**6.2.2 Changed Requirements in 17-10**

<span id="page-31-3"></span>**6.2.3 Deleted Requirements in 17-10**

[\[RS\\_MANI\\_00001\]](#page-8-3) Adaptive AUTOSAR Application

**Number Heading**

none

Oriented communication

[\[RS\\_MANI\\_00032\]](#page-12-0) Support for platform health management supervision [RS\_MANI\_00033] Interaction with web services based on the REST pattern

[\[RS\\_MANI\\_00035\]](#page-7-3) Definition of an uploadable software package

[\[RS\\_MANI\\_00030\]](#page-12-2) Definition of optional elements in composite data structures

**Table 6.2: Added Requirements in 17-10**

**Table 6.3: Changed Requirements in 17-10**

32 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-32-0"></span>**6.3 Change History of this document according to AUTOSAR Re-**

**Table 6.4: Added Requirements in 18-03**

**Table 6.5: Changed Requirements in 18-03**

<span id="page-32-4"></span>**6.4 Change History of this document according to AUTOSAR Re-**

**Table 6.6: Added Requirements in 18-10**

33 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

**lease 18-03**

**Number Heading**

<span id="page-32-1"></span>**6.3.1 Added Requirements in 18-03**

[\[RS\\_MANI\\_00037\]](#page-19-1) Configuration of logging and tracing [\[RS\\_MANI\\_00038\]](#page-18-1) DDS transport layer mechanisms

[\[RS\\_MANI\\_00041\]](#page-25-3) Configuration of function groups

<span id="page-32-2"></span>**6.3.2 Changed Requirements in 18-03**

<span id="page-32-3"></span>**6.3.3 Deleted Requirements in 18-03**

<span id="page-32-5"></span>**6.4.1 Added Requirements in 18-10**

<span id="page-32-6"></span>**6.4.2 Changed Requirements in 18-10**

[RS\_MANI\_00050] Support of Deterministic Client

**Number Heading**

**lease 18-10**

**Number Heading**

none

none

[\[RS\\_MANI\\_00039\]](#page-11-2) Usage of implementation specific data types [\[RS\\_MANI\\_00040\]](#page-12-1) Support for access to synchronized time

[\[RS\\_MANI\\_00014\]](#page-17-2) User defined transport layer mechanisms

<span id="page-33-0"></span>**6.4.3 Deleted Requirements in 18-10**

<span id="page-33-2"></span>**6.5.1 Added Requirements in 19-03**

<span id="page-33-3"></span>**6.5.2 Changed Requirements in 19-03**

<span id="page-33-4"></span>**6.5.3 Deleted Requirements in 19-03**

<span id="page-33-6"></span>**6.6.1 Added Requirements in 19-11**

[\[RS\\_MANI\\_00066\]](#page-21-1) Service Versioning Blacklist

**lease 19-11**

**Number Heading**

[\[RS\\_MANI\\_00063\]](#page-20-1)

[\[RS\\_MANI\\_00060\]](#page-15-1) Support of Identity and Access Management

[\[RS\\_MANI\\_00061\]](#page-15-0) Support of Diagnostic Interfaces [\[RS\\_MANI\\_00062\]](#page-26-0) Support for Partial Networking

**lease 19-03**

**Number Heading**

<span id="page-33-1"></span>**6.5 Change History of this document according to AUTOSAR Re-**

**Table 6.7: Added Requirements in 19-03**

<span id="page-33-5"></span>**6.6 Change History of this document according to AUTOSAR Re-**

and service-oriented communication

[\[RS\\_MANI\\_00065\]](#page-21-0) Service contract versioning for all Transport Deployment Protocols

**Table 6.8: Added Requirements in 19-11**

34 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00064\]](#page-20-0) Service contract version for a service interface

The Manifest specification shall support the translation between signal-based

none

none

none

<span id="page-34-0"></span>**6.6.2 Changed Requirements in 19-11**

<span id="page-34-1"></span>**6.6.3 Deleted Requirements in 19-11**

<span id="page-34-3"></span>**6.7.1 Added Requirements in R20-11**

[\[RS\\_MANI\\_00067\]](#page-21-2) Raw data stream deployment

<span id="page-34-4"></span>**6.7.2 Changed Requirements in R20-11**

[\[RS\\_MANI\\_00034\]](#page-13-1) Specification of intents

<span id="page-34-5"></span>**6.7.3 Deleted Requirements in R20-11**

<span id="page-34-7"></span>**6.8.1 Added Requirements in R21-11**

[\[RS\\_MANI\\_00068\]](#page-14-3) Support for security event reporting interface definitions

**lease R20-11**

**Number Heading**

**Number Heading**

**lease R21-11**

<span id="page-34-2"></span>**6.7 Change History of this document according to AUTOSAR Re-**

[\[RS\\_MANI\\_00069\]](#page-22-2) Support for deployment definition of the Intrusion Detection System Manager **Table 6.9: Added Requirements in R20-11**

**Table 6.10: Changed Requirements in R20-11**

<span id="page-34-6"></span>**6.8 Change History of this document according to AUTOSAR Re-**

35 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

none

none

none

none

<span id="page-35-0"></span>**6.8.2 Changed Requirements in R21-11**

<span id="page-35-1"></span>**6.8.3 Deleted Requirements in R21-11**

[RS\_MANI\_00033] Interaction with web services based on the REST pattern

**Table 6.11: Deleted Requirements in R21-11**

<span id="page-35-2"></span>**6.9 Change History of this document according to AUTOSAR Re-**

**Table 6.12: Added Requirements in R22-11**

Mapping description between Signal-based communication and

The Manifest specification shall support the translation between

signal-based and service-oriented communication

**Table 6.13: Changed Requirements in R22-11**

36 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

[\[RS\\_MANI\\_00065\]](#page-21-0) Service contract versioning for all Transport Deployment Protocols

[\[RS\\_MANI\\_00002\]](#page-9-1) Declaration of provided and required services in an application

Service-Oriented communication

**Number Heading**

**lease R22-11**

**Number Heading**

**Number Heading**

[\[RS\\_MANI\\_00029\]](#page-26-1)

[\[RS\\_MANI\\_00063\]](#page-20-1)

<span id="page-35-3"></span>**6.9.1 Added Requirements in R22-11**

[\[RS\\_MANI\\_00070\]](#page-22-1) Support for SOVD

<span id="page-35-4"></span>**6.9.2 Changed Requirements in R22-11**

[\[RS\\_MANI\\_00026\]](#page-25-2) Software Component System Design

[\[RS\\_MANI\\_00066\]](#page-21-1) Service Versioning Blocklist

[\[RS\\_MANI\\_00039\]](#page-11-2) Usage of implementation specific data types

[\[RS\\_MANI\\_00064\]](#page-20-0) Service contract version for a service interface

none

<span id="page-36-0"></span>**6.9.3 Deleted Requirements in R22-11**

<span id="page-36-2"></span>**6.10.1 Added Requirements in R23-11**

<span id="page-36-3"></span>**6.10.2 Changed Requirements in R23-11**

<span id="page-36-4"></span>**6.10.3 Deleted Requirements in R23-11**

[RS\_MANI\_00050] Support of Deterministic Client

**Number Heading**

**lease R24-11**

**Number Heading**

**Number Heading**

<span id="page-36-6"></span>**6.11.1 Added Requirements in R24-11**

[\[RS\\_MANI\\_00071\]](#page-22-0) Firewall configuration

<span id="page-36-7"></span>**6.11.2 Changed Requirements in R24-11**

[\[RS\\_MANI\\_00032\]](#page-12-0) Support for platform health management

**lease R23-11**

<span id="page-36-1"></span>**6.10 Change History of this document according to AUTOSAR Re-**

**Table 6.14: Deleted Requirements in R23-11**

<span id="page-36-5"></span>**6.11 Change History of this document according to AUTOSAR Re-**

**Table 6.15: Added Requirements in R24-11**

**Table 6.16: Changed Requirements in R24-11**

37 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

none

none

none

<span id="page-37-0"></span>**6.11.3 Deleted Requirements in R24-11**

38 of 38 Document ID 712: AUTOSAR\_AP\_RS\_ManifestSpecification

none