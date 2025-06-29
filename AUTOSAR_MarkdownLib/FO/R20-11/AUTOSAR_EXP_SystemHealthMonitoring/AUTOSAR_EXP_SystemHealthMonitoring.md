**Document Title** Explanation of System Health

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Document Identification No** 993

Monitoring

**Document Change History**

1 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-6-0) 7

[4 Master/Client Architecture](#page-7-0) 8

[5 Example Health Indicator and Use Case](#page-15-0) 16

[A Appendix](#page-19-0) 20

3 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

[5.1 Example Health Indicator: Sensors](#page-15-1) . . . . . . . . . . . . . . . . . . . . 16 [5.2 Example Use Case: Health of Service \(HoS\) Indication](#page-16-0) . . . . . . . . . 17 [5.3 Example Use Case: System Degradation](#page-17-0) . . . . . . . . . . . . . . . . 18

[4.1 Constraints and Assumptions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Overview](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.3 Redundancy of System Health Monitoring Master](#page-8-0) . . . . . . . . . . . . 9 [4.4 Supervision of System Health Monitor](#page-9-0) . . . . . . . . . . . . . . . . . . 10 [4.4.1 Scenario 1: One Platform with SHM Deployed on a Single ECU](#page-9-1) 10 [4.4.2 Scenario 2: Multiple Platforms with SHM](#page-10-0) . . . . . . . . . . . 11 [4.5 Integration of System Health Monitor in AUTOSAR](#page-11-0) . . . . . . . . . . . 12 [4.6 Interfaces of System Health Monitor](#page-12-0) . . . . . . . . . . . . . . . . . . . 13 [4.6.1 Overview of System Health Monitor Interfaces](#page-12-1) . . . . . . . . 13 [4.6.2 Information Transmission to SHM](#page-12-2) . . . . . . . . . . . . . . . 13 [4.6.3 Health Indicator Transmission](#page-14-0) . . . . . . . . . . . . . . . . . 15

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definition of terms](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

System health monitoring (SHM) introduces platform agnostic health monitoring. SHM focuses on system wide coordination of error handling across multiple platforms on multiple controllers and machines. Currently, the health monitoring and the handling of recovery actions is performed at platform level using PHM in Adaptive platform and WdgM in Classic platform. For this concept, a new component called [System Health](#page-4-3) [Monitor](#page-4-3) is introduced. The [System Health Monitor](#page-4-3) component can be instantiated either as a Master instance or a Client instance. SHM Client is responsible for communicating platform level health data to the Master instance whereas SHM Master is responsible for determination of [Health Indicators](#page-4-4). The [Health Indica](#page-4-4)[tors](#page-4-4) can be determined at subsystem level, feature level, domain level and eventually at vehicle level. These [Health Indicators](#page-4-4) can be used either for platform level recovery actions or to enhance the services with a Health of Service parameter, similar

This document is intended to give more details on how System Health Monitoring or Health Indicators can be implemented. All of the content should be understood as an implementation hint and not mandatory specifications. The actual requirements can be found in [\[1,](#page-6-1) RS\_HealthMonitoring] and the abstract specifications in [\[2,](#page-6-2)

4 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

<span id="page-3-0"></span>**1 Introduction**

to Quality of Service.

<span id="page-3-1"></span>**1.1 Objectives**

ASWS\_HealthMonitoring].

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

that are not included in the AUTOSAR Glossary.

<span id="page-4-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

SHM System Health Monitor HI Health Indicator

SM State Management

<span id="page-4-11"></span>WdgM Watchdog Manager GSS Global Supervision Status LSS Local Supervision Status

**Terms: Description:**

<span id="page-4-2"></span>**2.2 Definition of terms**

<span id="page-4-12"></span>PHM Platform Health Management

BswM Basic Software Mode Manager

SOME/IP Scalable service-Oriented MiddlewarE over IP

The glossary below includes acronyms and terms relevant to System Health Monitoring

<span id="page-4-4"></span>Health Indicator Health Indicator provides an evaluation metric of current system

<span id="page-4-3"></span>System Health Monitor System Health Monitor component allows sytem wide coordina-

<span id="page-4-6"></span>Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

<span id="page-4-5"></span>Local Supervision Status Status that represents the current result of Alive Supervision,

<span id="page-4-10"></span>Alive Supervision Kind of supervision that checks if a Supervised Entity executed in a correct frequency.

<span id="page-4-9"></span>Deadline Supervision Kind of supervision that checks if the execution time between two

<span id="page-4-8"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-4-7"></span>Health Channel Channel providing information about the health status of a

Checkpoint A point in the control flow of a Supervised Entity where the activity

5 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

party platforms.

pervised Entities.

vised Entity.

code).

is reported.

performance with regard to safety requirements.

Checkpoints is within minimum/maximum time limit.

tion of error handling across several Classic, Adaptive or any third

Deadline Supervision and Logical Supervision of a single Super-

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status).

vised Entity denotes a collection of Checkpoints within a software component. There may be zero, one or more Supervised Entities in a Software Component. A Supervised Entity may be instantiated multiple times, in which case each instance is independently

**Terms: Description:**

Supervised Entity A software entity which is included in the supervision. A Super-

6 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

supervised.

<span id="page-6-0"></span>**3 Related Documentation**

<span id="page-6-1"></span>[1] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-6-2"></span>[2] Specification of Health Monitoring

AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-6-4"></span>[4] Specification of Execution Management

AUTOSAR\_SWS\_StateManagement

AUTOSAR\_SWS\_WatchdogManager

<span id="page-6-7"></span>[7] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-6-5"></span>[5] Specification of State Management

<span id="page-6-6"></span>[6] Specification of Watchdog Manager

<span id="page-6-8"></span>[8] Specification of Abstract Platform

<span id="page-6-9"></span>[9] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-6-3"></span>[3] Specification of Platform Health Management for Adaptive Platform

7 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

<span id="page-7-0"></span>**4 Master/Client Architecture**

<span id="page-7-1"></span>**4.1 Constraints and Assumptions**

[Health Indicator](#page-4-4)s service fields.

releases.

<span id="page-7-2"></span>**4.2 Overview**

**forms.**

In this chapter a master/client example architecture for [System Health Monitor](#page-4-3) is shown. Distributed architectures are possible as well, but not in the scope of this example. Integration of SHM client on platform level will be described in upcoming

As logic for [Health Indicator](#page-4-4) (HI) determination is not standardized, only an example will be provided. Concrete mappings for abstract interfaces to Classic or Adaptive Platform interfaces are not provided in the current release. The architectural solution is based on AUTOSAR's R19-11, but already includes new architectural decision on

For global recovery [System Health Monitor](#page-4-3) shall be used in addition to PHM and WdgM [\[6\]](#page-6-6). The workflow depicted in the figure below clarifies responsibilities between PHM, WdgM and [System Health Monitor](#page-4-3). PHM and/or WdgM execute Local Supervision (LS) functions and determine [Local Supervision Status](#page-4-5) (LSS) and [Global Supervision Status](#page-4-6) (GSS). Necessary health information is transferred via the payload of existing protocols like SOMEIP to the [System Health Monitor](#page-4-3). By combining information of one or multiple PHM(s), WdgM(s), SM(s), BswM(s) and/or other System Health Monitoring components, the [System Health Monitor](#page-4-3) determines the [Health Indicator](#page-4-4)s. [Health Indicator](#page-4-4)s include performance, reliability and subsystem health status. These [Health Indicator](#page-4-4)s are transmitted via

**Figure 4.1: Master/Client example across Classic, Adaptive and Non-AUTOSAR plat-**

8 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

responsibilities of PHM [\[3\]](#page-6-3), EM [\[4\]](#page-6-4) and SM [\[5\]](#page-6-5) in AUTOSAR Adaptive Platform.

A master-client distribution is shown in the figure above. In this example the SHM client gathers health related information of the platform, performs some pre-evaluation to build a platform Health Indicator and sends it to the master. The master analyzes the platform HIs and additional supervision results of all its clients to create Health Indicators on a higher abstraction level. Afterwards the Health Indicators are send from the Master to the subscribing clients or other SHM masters. Either SM or applications subscribe to the HI service directly, or the SHM Client can be used to request the HIs instead. This approach can be useful for subscribers which don't support service based communication, so the SHM Client works as a broker. Now, the locally stored HI can be used by platform managers like SM or BswM [\[7\]](#page-6-7) to degrade the platform. Additionally, the HI can be attached as Health of Service(HoS) to a standardized HI

The SHM client is responsible for gathering health information within the platform. This health information can then be used to pre-calculate a platform [Health Indica](#page-4-4)[tor](#page-4-4). This platform [Health Indicator](#page-4-4) is send to the SHM master together with the necessary health information (GSS/LSS).The main task of the client is providing this health information as a broker and storing the [Health Indicator](#page-4-4)s calculated by the

The master calculates the [Health Indicator](#page-4-4)s based on all the safety information it receives from all the clients. Clients can subscribe for specific [Health Indicator](#page-4-4)s by their IDs. Afterwards the master returns the [Health Indicator](#page-4-4)s to all subscribing

[System Health Monitor](#page-4-3) is responsible for determining the [Health Indicator](#page-4-4)s. To this end SHM can use software, hardware and context information provided by functional clusters like PHM, WdgM, SM, BswM or other SHM instances. [Health Indi](#page-4-4)[cator](#page-4-4)s may encapsulate information on Supervision results, Function Group States or Modes, available Hardware information from [Health Channel](#page-4-7) (e.g. voltage monitoring) or system specific knowledge like available redundant components. Depending on the specific project, further abstraction of multiple [Health Indicator](#page-4-4)s to define system degradation states or a vehicle wide [Health Indicator](#page-4-4) may be possible.

[Health Indicators](#page-4-4) can be used by PHM or WdgM for more refined health analysis or by SM or BswM to use health knowledge for distributed system level recovery. For [Health Indicator](#page-4-4) determination different approaches like arbitration rules or degradation models can be applied. Less complex scenarios may not require additional logic as [Local Supervision Status](#page-4-5)es or [Global Supervision Sta](#page-4-6)[tus](#page-4-6)es and Health Statuses of other platforms would suffice as [Health Indicators](#page-4-4).

It is needless to say that the System Health Monitoring Master is a very important single point of failure for this concept. Projects should think about redundancy of the SHM Master. The clients might utilize the timeout features provided by E2E to recognize

9 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

<span id="page-8-0"></span>**4.3 Redundancy of System Health Monitoring Master**

field in services provided by the platform.

master.

clients.

a failed SHM Master. Similarly a redundant master can detect the failed master by

There might be different strategies to achieve such a redundancy. One approach could be to have an explicit fallback SHM Master in one of the ECUs in case the originally configured SHM Master fails. The solution is easy to implement and is deterministic, with no need of arbitration to win the SHM Master role. However, the problem with this approach might be that the statically configured fallback SHM Master might not be the

Another approach might be to allow an arbitration period after the SHM Master fails. In this arbitration period the client with the best HI will become the SHM Master. This solution would give more confidence that the SHM Master role has been given to the most stable SHM in the vehicle. However, this approach needs all SHMs to have a passive SHM Master logic implemented in them. This approach also means that the System Health Monitoring will be unavailable during the arbitration period. There might

As [System Health Monitor](#page-4-3) provides safety-relevant information, functionality of SHM needs to be supervised. As a common implementation option of SHM is in the application layer, supervising SHM with HW Watchdog would not be feasible. Therefore, supervision via PHM/WdgM was decided. Following scenarios were analysed

Depending on platform type (Classic or Adaptive) PHM or WdgM shall monitor SHM functionality by using [Logical Supervision](#page-4-8), [Deadline Supervision](#page-4-9) and/or

10 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

subscribing to the provided HealthIndicators and not receiving them anymore.

best option in run-time, as it might have poor HI than any other ECUs.

also be other criteria, based on which an arbitration could be won.

<span id="page-9-0"></span>**4.4 Supervision of System Health Monitor**

with respect to hierarchical supervision with HW Watchdog.

<span id="page-9-1"></span>**4.4.1 Scenario 1: One Platform with SHM Deployed on a Single ECU**

[Alive Supervision](#page-4-10). PHM or WdgM controls the Hardware Watchdog.

**Figure 4.2: SHM for single platform**

One platform shall monitor SHM using PHM or WdgM. Responsibility between platforms of triggering of Hardware Watchdog shall be configurable. However, if the responsible PHM or WdgM needs information on other platforms, SHM can share infor-

**Figure 4.3: SHM for multiple platforms**

11 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

<span id="page-10-0"></span>**4.4.2 Scenario 2: Multiple Platforms with SHM**

mation over the [Health Indicator](#page-4-4) interface.

<span id="page-11-0"></span>**4.5 Integration of System Health Monitor in AUTOSAR**

and hence not an AUTOSAR standardized way.

As currently SHM is only standardized with platform agnostic interfaces, the most sensible solution is implementing SHM on an application layer in AUTOSAR. The standardized interfaces can then be mapped to concrete Classic or Adaptive Interfaces. The platform mapping will be elaborated in later releases. A project-specific solution implementing SHM at System Service layer shall be possible, but not recommended

**Figure 4.4: Integration of [System Health Monitor](#page-4-3) in Classic Platform**

**Figure 4.5: Integration of [System Health Monitor](#page-4-3) in Adaptive Platform**

12 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

<span id="page-12-0"></span>**4.6 Interfaces of System Health Monitor**

information to applications will be specified.

<span id="page-12-2"></span>**4.6.2 Information Transmission to SHM**

to introduce additional acyclic messaging.

<span id="page-12-1"></span>**4.6.1 Overview of System Health Monitor Interfaces**

As [System Health Monitor](#page-4-3) shall be standardized as platform agnostic component, all interface descriptions stay on abstract interface descriptions of AU-TOSAR\_TPS\_AbstractPlatformSpecification [\[8\]](#page-6-8). All platform interfaces and payload configuration solely provide examples and are not part of the standardization in this release. The examples show existing interfaces that could be used to gather the health information of PHM/SM or WdgM/BswM. The following picture gives an overview of communication with software components of AP and CP. Illustrated Ports of CP and AP are already existing, for AP only the interface of PHM for reporting health channel

**Figure 4.6: Example interfaces of SHM in Classic and Adaptive Platform**

Information to SHM shall be transmitted as data according to the abstract interfaces of SHM. For communication existing communication modules (ara::com, COM) can be used as well as existing protocols like SOME/IP. As cyclic messaging requires a certain bandwidth, the message content shall be configurable to contain heart beat information, a global degradation state or information on changed supervision parameter. As a very high frequent heart beat will be required to ensure availability, there is no need

13 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

**Figure 4.7: SHM abstract datatype modeling**

Health information of PHM and WdgM could be described on Abstract Platform level like depicted in figure above. One possible solution to describe the Health Information is to use a Record datatype that contains VariableSizeArrays as subelements for the different payload parts. Each VariableSizeArray inside of the record can have a variable size starting from 0. After the serialization, such a Record datatype may result in a payload structure that is shown in [Figure](#page-14-1) [4.8](#page-14-1) where each VariableSizeArrays results in

14 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

a length field and the array content itself.

As some project specific payload might be send to the SHM as well, TLV or unserialized data could be attached to the rest of the payload. The used payload could be transmitted in a format similar to: <NumberOfElements, ElementType, ElementID,

<span id="page-14-1"></span>**Figure 4.8: Example of an SHM payload**

The example in the figure above just shows how the payload could look like when using SomeIP as base protocol. The actual payload description can be found in

For [Health Indicator](#page-4-4) transmission a service field shall be specified. This field has the purpose of introducing [Health Indicator](#page-4-4) as part of the transmitted service. The [Health Indicator](#page-4-4) shall be of structure: <HealthIndicatorID, Performance, Re-

15 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

PRS\_SomeIP (Section: Dynamic Length Arrays) [\[9\]](#page-6-9).

<span id="page-14-0"></span>**4.6.3 Health Indicator Transmission**

liability, Subsystem Health Status>.

ElementValue>

#implausibleV oters

#plausibleV oters (5.1)

<span id="page-15-0"></span>**5 Example Health Indicator and Use Case**

This section describes an example calculation for sensors with a definition of all three

A "Sensor application" processes and evaluates the measurements. The application implements voting and plausibility checks to decide which sensor value to forward. Redundancy is applied as a means to improve reliability. Hence, voting and plausibility information is combined with redundancy information to define reliability levels. For the numerical results, the receiver of the HI can define individual threshold values for different levels. The presented equation considers the following constraints: A higher number of voters agreeing with the selected voter increases the reliability; a larger number of implausible voters decreases reliability. As an implausible voter can be ignored, the reliability value shall distinguish the case of one plausible voter disagreeing from the case of one implausible voter disagreeing. On the other hand, a plausible voter disagreeing shall decrease the reliability. Therefore, the number of plausible agreeing voters and the number of implausible voters are the main reliability indicators. Both values are set into ratio with the number of plausible voters and are weighted with

<span id="page-15-1"></span>**5.1 Example Health Indicator: Sensors**

factors α and β to tailor the reliability to specific projects:

#agreeW ithV oted

#plausibleV oters <sup>−</sup> <sup>β</sup> <sup>∗</sup>

The "Sensor application" is considered safety-critical and [WdgM](#page-4-11) or [PHM](#page-4-12) supervises the timely arrival of sensor information and whether logical and deadline constraints are satisfied. The supervision state of the "Sensor application" is used as performance indicator. An error tolerance for failed reference cycles can be configured for [Alive](#page-4-10) [Supervisions](#page-4-10). All supervision results are summed up in the [Local Supervision](#page-4-5)

• FAILED: An Alive Supervision failed and the error counter is below the configured

• EXPIRED: A Deadline or Logical Supervision failed or the error counter is equal

Consequentially, OK and DEACTIVATED suggest sensor performance is good (0). Depending on the use case, a delayed sensor input might decrease overall performance but might not be considered a safety risk. Thus, FAILED is mapped to medium performance (1). EXPIRED indicates a severe error or even functionality loss and is mapped

16 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

• DEACTIVATED: A mode switch deactivated the Supervised Entity.

to poor performance (2). To summarize the following formula can be stated:

RelSen = α ∗

[Status](#page-4-5), which can have one of four states:

or above the configured error tolerance.

• OK: No supervision failed.

error tolerance.

parameters of the [Health Indicator](#page-4-4) (HI) .

P erSen =

formance:

SubSen =

  0 if LSS = OK ∨ LSS = DEACT IV AT ED

0 if ∃s(Plausible(s) ∧ P erSen(s) < 2)

SubsystemState evaluation shall indicate the sensor availability. The minimum requirements for sensor availability demand one plausible sensor with good or medium per-

As first use case serves the interface between the domains Automated Driving and Chassis. The automated driving domain's task is to provide a safe drivable trajectory in the vehicle's current environment. Motion control takes these trajectories and the current vehicle state into account to transform the driving strategy into commands to control the actors. Therefore, motion control implements additional safety checks. Depending on the active mode, different safety requirements apply. When ADAS is active the main goal is the control quality. In case of poor control quality, the driver assistance functionality is shut down and the driver seamlessly takes over. In contrast, deactivating assistance functionalities is no safe option in FAD and HAD mode. Adequate degradation actions need to be activated to guarantee fail-degraded behavior in case of poor system performance. For this purpose, the trajectory input is checked for plau-

Exactly at this step, plausibility checking, the [Health Indicator](#page-4-4) of the currently active feature, e.g. highway pilot, can be attached to the sent trajectory. The extensions of the presented motion control platform with the HoS Health Indicator approach are depicted in figure [5.1.](#page-17-1) This way the [Health Indicator](#page-4-4) information provides additional safety information. The Degradation parameter can give an indication to which automation mode the trajectory complies. As described above, for different degradation levels different safety requirements apply. This way, the Health Indicator gives run-time information about which safety criteria to check and the safety requirements can be adapted at run-time. Furthermore, the Reliability and the Performance parameters can be included as part of the plausibility check. To conclude, the safety of the decision whether to keep the trajectory, to deactivate driver assistance or to choose

Using a HealthService with the standardized ServiceHI field for the trajectories allows the attachment of the right HI directly to the service. In case above it is not necessary for the receiver in the Chassis Domain to have knowledge of the architecture and available HIs of the Automated Driving Domain. Especially for receivers who have no direct access to a specific HI, because they have no access to the services of the SHM, don't use an AUTOSAR platform or have knowledge of the senders architecture the Health-Service provides a way of transmitting the right HI, which was decided as suitable on

17 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

<span id="page-16-0"></span>**5.2 Example Use Case: Health of Service (HoS) Indication**

sibility. If an input signal is unknown, safe default values are provided.

substitute values increases with [Health Indicators](#page-4-4) as run-time input.

the sender side, along the actual data.

1 if LSS = F AILED 2 if LSS = EXP IRED

(

1 else

**Coordinating Multi-Actuators**

Steering

Braking

Engine

**Lateral Vehicle Guidance**

Control

Control

Pilot Control Feedback

**Longitudinal Vehicle Guidance**

Pilot Control Feedback

<span id="page-17-1"></span>**Figure 5.1: Extensions of motion control with HoS Health Indicator**

This use case demonstrates how [Health Indicators](#page-4-4) can support system degradation strategies in automated driving context. As example serves a logical architecture

<span id="page-17-2"></span>**Figure 5.2: System architecture of an automated vehicle**

It is realized via two redundant fail-safe systems, the nominal integration system (lower part) and the fail-degraded system (upper part). During operation, only ECUs of the same system are allowed to be active to guarantee that no contradicting commands are transported to braking and steering systems. At all times exactly one system must be active, except when switching between systems. The nominal and fail-degraded system must be independent by design. Otherwise, no fail-degraded capability can be guaranteed. The nominal system is responsible for calculating nominal trajectories, the

The SHM collects all information on the nominal and the fail-degraded system, calcu-

18 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

fail-degraded system determines so-called minimum risk maneuvers.

lates the HIs, and sends them back to the platforms.

Motion Control

Vehicle State

**Health Indicator** Trajectories

**Coordinating Inputs**

Run-time safety requirements Plausibility Checks with Health Indicator Substitute Values

<span id="page-17-0"></span>**5.3 Example Use Case: System Degradation**

of the automated driving domain as shown in figure [5.2.](#page-17-2)

AUTOSAR FO R20-11

Output to Actuators

For coordinating system degradation, a decentralized approach is applied. Each platform implements its own state machine. Those state machines use [Health Indi](#page-4-4)[cators](#page-4-4) as decision criteria to determine the platform's next operation mode. This way the HI completes the heartbeat signal exchanged between the different platforms: In addition to checking platform availability, the HI offers the opportunity for more refined degradation strategies. The state machines determine the platforms next operation state and execute the degradation. To avoid conflicting operation states of different platforms each state machine implements the same adaption logic and all health states are exchanged cyclically. Furthermore, [Health Indicators](#page-4-4) allow identifying and

Runtime HIs enable realizing performance and functional degradation. While the Performance and Reliability parameters indicate performance shortcomings, the Subsys-

Either the nominal integration platform or the fail-degraded platform needs to be active. The same criteria apply for nominal and fail-degraded motion control. In case the minimal requirements of one subsystem cannot be fulfilled, this subsystem is marked as inactive and the redundant system is activated. If both redundant systems fail, the driver is the last fallback level. The degradation paths mirror the reduction of functional features from FAD to HAD to ADAS functionality. The nominal integration platform provides FAD and HAD functionality, the fail-degraded platform ADAS functionality.

19 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

temState parameter can give context information for the functional degradation.

handling reliability and performance shortcomings of the active platform.

20 of 20 Document ID 993: AUTOSAR\_EXP\_SystemHealthMonitoring

<span id="page-19-0"></span>**A Appendix**

This chapter is empty