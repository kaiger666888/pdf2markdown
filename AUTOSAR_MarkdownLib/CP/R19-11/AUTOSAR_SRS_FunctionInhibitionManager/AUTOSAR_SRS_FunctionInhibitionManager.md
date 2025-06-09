**Document Title** Requirements on Function

**Document Change History**

• No content changes

to published

• Editorial Changes

• Editorial Changes

• Editorial Changes

EventSuppression

• Editorial changes

• Editorial changes

Administration • Editorial changes

— AUTOSAR CONFIDENTIAL —

• Fim considers EventAvailbilty/

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

• changed Document Status from Final

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 19

2013-03-15 4.1.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 81

Inhibition Manager

TPS\_STDT\_00078]) for each SRS

• Document structure reworked and

• Added requirement for RTE API

• [\[SRS\\_Fim\\_04713\]](#page-14-0) added for OBD • Added expression "'diagnostic"' to

requirement description in

• Added definition for IUMPR • Legal disclaimer revised

• Document meta information

• "'Advice for users"' revised • "'Revision Information"' added

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

• Small layout adaptations made

[\[SRS\\_Fim\\_04713\]](#page-14-0)

extended

Administration • Legal disclaimer revised

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

• Legal disclaimer revised

• Add traceability to features • Apply new template ([\[1,](#page-18-0)

requirement

extended

Administration • Legal disclaimer revised

2010-09-30 3.1.5 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 19

Administration

Administration

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 19

writing from the publisher.

[1 Scope of document](#page-5-0) 6

[2 How to read this document](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirement Specification](#page-10-0) 11

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Configuration](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1 \[SRS\\_Fim\\_04701\] The Functionalities supervised by](#page-11-2)

[4.2.1.2 \[SRS\\_Fim\\_04702\] The FIM shall support different in-](#page-11-3)

[4.2.1.3 \[SRS\\_Fim\\_04719\] Mechanism for summarized diag-](#page-12-0)

[4.2.1.4 \[SRS\\_Fim\\_04706\] Individual configuration of inhibit](#page-12-1)

[4.2.2 Initialization](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.2.1 \[SRS\\_Fim\\_04712\] The permission states at start up](#page-12-3)

[4.2.3 Normal Operation](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.3.1 \[SRS\\_Fim\\_04700\] An Interface for querying the FID](#page-13-1)

[4.2.3.2 \[SRS\\_Fim\\_04709\] The permission state shall be](#page-13-2)

[4.2.3.3 \[SRS\\_Fim\\_04713\] Methods for the computation of](#page-14-1)

[4.2.3.4 \[SRS\\_Fim\\_04717\] The permission states shall be](#page-14-2)

[4.2.3.5 \[SRS\\_Fim\\_04723\] The FIM shall provide a boolean](#page-15-0)

[4.2.3.6 \[SRS\\_Fim\\_04721\] OBD Functionalities shall be sup-](#page-15-1)

[4.2.4 ShutDown Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.5 Fault Operation](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Non-Functional Requirements](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.1 Timing Requirements](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.2 Resource Usage](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . 17

[5 Requirements Tracing](#page-17-0) 18

[6 References](#page-18-1) 19

— AUTOSAR CONFIDENTIAL —

[the FIM shall be defined by static configuration](#page-11-2) . . . 12

[hibit options](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12

[nostic event states shall be provided](#page-12-0) . . . . . . . . . 13

[conditions of functionalities shall be available](#page-12-1) . . . . 13

[shall be initialized](#page-12-3) . . . . . . . . . . . . . . . . . . . . 13

[permission status shall be provided](#page-13-1) . . . . . . . . . . 14

[evaluated before executing functionalities](#page-13-2) . . . . . . 14

[permission states shall be provided](#page-14-1) . . . . . . . . . . 15

[updated](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15

[configuration option per FID.](#page-15-0) . . . . . . . . . . . . . . 16

[ported](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

[2.1 Conventions used](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

4 of 19

[6.1 Deliverables of AUTOSAR](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.2 Related standards and norms](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . 19 [6.2.1 ITEA-EAST](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

5 of 19

The goal of AUTOSAR in particular working on the Function Inhibition Manager and this document is to define requirements on the functionality of the FIM. The focus is on the scope of the FIM but also the distinctions to other control mechanisms in AUTOSAR, such as RTE, and also to what extent elements of it have to be configurable and what

If such the definition of these new elements is not part of this work package. Nevertheless the information about basic software elements additionally required shall be given

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For implementation of the basic software modules in safety relevant systems, it shall be checked if additional requirements are necessary.

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

preliminaries they shall comply with to meet the tailoring requirements.

<span id="page-5-0"></span>**1 Scope of document**

to related work groups.

**Constraints**

6 of 19

<span id="page-6-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

specified in [\[1,](#page-18-0) TPS\_STDT\_00078].

document are to be interpreted as follows.

<span id="page-6-1"></span>**2.1 Conventions used**

force of these words.

the specification.

different course.

this label.

7 of 19

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

• The representation of requirements in AUTOSAR documents follows the table

• In requirements, the following specific semantics are used (taken from Request

for Comment RFC 2119 from the Internet Engineering Task Force IETF)

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

provides.)

<span id="page-7-0"></span>**2.2 Requirements structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• ...

8 of 19

• Initialization

the following headlines (where applicable):

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

API Application Programming Interface

DEM Diagnostic Event Manager ECU Electronic Control Unit

ESD Electro Static Disturbance ESP Electronic Stability Program

FIM Function Inhibition Manager

Activity state The activity state is the status of a software component being executed. The activity state

Functionality Functionality comprises User-visible and User-non-visible functional aspects of a system

(AUTOSAR\_Glossary.pdf [\[2\]](#page-18-5)).

scheduling conditions.

respective OBD regulations.

could be a plausibility check

• See also AUTOSAR\_SWS\_DEM

Permission state The permission state contains the information whether a functionality, represented by its FID,

5

— AUTOSAR CONFIDENTIAL —

ISO International Standardization Organization IUMPR In Use Monitoring Performance Ratio:

Monitoring function • Part of the Software Component.

local information within a software component.

results from the permission state as a precondition and also physical enable conditions. It is not calculated by the FIM and not available as a status variable. It could only be derived from

In addition to that - in the FIM context - a functionality can be built up of the contents of one, several or parts of runnable entities with the same set of permission / inhibit conditions. By means of the FIM, the inhibition of these functionalities can be configured and even modified by calibration. Each functionality is represented by a unique function ID. A functionality is featured by a specific set of inhibit condition in contrast to runnable entities having specific

The In-Use-Monitor Performance Ratio (IUMPR) indicates how often the OBD system monitors, particular components, compared to the amount of the vehicle operation. It is defined as the number of times a fault could have been found (=numerator) divided by the number of times the vehicle operation has been fulfilled (=denominator) as defined in the

• Mechanism to monitor and finally to detect a fault of a certain sensor, actuator or

• Reports states about events from internal processing of a SW-C or from further

can be executed or whether it shall not run. The state is controlled by the FIM based on

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

processing of return values of other basic software modules.

**Abbreviation** / **Acronym**: **Description**:

BSW Basic Software

EOL End Of Line

HW Hardware

ID Identification/Identifier

MIL Malfunction Indication Light

NVRAM Non volatile Memory OBD Onboard Diagnostics

OS Operating System

9 of 19

RAM Random Access Memory ROM Read-only Memory RTE Runtime Environment

OEM Original Equipment Manufacturer

reported events.

FID Function Identifier

4

Runnable entity A Runnable Entity is a part of an Atomic Software-Component which can be executed and

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

scheduled independently from the other Runnable Entities of this Atomic

RTE. Each runnable entity is associated with exactly one EntryPoint.

Software-Component. It is described by a sequence of instructions that can be started by the

**Abbreviation** / **Acronym**: **Description**:

10 of 19

SW-C Software Components

Xxx\_ Placeholder for an API provider

<span id="page-10-0"></span>**4 Requirement Specification**

The Function Inhibition Manager is responsible for providing a control mechanism for software components and the functionality therein. In this context, a functionality can be built up of the contents of one, several or parts of runnable entities with the same set of permission / inhibit conditions. By means of the FIM, the inhibiting of these functionalities can be configured and even modified by calibration. Therefore, the adaptation of a functionality into a new system context with modified physical boundary conditions

A functionality in the sense of the FIM and a runnable entity are different and independent types of classifications. Runnable entities are mainly featured by their scheduling requirements. In contrast to that, functionalities are classified by their inhibit conditions. The services of the FIM focus on applications in the SW-Cs, however, they are

Note, there is no functional relationship between RTE and FIM. The RTE only provides communication in the sense that it connects the required ports of the SW components with the provided port(s) of the FIM. But the RTE does not implement any functionality of the FIM. In contrast to that, the FIM deals with inhibit conditions and provides supporting mechanisms for controlling functionalities within runnables via respective identifiers (FID). Therefore, the FIM and RTE concepts do not interfere with each other.

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

not limited to them. Functionalities of the BSW can also use the FIM services.

<span id="page-10-1"></span>**4.1 Functional Overview**

and influences is significantly enhanced.

11 of 19

<span id="page-11-2"></span>**4.2.1.1 [SRS\_Fim\_04701] The Functionalities supervised by the FIM shall be**

<span id="page-11-4"></span>**[SRS\_Fim\_04701] The Functionalities supervised by the FIM shall be defined by**

*Description:* The set of functionalities which should be supervised by the Function Inhibition Manager (FIM) shall be defined by static configuration.

permission of execution on the demanded sections. *Use Case:* The number of FIDs to be handled by the FIM strongly depends on the

<span id="page-11-3"></span>**4.2.1.2 [SRS\_Fim\_04702] The FIM shall support different inhibit options**

*Rationale:* The most common reaction upon detected failure is to deactivate affected

*Use Case:* If an important sensor fails, e.g. adaptation functionality shall be stopped in

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

order to prevent wrong adaptation values.

<span id="page-11-5"></span>**[SRS\_Fim\_04702] The FIM shall support different inhibit options** d

Only functionalities being supervised via FID can make use of the FIM

application. Therefore, the list of FIDs shall be defined by configuration.

functionality/services (configurable permission state). The FIM has to deal with the FIDs of the functionalities to provide the automatic checking-mechanism for

The FIM shall support different inhibit options. The possible inhibit options are based on Dem\_EventStatusExtendedType (TestFailed, Passed, ...) being provided by the DEM. The FIM shall at least support inhibition due to event state "failed". The exchange of information between DEM and FIM is ensured by forwarding the extended event status. The reactions of the FIM can only be

functionalities. Therefore, the FIM shall support inhibit due to "failed".

<span id="page-11-0"></span>**4.2 Functional Requirements**

–

based on that.

AUTOSAR\_SWS\_DEM

**defined by static configuration**

<span id="page-11-1"></span>**4.2.1 Configuration**

**static configuration** d

*Type:* Valid

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

*Type:* Valid

*Description:*

*Supporting Material:*

12 of 19

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

<span id="page-12-0"></span>**4.2.1.3 [SRS\_Fim\_04719] Mechanism for summarized diagnostic event states**

<span id="page-12-6"></span>**[SRS\_Fim\_04719] Mechanism for summarized diagnostic event states shall be**

of configuration process or by implementation in the FIM.

<span id="page-12-1"></span>**4.2.1.4 [SRS\_Fim\_04706] Individual configuration of inhibit conditions of func-**

<span id="page-12-5"></span>**[SRS\_Fim\_04706] Individual configuration of inhibit conditions of functionalities**

*Rationale:* The result of a fault is the reduction of available functionality. This must be

*Use Case:* Fault of oxygen sensor will lead to the reporting of a respective event and then to a reduced functionality of the catalyst diagnostics.

<span id="page-12-3"></span>**4.2.2.1 [SRS\_Fim\_04712] The permission states at start up shall be initialized**

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

<span id="page-12-4"></span>**[SRS\_Fim\_04712] The permission states at start up shall be initialized** d

The FIM shall be configured per FID to relate events to it in a flexible way. The event - FID (inhibit) relation shall be changeable by calibration within configured

limits, e.g. number of FIDs, supported inhibit masks, etc. Note, that summarized events could also be considered here ([SRS\_Fim\_04719] Mechanism for summarized diagnostic event states shall be provided).

configured by the related information of faults and SW-components.

*Rationale:* Easier calibration, robust against changes in the diagnostic package and

The FIM shall provide a mechanism to handle summarized diagnostic event states. By a summarized diagnostic event state the calculation of a combined fault out of several individual faults in the software component is meant.

However, it is not outlined whether this requirement shall be achieved by means

**shall be provided**

–

–

reduced resources. *Use Case:* All faults that indicate a failed sensor.

**tionalities shall be available**

**provided** d

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

**shall be available** d

*Description:*

*Supporting Material:*

13 of 19

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

<span id="page-12-2"></span>**4.2.2 Initialization**

*Type:* Valid

*Type:* Valid

Based on all restored event status information (not only events stored in the fault memory) of the DEM, the FIM needs to compute the permission state for

*Rationale:* Necessity for the FIM to get notified of events which may affect the permission

<span id="page-13-1"></span>**4.2.3.1 [SRS\_Fim\_04700] An Interface for querying the FID permission status**

<span id="page-13-3"></span>**[SRS\_Fim\_04700] An Interface for querying the FID permission status shall be**

return value is either permitted or inhibited (permission yes/no).

<span id="page-13-2"></span>**4.2.3.2 [SRS\_Fim\_04709] The permission state shall be evaluated before exe-**

<span id="page-13-4"></span>**[SRS\_Fim\_04709] The permission state shall be evaluated before executing func-**

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

The FIM shall provide an interface to SW-components and/or BSW modules (e.g. IUMPR calculation in the DEM) so that they are able to query their permission status. The FID has to be handed over as a parameter and the

Other BSW modules and software components shall be independent from the implementation of the FIM. The only relevant information is the permission status. Therefore, the release status shall be queried via interface function with

The catalyst monitoring function shall not be executed if the oxygen sensor was detected as failed. If the catalyst monitoring function is controlled via FID the reported malfunction of the sensor shall cause the FID to be inhibited.

*Type:* Valid

*Use Case:* –

all FIDs at the initialization.

of FIDs.

–

c*[\(RS\\_BRF\\_01136,](#page-17-2) [RS\\_BRF\\_02216\)](#page-17-1)*

**shall be provided**

–

c*[\(RS\\_BRF\\_02216,](#page-17-1) [RS\\_BRF\\_01440\)](#page-17-3)*

**cuting functionalities**

the FID as parameter.

<span id="page-13-0"></span>**4.2.3 Normal Operation**

*Type:* Valid

*Description:*

*Supporting Material:*

**provided** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**tionalities** d

14 of 19

A functionality which is under supervision of the Function Inhibition Manager by using an FID shall query the FIM for its permission. If the FID is released, the functionality may be executed if all other enable conditions are met. On the other hand, if the FID is inhibited, the functionality must not be executed.

A functionality which is inactive must be prevented from executing. Since specification of FIM aims at notification mechanism, the permission is queried within the application SW. There, all enable conditions need to be checked.

<span id="page-14-1"></span>**4.2.3.3 [SRS\_Fim\_04713] Methods for the computation of permission states**

<span id="page-14-0"></span>**[SRS\_Fim\_04713] Methods for the computation of permission states shall be**

state of an FID or to compute it upon request for permission.

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

forwarded to the FIM (SRS\_Fim\_04700

<span id="page-14-2"></span>**4.2.3.4 [SRS\_Fim\_04717] The permission states shall be updated**

<span id="page-14-3"></span>**[SRS\_Fim\_04717] The permission states shall be updated** d

The FIM shall provide methods for the computation of permission status of an individual FID. The permission status yields from the diagnostic event states related to the FID. These event states are reported to the DEM and then

The focus of this requirement is on providing the methods for the computation of the permission state. It shall not be explicitly required to store the permission

Suppose FID\_alpha shall be inhibited by event\_1 or event\_2, hence the permission state of FID\_alpha depends on the status of event\_1 and event\_2. Upon request of permission of FID\_alpha the states of event\_1 and event\_2 could be evaluated. Alternatively, the status information of FID\_alpha could be

provided which is updated whenever event\_1 or event\_2 is changed.

*Type:* Valid

*Rationale:* Main functionality

–

**shall be provided**

–

*Description:*

*Use Case:*

*Supporting Material:*

**provided** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

15 of 19

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

*Type:* Valid

The FIM shall provide an API to the DEM in order to get informed about relevant status changes of reported events. Then, the status of the relevant

*Rationale:* Necessity for the FIM to get notified of events which may affect the permission

<span id="page-15-0"></span>**4.2.3.5 [SRS\_Fim\_04723] The FIM shall provide a boolean configuration option**

**[SRS\_Fim\_04723] The FIM shall provide a boolean configuration option per FID.**

*Description:* The FIM shall provide a boolean configuration option per FID.

<span id="page-15-1"></span>**4.2.3.6 [SRS\_Fim\_04721] OBD Functionalities shall be supported**

*Rationale:* DEM needs access to inhibit relations for the handling of IUMPR data.

5

— AUTOSAR CONFIDENTIAL —

For OBD, the in-use-performance on monitors needs to be tracked. For that purpose, records are generated by the DEM. In order to consider the impact of

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

inhibiting faults on the monitors, the FIM shall provide access on its

<span id="page-15-2"></span>**[SRS\_Fim\_04721] OBD Functionalities shall be supported** d

configuration data to the DEM.

functionality may be executed in ECU.

*Rationale:* Rationale: Use case-specific configuration of functionality, only required

*Type:* Valid

*Use Case:* –

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

**per FID.**

*Type:* Valid

*Type:* Valid

*Use Case:* –

*Description:*

16 of 19

*Supporting Material:*

FIDs can be updated.

of FIDs.

*Use Case:* Use Case: Variant coding.

–

–

*Description:*

*Supporting Material:*

d

c*()*

4

*Supporting Material:*

c*[\(RS\\_BRF\\_02216\)](#page-17-1)*

No requirement

No requirement

No requirements

17 of 19

<span id="page-16-0"></span>**4.2.4 ShutDown Operation**

<span id="page-16-3"></span>**4.3.1 Timing Requirements**

<span id="page-16-4"></span>**4.3.2 Resource Usage**

<span id="page-16-1"></span>**4.2.5 Fault Operation**

–

<span id="page-16-2"></span>**4.3 Non-Functional Requirements**

No special requirement. Usage depends on implementation and hardware.

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

The following table references the features specified in [\[3\]](#page-18-6) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

**Feature Description Satisfied by**

degradation of faulty functionality to maintain

minimum ECU/vehicle operability

BSW data resolved after system start-up

<span id="page-17-2"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of configured

<span id="page-17-3"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support system diagnostic functionality

<span id="page-17-1"></span>**[RS\_BRF\_02216]** AUTOSAR diagnostic shall allow runtime

<span id="page-17-0"></span>**5 Requirements Tracing**

of these.

18 of 19

AUTOSAR CP R19-11

[\[SRS\\_Fim\\_04712\]](#page-12-4)

[\[SRS\\_Fim\\_04700\]](#page-13-3)

[\[SRS\\_Fim\\_04700\]](#page-13-3) [\[SRS\\_Fim\\_04701\]](#page-11-4) [\[SRS\\_Fim\\_04702\]](#page-11-5) [\[SRS\\_Fim\\_04706\]](#page-12-5) [\[SRS\\_Fim\\_04709\]](#page-13-4) [\[SRS\\_Fim\\_04712\]](#page-12-4) [\[SRS\\_Fim\\_04713\]](#page-14-0) [\[SRS\\_Fim\\_04717\]](#page-14-3) [\[SRS\\_Fim\\_04719\]](#page-12-6) [\[SRS\\_Fim\\_04721\]](#page-15-2)

<span id="page-18-1"></span>**6 References**

<span id="page-18-5"></span>[2] Glossary

<span id="page-18-4"></span>**6.2.1 ITEA-EAST**

sion 1.0 or higher

seq.

19 of 19

<span id="page-18-2"></span>**6.1 Deliverables of AUTOSAR**

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-18-0"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-18-6"></span>[3] Requirements on AUTOSAR Features

<span id="page-18-3"></span>**6.2 Related standards and norms**

[10] D1.5-General Architecture; ITEA/EAST-EEA, Version 1.0; chapter 3, page 72 et

[20] D2.1-Embedded Basic Software Structure Requirements; ITEA/EAST-EEA, Ver-

— AUTOSAR CONFIDENTIAL —

Document ID 81: AUTOSAR\_SRS\_FunctionInhibitionManager

[30] D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or higher.