• [\[SRS\\_Fim\\_04700\]](#page-13-0) extended

• Editorial Changes

• Editorial Changes

• Editorial Changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial Changes

• Editorial Changes

published

5

1 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

• changed Document Status from Final to

**Document Title** Requirements on Function

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 81

Inhibition Manager

• Editorial Changes

EventSuppression

• Editorial changes

• Editorial changes

• Editorial changes

requirement

extended

• Add traceability to features

TPS\_STDT\_00078]) for each SRS

• Document structure reworked and

• Added requirement for RTE API

• [\[SRS\\_Fim\\_04713\]](#page-14-0) added for OBD

• Added expression "'diagnostic"' to

• Document meta information extended

requirement description in

• Added definition for IUMPR

• Small layout adaptations made

• "'Revision Information"' added

• "'Advice for users"' revised

• Legal disclaimer revised

• Legal disclaimer revised

[\[SRS\\_Fim\\_04713\]](#page-14-0)

• Apply new template ([\[1,](#page-18-0)

• Legal disclaimer revised

• Legal disclaimer revised

• Fim considers EventAvailbilty/

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

2 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of document](#page-5-0) 6

[2 How to read this document](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirement Specification](#page-10-0) 11

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Configuration](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1 \[SRS\\_Fim\\_04701\] The Functionalities supervised by](#page-11-2)

[4.2.1.2 \[SRS\\_Fim\\_04702\] The FIM shall support different in-](#page-11-3)

[4.2.1.3 \[SRS\\_Fim\\_04719\] Mechanism for summarized diag-](#page-12-0)

[4.2.1.4 \[SRS\\_Fim\\_04706\] Individual configuration of inhibit](#page-12-1)

[4.2.2 Initialization](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.2.1 \[SRS\\_Fim\\_04712\] The permission states at start up](#page-13-2)

[4.2.3 Normal Operation](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.3.1 \[SRS\\_Fim\\_04700\] Information about the FID state](#page-13-4) . . 14

[4.2.3.2 \[SRS\\_Fim\\_04709\] The permission state shall be](#page-14-1)

[4.2.3.3 \[SRS\\_Fim\\_04713\] Methods for the computation of](#page-14-2)

[4.2.3.4 \[SRS\\_Fim\\_04717\] The permission states shall be](#page-15-0)

[4.2.3.5 \[SRS\\_Fim\\_04723\] The FIM shall provide a boolean](#page-15-1)

[4.2.3.6 \[SRS\\_Fim\\_04721\] OBD Functionalities shall be sup-](#page-15-2)

[4.2.4 ShutDown Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.5 Fault Operation](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Non-Functional Requirements](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.1 Timing Requirements](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.2 Resource Usage](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[5 Requirements Tracing](#page-17-0) 18

[6 References](#page-18-1) 19

4 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

[the FIM shall be defined by static configuration](#page-11-2) . . . . 12

[hibit options](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . 12

[nostic event states shall be provided](#page-12-0) . . . . . . . . . . 13

[conditions of functionalities shall be available](#page-12-1) . . . . . 13

[shall be initialized](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14

[evaluated before executing functionalities](#page-14-1) . . . . . . . 15

[permission states shall be provided](#page-14-2) . . . . . . . . . . . 15

[updated](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[configuration option per FID.](#page-15-1) . . . . . . . . . . . . . . . 16

[ported](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Conventions used](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[6.1 Deliverables of AUTOSAR](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.2 Related standards and norms](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.2.1 ITEA-EAST](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[A Change history of AUTOSAR traceable items](#page-19-0) 20

[lease R24-11](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.1.1 Added Requirements in R24-11](#page-19-2) . . . . . . . . . . . . . . . . . 20 [A.1.2 Changed Requirements in R24-11](#page-19-3) . . . . . . . . . . . . . . . . 20 [A.1.3 Deleted Requirements in R24-11](#page-19-4) . . . . . . . . . . . . . . . . . 20

[lease R23-11](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.2.1 Added Requirements in R23-11](#page-19-6) . . . . . . . . . . . . . . . . . 20 [A.2.2 Changed Requirements in R23-11](#page-19-7) . . . . . . . . . . . . . . . . 20 [A.2.3 Deleted Requirements in R23-11](#page-20-0) . . . . . . . . . . . . . . . . . 21

[lease R22-11](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.3.1 Added Requirements in R22-11](#page-20-2) . . . . . . . . . . . . . . . . . 21 [A.3.2 Changed Requirements in R22-11](#page-20-3) . . . . . . . . . . . . . . . . 21 [A.3.3 Deleted Requirements in R22-11](#page-20-4) . . . . . . . . . . . . . . . . . 21

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-19-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-19-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-20-1)

5 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

The goal of AUTOSAR in particular working on the Function Inhibition Manager and this document is to define requirements on the functionality of the FIM. The focus is on the scope of the FIM but also the distinctions to other control mechanisms in AUTOSAR, such as RTE, and also to what extent elements of it have to be configurable and what

If such the definition of these new elements is not part of this work package. Nevertheless the information about basic software elements additionally required shall be given

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For implementation of the basic software modules in safety relevant systems, it shall be checked if additional requirements are necessary.

6 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

preliminaries they shall comply with to meet the tailoring requirements.

<span id="page-5-0"></span>**1 Scope of document**

to related work groups.

**Constraints**

<span id="page-6-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

specified in [\[1,](#page-18-0) TPS\_STDT\_00078].

document are to be interpreted as follows.

<span id="page-6-1"></span>**2.1 Conventions used**

force of these words.

the specification.

different course.

this label.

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

7 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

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

• Initialization

the following headlines (where applicable):

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

API Application Programming Interface

DEM Diagnostic Event Manager ECU Electronic Control Unit

ESD Electro Static Disturbance ESP Electronic Stability Program

FIM Function Inhibition Manager

[\[2\]](#page-18-5)).

scheduling conditions.

respective OBD regulations.

a plausibility check

• See also AUTOSAR\_SWS\_DEM

of return values of other basic software modules.

Permission state The permission state contains the information whether a functionality, represented by its FID,

5

9 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

ISO International Standardization Organization IUMPR In Use Monitoring Performance Ratio:

Activity state The activity state is the status of a software component being executed. The activity state

Functionality Functionality comprises User-visible and User-non-visible functional aspects of a system (see

local information within a software component.

results from the permission state as a precondition and also physical enable conditions. It is not calculated by the FIM and not available as a status variable. It could only be derived from

In addition to that - in the FIM context - a functionality can be built up of the contents of one, several or parts of runnable entities with the same set of permission / inhibit conditions. By means of the FIM, the inhibition of these functionalities can be configured and even modified by calibration. Each functionality is represented by a unique function ID. A functionality is featured by a specific set of inhibit condition in contrast to runnable entities having specific

The In-Use-Monitor Performance Ratio (IUMPR) indicates how often the OBD system monitors, particular components, compared to the amount of the vehicle operation. It is defined as the number of times a fault could have been found (=numerator) divided by the number of times the vehicle operation has been fulfilled (=denominator) as defined in the

• Mechanism to monitor and finally to detect a fault of a certain sensor, actuator or could be

• Reports states about events from internal processing of a SW-C or from further processing

can be executed or whether it shall not run. The state is controlled by the FIM based on

**Abbreviation** / **Acronym**: **Description**:

BSW Basic Software

EOL End Of Line

HW Hardware

ID Identification/Identifier

MIL Malfunction Indication Light

NVRAM Non volatile Memory OBD Onboard Diagnostics

OS Operating System

RAM Random Access Memory ROM Read-only Memory RTE Runtime Environment

Monitoring function • Part of the Software Component.

OEM Original Equipment Manufacturer

reported events.

FID Function Identifier

4

Runnable entity A Runnable Entity is a part of an Atomic Software-Component which can be executed and

10 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

scheduled independently from the other Runnable Entities of this Atomic

RTE. Each runnable entity is associated with exactly one EntryPoint.

Software-Component. It is described by a sequence of instructions that can be started by the

**Abbreviation** / **Acronym**: **Description**:

SW-C Software Components

Xxx\_ Placeholder for an API provider

<span id="page-10-0"></span>**4 Requirement Specification**

The Function Inhibition Manager is responsible for providing a control mechanism for software components and the functionality therein. In this context, a functionality can be built up of the contents of one, several or parts of runnable entities with the same set of permission / inhibit conditions. By means of the FIM, the inhibiting of these functionalities can be configured and even modified by calibration. Therefore, the adaptation of a functionality into a new system context with modified physical boundary conditions

A functionality in the sense of the FIM and a runnable entity are different and independent types of classifications. Runnable entities are mainly featured by their scheduling requirements. In contrast to that, functionalities are classified by their inhibit conditions. The services of the FIM focus on applications in the SW-Cs, however, they are

Note, there is no functional relationship between RTE and FIM. The RTE only provides communication in the sense that it connects the required ports of the SW components with the provided port(s) of the FIM. But the RTE does not implement any functionality of the FIM. In contrast to that, the FIM deals with inhibit conditions and provides supporting mechanisms for controlling functionalities within runnables via respective identifiers (FID). Therefore, the FIM and RTE concepts do not interfere with each other.

11 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

not limited to them. Functionalities of the BSW can also use the FIM services.

<span id="page-10-1"></span>**4.1 Functional Overview**

and influences is significantly enhanced.

<span id="page-11-2"></span>**4.2.1.1 [SRS\_Fim\_04701] The Functionalities supervised by the FIM shall be**

<span id="page-11-4"></span>**[SRS\_Fim\_04701] The Functionalities supervised by the FIM shall be defined by**

*Description:* The set of functionalities which should be supervised by the Function Inhibition Manager (FIM) shall be defined by static configuration.

permission of execution on the demanded sections. *Use Case:* The number of FIDs to be handled by the FIM strongly depends on the

<span id="page-11-3"></span>**4.2.1.2 [SRS\_Fim\_04702] The FIM shall support different inhibit options**

*Rationale:* The most common reaction upon detected failure is to deactivate affected

*Use Case:* If an important sensor fails, e.g. adaptation functionality shall be stopped in

12 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

<span id="page-11-5"></span>**[SRS\_Fim\_04702] The FIM shall support different inhibit options** d

order to prevent wrong adaptation values.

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

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

<span id="page-12-0"></span>**4.2.1.3 [SRS\_Fim\_04719] Mechanism for summarized diagnostic event states**

<span id="page-12-3"></span>**[SRS\_Fim\_04719] Mechanism for summarized diagnostic event states shall be**

of configuration process or by implementation in the FIM.

<span id="page-12-1"></span>**4.2.1.4 [SRS\_Fim\_04706] Individual configuration of inhibit conditions of func-**

<span id="page-12-2"></span>**[SRS\_Fim\_04706] Individual configuration of inhibit conditions of functionalities**

*Rationale:* The result of a fault is the reduction of available functionality. This must be

*Use Case:* Fault of oxygen sensor will lead to the reporting of a respective event and then to a reduced functionality of the catalyst diagnostics.

13 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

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

**shall be available** d

*Description:*

*Supporting Material:*

c

c

<span id="page-13-2"></span>**4.2.2.1 [SRS\_Fim\_04712] The permission states at start up shall be initialized**

*Rationale:* Necessity for the FIM to get notified of events which may affect the permission

Based on all restored event status information (not only events stored in the fault memory) of the DEM, the FIM needs to compute the permission state for

The FIM shall provide interfaces to SW-components and/or BSW modules (e.g. IUMPR calculation in the DEM) so that they are able to query their permission

Other BSW modules and software components shall be independent from the implementation of the FIM. The only relevant information is the permission

An application will exeucte a certain control logic only in case the system is in a state where the execution of the functionality itself allows it. If one ore more diagnostic monitor results are in an error state, the function itself shall not be executed anymore. The Fim decouples the combination of one ore more diagnostic monitor results from the dependency to a function that is

• The catalyst monitoring function shall not be executed if the oxygen sensor was detected as failed. If the catalyst monitoring function is controlled via FID the reported malfunction of the sensor shall cause the FID to be inhibited. • A functionatliy that needs as input data provided as signals from the network cannot be exuected if the network is down or the signal is no longer received and updated. A FID is used to calculate the permission for this function.

status or getting informed about changes in the permission status.

implemented in an SWC or BSW module. Examples are:

14 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

<span id="page-13-5"></span>**[SRS\_Fim\_04712] The permission states at start up shall be initialized** d

all FIDs at the initialization.

<span id="page-13-4"></span>**4.2.3.1 [SRS\_Fim\_04700] Information about the FID state**

<span id="page-13-0"></span>**[SRS\_Fim\_04700] Information about the FID state** d

status.

–

of FIDs.

–

<span id="page-13-1"></span>**4.2.2 Initialization**

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

*Use Case:* –

<span id="page-13-3"></span>**4.2.3 Normal Operation**

<span id="page-14-1"></span>**4.2.3.2 [SRS\_Fim\_04709] The permission state shall be evaluated before exe-**

<span id="page-14-3"></span>**[SRS\_Fim\_04709] The permission state shall be evaluated before executing func-**

<span id="page-14-2"></span>**4.2.3.3 [SRS\_Fim\_04713] Methods for the computation of permission states**

<span id="page-14-0"></span>**[SRS\_Fim\_04713] Methods for the computation of permission states shall be**

state of an FID or to compute it upon request for permission.

15 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

forwarded to the FIM (SRS\_Fim\_04700

The FIM shall provide methods for the computation of permission status of an individual FID. The permission status yields from the diagnostic event states related to the FID. These event states are reported to the DEM and then

The focus of this requirement is on providing the methods for the computation of the permission state. It shall not be explicitly required to store the permission

Suppose FID\_alpha shall be inhibited by event\_1 or event\_2, hence the permission state of FID\_alpha depends on the status of event\_1 and event\_2. Upon request of permission of FID\_alpha the states of event\_1 and event\_2 could be evaluated. Alternatively, the status information of FID\_alpha could be

provided which is updated whenever event\_1 or event\_2 is changed.

A functionality which is under supervision of the Function Inhibition Manager by using an FID shall query the FIM for its permission. If the FID is released, the functionality may be executed if all other enable conditions are met. On the other hand, if the FID is inhibited, the functionality must not be executed.

A functionality which is inactive must be prevented from executing. Since specification of FIM aims at notification mechanism, the permission is queried within the application SW. There, all enable conditions need to be checked.

**cuting functionalities**

*Rationale:* Main functionality

–

**shall be provided**

–

**tionalities** d

*Description:*

*Use Case:*

*Supporting Material:*

**provided** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

<span id="page-15-0"></span>**4.2.3.4 [SRS\_Fim\_04717] The permission states shall be updated**

The FIM shall provide an API to the DEM in order to get informed about relevant status changes of reported events. Then, the status of the relevant

*Rationale:* Necessity for the FIM to get notified of events which may affect the permission

<span id="page-15-1"></span>**4.2.3.5 [SRS\_Fim\_04723] The FIM shall provide a boolean configuration option**

<span id="page-15-3"></span>**[SRS\_Fim\_04723] The FIM shall provide a boolean configuration option per FID.**

*Description:* The FIM shall provide a boolean configuration option per FID.

<span id="page-15-2"></span>**4.2.3.6 [SRS\_Fim\_04721] OBD Functionalities shall be supported**

For OBD, the in-use-performance on monitors needs to be tracked. For that purpose, records are generated by the DEM. In order to consider the impact of

inhibiting faults on the monitors, the FIM shall provide access on its

5

16 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

<span id="page-15-5"></span>**[SRS\_Fim\_04721] OBD Functionalities shall be supported** d

configuration data to the DEM.

functionality may be executed in ECU.

*Rationale:* Rationale: Use case-specific configuration of functionality, only required

<span id="page-15-4"></span>**[SRS\_Fim\_04717] The permission states shall be updated** d

FIDs can be updated.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-17-1) [RS\\_Main\\_00491](#page-17-2)

*Use Case:* Use Case: Variant coding.

–

of FIDs.

–

*Description:*

*Supporting Material:*

c

d

c

*Supporting Material:*

*Description:*

*Use Case:* –

**per FID.**

4

*Rationale:* DEM needs access to inhibit relations for the handling of IUMPR data.

No special requirement. Usage depends on implementation and hardware.

17 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

*Use Case:* –

–

<span id="page-16-2"></span>**4.3 Non-Functional Requirements**

<span id="page-16-0"></span>**4.2.4 ShutDown Operation**

<span id="page-16-3"></span>**4.3.1 Timing Requirements**

<span id="page-16-4"></span>**4.3.2 Resource Usage**

<span id="page-16-1"></span>**4.2.5 Fault Operation**

*Supporting Material:*

No requirement

No requirement

No requirements

c

The following table references the features specified in [\[3\]](#page-18-6) and links to the fulfillments

**Table 5.1: Requirements Tracing**

18 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

<span id="page-17-0"></span>**5 Requirements Tracing**

<span id="page-17-2"></span><span id="page-17-1"></span>**Requirement Description Satisfied by [RS\_Main\_00010]** Safety Mechanisms [\[SRS\\_Fim\\_04723\]](#page-15-3) **[RS\_Main\_00491]** Function Monitoring [\[SRS\\_Fim\\_04723\]](#page-15-3)

of these.

<span id="page-18-1"></span>**6 References**

<span id="page-18-5"></span>[2] Glossary

<span id="page-18-4"></span>**6.2.1 ITEA-EAST**

sion 1.0 or higher

seq.

<span id="page-18-2"></span>**6.1 Deliverables of AUTOSAR**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-18-6"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-18-3"></span>**6.2 Related standards and norms**

AUTOSAR\_FO\_TPS\_StandardizationTemplate

[10] D1.5-General Architecture; ITEA/EAST-EEA, Version 1.0; chapter 3, page 72 et

[20] D2.1-Embedded Basic Software Structure Requirements; ITEA/EAST-EEA, Ver-

19 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

[30] D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or higher.

<span id="page-18-0"></span>[1] Standardization Template

<span id="page-19-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-19-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-19-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-19-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-19-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-19-7"></span>**A.2.2 Changed Requirements in R23-11**

[\[SRS\\_Fim\\_04700\]](#page-13-0) Information about the FID state

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-19-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Changed Requirements in R24-11**

<span id="page-19-5"></span>**A.2 Traceable item history of this document according to**

20 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

<span id="page-20-0"></span>**A.2.3 Deleted Requirements in R23-11**

**AUTOSAR Release R22-11**

<span id="page-20-2"></span>**A.3.1 Added Requirements in R22-11**

<span id="page-20-3"></span>**A.3.2 Changed Requirements in R22-11**

configuration

[\[SRS\\_Fim\\_04717\]](#page-15-4) The permission states shall be updated

[\[SRS\\_Fim\\_04721\]](#page-15-5) OBD Functionalities shall be supported

<span id="page-20-4"></span>**A.3.3 Deleted Requirements in R22-11**

available

[\[SRS\\_Fim\\_04702\]](#page-11-5) The FIM shall support different inhibit options

[\[SRS\\_Fim\\_04712\]](#page-13-5) The permission states at start up shall be initialized

**Number Heading**

[\[SRS\\_Fim\\_04701\]](#page-11-4)

[\[SRS\\_Fim\\_04706\]](#page-12-2)

<span id="page-20-1"></span>**A.3 Traceable item history of this document according to**

[\[SRS\\_Fim\\_04700\]](#page-13-0) An Interface for querying the FID permission status shall be provided

[\[SRS\\_Fim\\_04709\]](#page-14-3) The permission state shall be evaluated before executing functionalities

[\[SRS\\_Fim\\_04713\]](#page-14-0) Methods for the computation of permission states shall be provided

[\[SRS\\_Fim\\_04719\]](#page-12-3) Mechanism for summarized diagnostic event states shall be provided

**Table A.2: Changed Requirements in R22-11**

21 of 21 Document ID 81: AUTOSAR\_CP\_RS\_FunctionInhibitionManager

[\[SRS\\_Fim\\_04723\]](#page-15-3) The FIM shall provide a boolean configuration option per FID.

The Functionalities supervised by the FIM shall be defined by static

Individual configuration of inhibit conditions of functionalities shall be

none

none

none