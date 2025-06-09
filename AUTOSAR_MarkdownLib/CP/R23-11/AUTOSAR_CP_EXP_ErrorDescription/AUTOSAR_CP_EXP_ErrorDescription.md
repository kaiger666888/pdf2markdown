• Updated the names of the referred CP

replication error and PDU counter error

• Changed Document Status from Final to

• Removed the reference to obsolete

• Updated the communication errors

• Removed the description of PDU

SWS documents.

• No content changes

• No content changes

• No content changes

• Editorial changes

requirements

reporting flow

• Editorial changes

5

1 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

published

handling

**Document Title** Description of the AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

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

**Document Identification No** 377

standard errors

• Removal of reference to obsolete communication stack types

• Adaptation according to AUTOSAR

• Editorial changes

• Editorial changes

Glossary changes

4

Administration • Initial Release

2 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Purpose](#page-6-0) 7

[2 Relation to other documents](#page-7-0) 8

[3 Guide to the document](#page-8-0) 9

[4 Generic Mechanisms](#page-9-0) 10

[5 Communication related errors](#page-12-0) 13

[5.1 Overview](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Error handling mechanisms](#page-12-2) . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Error list for CAN stack](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Mappings of EH mechanisms to hardware failure modes](#page-14-0) . . . 15 [5.2 Loss of communication channel](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.1 CAN Bus Off](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.1.1 Summary](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.1.2 Roles of the modules](#page-17-0) . . . . . . . . . . . . . . . . . . . 18 [5.2.2 CAN Controller Hardware Timeout](#page-19-0) . . . . . . . . . . . . . . . . 20 [5.2.2.1 Summary](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.2.2 Roles of the modules](#page-19-2) . . . . . . . . . . . . . . . . . . . 20

[5.3 Signal error](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.3.1 CAN Transmission buffer full](#page-21-1) . . . . . . . . . . . . . . . . . . . 22 [5.3.1.1 Summary](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.3.1.2 Roles of the modules](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [5.3.2 CAN Reception DLC error](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [5.3.2.1 Summary](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.3.2.2 Roles of the modules](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [5.3.3 COM RX Deadline Monitoring](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [5.3.3.1 Summary](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [5.3.3.2 Roles of the modules](#page-25-2) . . . . . . . . . . . . . . . . . . . 26 [5.3.4 COM TX Deadline Monitoring](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [5.3.4.1 Summary](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.3.4.2 Roles of the modules](#page-27-2) . . . . . . . . . . . . . . . . . . . 28 [5.3.5 CAN Transport Protocol error during transmission](#page-28-0) . . . . . . . 29 [5.3.5.1 Summary](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30

4 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

[4.1 Report to the Diagnostic Event Manager \(DEM\)](#page-9-1) . . . . . . . . . . . . . . 10 [4.1.1 Summary](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.2 Roles of the modules](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.2.1 Module reporting the error \(other BSW or SWC\)](#page-9-4) . . . 10 [4.1.2.2 Diagnostic Event Manager](#page-10-0) . . . . . . . . . . . . . . . . 11 [4.1.2.3 DET](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2.4 Function Inhibition Manager](#page-10-2) . . . . . . . . . . . . . . . 11 [4.1.2.5 RTE](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.2.6 Notification to SWCs](#page-11-1) . . . . . . . . . . . . . . . . . . . 12

**Contents**

[5.3.5.2 Roles of the modules](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [5.3.6 CAN Transport Protocol error during reception](#page-31-0) . . . . . . . . . 32 [5.3.6.1 Summary](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [5.3.6.2 Roles of the modules](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [5.3.7 CANNM TX Deadline Monitoring](#page-32-1) . . . . . . . . . . . . . . . . . 33 [5.3.8 Client / Server timeout](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [5.3.8.1 Summary](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [5.3.8.2 Roles of the modules](#page-33-2) . . . . . . . . . . . . . . . . . . . 34

[6 NVRAM related errors](#page-35-0) 36

[6.1 Overview](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.1.1 Error handling mechanisms](#page-35-2) . . . . . . . . . . . . . . . . . . . . 36 [6.1.2 Error list for NVRAM stack](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37

[6.1.3 Mappings of EH mechanisms to NVRAM hardware failure](#page-37-0)

[6.2 Driver level errors](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.2.1 Flash write job error](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.2.1.1 Summary](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.2.1.2 Roles of the modules](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [6.2.2 Flash erase job error](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [6.2.2.1 Summary](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [6.2.2.2 Roles of the modules](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [6.2.3 Flash read job error](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [6.2.3.1 Summary](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [6.2.3.2 Roles of the modules](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [6.2.4 Flash compare job error](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49 [6.2.4.1 Summary](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [6.2.4.2 Roles of the modules](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [6.2.5 External Flash Hardware ID Mismatch](#page-50-0) . . . . . . . . . . . . . . 51 [6.2.5.1 Summary](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.2.5.2 Roles of the modules](#page-51-0) . . . . . . . . . . . . . . . . . . . 52 [6.2.6 EEPROM write job error](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . 53 [6.2.6.1 Summary](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.2.6.2 Roles of the modules](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [6.2.7 EEPROM erase job error](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [6.2.7.1 Summary](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.2.7.2 Roles of the modules](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [6.2.8 EEPROM read job error](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [6.2.8.1 Summary](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [6.2.8.2 Roles of the modules](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [6.2.9 EEPROM compare job error](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [6.2.9.1 Summary](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [6.2.9.2 Roles of the modules](#page-62-0) . . . . . . . . . . . . . . . . . . . 63

[6.3 EEPROM Abstraction / Flash Emulation level errors](#page-63-0) . . . . . . . . . . . . 64 [6.3.1 FEE consistency check error](#page-63-1) . . . . . . . . . . . . . . . . . . . 64 [6.3.1.1 Summary](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . . 64

5 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

[modes](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[6.3.1.2 Roles of the modules](#page-64-0) . . . . . . . . . . . . . . . . . . . 65 [6.3.2 EA consistency check error](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [6.3.2.1 Summary](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . 67 [6.3.2.2 Roles of the modules](#page-67-0) . . . . . . . . . . . . . . . . . . . 68

[6.4 NVRAM manager level errors](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [6.4.1 NVM CRC check](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [6.4.1.1 Summary](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [6.4.1.2 Roles of the modules](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [6.4.2 NVM write verification error](#page-71-0) . . . . . . . . . . . . . . . . . . . . 72 [6.4.2.1 Summary](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.4.2.2 Roles of the modules](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [6.4.3 Static block check error](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74 [6.4.3.1 Summary](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [6.4.3.2 Roles of the modules](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [6.4.4 Loss of redundancy](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . 76 [6.4.4.1 Summary](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [6.4.4.2 Roles of the modules](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [6.4.5 NVM API request failure](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . 78 [6.4.5.1 Summary](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [6.4.5.2 Roles of the modules](#page-78-0) . . . . . . . . . . . . . . . . . . . 79

6 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• Give an overview of the dysfunctional behavior of the BSW not limited to one

• Clarify error handling mechanisms to guarantee the same behavior for any BSW

• List the BSW mechanisms provided for application software and possibly point

• Give the failure modes coverage of the different mechanisms in terms of detection

This document is aimed at developers of BSW-modules and application/SW-C devel-

The document describes all the existing errors handled by the AUTOSAR Basic Software and the way the architecture reacts to these errors according to the FDIR

The document describes also the coverage of the identified failure modes for each existing error handling mechanism. The failure modes are assumed to be random failures related to the hardware. The incorporated SW mechanisms to detect these HW failures may however also detect SW (design) faults. The mechanisms are mapped to the list of failure modes and the effect of the mechanisms in terms of

For the time being, the scope of the document is limited to the CAN communication

This document is only descriptive and does not contain requirements. Functionalities and requirements of the Basic Software modules are specified in the specification doc-

The document describes only the standard errors included in an AUTOSAR architecture. Specific errors can be added because of specific implementation and/or specific

7 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

implementation and permit a safer exchange of module ;

and recovery for a safety analysis point of view.

process (Fault, Detection, Isolation and Recovery).

degree of detection and recovery are evaluated.

<span id="page-6-0"></span>**1 Purpose**

opers.

*Limitations*

uments.

hardware properties.

stack and to the memory stack.

The purpose of the document is to:

out the lacks to be fulfilled ;

specific module ;

<span id="page-7-0"></span>**2 Relation to other documents**

ment is only descriptive and does not contain requirements.

This document is related to many other documents published within AUTOSAR. The purpose of this document is not to replace any of these other documents, but to give a complete view of the error handling in the BSW. Consequently there is a significant amount of overlap between this document and other documents. Note that this docu-

8 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-8-0"></span>**3 Guide to the document**

• [chapter](#page-9-0) [4](#page-9-0) ["Generic Mechanisms"](#page-9-0)

**–** Chapter [5.1](#page-12-1) ["Overview"](#page-12-1)

• [chapter](#page-35-0) [6](#page-35-0) ["NVRAM related errors"](#page-35-0)

**–** Chapter [6.1](#page-35-1) ["Overview"](#page-35-1)

the identified failure modes.

each error of the memory stack.

table details the specific items regarding error handling:

**Detection** This describes how the module detects or is notified of this error case. **Reaction** This indicates the internal reaction of the module (e.g. internal state changes).

**Recovery** This indicates how / if the error is recovered or mitigated by the module.

[CAN stack"](#page-12-3)

• [chapter](#page-12-0) [5](#page-12-0) ["Communication related errors"](#page-12-0)

nism to the identified failure modes.

each error of the communication stack.

Here is a summary of the content of the following chapters.

This chapter describes generic error handling mechanisms.

This chapter gives an overview of the existing error handling mechanisms in the communication stack. It describes also the mappings of each mecha-

**–** Chapter [5.1.1](#page-12-2) ["Error handling mechanisms"](#page-12-2) and Chapter [5.1.2](#page-12-3) ["Error list for](#page-12-3)

These chapters describe precisely the AUTOSAR architecture behavior for

This chapter gives an overview of the existing error handling mechanisms in the memory stack. It describes also the mappings of each mechanism to

**–** Chapter [6.2](#page-39-0) ["Driver level errors"](#page-39-0), Chapter [6.3](#page-63-0) ["EEPROM Abstraction / Flash](#page-63-0)

These chapters describe precisely the AUTOSAR architecture behavior for

[Emulation level errors"](#page-63-0), Chapter [6.4](#page-69-0) ["NVRAM manager level errors"](#page-69-0)

For each error, a figure presents an information-flow summary for that error, and indicates where the error is detected, mitigated or recovered. Also for each module, a

**Report** This indicates how the error is notified to other modules in the stack or to the AUTOSAR infrastructure.

9 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

This section describes generic mechanisms which are involved in the error handling strategies for different errors mentioned in this document. These mechanisms will not

**Figure 4.1: Information path for errors reported to the DEM**

**Report** • BSWs report the new status of the event with the Dem\_SetEventStatus API or

Det\_ReportRuntimeError API or Det\_ReportTransientFault API

10 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• SWCs report the new status of the event with the Dem\_SetEventStatus API through the

be described again in the description of the errors in chapters 5 and 6.

<span id="page-9-1"></span>**4.1 Report to the Diagnostic Event Manager (DEM)**

<span id="page-9-0"></span>**4 Generic Mechanisms**

<span id="page-9-2"></span>**4.1.1 Summary**

<span id="page-9-3"></span>**4.1.2 Roles of the modules**

<span id="page-9-4"></span>**4.1.2.1 Module reporting the error (other BSW or SWC)**

**Detection** depend on the SWC or BSW Module **Reaction** depend on the SWC or BSW Module

RTE

**Recovery** Implementation specific

<span id="page-10-0"></span>**4.1.2.2 Diagnostic Event Manager**

**Reaction** [SWS\_Dem\_00184] Storage of the event status

function).

for SWC).

**Recovery** The DEM has some

<span id="page-10-2"></span>**4.1.2.4 Function Inhibition Manager**

**Detection** Different detection mechanisms exist:

DEM.

[SWS\_Fim\_00018])

[SWS\_Fim\_00021]

It does not notify the SWCs.

<span id="page-10-1"></span>**4.1.2.3 DET**

**Recovery**

**Detection** • The DEM is notified by BSWs with the Dem\_SetEventStatus API when an error occurs (

[SWS\_Dem\_00190] Handling of a FreezeFrame **Report** • SWS\_Dem\_00016 Depending on the DEM configuration, it can inform the FIM

function [SWS\_Dem\_00195])

• SWS\_Dem\_004 debouncing capabilities

The DET (Default Error Tracer) provides access to the DEM and RTE(SW-C) over integrator specific code. The occurrence of a *runtime error* (signaled by calling Det\_ReportRuntimeError API) or *transient fault* (signaled by calling the Det\_ReportTransientFault API) triggers the execution of a corresponding error handler which may be implemented as callout within the Det by an integrator of a particular ECU and may only include the storage of the corresponding error event to a memory, a call to the module Dem or the execution of short and reasonable actions.

DEM\_EVENT\_STATUS\_PASSED or DEM\_EVENT\_STATUS\_PREPASSED).

DEM\_EVENT\_STATUS\_PASSED or DEM\_EVENT\_STATUS\_PREPASSED).

DEM\_EVENT\_STATUS\_FAILED or DEM\_EVENT\_STATUS\_PREFAILED) or is recovered (

• The DEM is notified by SWCs with the Dem\_SetEventStatus API when an error occurs ( DEM\_EVENT\_STATUS\_FAILED or DEM\_EVENT\_STATUS\_PREFAILED) or is recovered (

[SWS\_Dem\_00029] and/or a SWC with the EventStatusChanged operation of the CallbackEventStatusChange DEM client server interface (connected to the configurable interfaces EventStatusChanged [DEM285] or DTCStatusChanged [SWS\_Dem\_00284]

• A SWC can poll the DEM to get the status of an Event (operation GetEventStatus of the DiagnosticMonitor client server interface, connected to the Dem\_GetEventStatus

• SWS\_Dem\_127 healing capabilities (by a defined healing cycle for BSWs or monitor function

• access to the DEM information (polling for the Event attached to the requested FID with Dem\_GetEventStatus [SWS\_Fim\_00072], or dump of the event status on startup

• notification by the DEM by the Fim\_DemTriggerOnEventStatus callout

**Reaction** Depending on the implementation, storage of the Event status when a change is reported by the

**Report** The FIM can be polled by the SWCs with Fim\_GetFunctionPermission [SWS\_Fim\_00011].

11 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

The RTE provides access to the DEM and FIM operations for the SWCs. It executes the runnables associated to the DEM monitors (DEM callbacks) when information is

12 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

required from a SWC or when a SWC must be notified.

**Detection** Notification by the FIM or DEM (through the RTE)

No specific functionalities are provided for the DEM by the RTE.

<span id="page-11-0"></span>**4.1.2.5 RTE**

<span id="page-11-1"></span>**4.1.2.6 Notification to SWCs**

**Reaction** N/A **Report** N/A **Recovery** N/A

<span id="page-12-0"></span>**5 Communication related errors**

**Figure 5.1: CAN Error Handling Mechanisms Overview**

**bold)**

5

<span id="page-12-4"></span><sup>1</sup>CANSM\_E\_BUS\_OFF is not the name of a DEM event (generated by the DEM configuration). It is

13 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

a CANSM configuration element, which permits to define different DEM events per CAN network.

**DEM/DET(runtime) error (reporter in**

CAN *CANSM\_E\_BUS\_OFF* [1](#page-12-4) CANSM:

**Mitigator with BSW recovery actions**

→ Bus Off Recovery state machine

<span id="page-12-2"></span>**5.1.1 Error handling mechanisms**

<span id="page-12-3"></span>**5.1.2 Error list for CAN stack**

**Driver Level Errors**

[CAN Bus Off](#page-16-1) Bus Off error on a

**Error Description Detection**

CAN network

**module**

<span id="page-12-1"></span>**5.1 Overview**

**DEM/DET(runtime) error (reporter in**

CANSM **CANSM**\_E\_MODE\_REQUEST\_TIMEOUT CANSM:

CANIF **CANIF**\_E\_INVALID\_DATA\_LENGTH NONE

reported to the CANIF reported to the SW-Cs

reported to the SW-Cs [2](#page-13-0)

reported to the SW-Cs

CANTP **CANTP**\_E\_COM Users, DCM

CANNM not reported to the DEM CANNM/SW-C

not reported to the DEM SW-C

4

**bold)**

CANIF not reported to the DEM

AUTOSAR COM not reported to the DEM

AUTOSAR COM not reported to the DEM

Table 1: CAN stack error list

It could have too much impact to raise a DEM event for each missed deadline, and the event would not permit to identify the failing part. See [5.3.3](#page-25-0) ["COM RX Deadline Monitoring"](#page-25-0) and [5.3.4](#page-27-0) ["COM TX](#page-27-0)

14 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**module**

**Error Description Detection**

Communication with the CAN controller timed out

Cannot transmit a new message because the transmission queue

CAN frame received with an unexpected Data Length Counter, and DLC check enabled

An expected message was not received in time by

Timeout while waiting for the confirmation of a transmission.

Timeout during the reception or transmission) of a CAN TP message (or other protocol

COM.

error)

Error in the transmission of an NM message.

Timeout in a client/server operation.

AUTOSAR COM/RTE

[Deadline Monitoring"](#page-27-0) for details of the COM timeout handling in AUTOSAR.

is full

[CAN](#page-19-0) [Controller](#page-19-0) [Hardware](#page-19-0) [Timeout](#page-19-0)

[CAN](#page-21-1) [Transmission](#page-21-1) [buffer full](#page-21-1)

[CAN](#page-23-0) [Reception](#page-23-0) [DLC error](#page-23-0)

[COM RX](#page-25-0) [Deadline](#page-25-0) [Monitoring](#page-25-0)

[COM TX](#page-27-0) [Deadline](#page-27-0) [Monitoring](#page-27-0)

[CAN](#page-31-0) [Transport](#page-31-0) [Protocol](#page-31-0) [error during](#page-31-0) [reception](#page-31-0)

[CAN](#page-28-0) [Transport](#page-28-0) [Protocol](#page-28-0) [error during](#page-28-0) [transmission](#page-28-0)

[CANNM TX](#page-32-1) [Deadline](#page-32-1) [Monitoring](#page-32-1)

[Client /](#page-33-0) [Server](#page-33-0) [timeout](#page-33-0)

<span id="page-13-0"></span>2

**Signal errors**

AUTOSAR CP R23-11

**Mitigator with BSW recovery actions**

→ Timeout Recovery state machine

NONE indirectly, TX deadline monitoring

indirectly, RX deadline monitoring

AUTOSAR COM/SW-C

SW-C

during reception or transmission.

on the CAN bus. Not flooded bus.

compared to expected transfer.

the CAN bus.

is unintentionally repeated one or more times

spuriously transmitted (and hence received).

sent is not the order in which they are received.

destination or received from wrong source.

reception or transmission.

<span id="page-14-0"></span>**5.1.3 Mappings of EH mechanisms to hardware failure modes**

**ID Short name Description**

The following communication hardware failure modes have been considered:

CH01 Permanent loss of one CAN frame ID type All CAN frames with a specific ID are lost

CH02 Temporary loss of one CAN frame One CAN frame is temporarily lost during

CH04 One spurious CAN frame One CAN frame with credible content is

CH05 CAN frames out of sequence The order in which CAN frames have been

CH06 One corrupt CAN frame The content of one CAN frame is corrupted CH07 One delayed CAN frame One expected CAN frame transfer is delayed

CH08 CAN bus blocked CAN communication is lost for all users CH09 CAN bus flooded CAN frames are continuously transmitted on

CH10 Wrong routing CAN frame is received by an incorrect

CH11 Permanent loss of one CAN user (ECU) One CAN user cannot transmit nor receive.

Table 2: Communication hardware failures modes

• A\_D – Full coverage for the detection of the considered FM

• A\_R – Full coverage for the recovery of the considered FM

• P\_D – Partial coverage for the detection of the considered FM

• P\_R – Partial coverage for the recovery of the considered FM

Controller hardware

 timeout

Transmission

buffer full

P\_D A\_D

5

15 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

Reception

 DLC error

Reception deadline monitoring

P\_R

Transmission

deadline monitoring PDU Replication

A\_D P\_R PDU Counter

anisms. The qualitative measure is defined by:

Bus Off

ID Short Description

loss of one CAN frame ID type

CH01 Permanent

The tables below show error handling mechanisms relevant for each failure mode (hereafter abbreviated as FM) and a qualitative estimation of the efficiency of the mech-

CH03 One repeated CAN frame One CAN frame (with identical ID and content)

Transmission

P\_D A\_D

A\_D

A\_D P\_D

A\_D P\_R

P\_R

A\_D P\_R

P\_D P\_R

A\_D P\_R deadline

monitoring

4

Transmission

buffer full

Reception

P\_D A\_R

A\_D A\_D

P\_D P\_R

Table 3: Mappings of detection and recovery mechanisms to the CAN failure modes

16 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

 DLC error

Reception

deadline

A\_D P\_R

monitoring

ID

Short Description

loss of one CAN frame

CAN frame

CAN frame

out of sequence

CAN frame

CAN frame

blocked

flooded

routing

loss of one CAN user (ECU)

CH02 Temporary

CH03 One repeated

CH04 One spurious

CH05 CAN frames

CH06 One corrupt

CH07 One delayed

CH08 CAN bus

CH09 CAN bus

CH10 Wrong

CH11 Permanent

Bus Off

A\_D P\_R Controller

hardware

 timeout AUTOSAR CP R23-11

PDU Replication

A\_D P\_R

A\_D A\_R

A\_D A\_R

A\_D P\_R

A\_R

P\_R

A\_D P\_R PDU Counter

A\_D

A\_D A\_R

P\_D A\_R

A\_D P\_R

P\_D

P\_D

P\_D P\_R

<span id="page-16-0"></span>**5.2 Loss of communication channel**

**Figure 5.2: Information path for the CAN bus off error**

Note: The AUTOSAR COM module (or other modules like CANNM or CANTP) will react on a BusOff indirectly because of the loss of the communication channel, but it is not aware of the specific kind of error. For this reason, these modules are not

17 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-16-1"></span>**5.2.1 CAN Bus Off**

<span id="page-16-2"></span>**5.2.1.1 Summary**

considered in this section.

<span id="page-17-0"></span>**5.2.1.2 Roles of the modules**

**Detection** HW dependant

<span id="page-17-1"></span>**5.2.1.2.2 CAN Driver**

**5.2.1.2.1 CAN controller (peripheral)**

**Recovery** See [CAN State Manager.](#page-18-0)

**Recovery** See [CAN State Manager.](#page-18-0)

<span id="page-17-2"></span>**5.2.1.2.3 CAN Interface**

**Report** Depending on the CAN Driver configuration:

**Detection** [SWS\_Can\_00020] [SWS\_Can\_00099]

(controller)

**Recovery** The recovery is triggered by the CAN State Manager:

• Log the error in a register

**Reaction** [SWS\_Can\_00274] Any bus-off recovery from the CAN controller shall be disabled.

• Report the error to the CAN Driver if interrupt configured

• Polling of the CAN controller register [SWS\_Can\_00109]

[SWS\_Can\_00273] Try to cancel pending messages

CanIf\_ControllerBusOff(controller) API.

**Detection** Notified by CanIf\_ControllerBusOff(controller) (see [CAN Driver](#page-17-1) above) **Reaction** [SWS\_CanIf\_00298] The controller operation mode is set to CANIF\_CS\_STOPPED **Report** The error is reported to the CAN State Manager by the CanSm\_ControllerBusOff

• Can\_InitController(Controller, \*Config).

• CanIf\_SetControllerMode(Controller, CANIF\_CS\_STARTED).

• Can\_SetControllerMode (Controller, CAN\_T\_STARTED).

18 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

Depending on the CAN Driver configuration:

**Reaction** [SWS\_Can\_00272] The driver transitions to CANIF\_CS\_STOPPED

**Report** [SWS\_Can\_00020] The error is reported to the CAN Interface by the

• Activation by an interrupt

[SWS\_Can\_00274] Any bus-off recovery from the CAN controller shall be disabled.

<span id="page-18-0"></span>**5.2.1.2.4 CAN State Manager**

**Reaction** • Count the bus-off events

**Detection** Notified by CanSm\_ControllerBusOff(controller) (se[eCAN Interface](#page-17-2) above)

**Report** • If the error is confirmed, it is reported to the DEM. If the recovery succeeds, the event is

cleared from the DEM (see [SWS\_CanSM\_00605], [SWS\_CanSM\_00498],

• CANSM informs the Communication Manager about the communication status

• CANSM informs the BSW State Manager of the BusOff event (with BswM\_CanSM\_CurrentState) (see [SWS\_CanSM\_00508]) **Recovery** [SWS\_CanSM\_00509] The CAN State Manager controls the error recovery mechanism, which

**Detection** Notified by ComM\_BusSM\_ModeIndication when the Bus Off is confirmed or recovered (see

**Detection** Notified by BswM\_CanSM\_RequestMode when the Bus Off is confirmed or recovered (see [CAN](#page-18-0)

19 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

The DEM event for this error is configured per CAN network in the CANSM\_E\_BUS\_OFF (see

(COMM\_SILENT\_COMMUNICATION) notified with ComM\_BusSM\_ModeIndication (see

• a reset of the CAN controller: CanIf\_SetControllerMode(..., CANSM\_CS\_STARTED)

CanIf\_SetPduMode(...,CANIF\_SET\_TX\_OFFLINE/ CANIF\_SET\_TX\_ONLINE)

• Start the error recovery mechanism

• disabling/enabling the transmit path:

[SWS\_CanSM\_00522]).

[ECUC\_CanSM\_00070]).

[SWS\_CanSM\_00521])

[CAN State Manager](#page-18-0) above)

[State Manager](#page-18-0) above)

**Report** Propagate the indicated state to the users (through the RTE)

includes

**5.2.1.2.5 Communication Manager**

**Reaction** N/A

**Recovery** N/A

**5.2.1.2.6 BSW State Manager**

**Reaction** not standardized **Report** not standardized

**Recovery** N/A

<span id="page-19-0"></span>**5.2.2 CAN Controller Hardware Timeout**

**Figure 5.3: Information path for the CAN Controller Hardware Timeout**

**Detection** The CAN driver is responsible for the detection of timeout (or defective hardware) in:

20 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

The detection is performed in each function when the CanTimeoutDuration is elapsed

In case of timeout, the CAN driver does not complete the requested operation and returns

Can\_SetBaudrate() Can\_SetControllerMode()

NOT\_OK error to the caller.

**Report** The CAN driver does not report any timeout event to the upper layers.

**Reaction** The CAN driver does not perform any reaction.

<span id="page-19-1"></span>**5.2.2.1 Summary**

<span id="page-19-2"></span>**5.2.2.2 Roles of the modules**

**Recovery** See [CAN State Manager](#page-20-0)

**5.2.2.2.1 CAN Driver**

**5.2.2.2.2 CAN Interface**

<span id="page-20-0"></span>**5.2.2.2.3 CAN State Manager**

**Detection** There is no timeout detection by CanIf **Reaction** There is no reaction performed by CanIf

**Reaction** • Count the controller timeout events

**5.2.2.2.4 Communication Manager**

**Reaction** N/A

**Recovery** N/A

**Report** The CanIf does not report any timeout event to the upper layers.

• CanIf\_SetControllerMode(Controller, CANIF\_CS\_STARTED).

[ECUC\_CanSM\_00335] without a respective mode indication from the CanIf module elapsed.

CANSM\_E\_MODE\_REQUEST\_TIMEOUT to DET as a runtime (see [SWS\_CanSM\_00385])

COMM\_FULL\_COMMUNICATION, notified with ComM\_BusSM\_ModeIndication) (see

• a reset of the CAN controller: CanIf\_SetControllerMode(..., CANSM\_CS\_STARTED) • disabling/enabling the transmit path: CanIf\_SetPduMode(...,CANIF\_SET\_TX\_OFFLINE/

• CANSM informs the Communication Manager about the communication status (

COMM\_SILENT\_COMMUNICATION, COMM\_NO\_COMMUNICATION,

**Detection** Notified by ComM\_BusSM\_ModeIndication when the Bus Off is confirmed or recovered (see

21 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

[SWS\_CanSM\_00435] [SWS\_CanSM\_00538] [SWS\_CanSM\_00651]) • CANSM informs the Communication Manager about the communication status ( CANSM\_BSWM\_NO\_COMMUNICATION, CANSM\_BSWM\_SILENT\_COMMUNICATION, CANSM\_BSWM\_BUS\_OFF, notified with BswM\_CanSM\_CurrentState) (see [SWS\_CanSM\_00431] [SWS\_CanSM\_00434] [SWS\_CanSM\_00508])

• Can\_SetControllerMode (Controller, CAN\_T\_STARTED).

• Can\_InitController(Controller, \*Config).

**Detection** The timeout is detected when the maximal amount of mode request repetitions (

**Recovery** The CAN State Manager controls the error recovery mechanism, which includes

CANIF\_SET\_TX\_ONLINE)

[CAN State Manager](#page-20-0) above)

**Report** Propagate the indicated state to the users (through the RTE)

**Report** • When CANSM module state machine was triggered with T\_REPEAT\_MAX, it reports

CanSMModeRequestRepetitionMax)

• Start the error recovery mechanism

**Recovery** The recovery is triggered by the CAN State Manager:

**Detection** Notified by BswM\_CanSM\_RequestMode when the Bus Off is confirmed or recovered (see [CAN](#page-20-0)

**Figure 5.4: Information path for the CAN transmission buffer full**

Note: this mechanism can be used in combination with the [COM TX Deadline Monitor-](#page-27-0)

22 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

[ing](#page-27-0) or [CAN Transport Protocol error during transmission](#page-28-0) mechanisms.

**5.2.2.2.5 BSW State Manager**

**Reaction** not standardized **Report** not standardized

<span id="page-21-1"></span>**5.3.1 CAN Transmission buffer full**

**Recovery** N/A

<span id="page-21-0"></span>**5.3 Signal error**

<span id="page-21-2"></span>**5.3.1.1 Summary**

[State Manager](#page-20-0) above)

**Detection** A Write request is received when there are no more available HW object for this transmission,

**Report** The CAN driver informs the CAN Interface that it is currently busy with an higher priority

message or cannot be preempted, and cannot send a new message currently

lost and the API CanIf\_Transmit() returns the value E\_NOT\_OK.

**Report** The error is either reported by the return code of CanIf\_Transmit() or indirectly by the lack or

See also the [COM TX Deadline Monitoring,](#page-27-0) which provide a mechanism to detect and

This error may also impact a TP (Transport Protocol) communication; in that case, this

23 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

transmission confirmation afterwards.

will be detected as a [CAN Transport Protocol error during transmission.](#page-28-0)

• Can\_Write [SWS\_Can\_00233], [SWS\_Can\_00213], [SWS\_Can\_00215], [SWS\_Can\_00214],

• Transmit buffering disabled: if a transmit request fails, then the L-PDUs to be transmitted are

• If the function CanIf\_Transmit() is called and if the CanIf has to store the L-PDU in the transmit L-PDU buffer, then if the corresponding CanIfTxBuffer is already filled, the CanIf shall overwrite the older L-PDU with the recent L-PDU (see [SWS\_CanIf\_00068])

and other transmission cannot be preempted.

[SWS\_Can\_00039]

**Detection** Transmit buffering can be enabled or disabled:

react (from SWC) in case of such an error.

<span id="page-22-0"></span>**5.3.1.2 Roles of the modules**

**5.3.1.2.1 CAN Driver**

**Reaction** N/A

**Recovery** N/A

**5.3.1.2.2 CAN Interface**

**Reaction** N/A

**Recovery** N/A

**Figure 5.5: Information path for the CAN reception DLC error**

Note: the [CAN Reception DLC error](#page-23-0) can be used in combination with the [COM RX](#page-25-0)

Also, the reception of a wrong DLC does not necessarily indicate a malfunction

24 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-23-0"></span>**5.3.2 CAN Reception DLC error**

[Deadline Monitoring](#page-25-0) mechanism.

in the ECU, but can be caused by the ECU's environment.

<span id="page-23-1"></span>**5.3.2.1 Summary**

**Detection** • (CanIf\_RxIndication) The CAN Interface is responsible for checking the length when a receive

CANIF\_E\_INVALID\_DATA\_LENGTH error to DET as runtime-error.

See also th[eCOM RX Deadline Monitoring,](#page-25-0) which provide a mechanism to detect and

This error may also affect the CAN Transport or Network Management protocols; in these cases, the error will also be detected by the [CAN Transport Protocol error during](#page-31-0)

25 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

reported to the DET (CANIF\_E\_INVALID\_DATA\_LENGTH)

DLC (see [SWS\_CanIf\_00026])

**Report** SWS\_CanIf\_00168: If the DLC check fails, the CANIF reports

Monitoring mechanism.

**Recovery** [SWS\_CanIf\_00168] No receive indication is executed

react (from SWC) in case of such an error.

Other upper layers are not informed.

[reception](#page-31-0) mechanism or by the Network Management protocol.

indication is triggered. This check occurs only in development mode or in production mode if the module is configured with the DLC check feature and the PDU is configured with a non-null

No receive indication is executed. Error reactions should be based on the COM RX Deadline

SWS\_CanIf\_00006: Invalid values of CanDlc [for the CanIf\_RxIndication API] will be

<span id="page-24-0"></span>**5.3.2.2 Roles of the modules**

**5.3.2.2.1 CAN Interface**

**Reaction** N/A

**Figure 5.6: Information path for the COM reception deadline monitoring**

**Detection** [SWS\_Com\_00292] If configured, AUTOSAR COM will notice the failure because no signals

**Reaction** [SWS\_Com\_00470] [SWS\_Com\_00513] [SWS\_Com\_00500] AUTOSAR COM can replace the

**Recovery** [SWS\_Com\_00470] [SWS\_Com\_00513] [SWS\_Com\_00500] AUTOSAR COM can replace the

26 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

value with a default value or keep the previous value. **Report** [SWS\_Com\_00556] The upper layer (RTE) is notified by Com\_CbkRxTOut

value with a default value or keep the previous value.

were received for a given period of time

<span id="page-25-0"></span>**5.3.3 COM RX Deadline Monitoring**

<span id="page-25-2"></span>**5.3.3.2 Roles of the modules**

<span id="page-25-3"></span>**5.3.3.2.1 AUTOSAR COM**

<span id="page-25-1"></span>**5.3.3.1 Summary**

<span id="page-26-1"></span>**5.3.3.2.2 RTE**

<span id="page-26-0"></span>**5.3.3.2.3 SWC**

**Reaction** N/A

**Report** N/A

**Detection** The RTE is notified by AUTOSAR COM by Rte\_COMCbkRxTOut\_<sn> (or

**Report** The RTE informs the SWC with a DataReceiveErrorEvent.

**Reaction** The SWC can decide to re-send the signals or ignore the error.

**Recovery** The SWC can decide to re-send the signals.

**Recovery** See [AUTOSAR COM](#page-25-3) and [SWC.](#page-26-0)

Rte\_COMCbkRxTOut\_<sg>). (see [AUTOSAR COM](#page-25-3) above)

**Detection** The SWC is notified by the RTE (DataReceiveErrorEvent), the status of the transmission is requested with an Rte\_Feedback API. (see [RTE](#page-26-1) above)

27 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Figure 5.7: Information path for the COM transmission deadline monitoring**

This feature should only be used if the lower layer communication modules pro-

**Detection** [SWS\_Com\_00304] If the transmission deadline monitoring is configured, AUTOSAR COM will

28 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

notice a timeout after the deadline for transmission is elapsed, if the lower layer modules do not

<span id="page-27-0"></span>**5.3.4 COM TX Deadline Monitoring**

vide confirmation for the transmissions.

confirm the transmission.

**Report** [SWS\_Com\_00554] The upper layer (RTE) is notified by Com\_CbkTxTOut

<span id="page-27-2"></span>**5.3.4.2 Roles of the modules**

**5.3.4.2.1 AUTOSAR COM**

**Reaction** N/A

**Recovery** See [SWC.](#page-28-1)

<span id="page-27-1"></span>**5.3.4.1 Summary**

[SWS\_Rte\_03775] Rte\_COMCbkTxTErr\_<sn> (or Rte\_COMCbkTxTOut\_<sn>?)

**Report** The RTE informs the SWC with a DataSendCompletedEvent, and provides the status with an

**Detection** The SWC is notified by the RTE (DataSendCompletedEvent), the status of the transmission is

This use case is a functionality of the Transport Protocol, and is defined in the functional behavior of the CANTP module. It is mentioned here for completeness of

The analysis below only takes into account a timeout error in the CANTP protocol, but the behavior will be the same for other busses or other transport protocol

29 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**5.3.4.2.2 RTE**

<span id="page-28-1"></span>**5.3.4.2.3 SWC**

errors.

**Report** N/A

**Reaction** N/A

**Recovery** See [SWC.](#page-28-1)

**Detection** The RTE is notified by AUTOSAR COM with:

Rte\_Feedback API.

**Recovery** The SWC can decide to re-send the signals.

requested with an Rte\_Feedback API. **Reaction** The SWC can decide to re-send the signals, log or ignore the error.

<span id="page-28-0"></span>**5.3.5 CAN Transport Protocol error during transmission**

the use cases where a CAN frame fails to be transmitted.

**Figure 5.8: Information path for the CAN Transport Protocols errors during transmission**

Note: In the figure above, the DCM represents the CANTP user. Other users of CANTP should react similarly (they will receive the indication of failures, and are responsible for initiating a recovery). Another user could be a SWC, with the communication routed

30 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

to AUTOSAR COM by the PDU Router, or a Complex Driver.

<span id="page-29-0"></span>**5.3.5.1 Summary**

**Detection** The CANTP module implement the CAN Transport Layer protocol, and is responsible to detect

DCM through the PDUR) with the PduR\_CanTpTxConfirmation.

**Detection** The PDUR is informed via the PduR\_CanTpTxConfirmation API. (see [CANTP](#page-30-1) above)

**Detection** [SWS\_Dcm\_00351] The DCM is informed with the Dcm\_TxConfirmation Result parameter (see

Note: Other users of CANTP should provide a similar notification callout and should

31 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

react similarly. This is for example the case of the AUTOSAR COM module.

There is also an internal timeout handler for diagnostic sessions. **Reaction** [SWS\_Dcm\_00351] Transmission resources (transmit buffer) are unlocked. And other error handling features (timeout in the DCM) are cancelled.

Note: these events cannot be used during run-time to build a reaction for this error case because

[SWS\_CanTp\_00205] The error is also reported to the user of the CANTP (for example, the

it does not differentiate different error cases or different communication channels.

**Reaction** [SWS\_CanTp\_00205] If a timeout is detected, the transmission is cancelled. The module is

any timeout during a transmission.

ready to process another transmission request. **Report** [SWS\_CanTp\_00229] Any error is reported to the DET as a runtime error (event

CANTP\_E\_TX\_COM, CANTP\_E\_COM)

**Report** The error is routed to the CANTP user (Dcm\_TxConfirmation)

**Report** The user is informed with the ConfirmationRespPend operation

[PDUR](#page-30-2) above).

<span id="page-30-0"></span>**5.3.5.2 Roles of the modules**

<span id="page-30-1"></span>**5.3.5.2.1 CANTP**

**Recovery** N/A

**Reaction** N/A

**Recovery** N/A

**Recovery** N/A

<span id="page-30-2"></span>**5.3.5.2.2 PDUR**

**5.3.5.2.3 DCM**

<span id="page-31-0"></span>**5.3.6 CAN Transport Protocol error during reception**

**Figure 5.9: Information path for the CAN Transport Protocols errors during reception**

Note: In the figure above, the DCM represent the CANTP user. Other users of CANTP should react similarly (they will receive the indication of failures, and are responsible for initiating a recovery). Another user could be a SWC, with the communication routed

32 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

to AUTOSAR COM by the PDU Router, or a Complex Driver.

<span id="page-31-1"></span>**5.3.6.1 Summary**

**Detection** The CANTP module implement the CAN Transport Layer protocol, and is responsible to detect

differentiate different error cases or different communication channels.

DCM through the PDUR) with the PduR\_CanTpRxIndication.

**Detection** The PDUR is informed via the PduR\_CanTpRxIndication API. (see [CANTP](#page-32-2) above)

There is also an internal timeout handler for diagnostic sessions

Note: Other users of CANTP should provide a similar notification callout and should

This use case is not really an error. It is a functionality of the Network Management, and is defined in the functional behavior of the CANNM module. It is mentioned here

33 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

react similarly. This is for example the case of the AUTOSAR COM module.

for completion of the use cases where a CAN frame fails to be transmitted.

Note: these events cannot be used to build a reaction for this error case because it does not

[SWS\_CanTp\_00205] The error is also reported to the user of the CANTP (for example, the

any timeout during a reception.

**Reaction** [SWS\_CanTp\_00205] If a timeout is detected, the reception is cancelled. **Report** [SWS\_CanTp\_00229] Any error is reported to the DET as a runtime error (event

CANTP\_E\_RX\_COM, CANTP\_E\_COM)

**Report** The error is routed to the CANTP user (Dcm\_RxIndication)

**Detection** The DCM is informed with the Dcm\_RxIndication Result parameter.

**Reaction** Reception resources (receive buffer) are unlocked.

<span id="page-32-1"></span>**5.3.7 CANNM TX Deadline Monitoring**

<span id="page-32-0"></span>**5.3.6.2 Roles of the modules**

<span id="page-32-2"></span>**5.3.6.2.1 CANTP**

**Recovery** N/A

**Reaction** N/A

**Recovery** N/A

**Report** N/A **Recovery** N/A

**5.3.6.2.2 PDUR**

**5.3.6.2.3 DCM**

**Figure 5.10: Information path for the client / server timeout**

**Detection** [SWS\_Rte\_3763] If configured, the RTE is responsible for the detection of timeouts.

34 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Report** [SWS\_Rte\_1107, SWS\_Rte\_1114] The RTE informs the SWC with a

taken into account)

API.

(Note that there are some exception for local inter-ECU communication where timeout are not

AsynchronousServerCallReturnsEvent, and provides the status with an Rte\_Call or Rte\_Result

<span id="page-33-0"></span>**5.3.8 Client / Server timeout**

<span id="page-33-2"></span>**5.3.8.2 Roles of the modules**

**5.3.8.2.1 RTE**

**Reaction** N/A

**Recovery** See [SWC](#page-34-0)

<span id="page-33-1"></span>**5.3.8.1 Summary**

**Detection** The SWC is notified by the RTE (DataSendCompletedEvent), the status of the transmission is

35 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

returned with the Rte\_Call or Rte\_Result API. **Reaction** The SWC can decide to re-send the request, log or ignore the error.

**Recovery** The SWC can decide to re-send the request.

<span id="page-34-0"></span>**5.3.8.2.2 SWC**

**Report** N/A

<span id="page-35-0"></span>**6 NVRAM related errors**

<span id="page-35-2"></span>**6.1.1 Error handling mechanisms**

EEPROM and Flash drivers.

stack are handled by the NVRAM Manager.

**Figure 6.1: NVRAM Error Handling Mechanisms Overview**

On the lower levels of the NVRAM stack, mechanisms are implemented in the drivers to detect hardware access problems. Detection mechanisms are harmonized between

On the upper layers of the NVRAM stack (mainly in the NVRAM manager), mechanisms are implemented to detect data corruption, memory address corruption and loss of redundancy. All the recovery mechanisms for the detected errors in the NVRAM

The error can be reported in polling or interrupt mode. The whole memory stack must

36 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

be configured consistently with the usage done by SWC and BSW users.

<span id="page-35-1"></span>**6.1 Overview**

**DEM error (reporter in bold) Mitigator with**

FLS **FLS**\_E\_WRITE\_FAILED NVM:

FLS **FLS**\_E\_ERASE\_FAILED NVM:

FLS **FLS**\_E\_READ\_FAILED NVM:

FLS **FLS**\_E\_COMPARE\_FAILED None

FLS **FLS**\_E\_UNEXPECTED\_FLASH\_ID None

EEP **EEP**\_E\_WRITE\_FAILED NVM:

EEP **EEP**\_E\_ERASE\_FAILED NVM:

EEP **EEP**\_E\_READ\_FAILED NVM:

EEP **EEP**\_E\_COMPARE\_FAILED None

FEE **NVM**\_E\_INTEGRITY\_FAILED NVM:

EA **NVM**\_E\_INTEGRITY\_FAILED NVM:

5

37 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-36-0"></span>**6.1.2 Error list for NVRAM stack**

**Driver Level Errors**

[Flash write](#page-39-1) [job error](#page-39-1)

[Flash erase](#page-42-0) [job error](#page-42-0)

[Flash read](#page-45-0) [job error](#page-45-0)

[Flash](#page-48-0) [compare](#page-48-0) [job error](#page-48-0)

[External](#page-50-0) [Flash](#page-50-0) [Hardware](#page-50-0) [ID](#page-50-0) [Mismatch](#page-50-0)

[EEPROM](#page-52-0) [write job](#page-52-0) [error](#page-52-0)

[EEPROM](#page-55-0) [erase job](#page-55-0) [error](#page-55-0)

[EEPROM](#page-58-0) [read job](#page-58-0) [error](#page-58-0)

[EEPROM](#page-61-0) [compare](#page-61-0) [job error](#page-61-0)

[FEE](#page-63-1) [consistency](#page-63-1) [check error](#page-63-1)

[EA](#page-66-0) [consistency](#page-66-0) [check error](#page-66-0)

**Error Description Detection**

The flash write job failed due to a hardware error.

The flash erase job failed due to a hardware error.

The flash read job failed due to a hardware error.

The flash compare job failed due to a hardware error.

Expected hardware ID not matched during initialization

The EEPROM write job failed due to a hardware error.

The EEPROM erase job failed due to a hardware error.

The EEPROM read job failed due to a hardware error.

The EEPROM compare job failed due to a hardware error.

The Flash Eeprom Emulation detects a problem of consistency in the block to

**EEPROM Abstraction / Flash Emulation level errors**

The Eeprom Abstraction emulation detects a problem of consistency in the block to

read.

read.

**NVRAM Manager level errors**

of the driver.

**module**

AUTOSAR CP R23-11

**BSW recovery actions**

→ Write Retry

→ Write Retry if write processing involved

→ Read Retry → Read Redundant Block → Read ROM block

→ Write Retry

→ Write Retry if write processing involved

→ Read Retry → Read Redundant Block → Read ROM block

→ Read Redundant Block → Read ROM block

→ Read Redundant Block → Read ROM block

**DEM error (reporter in bold) Mitigator with**

NVM **NVM**\_E\_INTEGRITY\_FAILED NVM:

NVM **NVM**\_E\_VERIFY\_FAILED NVM:

NVM **NVM**\_E\_LOSS\_OF\_REDUNDANCY NVM:

NVM **NVM**\_E\_REQ\_FAILED None

not as intended.

instead.

intended.

overwritten instead.

The values from other cells are obtained

the memory device i.e. stored data is not as

written to. The values of other cells are

4

Static Block ID Check failed. NVM **NVM**\_E\_WRONG\_BLOCK\_ID NVM:

Table 4: NVRAM stack error list

<span id="page-37-0"></span>**6.1.3 Mappings of EH mechanisms to NVRAM hardware failure modes**

FM01 No access The memory device cannot be accessed. FM02 Read corrupt data Data read from the memory is corrupted i.e.

FM03 Read from incorrect address The cells at the intended address are not read.

FM04 Write corrupt data Data written into the memory is corrupted by

FM05 Write to incorrect address The cells at the intended address are not

Table 5: NVRAM hardware failures modes

The tables below show error handling mechanisms relevant for each FM and a qualitative estimation of the efficiency of the mechanisms. The qualitative measure is

38 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

The following NVRAM hardware failure modes have been considered:

**ID Short name Description**

**module**

**Error Description Detection**

The CRC check on the RAM

The NVRAM Block written to NVRAM is immediately read back and compared with the original content in RAM.

Redundant block invalid during reading or writing.

Job failure is confirmed after

recovery failure.

block failed.

[NVM CRC](#page-69-1) [check](#page-69-1)

[NVM write](#page-71-0) [verification](#page-71-0) [error](#page-71-0)

[Static block](#page-73-0) [check error](#page-73-0)

[Loss of](#page-75-0) [redundancy](#page-75-0)

[NVM API](#page-77-0) [request](#page-77-0) [failure](#page-77-0)

AUTOSAR CP R23-11

**BSW recovery actions**

→ Read Redundant Block → Read ROM block

→ Write Retry

→ Read Retry → Read Redundant Block → Read ROM block

→ Recovery of the corrupted NV Block.

Job Failure

Read Retry(1)

Read

Redundant

Block

Detection

CRC Check Static Block

N P N N

N P P N

N N N A

N N N P

Read ROM Data

P P P N N

P P P N N

N N N P P

N N N P P

Write Retry

Write

Redundant

Block

ID Check

Write

Verification

defined by:

ID Failure Mode

FM02 Read corrupt data

FM03 Read from incorrect address

FM04 Write corrupt data

> incorrect address

> > Failure Mode

FM02 Read corrupt data

FM03 Read from incorrect address

FM04 Write corrupt data

> incorrect address

(1) For transient errors

FM05 Write to

FM05 Write to

ID

• A – Full coverage for the considered FM

• N – No coverage for the considered FM

• P – Partial coverage for the considered FM

not as intended.

obtained instead.

overwritten instead.

not as intended.

obtained instead.

overwritten instead.

intended.

intended.

Description

Data read from the memory is corrupted i.e.

Data written into the memory is corrupted by the memory device i.e. stored data is not as

The cells at the intended address are not written to. The values of other cells are

Description

Data read from the memory is corrupted i.e.

Data written into the memory is corrupted by the memory device i.e. stored data is not as

The cells at the intended address are not written to. The values of other cells are

Table 7: Mappings of recovery mechanisms to failure modes

39 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

The cells at the intended address are not read. The values from other cells are

Table 6: Mappings of detection mechanisms to failure modes

FM01 No access The memory device cannot be accessed. P N P P N

The cells at the intended address are not read. The values from other cells are

FM01 No access The memory device cannot be accessed. A N N N

**Figure 6.2: Information path for the Flash write job error (for internal flash)**

Write job error is detected by HW (1). Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (2). Upper layers have to reset some internal states in order to accept new requests. A recovery mechanism is present in the NVM module which permits to retry a write job in case of failure (3). If the recovery also fails (4), the NVRAM manager reports NVM\_E\_REQ\_FAILED error

40 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

to the DEM and sets the job result to NOK (5), see [NVM API request failure.](#page-77-0)

<span id="page-39-0"></span>**6.2 Driver level errors**

<span id="page-39-1"></span>**6.2.1 Flash write job error**

<span id="page-39-2"></span>**6.2.1.1 Summary**

<span id="page-40-0"></span>**6.2.1.2 Roles of the modules**

**Detection** HW dependent

**Recovery** See [NVRAM Manager.](#page-41-0)

**Recovery** See [NVRAM Manager.](#page-41-0)

<span id="page-40-3"></span>**6.2.1.2.3 Flash Eeprom emulation**

**Recovery** See [NVRAM Manager.](#page-41-0)

**Report** Depending on the configuration:

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Detection** Reported by the Flash controller (see [Flash controller](#page-40-1) above).

**Detection** Reported by the Flash Driver (see [Flash driver](#page-40-2) above) **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

[SWS\_Fee\_00035].

**Report** • The error is reported to the DEM with the error code FLS\_E\_WRITE\_FAILED

Fee\_JobErrorNotification [SWS\_Fls\_00263] [FLS168].

**Reaction** • The job is aborted [SWS\_Fls\_00105]

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs [SWS\_Fls\_052]

[SWS\_Fls\_00004] [SWS\_Fls\_00105]. Depending on the Flash Driver configuration:

(job result set to MEMIF\_JOB\_FAILED) [SWS\_Fls\_00105] [SWS\_Fls\_00035] . • The error shall be reported to the Flash EEPROM Emulation by the callback function

• The error shall be polled by the Memory Abstraction Interface with the function Fee\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) [SWS\_Fee\_00091]

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification. [SWS\_Fee\_00056] [SWS\_Fee\_00054]

41 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult

<span id="page-40-1"></span>**6.2.1.2.1 Flash controller**

**Reaction** N/A

<span id="page-40-2"></span>**6.2.1.2.2 Flash driver**

<span id="page-41-1"></span>**6.2.1.2.4 Memory Abstraction Interface**

**Recovery** See [NVRAM Manager.](#page-41-0)

<span id="page-41-0"></span>**6.2.1.2.5 NVRAM Manager**

**Reaction** N/A

is configured in polling mode

[Memory Abstraction Interface](#page-41-1) above).

**Report** Only if the stack is configured in polling mode :

**Detection** Depending on the stack configuration:

[emulation](#page-40-3) above).

exceeded, the request is aborted.

Depending on the configuration

[SWS\_NvM\_00260].

**6.2.1.2.6 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

**Detection** Reported by the Flash Eeprom Emulation (see [Flash Eeprom emulation](#page-40-3) above), only if the stack

result set to MEMIF\_JOB\_FAILED)[MemIf043] [MemIf053].

**Reaction** [SWS\_NvM\_00213] [SWS\_NvM\_00296] Increment write retry counter. If the number of retries is

• The error shall be reported to the user via the configurable callbacks

**Recovery** [SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The NVRAM Manager controls the

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

42 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Report** • If recovery actions abort, the error NVM\_E\_REQ\_FAILED is reported to the DEM [SWS\_NvM\_00213] [SWS\_NvM\_00296].

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

• Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see

• Notification by FEE with the callback function NvM\_JobErrorNotification (see [Flash Eeprom](#page-40-3)

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK) [SWS\_NvM\_00451] [SWS\_NvM\_00213] [SWS\_NvM\_00296] .

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

SingleBlockCallbackFunction or MultiBlockCallbackFunction [SWS\_NvM\_00113]

error recovery mechanism. The recovery mechanism is (if configured) "write retry".

**Figure 6.3: Information path for the flash erase job error (for internal flash)**

Erase job error is detected by HW (1). Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (2). Upper layers have to reset some internal states in order to accept new requests. If the erase driver job is part of a write operation, write retries are initiated by the NVRAM manager (3) as soon as the error is reported to this layer. If the recovery also fails (4), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NOK (5),

43 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-42-0"></span>**6.2.2 Flash erase job error**

see [NVM API request failure.](#page-77-0)

<span id="page-42-1"></span>**6.2.2.1 Summary**

<span id="page-43-0"></span>**6.2.2.2 Roles of the modules**

**Detection** HW dependent.

**Recovery** See [NVRAM Manager.](#page-44-0)

**Recovery** See [NVRAM Manager.](#page-44-0)

<span id="page-43-3"></span>**6.2.2.2.3 Flash Eeprom emulation**

**Recovery** See [NVRAM Manager.](#page-44-0)

**Report** Depending on the configuration:

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Detection** Reported by the Flash controller (see [Flash controller](#page-43-1) above).

**Detection** Reported by the Flash Driver (see [Flash driver](#page-43-2) above) **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

[SWS\_Fee\_00035].

**Report** • The error is reported to the DEM with the error code FLS\_E\_ERASE\_FAILED

Fee\_JobErrorNotification [SWS\_Fls\_00263] [FLS168].

**Reaction** • The job is aborted [SWS\_Fls\_00104].

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs [FLS052].

[SWS\_Fls\_00004] [SWS\_Fls\_00104]. Depending on the Flash Driver configuration:

(job result set to MEMIF\_JOB\_FAILED) [SWS\_Fls\_00104] [SWS\_Fls\_00035]. • The error shall be reported to the Flash EEPROM Emulation by the callback function

• The error shall be polled by the Memory Abstraction Interface with the function Fee\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) [SWS\_Fee\_00091]

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification [SWS\_Fee\_00056] [SWS\_Fee\_00054].

44 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult

<span id="page-43-1"></span>**6.2.2.2.1 Flash controller**

**Reaction** N/A

<span id="page-43-2"></span>**6.2.2.2.2 Flash driver**

<span id="page-44-1"></span>**6.2.2.2.4 Memory Abstraction Interface**

**Report** Depending on the configuration:

**Detection** Depending on the stack configuration:

**Reaction** If write processing involved :

**Recovery** If write processing involved :

**6.2.2.2.6 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

[emulation](#page-43-3) above).

[SWS\_NvM\_00269].

exceeded, the request is aborted.

**Recovery** See [NVRAM Manager.](#page-44-0)

<span id="page-44-0"></span>**6.2.2.2.5 NVRAM Manager**

**Reaction** N/A

is configured in polling mode

[Memory Abstraction Interface](#page-44-1) above).

**Report** • The error NVM\_E\_REQ\_FAILED is reported to the DEM [SWS\_NvM\_00271]

**Detection** Reported by the Flash Eeprom Emulation (see [Flash Eeprom emulation](#page-43-3) above), only if the stack

result set to MEMIF\_JOB\_FAILED) [MemIf043] [MemIf053].

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

• Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see

• Notification by FEE with the callback function NvM\_JobErrorNotification (see [Flash Eeprom](#page-43-3)

[SWS\_NvM\_00213] [SWS\_NvM\_00296] Increment write retry counter. If the number of retries is

[SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The NVRAM Manager controls the

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

• The error can is available by polling the NVRAM Manager with the function

error recovery mechanism. The recovery mechanism is (if configured) "write retry"

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK).

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

45 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Figure 6.4: Information path for the flash read job error (internal flash)**

Read job error is detected by HW (1). Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (2). Upper layers have to reset some internal states in order to accept new requests. Recovery is initiated by the NVRAM manager (3): one or more read attempts shall be made before continuing to read the redundant block or ROM data. If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-75-0). If the recovery also fails (4), the NVRAM manager reports NVM\_E\_REQ\_FAILED error

46 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

to the DEM and sets the job result to NOK (5), see [NVM API request failure.](#page-77-0)

<span id="page-45-0"></span>**6.2.3 Flash read job error**

<span id="page-45-1"></span>**6.2.3.1 Summary**

<span id="page-46-0"></span>**6.2.3.2 Roles of the modules**

**Detection** HW dependent.

**Recovery** See [NVRAM Manager.](#page-47-0)

**Recovery** See [NVRAM Manager.](#page-47-0)

<span id="page-46-3"></span>**6.2.3.2.3 Flash Eeprom emulation**

**Recovery** See [NVRAM Manager.](#page-47-0)

**Report** Depending on the configuration:

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Detection** Reported by the Flash controller (see [Flash controller](#page-46-1) above).

**Detection** Reported by the Flash Driver (see [Flash driver](#page-46-2) above) **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

[SWS\_Fee\_00035].

**Report** • The error is reported to the DEM with the error code FLS\_E\_READ\_FAILED [SWS\_Fls\_00004] [SWS\_Fls\_00106]. Depending on the Flash Driver configuration:

Fee\_JobErrorNotification [SWS\_Fls\_00263] [FLS168].

**Reaction** • The job is aborted [SWS\_Fls\_00106].

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs [FLS052].

(job result set to MEMIF\_JOB\_FAILED) [SWS\_Fls\_00106] [SWS\_Fls\_00035]. • The error shall be reported to the Flash EEPROM Emulation by the callback function

• The error shall be polled by the Memory Abstraction Interface with the function Fee\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) [SWS\_Fee\_00091]

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification [SWS\_Fee\_00056] [SWS\_Fee\_00054].

47 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult

<span id="page-46-1"></span>**6.2.3.2.1 Flash controller**

**Reaction** N/A

<span id="page-46-2"></span>**6.2.3.2.2 Flash driver**

<span id="page-47-1"></span>**6.2.3.2.4 Memory Abstraction Interface**

**Report** Depending on the configuration:

**Detection** Depending on the stack configuration:

[emulation](#page-46-3) above).

**Report** • If a loss of redundancy is detected, the job result is set to

[SWS\_NvM\_00288]). Depending on the configuration :

[SWS\_NvM\_00260]).

[SWS\_NvM\_00388]).

**6.2.3.2.6 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

**Recovery** See [NVRAM Manager.](#page-47-0)

<span id="page-47-0"></span>**6.2.3.2.5 NVRAM Manager**

**Reaction** N/A

**Reaction** N/A

is configured in polling mode

[Memory Abstraction Interface](#page-47-1) above).

**Detection** Reported by the Flash Eeprom Emulation (see [Flash Eeprom emulation](#page-46-3) above), only if the stack

result set to MEMIF\_JOB\_FAILED) [MemIf043] [MemIf053].

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

• Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see

• Notification by FEE with the callback function NvM\_JobErrorNotification (see [Flash Eeprom](#page-46-3)

NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is

• If the recovery mechanisms "read retry" "read redundant block" and "read ROM block" fail, the

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK) (see: [SWS\_NvM\_00451] [SWS\_NvM\_00359] [SWS\_NvM\_00213]).

SingleBlockCallbackFunction or MultiBlockCallbackFunction (see: [SWS\_NvM\_00113]

consist of (if configured) "read retry", "read redundant block" and "read ROM block" (see: [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172] [SWS\_NvM\_00391]

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

reported to the DEM (see: [SWS\_NvM\_00470] [SWS\_NvM\_00546]). • If there is use of ROM data during recovery the job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM (see: [SWS\_NvM\_00470]).

• The error shall be reported to the user via the configurable callbacks

**Recovery** • The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

48 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

error NVM\_E\_REQ\_FAILED is reported to the DEM (see: [SWS\_NvM\_00279]

**Figure 6.5: Information path for the flash compare job error (internal flash)**

Note: Flash compare function is an internal mechanism for the Flash EEPROM

Compare job error is detected by HW (1). Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to the Flash EEPROM Emulation (2) which have to reset some internal states in order to accept new requests.

49 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

Emulation to determine whether erasing / writing is needed or not.

<span id="page-48-0"></span>**6.2.4 Flash compare job error**

<span id="page-48-1"></span>**6.2.4.1 Summary**

<span id="page-49-0"></span>**6.2.4.2 Roles of the modules**

**Detection** HW dependent.

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Report** • The error is reported to the DEM with the error code FLS\_E\_COMPARE\_FAILED (see

Fee\_JobErrorNotification (see [SWS\_Fls\_00263] [FLS168]).

50 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Detection** Reported by the Flash controller (see [Flash controller](#page-49-1) above).

**Detection** Reported by the Flash Driver (see [Flash driver](#page-49-2) above) **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

[SWS\_Fls\_00004] [SWS\_Fls\_00154]). Depending on the Flash Driver configuration:

**Reaction** • The job is aborted (see SWS\_Fls\_00154)

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs (see [FLS052])

• The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) (see[SWS\_Fls\_00154] [SWS\_Fls\_00035]). • The error shall be reported to the Flash EEPROM Emulation by the callback function

<span id="page-49-1"></span>**6.2.4.2.1 Flash controller**

**Reaction** N/A

**Recovery** N/A

<span id="page-49-2"></span>**6.2.4.2.2 Flash driver**

**Recovery** N/A

**Report** N/A **Recovery** N/A

**6.2.4.2.3 Flash Eeprom emulation**

<span id="page-50-0"></span>**6.2.5 External Flash Hardware ID Mismatch**

manager level). There is no recovery action.

**Figure 6.6: Information path for the External Flash Hardware ID Mismatch**

During the initialization of the external flash driver, the FLS module checks if there is a mismatch between the hardware ID of the external flash device and the corresponding published parameter (1). If there is a mismatch, the module stays uninitialized. An error is reported to the DEM and error status can also be forwarded to upper layers via polling (2). No further reaction is described (error not taken into account at the NVRAM

51 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-50-1"></span>**6.2.5.1 Summary**

**Detection** [SWS\_Fls\_00144] During the initialization of the external flash driver, the FLS module shall check

• The FLS module shall not initialize itself (see [SWS\_Fls\_00144]) **Report** • The error is reported to the DEM with the error code FLS\_E\_UNEXPECTED\_FLASH\_ID (see:

**Report** [SWS\_Fee\_00090] The error can be polled by Memory Abstraction Interface with the function Fee\_GetStatus (module status set to Memif\_E\_UNINIT).

52 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

corresponding published parameter.

(see: [SWS\_Fls\_00034])

[SWS\_Fls\_00144] [SWS\_Fls\_00004]).

**Reaction** • Sets the FLS module status to FLS\_E\_UNINIT.

if there is a mismatch between the hardware ID of the external flash device and the

• The error can be polled with the function Fls\_GetStatus (module status set to FLS\_E\_UNINIT)

<span id="page-51-0"></span>**6.2.5.2 Roles of the modules**

**6.2.5.2.1 External Flash driver**

**Recovery** N/A

**Reaction** N/A

**Recovery** N/A

**Reaction** N/A **Report** N/A **Recovery** N/A

**6.2.5.2.2 Flash Eeprom emulation**

**Detection** Reported by the Flash Driver.

**6.2.5.2.3 Memory Abstraction Interface**

**Detection** Reported by the Flash Eeprom emulation.

**Figure 6.7: Information path for the EEPROM write job error (internal EEPROM)**

Write job error is detected by HW (1). EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (2). Upper layers have to reset some internal states in order to accept new requests. A recovery mechanism is present in the NVM module which permits to retry a write job in case of failure (3). If the recovery also fails (4), the NVRAM manager reports NVM\_E\_REQ\_FAILED error

53 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

to the DEM and sets the job result to NOK (5), see [NVM API request failure.](#page-77-0)

<span id="page-52-0"></span>**6.2.6 EEPROM write job error**

<span id="page-52-1"></span>**6.2.6.1 Summary**

<span id="page-53-0"></span>**6.2.6.2 Roles of the modules**

<span id="page-53-1"></span>**6.2.6.2.1 EEPROM controller**

**Detection** HW dependent

**Recovery** See [NVRAM Manager.](#page-54-0)

**Recovery** See [NVRAM Manager.](#page-54-0)

<span id="page-53-3"></span>**6.2.6.2.3 EEPROM Abstraction**

**Report** Depending on the configuration:

**Recovery** See [NVRAM Manager.](#page-54-0)

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-53-1) above).

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-53-2) above).

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error handling.

**Report** • The error is reported to the DEM with the error code EEP\_E\_WRITE\_FAILED. Depending on the EEPROM Driver configuration:

Fee\_JobErrorNotification (see: [SWS\_Eep\_00068]).

result set to MEMIF\_JOB\_FAILED) (see [SWS\_Eep\_00068]).

**Reaction** • The job is aborted (see [SWS\_Eep\_00068]).

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs (see: [SWS\_Eep\_00068]).

• The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job

• The error shall be reported to the EEPROM Abstraction by the callback function

• The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) (see: [SWS\_Ea\_00035])

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification (see: [SWS\_Ea\_00053] [SWS\_Ea\_00095]).

54 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Reaction** N/A

<span id="page-53-2"></span>**6.2.6.2.2 EEPROM driver**

<span id="page-54-1"></span>**6.2.6.2.4 Memory Abstraction Interface**

**Recovery** See [NVRAM Manager.](#page-54-0)

<span id="page-54-0"></span>**6.2.6.2.5 NVRAM Manager**

**Reaction** N/A

configured in polling mode

**Report** Only if the stack is configured in polling mode :

**Detection** Depending on the stack configuration:

[Abstraction](#page-53-3) above.)

Depending on the configuration

[SWS\_NvM\_00260] )

**6.2.6.2.6 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

[Memory Abstraction Interface](#page-54-1) above).

[SWS\_NvM\_00213] [SWS\_NvM\_00296]).

[SWS\_NvM\_00213] [SWS\_NvM\_00296])

**Detection** Reported by the Eeprom Abstraction (see [EEPROM Abstraction](#page-53-3) above), only if the stack is

result set to MEMIF\_JOB\_FAILED) (see: [MemIf043] [MemIf053]).

**Reaction** • Increment write retry counter. If the number of retries is exceeded, the request is aborted (see:

• The error shall be reported to the user via the configurable callbacks

**Recovery** [SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The NVRAM Manager controls the

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

55 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Report** • If the error is confirmed, the error NVM\_E\_REQ\_FAILED is reported to the DEM (see:

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

• Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see

• Notification by EA with the callback function NvM\_JobErrorNotification (see [EEPROM](#page-53-3)

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK) (see: [SWS\_NvM\_00451] [SWS\_NvM\_00213] [SWS\_NvM\_00296]).

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

SingleBlockCallbackFunction or MultiBlockCallbackFunction (see:[SWS\_NvM\_00113]

error recovery mechanism. The recovery mechanism is (if configured) "write retry".

**Figure 6.8: Information path for the EEPROM erase job error (for internal EEPROM)**

Erase job error is detected by HW (1). EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (2). Upper layers have to reset some internal states in order to accept new requests. If the erase driver job is part of a write operation, write retries are initiated by the NVRAM manager (3) as soon as the error is reported to this layer. If the recovery also fails (4), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NOK (5),

56 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-55-0"></span>**6.2.7 EEPROM erase job error**

see [NVM API request failure.](#page-77-0)

<span id="page-55-1"></span>**6.2.7.1 Summary**

<span id="page-56-0"></span>**6.2.7.2 Roles of the modules**

<span id="page-56-1"></span>**6.2.7.2.1 EEPROM controller**

**Detection** HW dependent

**Recovery** See [NVRAM Manager.](#page-57-0)

**Recovery** See [NVRAM Manager.](#page-57-0)

<span id="page-56-3"></span>**6.2.7.2.3 EEPROM Abstraction**

**Report** Depending on the configuration:

**Recovery** See [NVRAM Manager.](#page-57-0)

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-56-1) above).

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-56-2) above).

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error handling.

**Report** • The error is reported to the DEM with the error code EEP\_E\_ERASE\_FAILED. Depending on the EEPROM Driver configuration:

Fee\_JobErrorNotificatio (see: [SWS\_Eep\_00068]).

result set to MEMIF\_JOB\_FAILED) (see: [SWS\_Eep\_00068]).

• The error shall be reported to the EEPROM Abstraction by the callback function

• The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) (see: [SWS\_Ea\_00035]).

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification (see: [SWS\_Ea\_00053] [SWS\_Ea\_00095]).

57 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Reaction** • The job is aborted (see: [SWS\_Eep\_00068])

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs (see: [SWS\_Eep\_00068])

• The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job

**Reaction** N/A

<span id="page-56-2"></span>**6.2.7.2.2 EEPROM driver**

<span id="page-57-1"></span>**6.2.7.2.4 Memory Abstraction Interface**

**Report** Depending on the configuration:

**Detection** Depending on the stack configuration:

**Reaction** If write processing involved :

**Recovery** If write processing involved :

**6.2.7.2.6 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

[Abstraction](#page-56-3) above.)

[Memory Abstraction Interface](#page-57-1) above).

[SWS\_NvM\_00213] [SWS\_NvM\_00296]).

**Report** • The error is reported to the DEM (see: [SWS\_NvM\_00271] [SWS\_NvM\_00269]).

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK).

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

58 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Recovery** See [NVRAM Manager.](#page-57-0)

<span id="page-57-0"></span>**6.2.7.2.5 NVRAM Manager**

**Reaction** N/A

configured in polling mode

**Detection** Reported by the Eeprom Abstraction (see [EEPROM Abstraction](#page-56-3) above), only if the stack is

result set to MEMIF\_JOB\_FAILED) (see: [MemIf043] [MemIf053]).

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

• Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see

• Notification by EA with the callback function NvM\_JobErrorNotification (see [EEPROM](#page-56-3)

• Increment write retry counter. If the number of retries is exceeded, the request is aborted (see:

• The error can be reported by polling to the Memory Abstraction Interface with the function

[SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The NVRAM Manager controls the

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

error recovery mechanism. The recovery mechanism is (if configured) "write retry".

**Figure 6.9: Information path for the EEPROM read job error (for internal EEPROM)**

Read job error is detected by HW (1). EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (2). Upper layers have to reset some internal states in order to accept new requests. Recovery is initiated by the NVRAM manager (3): one or more read attempts shall be made before continuing to read the redundant block or ROM data. If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-75-0). If the recovery also fails (4), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NOK (5), see [NVM](#page-77-0)

59 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-58-0"></span>**6.2.8 EEPROM read job error**

<span id="page-58-1"></span>**6.2.8.1 Summary**

[API request failure.](#page-77-0)

<span id="page-59-0"></span>**6.2.8.2 Roles of the modules**

<span id="page-59-1"></span>**6.2.8.2.1 EEPROM controller**

**Detection** HW dependent

**Recovery** See [NVRAM Manager.](#page-60-0)

**Recovery** See [NVRAM Manager.](#page-60-0)

<span id="page-59-3"></span>**6.2.8.2.3 EEPROM Abstraction**

**Report** Depending on the configuration:

**Recovery** See [NVRAM Manager.](#page-60-0)

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-59-1) above).

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-59-2) above).

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error handling.

**Report** • The error is reported to the DEM with the error code EEP\_E\_READ\_FAILED. Depending on the EEPROM Driver configuration:

Fee\_JobErrorNotification (see: [SWS\_Eep\_00068]).

result set to MEMIF\_JOB\_FAILED) (see: [SWS\_Eep\_00068]).

• The error shall be reported to the EEPROM Abstraction by the callback function

• The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) (See: [SWS\_Ea\_00035]).

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification (see: [SWS\_Ea\_00053] [SWS\_Ea\_00095]).

60 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Reaction** • The job is aborted (see: [SWS\_Eep\_00068]).

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs (see: [SWS\_Eep\_00068]).

• The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job

**Reaction** N/A

<span id="page-59-2"></span>**6.2.8.2.2 EEPROM driver**

**6.2.8.2.4 Memory Abstraction Interface**

**Report** Depending on the configuration:

**Recovery** See [NVRAM Manager.](#page-60-0)

<span id="page-60-0"></span>**6.2.8.2.5 NVRAM Manager**

**Reaction** N/A

**Reaction** N/A

configured in polling mode

**Detection** Reported by the Memory Abstraction Interface.

**Report** • If a loss of redundancy is detected, the job result is set to

[SWS\_NvM\_00288]). Depending on the configuration :

[SWS\_NvM\_00260]).

[SWS\_NvM\_00388]).

**6.2.8.2.6 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

**Detection** Reported by the Eeprom Abstraction (see [EEPROM Abstraction](#page-59-3) above), only if the stack is

result set to MEMIF\_JOB\_FAILED) (see: [MemIf043] [MemIf053]).

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is

the error NVM\_E\_REQ\_FAILED is reported to the DEM (see: [SWS\_NvM\_00279]

• If the recovery mechanisms "read retry" and "read redundant block" and "read ROM block" fail,

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK) (see: [SWS\_NvM\_00451] [SWS\_NvM\_00359] [SWS\_NvM\_00213])

SingleBlockCallbackFunction or MultiBlockCallbackFunction (see: [SWS\_NvM\_00113]

consist of (if configured) "read retry" ; "read redundant block" and "read ROM block" (see: [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172] [SWS\_NvM\_00391]

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

reported to the DEM (see: [SWS\_NvM\_00470] [SWS\_NvM\_00546]). • If there is use of ROM data during recovery the job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM (see: [SWS\_NvM\_00470]).

• The error shall be reported to the user via the configurable callbacks

**Recovery** • The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

61 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Figure 6.10: Information path for the EEPROM compare job error (for internal EEPROM)**

Note: EEPROM compare function is an internal mechanism for the EEPROM Abstrac-

Compare job error is detected by HW (1). EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to the Flash EEPROM Emulation (2) which have to reset some internal states in order to accept new requests.

62 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

tion to determine whether erasing / writing is needed or not.

<span id="page-61-0"></span>**6.2.9 EEPROM compare job error**

<span id="page-61-1"></span>**6.2.9.1 Summary**

<span id="page-62-0"></span>**6.2.9.2 Roles of the modules**

<span id="page-62-1"></span>**6.2.9.2.1 EEPROM controller**

**Detection** HW dependent

**Report** Depending on the Driver configuration or HW implementation, the error can be reported in a

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-62-1) above).

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-62-2) above).

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error handling.

**Report** • The error is reported to the DEM with the error code EEP\_E\_COMPARE\_FAILED. Depending on the EEPROM Driver configuration:

Fee\_JobErrorNotification (see: [SWS\_Eep\_00068])

result set to MEMIF\_JOB\_FAILED) (see: [SWS\_Eep\_00068])

**Reaction** • The job is aborted (see: [SWS\_Eep\_00068]).

register or the controller can report the error to the driver with an interrupt.

• The module state is set to MEMIF\_IDLE, ready to accept new jobs (see: [SWS\_Eep\_00068]).

• The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job

• The error shall be reported to the EEPROM Abstraction by the callback function

• The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) (see: [SWS\_Ea\_00035]).

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification (see: [SWS\_Ea\_00053] [SWS\_Ea\_00095]).

63 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Reaction** N/A

**Recovery** N/A

<span id="page-62-2"></span>**6.2.9.2.2 EEPROM driver**

**Recovery** N/A

**Recovery** N/A

**6.2.9.2.3 EEPROM Abstraction**

**Report** Depending on the configuration:

<span id="page-63-0"></span>**6.3 EEPROM Abstraction / Flash Emulation level errors**

**Figure 6.11: Information path for the Fee consistency check**

The Flash EEPROM Emulation checks the consistency of the read data (1). If a consistency error is detected, error status is forwarded to the NVRAM manager (2). The NVRAM manager reports NVM\_E\_INTEGRITY\_FAILED to the DEM (3). Recovery is also initiated: "read retry", "read redundant block" and "read ROM block", if configured (4).If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-75-0). If the recovery fails (5), the job result

64 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

is set to NVM\_REQ\_INTEGRITY\_FAILED (6).

<span id="page-63-1"></span>**6.3.1 FEE consistency check error**

<span id="page-63-2"></span>**6.3.1.1 Summary**

<span id="page-64-0"></span>**6.3.1.2 Roles of the modules**

**Reaction** N/A

**Reaction** N/A

<span id="page-64-2"></span>**6.3.1.2.1 Flash Eeprom emulation**

**Recovery** See [NVRAM Manager.](#page-64-1)

**Report** Depending on the configuration:

<span id="page-64-3"></span>**6.3.1.2.2 Memory Abstraction Interface**

**Report** Depending on the configuration:

**Recovery** See [NVRAM Manager.](#page-64-1)

<span id="page-64-1"></span>**6.3.1.2.3 NVRAM Manager**

**Reaction** N/A

is configured in polling mode.

**Report** • If a loss of redundancy is detected, the job result is set to

[SWS\_NvM\_00360]).

[SWS\_NvM\_00260]).

**Detection** [SWS\_Fee\_00023] Fee module checks the consistency of the read data.

[SWS\_Fee\_00091] [SWS\_Fee\_00023]).

[SWS\_Fee\_00056] [SWS\_Fee\_00054]).

• The error shall be polled by the Memory Abstraction Interface with the function Fee\_GetJobResult (job result set to MEMIF\_BLOCK\_INCONSISTENT) (see:

**Detection** Reported by the Flash Eeprom emulation (see [Flash Eeprom emulation](#page-64-2) above), only if the stack

result set to MEMIF\_JOB\_FAILED) (see: [MemIf043] [MemIf053]).

**Detection** Reported by the Memory Abstraction Interface (see [Memory Abstraction Interface](#page-64-3) above).

the DEM (see: [SWS\_NvM\_00358] [SWS\_NvM\_00360]).

reported to the DEM (see: [SWS\_NvM\_00470] [SWS\_NvM\_00546]). • If there is use of ROM data during recovery the job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM (see:[SWS\_NvM\_00470]).

If the recovery mechanism fails, depending on the stack configuration :

• The error shall be reported to the user via the configurable callbacks

5

65 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• The error shall be reported to the NVRAM Manager via the Callback function (see:

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is

• If the recovery mechanisms fail, the NVM reports the error NVM\_E\_INTEGRITY\_FAILED to

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_INTEGRITY\_FAILED) (see: [SWS\_NvM\_00451] [SWS\_NvM\_00358]

SingleBlockCallbackFunction or MultiBlockCallbackFunction (see: [SWS\_NvM\_00113]

4

consist of (if configured) "read redundant block" and "read ROM block". (see: [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172] [SWS\_NvM\_00391]

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

**Detection** Reported by the Memory Abstraction Interface (see [Memory Abstraction Interface](#page-64-3) above). **Recovery** • The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

66 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

[SWS\_NvM\_00388]).

**6.3.1.2.4 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

**Figure 6.12: Information path for the EA consistency check error**

The EEPROM Abstraction checks the consistency of the read data (1). If a consistency error is detected, error status is forwarded to the NVRAM manager (2). The NVRAM manager reports NVM\_E\_INTEGRITY\_FAILED to the DEM and recovery is initiated: "read retry", "read redundant block" and "read ROM block", if configured (3). If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-75-0). If the recovery fails (4), the job result is set

67 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-66-0"></span>**6.3.2 EA consistency check error**

to NVM\_REQ\_INTEGRITY\_FAILED (5).

<span id="page-66-1"></span>**6.3.2.1 Summary**

<span id="page-67-0"></span>**6.3.2.2 Roles of the modules**

<span id="page-67-2"></span>**6.3.2.2.1 Eeprom Abstraction**

**Report** Depending on the configuration:

<span id="page-67-3"></span>**6.3.2.2.2 Memory Abstraction Interface**

**Report** Depending on the configuration:

**Recovery** See [NVRAM Manager.](#page-67-1)

<span id="page-67-1"></span>**6.3.2.2.3 NVRAM Manager**

**Reaction** N/A

configured in polling mode.

**Report** • If a loss of redundancy is detected, the job result is set to

[SWS\_NvM\_00260]).

[SWS\_NvM\_00388]).

[SWS\_NvM\_00279] [SWS\_NvM\_00288]).

**Recovery** See [NVRAM Manager.](#page-67-1)

**Reaction** N/A

**Reaction** N/A

**Detection** [SWS\_Ea\_00104] The Eeprom Abstraction module checks the consistency of the read data.

**Detection** Reported by the Eeprom Abstraction (see [Eeprom Abstraction](#page-67-2) above), only if the stack is

**Detection** Reported by the Memory Abstraction Interface (see [Memory Abstraction Interface](#page-67-3) above).

If the recovery mechanisms fail, depending on the configuration :

**Recovery** • The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms

68 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• The error shall be reported to the user via the configurable callbacks

reported to the DEM (see: [SWS\_NvM\_00470] [SWS\_NvM\_00546]) • If there is use of ROM data during recovery the job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM (see: [SWS\_NvM\_00470]).

result set to MEMIF\_JOB\_FAILED) (see: [MemIf043] [MemIf053]).

• The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result set to MEMIF\_JOB\_FAILED) (see: [SWS\_Ea\_00035]).

• The error shall be reported to the NVRAM Manager via the Callback function NvM\_JobErrorNotification. (see: [SWS\_Ea\_00053] [SWS\_Ea\_00095]).

• The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job

NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is

• If the recovery mechanisms fail, the error NVM\_E\_REQ\_FAILED is reported to the DEM (see:

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK) (see: [SWS\_NvM\_00451] [SWS\_NvM\_00359] [SWS\_NvM\_00213]).

SingleBlockCallbackFunction or MultiBlockCallbackFunction ([SWS\_NvM\_00113]

consist of (if configured) "read redundant block" and "read ROM block" (see: [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172] [SWS\_NvM\_00391]

**6.3.2.2.4 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

69 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

<span id="page-69-0"></span>**6.4 NVRAM manager level errors**

to NVM\_REQ\_INTEGRITY\_FAILED (4).

**Figure 6.13: Information path for the NVRAM manager CRC check error**

If the NV block is configured with CRC, the NVRAM Manager checks if there is a CRC mismatch on the RAM block at the end of the reading operation (1). If so, NVM\_E\_INTEGRITY\_FAILED error is reported to the DEM. Recovery is also initiated: "read retry", "read redundant block" and "read ROM block", if configured (2). If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-75-0). If the recovery fails (3), the job result is set

70 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-69-1"></span>**6.4.1 NVM CRC check**

<span id="page-69-2"></span>**6.4.1.1 Summary**

**Detection** [SWS\_NvM\_00292] [SWS\_NvM\_00201] [SWS\_NvM\_00292] A CRC Check is requested at the

reported to the DEM (see: [SWS\_NvM\_00470] [SWS\_NvM\_00546]). • If there is use of ROM data during recovery the job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM (see: [SWS\_NvM\_00470]).

[SWS\_NvM\_00203] [SWS\_NvM\_00204] [SWS\_NvM\_00294]).

[SWS\_NvM\_00451] [SWS\_NvM\_00295] [SWS\_NvM\_00204]). • The error shall be reported to the user via the configurable callbacks

71 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Recovery** [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172] [SWS\_NvM\_00391]

"read redundant block" and "read ROM block".

NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is

• If a CRC mismatch occurs, the NVM reports the error NVM\_E\_INTEGRITY\_FAILED to the DEM and the job result is set to NVM\_REQ\_INTEGRITY\_FAILED. (see: [SWS\_NvM\_00294]

SingleBlockCallbackFunction or MultiBlockCallbackFunction (see: [SWS\_NvM\_00113]

[SWS\_NvM\_00388] [SWS\_NvM\_00526] [SWS\_NvM\_00293] The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms consist of (if configured) "read retry",

• The error shall be polled by the user with the function NvM\_GetErrorStatus (see:

end of the read operation.

**Report** • If a loss of redundancy is detected, the job result is set to

Depending on the configuration :

[SWS\_NvM\_00260]).

<span id="page-70-0"></span>**6.4.1.2 Roles of the modules**

**6.4.1.2.1 NVRAM Manager**

**Reaction** N/A

**Figure 6.14: Information path for the write verification error**

The NVRAM Block written to NV memory is immediately read back and compared with the original content in RAM (1). If the verification fails, NVM\_E\_VERIFY\_FAILED error is reported to the DEM, and recovery is initiated with write retries if configured (2). If the recovery fails (3), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NVM\_REQ\_NOT\_OK (4), see [NVM API request failure.](#page-77-0)

72 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-71-0"></span>**6.4.2 NVM write verification error**

<span id="page-71-1"></span>**6.4.2.1 Summary**

<span id="page-72-0"></span>**6.4.2.2 Roles of the modules**

**Detection** [SWS\_NvM\_00528] [SWS\_NvM\_00530] The NVRAM Block written to NV memory is

**Report** • The error NVM\_E\_VERIFY\_FAILED is reported to the DEM if there is a mismatch (see:

73 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

**Recovery** [SWS\_NvM\_00529] If the write verification fails then write retries are performed.

[SWS\_NvM\_00528]).

[SWS\_NvM\_00213])

immediately read back and compared with the original content in RAM. Note: In case the read

• If recovery actions fail, the job result is set to NVM\_REQ\_NOT\_OK and the NVRAM manager

back fails then the write verification shall fail and no read retries shall be performed.

reports NVM\_E\_REQ\_FAILED to the DEM (see [NVM API request failure\)](#page-77-0) (see:

**6.4.2.2.1 NVRAM Manager**

**Reaction** N/A

**Figure 6.15: Information path for the Static Block check error**

The Static Block ID check mechanism located in the NVRAM manager provides means to detect if the wrong block has been read from the NV memory due to an addressing problem. The NVRAM Manager stores the NV Block Header including the Static Block ID in the NV Block each time the block is written to NV memory. During

If the static block ID check fails then the failure NVM\_E\_WRONG\_BLOCK\_ID is reported to DEM and read recovery is initiated ("read retry", "read redundant block" and "read ROM block" if configured) (1). If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-75-0). If the recovery also fails (3), the NVRAM manager reports NVM\_E\_REQ\_FAILED error

74 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

read operation, the NV header is compared to the requested block ID (1).

<span id="page-73-0"></span>**6.4.3 Static block check error**

<span id="page-73-1"></span>**6.4.3.1 Summary**

to the DEM and sets the job result to NVM\_REQ\_NOT\_OK (4), see [NVM API request](#page-77-0)

**Detection** [SWS\_NvM\_00524] The NVRAM manager checks the block ID stored in the NVRAM Block

**Recovery** [SWS\_NvM\_00525] [SWS\_NvM\_00526] If the static block ID check fails, read recovery is initiated ("read retry", "read redundant block" and "read ROM block").

75 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

reported to the DEM (see: [SWS\_NvM\_00470] [SWS\_NvM\_00546]). • If there is use of ROM data during recovery the job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM (see: [SWS\_NvM\_00470]).

reports NVM\_E\_REQ\_FAILED to the DEM (see [NVM API request failure\)](#page-77-0).

NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is

• The error NVM\_E\_WRONG\_BLOCK\_ID is reported to the DEM (see: [SWS\_NvM\_00525]). • If recovery actions fail, the job result is set to NVM\_REQ\_NOT\_OK and the NVRAM manager

[failure.](#page-77-0)

<span id="page-74-0"></span>**6.4.3.2 Roles of the modules**

header.

**Report** • If a loss of redundancy is detected, the job result is set to

**6.4.3.2.1 NVRAM Manager**

**Reaction** N/A

**Figure 6.16: Information path for the loss of redundancy error**

In case one redundant block is invalid during read or write (1), an attempt is made by the NVRAM manager to immediately recover the NV Block using data from the incorrupt NV Block (2). If the recovery fails (3), the error code NVM\_E\_LOSS\_OF\_REDUNDANCY is reported to the DEM and the NVRAM manager

76 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

sets the job result to NVM\_REQ\_REDUNDANCY\_FAILED (4).

<span id="page-75-0"></span>**6.4.4 Loss of redundancy**

<span id="page-75-1"></span>**6.4.4.1 Summary**

**Detection** [SWS\_NvM\_00531] The NVRAM manager detects a loss of redundancy during a read operation

• The error shall be reported to the user via the configurable callbacks

**Recovery** [SWS\_NvM\_00531] An attempt is made to immediately recover the NV Block using data from the

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

77 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_REDUNDANCY\_FAILED) (see: [SWS\_NvM\_00451] [SWS\_NvM\_00470]).

SingleBlockCallbackFunction or MultiBlockCallbackFunction (see: [SWS\_NvM\_00113]

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

NVM\_E\_LOSS\_OF\_REDUNDANCY is reported to the DEM.

<span id="page-76-0"></span>**6.4.4.2 Roles of the modules**

or a write operation.

**Report** [SWS\_NvM\_00546] In case recovery fails (see below), the error code

Depending on the configuration :

[SWS\_NvM\_00260]).

incorrupt NV Block.

**6.4.4.2.2 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

**6.4.4.2.1 NVRAM Manager**

**Reaction** N/A

**Figure 6.17: Information path for the NVM API request failure**

The NVRAM manager is notified of an error detected by the subsequent layers during the process of a NVM function or by an internal detection mechanism, write verification

Different recovery mechanisms are available at the NVRAM manager level depending on the type of function involved, writing or reading (2). If the available recovery mechanisms fail (3), the NVM manager reports NVM\_E\_REQ\_FAILED error

78 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

static block check, or config ID mismatch (1).

to the DEM and sets the job result to NVM\_REQ\_NOT\_OK (4).

<span id="page-77-0"></span>**6.4.5 NVM API request failure**

<span id="page-77-1"></span>**6.4.5.1 Summary**

<span id="page-78-0"></span>**6.4.5.2 Roles of the modules**

**Detection** [SWS\_NvM\_00275] [SWS\_NvM\_00305] [SWS\_NvM\_00361] [SWS\_NvM\_00302]

**Recovery** [SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] [SWS\_NvM\_00390]

[SWS\_NvM\_00288])). Depending on the configuration :

[SWS\_NvM\_00260]).

**6.4.5.2.2 Application Software Component**

different ways:

See sections

invoked by the NVM.

• 13.3.1.3 Port Interface

[SWS\_NvM\_00296] [SWS\_NvM\_00023] [SWS\_NvM\_00359] [SWS\_NvM\_00213]

NvM\_WriteAll, NvM\_ReadBlock, NvM\_WriteBlock, NvM\_EraseNvBlock)

**Report** • If the recovery mechanisms fail (see below), the error NVM\_E\_REQ\_FAILED is reported to the DEM (see: [SWS\_NvM\_00213] [SWS\_NvM\_00296] [SWS\_NvM\_00279]

• The error shall be reported to the user via the configurable callbacks

For write operation, the recovery mechanism is (if configured) "write retry".

**Detection** If necessary for the design of an error handling strategy, the SWC can be designed in two

79 of 79 Document ID 377: AUTOSAR\_CP\_EXP\_ErrorDescription

[SWS\_NvM\_00271] The NVRAM manager is notified of an error detected by the subsequent layers during the process of a NVM function (NvM\_ReadAll, NvM\_InvalidateNvBlock,

• The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK) (see: [SWS\_NvM\_00451] [SWS\_NvM\_00295] [SWS\_NvM\_00204]).

SingleBlockCallbackFunction or MultiBlockCallbackFunction (see: [SWS\_NvM\_00113]

[SWS\_NvM\_00171] [SWS\_NvM\_00172] [SWS\_NvM\_00391] [SWS\_NvM\_00388] The NVRAM Manager controls the error recovery mechanism. Recovery actions depend on the type of operations in progress: write operation, read operation or other. For read operation, the recovery mechanisms consist of (if configured) "read retry", "read redundant block" and "read rom block".

• it polls the job status with the GetErrorStatus operation on the client port connected to the NVM • it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be

• 13.3.2 Ports and Port Interface for Notifications of Autosar\_CP\_SWS\_NVRAMManager.pdf

**6.4.5.2.1 NVRAM Manager**

**Reaction** N/A