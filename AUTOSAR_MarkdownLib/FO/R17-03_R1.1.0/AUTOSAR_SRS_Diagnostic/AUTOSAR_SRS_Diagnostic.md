<span id="page-0-0"></span>**Document Title** Requirements on Diagnostic

**Document Change History**

• Merge and alignment with AP

• Migration of document to standard

• Parallel processing of OBD and UDS

• Independent fault memory access for

• Clarification of bootloader interaction • Interfaces for DCM communication

("RequestFileTransfer"), (Change) • Added new requirements for runtime errors and transient errors (Change)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

• Rework of document structure

• Support of WWH-OBD (Major

• Support of UDS service \$38

• Aging of events (Change)

requirements

Foundation

services

change)

— AUTOSAR CONFIDENTIAL —

virtual ECUs

via PDU router

• Restructured chapter 4 • Removed reference to HIS

• Additional requirements for ISO14229-1 conformance • Parallel access for DEM

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 004

**Document Status** Final

**Part of Standard Release** 1.1.0

2017-03-31 1.1.0

2016-11-30 1.0.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 73

• New requirement for processing a

management mechanisms in DEM

• Freeze Frame and Extended Data

• Link Requiriement with BSW Feature

• Updating format of requirements

TPS\_StandardizationTemplate

• Clarification of DET functionality • Formal Rework for Requirements

• Clarification of DET functionality

• Document structure reworked and

• Introduce the approach for functional

• Improvement of DEM behavior

• Added requirements for further diagnostic modules (DLT/DET)

• Remove requirement BSW04062

[\[SRS\\_Diag\\_04082\]](#page-26-0) for OBDII

(remove BSW04088)

diagnostics of SW-Cs

• Legal disclaimer revised

• Legal disclaimer revised

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

Document ID 004: AUTOSAR\_SRS\_Diagnostic

• Added requirement

support

extended

— AUTOSAR CONFIDENTIAL —

new request in DEM • New requirement for event

• OBD-specific configuration capabilities in DCM and DEM • Event de-bouncing in DEM

Record handling in DEM • Support of SAE J1939

Document

according to

Tracing

extended

description

2014-03-31 4.1.3

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

2010-09-30 3.1.5

2008-08-13 3.1.1

2007-12-21 3.0.1

2007-01-24 2.1.15

2 of 73

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Legal Disclaimer revised

• Minor formal changes

• Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

2006-11-28 2.1

2006-05-16 2.0

2005-05-31 1.0

3 of 73

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 73

writing from the publisher.

**Table of Contents**

5 of 73

[1 Scope of the Document](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-11-1) 12

[3 Conventions to be used](#page-12-0) 13

[4 Requirements Specification](#page-13-0) 14

[4.1 Common Diagnostic requirements for classic and adaptive platform](#page-13-1) . . 14 [\[SRS\\_Diag\\_04200\] The Diagnostic Management shall support com-](#page-13-2)

[\[SRS\\_Diag\\_04179\] The Diagnostic Management shall provide inter-](#page-13-3)

[\[SRS\\_Diag\\_04178\] The Diagnostic Management shall support opera-](#page-14-0)

[\[SRS\\_Diag\\_04201\] The Diagnostic Management shall support a config-](#page-14-1)

[\[SRS\\_Diag\\_04180\] The Diagnostic Management shall process all UDS](#page-14-2)

[\[SRS\\_Diag\\_04181\] The Diagnostic Management shall provide an](#page-15-0)

[\[SRS\\_Diag\\_04182\] The Diagnostic Management shall provide an in-](#page-15-1)

[\[SRS\\_Diag\\_04183\] The Diagnostic Management shall notify interested](#page-16-0)

[\[SRS\\_Diag\\_04184\] The Diagnostic Management shall notify inter-](#page-16-1)

[\[SRS\\_Diag\\_04185\] The Diagnostic Management shall notify interested](#page-16-2)

[\[SRS\\_Diag\\_04186\] The Diagnostic Management shall notify interested](#page-16-3)

[\[SRS\\_Diag\\_04204\] The Diagnostic Management shall provide the cur-](#page-17-0)

[\[SRS\\_Diag\\_04187\] Diagnostic Management shall provide an interface](#page-17-1)

[\[SRS\\_Diag\\_04202\] The Diagnostic Management shall report DTCs get-](#page-17-2)

[\[SRS\\_Diag\\_04205\] The Diagnostic Management shall support Snap-](#page-18-0)

— AUTOSAR CONFIDENTIAL —

[bined DTCs](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[faces for diagnostic monitors.](#page-13-3) . . . . . . . . . . . . . . . . . . 14

[tion cycles according to ISO 14229-1](#page-14-0) . . . . . . . . . . . . . 15

[uration to assign specific events to a customer specific DTC](#page-14-1) 15

[internally](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[tion/SWCs> for reporting diagnostic test results](#page-15-0) . . . . . . . 16

[changing the state of operation cycles](#page-15-1) . . . . . . . . . . . . . 16

[parties about event status changes via <middleware/RTE>](#page-16-0) . 17

[ware/RTE>](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[parties via <middleware/RTE> about the clearing of an event](#page-16-2) 17

[operation cycle](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[rent status of each warning indicator via <middleware/RTE>](#page-17-0) 18

[to set/reset a latched fail-safe strategy](#page-17-1) . . . . . . . . . . . . . 18

[ting active to the error logging module/system](#page-17-2) . . . . . . . . 19

[shotRecords](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[Services related to diagnostic fault memory of ISO 14229-1](#page-14-2)

[interface via <middleware/RTE> to monitoring <applica-](#page-15-0)

[terface via <middleware/RTE> to <application/SWCs> for](#page-15-1)

[ested parties about event related data changes via <middle-](#page-16-1)

[parties via <middleware/RTE> about the start or restart of an](#page-16-3)

[\[SRS\\_Diag\\_04206\] The Diagnostic Management shall support Ex-](#page-18-1)

[\[SRS\\_Diag\\_04188\] The Diagnostic Management shall provide de-](#page-19-0)

[\[SRS\\_Diag\\_04189\] The Diagnostic Management shall support a fine](#page-19-1)

[\[SRS\\_Diag\\_04190\] Snapshot- and ExtendedDataRecords shall be able](#page-20-0)

[\[SRS\\_Diag\\_04192\] The Diagnostic Management shall provide the ability](#page-20-2)

[\[SRS\\_Diag\\_04193\] The Diagnostic Management shall support compo-](#page-21-0)

[\[SRS\\_Diag\\_04150\] The Diagnostic Management shall support clearing](#page-22-0)

[\[SRS\\_Diag\\_04195\] The Diagnostic Management shall provide a chrono-](#page-22-1)

[\[SRS\\_Diag\\_04211\] The Diagnostic Management shall support the per-](#page-22-2)

[\[SRS\\_Diag\\_04196\] The Diagnostic Management shall implement UDS](#page-23-0)

[\[SRS\\_Diag\\_04203\] The Diagnostic Management shall implement the](#page-23-1)

[\[SRS\\_Diag\\_04197\] The Diagnostic Management shall allow to clear the](#page-23-2)

[\[SRS\\_Diag\\_04198\] The Diagnostic Management shall process all UDS](#page-24-0)

[\[SRS\\_Diag\\_04199\] The Diagnostic Management shall support a config-](#page-24-1)

[\[SRS\\_Diag\\_04208\] The Diagnostic Management shall inform the <ap-](#page-25-0)

[4.2 Diagnostic requirements for the Classic platform](#page-25-1) . . . . . . . . . . . . 26 [4.2.1 Functional Requirements](#page-25-2) . . . . . . . . . . . . . . . . . . . . 26 [\[SRS\\_Diag\\_04010\] The DEM module and DCM module shall en-](#page-25-3)

— AUTOSAR CONFIDENTIAL —

6 of 73

[\[SRS\\_Diag\\_04191\] Control of event handling](#page-20-1) . . . . . . . . . . . . . . . 21

[\[SRS\\_Diag\\_04194\] ClearDTC shall be accessible via <middleware/RTE>](#page-21-1) 22

[tendedDataRecords](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19

[bounce algorithms](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20

[shotRecord and ExtendedDataRecords\)](#page-19-1) . . . . . . . . . . . . 20

[to report DM internal data elements.](#page-20-0) . . . . . . . . . . . . . . 21

[to handle event specific enable and storage conditions](#page-20-2) . . . 21

[nent dependencies](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22

[recorded failure information](#page-22-0) . . . . . . . . . . . . . . . . . . . 23

[event memory](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[sistent storage of DTC status and environmental data](#page-22-2) . . . . 23

[14229-2](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[common checks on all supported UDS Services Requests](#page-23-1) . 24

[user define fault memory](#page-23-2) . . . . . . . . . . . . . . . . . . . . 25

[14229 internally](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25

[or not](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[curity level changes on each tester connection.](#page-25-0) . . . . . . . 26

[sure interaction in order to fulfill ISO 14229-1 and](#page-25-3)

[ISO 15031-5](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . 26

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[logical reporting order of the DTCs located in the configured](#page-22-1)

[Service handling for all diagnostic services defined in ISO](#page-23-0)

[Services related to session and security management of ISO](#page-24-0)

[urable mechanism, where <application/SWCs> can control](#page-24-1) [during runtime, whether a UDS request shall be processed](#page-24-1)

[plication/SWCs> about diagnostic session and diagnostic se-](#page-25-0)

[grained configuration of event related data \(define Snap-](#page-19-1)

[\[SRS\\_Diag\\_04082\] The diagnostic modules DCM and DEM shall](#page-26-0)

[\[SRS\\_Diag\\_04067\] The DCM and DEM shall provide the diagnos-](#page-26-1)

[\[SRS\\_Diag\\_04139\] The DCM and DEM shall support subfunction](#page-26-2)

[\[SRS\\_Diag\\_04141\] The DCM and DEM shall support ISO27145](#page-27-0)

[\[SRS\\_Diag\\_04129\] The DCM and DEM shall provide OBD-specific](#page-27-1)

[\[SRS\\_Diag\\_04097\] Decentralized modular diagnostic configura-](#page-28-1)

[\[SRS\\_Diag\\_04148\] The diagnostic modules shall provide capabili-](#page-29-0)

[4.2.2 Diagnostic Event Manager\(DEM\)](#page-29-1) . . . . . . . . . . . . . . . . 30 [\[SRS\\_Diag\\_04002\] The Diagnostic event \(fault\) management shall](#page-29-2)

[\[SRS\\_Diag\\_04057\] The DEM shall support a classification of](#page-30-0)

[\[SRS\\_Diag\\_04063\] The DEM module shall process a dedicated](#page-30-1)

[\[SRS\\_Diag\\_04149\] Diagnostics shall support clearing of DTCs sta-](#page-31-0)

[\[SRS\\_Diag\\_04140\] Support of aging for UDS status bits "con-](#page-31-2)

[\[SRS\\_Diag\\_04068\] The DEM module shall provide event specific](#page-32-1)

[\[SRS\\_Diag\\_04125\] The behavior of the event debounce counter](#page-33-0)

[\[SRS\\_Diag\\_04124\] The DEM shall be able to store the current de-](#page-33-1)

[\[SRS\\_Diag\\_04118\] The DEM shall optionally support event dis-](#page-33-2)

[\[SRS\\_Diag\\_04070\] The DEM module shall process the order of](#page-34-0)

— AUTOSAR CONFIDENTIAL —

7 of 73

[\[SRS\\_Diag\\_04133\] The DEM module shall support Aging](#page-31-1) . . . . . 32

[\[SRS\\_Diag\\_04136\] Support of configurable "confirmed" threshold](#page-32-0) 33

[\[SRS\\_Diag\\_04163\] Parallel OBD and UDS processing](#page-27-2) . . . . . . . 28 [\[SRS\\_Diag\\_04161\] Diagnostics shall consider ASMIP algorithm](#page-28-0) . 29

[provide standardized interfaces to support OBD ser-](#page-26-0)

[vices as defined in ISO15031-5 and SAE J1979](#page-26-0) . . . 27

[tic status information according to ISO 14229-1](#page-26-1) . . . 27

[0x42 of UDS service 0x19](#page-26-2) . . . . . . . . . . . . . . . 27

[\(WWH-OBD\)](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28

[configuration capabilities](#page-27-1) . . . . . . . . . . . . . . . . 28

[tion of SW-Cs](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . 29

[ties to inform SW-C about diagnostic data changes](#page-29-0) . 30

[be established as Basic SW Module](#page-29-2) . . . . . . . . . 30

[events for series production, OBD and expert usage](#page-30-0) 31

[faults](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[tus,events and failure memory entries](#page-31-0) . . . . . . . . 32

[firmedDTC" and "testFailedSinceLastClear"](#page-31-2) . . . . . 32

[debounce algorithms](#page-32-1) . . . . . . . . . . . . . . . . . . 33

[shall be configurable](#page-33-0) . . . . . . . . . . . . . . . . . . 34

[down cycle](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34

[placement](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . 34

[manner](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[bounce counter value nonvolatile to over a power-](#page-33-1)

[the event occurrences in an appropriate and obvious](#page-34-0)

[event identifier \(EventId\) for each monitoring path to](#page-30-1) [support an autonomous handling of different events/-](#page-30-1)

[\[SRS\\_Diag\\_04071\] The DEM module shall process events accord-](#page-34-1)

[\[SRS\\_Diag\\_04072\] The DEM shall provide additional event infor-](#page-35-0)

[\[SRS\\_Diag\\_04134\] The DEM shall be able to store internal data to](#page-35-1)

[\[SRS\\_Diag\\_04127\] Configurable record numbers and trigger op-](#page-35-2)

[\[SRS\\_Diag\\_04079\] The size of a FreezeFrame shall be reported to](#page-36-0)

[\[SRS\\_Diag\\_04076\] The DEM module shall provide a set of sys-](#page-36-2)

[\[SRS\\_Diag\\_04123\] The DEM module shall support harmonized](#page-37-0)

[\[SRS\\_Diag\\_04109\] The DEM module shall provide an interface to](#page-39-0)

[\[SRS\\_Diag\\_04110\] The DEM module shall support SAE J1939](#page-40-1)

[\[SRS\\_Diag\\_04111\] The DEM module shall support SAE J1939 Ex-](#page-40-2)

[\[SRS\\_Diag\\_04117\] The DEM shall provide a configurable behavior](#page-41-0)

[\[SRS\\_Diag\\_04113\] The DEM module shall support a set of SAE](#page-41-1)

[\[SRS\\_Diag\\_04130\] The DEM shall provide the capability to pro-](#page-42-0)

[\[SRS\\_Diag\\_04154\] Diagnostics shall support suppression of](#page-43-1)

[\[SRS\\_Diag\\_04155\] Notification of SWCs and BSW modules about](#page-43-2)

[\[SRS\\_Diag\\_04160\] Diagnostics shall support ResponseOnEvent](#page-44-1)

— AUTOSAR CONFIDENTIAL —

8 of 73

[\[SRS\\_Diag\\_04131\] Event management mechanisms in DEM](#page-42-1) . . . 44 [\[SRS\\_Diag\\_04137\] Definition of replacement failure in DEM](#page-43-0) . . . . 44

[\[SRS\\_Diag\\_04158\] Support clearing of recorded failure information](#page-44-0) 45

[\[SRS\\_Diag\\_04151\] Diagnostics shall support event status handling](#page-36-1) 37

[\[SRS\\_Diag\\_04091\] Notifications about valid freeze frame data](#page-37-1) . . 38 [\[SRS\\_Diag\\_04092\] Control of event handling](#page-38-0) . . . . . . . . . . . . 39 [\[SRS\\_Diag\\_04093\] Memory Overflow indication](#page-38-1) . . . . . . . . . . 39

[\[SRS\\_Diag\\_04105\] Event memory management](#page-39-1) . . . . . . . . . . 40 [\[SRS\\_Diag\\_04107\] Defensive behavior of the DEM module](#page-39-2) . . . . 40 [\[SRS\\_Diag\\_04126\] Configurable suppression of events](#page-40-0) . . . . . . 41

[ing to their defined importance like priority and/or](#page-34-1)

[mation to report the occurrence of an event by km-](#page-35-0)

[tions for DTCSnapshotRecords and DTCExtended-](#page-35-2)

[tem cycles that may qualify the event in an additional](#page-36-2)

[severity](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35

[stamp, driving cycles or time](#page-35-0) . . . . . . . . . . . . . . 36

[Extended Data Records and Snaphot Records](#page-35-1) . . . 36

[DataRecords](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . 37

[the DCM by the DEM](#page-36-0) . . . . . . . . . . . . . . . . . . 37

[manner](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37

[Driving//WarmUp cycles](#page-37-0) . . . . . . . . . . . . . . . . 38

[retrieve the number of event memory entries](#page-39-0) . . . . 40

[lamp status](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . 41

panded / [FreezeFrame](#page-40-2) . . . . . . . . . . . . . . . . 41

[for the deletion of DTC](#page-41-0) . . . . . . . . . . . . . . . . . 42

[J1939 DM-messages](#page-41-1) . . . . . . . . . . . . . . . . . . 42

[cess a new request](#page-42-0) . . . . . . . . . . . . . . . . . . . 43

[events and DTCs](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44

[updates of event related data](#page-43-2) . . . . . . . . . . . . . 44

[according to ISO 14229-1](#page-44-1) . . . . . . . . . . . . . . . 45

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[\[SRS\\_Diag\\_04164\] DEM shall support independent event memory](#page-44-2)

[\[SRS\\_Diag\\_04165\] DEM shall support the triggering of multiple](#page-45-0)

[\[SRS\\_Diag\\_04021\] The DCM shall support the handling of differ-](#page-48-2)

[\[SRS\\_Diag\\_04032\] Different diagnostic addresses shall be sup-](#page-49-0)

[\[SRS\\_Diag\\_04058\] The DCM module shall be able to access dif-](#page-49-1)

[\[SRS\\_Diag\\_04024\] The DCM module shall be able to access](#page-50-0)

[\[SRS\\_Diag\\_04100\] The DCM shall provide an interface for DLT to](#page-50-2)

[\[SRS\\_Diag\\_04015\] The DCM shall support timing handling accord-](#page-51-0)

[\[SRS\\_Diag\\_04135\] The DCM shall support UDS service \\$38 \(Re-](#page-51-1)

[\[SRS\\_Diag\\_04001\] The DEM and DCM shall support the Diagnos-](#page-52-0)

[\[SRS\\_Diag\\_04005\] The DCM shall manage Security Access level](#page-52-1)

[\[SRS\\_Diag\\_04016\] The DCM shall support "Busy handling" by](#page-53-0)

[\[SRS\\_Diag\\_04119\] The DCM shall handle the execution of diag-](#page-53-1)

[\[SRS\\_Diag\\_04019\] The DCM shall confirm transmitting if complete](#page-54-0)

[\[SRS\\_Diag\\_04020\] DCM shall suppress responses to diagnostic](#page-54-1)

[\[SRS\\_Diag\\_04033\] The DCM shall support the upload/download](#page-54-2)

[\[SRS\\_Diag\\_04115\] The optional parameter DTCSettingControlOp-](#page-55-0)

— AUTOSAR CONFIDENTIAL —

9 of 73

[\[SRS\\_Diag\\_04006\] Session handling is managed by DCM](#page-52-2) . . . . . 53

[\[SRS\\_Diag\\_04098\] Standard bootloader interaction](#page-50-1) . . . . . . . . 51

[4.2.2.1 Dem Interfaces and APIs](#page-45-1) . . . . . . . . . . . . . . . 46 [4.2.2.2 DTC and event-related data](#page-47-0) . . . . . . . . . . . . . . 48 [4.2.3 Diagnostic Communication Manager\(DCM\)](#page-48-0) . . . . . . . . . . 49 [\[SRS\\_Diag\\_04007\] The DCM shall provide a diagnostic service](#page-48-1)

[for multiple diagnostic server instances \(virtual ECUs\)](#page-44-2) 45

[events upon a master event is reported](#page-45-0) . . . . . . . 46

[the DCM](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . 49

[ent diagnostic sessions in parallel](#page-48-2) . . . . . . . . . . . 49

[ported by multiple \(physical\) channels](#page-49-0) . . . . . . . . 50

[ferent event memories provided by the DEM module](#page-49-1) 50

[groups if requested by an external scan tool](#page-50-0) . . . . . 51

[transport log and trace data over a diagnostic service](#page-50-2) 52

[ing to ISO15765-3](#page-51-0) . . . . . . . . . . . . . . . . . . . 52

[questFileTransfer\)](#page-51-1) . . . . . . . . . . . . . . . . . . . 52

[tic Standard OBD \(ISO15031-5\)](#page-52-0) . . . . . . . . . . . . 53

[handling](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . 53

[sending a negative response 0x78](#page-53-0) . . . . . . . . . . 54

[session](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . 54

[to continue processing](#page-54-0) . . . . . . . . . . . . . . . . . 55

[tool requests](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . 55

[tended and manufacturer specific diagnostic session](#page-54-2) 55

[ting shall be limited to GroupOfDTC](#page-55-0) . . . . . . . . . 56

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[nostic services according to the assigned diagnostic](#page-53-1)

[services for reading/writing data in an ECU in an ex-](#page-54-2)

[tionRecord as part of UDS service ControlDTCSet-](#page-55-0)

[and handle specific data elements and data element](#page-50-0)

[handling for the SW-Components which are using](#page-48-1)

[\[SRS\\_Diag\\_04120\] The DCM shall support a predefined Addres-](#page-55-1)

[\[SRS\\_Diag\\_04121\] The DCM shall provide the handling of ser-](#page-56-0)

[\[SRS\\_Diag\\_04086\] Report errors shall contain a dedicated set of](#page-58-3)

[\[SRS\\_Diag\\_04087\] The Default Error Tracer shall provide a devel-](#page-59-0)

[\[SRS\\_Diag\\_04085\] The Default Error Tracer shall provide an inter-](#page-59-2)

[\[SRS\\_Diag\\_04101\] The DET module shall forward its trace events](#page-60-0)

[\[SRS\\_Diag\\_04143\] The Default Error Tracer shall provide an inter-](#page-60-1)

[\[SRS\\_Diag\\_04144\] The Default Error Tracer shall provide an inter-](#page-61-0)

[\[SRS\\_Diag\\_04145\] The Default Error Tracer shall forward received](#page-61-1)

[\[SRS\\_Diag\\_04146\] The Default Error Tracer shall forward received](#page-62-0)

[4.3 Diagnostic requirements for the adaptive platform](#page-62-1) . . . . . . . . . . . . 63 [\[SRS\\_Diag\\_04207\] AUTOSAR shall comply to ISO 14229 \(all parts\)](#page-62-2) . . 63

[\[SRS\\_Diag\\_04212\] AUTOSAR shall comply to ISO 14229-5 \(UDSonIP\)](#page-63-0)

[\[SRS\\_Diag\\_04166\] The Diagnostic Management shall support several](#page-63-1)

[\[SRS\\_Diag\\_04209\] The Diagnostic Management shall support pseudo](#page-63-2)

[\[SRS\\_Diag\\_04210\] The Diagnostic Management shall support fully par-](#page-63-3)

[\[SRS\\_Diag\\_04167\] The Diagnostic Management shall support conver-](#page-64-0)

[\[SRS\\_Diag\\_04168\] The Diagnostic Management shall support adding](#page-64-1)

[\[SRS\\_Diag\\_04169\] The Diagnostic Management shall provide an inter-](#page-65-0)

[\[SRS\\_Diag\\_04170\] The Diagnostic Management shall provide connec-](#page-65-1)

— AUTOSAR CONFIDENTIAL —

10 of 73

[\[SRS\\_Diag\\_04089\] Fan-out of received error reports](#page-59-1) . . . . . . . . 60

[\[SRS\\_Diag\\_04153\] Diagnostics shall support generic connections](#page-56-1) 57 [4.2.3.1 Dcm Interfaces and APIs](#page-56-2) . . . . . . . . . . . . . . . 57 [4.2.4 Function Inhibition Manager \(FIM\)](#page-58-0) . . . . . . . . . . . . . . . 59 [4.2.5 Defaut Error Tracer \(DET\)](#page-58-1) . . . . . . . . . . . . . . . . . . . . 59 [\[SRS\\_Diag\\_04090\] A configurable list of error report receivers shall](#page-58-2)

[sAndLengthFormatIdentifier](#page-55-1) . . . . . . . . . . . . . . 56

[ISO 14229-1](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57

[be provided](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . 59

[information](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . . 59

[opment error report reception service](#page-59-0) . . . . . . . . 60

[face to receive error reports](#page-59-2) . . . . . . . . . . . . . . 61

[to the DLT](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61

[face to receive runtime error reports](#page-60-1) . . . . . . . . . 61

[face to receive transient fault reports](#page-61-0) . . . . . . . . . 62

[runtime error reports to configured integrator code](#page-61-1) . 62

[transient fault reports to configured integrator code](#page-62-0) . 63

[and ISO 13400 \(all parts\)](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64

[tester conversations in parallel with assigned priorities](#page-63-1) . . . . 64

[parallel client interaction according to ISO](#page-63-2) . . . . . . . . . . . 64

[allel client interaction](#page-63-3) . . . . . . . . . . . . . . . . . . . . . . 65

[sation preemption/abortion](#page-64-0) . . . . . . . . . . . . . . . . . . . 65

[of user-defined transport layers](#page-64-1) . . . . . . . . . . . . . . . . . 65

[face for external UDS service processors.](#page-65-0) . . . . . . . . . . . 66

[tion specific meta information to external service processors](#page-65-1) 66

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[vice DynamicallyDefineDataIdentifier according to](#page-56-0)

[\[SRS\\_Diag\\_04171\] The Diagnostic Management shall support syn-](#page-65-2)

[\[SRS\\_Diag\\_04172\] The Diagnostic Management shall inform external](#page-66-0)

[\[SRS\\_Diag\\_04173\] The Diagnostic Management shall support different](#page-66-1)

[\[SRS\\_Diag\\_04174\] The Diagnostic Management shall provide SA and](#page-67-0)

[\[SRS\\_Diag\\_04175\] The Diagnostic Management shall support a dy-](#page-67-1)

[4.4 Configuration](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [\[SRS\\_Diag\\_04059\] The Diagnostic Management shall support the con-](#page-68-1)

[\[SRS\\_Diag\\_04064\] The Diagnostic Management shall support buffers](#page-68-2)

[5 Requirements Tracing](#page-69-0) 70

[6 References](#page-71-0) 72

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

11 of 73

[6.1 Deliverables of AUTOSAR](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.2 Related standards and norms](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . 72 [6.2.1 ITEA-EAST](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.2.2 ISO](#page-71-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

[chronous and asynchronous interaction with external service](#page-65-2)

[signature types, when delegating processing of UDS service](#page-66-1)

[namic configuration process to define external service pro-](#page-67-1)

[of scalable sizes for the storage of the events, status infor-](#page-68-2)

[\[SRS\\_Diag\\_04177\] Custom Diagnostic Services](#page-68-3) . . . . . . . . . . . . . 69

[processors](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[service processors about outcome of the final response.](#page-66-0) . . 67

[to the application](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . 67

[TA to external service processors](#page-67-0) . . . . . . . . . . . . . . . 68

[cessors](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[figuration of timing parameters](#page-68-1) . . . . . . . . . . . . . . . . . 69

[mation and environmental data](#page-68-2) . . . . . . . . . . . . . . . . 69

<span id="page-11-0"></span>**1 Scope of the Document**

be given to related work groups.

considered in this specification

<span id="page-11-1"></span>**2 Acronyms and Abbreviations**

Dem Diagnostic Event Manager

DM Diagnostic Management

DID Diagnostic Identifier

CAN Controller Area Network (communication bus)

**Abbreviation / Acronym: Description:**

this specification

are to be specified

12 of 73

specific to the AUTOSAR classic and Adaptive Platform .

This document specifies system requirements of the Diagnostic Manager. It is meant to be independent of any particular implementation and it contains foundation requirements, common to AUTOSAR classical and adaptive platform, as well as requirements

In the Classic Platform chapter the handling of the legislated OBD and enhanced Diagnostics shall be achieved. As far as possible the set of diagnostic basic software elements should consist of already existing elements of modules of automotive software. Only in case of good reasons valid elements of basic software should be part of the set. If such the definition of these valid elements is not part of this work package. Nevertheless the information about basic software elements additionally required shall

In the Adaptive Platform chapter, some constraints should be notify related to the Adaptive environment : - only support for Ethernet as physical communication infrastructure will be provided, and no other typical bus communication is planned for release 1.0; on these grounds, all classical SRS Diagnostics requirements referring to standards (i.e. J1939) considering other bus protocols (i.e. FlexRay, CAN .. ) were not

- due to insufficient information about the car domains where the AUTOSAR Adaptive Platform will apply, OBD protocol (standardized as ISO 15031) is also not subject of

- Release 1.0 of AUTOSAR Adaptive Platform is planned to be a learning environment for future development as a consequence its interfaces are described with ICC1 (Interface Conformance Class) granularity level, meaning that no internal DM interfaces

DoIP Diagnostic over IP - transport protocol for diagnostic services standardized as ISO 13400

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

DTC Diagnostic Trouble Code

ECU Electronic Control Unit

RTE Runtime Environment

<span id="page-12-0"></span>**3 Conventions to be used**

they are used modifies the force of these words.

specification.

13 of 73

the specification.

In requirements, the following specific semantics are used :

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

IDL Interface Description Language

OBD On-board Diagnostic (standardized as ISO 15031)

SA Source Address (diagnostics address of the tester)

TA Target Address (diagnostic address of the ECU)

vices)

SID Service Identifier (hexa number to uniquely identify UDS ser-

SWC Software Component (could refer either to classical Autosar SW-C or to dynamic SW-C)

UDS Unified Diagnostic Specification standardized as ISO 14229

**Table 2.1: table:acronyms**

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY" and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in which

• SHALL: This word means that the definition is an absolute requirement of the

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

• MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

• SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the

Document ID 004: AUTOSAR\_SRS\_Diagnostic

— AUTOSAR CONFIDENTIAL —

0x22 for Read Data by Identifier service

0x2E for Write to Non-Volatile memory service

full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to inter operate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to inter operate with another implementation, which does not

include the option (except, of course, for the feature the option provides).

<span id="page-13-1"></span>**4.1 Common Diagnostic requirements for classic and adaptive**

<span id="page-13-2"></span>**[SRS\_Diag\_04200] The Diagnostic Management shall support combined DTCs** d

*Description:* The DM shall allow for combining several individual events to a single DTC.

technician in the service workshop.

Improved clustering and judging of events/faults. Several internal hardware faults of an electronic control unit can be mapped onto a single "ECU internal"

failure to reduce the number of Diagnostic Trouble Codes shown to the

<span id="page-13-3"></span>**[SRS\_Diag\_04179] The Diagnostic Management shall provide interfaces for di-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

<span id="page-13-0"></span>**4 Requirements Specification**

different course.

this label.

**platform**

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Use Case:*

14 of 73

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**agnostic monitors.** d

*Type:* Valid

*Rationale:* Advanced fault analysis

The Diagnostic Management shall provide interfaces for diagnostic monitors. A diagnostic event shall be used for that. It is an atomic unit that can be handled

The result of a diagnostic monitor is reported to the Diagnostic Management which triggers the change of status information related to the corresponding

by the DM. The status of a diagnostic event represents the result of a diagnostic monitor. Events shall be identified uniquely by dedicated event

*Rationale:* For each monitoring path the DM needs a uniquely identifiable entity which can

<span id="page-14-0"></span>**[SRS\_Diag\_04178] The Diagnostic Management shall support operation cycles**

*Description:* The DM module shall provide a set of system cycles that may qualify the event

<span id="page-14-1"></span>**[SRS\_Diag\_04201] The Diagnostic Management shall support a configuration to**

*Description:*

*Use Case:*

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**according to ISO 14229-1** d

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Supporting*

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

15 of 73

*Applies to:* CP, AP *Dependencies:* –

identifiers (EventId).

be handled internally.

in an additional manner.

*Material:* ISO 14229-1 v.2013 and ISO 15031-5

**assign specific events to a customer specific DTC** d

*Rationale:* Operation cycles are essential for event status management.

*Use Case:* Starting of an operation cycle triggers many types of system reactions.

*Description:* Assignment of events to customer specific or standardized DTCs.

scan tool enabling external fault analysis.

**related to diagnostic fault memory of ISO 14229-1 internally** d

*Rationale:* Events are used DM internally only. An external scan tool requests a DTC

*Use Case:* Internal monitor results (e.g. driver can be experienced) are observable via a

<span id="page-14-2"></span>**[SRS\_Diag\_04180] The Diagnostic Management shall process all UDS Services**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

number which was assigned to one or multiple events/monitors.

event.

Service implementation of all UDS services, which are related to fault memory (ClearDiagnosticInformation and ReadDTCInformation from 'Stored Data Transmission functional unit'), shall be implemented internally within DM without delegating the processing/part of the processing to external modules. The MirrorMemory is not supported, wherefore the services for MirrorMemory

Since DM is also responsible for management of error memory (Dem in Classic AUTOSAR) error memory/fault memory related UDS services (0x85, 0x14,

The Diagnostic Management shall provide an interface via <middleware/RTE> to monitoring <application/SWCs> for reporting and processing diagnostic results. Monitoring <application/SWCs> report diagnostic results as soon as

Test results reported by monitoring <application/SWCs> are handled DM internally. The interaction between DM and the <application/SWCs> is realized

shall be excluded (0x19 10 and 0x19 11).

0x19) have to be processed internally.

<span id="page-15-0"></span>**[SRS\_Diag\_04181] The Diagnostic Management shall provide an interface via <middleware/RTE> to monitoring <application/SWCs> for reporting diagnostic**

using a dedicated interface via <middleware/RTE>.

*Use Case:* Monitoring <application/SWC> reports test results to DM using the interface.

<span id="page-15-1"></span>**[SRS\_Diag\_04182] The Diagnostic Management shall provide an interface via <middleware/RTE> to <application/SWCs> for changing the state of operation**

*Description:* Operation cycles handled by the DM can be started, stopped or restarted by

*Use Case:* Monitoring <application/SWC> starts an operation cycle. This triggers some

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

<application/SWCs> via <middleware/RTE>.

management according to ISO 14229-1.

status changes for the relevant events.

*Rationale:* Operation cycle state transitions are trigger conditions for event status

*Use Case:* General diagnostic protocol processing.

valid results are available.

*Description:*

*Rationale:*

*Supporting*

**test results** d

*Description:*

*Rationale:*

**cycles** d

16 of 73

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-69-1)*

*Type:* Valid

*Applies to:* CP, AP

*Dependencies:* SRS\_Diag\_04178

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229-1

<span id="page-16-0"></span>**[SRS\_Diag\_04183] The Diagnostic Management shall notify interested parties**

status might be relevant for monitoring or other <application/SWCs>.

*Description:* Event status change report shall be available via <middleware/RTE> for <application/SWCs> subscribing for the notification. *Rationale:* Event specific status information is handled DM internally, the change of the

*Use Case:* The <application/SWC> gets informed about relevant event status change via

<span id="page-16-1"></span>**[SRS\_Diag\_04184] The Diagnostic Management shall notify interested parties**

*Description:* Event related data change report shall be available via <middleware/RTE> for <application/SWCs> subscribing for the notification. *Rationale:* Event specific data is collected by the DM, the change of this data might be relevant for monitoring or other <application/SWCs>.

<span id="page-16-2"></span>**[SRS\_Diag\_04185] The Diagnostic Management shall notify interested parties via**

*Description:* Interested monitoring <application/SWCs> shall be informed about the clearing

<span id="page-16-3"></span>**[SRS\_Diag\_04186] The Diagnostic Management shall notify interested parties via**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Monitor reinitialization can be triggered by the clear notification.

*Use Case:* After the event status is cleared DM informs the relevant monitoring <application/SWC> which can be reinitialized.

**<middleware/RTE> about the start or restart of an operation cycle** d

of event status information and event related data via <middleware/RTE>.

*Use Case:* The <application/SWC> gets informed about relevant data change via

**about event status changes via <middleware/RTE>** d

<middleware/RTE>.

<middleware/RTE>.

**<middleware/RTE> about the clearing of an event** d

**about event related data changes via <middleware/RTE>** d

c*[\(RS\\_Main\\_00060\)](#page-69-1)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-69-1)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-69-1)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-69-1)*

17 of 73

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-69-1)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Description:*

*Rationale:*

*Description:* Interested monitoring <application/SWCs> shall be informed about the start or restart of operation cycles via <middleware/RTE>. *Rationale:* Monitor reinitialization can be triggered by the start of an operation cycle.

*Use Case:* A monitor <application/SWC> gets initialized after DM informs it about the start

<span id="page-17-0"></span>**[SRS\_Diag\_04204] The Diagnostic Management shall provide the current status**

from the assigned events according to ISO 14229-1. The

*Use Case:* Indications of certain malfunctions to the driver (e.g. Malfunction Indicator

<span id="page-17-1"></span>**[SRS\_Diag\_04187] Diagnostic Management shall provide an interface to set/reset**

*Rationale:* Consistent fail-safe reaction independent of external ClearDTC commands.

— AUTOSAR CONFIDENTIAL —

The Diagnostic Management shall derive the current warning indicator status

The warning indicator status is used to activate or deactivate indicators like lamps, text message or a beep. The state is calculated in DM wherefore the

The DM shall provide an interface via <middleware/RTE> to set and reset a DTC specific latched fail-safe strategy. In case the latched fail-safe strategy is set, the WarningIndicatorRequested bit and its associated warning indicator are set, too. This latched fail-safe strategy and the WarningIndicatorRequested bit cannot be reset by ClearDTC command. Only this API or a restart will reset this

Some DTCs required to set a latched fail-safe strategy which keeps active until

Document ID 004: AUTOSAR\_SRS\_Diagnostic

the conditions (e.g. successful test completion) for this latched fail-safe

warningIndicatorRequested bit shall be set according to ISO 14229-1.

information needs to be distribution to the <application/SWCs>.

of a relevant operation cycle.

**of each warning indicator via <middleware/RTE>** d

Lamp (MIL)).

latched fail-safe strategy.

strategy is no longer active.

c*[\(RS\\_Main\\_00060,](#page-69-1) [RS\\_Main\\_00420\)](#page-71-5)*

**a latched fail-safe strategy** d

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Description:*

*Use Case:*

18 of 73

<span id="page-17-2"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**[SRS\_Diag\_04202] The Diagnostic Management shall report DTCs getting active**

To have an overview of all log, trace error messages and to set all of them in the correct context with the error events reported to the DM, it is important to have all this messages and events in one list (context). This makes an analysis of the reported errors more efficient and gives a correct picture of the ongoing

The Diagnostic Management shall support SnapshotRecords according to ISO

Each DTC can optionally have one or many SnapshotDataRecords. The record number shall be configurable. Only a atomic update of the whole record shall be supported. The storage trigger shall be configurable per SnapshotRecord number. The configurable trigger is based on the following DTC status bit

*Description:* The Diagnostic Management shall report DTCs getting active to the error

**to the error logging module/system** d

logging module/system

sequences, which report an error.

DM forwards it to the logging system

The <application/SWC> sets an event status

The logging system inserts the action to the log list

<span id="page-18-0"></span>**[SRS\_Diag\_04205] The Diagnostic Management shall support SnapshotRecords**

transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

<span id="page-18-1"></span>**[SRS\_Diag\_04206] The Diagnostic Management shall support Extended-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The environmental data shall be captured from external applications.

FaultDetectionCounterThreshold\_Reached.

*Use Case:* Improved clustering and judging of events/faults.

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Rationale:*

*Use Case:*

d

c*[\(RS\\_Main\\_00480\)](#page-71-6)*

*Type:* Valid

*Applies to:* CP, AP

14229-1.

*Rationale:* Advanced fault analysis.

*Dependencies:* [\[SRS\\_Diag\\_04189\]](#page-19-1)

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

*Material:* ISO 14229-1

*Description:*

*Supporting*

**DataRecords** d

19 of 73

*Type:* Valid

The Diagnostic Management shall support ExtendedDataRecords according to

Each DTC can optionally have one or many ExtendedDataRecords. The record number shall be configurable. Only a atomic update of the whole record shall be supported. The storage trigger shall be configurable per Extended data number. The configurable trigger is based on the following DTC status bit

transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

<span id="page-19-0"></span>**[SRS\_Diag\_04188] The Diagnostic Management shall provide debounce algo-**

*Rationale:* Advanced fault analysis. Event status processing is refined by DM internal

<span id="page-19-1"></span>**[SRS\_Diag\_04189] The Diagnostic Management shall support a fine grained configuration of event related data (define SnapshotRecord and Extended-**

merged to different DIDs or ExtendedDataRecords.

— AUTOSAR CONFIDENTIAL —

for event classification & status management.

DM shall support per diagnostic event an individual configurable debounce algorithm. The DM shall support counter based debouncing and time based debouncing. The counter based debouncing is accoring to ISO 14229-1 Appendix D. The time based debouncing use a configurable time instead of counter threshold. The time is reloaded and running after the last monitor result/event status is different to the previous. After the time is exceeded the

All <application/SWCs> can report events to the DM. The diagnostic module processes all these events and is able to provide a central debounce behavior

DM shall be able to handle fine grained layout configurations for event related data. Data elements might be collected from different <application/SWCs> and

Document ID 004: AUTOSAR\_SRS\_Diagnostic

FaultDetectionCounterThreshold\_Reached.

*Use Case:* Improved clustering and judging of events/faults.

event has qualified.

debounce possibilities.

*Description:*

*Supporting*

**rithms** d

*Description:*

*Use Case:*

*Supporting*

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**DataRecords)** d

*Description:*

20 of 73

*Type:* Valid

*Rationale:* Advanced fault analysis.

ISO 14229-1.

*Rationale:* Advanced fault analysis.

*Dependencies:* [\[SRS\\_Diag\\_04189\]](#page-19-1)

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

*Material:* ISO 14229-1

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229-1

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

**DM internal data elements.** d

*Type:* Valid

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

21 of 73

*Description:*

*Dependencies:* SRS\_Diag\_04205

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

Counter.

<span id="page-20-1"></span>**[SRS\_Diag\_04191] Control of event handling** d

*Description:*

*Rationale:*

*Use Case:* DM collects SnapshotRecord data from different <application/SWCs> and

<span id="page-20-0"></span>**[SRS\_Diag\_04190] Snapshot- and ExtendedDataRecords shall be able to report**

It shall be possible to assign Diagnostic Management internal data elements like Operation Cycle Counter, Fault Detection Counter (FDC) and Occurrence Counter to Snapshot- and ExtendedDataRecords. While reading the Snapshotor ExtendedDataRecord the current value of the Diagnostic Management

Some data objects that are internally generated by the DM can be retrieved by

merges diagnostic information into one DID.

internal data element shall be reported.

UDS service 0x19 ReadDTCInformation.

clearance, the event must not be cleared.

ECU is in a special operation mode.

**dle event specific enable and storage conditions** d

*Rationale:* If the environmental conditions do not allow the clearance of an event, the application must have the opportunity to prohibit the deletion.

*Use Case:* Some dedicated events must never get cleared from event memory, while the

<span id="page-20-2"></span>**[SRS\_Diag\_04192] The Diagnostic Management shall provide the ability to han-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Use Case:* Reading Operation Cycle Counter, Fault Detection Counter and Occurrence

The DM shall provide locking functionality for dedicated DTCs. If this functionality is configured for an event, it shall be called before clearing this event from the event memory. Unless the functionality does not allow

SRS\_Diag\_04134

The Diagnostic Management shall accept event status reporting if

Depending on environmental data or the current status of an ECU the Diagnostic Management considers a certain number of conditions/checks

under voltage) before the reported events are qualified by the DM.

<span id="page-21-0"></span>**[SRS\_Diag\_04193] The Diagnostic Management shall support component depen-**

*Rationale:* Avoid irrelevant failure storage. Furthermore facilitate correct status calculation

dependencies for deciding upon storing failures.

<span id="page-21-1"></span>**[SRS\_Diag\_04194] ClearDTC shall be accessible via <middleware/RTE>** d

— AUTOSAR CONFIDENTIAL —

of components and system reconfiguration.

component and their dependencies.

via <middleware/RTE>.

- Enable conditions affects the ability of a diagnostic monitor to report events - Storage conditions affects the qualification of the reported event before the event is stored in its configured event memory For specific fault groups (e.g. network faults) it is necessary to evaluate the current status of an ECU (e.g.

The actually monitored components like hardware parts (sensors, actuators) or monitored signals along with their inter-dependencies shall be representable in the diagnostic system. For each component the status information shall be provided for system degradation and the failure storage shall consider the

For large systems it becomes difficult to consider all the dependencies and relations which are relevant for system reconfiguration and determination of failure root causes. This is improved by a hierarchical representation of

The service ClearDTC provided by the Diagnostic Management supports the functionality of clearing the DTCs of a specified memory origin. This service shall be available not only inside the DM, but also for the <application/SWCs>

Document ID 004: AUTOSAR\_SRS\_Diagnostic

(Pending and Confirmed are not set set).

specific ECU conditions.

before the event get qualified.

*Rationale:* Support mechanisms to avoid reams of event memory entries in case of

event-specific enable conditions are currently valid. Otherwise the reporting shall be rejected. In case the event-specific storage condition(s) are not fulfilled, the DTC will fail but not added to or updated in the fault memory

*Description:*

*Use Case:*

**dencies** d

*Description:*

*Use Case:*

*Description:*

22 of 73

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

The UDS job 0x14 ClearDiagnosticInformation supports only the clearing of primary memory. Clearing of user defined memory origins is usually handled by the <application/SWCs>, that is why the ClearDTC service shall be provided

A routine control UDS job activates <application/SWC>, which clears the DTCs

The Diagnostic Management shall support different fault memories : primary, mirror and user defined. It shall be possible to clear the fault memories and to

of a user defined memory using the ClearDTC service in DM via

<span id="page-22-0"></span>**[SRS\_Diag\_04150] The Diagnostic Management shall support clearing recorded**

clear the event status information (ISO14229-1 status byte).

<span id="page-22-1"></span>**[SRS\_Diag\_04195] The Diagnostic Management shall provide a chronological re-**

*Use Case:* When processing 0x19 UDS job, DTCs are returned in the chronological order.

<span id="page-22-2"></span>**[SRS\_Diag\_04211] The Diagnostic Management shall support the persistent**

*Description:* The Diagnostic Management shall support the non-volatile storage for event

— AUTOSAR CONFIDENTIAL —

status and environmental data parameters required by ISO 14229-1.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

occurrences (e.g. represented by a time stamp or odometer value).

*Rationale:* In several situations, it is necessary to clear fault memories.

**porting order of the DTCs located in the configured event memory** d

*Description:* The Diagnostic Management shall be able to handle the order of event

*Rationale:*

*Use Case:*

*Applies to:* CP, AP *Dependencies:* –

**failure information** d

*Description:*

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

23 of 73

*Rationale:* Advanced fault analysis.

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

**storage of DTC status and environmental data** d

*Type:* Valid

*Applies to:* CP, AP

via <middleware/RTE>

<middleware/RTE>.

*Dependencies:* Production line, garage after reparation,... *Use Case:* Supporting the tester/scantool services.

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00060\)](#page-69-1)*

*Rationale:* According to the ISO 14229-1 UDS specification a set of status information and

<span id="page-23-0"></span>**[SRS\_Diag\_04196] The Diagnostic Management shall implement UDS Service**

*Description:* The Diagnostic Management shall implement the protocol handling for all UDS

<span id="page-23-1"></span>**[SRS\_Diag\_04203] The Diagnostic Management shall implement the common**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The following checks shall be implemented by DM on all supported UDS

The Diagnostic Management shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by a SWC as service

*Rationale:* The Diagnostic Management shall be the central service handler for UDS

environmental data shall be stored non-volatile.

*Use Case:* Status information is stored non-volatile over power cycles.

**handling for all diagnostic services defined in ISO 14229-2** d

services defined in ISO 14229-2.

*Use Case:* Interaction with UDS compliant tester on Ethernet.

**checks on all supported UDS Services Requests** d

- Message length

*Use Case:* General diagnostic protocol processing.

SID and sub-function format - Diagnostic session level - Diagnostic security level

services:

processor.

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229

*Supporting*

*Description:*

*Rationale:*

*Supporting*

24 of 73

<span id="page-23-2"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229

*Material:* ISO 14229-1 Appendix D

diagnostics.

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00440\)](#page-71-7)*

*Supporting*

**[SRS\_Diag\_04197] The Diagnostic Management shall allow to clear the user de-**

<span id="page-24-0"></span>**[SRS\_Diag\_04198] The Diagnostic Management shall process all UDS Services**

*Rationale:* Session and security management is an integral part of general UDS service handling and has therefore to be implemented internally.

<span id="page-24-1"></span>**[SRS\_Diag\_04199] The Diagnostic Management shall support a configurable mechanism, where <application/SWCs> can control during runtime, whether a**

The Diagnostic Management shall support to query configured

— AUTOSAR CONFIDENTIAL —

<applications/SWCs>, whether a received UDS service request shall be

Document ID 004: AUTOSAR\_SRS\_Diagnostic

ISO 14229 draft document:

*Rationale:* Provide a standardized way to clear user defined fault memory.

obsolete, which were incompatible to each.

**related to session and security management of ISO 14229 internally** d

is handled internally by DM.

*Use Case:* General diagnostic protocol processing.

processed or rejected.

requests.

The clearance of user defined fault memory shall be possible according to the

"02\_ISO\_14229-1\_Comments-Summary\_2016-09-13.docx" via diagnostic

OEM and TIER1 using the user defined fault memory need to clear the user defined memory. A standardized way make OEM or TIER1 specific solutions

Service implementation of all UDS services, which are related to session and security management (DiagnosticSessionControl, SecurityAccess and TesterPresent from 'Diagnostic and Communication Management functional unit'), shall be implemented internally within DM without delegating the

processing/part of the processing to external modules. This does NOT exclude, that DM does callout to external <application/SWCs> (via <middleware/RTE>) for instance to get/check certain security keys. But the state machine/protocol

**fine fault memory** d

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

c*()*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229-1

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229

*Type:* Valid

*Description:*

25 of 73

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

**UDS request shall be processed or not** d

*Rationale:* Infrastructural/OEM specific supervisor components decide about service

<span id="page-25-0"></span>**[SRS\_Diag\_04208] The Diagnostic Management shall inform the <application/SWCs> about diagnostic session and diagnostic security level changes on**

In case the currently active UDS session or security level change on a tester

implementations. But there exists functionality that needs to react on session

conversation, the Diagnostic Management shall provide a notification mechanism for the <application/SWCs>, to inform the <application/SWCs> about the new session or security level and the affected tester connection.

Session changes happen asynchronously to service processor

<span id="page-25-3"></span>**[SRS\_Diag\_04010] The DEM module and DCM module shall ensure interaction in**

If the DCM shall respond diagnostic services of a tester/scan-tool (e.g. read DTC information), the DCM module shall use interfaces to collect the required data from the DCM module (e.g. setting the DTC status mask, get filtered DTCs and the corresponding event related data) and from SW-Cs (e.g. read current diagnostic values). The DEM module shall provide interfaces to process

Document ID 004: AUTOSAR\_SRS\_Diagnostic

execution on a basis of ECU/vehicle state.

*Use Case:* Control of service access centrally done in one SWC.

*Applies to:* CP, AP *Dependencies:* –

**each tester connection.** d

*Type:* Valid

*Applies to:* CP, AP

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

<span id="page-25-2"></span>**4.2.1 Functional Requirements**

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Description:*

26 of 73

**order to fulfill ISO 14229-1 and ISO 15031-5** d

*Rationale:* ISO 14229-1 v.2013 and ISO 15031-5

OBD-SCAN-Tool

*Description:*

*Rationale:*

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

changes.

*Use Case:* Flexibility for service processor implementations.

<span id="page-25-1"></span>**4.2 Diagnostic requirements for the Classic platform**

the storage of events and event related data.

*Use Case:* Improved fault and event tracking, analysis for services, assembly line,

— AUTOSAR CONFIDENTIAL —

*Supporting*

**J1979** d

*Description:*

*Supporting*

*Description:*

*Supporting*

**service 0x19** d

*Description:*

27 of 73

*Type:* Valid

<span id="page-26-0"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Rationale:* – *Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* ISO 14229-1 v.2013 and ISO 15031-5

specific data.

<span id="page-26-1"></span>c*[\(RS\\_Main\\_00420,](#page-71-5) [RS\\_Main\\_00260\)](#page-70-0)*

**mation according to ISO 14229-1** d

D5 *Rationale:* Advanced fault analysis

*Material:* ISO 14229-1 v.2013

c*[\(RS\\_Main\\_00420,](#page-71-5) [RS\\_Main\\_00260\)](#page-70-0)*

*Rationale:* Support of WWH-OBD

*Use Case:* Improved fault and event tracking and analysis

severity mask record.

*Use Case:* Improved fault and event tracking and analysis

**[SRS\_Diag\_04082] The diagnostic modules DCM and DEM shall provide standardized interfaces to support OBD services as defined in ISO15031-5 and SAE**

**[SRS\_Diag\_04067] The DCM and DEM shall provide the diagnostic status infor-**

<span id="page-26-2"></span>**[SRS\_Diag\_04139] The DCM and DEM shall support subfunction 0x42 of UDS**

— AUTOSAR CONFIDENTIAL —

The DCM and the DEM provide interface to support OBD services 01to0A to access Parameter Identifiers (PIDs), diagnostic test results and further OBDII

The DCM and DEM shall provide the diagnostic status information according to the DTCStatusMask, ISO 14229-1 v.2013 (refer to DTC status mask), Annex

DCM and DEM shall support subfunction 0x42 of UDS service 0x19 to retrieve WWH-OBD-specific DTCs matching the requested DTC status mask and

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Supporting*

28 of 73

*Supporting*

**capabilities** d

*Description:*

*Material:* Support of WWH-OBD

comply to.

*Rationale:* ISO 14229-1, -2, -5 and ISO 27145-2,-3

*Material:* ISO 14229-1, -2, -5 and ISO 27145-2,-3

ECU)

Secondary ECU)

level (via bus communication).

<span id="page-27-2"></span>**[SRS\_Diag\_04163] Parallel OBD and UDS processing** d

*Rationale:* UseCase-specific module configuration. *Use Case:* Optimization of RAM/ROM consumption.

*Use Case:* Fulfillment of legislative requirements, homologation

<span id="page-27-0"></span>**[SRS\_Diag\_04141] The DCM and DEM shall support ISO27145 (WWH-OBD)** d

*Description:* EURO VI has diagnostic requirements defined in ISO27145 vehicles must

<span id="page-27-1"></span>**[SRS\_Diag\_04129] The DCM and DEM shall provide OBD-specific configuration**

• OBD- ECU kind 3: ECU acts as non-OBD ECU

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The DCM and DEM shall provide the following configuration capabilities:

• OBD- ECU kind 2: ECU acts as OBD Slave ECU (Dependent /

The DCM and the DEM shall both provide corresponding configuration parameters to switch on/switch off module-specific OBD functionality. Depending on the configured use case, the associated DCM and DEM port interfaces shall be provided to connect different OBD-ECU kinds on application

• OBD- ECU kind 1: ECU acts as OBD Master ECU (Master or Primary

*Supporting*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-28-1"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Rationale:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Rationale:*

29 of 73

*Description:* Diagnostics shall support the parallel processing of OBD and UDS protocols.

*Use Case:* Parallel reception of diagnostic requests from multiple testers.

<span id="page-28-0"></span>**[SRS\_Diag\_04161] Diagnostics shall consider ASMIP algorithm** d

section 1968.2.

event related data).

port connection in the DCM (DSP).

*Rationale:* Supporting OBD use cases. *Use Case:* Dynamical threshold modification.

Vehicles can be equipped with On-board testers which send diagnostic requests at any arbitrary point in time. Legislative OBD requests need to be processed independently from a UDS requests from On-board testers.

Diagnostics shall consider the ASMIP algorithm (Alternative Statistical MIL Illumination Protocol) according to the Californian Code of Regulation 13 CCR

Each SW-C provides additional diagnostic configuration information for other SW-Cs and for diagnostic modules. The DCM and the DEM module shall be able to generate ports to be connected between these modules in order to allow for diagnostic data to be accessible through the DCM (if requested by an external scan tool) and the DEM (for triggering event entries and collecting

Because of decentralized configuration and interface requirements each SW-C shall provide and implement diagnostic interfaces to allow code generation and

Document ID 004: AUTOSAR\_SRS\_Diagnostic

**[SRS\_Diag\_04097] Decentralized modular diagnostic configuration of SW-Cs** d

— AUTOSAR CONFIDENTIAL —

• As of today functions and associated diagnostics are developed by several parties. Thus for each function and its diagnostic monitors (e.g. torque management in an engine controller)the diagnostic capabilities are defined separately and will not necessarily be coordinated during

• System integration and combination of diagnostics for accessibility through DCM and DEM requires that the individual functions and diagnostic features are connected to be compiled as a complete diagnostic system (which is in case of OBD2 certification relevant).

1. develop decentralized modular software and its diagnostics without

2. Combine modules and extract module-specific diagnostic data.

permanent interaction with other SW-Cs developers.

3. link diagnostic data from SW-Cs to DCM and DEM.

**[SRS\_Diag\_04148] The diagnostic modules shall provide capabilities to inform**

*Use Case:* SWC needs to be informed about a status change of a DTC to be able to react

<span id="page-29-2"></span>**[SRS\_Diag\_04002] The Diagnostic event (fault) management shall be established**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The diagnostic modules shall provide capabilities to inform SW-C about diagnostic data changes. The capabilities shall cover the provision of corresponding interfaces and configuration options for data elements and

*Use Case:*

*Applies to:* CP *Dependencies:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**as Basic SW Module** d

*Material:* ISO 14229-1 v.2013

<span id="page-29-0"></span>c*[\(RS\\_Main\\_00420,](#page-71-5) [RS\\_Main\\_00260\)](#page-70-0)*

**SW-C about diagnostic data changes** d

<span id="page-29-1"></span>**4.2.2 Diagnostic Event Manager(DEM)**

associated triggers.

on this DTC status.

*Rationale:* SWC requires information from BSW module(s).

*Supporting*

*Description:*

*Supporting*

30 of 73

Use-case example:

development.

Use-case summary:

The Diagnostic event (error) management shall be a Basic SW Module

*Use Case:* Improved fault and event tracking and analysis for Service, assembly line,

<span id="page-30-0"></span>**[SRS\_Diag\_04057] The DEM shall support a classification of events for series**

stored in the primary event memory.

*Use Case:* Distinction between service station relevant and after sales relevant events.

<span id="page-30-1"></span>**[SRS\_Diag\_04063] The DEM module shall process a dedicated event identifier (EventId) for each monitoring path to support an autonomous handling of differ-**

The DEM shall support a classification of events for the following types of

sale department are stored in the secondary error memory.

Errors that occur during the development process shall be stored in the DET. Therefore, a special DET API shall be used which is not provided by the DEM.

For the internal administration the DEM needs a unique identification of each monitoring path. This identification shall be handled via an Event ID value

Document ID 004: AUTOSAR\_SRS\_Diagnostic

• Events that are defined for error analysis in the service station shall be

• Events that are defined for detailed error analysis by experts in the after

scope for Mode Management.

OBD-SCAN-Tool

described in the Diagnostic WP. Diagnostic event (error) management is out of

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**ent events/faults** d

*Description:*

31 of 73

*Type:* Valid

*Applies to:* CP *Dependencies:* –

(Integer).

*Rationale:* Introduce unique event indentifiers (EventIds) in DEM.

*Use Case:* Unique fault identification which can be used for enhanced debugging.

— AUTOSAR CONFIDENTIAL —

*Rationale:* SW Architecture

**production, OBD and expert usage** d

events:

*Rationale:* After sales analysis

*Description:*

*Supporting*

*Description:*

*Supporting*

<span id="page-31-0"></span>**[SRS\_Diag\_04149] Diagnostics shall support clearing of DTCs status,events and**

*Description:* Diagnostics shall support clearing of DTCs status, events and failure memory

*Description:* The DEM module shall support Aging to remove event memory entries from the

<span id="page-31-2"></span>**[SRS\_Diag\_04140] Support of aging for UDS status bits "confirmedDTC" and**

— AUTOSAR CONFIDENTIAL —

*Rationale:* Remove information from fault memory that is not relevant for a repair action. *Use Case:* Network timeout fault that has been detected, but is not in active state any

event memory which have not failed for a specific number of operating cycles.

The DEM module shall provide the capability to age both the confirmedDTC bit and the testFailedSinceLastClear bit after a configurable number of aging cycles has been reached. The value at which each bit is aged may be different

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**failure memory entries** d

entries.

more.

between the two.

*Rationale:* OEM and legal entity requirements. *Use Case:* Supporting the tester/scantool services.

<span id="page-31-1"></span>**[SRS\_Diag\_04133] The DEM module shall support Aging** d

*Type:* Draft

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**"testFailedSinceLastClear"** d

*Type:* Valid

*Rationale:* – *Use Case:* – *Applies to:* CP *Dependencies:* –

*Supporting*

*Description:*

32 of 73

*Supporting*

*Supporting*

*Use Case:*

*Supporting*

**rithms** d

*Description:*

*Use Case:*

33 of 73

*Applies to:* CP

*Material:* –

<span id="page-32-0"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-32-1"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

**[SRS\_Diag\_04136] Support of configurable "confirmed" threshold** d

*Rationale:* Flexible usage of local legislated requirements.

requirements.

(Driving Cycles).

(Driving Cycles).

*Description:* The DEM shall support a postbuild configurable "confirmed" threshold.

**[SRS\_Diag\_04068] The DEM module shall provide event specific debounce algo-**

following types of debounce mechanisms:

• handling of external debouncing.

• counter based; • time based;

point. *Rationale:* Advanced fault analysis

In different markets (US/EURO), the DEM needs to support different legislated

For the US market the MIL and the ConfirmedDTC is activated after 2 DCY

For the EUR market the MIL and the ConfirmedDTC is activated after 3 DCY

The DEM module shall support event specific debounce counters to improve signal quality internally. The configuration of the DEM module shall support the

The DEM module shall provide the ability to configure the jump behavior including jump up and jump down threshold value of the debounce counter in case of pre-passed or pre-failed event reporting. If failure detection jitters (e.g. sporadically reported pre-passed events), failure detection must not be delayed

or prevented. For example, a monitoring configuration does NOT use jumpdown to avoid losing an event reporting a pre-failed status.

The provision of jumping behavior of the debounce counter shall ensure the failure detection time because debouncing always starts from a defined starting

All SW-Cs and BSW modules can report events to the DEM module. The diagnostic module processes all these events and is able to provide a central

Document ID 004: AUTOSAR\_SRS\_Diagnostic

de-bounce behavior for event classification and status management.

— AUTOSAR CONFIDENTIAL —

*Dependencies:* –

*Material:* –

*Type:* Valid

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

<span id="page-33-0"></span>**[SRS\_Diag\_04125] The behavior of the event debounce counter shall be config-**

<span id="page-33-1"></span>**[SRS\_Diag\_04124] The DEM shall be able to store the current debounce counter**

*Description:* The DEM shall be able to store the current debounce counter value non-volatile

<span id="page-33-2"></span>**[SRS\_Diag\_04118] The DEM shall optionally support event displacement** d

— AUTOSAR CONFIDENTIAL —

ControlDTCSetting is set to "disabled".

informed to restart the event detection.

informed to restart the event detection.

*Rationale:* Flexible usage of DEM internal debouncing

**value nonvolatile to over a powerdown cycle** d

to over a power-down cycle.

during a single power up.

*Rationale:* Support of DTC de-bouncing within several power cycles.

It shall be configurable if the debounce counter shall be frozen or reset, when at

In case of switching the enable conditions to "fulfilled" the monitor needs to be

In case of switching ControlDTCSetting to "re-enabled" the monitor needs to be

While the typical DTC operation cycle for a DTC is to start at power up and end at power down, there are different situations, when a particular DTC must define its operation cycle to span multiple ECU power up/down cycles. In this case, the FDC would need to be stored in NVM as it may never make it to 127

Document ID 004: AUTOSAR\_SRS\_Diagnostic

least one enable condition for the event is set to "not fulfilled" or when

*Supporting*

**urable** d

*Description:*

*Supporting*

*Use Case:*

*Supporting*

34 of 73

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00420\)](#page-71-5)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

The DEM shall optionally support event displacement. The following sequence

of different displacement criteria shall be possible:

<span id="page-34-0"></span>**[SRS\_Diag\_04070] The DEM module shall process the order of the event occur-**

(storage of events shall be connected to age or timestamp) .

Reoccurrence of healed events are handled as valid events.

<span id="page-34-1"></span>**[SRS\_Diag\_04071] The DEM module shall process events according to their de-**

— AUTOSAR CONFIDENTIAL —

• Healed events can be overwritten;

The events shall be sorted or assigned to a specific priority (e.g. Severity Mask

• Privileged storing in case of Event Buffer filled up with less privileged

Document ID 004: AUTOSAR\_SRS\_Diagnostic

- ISO14229-1 v.2013,Annex D3) representing their importance like:

Reoccurrence of events takes over the old position of the event..

The occurrence order shall be recognizable by e.g. time stamps or age.

2. Active/passive status (optional);

1. Priority;

**rences in an appropriate and obvious manner** d

*Use Case:* Improved clustering and judging of events.

**fined importance like priority and/or severity** d

events.

*Rationale:* Advanced fault analysis

*Material:* ISO14229-1 v.2013

*Rationale:* ISO14229-1 v.2013

3. Occurrence.

*Rationale:* Limited hardware (memory resources) in ECU.

*Use Case:* Error memory is full and Valid event is reported to DEM.

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

35 of 73

*Use Case:* Improved clustering and judging of events.

**[SRS\_Diag\_04072] The DEM shall provide additional event information to report**

Fault duration e.g. by km-stamp, driving cycles or time:

**[SRS\_Diag\_04134] The DEM shall be able to store internal data to Extended Data**

Counter can be assigned to environmental data records. *Rationale:* Some data objects that are internally generated by the DEM can be retrieved

*Use Case:* Reading Operation Cycle Counter, Fault Detection Counter and Occurrence

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The DEM shall provide the capability to store internal data to Extended Data Records and Snapshot Records. This means that DEM internal data elements like Operation Cycle Counter, Fault Detection Counter (FDC) and Occurrence

**the occurrence of an event by km-stamp, driving cycles or time** d

• Between failed and passed;

• Since failed; • Since last clear.

*Use Case:* Improved clustering and judging of events/faults

*Applies to:* CP *Dependencies:* –

<span id="page-35-0"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

<span id="page-35-1"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-35-2"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Material:* ISO14229-1 v.2013

*Rationale:* Advanced fault analysis

*Material:* ISO14229-1 v.2013

**Records and Snaphot Records** d

by service \$19.

Counter

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

36 of 73

**[SRS\_Diag\_04127] Configurable record numbers and trigger options for DTC-**

trigger options for the storage of DTCSnapshotRecords and

*Use Case:* Flexible handling of DTCSnapshotRecords and DTCExtendedDataRecords

<span id="page-36-0"></span>**[SRS\_Diag\_04079] The size of a FreezeFrame shall be reported to the DCM by**

*Use Case:* An external testing tool connected to the vehicle requests currently stored error

codes and the corresponding environmental data.

<span id="page-36-1"></span>**[SRS\_Diag\_04151] Diagnostics shall support event status handling** d

*Use Case:* Evaluation of monitor results and deriving corresponding actions from them

<span id="page-36-2"></span>**[SRS\_Diag\_04076] The DEM module shall provide a set of system cycles that**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

If the DEM module is requested to support freeze frames, the DEM module shall be able to determine the size of a FreezeFrame and to provide this

The DEM module shall provide the capability to configure record numbers and

**SnapshotRecords and DTCExtendedDataRecords** d

DTCExtendedDataRecords.

information via API call.

*Description:* Diagnostics shall support event status handling. *Rationale:* Support OEM specific event status handling

**may qualify the event in an additional manner** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Supporting*

37 of 73

*Rationale:* Advanced fault analysis

*Description:*

*Supporting*

**the DEM** d

*Description:*

*Supporting*

The cycles are used for event qualification, event aging or warning indicator

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

handling.Typical cycles are:

*Rationale:* Event status management, ISO14229-1 v.2013 *Use Case:* Improved clustering and judging of events/faults

*Use Case:* Qualification of OBD-relevant DTCs

• engine warm up cycle • ignition on off cycle

• power up power down cycle • operation active passive cycle • in or out of voltage range cycle

<span id="page-37-0"></span>**[SRS\_Diag\_04123] The DEM module shall support harmonized Driving//WarmUp**

*Rationale:* OBD certification requires vehicle consistent calculations based on a

<span id="page-37-1"></span>**[SRS\_Diag\_04091] Notifications about valid freeze frame data** d

into the event memory.

The DEM module shall support harmonized Driving-/WarmUp cycles.

The calculation of Driving-/WarmUp cycles is based on legal requirements.

harmonized Driving-/WarmUp cycle in the centralized OBD Master ECU.

The DEM shall be enabled to notify other SW-C (or BSW modules) about valid freeze frame data (e.g. time stamp). If this functionality is configured for an event, it shall be executed on each entry of a valid freeze frame of this event

Document ID 004: AUTOSAR\_SRS\_Diagnostic

— AUTOSAR CONFIDENTIAL —

• driving cycle

*Description:*

*Supporting*

**cycles** d

*Description:*

*Supporting*

*Description:*

38 of 73

In the current version of the DEM SWS, there is no possibility to provide freeze frame data (like time stamp) to another SW-C / BSW module beside the DCM. Additionally this functionality provides a simple way for supporting this data to other components (at every time, where valid data are available), so that no

The DEM shall provide locking functionality for dedicated events. If this functionality is configured for an event, it shall be called before clearing this event from the event memory. Unless the functionality does not allow

ECU is in a special operation mode (e.g. assembly, transport, or flashmode).

For each Event Memory it shall be indicated if the related event memory (e.g. primary, secondary, mirror) is full and the next event occurs to be stored in this

• Triggering further internal behavior of the DEM module (e.g

• Linking this information to a dedicated Extended Data Record

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* The information that an event memory overflow occurred is very important for

— AUTOSAR CONFIDENTIAL —

displacement strategies)

• Vendor specific UDS-Service

*Rationale:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Use Case:*

39 of 73

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-38-0"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

<span id="page-38-1"></span>c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

**[SRS\_Diag\_04093] Memory Overflow indication** d

event memory.

fault analysis.

cyclic polling is needed.

**[SRS\_Diag\_04092] Control of event handling** d

*Use Case:* The information provided by this functionality is needed by modules like a

special 'Diagnostic active response handler'.

clearance, the event must not be cleared.

*Rationale:* If the environmental conditions do not allow the clearance of an event, the application must have the opportunity to prohibit the deletion. *Use Case:* Some dedicated events must never get cleared from event memory, while the

<span id="page-39-0"></span>**[SRS\_Diag\_04109] The DEM module shall provide an interface to retrieve the**

*Rationale:* The interface is required from application, to check if event memory entries

know how many event memory entries exist in the DEM.

exist that influence the ECU behavior.

The DEM module shall provide an interface to retrieve the number of event memory entries currently stored in Primary, Secondary and Mirror Memory to the application. Additionally, the corresponding Client Server Interface shall be

There is an application message where a status bit must be set as soon as events are stored in the event memory. Therefore, the application needs to

The DEM module shall be able to handle valid events, update existing event

The processing is rigger externally (e.g. by the reported event status) or

memory entries or replace events in case of a full event memory.

depends on internal information (e.g. value of debounce counter

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

40 of 73

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00420\)](#page-71-5)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-71-5)*

*Type:* Valid

*Material:* ISO 14229-1 v.2013

**number of event memory entries** d

provided.

<span id="page-39-1"></span>**[SRS\_Diag\_04105] Event memory management** d

*Rationale:* Support of fault storage and analysis *Use Case:* Support of fault storage and analysis

\timer,occurrence counter, ...)

<span id="page-39-2"></span>**[SRS\_Diag\_04107] Defensive behavior of the DEM module** d

*Description:* For safety-related applications, the Diagnostics Event Manager shall ensure

— AUTOSAR CONFIDENTIAL —

data integrity of errors information stored in non-volatile memory.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Protection of error events memory is needed for safety-related

Use the optional CRC and redundancy capabilities provided by the NVRAM Manager for Diagnostics Event Manager NVRAM Blocks. Only blocks assigned to error events of high severity can be protected. These blocks can be stored in non-volatile memory when the error event is confirmed (before shutdown of the

The DEM shall provide a postbuild/loadable boolean configuration option per event. If the DemEventParameterSuppressed is set to true the event behaves

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

the same as if it is suppressed by API call. An event suppressed by

configuration can not be activated via API call.

*Rationale:* Use case-specific configuration of fault memory, only required events are

<span id="page-40-1"></span>**[SRS\_Diag\_04110] The DEM module shall support SAE J1939 lamp status** d

<span id="page-40-2"></span>**[SRS\_Diag\_04111] The DEM module shall support SAE J1939 Expanded /**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Use Case:* Error events memory could have been corrupted

**[SRS\_Diag\_04126] Configurable suppression of events** d

visible and usable in ECU.

and Protect Lamp.

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

*Applies to:* CP *Dependencies:* –

ECU)

*Supporting Material:*

<span id="page-40-0"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Description:*

*Supporting*

*Description:*

*Supporting*

**FreezeFrame** d

41 of 73

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Use Case:* Variant coding

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

<span id="page-41-0"></span>**[SRS\_Diag\_04117] The DEM shall provide a configurable behavior for the dele-**

*Use Case:* Allow only ClearAllDTCs and therefore optimization of ClearDTC behavior.

**[SRS\_Diag\_04113] The DEM module shall support a set of SAE J1939 DM-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Usually, only ClearAllDTCs is used for the deletion of DTCs. Therefore, the DEM shall provide a configurable behavior which optionally limits the deletion of

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-41-1"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

and Protect Lamp.

DTCs to ClearAllDTCs.

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

*Rationale:* OEM specific behavior

*Description:*

*Supporting*

**tion of DTC** d

*Description:*

*Supporting*

**messages** d

42 of 73

The following DM-messages shall be supported:

DM01 Active Diagnostic Trouble Codes

DM06 Emission Related Pending DTCs

DM12 Emissions Related Active DTCs

DM04 Freeze Frame Parameters DM05 Diagnostic Readiness 1

DM13 Stop Start Broadcast DM19 Calibration Information

DM21 Diagnostic Readiness 2

DM25 Expanded Freeze Frame DM26 Diagnostic Readiness 3 DM28 Permanent DTCs

DM31 DTC to Lamp Association DM35 Immediate Fault Status

DM24 SPN Support

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HD-OBD

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-42-1"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Supporting*

**quest** d

*Description:*

*Supporting*

43 of 73

DM02 Previously Active Diagnostic Trouble Codes

DM11 Diagnostic Data Clear/Reset for Active DTCs

DM23 Previously Active Emission Related Faults

<span id="page-42-0"></span>**[SRS\_Diag\_04130] The DEM shall provide the capability to process a new re-**

new request without issuing a negative response.

protocol with higher priority is started.

*Rationale:* During diagnostic sessions, a running protocol may be canceled and another

*Use Case:* Abortion of request with low priority to process a request with higher priority

— AUTOSAR CONFIDENTIAL —

If the DEM is executing an asynchronous request and meanwhile gets a new request with a different parameter set, the Dem shall immediately process the

Document ID 004: AUTOSAR\_SRS\_Diagnostic

DM03 Diagnostic Data Clear/Reset for Previously Active DTCs

DM20 Monitor Performance Ratio SAE J1939-73 Revised SEP2006

DM29 Regulated DTC Counts (Pending, Permanent, MIL-On, PMIL-On)

**Name Description**

*Description:*

**[SRS\_Diag\_04131] Event management mechanisms in DEM** d

same event management mechanisms.

**[SRS\_Diag\_04137] Definition of replacement failure in DEM** d

represent the actual failure reason.

*Rationale:* Improvement of failure analysis.

*Rationale:* Ensure identical event management behavior.

*Description:* All memory locations except mirror memory provided by the DEM shall use the

Upon filtering the storage of failure reports by central conditions (Storage Condition), it shall be possible to define and store a replacement failure info which then can be stored to the event memory. This replacement failure will

<span id="page-43-1"></span>**[SRS\_Diag\_04154] Diagnostics shall support suppression of events and DTCs** d

*Rationale:* Only show DTCs that are really used for monitoring of active functionnality (not

**[SRS\_Diag\_04155] Notification of SWCs and BSW modules about updates of**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Description:* Diagnostics shall support the suppression of events and DTCs.

deactivated by variant coding). *Use Case:* Allows hiding the DTCs depending on the vehicle usage.

*Type:* Valid

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-43-0"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-43-2"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**event related data** d

*Supporting*

44 of 73

*Supporting*

*Description:*

*Supporting*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-44-2"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**ISO 14229-1** d

*Supporting*

45 of 73

*Rationale:*

*Supporting*

*Description:*

*Supporting*

*Description:* The DEM shall notify other SWCs / BSW modules about updates of the

Changes to the event related data are done by the Dem internally while

The DEM shall support clearing failure information including event status information (status byte according to ISO14229-1) stored in the different fault

interested in the change of event related data need to get notified.

evaluating event information passed from the diagnostic monitors. Third parties

event-related data in the event memory.

*Use Case:* Allow OEM specific reaction on updates of the event related data.

<span id="page-44-0"></span>**[SRS\_Diag\_04158] Support clearing of recorded failure information** d

*Rationale:* In several situations, it is necessary to clear fault memory content. *Use Case:* Clearing at the end of the production line or in workshop after repair.

<span id="page-44-1"></span>**[SRS\_Diag\_04160] Diagnostics shall support ResponseOnEvent according to**

**[SRS\_Diag\_04164] DEM shall support independent event memory for multiple**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Description:* Diagnostics shall support ResponseOnEvent according to ISO 14229-1.

*Rationale:* Needed for failure analysis and fault memory tracking. *Use Case:* Inform diagnostic tooling about certain runtime conditions.

**diagnostic server instances (virtual ECUs)** d

memories provided by the DEM.

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

**master event is reported** d

reported.

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid *Description:* –

<span id="page-45-1"></span>**4.2.2.1 Dem Interfaces and APIs**

*Rationale:* Non volatile data storage

*Use Case:*

*Supporting*

*Use Case:*

*Supporting*

**Manager** d

46 of 73

*Description:* The DEM shall provide multiple sets of independent event memories that can store information independently from each other. *Rationale:* Individual assignment of fault memories to dedicated diagnostic servers.

<span id="page-45-0"></span>**[SRS\_Diag\_04165] DEM shall support the triggering of multiple events upon a**

*Description:* The DEM shall provide the capability to trigger multiple events upon an event is

derived event can trigger an own DTC and event memory entry.

event related data in different fault memories can be stored.

<span id="page-45-2"></span>**[SRS\_Diag\_04077] The DEM uses standard mechanisms provided by NVRAM-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Storing DTCs from one unique source into different event memories without changing and recompiling the reporting software. A given software can report event status information and depending on configuration multiple DTCs and

*Rationale:* From one unique fault source, multiple events shall be derived and each

stored in other virtual ECUs.

may have unintended side-effects.

ECUs with multiple independent diagnostic servers. Common faults of the host ECU shall be stored in each of the virtual ECU which is affected by such a fault. Common faults need to be stored in each virtual ECU to ensure that storing and clearing of fault entries has no or little side-effects with the information

This use-case assumes that the cost to store a common fault in multiple event memory entries is accepted because sharing of a single event memory entry

*Use Case:* The DEM triggers data storage during normal ECU operation to avoid loss of

**[SRS\_Diag\_04030] The DEM shall provide an interface via the RTE to monitoring**

<span id="page-46-0"></span>**[SRS\_Diag\_04031] The DEM shall notify the Function Inhibition Manager (FIM) upon changes of the event status in order to process them according to the SW**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Control (enable/disable) of functionalities of SW components based on the

The DEM shall provide via the RTE an Interface to Monitoring SW Components

Monitoring SW-components report diagnostic results as soon as valid results

**SW components for reporting and processing diagnostic test results** d

for reporting and processing diagnostic results.

*Rationale:* Interface to event generating monitoring SW-Components

volatile data / event information.

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-46-1"></span>c*[\(RS\\_Main\\_00130\)](#page-70-1)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-69-1)*

**components dependencies** d

- faults

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Description:*

*Supporting*

47 of 73

are available.

*Use Case:* Ensure the basic diagnostic functionality

following inhibit condition:

*Use Case:* Usage of DEM information for Inhibition of functions

*Rationale:* DEM information for Inhibition of functions

*Supporting*

*Description:*

*Supporting*

<span id="page-47-0"></span>**4.2.2.2 DTC and event-related data**

*Rationale:* Compliance to ISO 14229-1. *Use Case:* OEM-specific use of DTCs.

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Supporting*

48 of 73

*Supporting*

*Supporting*

**data** d

<span id="page-47-1"></span>**[SRS\_Diag\_04156] Diagnostics shall support DTCFunctionalUnit** d

*Description:* Diagnostics shall support DTCFunctionalUnit according to ISO 14229-1.

<span id="page-47-2"></span>**[SRS\_Diag\_04157] Diagnostics shall support the reporting of DTCs and related**

*Description:* Diagnostics shall provide the reporting of DTCs and related data.

**[SRS\_Diag\_04158] Diagnostics shall support control of DTC storage** d

*Use Case:* No DTCs storage when functional communication is deactivated during ECU

<span id="page-47-3"></span>**[SRS\_Diag\_04162] Diagnostics shall allow parallel fault memory access** d

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Report failure memory data to the requester. *Use Case:* All services reporting fault memory data.

*Description:* Diagnostics shall support control of DTC storage.

*Rationale:* Avoiding unwanted storage of DTCs.

reprogramming.

Diagnostics shall provide parallel access to the fault memory to various clients. Each client shall be able to access the fault memory independent from other clients. Conflicts occurring during parallel access to shared resources shall be

*Description:*

*Use Case:*

*Supporting*

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Description:*

*Use Case:*

*Supporting*

49 of 73

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**sessions in parallel** d

resolved.

*Rationale:* OEMs require parallel access to diagnostics.

<span id="page-48-0"></span>**4.2.3 Diagnostic Communication Manager(DCM)**

**SW-Components which are using the DCM** d

diagnostic tool).

*Rationale:* Only one diagnostic service instance in an ECU.

*Material:* ISO14229-1 v.2013, ISO 15031-5, ISO 15765-3

Communication with an internal tester.

• development • manufacturing • service (garage) • OBD scan tools

• Support of OBD and UDS in parallel

• Software interacting with secondary ECUs in OBD • Software components accessing event memory data

<span id="page-48-1"></span>**[SRS\_Diag\_04007] The DCM shall provide a diagnostic service handling for the**

Communication with an external diagnostic tools in :

<span id="page-48-2"></span>**[SRS\_Diag\_04021] The DCM shall support the handling of different diagnostic**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The DCM shall provide the diagnostic service handling, according to ISO14229-1 v.2013, ISO 15031-5 and ISO 15765-3 for the communication between an AUTOSAR conform ECU and an internal tester or an external

DCM needs to handle an established diagnostic communication and a parallel diagnostic access request in parallel. This is necessary to open a diagnostic access with high priority and the controlled shutdown of the established

diagnostic access with low priority.

diagnostic communication as UDS.

diagnostic access request.

requests are allowed in parallel.

*Rationale:* High flexibility and granularity for addressing of SW-Components

only wants to address this functionality.

*Dependencies:* [\[SRS\\_Diag\\_04021\]](#page-48-2) Switch diagnostic communication access

*Rationale:* To prioritize handling of different Diagnostic Protocols e.g. OBD and normal

*Use Case:* An internal vehicle diagnostic tester communication is interrupted by OBD

<span id="page-49-0"></span>**[SRS\_Diag\_04032] Different diagnostic addresses shall be supported by multi-**

*Use Case:* At the service (garage) a fault symptom is based on functionality. The service

**[SRS\_Diag\_04058] The DCM module shall be able to access different event mem-**

*Description:* The DCM module shall support diagnostic services to read or remove event entries from the configured event memory seperatly.

— AUTOSAR CONFIDENTIAL —

The development departments of the OEMs and Suppliers need as much as possible deeper fault/event analysis although the mechanics may have deleted the faults or may not need to know if there are more detailed root causes for an

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Modern ECUs contain more than one functionality (e.g. board computer, instrument cluster). Each functionality shall be addressable by a diagnostic tool with a different diagnostic address. This does not imply that those multiple

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**ple (physical) channels** d

*Type:* Valid

*Applies to:* CP

*Material:* –

<span id="page-49-1"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

**ories provided by the DEM module** d

*Rationale:* Advanced fault analysis

event or fault.

*Description:*

*Supporting*

*Description:*

*Supporting*

*Use Case:*

50 of 73

**[SRS\_Diag\_04024] The DCM module shall be able to access and handle specific data elements and data element groups if requested by an external scan tool** d

*Use Case:* Transfer environmental / FreezeFrame data between DEM and DCM

The DCM module shall provide interfaces for the DEM module and for SWCs to

access diagnostic data and to rocess diagnostic services. The size of a diagnostic data element is derived from the RTE or provided as an attribute of

Integration of a standard bootloader into the AUTOSAR architecture.

be sent by the bootloader (according HIS [FL-504]).

transition to the bootloader shall be configurable.

— AUTOSAR CONFIDENTIAL —

• If the DCM is requested to change into the programming session

(\$1002), the DCM shall either send the final response and then activate the bootloader or it shall not send the final response and activate the bootloader where the activate the bootloader and the final response shall

• The DCM shall check the environmental conditions like engine speed before activating the bootloader (Interface already supported in

• The behavior of the DCM to optionally issue a NRC 0x78 (RCRRP, retrigger the timeout supervision of the diagnostic client) during

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Supporting*

*Description:*

*Supporting*

*Description:*

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-50-2"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Supporting*

51 of 73

*Material:* –

<span id="page-50-0"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

the API call itself.

<span id="page-50-1"></span>**[SRS\_Diag\_04098] Standard bootloader interaction** d

AUTOSAR 3.0).

*Use Case:* Usage of "off-the-shelf" bootloader

*Rationale:* Bootloader concept has to be standardized within AUTOSAR.

*Rationale:* Optimized usage of resources

**[SRS\_Diag\_04100] The DCM shall provide an interface for DLT to transport log**

control requests for DLT are received.

*Use Case:* • Transmitting log and trace data during a diagnostic session

receive control requests.

session control.

specification.

conditions.

DCM should provide an interface for DLT to send and receive data over the diagnostic service. Logging and tracing data are sent over this service and

For this purpose the DCM should implement the ResponseOnEvent service (see UDS spec.). DCM should provide an interface for DLT to send data and

LogAndTrace needs an interface to send LogAndTrace data out of the ECU. DCM provides a bus independent access to the ECU over standardized diagnostic. This is available during production phase and provides a secured

Because log and trace messages are event triggered and the storage on the

• Advanced Diagnostic Tracing, optional via telematics services

In ISO15765-3 timing handling for physical and functional communication is described. Also how to react on errors. DCM shall work according this

ECU is limited, these messages must be sent when they occur.

**[SRS\_Diag\_04015] The DCM shall support timing handling according to**

Timing parameters shall be configurable (see dependencies). *Rationale:* Ensure a steady and save communication link and guarantee specified timing

<span id="page-51-1"></span>**[SRS\_Diag\_04135] The DCM shall support UDS service \$38 (RequestFileTrans-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Use Case:* Optimizing of timing for high performance during reprogramming.

*Dependencies:* [\[SRS\\_Diag\\_04059\]](#page-68-1) Configuration of timing parameter

**and trace data over a diagnostic service** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-51-0"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Material:* ISO15765-3

*Description:*

*Rationale:*

*Supporting*

**ISO15765-3** d

*Description:*

*Supporting*

**fer)** d

52 of 73

*Description:* The DCM shall support UDS service 0x38 ("RequestFileTransfer").

information about the file system

*Dependencies:* [\[SRS\\_Diag\\_04059\]](#page-68-1) Configuration of timing parameter

*Use Case:* Upload of files (e.g. data files, graphics...)

The requestFileTransfer service is used by the client to initiate a file data transfer from either the client to the server or from the server to the client (download or upload). Additionally, this service has capabilities to retrieve

<span id="page-52-0"></span>**[SRS\_Diag\_04001] The DEM and DCM shall support the Diagnostic Standard**

*Description:* The DEM and DCM shall support all services of OBD Standard (ISO15031-5).

<span id="page-52-1"></span>**[SRS\_Diag\_04005] The DCM shall manage Security Access level handling** d

*Use Case:* Not all diagnostic services are allowed in each security level.

*Dependencies:* [\[SRS\\_Diag\\_04000\]](#page-0-0) Support Diagnostic Standard UDS

<span id="page-52-2"></span>**[SRS\_Diag\_04006] Session handling is managed by DCM** d

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The DCM shall manage the handling of the UDS-service SecurityAccess (0x27) and also the Security level handling. The accessibility of the services (service identifier) in the actual security level shall be checked by the DCM

Some diagnostic services are in dependence to a security access level. Therefore it is necessary that the DCM has knowledge about the current level and no service which is restricted by security will be processed without

*Rationale:* This standard is required for emission related control units by law

*Use Case:* Diagnostic with a OBD Tester (e.g. Scan Tool)

*Dependencies:* [\[SRS\\_Diag\\_04059\]](#page-68-1) Configuration of timing parameter

*Rationale:*

*Supporting*

*Applies to:* CP

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**OBD (ISO15031-5)** d

*Type:* Valid

*Applies to:* CP

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Material:* ISO 15031-5

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00420\)](#page-71-5)*

authorization.

*Supporting*

*Description:*

*Rationale:*

*Supporting*

53 of 73

*Material:* ISO 14229-1 v.2013

The DCM shall support the transition from a default session to any other session, also back to the default session. (A diagnostic session enables a

Special services need a different session than the default session, e.g. Reduction of communication traffic on the network in order to get more

[\[SRS\\_Diag\\_04005\]](#page-52-1) SecurityAccess level handling is managed by DCM

<span id="page-53-0"></span>**[SRS\_Diag\_04016] The DCM shall support "Busy handling" by sending a nega-**

*Description:* DCM shall provide the sending of the negative response 0x78 in order get more time to build up the final positive or negative response. *Rationale:* Ensure a steady and save communication link and guarantee specified timing

*Use Case:* When an application cannot provide the response in the protocol specific time

**[SRS\_Diag\_04119] The DCM shall handle the execution of diagnostic services**

*Use Case:* Deactivation of fault management and normal communication during ECU

— AUTOSAR CONFIDENTIAL —

If the current diagnostic session transitions to a different session (initiated by UDS Service \$10 DiagnosticSessionControl), the DCM shall only maintain active diagnostic functionality if supported in the valid session and if not

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Some diagnostic services are not available in the default session. Therefore it is necessary that the DCM has knowledge about the current session and no service which is connected to a non default session will be processed in the

specific set of diagnostic services and/or functionality).

performance for the flash programming.

*Dependencies:* [\[SRS\\_Diag\\_04000\]](#page-0-0) Support Diagnostic Standard UDS

*Dependencies:* [\[SRS\\_Diag\\_04000\]](#page-0-0) Support Diagnostic Standard UDS

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**tive response 0x78** d

*Type:* Valid

*Applies to:* CP

<span id="page-53-1"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP

*Supporting Material:*

*Description:*

54 of 73

default session.

conditions.

ISO15765-3

ISO14229-1 v.2013

**according to the assigned diagnostic session** d

prohibited by security access.

*Dependencies:* [\[SRS\\_Diag\\_04000\]](#page-0-0) Support Diagnostic Standard UDS

*Rationale:* No interruption of diagnostic functionality

reprogramming

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Supporting*

**processing** d

*Description:*

*Supporting*

*Description:*

*Supporting Material:*

<span id="page-54-0"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**nostic session** d

55 of 73

*Material:* ISO14229-1 v.2013

*Material:* ISO14229-1 v.2013

**[SRS\_Diag\_04019] The DCM shall confirm transmitting if complete to continue**

*Use Case:* E.g. call of the reset function. This call needs to be done after transmission of

<span id="page-54-1"></span>**[SRS\_Diag\_04020] DCM shall suppress responses to diagnostic tool requests** d

• Suppress positive response (SuppressPosRequest Bit set)

• Suppress negative responses (NRC 11, 12 and 31 at functional

DCM shall suppress responses in following cases:

*Rationale:* This behavior is specified by ISO 14229-1. Prevent bus burst as result of a

*Use Case:* E.g. call of the reset function. This call needs to be done after transmission of

<span id="page-54-2"></span>**[SRS\_Diag\_04033] The DCM shall support the upload/download services for reading/writing data in an ECU in an extended and manufacturer specific diag-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

can execute the requested functionality.

*Rationale:* This behavior is specified by ISO 14229-1 v.2013.

the positive response is over.

addressing)

the positive response is over.

*Dependencies:* [\[SRS\\_Diag\\_04000\]](#page-0-0) Support Diagnostic Standard UDS

functional request.

ISO14229-1 v.2013 ISO15031-5

*Dependencies:* [\[SRS\\_Diag\\_04000\]](#page-0-0) Support Diagnostic Standard UDS

In some cases it is necessary that the application starts execution of the requested functionality after the positive response is completely transmitted. The application needs the callback functionality to get the information that the positive response is complete transmitted. After this callback the application

The UDS services RequestDownload, RequestUpload, TransferData, RequestTransferExit (0x34-0x37) are used for data handling, e.g. accessing NVRAM. This does not interfere the reprogramming, because this is handled by

<span id="page-55-0"></span>**[SRS\_Diag\_04115] The optional parameter DTCSettingControlOptionRecord as**

*Rationale:* Currently, no other use case for parameter DTCSettingControlOptionRecord is

*Use Case:* Fault storage is activated and deactivated for one specific DTC or for all DTCs.

**[SRS\_Diag\_04120] The DCM shall support a predefined AddressAndLengthFor-**

UDS service \$23 (ReadMemoryByAddress), UDS service 0x2C

UDS service 0x3D (WriteMemoryByAddress), UDS service 0x34 (RequestDownload) and UDS service 0x35 (RequestUpload).

*Rationale:* AddressAndLengthFormatIdentifier is defined once in DCM and afterwards

— AUTOSAR CONFIDENTIAL —

used in corresponding UDS services. *Use Case:* Static configuration of AddressAndLengthFormatIdentifier

DTCSettingControlOptionRecord needs to be used. Therefore, the usage of

The DCM shall support a predefined AddressAndLengthFormatIdentifier for

(DynamicallyDefineDataIdentifier with subservice DefineByMemoryAddress),

Document ID 004: AUTOSAR\_SRS\_Diagnostic

**part of UDS service ControlDTCSetting shall be limited to GroupOfDTC** d

ISO14229-1 does not specify how the parameter

the parameter shall be limited to GroupOfDTC.

known than the usage for GroupOfDTC.

*Type:* Valid

*Applies to:* CP

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

<span id="page-55-1"></span>c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* ISO14229-1 v.2013

**matIdentifier** d

*Description:*

*Supporting*

56 of 73

*Material:* ISO14229-1 v.2013

*Material:* ISO14229-1 v.2013

the bootloader.

*Rationale:* Enable a possibility to modify set of parameters *Use Case:* End of line configuration in the manufacturing

*Dependencies:* [\[SRS\\_Diag\\_04000\]](#page-0-0) Support Diagnostic Standard UDS

*Description:*

*Supporting*

*Description:*

*Supporting*

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00260\)](#page-70-0)*

*Material:* ISO14229-1 v.2013

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00260\)](#page-70-0)*

using MetaData.

*Type:* Valid

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Description:*

57 of 73

<span id="page-56-2"></span>**4.2.3.1 Dcm Interfaces and APIs**

**manager to access the fault memory** d

*Dependencies:*

*Supporting*

*Supporting*

**DefineDataIdentifier according to ISO 14229-1** d

according to ISO 14229-1 v.2013.

<span id="page-56-1"></span>**[SRS\_Diag\_04153] Diagnostics shall support generic connections** d

*Description:* Diagnostics shall support generic connections. Addressed information is then

extended or normal and mixed 11 bit addressing formats.

<span id="page-56-3"></span>**[SRS\_Diag\_04078] The DCM shall use a common API of the diagnostic event**

*Rationale:* The DCM and the DEM are separated modules with the necessity to interact.

— AUTOSAR CONFIDENTIAL —

Therefore an interface is necessary.

Generic connections are supported for CAN diagnostics using normal fixed or mixed 29 bit addressing formats according to ISO15765-2. Depending on the actual layout of the CAN IDs, generic connections could also be used for

An external or internal diagnostic tool needs access to the fault memory to get or change information about the fault status. An interface between diagnostic communication management and diagnostic event management is required.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Channel and connection configuration optimization through the layers. *Use Case:* Limit the request execution due to vehicle- or ECU states/-conditions.

*Rationale:* Standardized ISO 14229-1 v.2013 behavior

<span id="page-56-0"></span>**[SRS\_Diag\_04121] The DCM shall provide the handling of service Dynamically-**

*Description:* The DCM shall provide the handling of service DynamicallyDefineDataIdentifier

A diagnostic test tool needs to read or clear the fault memory with the corresponding diagnostic services, e.g. "ReadDTCInformation",

**[SRS\_Diag\_04011] The DCM shall provide diagnostic state information for**

**[SRS\_Diag\_04003] The interface of the DCM to PDU Router (CAN/LIN, FlexRay,**

The Software modules above the RTE need to know about the actual session and security state, because it is not predictable if the information's lead to a

With the diagnostic session which the garage is using, it is allowed to switch

With an enhanced diagnostic session which could be used in development and a corresponding security level, it is allowed to change the data within the set of

All network (CAN, LIN, FlexRay, MOST) dependent parts shall be done outside the DCM module. That means the module PDU Router shall provide a network

The DCM describes only the services for communication and the behavior of

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Highest granularity and best option to adapt upcoming networks.

— AUTOSAR CONFIDENTIAL —

*Use Case:* DCM has to be network independent. So, the interface to the Transport

Protocol shall be network independent.

"ClearDiagnosticInformation"

*Dependencies:* [\[SRS\\_Diag\\_04002\]](#page-29-2) Diagnostic event (error) management

different functional diagnostic behavior.

between different sets of parameters.

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

58 of 73

*Applies to:* CP

*Material:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-57-0"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-57-1"></span>c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00420\)](#page-71-5)*

*Rationale:* Functional requirement

parameters.

**MOST) shall be network independent** d

independent interface.

network is out of scope.

**AUTOSAR Software Component via RTE** d

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00260\)](#page-70-0)*

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00260\)](#page-70-0)*

<span id="page-58-1"></span>**4.2.5 Defaut Error Tracer (DET)**

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Supporting*

59 of 73

<span id="page-58-0"></span>**4.2.4 Function Inhibition Manager (FIM)**

diagnostic data. *Rationale:* Ensure diagnostic communication.

**and send diagnostic data** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Supporting*

d

<span id="page-58-4"></span>**[SRS\_Diag\_04147] The DCM shall communicate with the PDU Router to receive**

The specification of Software requirements of the function inhibition manager is not a

<span id="page-58-2"></span>**[SRS\_Diag\_04090] A configurable list of error report receivers shall be provided**

*Description:* The Default Error Tracer shall support a configurable list of functions for fan-out

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-58-3"></span>**[SRS\_Diag\_04086] Report errors shall contain a dedicated set of information** d

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

of received error reports. This list can be empty. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298).

part of this specification. For details, please refer to the AUTOSAR\_FIM\_SRS.

*Description:* The DCM shall communicate with the PDU Router to receive and send

*Use Case:* Support of various transport protocols (ISO-15765-2, ...).

Error reports, which the Default Error Tracer receives, shall consist of the ID of the reporting module, the ID of reporting instance, the ID of the API service in

During software development phase a BSW module has been called using wrong parameters. Due to communication of some tracing information the

which the error has been detected and the error ID itself. *Rationale:* For optimal support of the error tracing some tracing information is necessary.

<span id="page-59-0"></span>**[SRS\_Diag\_04087] The Default Error Tracer shall provide a development error**

*Description:* The Default Error Tracer shall be accessible by SW-C's to report development

During software development phase a SW-C has received an unexpected response by a BSW module. By generating a development error and reporting

*Rationale:* It shall be possible to perform error tracing during development of SW-C's.

it to the DET, configuration errors can be detected.

*Description:* The Default Error Tracer shall forward each received error report by calling each element of a configurable list of functions. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298)

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

location of the error source will be supported.

*Description:*

*Use Case:*

*Supporting*

*Use Case:*

*Supporting*

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**report reception service** d

error.

<span id="page-59-1"></span>**[SRS\_Diag\_04089] Fan-out of received error reports** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-59-2"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Supporting*

60 of 73

**[SRS\_Diag\_04085] The Default Error Tracer shall provide an interface to receive**

*Description:* The Default Error Tracer shall provide an interface to get a development error

<span id="page-60-0"></span>**[SRS\_Diag\_04101] The DET module shall forward its trace events to the DLT** d

the DLT to collect logs and traces only in one instance.

• This error is forwarded by the DET to the DLT

**[SRS\_Diag\_04143] The Default Error Tracer shall provide an interface to receive**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

should be routed to the DLT.

to trace an error

During software development phase a BSW module has been called using wrong parameters. By generating a development error and reporting it to the

The DET receives trace events from errors from the BSW and SWC during debugging time. If a DLT module exists, these events should be forwarded to

To have an overview of all log, trace and error messages and to set all of them in the correct context, it is important to have all these messages and events in one list (context). Also it is not practicable to use more than one mechanism to report errors, logs and traces to a debugging interface. So all these sources

• A debugging scenario, an SWC or BSW Module uses the DET interface

• The DLT turns these events in the DLT format and sends it over the debugging interface, together with all the other logs and traces

*Rationale:* An interface will be needed to enable handling of development errors

DET, configuration errors can be detected.

**error reports** d

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

61 of 73

*Applies to:* CP *Dependencies:* –

*Material:* –

<span id="page-60-1"></span>c*[\(RS\\_Main\\_00011\)](#page-69-2)*

**runtime error reports** d

*Type:* Valid

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

report.

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00100\)](#page-70-2)*

The Default Error Tracer shall provide an interface to get a runtime error report, issued by BSW modules. The Default Error Tracer returns to the caller in order

The Default Error Tracer shall provide an interface to get a transient fault report, issued by BSW modules. The Default Error Tracer returns to the caller in order

• Peripheral action lasts accidentally longer than expected (and specified)

An interface will be needed to enable handling of runtime errors, caused by seldom occurring systematic faults. The caller will handle the error and

to allow continuation of intended program flow.

continue appropriate in a deterministic manner.

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-61-0"></span>**[SRS\_Diag\_04144] The Default Error Tracer shall provide an interface to receive**

to allow continuation of intended program flow.

*Use Case:* • CAN controller goes offline due to bit-flip in its control register

seldom occurring transient hardware faults.

*Rationale:* An interface will be needed to enable handling of transient faults, caused by

<span id="page-61-1"></span>**[SRS\_Diag\_04145] The Default Error Tracer shall forward received runtime error**

order to allow continuation of intended program flow. *Rationale:* Integrator shall be able to recognize runtime errors and to handle in an

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

— AUTOSAR CONFIDENTIAL —

The Default Error Tracer shall propagate all received runtime error reports using configurable callout. The received callout return value shall be returned to the reporter of the runtime error. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Applies to:* CP *Dependencies:* –

*Material:* –

**transient fault reports** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* CP

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00100\)](#page-70-2)*

**reports to configured integrator code** d

appropriate manner.

*Supporting*

*Description:*

62 of 73

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00100\)](#page-70-2)*

*Dependencies:* –

*Material:* –

*Type:* Valid

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00100\)](#page-70-2)*

**reports to configured integrator code** d

<span id="page-62-0"></span>**[SRS\_Diag\_04146] The Default Error Tracer shall forward received transient fault**

allow continuation of intended program flow.

controller as intended.

<span id="page-62-1"></span>**4.3 Diagnostic requirements for the adaptive platform**

<span id="page-62-2"></span>**[SRS\_Diag\_04207] AUTOSAR shall comply to ISO 14229 (all parts)** d

*Rationale:* UDS is the standard protocol for production and workshop.

recommended subset.

*Description:* AUTOSAR shall comply to ISO 14229-1 and -2 with a commonly used and

*Use Case:* A standardized protocol for vehicle external communication is essential for independent repair shops (see e.g. StVZO § 29)

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Integrator shall be able to recognize transient faults and to handle in an appropriate manner and to advice the reporter.

The Default Error Tracer shall propagate all received transient fault report using configurable callout. The received callout return value shall be returned to the reporter of the transient fault. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in order to

• CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall re-initialize the CAN controller. • CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall treat offline state of CAN

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Material:* ISO 14229-1

*Supporting*

63 of 73

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00100\)](#page-70-2)*

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

*Rationale:* UDS ISO 14229-1 is network independent.

*Use Case:* UDS in IP-based Ethernet 100Base-TX networks.

**13400 (all parts)** d

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Material:* ISO 14229-1

<span id="page-63-3"></span>c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

*Supporting*

64 of 73

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

**client interaction according to ISO** d

session.

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

**versations in parallel with assigned priorities** d

easily synchronized.

*Supporting*

*Description:*

*Supporting*

<span id="page-63-0"></span>**[SRS\_Diag\_04212] AUTOSAR shall comply to ISO 14229-5 (UDSonIP) and ISO**

*Description:* AUTOSAR shall comply to ISO 14229-5 (UDSonIP) and ISO 13400 (all parts).

<span id="page-63-1"></span>**[SRS\_Diag\_04166] The Diagnostic Management shall support several tester con-**

UDS request), which identifies the connection.

multiple tester conversations in parallel.

*Rationale:* ECUs in the Adaptive Platform generally have enough resources to handle

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

<span id="page-63-2"></span>**[SRS\_Diag\_04209] The Diagnostic Management shall support pseudo parallel**

*Description:* The Diagnostic Management shall support the parallelism defined by the ISO

*Use Case:* Support of scenarios, where testers in parallel is only allowed, when in default

— AUTOSAR CONFIDENTIAL —

as pseudo parallel concept, which is defined in ISO 14229-1 under Figure J.2.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The Diagnostic Management shall generally support a configurable amount of tester conversations/connections in parallel. Per tester connection, a priority shall be configurable. The priority is assigned to the tester address (SA of the

**[SRS\_Diag\_04210] The Diagnostic Management shall support fully parallel client**

*Rationale:* ECUs in the Adaptive Platform generally have enough resources to handle

*Use Case:* Support of scenarios, where maximum of testers in parallel shall be allowed

<span id="page-64-0"></span>**[SRS\_Diag\_04167] The Diagnostic Management shall support conversation pre-**

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

<span id="page-64-1"></span>**[SRS\_Diag\_04168] The Diagnostic Management shall support adding of user-**

*Description:* The Diagnostic Management shall support adding of user-defined transport

— AUTOSAR CONFIDENTIAL —

multiple tester conversations in parallel.

The Diagnostic Management shall support fully parallel client interaction, where clients are fully shielded from each other and can have different non-default

The Diagnostic Management shall generally support the preemption of a tester conversation in case all configured tester connections are currently active and a new connection of a tester with higher priority than an existing one takes place,

A ECU will have limited resources for parallel processing of diagnostic requests

Although the Adaptive Platform starts out with Ethernet support, later extension to other networks (CAN, Fr) should already be prepared. Additionally there is at least one OEM, which has its own DoIP implementation, which differs from ISO

Document ID 004: AUTOSAR\_SRS\_Diagnostic

13400. It should be possible to integrate this DoIP implementation with

the DM shall abort the lowest priority conversation and accept the new

and different requests will have different priorities therefore the need for

**interaction** d

*Description:*

*Supporting*

*Type:* Valid

*Applies to:* AP *Dependencies:* –

**emption/abortion** d

*Description:*

*Rationale:*

*Supporting*

*Rationale:*

65 of 73

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Material:* ISO 14229-1

**defined transport layers** d

*Type:* Valid

*Applies to:* AP

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00011\)](#page-69-2)*

connection/conversation.

easily synchronized.

manageable effort/costs.

abortion.

layers.

sessions.

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Type:* Valid

*Applies to:* AP

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Type:* Valid

66 of 73

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

*Description:*

*Rationale:*

*Supporting*

*Description:*

**ternal UDS service processors.** d

the external application.

*Use Case:* Service processing by software components.

**cific meta information to external service processors** d

*Use Case:* Flexibility for service processor implementations.

**asynchronous interaction with external service processors** d

*Dependencies:* SRS\_Diag\_04097, SRS\_Diag\_04007

*Use Case:* Plugability of UDS transport layers, to support different networks.

<span id="page-65-0"></span>**[SRS\_Diag\_04169] The Diagnostic Management shall provide an interface for ex-**

the DM has to delegate the service processing to.

<span id="page-65-1"></span>**[SRS\_Diag\_04170] The Diagnostic Management shall provide connection spe-**

contain Src-IP-Adr/Port and Target-IP-Adr/Port of the request. The

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the connection properties of the tester.

<span id="page-65-2"></span>**[SRS\_Diag\_04171] The Diagnostic Management shall support synchronous and**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

For all UDS services, which are NOT processed/implemented internally by DM (either by configuration or because DM generally does not support it internally), but by external service processors, the DM has to delegate the processing to

The majority of diagnostic services is implemented by the application, where

The Diagnostic Management shall provide connection specific meta-information to the external service processor, which is processing the UDS service request. Since in the first step DM solely supports DoIP, the meta-information shall

meta-information should be designed, that it can later easily extended to also cover connection information of other network technologies (like CAN, Flexray).

The Diagnostic Management shall support both types of interaction:

optional out parameters).

*Use Case:* Flexibility for service processor implementations.

*Use Case:* Flexibility for service processor implementations.

**processors about outcome of the final response.** d

that the service processing has finished.

<span id="page-66-0"></span>**[SRS\_Diag\_04172] The Diagnostic Management shall inform external service**

*Description:* For each UDS service which DM delegates to a SWC for processing, it shall

<span id="page-66-1"></span>**[SRS\_Diag\_04173] The Diagnostic Management shall support different signature**

delegating processing of UDS service to the application:

— AUTOSAR CONFIDENTIAL —

**types, when delegating processing of UDS service to the application** d

is described in the configuration.

• Calling a service processor synchronously, which means a blocking call until the service processor returns the final result (pos./neg. response,

• Calling a service processor asynchronously, which means a call to the service processor, where the service processor returns, that the job is not yet finished and later reports back to DM via a separate callback,

For long running service processing, which delegate the processing to own worker threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

inform the SWC, whether a response has been successfully sent out or not.

For long running service processing, which delegate the processing to own worker threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

The Diagnostic Management shall support the following signatures, when

• Untyped interface, where the entire payload including SID and sub-service is given as a byte array to service processors • Typed interface per SID, sub-service and data element, where a

mapping from the UDS parameters/data stream to middleware datatypes

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Description:*

*Rationale:*

*Rationale:*

*Applies to:* AP

*Type:* Valid

*Applies to:* AP

*Type:* Valid

*Description:*

67 of 73

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

Depending on the use case/complexity of the UDS service and its parameters, it is much more efficient to do the parsing/interpretation in the implementation of the service processor. On the other hand, there are use cases, where the description of mapping from UDS data stream to interface type has the benefit, that the service processor implementation may stay unchanged, where the mapping description may be adapted to an altered on the wire representation.

<span id="page-67-0"></span>**[SRS\_Diag\_04174] The Diagnostic Management shall provide SA and TA to ex-**

*Description:* The Diagnostic Management shall provide source and target address to the

<span id="page-67-1"></span>**[SRS\_Diag\_04175] The Diagnostic Management shall support a dynamic config-**

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the tester (SA) or on the target.

external service processor, which is processing the UDS service request.

Applications in the role as UDS service processor are installed during runtime. They contain a description, which UDS service they implement and optionally a description of the UDS data representation to application data type mapping.

requirements of application installation or reject the installation in case these

The Diagnostic Management shall (re)configure itself on those new

A core functionality of the adaptive platform is to support installation of applications during runtime. Applications with diagnostic needs/interactions

requirements are in conflict with the current configuration of DM.

therefore demand a dynamic reconfiguration of DM.

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Use Case:* Runtime installation of software packages with DM interactions.

*Rationale:*

*Applies to:* AP

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-70-0) [RS\\_Main\\_00420\)](#page-71-5)*

**ternal service processors** d

*Type:* Valid

*Applies to:* AP

*Type:* Valid

*Applies to:* AP

c*[\(RS\\_Main\\_00150\)](#page-70-3)*

*Dependencies:* SRS\_Diag\_04169

*Description:*

*Rationale:*

68 of 73

*Use Case:* Flexibility for service processor implementations.

*Use Case:* Flexibility for service processor implementations.

**uration process to define external service processors** d

<span id="page-68-0"></span>**4.4 Configuration**

**of timing parameters** d

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00011,](#page-69-2) [RS\\_Main\\_00260\)](#page-70-0)*

*Rationale:* Usability with different networks.

(e.g.CAN/LIN/FlexRay).

high priority failures.

*Rationale:* Processor resource constraints

<span id="page-68-3"></span>**[SRS\_Diag\_04177] Custom Diagnostic Services** d

diagnostic services.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

69 of 73

c*[\(RS\\_Main\\_00011\)](#page-69-2)*

*Type:* Valid

<span id="page-68-1"></span>**[SRS\_Diag\_04059] The Diagnostic Management shall support the configuration**

communication starts and shall be changeable at runtime.

<span id="page-68-2"></span>**[SRS\_Diag\_04064] The Diagnostic Management shall support buffers of scalable sizes for the storage of the events, status information and environmental data** d

*Use Case:* In case of large systems with many events a selection of events shall take place to fulfill NVRAM / RAM constraints of smaller processors.

*Description:* The Diagnostic Management shall support the configuration of custom

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

1. For the internal administration the The Diagnostic Management needs an Event buffer which shall be configurable depending on the number of the possible events in the system i.e. related to all SW components

2. The fault storage [event buffer] shall provide enough space to store all

which are assigned to the The Diagnostic Management ;

*Use Case:* The diagnostic communication can be done at different networks

Every physical layer requires specific timing parameter values therefore it is necessary to include the ability to configure the timing constraints depending on the used network. The timing parameters are set to default values when a

[\[SRS\\_Diag\\_04001\]](#page-52-0) [\[SRS\\_Diag\\_04003\]](#page-57-0) [\[SRS\\_Diag\\_04005\]](#page-52-1) [\[SRS\\_Diag\\_04006\]](#page-52-2) [\[SRS\\_Diag\\_04007\]](#page-48-1) [\[SRS\\_Diag\\_04011\]](#page-57-1) [\[SRS\\_Diag\\_04015\]](#page-51-0) [\[SRS\\_Diag\\_04016\]](#page-53-0) [\[SRS\\_Diag\\_04019\]](#page-54-0) [\[SRS\\_Diag\\_04020\]](#page-54-1) [\[SRS\\_Diag\\_04021\]](#page-48-2) [\[SRS\\_Diag\\_04024\]](#page-50-0) [\[SRS\\_Diag\\_04031\]](#page-46-0) [\[SRS\\_Diag\\_04032\]](#page-49-0) [\[SRS\\_Diag\\_04033\]](#page-54-2) [\[SRS\\_Diag\\_04057\]](#page-30-0) [\[SRS\\_Diag\\_04058\]](#page-49-1) [\[SRS\\_Diag\\_04059\]](#page-68-1) [\[SRS\\_Diag\\_04063\]](#page-30-1) [\[SRS\\_Diag\\_04064\]](#page-68-2) [\[SRS\\_Diag\\_04078\]](#page-56-3) [\[SRS\\_Diag\\_04085\]](#page-59-2) [\[SRS\\_Diag\\_04086\]](#page-58-3) [\[SRS\\_Diag\\_04087\]](#page-59-0) [\[SRS\\_Diag\\_04089\]](#page-59-1) [\[SRS\\_Diag\\_04090\]](#page-58-2) [\[SRS\\_Diag\\_04092\]](#page-38-0) [\[SRS\\_Diag\\_04100\]](#page-50-2) [\[SRS\\_Diag\\_04101\]](#page-60-0) [\[SRS\\_Diag\\_04107\]](#page-39-2) [\[SRS\\_Diag\\_04119\]](#page-53-1) [\[SRS\\_Diag\\_04120\]](#page-55-1) [\[SRS\\_Diag\\_04121\]](#page-56-0) [\[SRS\\_Diag\\_04135\]](#page-51-1) [\[SRS\\_Diag\\_04143\]](#page-60-1) [\[SRS\\_Diag\\_04144\]](#page-61-0) [\[SRS\\_Diag\\_04145\]](#page-61-1) [\[SRS\\_Diag\\_04146\]](#page-62-0) [\[SRS\\_Diag\\_04147\]](#page-58-4) [\[SRS\\_Diag\\_04156\]](#page-47-1) [\[SRS\\_Diag\\_04157\]](#page-47-2) [\[SRS\\_Diag\\_04158\]](#page-44-0) [\[SRS\\_Diag\\_04162\]](#page-47-3) [\[SRS\\_Diag\\_04166\]](#page-63-1) [\[SRS\\_Diag\\_04189\]](#page-19-1) [\[SRS\\_Diag\\_04190\]](#page-20-0) [\[SRS\\_Diag\\_04191\]](#page-20-1) [\[SRS\\_Diag\\_04193\]](#page-21-0) [\[SRS\\_Diag\\_04195\]](#page-22-1) [\[SRS\\_Diag\\_04198\]](#page-24-0) [\[SRS\\_Diag\\_04199\]](#page-24-1) [\[SRS\\_Diag\\_04205\]](#page-18-0) [\[SRS\\_Diag\\_04206\]](#page-18-1) [\[SRS\\_Diag\\_04207\]](#page-62-2) [\[SRS\\_Diag\\_04208\]](#page-25-0) [\[SRS\\_Diag\\_04209\]](#page-63-2) [\[SRS\\_Diag\\_04210\]](#page-63-3) [\[SRS\\_Diag\\_04211\]](#page-22-2)

[\[SRS\\_Diag\\_04212\]](#page-63-0)

[\[SRS\\_Diag\\_04204\]](#page-17-0)

[\[SRS\\_Diag\\_04030\]](#page-46-1) [\[SRS\\_Diag\\_04181\]](#page-15-0) [\[SRS\\_Diag\\_04182\]](#page-15-1) [\[SRS\\_Diag\\_04183\]](#page-16-0) [\[SRS\\_Diag\\_04184\]](#page-16-1) [\[SRS\\_Diag\\_04185\]](#page-16-2) [\[SRS\\_Diag\\_04186\]](#page-16-3) [\[SRS\\_Diag\\_04194\]](#page-21-1)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

In some cases diagnostic services beyond the set of services standardized in

The following tables reference the requirements specified in [**?**, ] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

development of reliable systems

**Requirement Description Satisfied by**

ISO 14229-1 are needed.

*Rationale:*

*Applies to:* CP, AP

c*[\(RS\\_Main\\_00260\)](#page-70-0)*

*Dependencies:* RS\_DEXT\_00047

<span id="page-69-0"></span>**5 Requirements Tracing**

<span id="page-69-2"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-69-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

70 of 73

Applications

standardized software interface for communication between

— AUTOSAR CONFIDENTIAL —

[\[SRS\\_Diag\\_04085\]](#page-59-2) [\[SRS\\_Diag\\_04143\]](#page-60-1) [\[SRS\\_Diag\\_04144\]](#page-61-0) [\[SRS\\_Diag\\_04145\]](#page-61-1)

[\[SRS\\_Diag\\_04002\]](#page-29-2) [\[SRS\\_Diag\\_04003\]](#page-57-0) [\[SRS\\_Diag\\_04010\]](#page-25-3) [\[SRS\\_Diag\\_04059\]](#page-68-1) [\[SRS\\_Diag\\_04067\]](#page-26-1) [\[SRS\\_Diag\\_04068\]](#page-32-1) [\[SRS\\_Diag\\_04070\]](#page-34-0) [\[SRS\\_Diag\\_04071\]](#page-34-1) [\[SRS\\_Diag\\_04072\]](#page-35-0) [\[SRS\\_Diag\\_04076\]](#page-36-2) [\[SRS\\_Diag\\_04079\]](#page-36-0) [\[SRS\\_Diag\\_04082\]](#page-26-0) [\[SRS\\_Diag\\_04091\]](#page-37-1) [\[SRS\\_Diag\\_04092\]](#page-38-0) [\[SRS\\_Diag\\_04093\]](#page-38-1) [\[SRS\\_Diag\\_04097\]](#page-28-1) [\[SRS\\_Diag\\_04098\]](#page-50-1) [\[SRS\\_Diag\\_04110\]](#page-40-1) [\[SRS\\_Diag\\_04111\]](#page-40-2) [\[SRS\\_Diag\\_04113\]](#page-41-1) [\[SRS\\_Diag\\_04115\]](#page-55-0) [\[SRS\\_Diag\\_04117\]](#page-41-0) [\[SRS\\_Diag\\_04118\]](#page-33-2) [\[SRS\\_Diag\\_04120\]](#page-55-1) [\[SRS\\_Diag\\_04121\]](#page-56-0) [\[SRS\\_Diag\\_04123\]](#page-37-0) [\[SRS\\_Diag\\_04124\]](#page-33-1) [\[SRS\\_Diag\\_04126\]](#page-40-0) [\[SRS\\_Diag\\_04127\]](#page-35-2) [\[SRS\\_Diag\\_04129\]](#page-27-1) [\[SRS\\_Diag\\_04130\]](#page-42-0) [\[SRS\\_Diag\\_04131\]](#page-42-1) [\[SRS\\_Diag\\_04133\]](#page-31-1) [\[SRS\\_Diag\\_04134\]](#page-35-1) [\[SRS\\_Diag\\_04136\]](#page-32-0) [\[SRS\\_Diag\\_04137\]](#page-43-0) [\[SRS\\_Diag\\_04139\]](#page-26-2) [\[SRS\\_Diag\\_04140\]](#page-31-2) [\[SRS\\_Diag\\_04141\]](#page-27-0) [\[SRS\\_Diag\\_04147\]](#page-58-4) [\[SRS\\_Diag\\_04148\]](#page-29-0) [\[SRS\\_Diag\\_04149\]](#page-31-0) [\[SRS\\_Diag\\_04150\]](#page-22-0) [\[SRS\\_Diag\\_04151\]](#page-36-1) [\[SRS\\_Diag\\_04153\]](#page-56-1) [\[SRS\\_Diag\\_04154\]](#page-43-1) [\[SRS\\_Diag\\_04155\]](#page-43-2) [\[SRS\\_Diag\\_04158\]](#page-44-0) [\[SRS\\_Diag\\_04160\]](#page-44-1) [\[SRS\\_Diag\\_04161\]](#page-28-0) [\[SRS\\_Diag\\_04163\]](#page-27-2) [\[SRS\\_Diag\\_04164\]](#page-44-2) [\[SRS\\_Diag\\_04165\]](#page-45-0) [\[SRS\\_Diag\\_04166\]](#page-63-1) [\[SRS\\_Diag\\_04167\]](#page-64-0) [\[SRS\\_Diag\\_04168\]](#page-64-1) [\[SRS\\_Diag\\_04169\]](#page-65-0) [\[SRS\\_Diag\\_04170\]](#page-65-1) [\[SRS\\_Diag\\_04171\]](#page-65-2) [\[SRS\\_Diag\\_04172\]](#page-66-0) [\[SRS\\_Diag\\_04173\]](#page-66-1) [\[SRS\\_Diag\\_04174\]](#page-67-0) [\[SRS\\_Diag\\_04177\]](#page-68-3) [\[SRS\\_Diag\\_04178\]](#page-14-0) [\[SRS\\_Diag\\_04179\]](#page-13-3) [\[SRS\\_Diag\\_04180\]](#page-14-2) [\[SRS\\_Diag\\_04187\]](#page-17-1) [\[SRS\\_Diag\\_04188\]](#page-19-0) [\[SRS\\_Diag\\_04189\]](#page-19-1) [\[SRS\\_Diag\\_04190\]](#page-20-0) [\[SRS\\_Diag\\_04191\]](#page-20-1) [\[SRS\\_Diag\\_04192\]](#page-20-2) [\[SRS\\_Diag\\_04193\]](#page-21-0) [\[SRS\\_Diag\\_04194\]](#page-21-1) [\[SRS\\_Diag\\_04195\]](#page-22-1) [\[SRS\\_Diag\\_04196\]](#page-23-0) [\[SRS\\_Diag\\_04198\]](#page-24-0) [\[SRS\\_Diag\\_04199\]](#page-24-1) [\[SRS\\_Diag\\_04200\]](#page-13-2) [\[SRS\\_Diag\\_04201\]](#page-14-1) [\[SRS\\_Diag\\_04203\]](#page-23-1) [\[SRS\\_Diag\\_04205\]](#page-18-0) [\[SRS\\_Diag\\_04206\]](#page-18-1) [\[SRS\\_Diag\\_04207\]](#page-62-2) [\[SRS\\_Diag\\_04208\]](#page-25-0) [\[SRS\\_Diag\\_04209\]](#page-63-2) [\[SRS\\_Diag\\_04210\]](#page-63-3) [\[SRS\\_Diag\\_04212\]](#page-63-0)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[\[SRS\\_Diag\\_04146\]](#page-62-0)

[\[SRS\\_Diag\\_04077\]](#page-45-2)

[\[SRS\\_Diag\\_04175\]](#page-67-1)

**Requirement Description Satisfied by**

standardized Basic Software

abstraction from hardware

diagnostics means during runtime, for production and

services purposes

deployment and reallocation of AUTOSAR Application Software

— AUTOSAR CONFIDENTIAL —

<span id="page-70-2"></span>**[RS\_Main\_00100]** AUTOSAR shall provide

<span id="page-70-1"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an

<span id="page-70-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-70-0"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

71 of 73

[\[SRS\\_Diag\\_04001\]](#page-52-0) [\[SRS\\_Diag\\_04067\]](#page-26-1) [\[SRS\\_Diag\\_04068\]](#page-32-1) [\[SRS\\_Diag\\_04078\]](#page-56-3) [\[SRS\\_Diag\\_04082\]](#page-26-0) [\[SRS\\_Diag\\_04097\]](#page-28-1) [\[SRS\\_Diag\\_04105\]](#page-39-1) [\[SRS\\_Diag\\_04109\]](#page-39-0) [\[SRS\\_Diag\\_04110\]](#page-40-1) [\[SRS\\_Diag\\_04111\]](#page-40-2) [\[SRS\\_Diag\\_04113\]](#page-41-1) [\[SRS\\_Diag\\_04124\]](#page-33-1) [\[SRS\\_Diag\\_04125\]](#page-33-0) [\[SRS\\_Diag\\_04169\]](#page-65-0) [\[SRS\\_Diag\\_04170\]](#page-65-1) [\[SRS\\_Diag\\_04171\]](#page-65-2) [\[SRS\\_Diag\\_04172\]](#page-66-0) [\[SRS\\_Diag\\_04173\]](#page-66-1) [\[SRS\\_Diag\\_04174\]](#page-67-0) [\[SRS\\_Diag\\_04192\]](#page-20-2)

[\[SRS\\_Diag\\_04204\]](#page-17-0)

[\[SRS\\_Diag\\_04211\]](#page-22-2)

[\[SRS\\_Diag\\_04202\]](#page-17-2)

**Requirement Description Satisfied by**

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

<span id="page-71-5"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-71-7"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-71-1"></span>**6.1 Deliverables of AUTOSAR**

*AUTOSAR\_SRS\_BSWGeneral.pdf*

<span id="page-71-2"></span>**6.2 Related standards and norms**

<span id="page-71-0"></span>**6 References**

<span id="page-71-3"></span>**6.2.1 ITEA-EAST**

sion 1.0 or higher

quirements (v.2013)

seq.

<span id="page-71-4"></span>**6.2.2 ISO**

72 of 73

<span id="page-71-6"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test

of implementations

1. General Requirements of Basic Software Modules:

2. Specification of the Virtual Functional Bus : *AUTOSAR\_EXP\_VFB.pdf*

3. Software Standardization Template : *AUTOSAR\_TPS\_StandardizationTemplate.pdf*

4. D1.5-General Architecture; ITEAEAST-EEA, Version 1.0; chapter 3, page 72 et

5. D2.1-Embedded Basic Software Structure Requirements; ITEAEAST-EEA, Ver-

6. D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or higher.

7. ISO 14229-1 Unified diagnostic services (UDS) Part 1: Specification and Re-

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

8. ISO 15031-5 Communication between vehicle and external equipment for emissions related diagnostics Part 5: Emissions related diagnostic services (2005-01-

9. ISO 15765-3 Diagnostics on controller area network (CAN) Part 3: Implementa-

10. ISO 15765-4 Diagnostics on controller area network (CAN) Part 4: Requirements

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

tion of unified diagnostic services (UDS on CAN) (2004-10-06)

for emissions-related systems (2005-01-04)

13)

73 of 73