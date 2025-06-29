**Document Title** Requirements on Automated

**Document Change History**

1 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 911

Driving Interfaces

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Constraints and assumptions](#page-5-1) 6

[5 Functional Overview](#page-5-2) 6

[6 Requirements Specification](#page-6-0) 7

[7 Requirements Tracing](#page-14-0) 15

[8 References](#page-15-0) 16

3 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

[6.1 Sensor Types](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [6.2 Sensor Interface](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [6.3 Replay of recorded sensor data](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

This document specifies requirements of the AUTOSAR Adaptive Platform on the Sensor Interface. The motivation of Sensor interfaces is to specify the service interfaces

4 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

<span id="page-3-0"></span>**1 Scope of Document**

based on the defintion in the ISO 23150.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-15-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-15-1), chapter Support

5 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

HiL Hardware in the Loop

MiL Model in the Loop

USS UltraSonic Sensor XiL ... in the Loop

<span id="page-5-1"></span>**4 Constraints and assumptions**

<span id="page-5-2"></span>**5 Functional Overview**

**Terms: Description:**

AUTOSAR Glossary [\[2\]](#page-15-2).

ADI Automated Driving Interfaces AEB Autonomous Emergency Braking

LIDAR LIght Detection And Ranging

OEM Original Equipment Manufacturer OSI Open Simulation Interface RADAR RAdio Detection And Ranging SAE Society of Automotive Engineers

ISO International Organization for Standardization

V2X Vehicle-to-X-Communication is the generic term for various

The acronyms/abbreviations and terms not provided in tables above are included in the

A key point to meet the challenges of developing automated driving functions, especially SAE J3016 automation level 3-5, is standardization: There is a huge potential in reducing development and validation costs by standardizing subsections of the complex hardware and software setup for automated driving functions. Sensors for detecting the vehicle environment and its connected environmental models are considered major enablers for automated driving. The current focus is on the standardization of sensor interfaces that serve as an input to environmental models or data fusion algorithms which in turn serve as the input for automated driving functions equal or greater than SAE level 3. Specifically, the focus is on interfaces for on-board sensors that can independently perceive their environment for performing safety critical tasks, e.g. camera, radar, lidar and ultrasonic sensors. This includes the actual measurement data as well as dynamically changing sensor performance values such as the currently estimated detection range. Other information sources like V2X and maps are consid-

6 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

mobile networks.

communication technologies in automotive, including vehicle-tovehicle (V2V) and vehicle-to-infrastructure (V2I) communication. The information is either transmitted directly between vehicles, between vehicle and roadside infrastructure or by using existing

**Abbreviation / Acronym: Description:** AD Automated Driving

ered as potential extensions. With the resulting standardized sensor interfaces, OEMs, suppliers, service providers and tool providers can reduce their costs and time for the

Currently, the interfaces of sensors for automated driving functions are proprietary and differ between suppliers. Thus, the integration of a new sensor requires a lot of effort as both the semantic as well as the logical interface need to be specified and developed according to functional safety requirements. There is an ongoing standardization of the semantic interfaces in the ISO 23150, i.e. the ISO defines which sensor data or signals are mandatory or optional and how are they defined, e.g. in terms of coordinate systems and units. The standardization of sensor interfaces aims at creating a well accepted specification, that builds on and is compliant to the sensor interface specification released by the International Organization for Standardization (ISO). While the ISO specification mainly focuses on the semantic definition of interfaces for different sensors, the Sensor Interfaces specification of the AUTOSAR Adaptive platform covers all additional aspects to make it fully compliant to the Adaptive platform. This document includes requirements on camera, radar, lidar and ultrasonic sensors interfaces as de-

<span id="page-6-2"></span>**[RS\_ADI\_00001] The ADI shall support the camera sensor technology for on-**

*Description:* The automated driving interface shall support the camera sensor types defined

with a standardized interface to different camera types.

*Use Case:* Access camera sensor signals using the ADI for e.g. automated emergency

<span id="page-6-3"></span>**[RS\_ADI\_00002] The ADI shall support the lidar sensor technology for on-board**

7 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

Camera sensor technology is used for most automated driving functions and fusion algorithm development based on Adaptive Platform shall be supported

by ISO-23150 in the domain of automated driving.

development and validation of automated driving functions.

fined in ISO 23150.

<span id="page-6-1"></span>**6.1 Sensor Types**

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

**board sensors** d

*Rationale:*

*Supporting Material:*

**sensors** d

Further details are described in [\[3\]](#page-15-3).

<span id="page-6-0"></span>**6 Requirements Specification**

brake.

ISO-23150

*Description:* The automated driving interface shall support the lidar sensor types defined by

*Use Case:* Access lidar sensor signals using the ADI for e.g. creation of environmental

<span id="page-7-0"></span>**[RS\_ADI\_00003] The ADI shall support the radar sensor technology for on-board**

*Description:* The automated driving interface shall support the radar sensor types defined by

Radar sensor technology is used for most automated driving functions and fusion algorithm development based on Adaptive Platform shall be supported

Ultrasonic sensor technology is used for some automated driving functions. Algorithm development based on Adaptive Platform shall be supported with a

ISO-23150 in the domain of automated driving.

with a standardized interface to different radar types.

*Use Case:* Access radar sensor signals using the ADI for e.g. adaptive cruise control.

<span id="page-7-1"></span>**[RS\_ADI\_00004] The ADI shall support the ultrasonic sensor technology for on-**

*Description:* The automated driving interface shall support the ultrasonic sensor types defined by ISO-23150 in the domain of automated driving.

standardized interface to different ultrasonic types.

*Use Case:* Access ultrasonic sensor signals using the ADI for e.g. park distance control.

8 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

Lidar sensor technology is used for automated driving functions and fusion algorithm development based on Adaptive Platform shall be supported with a

ISO-23150 in the domain of automated driving.

standardized interface to different lidar types.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

**board sensors** d

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

maps.

ISO-23150

ISO-23150

ISO-23150

*Rationale:*

*Supporting Material:*

**sensors** d

*Rationale:*

*Supporting Material:*

<span id="page-8-1"></span>**[RS\_ADI\_00005] The ADI shall be open for future extensions towards new sensor**

*Description:* The ADI shall be open for future extensions towards new sensor technologies,

<span id="page-8-2"></span>**[RS\_ADI\_00006] The ADI shall provide interfaces which enable exchangeability of service compatible AUTOSAR Adaptive applications without changing the rest**

Rationale should be based on stakeholder view:

Exchange of sensors as well as updating of data fusion application should be possible without adapting the application binaries on the respective target. Binaries include compiled code, but not calibration data, e.g. opening angle,

All these criteria as described above are supported by the AUTOSAR services

Supplier: does not want to have engineering efforts on his side while supplying

OEM: Does not want to have migration / interoperability efforts when switching

specification. Replacement of data fusion or sensor application by new version

Exchange of a sensor by another sensor with the same capabilities or

<span id="page-8-3"></span>**[RS\_ADI\_00007] The ADI shall enable use cases with different resource limita-**

9 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

**technologies** d

*Rationale:*

*Use Case: Supporting Material:*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

**of the system.** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**tions.** d

*Dependencies:* –

*Type:* draft

<span id="page-8-0"></span>**6.2 Sensor Interface**

i.e. to V2X.

range min/max.

a sensor to an OEM.

(e.g. by over-the-air update).

concept.

sensors.

ISO-23150

c*[\(RS\\_Main\\_00060,](#page-14-1) [RS\\_Main\\_00150\)](#page-14-2)*

–

The ADI shall respect resource limits (e.g. for network bandwidth, storage) by

For low-end systems, there are cost and performance constraints on the sensor resources. For high-end systems, best performance even at a high cost may be desirable. For anything in between, certain tradeoff between cost, performance

To address the entire spectrum of use cases, a multitude of interface profiles

e.g. defining multiple service profiles for each sensor type defined by ISO-23150. These service profiles shall be based on sensor performance classes with respect to usage scenarios (e.g. low-end and high-end

*Type:* draft

performance scenarios).

ISO-23150

conditional element.

specified optionally.

ISO-23150

for Standardization (ISO).

c*[\(RS\\_Main\\_00060,](#page-14-1) [RS\\_Main\\_00150\)](#page-14-2)*

and feature set needs to be done.

based on sensor performance classes are necessary.

*Use Case:* Support various sensor resource constraints (performance, cost, feature set) for Automated Driving systems of different performance-tiers.

<span id="page-9-0"></span>**[RS\_ADI\_00012] The ADI shall support the ISO-23150 interfaces and ISO-23150**

The ADI specification shall include all ISO-23150 interfaces. *Rationale:* The base of standardization for ADI is defined by the International Organization

<span id="page-9-1"></span>**[RS\_ADI\_00013] The ADI shall interpret the ISO-23150 compliant to AUTOSAR** d

10 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

The ADI specification shall include all ISO-23150 interface signals. An application should be able to access each ISO-23150 interface signal, no matter if the ISO-23150 interface signal is mandatory, design-time optional or a

An AUTOSAR Adaptive application supplying ADI interfaces should be able to use all elements (ISO-23150 interfaces and ISO-23150 signals) which are defined by the ISO-23150, regardless of whether the elements are e.g.

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**interface signals** d

*Description:*

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Description:* The ADI specification shall support all ISO-23150 definitions with AUTOSAR

*Use Case:* If the ISO-23150 defines a constant version id as an interface signal then this interface signal could be adapted to a method in AUTOSAR.

<span id="page-10-0"></span>**[RS\_ADI\_00014] The ADI shall be aligned with the semantics of the correspond-**

*Rationale:* The base of standardization for ADI is defined by the International Organization

E.g. ISO-23150 unit definitions are used for ADI interface.

E.g. ISO-23150 signal definitions are used for ADI elements, e.g. relative

The ADI shall e.g. group the logical elements of the ISO-23150 into reduced group-sets containing either mandatory or non-mandatory elements which clients could subscribe to. Non-mandatory elements are optional and/or conditional elements of the sensor list. The grouping shall be performed based

on the inter-relation and dependency of mandatory and non-mandatory

Providing interface sets for each combination of non-mandatory elements would dramatically increase the number of sensor interfaces (>1000). Therefore, grouping elements into mandatory and non-mandatory sets shall

5

11 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

*Description:* The semantic definition of each ISO-23150 signal should be identical in ISO-23150 interfaces and the corresponding ADI API.

<span id="page-10-1"></span>**[RS\_ADI\_00015] The ADI shall limit the transmission of unused data.** d

limit the number of sensor interfaces.

See SRSDiagnostics of AUTOSAR classic 4.2.2 for examples. In contrast to SRSDiagnostics the ISO-23150 document is not available at the moment and

means as long as they appear feasible.

this requirement is more coarse grained.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Type:* draft

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

ISO-23150

for Standardization.

ISO-23150

elements.

velocity or absolute velocity.

**ing elements in the ISO-23150.** d

*Rationale:*

*Supporting Material:*

4

*Use Case:* A sensor provides a mandatory and several non-mandatory group-sets. Clients

<span id="page-11-0"></span>**[RS\_ADI\_00016] The ADI specification shall support the replacement of a sensor by another one providing more profiles without recompilation of the client**

adapting the application binaries.

Exchange of sensors with improved ones needs to be possible without

Supplier: does not want to have engineering efforts while supplying a sensor to

OEM: Does not want to have migration / interoperability efforts when switching

Exchange of a sensor by a newer sensor that still supports the required profiles. Replacement of sensor at car repair or reuse of sensors for different models. E.g. a new sensor has color information which is used in a new setup but the sensor can be reused in an older configuration where color is not required.

A profile contains the list of data items and update frequencies.

<span id="page-11-1"></span>**[RS\_ADI\_00017] The ADI specification shall support the replacement of a sensor by another one providing less profiles without recompilation of the client**

A profile contains the list of data items and update frequencies.

5

12 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

Rationale should be based on stakeholder view:

Exchange of sensors with less powerful ones needs to be possible without adapting the application binaries when the sensor is sufficient for the use-case.

Supplier: does not want to have engineering efforts while supplying a client

OEM: Does not want to have migration / interoperability efforts when reusing

Rationale should be based on stakeholder view:

may subscribe to different group-sets based on its sensor usage requirements.

*Dependencies:* –

ISO-23150

an OEM.

sensors.

ISO-23150

**software if the removed profiles are not used.** d

application to an OEM.

client software.

c*[\(RS\\_Main\\_00060,](#page-14-1) [RS\\_Main\\_00150\)](#page-14-2)*

c*[\(RS\\_Main\\_00060,](#page-14-1) [RS\\_Main\\_00150\)](#page-14-2)*

*Supporting Material:*

**software.** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Description:*

*Rationale:*

4

<span id="page-12-0"></span>**[RS\_ADI\_00018] The ADI specification shall enable AUTOSAR Adaptive applica-**

*Description:* An application shall be able to access and process the most recent data from a

*Use Case:* A sensor provides data more frequently than it is able or required to process.

<span id="page-12-1"></span>**[RS\_ADI\_00019] The ADI shall provide interface specifications that support an automatic translation of an interface specification to an implementable service**

*Description:* For a given ADI service interface specification, a developer or a tool shall be

5

13 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

To implement a service in C++, data types are required to be known and fixed at compile time. Therefore, the ADI interfaces need to be specified up to the

In a tool, the user select one or multiple sensor interfaces from the ADI. Then, the tool generates the C++ implementation of a data fusion service for the

able to generate the interface for the service.

implementation level.

selected sensor interfaces.

sensor, i.e. it shall be possible for an application to skip data frames.

Many automated driving functions derive their decisions from the current environment state, e.g. the positions, driving directions and velocities of all relevant objects in the host vehicle's surrounding. For that, it is more important to access and process the most recent sensor data than processing all sensor data as the states of the objects may rapidly change, e.g. due to a sudden

**tions to discard sensor data when newer sensor data is available.** d

Exchange of a sensor by a newer sensor that still provides the used profiles. An already existing client application shall run in a system that has less powerful sensors but still provides the used profiles. E.g. A parking application, using low precision ultrasonic, when developed into a full equipped system, shall still be able to run in a system that only provides low precision ultrasonic sensors.

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

ISO-23150

deceleration.

ISO-23150

c*[\(RS\\_Main\\_00060,](#page-14-1) [RS\\_Main\\_00150\)](#page-14-2)*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**interface.** d

*Rationale:*

*Use Case:*

4

<span id="page-13-1"></span>**[RS\_ADI\_00020] A network of AUTOSAR Adaptive applications using the sensor**

<span id="page-13-2"></span>**[RS\_ADI\_00021] A network of applications using the sensor interfaces should be**

<span id="page-13-3"></span>**[RS\_ADI\_00022] The sensor interfaces should allow AUTOSAR Adaptive appli-**

14 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

**able to support recorded sensor data from any arbitrary time.** d

replay of data at any given time.

**cations to produce the same output with replayed sensor data.** d

For validation and debugging purposes a network of applications shall be stimulated with recorded sensor data and the same sensor configuration. The output is the result of a computation chain of the connected applications. For validation and debugging purposes the recorded data should be self-consistent.

An application using the sensor interfaces should be able to support recorded sensor data with the same ADI configuration (interfaces, repetition rate etc.) as

For validation and debugging purposes the applications shall be stimulated with recorded sensor data at: - beginning of the recording - some arbitrary point of

Usually just particular scenarios within a recorded stream are from interest. To be able to analyse scenarios within a stream the interfaces should support the

**interfaces should be able to run with replayed recorded sensor data.** d

*Supporting Material:*

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

ISO-23150

<span id="page-13-0"></span>**6.3 Replay of recorded sensor data**

used for recording.

*Use Case:* Validation of data fusion applications.

ISO-23150

the recording

*Use Case:* Validation of data fusion applications.

ISO-23150

Typical approaches to achieve this is that the network of ARA applications form a directed acyclic graph (DAG), i.e. the network does not include feedback loops. The acyclic graph will not change during runtime. Reuse of recorded sensor data for all applications proceeding a modified application in a DAG.

*Rationale:* To reproduce issues that have occurred during recording the applications must be fed in a way that allows to produce the same output.

The following table references the features specified in [\[4\]](#page-15-4) and links to the fulfillments

**Requirement Description Satisfied by**

interface for communication between Applications

reallocation of AUTOSAR Application Software

15 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

<span id="page-14-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-14-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-14-1)*

*Use Case:* Validation of data fusion applications.

ISO-23150

<span id="page-14-0"></span>**7 Requirements Tracing**

*Description:*

*Supporting Material:*

of these.

AUTOSAR AP R20-11

[\[RS\\_ADI\\_00001\]](#page-6-2) [\[RS\\_ADI\\_00002\]](#page-6-3) [\[RS\\_ADI\\_00003\]](#page-7-0) [\[RS\\_ADI\\_00004\]](#page-7-1) [\[RS\\_ADI\\_00005\]](#page-8-1) [\[RS\\_ADI\\_00006\]](#page-8-2) [\[RS\\_ADI\\_00007\]](#page-8-3) [\[RS\\_ADI\\_00012\]](#page-9-0) [\[RS\\_ADI\\_00013\]](#page-9-1) [\[RS\\_ADI\\_00014\]](#page-10-0) [\[RS\\_ADI\\_00015\]](#page-10-1) [\[RS\\_ADI\\_00016\]](#page-11-0) [\[RS\\_ADI\\_00017\]](#page-11-1) [\[RS\\_ADI\\_00018\]](#page-12-0) [\[RS\\_ADI\\_00019\]](#page-12-1) [\[RS\\_ADI\\_00020\]](#page-13-1) [\[RS\\_ADI\\_00021\]](#page-13-2) [\[RS\\_ADI\\_00022\]](#page-13-3)

[\[RS\\_ADI\\_00006\]](#page-8-2) [\[RS\\_ADI\\_00007\]](#page-8-3) [\[RS\\_ADI\\_00015\]](#page-10-1) [\[RS\\_ADI\\_00016\]](#page-11-0) [\[RS\\_ADI\\_00017\]](#page-11-1)

<span id="page-15-0"></span>**8 References**

<span id="page-15-1"></span>[1] System Template

<span id="page-15-4"></span>[4] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-15-2"></span>[2] Glossary

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_EXP\_SensorInterfaces

16 of 16 Document ID 911: AUTOSAR\_RS\_AutomatedDrivingInterfaces

AUTOSAR\_TR\_Glossary

<span id="page-15-3"></span>[3] Explanation of Sensor Interfaces