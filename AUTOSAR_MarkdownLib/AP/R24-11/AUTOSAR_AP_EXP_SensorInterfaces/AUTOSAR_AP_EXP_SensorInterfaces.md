**Document Title** Explanation of Sensor Interfaces

**Document Change History**

• No content changes

• No content changes

• No content changes

section 5.3

published

• Initial release

1 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

• No content changes

• Add the reference to ISO 23150 :2021

• Updated optional elements supporting in

• Added reference to Communication

• Spelling updates in chapters 3 and 5

• Changed Document Status from Final to

Management in chapter 4

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 913

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Automated Driving Sensor Use Cases](#page-8-0) 9

[4 Scope of Sensor Interface Standardization](#page-11-0) 12

[5 Sensor Interface API Design](#page-14-0) 15

[6 References](#page-19-0) 20

3 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

[5.1 Sensor Interface realization as a Service](#page-14-1) . . . . . . . . . . . . . . . . . . 15 [5.2 ISO mapping to Sensor Services](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 Sensor Service Template](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 Interface stability](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5 Interface configuration](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[3.1 Use Case 1: "Sensor Supplier Interface"](#page-8-1) . . . . . . . . . . . . . . . . . . 9 [3.2 Use Case 2: "Standardized Sensor API"](#page-8-2) . . . . . . . . . . . . . . . . . . 9 [3.3 Use Case 3: "Sensor Fusion Algorithm"](#page-9-0) . . . . . . . . . . . . . . . . . . 10 [3.4 Use Case 4: "Sensor Fusion Integration"](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [3.5 Use Case 5: "Sensor Implementation Testing"](#page-9-2) . . . . . . . . . . . . . . . 10 [3.6 Use Case 6: "Sensor Simulation"](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 Intended audience](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.1.1 System Designer](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.1.2 System Engineer](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.1.3 System Integrator](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.1.4 Safety and Security Engineer](#page-6-0) . . . . . . . . . . . . . . . . . . . 7 [1.2 Relation to other standards](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

**Known Limitations**

standard.

List of limitations:

This explanatory document may contain assumptions, exemplary items, like exemplary reference models, use-cases, scenarios, and/or references to exemplary technical solutions, devices, processes or software. Any such assumptions or exemplary items are contained in this document for illustration purposes only, and they themselves are not part of the AUTOSAR standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items or assumptions are licensed under the same rules as applicable to the AUTOSAR

• the list of use cases contains the stable and relevant use cases from the devel-

• this document will be extended with the chapter "Interface Design" which explains

4 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

opment so far, further use cases will be added if needed

the rationale and design choices of the sensor interface

• detailed architecture and interface design is still in development

• the description of interface usage is scheduled for later releases

<span id="page-4-0"></span>**1 Introduction and functional overview**

development and validation of automated driving functions.

specific requirements for the data and signals provided by the sensor.

fusion systems can be directly implemented.

A key point to meet the challenges of developing automated driving functions, especially SAE J3016 automation level 3-5, is standardization: There is a huge potential in reducing development and validation costs by standardizing subsections of the complex hardware and software setup for automated driving functions. Sensors for detecting the vehicle environment and its connected environmental models are considered major enablers for automated driving. The current focus is on the standardization of sensor interfaces that serve as an input to environmental models or data fusion algorithms which in turn serve as the input for automated driving functions equal or greater than SAE level 3. Specifically, the focus is on interfaces for on-board sensors that can independently perceive their environment for performing safety critical tasks, e.g. camera, radar, lidar and ultrasonic sensors. This includes the actual measurement data as well as dynamically changing sensor performance values such as the currently estimated detection range. Other information sources like Car2X and maps are considered as potential extensions. With the resulting standardized sensor interfaces, OEMs, suppliers, service providers and tool providers can reduce their costs and time for the

Automated driving functions in general are highly complex. To overcome the complexity, one way is to design the function for a specific use case, scenario or driving condition. For instance, an Autonomous Emergency Braking (AEB) system could be limited to operate only on highways with no oncoming or crossing traffic. Another AEB system could be designed to operate in urban environments as well which would include oncoming and crossing traffic. In contrast to the highway-only AEB, the urban AEB could require an additional classification indicator from the sensor, e.g. to distinguish between vehicles and pedestrians to better detect and track cross traffic. In general, many driving functions require similar or identical information from a sensor, e.g. the sensor's mounting position. However, most driving functions additionally have

Currently, the interfaces of sensors for automated driving functions are proprietary and differ between suppliers. Thus, the integration of a new sensor requires a lot of effort as both the semantic as well as the logical interface need to be specified and developed according to functional safety requirements. There is an ongoing standardization of the semantic interfaces in the ISO 23150[\[1\]](#page-19-1), i.e. the ISO defines which sensor data or signals are mandatory or optional and how are they defined, e.g. in terms of coordinate systems and units. The standard defined by the ISO is used as the basis to specify logical sensor interfaces within AUTOSAR. From these interfaces, sensors and data

For each sensor type like radar, lidar or camera, the ISO standard will contain lots of optional sensor data or signals in addition to the required signals, e.g. the classification of an object might be optional. During development of a driving function or data fusion system, a specific set of optional signals is selected by the function or data fusion developer according to the requirements of the driving function. To reduce development costs, especially in terms of functional safety, the set of optionals and thus the

5 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

resulting logical sensor interface are required to be fixed during design-time, i.e. the specified sensor signals must not suddenly disappear from the interface of the sensor during runtime of the system so that a data fusion system can rely on the presence of the specified signals. Vice versa, a sensor interface must not add additional signals during runtime, e.g. to not risk an unintentional behavior change due to the increased bandwidth requirements. There will be a specification within AUTOSAR to handle and

The document shall explain the motivation behind the standardization of the Sensor interface for autonomous driving for the AUTOSAR Adaptive platform as well as the usage and limitations of the interface. As this interface is an essential connection between different stakeholders in future vehicle architecture and software, this document is intended for the users of the AUTOSAR Adaptive platform and people involved in

More specifically different roles and their motivation behind a sensor standardization for the AUTOSAR Adaptive platform is described in the following, structured by main

From a System Designer perspective including rapid prototyping, the expectation towards the sensor standardization is to rely on a comparable and extendable interface

From a System Designer and System Engineer perspective, the reuse of standardized communication protocols enables exchangability and compatibility between sensors

From an Integrator and Application Developer perspective, the standardized description of the interface and configuration is required for the generic, testable software implementation as well as the interoperability between implementations. Further AP Developers rely on the usable interface description for efficient fusion and algorithm

6 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

specify the optional sensor data and signals during design-time.

system development with sensors for autonomous driving.

from different suppliers and the target sensor fusion platform.

<span id="page-5-0"></span>**1.1 Intended audience**

technical aspects.

<span id="page-5-1"></span>**1.1.1 System Designer**

for different sensor types.

<span id="page-5-2"></span>**1.1.2 System Engineer**

<span id="page-5-3"></span>**1.1.3 System Integrator**

implementation.

**AUTOSAR FT-ADI** Concrete implementation of the standardized interface towards application

<span id="page-6-0"></span>**1.1.4 Safety and Security Engineer**

<span id="page-6-1"></span>**1.2 Relation to other standards**

interface/.

**Standardization** 

**Level of detail**

**Standardization Levels**

**OSI (Open Simulation Interface)**  Simulation specific implementation of the standardized interface in github

From a Safety and Security Engineer perspective, the interface has to be compatible

The currently ongoing standardization of the international standard ISO 23150 [\[1\]](#page-19-1) "Road vehicles - Data communication between sensors and data fusion unit for automated driving functions - Logical interface" will be applicable to road vehicles with automated driving functions. It specifies the logical interface between smart in-vehicle sensors that sense the environment (e.g. camera, lidar, radar, ultrasonic, etc.) and the vehicle fusion unit. The interface is described in a modular, semantic representation

The "Open Simulation Interface" (OSI) is a generic software interface for the environmental perception of automated driving functions in virtual scenarios (https://github.com/OpenSimulationInterface/open-simulation-interface). OSI ensures modularity, integrability and interchangeability of the individual components. These can be environment simulation models, sensor models, logical models for the detected environment or sensor fusion and models for automated driving functions. Additional informations can be found on https://opensimulationinterface.github.io/open-simulation-

> **Standardization in ISO** Semantic description of the Interfaces, current VDA proposal

**Figure 1.1: Overall approach for Sensor Interface Standardization considers different**

The Open Simulation Interface and the Autosar ADI will support the ISO 23150 [\[1\]](#page-19-1).

7 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

to the standardized mechanisms and can be validated during development.

allowing different types of sensor technologies and fusion concepts.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

ADI Automated Driving Interfaces AEB Autonomous Emergency Braking

LIDAR LIght Detection And Ranging

OEM Original Equipment Manufacturer OSI Open Simulation Interface RADAR RAdio Detection And Ranging SAE Society of Automotive Engineers

ISO International Organization for Standardization

HiL Hardware in the Loop

MiL Model in the Loop

USS UltraSonic Sensor XiL ... in the Loop

Specific terms used in the ara::adi specification:

**Terms: Description:**

**Abbreviation / Acronym: Description:** AD Automated Driving

of ara::adi.

The glossary below includes acronyms and abbreviations relevant to the explanation

Car2X Car-to-X-Communication is the generic term for various commu-

Fusion Unit A fusion unit within ADI specification is an application executed

Smart Sensor A Smart Sensor within ADI specification is a sensor which inter-

8 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

bile networks.

improvement.

nication technologies in automotive, including car-to-car (C2C) and car-to-infrastructure (C2I) communication. The information is either transmitted directly between vehicles via IEEE 802.11p, between car and roadside infrastructure or by using existing mo-

on an AP processor which combines different sensor information into one environmental model. This includes sensor time synchronization, object tracking, false alarm reduction and accuracy

prets the raw / received data into object descriptions by internal processing. This includes both: sensors which perform processing over time (tracking / object list) and sensors which only pro-

vide single timeframe data (discrete / detection list).

<span id="page-8-0"></span>**3 Automated Driving Sensor Use Cases**

<span id="page-8-1"></span>**3.1 Use Case 1: "Sensor Supplier Interface"**

driving use case.

mated driving

Stakeholder: Sensor Developer

<span id="page-8-2"></span>**3.2 Use Case 2: "Standardized Sensor API"**

Stakeholder: OEM

Constraints:

lation.

The following sections describe the main use case for the automated driving sensor standardization from the perspective of different stakeholders within the described process. Chapter [3.1](#page-8-1) describes the main use case in detail and following use cases in chapters [3.2](#page-8-2) to [3.5](#page-9-2) further detail the intention and restriction of scope for different stakeholders. Use case 6 in chapter [3.6](#page-10-0) extends the focus area to virtual sensor simu-

Goal In Context: As an OEM, I want to specify the sensor information (based on ISO) which

Brief Description: Generally the automated driving use case (e.g. automated parking) defines

• The interpretation of sensor signals is described by ISO

API varies between sensor implementations)

different technologies (LIDAR, RADAR, Camera)

Example: Use redundant sensor concepts (LIDAR, RADAR, Cameras etc.) for auto-

**Table 3.1: Characteristic Information of UC1 "Sensor Supplier Interface"**

Goal In Context: As a Sensor Developer, I want to rely on a standardized programming API

9 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

which is specified by a system description.

• The details of a sensor signal should be described by the ISO • I want to reuse the standardized sensor information from ISO

• The interface might be different for each sensor implementation based on the sensor information description (e.g. the resulting programming

• The standardized interface depends on the specific description of the

• Provide a common interface to enable usage of multiple sensors with

integrated) and a computing unit (e.g. fusion).

sensor information (e.g. ARXML)

is required by an automated driving function. I want to be able to integrate each sensor using a standardized interface which is adopted for my automated

the requirements to the fusion unit and the sensor. To specify the requirements for the sensor hardware, fusion unit, algorithm and communication the OEM wants to rely on standardized sensor information (defined by ISO) and on an AUTOSAR standardized interface. Therefore the scope of the AUTOSAR standardization shall be the data format between a smart sensor (e.g. tracking

Brief Description: To implement sensors for automated driving applications or fusion algorithms,

**Table 3.2: Characteristic Information of UC2 "Standardized Sensor API"**

Goal In Context: As a Sensor Fusion Developer, I want to select fusion algorithms based on the

Brief Description: In order to combine information from different sensor signals during algorithm

Example: Implementation of fusion algorithm using signals from different sensors.

**Table 3.3: Characteristic Information of UC3 "Sensor Fusion Algorithm"**

Goal In Context: As a Sensor Fusion Integrator, I want to integrate a data fusion algorithm into

Brief Description: Sensor fusion algorithms shall be integrated on a high performance computing

Example: Integration of automated driving fusion algorithm onto Adaptive AUTOSAR

**Table 3.4: Characteristic Information of UC4 "Sensor Fusion Integration"**

10 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

for each sensor implementation.

<span id="page-9-2"></span>**3.5 Use Case 5: "Sensor Implementation Testing"**

and standardized interface.

Example: Implementation of a radar sensor.

Stakeholder: Sensor Fusion Developer

<span id="page-9-0"></span>**3.3 Use Case 3: "Sensor Fusion Algorithm"**

API.

<span id="page-9-1"></span>**3.4 Use Case 4: "Sensor Fusion Integration"**

an Adaptive Application.

Stakeholder: Sensor Fusion Integrator

ECU.

functions.

detailed information from each sensor.

Constraints:

Constraints:

Constraints:

the sensor developer needs to base the implementation on a well described

• The description of the possible sensor information shall be reliable

development the detailed description and interface of provided data is needed.

• I want to use a standardized interface to access this information.

platform within an Adaptive Application as the central unit of automated driving

• I need to know the detailed information description to transform the data

• I want to rely on a description of the possible sensor information and

• The description shall be provided by AUTOSAR (e.g. ARXML)

• The detailed sensor information shall be specified by ISO

Goal In Context: As a Sensor Implementation Tester, I expect a detailed specification of sensor data and interfaces to test on different integration levels.

Brief Description: At each development stage of the sensor system, the implementation needs

automated driving functions.

rithms which combine sensor signals.

into an AUTOSAR Adaptive ECU.

ensure interoperability and testability.

Example: Testing improvements of automated driving function based on fusion algo-

**Table 3.5: Characteristic Information of UC5 "Sensor Implementation Tester"**

Goal In Context: As a Sensor Simulation Engineer, I want to be able to do simple sensor simu-

Brief Description: By simulating the sensor fusion algorithms before actual target integration it

Example: Simulation of an automated parking function by using virtual sensor data be-

**Table 3.6: Characteristic Information of UC6 "Virtual Sensor Simulation"**

11 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

lation of the algorithms using the specification of OSI and ISO 23150 [\[1\]](#page-19-1).

is possible to ensure smooth integration during the design, development, test and safeguarding steps. This ensures compatibility of algorithm integration

• I want to use the same interfaces for the whole XiL process, e.g. for virtual algorithm development (MiL), for testing (HiL), for Autosar.

• Reuse of simulation and signal specification by OSI and ISO 23150 [\[1\]](#page-19-1).

to be testable and therefore requires interfaces and descriptions accordingly.

• A standardized interface on sensor signal level is needed for testing of

• Test cases and implementation provided by AUTOSAR is needed to

Constraints: Sensor Implementation Tester

<span id="page-10-0"></span>**3.6 Use Case 6: "Sensor Simulation"**

fore integration.

Constraints: Sensor Simulation Engineer

Restrictions:

Constraints:

Restrictions:

<span id="page-11-0"></span>**4 Scope of Sensor Interface Standardization**

implementation as well as additional functionalities like sensor configuration.

scope:

The standardization of sensor interfaces aims at creating a well accepted specification, that builds on and is compliant to the sensor interface specification released by the International Organization for Standardization (ISO). While the ISO specification mainly focuses on the semantic definition of interfaces for different sensors, the ADI specification of the AUTOSAR Adaptive platform covers all additional aspects to make it fully compliant to the Adaptive platform. This includes all syntactic elements for the

The following figure provides a high level view of the sensor interface standardization

**Figure 4.1: Scope of Sensor Interface Standardization**

12 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

The following aspects of sensor interfaces are intentionally excluded from the specifi-

For reading and writing Raw Data Streams an API for Adaptive applications is defined

The main boundary condition of the specification is that sensors are connected over a

The following figures show the basic sensor setups with the sensors directly connected to the AUTOSAR Adaptive ECU. The selection of sensors and connection interfaces is

**Figure 4.2: AD sensors directly connected to ECU**

13 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

cation, to not impose constraints:

• Raw data level interface

only given as an example.

in SWS Communication Management.

• Mechanical and electrical interface

service interface to the AUTOSAR Adaptive computing unit.

In addition, it shall be possible to provide sensor data from one Adaptive ECU to an-

**Figure 4.3: AD sensors connected via a second AUTOSAR AP ECU**

14 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

other one as shown in the following scenario.

<span id="page-14-0"></span>**5 Sensor Interface API Design**

<span id="page-14-1"></span>**5.1 Sensor Interface realization as a Service**

Smart Sensors.

ADAS/AD applications.

services.

<span id="page-14-2"></span>**5.2 ISO mapping to Sensor Services**

This chapter outlines the rationale about the current Interface API design proposal for

The decision has been taken to realize the Sensor Interface as a Service. The principal reason for this is to universally offer Sensor services within a vehicle deployed on different AUTOSAR platforms (Classic and Adaptive). This supports the major future sensor architectures as presented in the figure below.

**Figure 5.1: Future Architectures for Smart Sensor APIs**

NB: this figure does not present a valid scenario in which a Classic platform may run

ISO has defined the syntax and content of Smart Sensors. These are object level lists for tracking, roadmark and landmark independent from the sensor technology. In addition, there is a sensor technology dependent feature list for detection. The Sensor Service design directly maps this structure. Therefore each Smart Sensor offers a tracking, roadmark and landmark service plus a detection service dependent on the sensor technology. The figure below presents the ISO lists mapping to Sensor

15 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

**Figure 5.2: ISO mapping to Smart Sensors Services**

The individual Service template design of Smart Sensors has faced the challenge that the ISO lists contain a lot of optional elements. This means a service template has mandatory and optional elements. The key assumption here is that the optional ele-

There is a service capability vector indicating which optional element is provided by the Sensor. In addition, the same type of sensor may have different performance, i.e. also possible to use different data type resolutions with the same capability setting. This means a service template has different profiles e.g. Low and High profile. The figure below presents the conceptual view of this service template with capability vector and

> Service-Example-HIGH { Service-Example-2 {

<sup>1</sup> Capabilities vector = ( 0/1, 0/1, 0/1, 0/1, 0/1, 0/1, 0/1 ) <sup>2</sup> Profile

2 Profile

ISO optionals : A B C D E F H

optional is supported

ISO (E)

ISO (F)

ISO (H) }

**Figure 5.3: Service Template with Capability vector and service profiles**

16 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

const bitVector **capabilities()**; // shows which

optional **int16** length-x; // optional @ ISO (D) optional serviceArrayTypeMPointer x; // optional @

optional **int16** length-y; // optional @

optional serviceArrayTypeNPionter y; // optional @

**int16** a; optional **int16** b; // optional @ ISO (A) **float32** c; serviceStructTypeX d; optional serviceStructTypeY e; // optional @ ISO (B) optional serviceStructTypeW f; // optional @ ISO (C)

serviceArrayTypeQ[16] q;

ments are known and fixed at design time by Sensor providers and users.

<span id="page-15-0"></span>**5.3 Sensor Service Template**

service profiles.

Design Concept **:** *flex.startup*

const bitVector **capabilities()**; // shows which

optional **int8** length-x; // optional @ ISO (D) optional serviceArrayTypeMPointer x; // optional @

optional **int8** length-y; // optional @

optional serviceArrayTypeNPionter y; // optional @

**int8** a; optional **int8** b; // optional @ ISO (A) **float16** c; serviceStructTypeX d; optional serviceStructTypeY e; // optional @ ISO (B) optional serviceStructTypeW f; // optional @ ISO (C)

serviceArrayTypeQ[16] q;

Service-Example-1 {

optional is supported

ISO (E)

ISO (F)

ISO (H) }

The service compatibility between sensor service provider and users are checked either by the integrator in the deployment phase or by the user during the service discovery phase. The sequence diagram below outlines the vector capability checking during the service discovery phase. After the service provider has offered its service, the user will register to it. Then the user will request the capability vector from the provider to check that the required optional elements are provided by service of the sensor. If the required optional elements are supported (provided), the client will subscribe to the service and process the data package according to the setting of the capability vector. The Service Provider and User Code does not check optional status after the checking

in the initialization phase.

Provider SD / Registry User

CAP = 1101 CAP = 0001

FindService(Service-Example) Handle of Service-Example Provider

**OK**

**KO** CAP != 0001 AND 1110

**Figure 5.4: Service Registering flow for capability vector checking**

One of the driving factors for autonomous driving is the availability of suitable sensors for an affordable price. Out of this reason the research and development in this area is huge. New sensors, new accuracy possibilities or just higher sampling rates make it

The configuration of the sensor interface connectivity can happen at three different

17 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

CAP == 0001 AND 1101

{

Service-Example {

@ ISO (B)

@ ISO (C) }

which optional is supported

capabilities() 1101

OfferService(Service-Example)

CAP = 1110 capabilities()

hard to define an interface that lasts a very long time.

<span id="page-16-0"></span>**5.4 Interface stability**

<span id="page-16-1"></span>**5.5 Interface configuration**

times:

AUTOSAR AP R24-11

const bitVector **capabilities()**; // shows

optional serviceStructTypeW f; // optional

**int16** a; optional **int16** b; // optional @ ISO (A) **float32** c; serviceStructTypeX d; optional serviceStructTypeY e; // optional

An architect or developer specifies the whole system and configures all connections. Then the interface bindings are generated and the whole software is compiled and flashed to the complete environment. This might also require software

When the system is specified and the connections are configured, it is possible to specify more than one interface version for a connection. In other words the configuration is not complete at 'design time'. This implies that a service might have to implement several versions of an interface. If the system is powering up, the client initiates a handshake and determines the most suitable interface version for the connection. When this process is finished, the system initiates a final check to validate the complete configuration. Then, the same safety level

Clients can connect to any available interface during runtime of the system. This creates a huge amount of flexibility but also the deterministic behaviour of the system decreases. For example the bandwidth usage of a connection cannot be guaranteed without additional countermeasures. This complicates the safety

The conclusion is that the runtime approach is not suitable for an autonomous system as the safety analysis will get too complex and the costs will increase significantly.

Design time configuration was used over decades and a lot of experience exists to create safe systems. Nevertheless, due to the fact that the interfaces might experience a high amount of changes during the next years, more flexibility is appreciated. If this is not introduced in the overall design, workarounds will be created to overcome this

Therefore the idea is to use connection time configuration to provide the flexibility that

• A new sensor supports additionally the last generation interface to act as a space

• A new interface can be added to a sensor without affection the existing system. This is especially useful during development time when a new interface shall be

• Several new interfaces can be tested in parallel or in tight schedule without re-

There might also be new features for a sensor that might affect the interface. One example could be the ultrasonic sensor. Currently the sensor has one beam and the interface provides the distance to the object. This is used e.g. in the park distance control. In future, there might be sensors that support more beams. The interface will

18 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

Here are some potential future use-cases that show the necessity for flexibility:

can be reached as with the design time approach.

analysis as more configuration variants have to be evaluated.

is mandatory to simplify the development and to avoid workarounds.

• Design time

updates of sensors.

• Connection time

• Runtime

limitation.

part.

tested in a working environment.

compilation and re-flashing of the whole system.

be adapted to provide the beam directions and the corresponding distances. Then, it might be a good idea to calculate a virtual single beam out of the multi beam information and to provide this information with the old interface. Then, the sensor supports the new and the old interface in parallel. A modern automatic parking software will be adapted to the new interface to use the full capabilities but the park distance control can still use the old interface and does not need to be changed. In addition the new

19 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

sensor might act as replace part for already developed systems.

<span id="page-19-1"></span>[1] ISO-23150 Road vehicles–Data communication between sensors and data fusion

20 of 20 Document ID 913: AUTOSAR\_AP\_EXP\_SensorInterfaces

unit for automated driving functions–Logical interface

<span id="page-19-0"></span>**6 References**