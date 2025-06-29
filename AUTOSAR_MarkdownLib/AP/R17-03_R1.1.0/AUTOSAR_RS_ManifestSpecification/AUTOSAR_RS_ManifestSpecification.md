**Document Title** Requirements on Manifest

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 712

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 14

Specification

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

• Initial release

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

2 of 14

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Requirements Specification](#page-3-2) 4

[3.1 Application Manifest Overview](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . 5 [3.1.1 Application Manifest Requirements](#page-4-1) . . . . . . . . . . . . . . 5 [3.1.1.1 Application Design](#page-4-2) . . . . . . . . . . . . . . . . . . . 5 [3.1.1.2 Execution](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.2 Deployment Manifest Overview](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.1 Deployment Manifest Requirements](#page-7-1) . . . . . . . . . . . . . . 8 [3.3 Machine Manifest Overview](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3.1 Machine Manifest Requirements](#page-9-1) . . . . . . . . . . . . . . . . 10

[4 Requirements Tracing](#page-11-0) 12

[5 References](#page-12-0) 13

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

[ment](#page-13-0) 14

[6 Change History of this Document according to the original version of the Docu-](#page-13-0)

**Table of Contents**

3 of 14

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

<span id="page-3-3"></span>**[RS\_MANI\_00015] Definition of the nature of a manifest** d

*Description:* AUTOSAR shall define the term "manifest"

specification

c*[\(RS\\_Main\\_00002,](#page-11-1) [RS\\_Main\\_00503\)](#page-12-3)*

TPS\_ManifestSpecification [\[2\]](#page-12-2).

*Type:* draft

*Dependencies:* –

*Material:* –

*Rationale:*

*Supporting*

4 of 14

The Manifest is a formal specification of configuration content that ships along a given

• The Application-related Manifest can be taken to configure the deployment of software, but on the other hand, the same piece of configuration information can

• The machine-related Manifest content describes the configuration of a machine that runs an AUTOSAR adaptive platform, i.e. without any application running on

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-12-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-12-1), chapter Support

This chapter describes all requirements driving the work to define the

adaptive platform it is important to provide a proper definition

— AUTOSAR CONFIDENTIAL —

*Use Case:* Readers want to be able to fully grasp the meaning of the AUTOSAR

A unique understanding of the term "manifest" is an immediate prerequisite for the usage of a manifest. Since the term is so prominent on the AUTOSAR

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-4-0"></span>**3.1 Application Manifest Overview**

<span id="page-4-1"></span>**3.1.1 Application Manifest Requirements**

model.

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00150\)](#page-11-2)*

<span id="page-4-2"></span>**3.1.1.1 Application Design**

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

defined.

*Supporting*

*Description:*

**tion** d

5 of 14

*Rationale:*

*Supporting*

is necessary for the configuration of the middleware.

<span id="page-4-5"></span>**[RS\_MANI\_00001] Adaptive AUTOSAR Application** d

<span id="page-4-4"></span>**[RS\_MANI\_00004] Support of application design** d

*Rationale:* Standardized software component design description.

c*[\(RS\\_Main\\_00150,](#page-11-2) [RS\\_Main\\_00300,](#page-11-3) [RS\\_Main\\_00080,](#page-11-4) [RS\\_Main\\_00310\)](#page-11-5)*

*Use Case:* Development of Application Software Components.

The manifest contains all necessary information about an AUTOSAR application that

*Description:* AUTOSAR shall be able to describe an Adaptive AUTOSAR Application.

*Description:* AUTOSAR shall provide design elements that are necessary to develop and to describe software for the Adaptive AUTOSAR platform.

<span id="page-4-3"></span>**[RS\_MANI\_00002] Declaration of provided and required services in an applica-**

an application with other applications and the platform. *Rationale:* A contract between service consumers and service providers needs to be

— AUTOSAR CONFIDENTIAL —

AUTOSAR shall support the declaration of services that the application implements and uses. This shall be the only way to describe the interaction of

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Use Case:* Software that is uploaded to an AUTOSAR adaptive platform.

The description of the Adaptive AUTOSAR Application represents the prerequisite for the creation of a manifest, i.e. the information the Adaptive Platform needs to integrate the application into the middleware and execution

*Use Case:* The declaration of services allows service consumers to discover services and

c*[\(RS\\_Main\\_00150,](#page-11-2) [RS\\_Main\\_00140,](#page-11-6) [RS\\_Main\\_00330,](#page-12-4) [RS\\_Main\\_00080\)](#page-11-4)*

*Description:* AUTOSAR shall allow the specification of service interfaces that define the

*Rationale:* A service interface defines the way in which applications can interact and

<span id="page-5-0"></span>**[RS\_MANI\_00003] Specification of service interfaces** d

service functionality.

exchange information.

application.

model author.

application.

Management.

the Diagnostic Management.

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00080\)](#page-11-4)*

*Description:*

*Rationale:*

*Supporting*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00320\)](#page-12-5)*

*Type:* draft

*Dependencies:* –

6 of 14

*Use Case:*

*Supporting*

to use them. Only the Service description is visible to the outside world.

Application Design, generation of C++ proxies and skeletons from the service

AUTOSAR shall allow the specification of a mapping of service interfaces such that the granularity of service-oriented communication can be controlled by the

A service interface defines the way in which an application can interact and exchange information. However, there are cases where the choice made by application developers is not met by the designers of external communication.

interface description in order to implement the service interface of an

c*[\(RS\\_Main\\_00150,](#page-11-2) [RS\\_Main\\_00060,](#page-11-7) [RS\\_Main\\_00190,](#page-11-8) [RS\\_Main\\_00330,](#page-12-4)*

*Use Case:* Application designers and designers of external communication have different

<span id="page-5-1"></span>**[RS\_MANI\_00005] Configuration of diagnostic capabilities of an application** d

*Description:* AUTOSAR shall support the configuration of diagnostic capabilities of an

*Rationale:* Each application shall be able to describe how it interacts with the Diagnostic

*Use Case:* Description of diagnostic services the application implements and provides to

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

approaches onto granularity of service definition.

<span id="page-5-2"></span>**[RS\_MANI\_00017] Specification of the mapping of Service Interfaces** d

*Supporting*

**platform** d

*Description:*

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00513\)](#page-12-6)*

*Type:* draft

*Dependencies:* –

*Material:* –

<span id="page-6-0"></span>**3.1.1.2 Execution**

*Type:* draft

*Dependencies:* –

*Supporting*

c*()*

7 of 14

design.

variable data.

<span id="page-6-1"></span>**[RS\_MANI\_00006] Support of application deployment** d

application deployment

each process individually.

c*[\(RS\\_Main\\_00260,](#page-11-9) [RS\\_Main\\_00080\)](#page-11-4)*

usage of data types.

platform, e.g. vector or string.

<span id="page-6-3"></span>**[RS\_MANI\_00025] Definition and configuration of serialization** d

<span id="page-6-2"></span>**[RS\_MANI\_00016] Usage of data types specifically on the AUTOSAR adaptive**

types natively available on the AUTOSAR adaptive platform *Rationale:* An application on the AUTOSAR adaptive platform shall be able to describe the

*Use Case:* Usages of data types that are natively available on the AUTOSAR adaptive

*Description:* AUTOSAR shall allow to define and configure the serialization in the application

*Rationale:* Serialization code is generated out of the service description and is linked with the application component object file to an application binary.

*Use Case:* SOME/IP serialization properties like length fields that are put in front of

*Description:* The manifest shall support a connection between application design and

*Use Case:* The Execution Manager uses the manifest content to start up and configure

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Definition of an executable that at runtime makes a POSIX process.

The AUTOSAR Adpative platform shall support the usage of data types as defined in classic AUTOSAR and shall also support additional or deviating data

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

8 of 14

**tion** d

*Supporting*

c*[\(RS\\_Main\\_00320,](#page-12-5) [RS\\_Main\\_00049,](#page-11-10) [RS\\_Main\\_00050\)](#page-11-11)*

c*[\(RS\\_Main\\_00320,](#page-12-5) [RS\\_Main\\_00049,](#page-11-10) [RS\\_Main\\_00050\)](#page-11-11)*

<span id="page-7-0"></span>**3.2 Deployment Manifest Overview**

<span id="page-7-1"></span>**3.2.1 Deployment Manifest Requirements**

respective services.

instances.

instances shall be defined.

<span id="page-7-2"></span>**[RS\_MANI\_00007] Configuration of application startup behavior** d

dependent on the current machine state

*Description:* The manifest shall support the configuration of an application startup that is

*Use Case:* The Execution Manager uses the manifest content to start up and shutdown each process depending on the available machine state.

The Manifest contains all necessary information about the deployment of an AUTOSAR application onto the adaptive AUTOSAR platform that is necessary for the configuration

<span id="page-7-4"></span>**[RS\_MANI\_00011] Instantiation of provided and required services in an applica-**

*Use Case:* Camera Service may be instantiated as FrontCamera and RearCamera

— AUTOSAR CONFIDENTIAL —

<span id="page-7-3"></span>c*[\(RS\\_Main\\_00280,](#page-11-12) [RS\\_Main\\_00505,](#page-12-7) [RS\\_Main\\_00320,](#page-12-5) [RS\\_Main\\_01005\)](#page-12-8)*

The manifest shall support the instantiation of provided and required services in an application by defining service instances and assigning these to the

Each time an application is instantiated on a machine for each provided service and for each required service a service instance shall be defined. Each time a single service is used in different roles within a single application different

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Rationale:* Different machine states require a different set of (executed) applications

**[RS\_MANI\_00009] Service instance configuration on the network-level** d

*Description:* The manifest shall support the configuration of service instances on the

c*[\(RS\\_Main\\_00280,](#page-11-12) [RS\\_Main\\_00505,](#page-12-7) [RS\\_Main\\_00320,](#page-12-5) [RS\\_Main\\_01005\)](#page-12-8)*

c*[\(RS\\_Main\\_00280,](#page-11-12) [RS\\_Main\\_00505,](#page-12-7) [RS\\_Main\\_00320,](#page-12-5) [RS\\_Main\\_01005\)](#page-12-8)*

<span id="page-8-2"></span>**[RS\_MANI\_00014] User defined transport layer mechanisms** d

not standardized by AUTOSAR.

<span id="page-8-1"></span>**[RS\_MANI\_00024] SOME/IP transport layer mechanisms** d

several transport layer mechanisms.

deployment decisions.

mechanisms

*Rationale:* For each service that is provided or requested on a machine a service instance

*Use Case:* Facilitate the definition of service instances without requiring the definition of a

<span id="page-8-0"></span>**[RS\_MANI\_00008] Service interface deployment to a transport layer mechanism**

*Description:* The manifest shall support the deployment of a service interface to one or

*Rationale:* Different service interfaces support different transport mechanisms because of

*Use Case:* Offering of a service interface via SOME/IP and/or user-defined transport layer

*Description:* The manifest shall support the usage of transport layer mechanisms that are

transport layers that are not standardized by AUTOSAR

*Description:* The manifest shall support the usage of the SOME/IP transport layer

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

*Use Case:* Usage of shared memory based IPC transport mechanism not standardized by AUTOSAR. Interaction with DDS-based systems/ECUs.

Adaptive AUTOSAR applications shall be able to communicate with

non-AUTOSAR applications located on the same or on remote ECUs using

network-level and the assignment of these service instances to a machine.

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

c*[\(RS\\_Main\\_01001,](#page-12-9) [RS\\_Main\\_01005\)](#page-12-8)*

mechanism.

*Supporting*

*Rationale:*

*Supporting*

9 of 14

*Supporting*

d

shall be defined.

component model.

Adaptive AUTOSAR applications shall be able to communicate with other adaptive (or classic) AUTOSAR applications located on remote ECUs using

SOME/IP transport layer mechanisms.

<span id="page-9-3"></span>**[RS\_MANI\_00019] Service discovery message exchange configuration** d

*Description:* The manifest shall provide means to configure the service discovery message exchange for the different supported transport layer mechanisms

The Manifest contains all necessary information about the configuration of a machine.

*Description:* The manifest shall provide means to configure the network connections of a

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

Service discovery messages are exchanged in the System with multicast addressing to a specific configured IP multicast address at a specific configured

*Use Case:* Standardized service-oriented communication.

c*[\(RS\\_Main\\_00280,](#page-11-12) [RS\\_Main\\_00505,](#page-12-7) [RS\\_Main\\_01005\)](#page-12-8)*

port number

<span id="page-9-0"></span>**3.3 Machine Manifest Overview**

<span id="page-9-1"></span>**3.3.1 Machine Manifest Requirements**

machine.

*Use Case:* IPv4 and IPv6 configuration.

*Use Case:* SOME/IP service discovery configuration

c*[\(RS\\_Main\\_00280,](#page-11-12) [RS\\_Main\\_00505,](#page-12-7) [RS\\_Main\\_01005\)](#page-12-8)*

<span id="page-9-2"></span>**[RS\_MANI\_00018] Network connections of the machine** d

<span id="page-9-4"></span>**[RS\_MANI\_00020] Hardware resources of the machine** d

*Rationale:* Configure the network connections for in-vehicle usage.

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00230\)](#page-11-13)*

*Supporting*

10 of 14

*Description:* The manifest shall provide means to describe the hardware resources of a

*Use Case:* Description of available RAM. Description of available CPU power.

*Description:* The manifest shall provide means to describe available machine states. *Rationale:* Provides mechanism to define machine states for various operational

*Description:* The manifest shall provide means to configure the adaptive platform on a

*Rationale:* Decision which Adaptive Modules and their respective configuration are

*Description:* The manifest shall provide means to configure the instance of a module on a

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

WatchdogManagement, but not Diagnostics.

For one dedicated Platform Instance the following Adaptive Modules are deployed: ExecutionManagment, CommunicationManagement and

*Rationale:* The knowledge of existing hardware resources is essential if new applications

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00002\)](#page-11-1)*

*Type:* draft

*Dependencies:* –

11 of 14

*Use Case:*

*Supporting*

*Supporting*

*Supporting*

machine.

c*[\(RS\\_Main\\_00503,](#page-12-3) [RS\\_Main\\_00435\)](#page-12-10)*

c*[\(RS\\_Main\\_00002,](#page-11-1) [RS\\_Main\\_00460\)](#page-12-11)*

are allocated to the machine.

<span id="page-10-0"></span>**[RS\_MANI\_00021] Description of machine states** d

*Use Case:* Application is running only in a given machine state.

deployed to a specific machine.

<span id="page-10-1"></span>**[RS\_MANI\_00022] Adaptive Platform configuration** d

specific machine.

<span id="page-10-2"></span>**[RS\_MANI\_00023] Adaptive Module configuration** d

specific machine. *Rationale:* Configuration of Watchdog and OS.

*Use Case:* Configure the effective access role of OS.

conditions

*Supporting*

of these.

12 of 14

*Material:* –

c*[\(RS\\_Main\\_00002\)](#page-11-1)*

<span id="page-11-0"></span>**4 Requirements Tracing**

The following table references the features specified in [\[3\]](#page-12-12) and links to the fulfillments

**Feature Description Satisfied by**

Management for running multiple applications

towards applications to implement concurrent

component model for Application Software

communication mechanisms for applications

non-AUTOSAR software on the same ECU

runtime, for production and services purposes

communication interfaces for the onboard data exchange between ECUs with different software

support work-share in large inter and intra

— AUTOSAR CONFIDENTIAL —

reallocation of AUTOSAR Application Software

interface for communication between Applications

high performance computing platforms

<span id="page-11-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

<span id="page-11-11"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-11-7"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-11-4"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-11-6"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-11-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-11-8"></span>**[RS\_Main\_00190]** AUTOSAR shall support interoperability with

<span id="page-11-13"></span>**[RS\_Main\_00230]** AUTOSAR shall support network topologies including gateways

<span id="page-11-12"></span>**[RS\_Main\_00280]** AUTOSAR shall provide standardized

platforms

<span id="page-11-9"></span>**[RS\_Main\_00260]** AUTOSAR shall provide diagnostics means during

<span id="page-11-3"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-11-5"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

application internal control flows.

<span id="page-11-10"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

AUTOSAR AP Release 17-03

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00021\]](#page-10-0) [\[RS\\_MANI\\_00022\]](#page-10-1) [\[RS\\_MANI\\_00023\]](#page-10-2)

[\[RS\\_MANI\\_00006\]](#page-6-1) [\[RS\\_MANI\\_00007\]](#page-7-2)

[\[RS\\_MANI\\_00006\]](#page-6-1) [\[RS\\_MANI\\_00007\]](#page-7-2)

[\[RS\\_MANI\\_00003\]](#page-5-0)

[\[RS\\_MANI\\_00002\]](#page-4-3) [\[RS\\_MANI\\_00003\]](#page-5-0) [\[RS\\_MANI\\_00004\]](#page-4-4) [\[RS\\_MANI\\_00005\]](#page-5-1)

[\[RS\\_MANI\\_00002\]](#page-4-3)

[\[RS\\_MANI\\_00001\]](#page-4-5) [\[RS\\_MANI\\_00002\]](#page-4-3) [\[RS\\_MANI\\_00003\]](#page-5-0) [\[RS\\_MANI\\_00004\]](#page-4-4)

[\[RS\\_MANI\\_00003\]](#page-5-0)

[\[RS\\_MANI\\_00018\]](#page-9-2)

[\[RS\\_MANI\\_00005\]](#page-5-1)

[\[RS\\_MANI\\_00008\]](#page-8-0) [\[RS\\_MANI\\_00009\]](#page-7-3) [\[RS\\_MANI\\_00011\]](#page-7-4) [\[RS\\_MANI\\_00019\]](#page-9-3) [\[RS\\_MANI\\_00024\]](#page-8-1)

[\[RS\\_MANI\\_00004\]](#page-4-4)

[\[RS\\_MANI\\_00004\]](#page-4-4)

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

<span id="page-12-5"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify all

Software on an ECU

<span id="page-12-4"></span>**[RS\_Main\_00330]** AUTOSAR shall support the principle of information hiding

<span id="page-12-11"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-12-3"></span>**[RS\_Main\_00503]** AUTOSAR shall provide a Software Platform that

<span id="page-12-7"></span>**[RS\_Main\_00505]** AUTOSAR support the interaction of onboard

<span id="page-12-6"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

<span id="page-12-8"></span>**[RS\_Main\_01005]** AUTOSRA shall establish communication paths

dynamically

<span id="page-12-1"></span>[1] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-12-0"></span>**5 References**

<span id="page-12-2"></span>[2] Specification of Manifest

AUTOSAR\_RS\_Main

<span id="page-12-12"></span>[3] Main Requirements

13 of 14

different programming languages

<span id="page-12-10"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

System level

after production

aspects necessary to integrate Application

mode management on Application, ECU and

supports adaptation of communication topology

<span id="page-12-9"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_MANI\\_00014\]](#page-8-2)

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

application software with offboard systems.

AUTOSAR AP Release 17-03

[\[RS\\_MANI\\_00006\]](#page-6-1) [\[RS\\_MANI\\_00007\]](#page-7-2) [\[RS\\_MANI\\_00008\]](#page-8-0) [\[RS\\_MANI\\_00009\]](#page-7-3) [\[RS\\_MANI\\_00011\]](#page-7-4) [\[RS\\_MANI\\_00017\]](#page-5-2)

[\[RS\\_MANI\\_00002\]](#page-4-3) [\[RS\\_MANI\\_00003\]](#page-5-0)

[\[RS\\_MANI\\_00020\]](#page-9-4)

[\[RS\\_MANI\\_00021\]](#page-10-0)

[\[RS\\_MANI\\_00015\]](#page-3-3) [\[RS\\_MANI\\_00020\]](#page-9-4)

[\[RS\\_MANI\\_00008\]](#page-8-0) [\[RS\\_MANI\\_00009\]](#page-7-3) [\[RS\\_MANI\\_00011\]](#page-7-4) [\[RS\\_MANI\\_00019\]](#page-9-3) [\[RS\\_MANI\\_00024\]](#page-8-1)

[\[RS\\_MANI\\_00016\]](#page-6-2)

[\[RS\\_MANI\\_00008\]](#page-8-0) [\[RS\\_MANI\\_00009\]](#page-7-3) [\[RS\\_MANI\\_00011\]](#page-7-4) [\[RS\\_MANI\\_00014\]](#page-8-2) [\[RS\\_MANI\\_00019\]](#page-9-3) [\[RS\\_MANI\\_00024\]](#page-8-1)

<span id="page-13-0"></span>**6 Change History of this Document according to the**

[\[RS\\_MANI\\_00002\]](#page-4-3) Declaration of provided and required services in an application

[\[RS\\_MANI\\_00005\]](#page-5-1) Configuration of diagnostic capabilities of an application

[\[RS\\_MANI\\_00008\]](#page-8-0) Service interface deployment to a transport layer mechanism

[\[RS\\_MANI\\_00011\]](#page-7-4) Instantiation of provided and required services in an application

[\[RS\\_MANI\\_00016\]](#page-6-2) Usage of data types specifically on the AUTOSAR adaptive platform

**Table 6.1: Added Requirements in original Version**

— AUTOSAR CONFIDENTIAL —

Document ID 712: AUTOSAR\_RS\_ManifestSpecification

**original version of the Document**

[\[RS\\_MANI\\_00001\]](#page-4-5) Adaptive AUTOSAR Application

[\[RS\\_MANI\\_00003\]](#page-5-0) Specification of service interfaces [\[RS\\_MANI\\_00004\]](#page-4-4) Support of application design

[\[RS\\_MANI\\_00006\]](#page-6-1) Support of application deployment

[\[RS\\_MANI\\_00007\]](#page-7-2) Configuration of application startup behavior

[\[RS\\_MANI\\_00014\]](#page-8-2) User defined transport layer mechanisms [\[RS\\_MANI\\_00015\]](#page-3-3) Definition of the nature of a manifest

[\[RS\\_MANI\\_00018\]](#page-9-2) Network connections of the machine

[\[RS\\_MANI\\_00020\]](#page-9-4) Hardware resources of the machine

[\[RS\\_MANI\\_00024\]](#page-8-1) SOME/IP transport layer mechanisms [\[RS\\_MANI\\_00025\]](#page-6-3) Definition and configuration of serialization

[\[RS\\_MANI\\_00021\]](#page-10-0) Description of machine states [\[RS\\_MANI\\_00022\]](#page-10-1) Adaptive Platform configuration [\[RS\\_MANI\\_00023\]](#page-10-2) Adaptive Module configuration

14 of 14

[\[RS\\_MANI\\_00009\]](#page-7-3) Service instance configuration on the network-level

[\[RS\\_MANI\\_00017\]](#page-5-2) Specification of the mapping of Service Interfaces

[\[RS\\_MANI\\_00019\]](#page-9-3) Service discovery message exchange configuration

**Number Heading**