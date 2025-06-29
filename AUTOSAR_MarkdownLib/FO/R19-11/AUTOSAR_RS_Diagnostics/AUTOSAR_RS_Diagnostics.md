**Document Title** Requirements on Diagnostics

**Document Change History**

• Renamed to RS Diagnostics • New requirements for CP and AP • Changed Document Status from

• New requirements for CP and AP • Structural optimization of document

• New requirements for CP and AP • Structural optimization of document

• Update of requirements tracing

• New requirments for CP and AP • Common requirements for CP and

• Merge and alignment with AP

Document ID 4: AUTOSAR\_RS\_Diagnostics

Final to published

• No content changes

• Minor corrections

requirements

AP

— AUTOSAR CONFIDENTIAL —

• Restructured document

• Restructured chapter 4 • Removed reference to HIS

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

1 of 74

**Document Identification No** 4

• –Migration of document to standard

• Parallel processing of OBD and UDS

• Independent fault memory access for

• Clarification of bootloader interaction • Interfaces for DCM communication

("RequestFileTransfer"), (Change) • Added new requirements for runtime errors and transient errors (Change)

• New requirement for processing a

management mechanisms in DEM

• Freeze Frame and Extended Data

• Link Requiriement with BSW Feature

• Updating format of requirements

TPS\_StandardizationTemplate

• Clarification of DET functionality • Formal Rework for Requirements

• Clarification of DET functionality

Document ID 4: AUTOSAR\_RS\_Diagnostics

(remove BSW04088)

• Rework of document structure

• Support of WWH-OBD (Major

• Support of UDS service \$38

• Aging of events (Change)

• OBD-specific configuration capabilities in DCM and DEM • Event de-bouncing in DEM

Record handling in DEM • Support of SAE J1939

Document

according to

Tracing

— AUTOSAR CONFIDENTIAL —

new request in DEM • New requirement for event

• Additional requirements for ISO14229-1 conformance • Parallel access for DEM

"Foundation"–

services

change)

virtual ECUs

via PDU router

2016-11-30 1.0.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

2 of 74

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Document structure reworked and

• Introduce the approach for functional

• Improvement of DEM behavior

• Added requirements for further diagnostic modules (DLT/DET)

• Remove requirement BSW04062

[SRS\_Diag\_04082] for OBDII

diagnostics of SW-Cs

• Legal disclaimer revised

• Legal disclaimer revised

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Legal Disclaimer revised

• Minor formal changes

Document ID 4: AUTOSAR\_RS\_Diagnostics

• Initial Release

— AUTOSAR CONFIDENTIAL —

• Small layout adaptations made

• Added requirement

support

extended

extended

description

2010-09-30 3.1.5

2008-08-13 3.1.1

2007-12-21 3.0.1

2007-01-24 2.1.15

2006-11-28 2.1

2006-05-16 2.0

2005-05-31 1.0

3 of 74

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 74

writing from the publisher.

**Table of Contents**

5 of 74

[1 Scope of the Document](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-10-1) 11

[3 Conventions to be used](#page-11-0) 12

[4 Requirements Specification](#page-12-0) 13

[4.1 Common Diagnostic requirements for Classic and Adaptive Platform](#page-12-1) . 13 [\[RS\\_Diag\\_04200\] Support event combination](#page-12-2) . . . . . . . . . . . . . . . 13

[\[RS\\_Diag\\_04150\] Support the primary fault memory defined by ISO](#page-12-3)

[\[RS\\_Diag\\_04214\] Support the user defined fault memories defined by](#page-13-0)

[\[RS\\_Diag\\_04068\] The diagnostic in AUTOSAR shall support event spe-](#page-13-1)

[\[RS\\_Diag\\_04225\] The diagnostic in AUTOSAR shall support event spe-](#page-14-0)

[\[RS\\_Diag\\_04115\] The optional parameter DTCSettingControlOption-](#page-14-1)

[\[RS\\_Diag\\_04164\] Independent event memories for multiple diagnostic](#page-15-0)

[\[RS\\_Diag\\_04064\] Provide configurable buffer sizes for storage of the](#page-15-1)

[\[RS\\_Diag\\_04172\] Inform external service processors about outcome of](#page-16-0)

[\[RS\\_Diag\\_04127\] Configurable record numbers and trigger options for](#page-16-1)

[\[RS\\_Diag\\_04033\] Support the upload/download services for read-](#page-17-1)

[\[RS\\_Diag\\_04119\] Handle the execution of diagnostic services according](#page-18-1)

[\[RS\\_Diag\\_04016\] Support "Busy handling" by sending a negative re-](#page-18-2)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_Diag\\_04177\] Custom diagnostic services](#page-16-2) . . . . . . . . . . . . . . 17 [\[RS\\_Diag\\_04059\] Configuration of timing parameters](#page-17-0) . . . . . . . . . . 18

[\[RS\\_Diag\\_04020\] Suppress responses to diagnostic tool requests](#page-18-0) . . . 19

[\[RS\\_Diag\\_04006\] Manage session handling](#page-19-0) . . . . . . . . . . . . . . . . 20 [\[RS\\_Diag\\_04005\] Manage Security Access level handling](#page-19-1) . . . . . . . . 20 [\[RS\\_Diag\\_04135\] Support UDS service \\$38 \(RequestFileTransfer\)](#page-20-0) . . . 21 [\[RS\\_Diag\\_04100\] Interface for logging and tracing](#page-20-1) . . . . . . . . . . . . 21 [\[RS\\_Diag\\_04098\] Interact with standard bootloader](#page-21-0) . . . . . . . . . . . 22

[ing/writing data in an ECU in an extended and manufacturer](#page-17-1)

[14229-1](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[ISO 14229-1](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[\(According to ISO 14229-1 Appendix D\)](#page-13-1) . . . . . . . . . . . . 14

[cific time base debounce counters](#page-14-0) . . . . . . . . . . . . . . . 15

[limited to GroupOfDTC](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15

[server instances \(virtual ECUs\)](#page-15-0) . . . . . . . . . . . . . . . . . 16

[events, status information and environmental data](#page-15-1) . . . . . . 16

[the final response](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17

[DTCSnapshotRecords and DTCExtendedDataRecords](#page-16-1) . . . 17

[specific diagnostic session](#page-17-1) . . . . . . . . . . . . . . . . . . . 18

[to the assigned diagnostic session](#page-18-1) . . . . . . . . . . . . . . . 19

[sponse 0x78](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

Document ID 4: AUTOSAR\_RS\_Diagnostics

[cific debounce counters to improve signal quality internally](#page-13-1)

[Record as part of UDS service ControlDTCSetting shall be](#page-14-1)

[\[RS\\_Diag\\_04159\] Control of DTC storage](#page-21-1) . . . . . . . . . . . . . . . . . 22 [\[RS\\_Diag\\_04157\] Reporting of DTCs and related data](#page-22-0) . . . . . . . . . . 23 [\[RS\\_Diag\\_04156\] Support DTCFunctionalUnit](#page-22-1) . . . . . . . . . . . . . . 23

[\[RS\\_Diag\\_04131\] Consistent event management mechanisms](#page-23-0) . . . . . 24 [\[RS\\_Diag\\_04117\] Configurable behavior for DTC deletion](#page-23-1) . . . . . . . . 24 [\[RS\\_Diag\\_04107\] Provide defensive behavior](#page-23-2) . . . . . . . . . . . . . . . 24 [\[RS\\_Diag\\_04105\] Event memory management](#page-24-0) . . . . . . . . . . . . . . 25 [\[RS\\_Diag\\_04091\] Notification about valid freeze frame data to applications](#page-24-1) 25 [\[RS\\_Diag\\_04151\] Event status handling](#page-25-0) . . . . . . . . . . . . . . . . . . 26

[modules](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[like priority and/or severity](#page-25-1) . . . . . . . . . . . . . . . . . . . 26

[FailedSinceLastClear"](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . 27

[the reported event](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28

[\[RS\\_Diag\\_04077\] Uses standard mechanisms provided by persistency](#page-22-2)

[\[RS\\_Diag\\_04071\] Process events according to their defined importance](#page-25-1)

[\[RS\\_Diag\\_04140\] Aging for UDS status bits "confirmedDTC" and "test-](#page-26-1)

[\[RS\\_Diag\\_04141\] Ability to synchronize the event data capturing with](#page-27-0)

[\[RS\\_Diag\\_04063\] Process a dedicated event identifier for each moni-](#page-32-2)

[\[RS\\_Diag\\_04148\] Provide capabilities to inform applications about diag-](#page-33-0)

[\[RS\\_Diag\\_04097\] Decentralized and modular diagnostic configuration in](#page-33-1)

[\[RS\\_Diag\\_04067\] Provide the diagnostic status information according to](#page-34-0)

[\[RS\\_Diag\\_04201\] Support a configuration to assign specific events to a](#page-35-1)

[\[RS\\_Diag\\_04180\] Process all UDS Services related to diagnostic fault](#page-35-2)

— AUTOSAR CONFIDENTIAL —

6 of 74

[\[RS\\_Diag\\_04179\] Provide interfaces for monitoring application.](#page-34-1) . . . . . 35 [\[RS\\_Diag\\_04178\] Support operation cycles according to ISO 14229-1](#page-35-0) . 36

[toring path to support an autonomous handling of different](#page-32-2)

[events/faults](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[nostic data changes](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34

[applications](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[ISO 14229-1](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[customer specific DTC](#page-35-1) . . . . . . . . . . . . . . . . . . . . . 36

[memory of ISO 14229-1 internally](#page-35-2) . . . . . . . . . . . . . . . 36

Document ID 4: AUTOSAR\_RS\_Diagnostics

[\[RS\\_Diag\\_04125\] Event debounce counter shall be configurable](#page-25-2) . . . . 26 [\[RS\\_Diag\\_04136\] Configurable "confirmed" threshold](#page-26-0) . . . . . . . . . . 27

[\[RS\\_Diag\\_04230\] Support of UDS service 0x29 \(Authentication\)](#page-27-1) . . . . 28 [\[RS\\_Diag\\_04231\] Supported client certificates](#page-28-0) . . . . . . . . . . . . . . 29 [\[RS\\_Diag\\_04232\] Access rights in client certificates](#page-28-1) . . . . . . . . . . . 29 [\[RS\\_Diag\\_04233\] Access granularity of diagnostic services](#page-29-0) . . . . . . . 30 [\[RS\\_Diag\\_04234\] Binary compatibility of white list for individual access](#page-29-1) 30 [\[RS\\_Diag\\_04235\] Client certificate validity](#page-30-0) . . . . . . . . . . . . . . . . . 31 [\[RS\\_Diag\\_04236\] Client certificate target identification](#page-30-1) . . . . . . . . . . 31 [\[RS\\_Diag\\_04237\] Client certificate evaluation](#page-30-2) . . . . . . . . . . . . . . . 31 [\[RS\\_Diag\\_04238\] Logging certificate evaluation](#page-31-0) . . . . . . . . . . . . . 32 [\[RS\\_Diag\\_04239\] Diagnostic services in deauthenticated state](#page-31-1) . . . . . 32 [\[RS\\_Diag\\_04240\] Application based authentication](#page-32-0) . . . . . . . . . . . . 33 [\[RS\\_Diag\\_04133\] Aging for event memory entries](#page-32-1) . . . . . . . . . . . . 33

[\[RS\\_Diag\\_04182\] Provide an application interface to change operation](#page-36-0)

[\[RS\\_Diag\\_04186\] Notify applications about the start or restart of an op-](#page-37-0)

[\[RS\\_Diag\\_04202\] Report DTCs getting active to the error logging mod-](#page-37-2)

[\[RS\\_Diag\\_04189\] Support a fine grained configuration for Snap-](#page-39-0)

[\[RS\\_Diag\\_04190\] Usage of internal data elements in SnapshotRecords](#page-39-1)

[\[RS\\_Diag\\_04192\] Provide the ability to handle event specific enable](#page-40-0)

[\[RS\\_Diag\\_04219\] Provide the ability to handle event specific storage](#page-40-1)

[\[RS\\_Diag\\_04195\] Chronological reporting order of the DTCs located in](#page-41-0)

[\[RS\\_Diag\\_04211\] Persistent storage of DTC status and environmental](#page-41-1)

[\[RS\\_Diag\\_04196\] UDS Service handling for all diagnostic services de-](#page-41-2)

[\[RS\\_Diag\\_04203\] Common checks on all supported UDS Services Re-](#page-42-0)

[\[RS\\_Diag\\_04198\] Process all UDS Services related to session and se-](#page-44-0)

[\[RS\\_Diag\\_04199\] Provide a configurable UDS service execution mech-](#page-44-1)

[\[RS\\_Diag\\_04208\] Inform the application about diagnostic session and](#page-45-0)

[\[RS\\_Diag\\_04218\] Support of UDS service 0x2F InputOutputControlByI-](#page-45-1)

[\[RS\\_Diag\\_04222\] Independence of clearing DTC status and system](#page-45-2)

[\[RS\\_Diag\\_04224\] Support the UDS service 0x31 \(RoutineControl\) ac-](#page-46-0)

— AUTOSAR CONFIDENTIAL —

7 of 74

[\[RS\\_Diag\\_04242\] The DoIP module shall support Vehicle Internal Testers.](#page-46-1) 47

[\[RS\\_Diag\\_04226\] Diagnostic session check](#page-42-1) . . . . . . . . . . . . . . . . 43 [\[RS\\_Diag\\_04227\] Common check for Security Access](#page-43-0) . . . . . . . . . . 44 [\[RS\\_Diag\\_04228\] Common check for Message lengths](#page-43-1) . . . . . . . . . 44 [\[RS\\_Diag\\_04197\] Clearing the user defined fault memory](#page-43-2) . . . . . . . . 44

[\[RS\\_Diag\\_04194\] ClearDTC shall be accessible for applications](#page-40-2) . . . . 41

[\[RS\\_Diag\\_04183\] Notify interested parties about event status changes](#page-36-1) . 37 [\[RS\\_Diag\\_04185\] Notify applications about the clearing of an event](#page-36-2) . . 37

[\[RS\\_Diag\\_04204\] Provide the current status of each warning indicator.](#page-37-1) . 38

[\[RS\\_Diag\\_04205\] Support of SnapshotRecords](#page-38-0) . . . . . . . . . . . . . . 39 [\[RS\\_Diag\\_04206\] Support of ExtendedDataRecords](#page-38-1) . . . . . . . . . . . 39

[cycles states](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[eration cycle](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[ule/system](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[shotRecords and ExtendedDataRecords](#page-39-0) . . . . . . . . . . . 40

[and ExtendedDataRecords](#page-39-1) . . . . . . . . . . . . . . . . . . . 40

[conditions](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[conditions](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[the configured event memory](#page-41-0) . . . . . . . . . . . . . . . . . . 42

[data](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[fined in ISO 14229-2](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . 42

[quests](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[curity management of ISO 14229 internally](#page-44-0) . . . . . . . . . . 45

[cessed or not](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[diagnostic security level changes on each tester connection.](#page-45-0) 46

[Dentifier](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[degradation](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[cording to ISO 14229-1](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47

Document ID 4: AUTOSAR\_RS\_Diagnostics

[anism at runtime to decide if a UDS request shall be pro-](#page-44-1)

[4.2 Diagnostic requirements for the Classic Platform](#page-47-0) . . . . . . . . . . . . 48 [4.2.1 Functional Requirements](#page-47-1) . . . . . . . . . . . . . . . . . . . . 48 [\[RS\\_Diag\\_04213\] Support the mirror fault memory defined by ISO](#page-47-2)

[\[RS\\_Diag\\_04112\] The DEM module shall support DTCs according](#page-47-3)

[\[RS\\_Diag\\_04057\] Classification of events for series production,](#page-49-3)

[\[RS\\_Diag\\_04124\] Store the current debounce counter value non-](#page-50-0)

[\[RS\\_Diag\\_04109\] Provide an interface to retrieve the number of](#page-52-0)

[\[RS\\_Diag\\_04241\] Support for unsupported SAE J1939 DM-](#page-54-0)

[\[RS\\_Diag\\_04155\] Notify applications and BSW modules about up-](#page-55-0)

[\[RS\\_Diag\\_04215\] Support of UDS service ReadDataByPeriodicI-](#page-55-2)

[\[RS\\_Diag\\_04217\] Adding the Lamp status pertinent to a specific](#page-56-0)

[\[RS\\_Diag\\_04165\] Triggering of multiple events upon a master](#page-56-1)

[\[RS\\_Diag\\_04031\] Notify the Function Inhibition Manager \(FIM\)](#page-57-0)

— AUTOSAR CONFIDENTIAL —

8 of 74

[\[RS\\_Diag\\_04220\] Support DTCs suppression](#page-57-1) . . . . . . . . . . . . 58

[\[RS\\_Diag\\_04118\] Optionally support event displacement](#page-50-1) . . . . . 51 [\[RS\\_Diag\\_04123\] Harmonized Driving//WarmUp cycles](#page-51-0) . . . . . . 52 [\[RS\\_Diag\\_04093\] Memory overflow indication](#page-51-1) . . . . . . . . . . . . 52

[\[RS\\_Diag\\_04126\] Configurable suppression of events](#page-52-1) . . . . . . . 53 [\[RS\\_Diag\\_04110\] SAE J1939 lamp status](#page-52-2) . . . . . . . . . . . . . . 53 [\[RS\\_Diag\\_04111\] SAE J1939 Expanded-FreezeFrame](#page-53-0) . . . . . . . 54 [\[RS\\_Diag\\_04113\] Support a set of SAE J1939 DM-messages](#page-53-1) . . . 54

[\[RS\\_Diag\\_04137\] Definition of replacement failure](#page-54-1) . . . . . . . . . 55

[\[RS\\_Diag\\_04160\] ResponseOnEvent according to ISO 14229-1](#page-55-1) . 56

[\[RS\\_Diag\\_04139\] Support subfunction 0x42 of UDS service 0x19](#page-47-4) 48 [\[RS\\_Diag\\_04129\] Provide OBD-specific configuration capabilities](#page-48-0) . 49 [\[RS\\_Diag\\_04163\] Parallel OBD and UDS processing](#page-48-1) . . . . . . . . 49 [\[RS\\_Diag\\_04161\] Provide support for the ASMIP algorithm](#page-49-0) . . . . 50 [4.2.2 Fault Memory Management](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 [\[RS\\_Diag\\_04002\] The Diagnostic event \(fault\) management shall](#page-49-2)

[14229-1](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . 48

[to SAE J1939](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . 48

[be established as Basic SW Module](#page-49-2) . . . . . . . . . 50

[OBD and expert usage](#page-49-3) . . . . . . . . . . . . . . . . . 50

[volatile to over a powerdown cycle](#page-50-0) . . . . . . . . . . 51

[event memory entries](#page-52-0) . . . . . . . . . . . . . . . . . 53

[messages](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55

[dates of event related data](#page-55-0) . . . . . . . . . . . . . . . 56

[dentifier \(0x2A\)](#page-55-2) . . . . . . . . . . . . . . . . . . . . . 56

[shall be codified in the same format of DM31](#page-56-0) . . . . 57

[event is reported](#page-56-1) . . . . . . . . . . . . . . . . . . . . 57

[them according to the SW components dependencies](#page-57-0) 58

Document ID 4: AUTOSAR\_RS\_Diagnostics

[Fault Event/DTC available as DemInternalDataClass](#page-56-0)

[upon changes of the event status in order to process](#page-57-0)

[\[RS\\_Diag\\_04221\] In-Use-Monitor Performance Ratio indicates](#page-57-2)

[4.2.3 Diagnostic Communication](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [\[RS\\_Diag\\_04007\] Provide a diagnostic service handling for the ap-](#page-59-1)

[\[RS\\_Diag\\_04032\] Different diagnostic addresses shall be sup-](#page-60-0)

[\[RS\\_Diag\\_04024\] Access and handle specific data elements and](#page-61-0)

[\[RS\\_Diag\\_04019\] Provide confirmation after transmit diagnostic re-](#page-61-2)

[\[RS\\_Diag\\_04120\] Support a predefined AddressAndLengthFor-](#page-62-0)

[\[RS\\_Diag\\_04121\] Provide the handling of service DynamicallyDe-](#page-62-1)

[\[RS\\_Diag\\_04011\] Provide diagnostic state information to applica-](#page-63-1)

[\[RS\\_Diag\\_04147\] Communication with the transport layers to re-](#page-64-0)

[\[RS\\_Diag\\_04243\] Update of constant parameters through diagnos-](#page-64-1)

[4.2.4 Function Inhibition Manager \(FIM\)](#page-65-0) . . . . . . . . . . . . . . . 66 [4.3 Diagnostic requirements for the Adaptive Platform](#page-65-1) . . . . . . . . . . . 66 [\[RS\\_Diag\\_04166\] Several tester conversations in parallel with assigned](#page-65-2)

[\[RS\\_Diag\\_04209\] Pseudo parallel client interaction according to ISO](#page-65-3) . . 66 [\[RS\\_Diag\\_04210\] Fully parallel client interaction](#page-66-0) . . . . . . . . . . . . . 67 [\[RS\\_Diag\\_04167\] Conversation preemption/abortion](#page-66-1) . . . . . . . . . . . 67 [\[RS\\_Diag\\_04168\] Adding of user-defined transport layers](#page-66-2) . . . . . . . . 67

[\[RS\\_Diag\\_04169\] Provide an interface for external UDS service proces-](#page-67-0)

[\[RS\\_Diag\\_04170\] Provide connection specific meta information to ex-](#page-67-1)

[\[RS\\_Diag\\_04171\] Synchronous and asynchronous interaction with ex-](#page-68-0)

— AUTOSAR CONFIDENTIAL —

9 of 74

[\[RS\\_Diag\\_04223\] Support Snapshot Records data pre-storage](#page-58-0) . . 59 [4.2.2.1 DTC and event-related data](#page-58-1) . . . . . . . . . . . . . . 59

[\[RS\\_Diag\\_04021\] Handling of different diagnostic sessions in parallel](#page-59-2) 60

[\[RS\\_Diag\\_04058\] Ability to access different event memories](#page-60-1) . . . 61

[\[RS\\_Diag\\_04015\] Timing handling according to ISO15765-3](#page-61-1) . . . 62

[\[RS\\_Diag\\_04153\] Support generic connections](#page-63-0) . . . . . . . . . . . 64

[\[RS\\_Diag\\_04003\] Network independent design](#page-63-2) . . . . . . . . . . . 64

[how often the OBD system monitors particular com](#page-57-2)[ponents, compared to the amount of the vehicle op-](#page-57-2)

[\[RS\\_Diag\\_04162\] Parallel fault memory access](#page-58-2) . . . . . . 59

[eration](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[plications involved in diagnostic functionality](#page-59-1) . . . . . 60

[ported by multiple \(physical\) channels](#page-60-0) . . . . . . . . 61

[tool](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[sponses to the application](#page-61-2) . . . . . . . . . . . . . . . 62

[matIdentifier](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63

[fineDataIdentifier according to ISO 14229-1](#page-62-1) . . . . . 63

[tions](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[ceive and send diagnostic data](#page-64-0) . . . . . . . . . . . . 65

[tics](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[priorities](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[sors.](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[ternal service processors](#page-67-1) . . . . . . . . . . . . . . . . . . . . 68

[ternal service processors](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69

Document ID 4: AUTOSAR\_RS\_Diagnostics

[data element groups if requested by an external scan](#page-61-0)

[\[RS\\_Diag\\_04173\] Different signature types, when delegating processing](#page-68-1)

[5 Requirements Tracing](#page-70-1) 71

[6 References](#page-72-0) 73

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

10 of 74

[6.1 Deliverables of AUTOSAR](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [6.2 Related standards and norms](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . 73 [6.2.1 ITEA-EAST](#page-72-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [6.2.2 ISO](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[\[RS\\_Diag\\_04174\] Provide SA and TA to external service processors](#page-69-0) . . 70 [\[RS\\_Diag\\_04216\] Support for multiple Diagnostic Server Instances](#page-69-1) . . . 70 [4.4 Configuration](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[of UDS service to the application](#page-68-1) . . . . . . . . . . . . . . . . 69

<span id="page-10-0"></span>**1 Scope of the Document**

be given to related work groups.

considered in this specification

this specification

are to be specified

11 of 74

specific to Classic Platform and Adaptive Platform.

<span id="page-10-1"></span>**2 Acronyms and Abbreviations**

Dem Diagnostic Event Manager

DM Diagnostic Management

DID Diagnostic Identifier

CAN Controller Area Network (communication bus)

**Abbreviation / Acronym: Description:**

This document specifies system requirements of AUTOSAR Diagnostic. It is meant to be independent of any particular implementation and it contains foundation requirements, common to AUTOSAR Classic and Adaptive Platform, as well as requirements

In the Classic Platform chapter the handling of the legislated OBD and enhanced Diagnostics shall be achieved. As far as possible the set of diagnostic basic software elements should consist of already existing elements of modules of automotive software. Only in case of good reasons valid elements of basic software should be part of the set. If such the definition of these valid elements is not part of this work package. Nevertheless the information about basic software elements additionally required shall

In the Adaptive Platform chapter, some constraints should be notify related to the Adaptive environment: - only support for Ethernet as physical communication infrastructure will be provided, and no other typical bus communication is planned for release 1.0; on these grounds, all classical SRS Diagnostics requirements referring to standards (i.e. J1939) considering other bus protocols (i.e. FlexRay, CAN .. ) were not

- due to insufficient information about the car domains where the AUTOSAR Adaptive Platform will apply, OBD protocol (standardized as ISO 15031) is also not subject of

- Release 1.0 of AUTOSAR Adaptive Platform is planned to be a learning environment for future development as a consequence its interfaces are described with ICC1 (Interface Conformance Class) granularity level, meaning that no internal DM interfaces

DoIP Diagnostic over IP - transport protocol for diagnostic services standardized as ISO 13400

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

DTC Diagnostic Trouble Code

ECU Electronic Control Unit

RTE Runtime Environment

<span id="page-11-0"></span>**3 Conventions to be used**

they are used modifies the force of these words.

specification.

12 of 74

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

SWC Software Component (could refer either to Classic Platform SW-C or to Adaptive Platform SW-C)

UDS Unified Diagnostic Specification standardized as ISO 14229

**Table 2.1: table:acronyms**

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY" and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in which

• SHALL: This word means that the definition is an absolute requirement of the

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

• MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

• SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the

Document ID 4: AUTOSAR\_RS\_Diagnostics

— AUTOSAR CONFIDENTIAL —

0x22 for Read Data by Identifier service

0x2E for Write to Non-Volatile memory service

full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to inter operate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to inter operate with another implementation, which does not

include the option (except, of course, for the feature the option provides).

<span id="page-12-1"></span>**4.1 Common Diagnostic requirements for Classic and Adaptive**

*Description:* The diagnostic in AUTOSAR shall allow combining several individual events to

<span id="page-12-3"></span>**[RS\_Diag\_04150] Support the primary fault memory defined by ISO 14229-1** d

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

Improved clustering and judging of events/faults. Several internal hardware faults of an electronic control unit can be mapped onto a single "ECU internal"

failure to reduce the number of Diagnostic Trouble Codes shown to the

<span id="page-12-0"></span>**4 Requirements Specification**

<span id="page-12-2"></span>**[RS\_Diag\_04200] Support event combination** d

trigger a single DTC.

technician in the service workshop.

*Rationale:* Advanced fault analysis

different course.

this label.

**Platform**

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Use Case:*

13 of 74

*Description:* The diagnostic in AUTOSAR shall support the primary fault memory defined by

*Use Case:* The primary fault memory is used to store fault information that is related to

<span id="page-13-0"></span>**[RS\_Diag\_04214] Support the user defined fault memories defined by ISO 14229-**

*Description:* The diagnostic in AUTOSAR shall support the user defined fault memories

<span id="page-13-1"></span>**[RS\_Diag\_04068] The diagnostic in AUTOSAR shall support event specific debounce counters to improve signal quality internally (According to ISO 14229-1**

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

The following types of debounce mechanisms shall be supported: The diagnostic in AUTOSAR module shall provide the ability to configure the jump behavior including jump up and jump down threshold value of the debounce counter in case of pre-passed or pre-failed event reporting. If failure detection jitters (e.g. sporadically reported pre-passed events), failure detection must not be delayed or prevented. The provision of jumping behavior of the debounce counter shall ensure the failure detection time because debouncing always starts from a defined starting point.This type of counters can be managed

relevant for workshops or repairing the vehicle.

defects in the vehicle and helps the workshops to identify the fault and repair it.

User defined fault memories are used by OEM and Tier1 during development or for storing warranty relevant information inside. This information is not

*Type:* Valid

*AppliesTo:* CP, AP

–

*Supporting Material:*

*Use Case:*

*Supporting Material:*

**1** d

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

**Appendix D)** d

*Description:*

14 of 74

ISO 14229-1.

*Rationale:* Storage of fault information for workshops.

*Dependencies:* Production line, garage after reparation,...

defined by ISO 14229-1. *Rationale:* Independent storage of fault information.

ISO 14229-1 v.2013

either internally or externally.

4

<span id="page-14-0"></span>**[RS\_Diag\_04225] The diagnostic in AUTOSAR shall support event specific time**

for event classification and status management.

for event classification and status management.

**[RS\_Diag\_04115] The optional parameter DTCSettingControlOptionRecord as**

*Rationale:* Currently, no other use case for parameter DTCSettingControlOptionRecord is

*Use Case:* Fault storage is activated and deactivated for one specific DTC or for all DTCs.

5

— AUTOSAR CONFIDENTIAL —

**part of UDS service ControlDTCSetting shall be limited to GroupOfDTC** d

ISO14229-1 does not specify how the parameter

the parameter shall be limited to GroupOfDTC.

known than the usage for GroupOfDTC.

All applications and system modules can report events. The diagnostic module processes all these events and is able to provide a central de-bounce behavior

The diagnostic in AUTOSAR shall support event specific time base debounce counters. The time based debouncing use a configurable time instead of counter threshold. The time is reloaded and running after the last monitor result/event status is different to the previous. After the time is exceeded the event has qualified.This type of counters can be managed either internally or

All applications and system modules can report events. The diagnostic module processes all these events and is able to provide a central de-bounce behavior

DTCSettingControlOptionRecord needs to be used. Therefore, the usage of

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* Advanced fault analysis

–

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

externally.

*Rationale:* Advanced fault analysis

–

<span id="page-14-1"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

15 of 74

*AppliesTo:* CP, AP

**base debounce counters** d

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

4

**[RS\_Diag\_04164] Independent event memories for multiple diagnostic server in-**

*Description:* The diagnostic in AUTOSAR shall provide multiple sets of independent event

**[RS\_Diag\_04064] Provide configurable buffer sizes for storage of the events, sta-**

from the number of events or event related data size.

*Use Case:* In case of large systems with many events a selection of events shall take place to fulfill NVRAM / RAM constraints of smaller processors.

5

— AUTOSAR CONFIDENTIAL —

*Rationale:* Individual assignment of fault memories to dedicated diagnostic servers.

memories that can store information independently from each other.

ECUs with multiple independent diagnostic servers. Common faults of the host ECU shall be stored in each of the virtual ECU which is affected by such a fault. Common faults need to be stored in each virtual ECU to ensure that storing and clearing of fault entries has no or little side-effects with the information

This use-case assumes that the cost to store a common fault in multiple event memory entries is accepted because sharing of a single event memory entry

Diagnostic in AUTOSAR shall provide configurable buffer sizes to store events, status information and environmental data. Due to resource limitation, only a few of the possible event related data is stored in the ECU. The system designer shall be able to dedicate an amount of non-volatile memory to be

Storage of all event related data is not feasible due to the amount of required memory. This configurable buffer sizes allow to dedicate memory independent

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Dependencies:* –

<span id="page-15-0"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

**stances (virtual ECUs)** d

*Type:* Valid

*AppliesTo:* CP, AP

–

**tus information and environmental data** d

*Dependencies:* –

<span id="page-15-1"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

ISO14229-1 v.2013

stored in other virtual ECUs.

may have unintended side-effects.

used for fault memory storage.

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

16 of 74

4

**[RS\_Diag\_04172] Inform external service processors about outcome of the final**

<span id="page-16-1"></span>**[RS\_Diag\_04127] Configurable record numbers and trigger options for DTC-**

*Use Case:* Flexible handling of DTCSnapshotRecords and DTCExtendedDataRecords

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

successfully sent out or not.

*Use Case:* Flexibility for service processor implementations.

**SnapshotRecords and DTCExtendedDataRecords** d

and DTCExtendedDataRecords.

For each UDS service which diagnostic in AUTOSAR delegates to a application for processing, it shall inform the application, whether a response has been

For long running service processing, which delegate the processing to separate threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

The diagnostic in AUTOSAR module shall provide the capability to configure record numbers and trigger options for the storage of DTCSnapshotRecords

*Dependencies:* –

<span id="page-16-0"></span>c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Description:*

*Supporting Material:*

17 of 74

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-67-0)

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Rationale:* Advanced fault analysis

–

<span id="page-16-2"></span>**[RS\_Diag\_04177] Custom diagnostic services** d

*Supporting Material:*

**response** d

*Description:*

*Rationale:*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* [RS\_DEXT\_00047]

*Rationale:*

*Use Case:*

<span id="page-17-0"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Description:*

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

c*[\(RS\\_Main\\_00011,](#page-70-2) [RS\\_Main\\_00260\)](#page-71-0)*

*Dependencies:* –

*Supporting Material:*

*Description:*

18 of 74

*Description:* The diagnostic in AUTOSAR shall support the configuration of custom

In some cases diagnostic services beyond the set of services standardized in

Most of the services that are in ISO 14229-1 and are also specified by AUTOSAR. Modifying the existing services behavior or adding customized behavior to existing services (e.g. not having session P2 timing values in the positive response to diagnostic session control or adding specific services such

Every physical layer requires specific timing parameter values therefore it is necessary to include the ability to configure the timing constraints depending on the used network. The timing parameters are set to default values when a

communication starts and shall be changeable at runtime.

<span id="page-17-1"></span>**[RS\_Diag\_04033] Support the upload/download services for reading/writing data**

The diagnostic in AUTOSAR shall support the UDS services

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

RequestDownload, RequestUpload, TransferData, RequestTransferExit (0x34-0x37) according to ISO 14229-1:2013. Note that in the Classic Platform these services are usually also implemented inside the bootloader which is out

**in an ECU in an extended and manufacturer specific diagnostic session** d

*Use Case:* The diagnostic communication can be done at different networks (e.g.

diagnostic services.

ISO 14229-1 are needed.

as "data log" services).

**[RS\_Diag\_04059] Configuration of timing parameters** d

CAN/LIN/FlexRay/Ethernet).

of scope of this requirement. *Rationale:* Provide means to upload and download data blocks.

*Rationale:* Usability with different networks.

4

evaluation or verification purposes.

<span id="page-18-0"></span>**[RS\_Diag\_04020] Suppress responses to diagnostic tool requests** d

The diagnostic in AUTOSAR shall support the

*Rationale:* The tester is not interested in the positive response in certain situations. It prevents bus burst as result of a functional request.

without normal bus communication and DTC setting switched off.

**[RS\_Diag\_04119] Handle the execution of diagnostic services according to the**

*Use Case:* Deactivation of fault management and normal communication during ECU

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

If a diagnostic session transition occurs (initiated by UDS Service 0x10), the diagnostic in AUTOSAR shall only maintain active diagnostic functionality if supported in the new session and if not prohibited by security access.

ISO14229-1 v.2013

14229-1:2013.

ISO14229-1 v.2013

*Rationale:* No interruption of diagnostic functionality

ISO14229-1 v.2013

reprogramming

Downloading configuration or application data during end of line or

development. Another use case is uploading data blocks from the ECU for

suppressPosRspMsgIndicationBit and the defined behavior according to ISO

In most cases, the positive responses are not relevant for functional requests to set the vehicle in a certain state. This can be a sequence of service 0x85, 0x28 and functional 0x3E during reprogramming to keep the vehicle in a 'silent' state

*Use Case:*

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Description:*

*Use Case:*

*Dependencies: Supporting Material:*

<span id="page-18-1"></span>c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP, AP

*Description:*

*Dependencies: Supporting Material:*

<span id="page-18-2"></span>c*[\(RS\\_Main\\_00011\)](#page-70-2)*

19 of 74

*Type:* Valid

*AppliesTo:* CP, AP

**assigned diagnostic session** d

*AppliesTo:* CP, AP

**[RS\_Diag\_04016] Support "Busy handling" by sending a negative response 0x78**

*Description:* The diagnostic in AUTOSAR shall provide the sending of the negative response

*Rationale:* Ensure a steady and save communication link and guarantee specified timing

*Use Case:* When an application cannot provide the response in the protocol specific time

0x78 in order get more time to build up the final positive or negative response.

The diagnostic in AUTOSAR shall support the transition from a default session to any other session, also back to the default session. (A diagnostic session

Some diagnostic services are not available in the default session. Therefore it is necessary to have information about the current session and no service which is connected to a non default session will be processed in the default

Special services need a different session than the default session, e.g. Reduction of communication traffic on the network in order to get more

The diagnostic in AUTOSAR shall manage the handling of the UDS-service 0x27 (SecurityAccess) and also the Security level handling. The accessibility of the services (service identifier) in the actual security level shall be checked.

Document ID 4: AUTOSAR\_RS\_Diagnostics

Some diagnostic services are in dependence to a security access level. Therefore it is necessary to have information about the current level and no service which is restricted by security will be processed without authorization.

5

— AUTOSAR CONFIDENTIAL —

performance for the flash programming.

*Dependencies:* [\[RS\\_Diag\\_04005\]](#page-19-1) SecurityAccess level handling

<span id="page-19-1"></span>**[RS\_Diag\_04005] Manage Security Access level handling** d

enables a specific set of diagnostic services and/or functionality).

d

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

20 of 74

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*Type:* Valid

*AppliesTo:* CP, AP

conditions.

ISO14229-1 v.2013

<span id="page-19-0"></span>**[RS\_Diag\_04006] Manage session handling** d

session.

–

4

The requestFileTransfer service is used by the client to initiate a file data transfer from either the client to the server or from the server to the client (download or upload). Additionally, this service has capabilities to retrieve

The diagnostic in AUTOSAR shall provide an interface for DLT to transport log and trace data using a diagnostic service. Logging and tracing data are sent via this service and control requests from the logging and tracing modules are

For this purpose the ResponseOnEvent service is implemented. The diagnostic in AUTOSAR should provide an interface for DLT to send data and receive

Logging and trace needs an interface to send LogAndTrace data out of the ECU. A bus independent access to the ECU over standardized diagnostic is provided. This is available during production phase and provides a secured

Because log and trace messages are event triggered and the storage on the

Document ID 4: AUTOSAR\_RS\_Diagnostics

ECU is limited, these messages must be sent when they occur.

5

— AUTOSAR CONFIDENTIAL —

• Transmitting log and trace data during a diagnostic session • Advanced Diagnostic Tracing, optional via telematics services

*Use Case:* Not all diagnostic services are allowed in each security level.

<span id="page-20-0"></span>**[RS\_Diag\_04135] Support UDS service \$38 (RequestFileTransfer)** d

*Description:* The diagnostic in AUTOSAR shall support UDS service 0x38

information about the file system *Use Case:* Upload of files (e.g. data files, graphics, navigation data...)

*Dependencies:* [\[RS\\_Diag\\_04059\]](#page-17-0) Configuration of timing parameter

ISO 14229-1 v.2013

<span id="page-20-1"></span>**[RS\_Diag\_04100] Interface for logging and tracing** d

received.

control requests.

session control.

("RequestFileTransfer").

*AppliesTo:* CP, AP

–

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

21 of 74

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*Type:* Valid

*AppliesTo:* CP, AP

4

Integration of a standard bootloader into the AUTOSAR architecture. • If the diagnostic in AUTOSAR is requested to change into the

programming session (\$1002), it shall either send the final response and then activate the bootloader or it shall not send the final response and activate the bootloader where the activate the bootloader and the final response shall be sent by the bootloader (according HIS [FL-504]).

• The diagnostic in AUTOSAR shall be able to check environmental conditions (e.g. engine speed) before activating the bootloader.

• The diagnostic in AUTOSAR shall provide a configurable NRC 0x78 (RCRRP, retrigger the timeout supervision of the diagnostic client)

response during transition to the bootloader.

*Description:* The diagnostic in AUTOSAR shall support control of DTC storage via UDS

*Use Case:* No DTCs storage when functional communication is deactivated during ECU

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* Bootloader concept has to be standardized within AUTOSAR.

*Use Case:* Usage of "off-the-shelf" bootloader

<span id="page-21-1"></span>**[RS\_Diag\_04159] Control of DTC storage** d

service 0x85. *Rationale:* Avoiding unwanted storage of DTCs.

reprogramming.

–

*AppliesTo:* CP, AP

–

<span id="page-21-0"></span>**[RS\_Diag\_04098] Interact with standard bootloader** d

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

22 of 74

*Supporting Material:*

*Supporting Material:*

*Description:*

4

*Description:* The diagnostic in AUTOSAR shall provide the reporting of DTCs and related

*Description:* The diagnostic in AUTOSAR shall support DTCFunctionalUnit according to ISO

**[RS\_Diag\_04077] Uses standard mechanisms provided by persistency modules**

*Use Case:* Triggered data storage during normal ECU operation to avoid loss of volatile

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-22-2"></span>c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid *Description:* –

*AppliesTo:* CP, AP

*Supporting Material:*

d

23 of 74

*Supporting Material:*

–

data.

–

<span id="page-22-0"></span>**[RS\_Diag\_04157] Reporting of DTCs and related data** d

*Rationale:* Report failure memory data to the requester. *Use Case:* All services reporting fault memory data.

<span id="page-22-1"></span>**[RS\_Diag\_04156] Support DTCFunctionalUnit** d

14229-1. *Rationale:* Compliance to ISO 14229-1. *Use Case:* OEM-specific use of DTCs.

–

*Rationale:* Non volatile data storage

data / event information.

4

**[RS\_Diag\_04131] Consistent event management mechanisms** d

management mechanisms. *Rationale:* Ensure identical event management behavior.

<span id="page-23-1"></span>**[RS\_Diag\_04117] Configurable behavior for DTC deletion** d

ClearAllDTCs.

<span id="page-23-2"></span>**[RS\_Diag\_04107] Provide defensive behavior** d

*Use Case:* Fault memory could have been corrupted

*Rationale:* OEM specific behavior

–

*Description:* All memory locations except mirror memory shall use the same event

Usually, only ClearAllDTCs is used for the deletion of DTCs. Therefore, a configurable behavior which optionally limits the deletion of DTCs to

*Use Case:* Allow only ClearAllDTCs and therefore optimization of ClearDTC behavior.

*Description:* For safety-related applications, the diagnostic in AUTOSAR shall ensure data integrity of fault information stored in non-volatile memory.

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* Error protection of fault memory is needed for safety-related applications

*Dependencies:* –

*Type:* Valid

*Use Case:* – *AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*Supporting Material:*

*Description:*

*Supporting Material:*

24 of 74

–

<span id="page-23-0"></span>c*[\(RS\\_Main\\_00130,](#page-70-3) [RS\\_Main\\_00440\)](#page-72-5)*

–

*Supporting Material:*

4

Use the optional CRC and redundancy capabilities provided by the AUTOSAR persistency modules for stored fault memory blocks. Only blocks assigned to error events of high severity can be protected. These blocks can be stored in non-volatile memory when the error event is confirmed (before shutdown of the

The diagnostic in AUTOSAR shall be able to handle valid events, update existing event memory entries or replace events in case of a full event memory. The processing is triggered externally (e.g. by the reported event status) or

depends on internal information (e.g. value of debounce counter

<span id="page-24-1"></span>**[RS\_Diag\_04091] Notification about valid freeze frame data to applications** d

*Use Case:* The information provided by this functionality is needed by modules like a

5

— AUTOSAR CONFIDENTIAL —

freeze frame is stored in the event memory.

special 'Diagnostic active response handler'.

The diagnostic in AUTOSAR shall be enabled to notify other applications (or system modules) about valid freeze frame data (e.g. time stamp). If this functionality is configured for an event, it shall be executed every time a valid

Additionally this functionality provides a simple way for providing this data to other components (every time valid data is available) to avoild cyclic polling.

Document ID 4: AUTOSAR\_RS\_Diagnostics

Providing freeze frame data (like time stamp) to applications or system

*AppliesTo:* CP, AP

ECU)

<span id="page-24-0"></span>**[RS\_Diag\_04105] Event memory management** d

*Rationale:* Support of fault storage and analysis *Use Case:* Support of fault storage and analysis

ISO 14229-1 v.2013

modules.

\timer,occurrence counter, ...)

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

25 of 74

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-72-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

*Supporting Material:*

4

*Use Case:* Evaluation of monitor results and deriving corresponding actions from them

<span id="page-25-1"></span>**[RS\_Diag\_04071] Process events according to their defined importance like pri-**

• Healed events can be overwritten;

<span id="page-25-2"></span>**[RS\_Diag\_04125] Event debounce counter shall be configurable** d

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

events.

*Use Case:* Improved clustering and judging of events.

ISO14229-1 v.2013

The events shall be sorted or assigned to a specific priority (e.g. Severity Mask

• Privileged storing in case of Event Buffer filled up with less privileged

- ISO14229-1 v.2013,Annex D3) representing their importance like:

*Supporting Material:*

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

–

*Rationale:* ISO14229-1 v.2013

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

**ority and/or severity** d

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*Supporting Material:*

*Description:*

*Supporting Material:*

26 of 74

–

<span id="page-25-0"></span>**[RS\_Diag\_04151] Event status handling** d

*Description:* Diagnostics shall support event status handling. *Rationale:* Support OEM specific event status handling

4

*Description:* The diagnostic in AUTOSAR shall support a postbuild configurable "confirmed"

<span id="page-26-1"></span>**[RS\_Diag\_04140] Aging for UDS status bits "confirmedDTC" and "test-**

5

— AUTOSAR CONFIDENTIAL —

The diagnostic in AUTOSAR shall provide the capability to age both the confirmedDTC bit and the testFailedSinceLastClear bit after a configurable number of aging cycles has been reached. The value at which each bit is aged

Document ID 4: AUTOSAR\_RS\_Diagnostics

Support different legislated requirements in different markets (US/EURO). For the US market the MIL and the ConfirmedDTC is activated after 2 DCY

For the EUR market the MIL and the ConfirmedDTC is activated after 3 DCY

ControlDTCSetting is set to "disabled".

informed to restart the event detection.

informed to restart the event detection.

*Rationale:* Flexible usage of internal debouncing

**[RS\_Diag\_04136] Configurable "confirmed" threshold** d

*Rationale:* Flexible usage of local legislated requirements.

may be different between the two.

–

threshold.

(Driving Cycles).

(Driving Cycles).

It shall be configurable if the debounce counter shall be frozen or reset, when at

In case of switching the enable conditions to "fulfilled" the monitor needs to be

In case of switching ControlDTCSetting to "re-enabled" the monitor needs to be

least one enable condition for the event is set to "not fulfilled" or when

*Description:*

*Use Case:* – *AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-26-0"></span>c*[\(RS\\_Main\\_00420\)](#page-72-4)*

*Type:* Valid

*AppliesTo:* CP, AP

**FailedSinceLastClear"** d

*Type:* Valid

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

27 of 74

4

<span id="page-27-0"></span>**[RS\_Diag\_04141] Ability to synchronize the event data capturing with the re-**

The diagnostics in AUTOSAR shall be able to detect which reported event initiated the data capturing. For extended data records it shall be possible to store data related with the reported event and for snapshot record capturing the

Reported failed events shall store information such as an exact time stamp or

asynchronously captured, multiple of such failures might have occurred and it is

Diagnostics in AUTOSAR shall support the ISO 14229-1:2018 service 0x29 Authentication with sub-functions for "Authentication with PKI Certificate Exchange (APCE)" to grant access to diagnostic services. The service shall be

The authentication service provides a standardized way in authenticating a tester and ECU and grant access to diagnostic services depending on the

diagnostic services that are explicitly allowed to be executed for a repair shop.

Document ID 4: AUTOSAR\_RS\_Diagnostics

implemented as internal service (in the BSW) without interaction with

*Use Case:* A repair shop diagnostic tester authenticates with an ECU to gain access to

5

— AUTOSAR CONFIDENTIAL —

information which call has caused the triggering shall be provided.

captured it is unclear, to which reported event the data is stored.

unclear to which reported event the data needs to be provided.

PDU ID of a failed communication. Until the point in time the data is

*Rationale:* If events are reported with high frequency, at the point in time the data is

<span id="page-27-1"></span>**[RS\_Diag\_04230] Support of UDS service 0x29 (Authentication)** d

applications over middleware.

certificate content.

*Rationale:* – *Use Case:* – *AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

**ported event** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

28 of 74

–

*Supporting Material:*

4

Concept 636 "Security Extensions" - C5, ISO14229-1:2018 Authentication

Diagnostics in AUTOSAR shall support the client certificate formats CVC and X.509 in service 0x29 diagnostic requests. The supported certificate type shall

Only the subset of common known and used client certificate types shall be accepted by diagnostics in AUTOSAR. This allows a standardized handling and

The client certificate extensions shall contain well-defined data with diagnostic

For role based access rights, the ECU maintains information about diagnostic services allowed to be executed if the tester has gained authentication in that role. The valid client certificate sets the tester into that role. Certificates can

For dynamic access rights, the certificate contains a whitelist of allowed diagnostic services to be executed. The white list access shall allow wildcards on PDU level. Both access right types can be active at any point in time and a

The structured data layout of the certificate's access rights content shall be

Document ID 4: AUTOSAR\_RS\_Diagnostics

access rights. The following access rights types shall be available:

contain multiple roles to be active at the same point in time.

5

— AUTOSAR CONFIDENTIAL —

*AppliesTo:* CP, AP

Service 0x29

<span id="page-28-0"></span>**[RS\_Diag\_04231] Supported client certificates** d

be configurable.

evaluation of certificates and content.

Concept 636 "Security Extensions"

• Role based access rights • Dynamic access rights

logical 'Or' operation shall be applied.

specified by AUTOSAR.

<span id="page-28-1"></span>**[RS\_Diag\_04232] Access rights in client certificates** d

*Use Case:* The OEM PKI issues a certificate for a repair shop diagnostic tester. The diagnostic tester and authenticates itself with the ECU.

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

29 of 74

4

*Use Case:* The OEM PKI issues a certificate for a repair shop with role based or individual

access rights for diagnostic services.

Concept 636 "Security Extensions"

<span id="page-29-0"></span>**[RS\_Diag\_04233] Access granularity of diagnostic services** d

• service Id and sub-function (SF)

current dynamic access rights (white list).

Concept 636 "Security Extensions"

• service ID (SID)

• data identifier (DID) • routine identifier (RID).

Only well-defined client certificate shall be accepted by diagnostics in AUTOSAR that allows a standardized handling and evaluation of certificates

Certificates provide role based and individual access rights definition. Diagnostics in AUTOSAR shall provide a diagnostic service access right by evaluation properties of services to be executed in the following order:

A service can be executed, if any of the above properties is part of the role or

A definition is required how, the diagnostic service is identified to be executed.

Especially the level of granularity is important to reduce the resource consumption to a minimum. The SID check is very coarse but efficient, for services with sub-function the sub-function can be taken into account. Further

services with DIDs and RIDs are identified by this identifier only.

*Use Case:* An authentication state allows to execute any ECU reset service, is restricted to extended session, allows 5 DIDs and one RID to be executed.

**[RS\_Diag\_04234] Binary compatibility of white list for individual access** d

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

30 of 74

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-29-1"></span>c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

and content.

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Supporting Material:*

*Description:*

*Supporting Material:*

31 of 74

*Supporting Material:*

*Description:* Diagnostics in AUTOSAR shall specify the white list binary layout. This layout

*Rationale:* A definition is required how a white list shall look like so it can be downloaded

*Description:* Diagnostics in AUTOSAR shall evaluate the client certificates validity period and refuse expired our not yet valid certificates.

*Rationale:* Control the certificate lifetime and limit the potential of outdated certificates. *Use Case:* The OEM PKI issues a certificate (e.g. for a repair shop) for a defined period.

Diagnostics in AUTOSAR shall provide standardized means for target

*Use Case:* The OEM PKI issues a certificate for a vehicle with a certain VIN or an only for

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

identification. A target can be identified by OEM defined criteria such as VIN,

*Use Case:* A certain binary layout for a white list shall define a well-defined set of diagnostic services that are allowed to be executed.

Concept 636 "Security Extensions"

Concept 636 "Security Extensions"

<span id="page-30-1"></span>**[RS\_Diag\_04236] Client certificate target identification** d

vehicle line or ECU type.

one type of ECU.

<span id="page-30-2"></span>**[RS\_Diag\_04237] Client certificate evaluation** d

*Rationale:* Control the certificates validity on defined targets only.

Concept 636 "Security Extensions"

<span id="page-30-0"></span>**[RS\_Diag\_04235] Client certificate validity** d

into any ECU software independent from the used implementation.

shall be compatible for all ECUs independent from the endianness in place.

Diagnostics in AUTOSAR shall use the diagnostic policy manager to evaluate client certificates from service 0x29 requests. The result of a certificate

evaluation is the decision if the certificate is valid and which diagnostic services are allowed for execution. Based on the active certificate it grants access for

AUTOSAR shall define the semantics for the certificate payload. This allows to have a standardized check for certificate validities and evaluation of contained

certificate. A set of diagnostic services is available to the diagnostic tester after

A repair shop diagnostic tester initiates an authentication by sending its

The diagnostic policy manager shall report a security event every time a certificate is passed for evaluation. The event data shall contain at least the

A certificated with extended access rights is provided by the diagnostic tester. A security event provides information about that specific certificate was

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-31-1"></span>c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

received diagnostic requests.

Concept 636 "Security Extensions"

result of the certificate evaluation.

Concept 636 "Security Extensions"

**[RS\_Diag\_04239] Diagnostic services in deauthenticated state** d

*Description:* Diagnostics in AUTOSAR shall have a configuration to allow execution of dedicated diagnostic services in deauthenticated state.

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* At least the services to authenticate the tester, shall be available in all

*Rationale:* Forensic analysis and interested parties require information which kind of access was requested and granted to diagnostic testers.

access rights.

authentication.

<span id="page-31-0"></span>**[RS\_Diag\_04238] Logging certificate evaluation** d

provided to the ECU.

authentication states.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

32 of 74

4

*Use Case:* Sending a service 0x29 in deauthenticated state to reach an authentication

*Description:* Diagnostics in AUTOSAR shall provide means to applications to change the authentication state of unauthenticated connections. *Rationale:* An individual authentication with each ECU in the vehicle might be take too

*Use Case:* An application based centralized authentication broadcast is required to gain

*Rationale:* Remove information from fault memory that is not relevant for a repair action. *Use Case:* Network timeout fault that has been detected, but is not in active state any

**[RS\_Diag\_04063] Process a dedicated event identifier for each monitoring path**

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

**to support an autonomous handling of different events/faults** d

The diagnostic in AUTOSAR shall support aging for event memory entries to remove entries from the event memory which have not failed for a specific

Concept 636 "Security Extensions"

much time some for some applications.

access to a set of diagnostic services.

Concept 636 "Security Extensions"

**[RS\_Diag\_04133] Aging for event memory entries** d

more.

–

number of operating cycles.

<span id="page-32-0"></span>**[RS\_Diag\_04240] Application based authentication** d

state.

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-32-1"></span>c*[\(RS\\_Main\\_00170\)](#page-70-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-32-2"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

33 of 74

*Supporting Material:*

For the internal administration the diagnostic in AUTOSAR needs a unique identification of each monitoring path. This identification shall be handled via an

*Rationale:* A monitoring path shall be uniquely identified by its unique event ID value. *Use Case:* Unique fault identification which can be used for enhanced debugging.

<span id="page-33-0"></span>**[RS\_Diag\_04148] Provide capabilities to inform applications about diagnostic**

*Use Case:* Applications needs to be informed about a status change of a DTC to be able

<span id="page-33-1"></span>**[RS\_Diag\_04097] Decentralized and modular diagnostic configuration in appli-**

5

— AUTOSAR CONFIDENTIAL —

Applications can provide diagnostic information. The diagnostic in AUTOSAR module shall be able to generate ports to be connected to these applications in

Document ID 4: AUTOSAR\_RS\_Diagnostics

Because of decentralized configuration and interface requirements each application shall provide and implement diagnostic interfaces to allow code

The diagnostic in AUTOSAR modules shall provide capabilities to inform applications about diagnostic data changes. The capabilities shall cover the provision of corresponding interfaces and configuration options for data

*Type:* Valid

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

**data changes** d

*Description:*

*Supporting Material:*

**cations** d

*Description:*

*Rationale:*

34 of 74

event ID value (Integer).

elements and associated triggers. *Rationale:* Applications requires information about data changes).

order access this diagnostic data.

generation and port connection

to react on this DTC status.

*Description:*

*Supporting Material:*

4

coordinated during development.

• As of today functions and associated diagnostics are developed by several parties. Thus for each function and its monitoring application (e.g. torque management in an engine controller)the diagnostic capabilities are defined separately and will not necessarily be

• System integration and combination of diagnostics for accessibility through diagnostic in AUTOSAR requires that the individual functions and diagnostic features are connected to be compiled as a complete diagnostic system (which is in case of OBD2 certification relevant).

0. develop decentralized modular software and its diagnostics without

0. link diagnostic data from applications to the diagnostic in AUTOSAR.

The diagnostic in AUTOSAR shall provide the diagnostic status information according to the DTCStatusMask, ISO 14229-1 v.2013 (refer to DTC status

permanent interaction with other application developers. 0. Combine modules and extract module-specific diagnostic data.

<span id="page-34-0"></span>**[RS\_Diag\_04067] Provide the diagnostic status information according to ISO**

Use-case example:

Use-case summary:

ISO 14229-1 v.2013

mask), Annex D5

ISO 14229-1 v.2013

*Use Case:* Improved fault and event tracking and analysis

**[RS\_Diag\_04179] Provide interfaces for monitoring application.** d

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Use Case:*

*AppliesTo:* CP, AP

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00420,](#page-72-4) [RS\\_Main\\_00260\)](#page-71-0)*

*Rationale:* Advanced fault analysis

<span id="page-34-1"></span>c*[\(RS\\_Main\\_00420,](#page-72-4) [RS\\_Main\\_00260\)](#page-71-0)*

*Dependencies:* –

*Supporting Material:*

**14229-1** d

*Description:*

*Supporting Material:*

35 of 74

AUTOSAR Diagnostics shall provide an interface to monitoring application for reporting and processing monitor results. The reported result shall uniquely be

Test results reported by monitoring applications are handled diagnostic in AUTOSAR internally. The interaction between diagnostic in AUTOSAR and the

application is realized using a dedicated interface.

<span id="page-35-0"></span>**[RS\_Diag\_04178] Support operation cycles according to ISO 14229-1** d

*Rationale:* Operation cycles are essential for event status management.

ISO 14229-1 v.2013 and ISO 15031-5

*Use Case:* Monitoring applications report test results as soon as valid results are available

*Description:* The diagnostic in AUTOSAR shall provide a configurable set of system cycles that may qualify the event in an additional manner.

<span id="page-35-1"></span>**[RS\_Diag\_04201] Support a configuration to assign specific events to a cus-**

*Rationale:* Events are used diagnostic in AUTOSAR internally only. An external scan tool

*Use Case:* Internal monitor results (e.g. driver can be experienced) are observable via a

<span id="page-35-2"></span>**[RS\_Diag\_04180] Process all UDS Services related to diagnostic fault memory of**

— AUTOSAR CONFIDENTIAL —

requests a DTC number which was assigned to one or multiple events/monitors.

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Use Case:* Starting of an operation cycle triggers many types of system reactions.

*Description:* Assignment of events to customer specific or standardized DTCs.

scan tool enabling external fault analysis.

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

**tomer specific DTC** d

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

36 of 74

**ISO 14229-1 internally** d

*Supporting Material:*

identified by an EventID.

by using the provided interface.

*Description:*

*Rationale:*

Service implementation of all UDS services, which are related to fault memory

management, all fault memory related UDS services have to be processed

shall be implemented internally within diagnostic in AUTOSAR without delegating the processing/part of the processing to external modules.

Since diagnostic in AUTOSAR is also responsible for fault memory

*Use Case:* Fault memory handling like 0x85, 0x14, 0x19 have to be processed internally.

<span id="page-36-0"></span>**[RS\_Diag\_04182] Provide an application interface to change operation cycles**

*Description:* Operation cycles handled by the diagnostic in AUTOSAR can be started,

*Use Case:* Monitoring application starts an operation cycle. This triggers some status

<span id="page-36-1"></span>**[RS\_Diag\_04183] Notify interested parties about event status changes** d

*Use Case:* The application gets informed about relevant event status change.

<span id="page-36-2"></span>**[RS\_Diag\_04185] Notify applications about the clearing of an event** d

*Description:* Event status change report shall be available for application subscribing for the

*Rationale:* Event specific status information is handled diagnostic in AUTOSAR internally,

— AUTOSAR CONFIDENTIAL —

the change of the status might be relevant for monitoring or other applications.

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* Operation cycle state transitions are trigger conditions for event status

stopped or restarted by application.

changes for the relevant events.

management according to ISO 14229-1.

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

c*[\(RS\\_Main\\_00060\)](#page-70-5)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-70-5)*

37 of 74

*Dependencies:* [\[RS\\_Diag\\_04178\]](#page-35-0)

notification.

internally.

ISO 14229-1

*Description:*

*Rationale:*

*Supporting Material:*

**states** d

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-70-5)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-70-5)*

*Description:*

*Rationale:*

d

38 of 74

*Type:* Valid

*AppliesTo:* CP, AP

Lamp (MIL)).

c*[\(RS\\_Main\\_00060,](#page-70-5) [RS\\_Main\\_00420\)](#page-72-4)*

*Dependencies:* –

operation cycles.

**cycle** d

*Description:* Interested monitoring application shall be notified about the clearing of event

*Use Case:* After the event status is cleared diagnostic in AUTOSAR informs the relevant monitoring application which can be reinitialized.

<span id="page-37-0"></span>**[RS\_Diag\_04186] Notify applications about the start or restart of an operation**

*Description:* Interested monitoring application shall be informed about the start or restart of

*Rationale:* Monitor reinitialization can be triggered by the start of an operation cycle.

*Use Case:* A monitor application gets initialized after diagnostic in AUTOSAR informs it

from the assigned events according to ISO 14229-1. The

*Use Case:* Indications of certain malfunctions to the driver (e.g. Malfunction Indicator

<span id="page-37-2"></span>**[RS\_Diag\_04202] Report DTCs getting active to the error logging module/system**

— AUTOSAR CONFIDENTIAL —

The diagnostic in AUTOSAR shall derive the current warning indicator status

The warning indicator status is used to activate or deactivate indicators like lamps, text message or a beep. The state is calculated in diagnostic in

AUTOSAR wherefore the information needs to be distribution to the application.

Document ID 4: AUTOSAR\_RS\_Diagnostics

warningIndicatorRequested bit shall be set according to ISO 14229-1.

about the start of a relevant operation cycle.

<span id="page-37-1"></span>**[RS\_Diag\_04204] Provide the current status of each warning indicator.** d

status information and event related data. *Rationale:* Monitor reinitialization can be triggered by the clear notification.

*Description:* Diagnostics in AUTOSAR shall report DTCs to the error logging module/system

diagnostic in AUTOSAR forwards it to the logging system The logging system inserts the action to the log list

The application sets an event status

FaultDetectionCounterThreshold\_Reached.

*Use Case:* Improved clustering and judging of events/faults.

<span id="page-38-1"></span>**[RS\_Diag\_04206] Support of ExtendedDataRecords** d

**[RS\_Diag\_04205] Support of SnapshotRecords** d

14229-1.

*Rationale:* Advanced fault analysis.

ISO 14229-1

ISO 14229-1.

*Dependencies:* [\[RS\\_Diag\\_04189\]](#page-39-0)

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

To have an overview of all log, trace error messages and to set all of them in

The diagnostic in AUTOSAR shall support SnapshotRecords according to ISO

The diagnostic in AUTOSAR shall support ExtendedDataRecords according to

Each DTC can optionally have one or more ExtendedDataRecords. The record numbers shall be configurable. Only a atomic update of the whole record shall 5

Document ID 4: AUTOSAR\_RS\_Diagnostics

5

— AUTOSAR CONFIDENTIAL —

Each DTC can optionally have one or more SnapshotDataRecords. The supported record numbers shall be configurable. Only a atomic update of the whole record shall be supported. The storage trigger shall be configurable per snapshot record number. The configurable trigger is based on the following DTC status bit transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

The environmental data shall be captured from external applications.

the correct context with the error events reported to the diagnostic in AUTOSAR, it is important to have all this messages and events in one list (context). This makes an analysis of the reported errors more efficient and gives a correct picture of the ongoing sequences, which report an error.

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-38-0"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Description:*

*Supporting Material:*

*Description:*

39 of 74

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*Rationale:*

*Use Case:*

4

transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

<span id="page-39-0"></span>**[RS\_Diag\_04189] Support a fine grained configuration for SnapshotRecords and**

*Use Case:* diagnostic in AUTOSAR collects SnapshotRecord data from different

internal data element shall be reported.

application and merges diagnostic information into one DID.

**[RS\_Diag\_04190] Usage of internal data elements in SnapshotRecords and Ex-**

*Rationale:* Some data objects that are internally generated by the diagnostic in AUTOSAR can be retrieved by UDS service 0x19 ReadDTCInformation.

5

— AUTOSAR CONFIDENTIAL —

It shall be possible to assign the diagnostic in AUTOSAR internal data elements like Operation Cycle Counter, Fault Detection Counter (FDC) and Occurrence Counter to Snapshot- and ExtendedDataRecords. While reading the Snapshotor ExtendedDataRecord the current value of the diagnostic in AUTOSAR

Document ID 4: AUTOSAR\_RS\_Diagnostics

The diagnostic in AUTOSAR shall be able to handle fine grained layout configurations for event related data. Data elements might be collected from different applications and merged to different DIDs or ExtendedDataRecords.

FaultDetectionCounterThreshold\_Reached.

*Use Case:* Improved clustering and judging of events/faults.

*Rationale:* Advanced fault analysis.

ISO 14229-1

*Dependencies:* [\[RS\\_Diag\\_04189\]](#page-39-0)

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

*Rationale:* Advanced fault analysis.

<span id="page-39-1"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

*AppliesTo:* CP, AP

**ExtendedDataRecords** d

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

**tendedDataRecords** d

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* [\[RS\\_Diag\\_04205\]](#page-38-0)

*Description:*

40 of 74

*Supporting Material:*

*Description:*

4 be supported. The storage trigger shall be configurable per Extended data number. The configurable trigger is based on the following DTC status bit

4

<span id="page-40-0"></span>**[RS\_Diag\_04192] Provide the ability to handle event specific enable conditions** d

*Rationale:* Support mechanisms to avoid large amounts of event memory entries in case

*Use Case:* In certain vehicle conditions, such as engine cranking, it shall be avoided to

evaluate the result of a monitoring application for a certain time.

<span id="page-40-1"></span>**[RS\_Diag\_04219] Provide the ability to handle event specific storage conditions**

*Rationale:* Support mechanisms to avoid event memory entries in situations where the

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

event related data for that root cause is stored.

<span id="page-40-2"></span>**[RS\_Diag\_04194] ClearDTC shall be accessible for applications** d

event related data is of no interest.

The diagnostic in AUTOSAR shall support enable conditions per event. If an event specific enable condition is not fulfilled, the reported event status is not

The diagnostic in AUTOSAR shall support storage conditions per event. If an event specific storage condition is not fulfilled, no event related data is captured and UDS status bits 2 (PendingDTC) and 3 (ConfirmedDTC) is not processed.

For certain events only safety related information (e.g. via Fim) are derived but the further processing can be skipped as another root cause is active and only

*Use Case:* Reading Operation Cycle Counter, Fault Detection Counter and Occurrence

Counter.

processed.

of specific ECU conditions.

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*Dependencies:* –

*Description:*

*Use Case:*

41 of 74

*Dependencies:* –

*Description:*

d

4

The service ClearDTC provided by the diagnostic in AUTOSAR supports the functionality of clearing the DTCs of a specified memory origin. This service shall be available not only inside the diagnostic in AUTOSAR, but also for the

The UDS job 0x14 ClearDiagnosticInformation supports only the clearing of primary memory. Clearing of user defined memory origins is usually handled by

user defined memory using the ClearDTC service in diagnostic in AUTOSAR.

the application, that is why the ClearDTC service shall be provided.

*Use Case:* A routine control UDS job activates application, which clears the DTCs of a

<span id="page-41-0"></span>**[RS\_Diag\_04195] Chronological reporting order of the DTCs located in the con-**

*Use Case:* When processing 0x19 UDS job, DTCs are returned in the chronological order.

**[RS\_Diag\_04211] Persistent storage of DTC status and environmental data** d

*Description:* The diagnostic in AUTOSAR shall support the non-volatile storage for event

environmental data shall be stored non-volatile.

*Use Case:* Status information is stored non-volatile over power cycles.

ISO 14229-1 Appendix D

*Rationale:* According to the ISO 14229-1 UDS specification a set of status information and

<span id="page-41-2"></span>**[RS\_Diag\_04196] UDS Service handling for all diagnostic services defined in ISO**

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

status and environmental data parameters required by ISO 14229-1.

occurrences (e.g. represented by a time stamp or odometer value).

*Description:* The diagnostic in AUTOSAR shall be able to handle the order of event

*Description:*

*Rationale:*

*AppliesTo:* CP, AP

**figured event memory** d

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Supporting Material:*

**14229-2** d

42 of 74

*Dependencies:* –

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00060\)](#page-70-5)*

*Rationale:* Advanced fault analysis.

<span id="page-41-1"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

*Dependencies:* –

application.

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-42-0"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

43 of 74

*Description:* The diagnostic in AUTOSAR shall implement the protocol handling for all UDS

*Rationale:* The diagnostic in AUTOSAR shall be the central service handler for UDS

**[RS\_Diag\_04203] Common checks on all supported UDS Services Requests** d

*Use Case:* It must verified if the services requested is supported or not (i.g. ClearDTC,...)

*Description:* For UDS services the support for Diagnostic session shall be checked by the

5

— AUTOSAR CONFIDENTIAL —

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by applications as

Document ID 4: AUTOSAR\_RS\_Diagnostics

For UDS services the support for the requested SID shall be checked by the diagnostic module. If the service ID is valid and depending on the service ID, the potential sub-function identifier shall be checked for support by the

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by a applications as

services defined in ISO 14229-2.

*Use Case:* Interaction with UDS compliant tester on Ethernet.

diagnostics.

ISO 14229

diagnostic module.

service processor.

ISO 14229

<span id="page-42-1"></span>**[RS\_Diag\_04226] Diagnostic session check** d

diagnostic module.

service processor.

4

*Description:* For UDS services the support for Diagnostic security level shall be checked by

*Use Case:* To protect services from being accessed by non-authorized users.

*Description:* For UDS services the support for Message length shall be checked by the

*Use Case:* The message length must be checked and if it does not respect a predefined

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

range , the requested service will be rejected.

**[RS\_Diag\_04197] Clearing the user defined fault memory** d

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by applications as

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by applications as

*Use Case:* Session change should allow only specified changes.

<span id="page-43-0"></span>**[RS\_Diag\_04227] Common check for Security Access** d

the diagnostic module.

service processor.

<span id="page-43-1"></span>**[RS\_Diag\_04228] Common check for Message lengths** d

diagnostic module.

service processor.

ISO 14229

ISO 14229

ISO 14229

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

44 of 74

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

<span id="page-43-2"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

The clearance of user defined fault memory shall be possible according to the

"02\_ISO\_14229-1\_Comments-Summary\_2016-09-13.docx" via diagnostic

OEM and TIER1 using the user defined fault memory need to clear the user defined memory. A standardized way make OEM or TIER1 specific solutions

Service implementation of all UDS services, which are related to session and security management (DiagnosticSessionControl, SecurityAccess and TesterPresent from 'Diagnostic and Communication Management functional unit'), shall be implemented internally within diagnostic in AUTOSAR without delegating the processing/part of the processing to external modules. This does NOT exclude, that diagnostic in AUTOSAR does callout to external application for instance to get/check certain security keys. But the state machine/protocol is handled internally by diagnostic in AUTOSAR.

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*Dependencies:* –

*Supporting Material:*

45 of 74

ISO 14229 draft document:

*Rationale:* Provide a standardized way to clear user defined fault memory.

obsolete, which were incompatible to each.

<span id="page-44-0"></span>**[RS\_Diag\_04198] Process all UDS Services related to session and security man-**

*Rationale:* Session and security management is an integral part of general UDS service handling and has therefore to be implemented internally.

**[RS\_Diag\_04199] Provide a configurable UDS service execution mechanism at**

*Description:* The diagnostic in AUTOSAR shall support to query configured application,

5

— AUTOSAR CONFIDENTIAL —

whether a received UDS service request shall be processed or rejected.

Document ID 4: AUTOSAR\_RS\_Diagnostics

**runtime to decide if a UDS request shall be processed or not** d

requests.

ISO 14229-1

*Use Case:* General diagnostic protocol processing.

ISO 14229

<span id="page-44-1"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

**agement of ISO 14229 internally** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

4

<span id="page-45-0"></span>**[RS\_Diag\_04208] Inform the application about diagnostic session and diagnostic**

session or security level and the affected tester connection.

<span id="page-45-1"></span>**[RS\_Diag\_04218] Support of UDS service 0x2F InputOutputControlByIDentifier** d

*Description:* The Diagnostic Management shall support the ISO 14229-1 service 0x2F

*Use Case:* In workshop or production checks with the input and output channels of the

<span id="page-45-2"></span>**[RS\_Diag\_04222] Independence of clearing DTC status and system degradation**

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

Session changes happen asynchronously to service processor

In case the currently active UDS session or security level change on a tester

implementations. But there exists functionality that needs to react on session

conversation, the diagnostic in AUTOSAR shall provide a notification mechanism for the application, to inform the applications about the new

*Rationale:* Infrastructural/OEM specific supervisor components decide about service

execution on a basis of ECU/vehicle state.

*Use Case:* Control of service access centrally done in one application.

**security level changes on each tester connection.** d

*Use Case:* Flexibility for service processor implementations.

InputOutputControlByIDentifier

ECU is needed.

ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

*Rationale:* Allow to simulate input values and to control output values

*AppliesTo:* CP, AP

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Valid

*AppliesTo:* CP, AP

*Supporting Material:*

d

46 of 74

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-67-0)

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

*Description:*

*Rationale:*

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

changes.

*Dependencies:* –

*Type:* Valid

*AppliesTo:* CP, AP

*Rationale:*

*Use Case:*

*Supporting Material:*

**ISO 14229-1** d

*Supporting Material:*

*Type:* Valid

*AppliesTo:* CP, AP

*Type:* Draft

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Supporting Material:*

47 of 74

*Description:* Independence of clearing DTC status and system degradation

related to system degradation shall be cleared

<span id="page-46-0"></span>**[RS\_Diag\_04224] Support the UDS service 0x31 (RoutineControl) according to**

*Description:* The diagnostic in AUTOSAR shall support the ISO 14229-1 service 0x31

<span id="page-46-1"></span>**[RS\_Diag\_04242] The DoIP module shall support Vehicle Internal Testers.** d

*Description:* In addition to external tester, The DoIP module shall support Vehicle Internal

*Use Case:* DoIP testers not just resides outside vehicle network but also possible to reside inside vehicle network. Support in vehicle DoIP communication.

— AUTOSAR CONFIDENTIAL —

Testers and shall reference the ISO standards 13400-2 for this purpose.

ISO 13400-2, Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Transport protocol and network layer services ISO 13400-2

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* RoutineControl is an integral part of ISO 14229-1 and used in most ECUs for customer specific actions triggered by diagnostic services.

RoutineControl with all sub-functions

*Use Case:* Diagnostic tester starts a routine in the server.

ISO 14229-1

*Rationale:* Support in vehicle DoIP communication.

extension with Internal tester concept.

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

functionalities (e.g. wrong actuation)

ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

Clearing of DTCs must not influence the system degradation. Otherwise on a clear, the system would go to normal operation and cause serious issues with

To achieve clearing of DTC status information and simultaneously keep the system degradation, it shall be possible for events to not to change their failed status upon a call of clear. Nevertheless status bytes of DTCs which are not

<span id="page-47-0"></span>**4.2 Diagnostic requirements for the Classic Platform**

workshops or to repair the vehicle.

ISO 14229-1 v.2013

<span id="page-47-2"></span>**[RS\_Diag\_04213] Support the mirror fault memory defined by ISO 14229-1** d

*Rationale:* Extended storage of fault information independent from the primary fault

*Description:* The diagnostic in AUTOSAR shall support the mirror fault memory defined by

**[RS\_Diag\_04112] The DEM module shall support DTCs according to SAE J1939**

*Description:* The DEM module shall support DTCs according to SAE J1939-73.

<span id="page-47-4"></span>**[RS\_Diag\_04139] Support subfunction 0x42 of UDS service 0x19** d

mask and severity mask record.

The diagnostic in AUTOSAR shall support subfunction 0x42 of UDS service 0x19 to retrieve WWH-OBD-specific DTCs matching the requested DTC status

Document ID 4: AUTOSAR\_RS\_Diagnostics

5

— AUTOSAR CONFIDENTIAL —

Mirror fault memory is used by OEM and Tier1 during development or for storing warranty relevant information inside. DTCs in the mirror memory are triggered along with a DTC in the primary fault memory, but it has different event related data stored and it is not cleared by clearing the primary fault memory. The information stored in the mirror memory is not relevant for

<span id="page-47-1"></span>**4.2.1 Functional Requirements**

ISO 14229-1.

memory.

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

<span id="page-47-3"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*Supporting Material:*

*Description:*

48 of 74

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HD-OBD

*Dependencies:* DEM, J1939DCM

–

*Use Case:*

*Supporting Material:*

d

4

The diagnostic in AUTOSAR shall provide the following configuration

• OBD- ECU kind 1: ECU acts as OBD Master ECU (Master or Primary

• OBD- ECU kind 2: ECU acts as OBD Slave ECU (Dependent /

The diagnostic in AUTOSAR shall both provide corresponding configuration parameters to switch on/switch off module-specific OBD functionality.

Depending on the configured use case, the associated application interfaces shall be provided to connect different OBD-ECU kinds on application level (via

• OBD- ECU kind 3: ECU acts as non-OBD ECU

*Description:* Diagnostics shall support the parallel processing of OBD and UDS protocols.

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* Parallel reception of diagnostic requests from multiple testers.

Vehicles can be equipped with On-board testers which send diagnostic requests at any arbitrary point in time. Legislative OBD requests need to be processed independently from a UDS requests from On-board testers.

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* Support of WWH-OBD

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*Supporting Material:*

*Description:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

–

*Supporting Material:*

*Rationale:*

49 of 74

*Use Case:* Improved fault and event tracking and analysis

Support of WWH-OBD

capabilities:

ECU)

bus communication). *Rationale:* UseCase-specific module configuration. *Use Case:* Optimization of RAM/ROM consumption.

<span id="page-48-1"></span>**[RS\_Diag\_04163] Parallel OBD and UDS processing** d

Secondary ECU)

<span id="page-48-0"></span>**[RS\_Diag\_04129] Provide OBD-specific configuration capabilities** d

4

<span id="page-49-2"></span>**[RS\_Diag\_04002] The Diagnostic event (fault) management shall be established**

*Use Case:* Improved fault and event tracking and analysis for Service, assembly line,

<span id="page-49-3"></span>**[RS\_Diag\_04057] Classification of events for series production, OBD and expert**

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

The Diagnostic event (error) management shall be a Basic SW Module

described in the Diagnostic WP. Diagnostic event (error) management is out of

The diagnostic in AUTOSARs shall consider the ASMIP algorithm (Alternative Statistical MIL Illumination Protocol) according to the Californian Code of

<span id="page-49-0"></span>**[RS\_Diag\_04161] Provide support for the ASMIP algorithm** d

Regulation 13 CCR section 1968.2.

scope for Mode Management.

OBD-SCAN-Tool

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

**as Basic SW Module** d

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Description:*

*Supporting Material:*

**usage** d

50 of 74

–

*Rationale:* Supporting OBD use cases.

–

<span id="page-49-1"></span>**4.2.2 Fault Memory Management**

*Rationale:* SW Architecture

–

*Use Case:* Dynamical threshold modification.

*Supporting Material:*

*Description:*

*Supporting Material:*

The diagnostic in AUTOSAR shall support a classification of events for the

sale department are stored in the secondary error memory.

Errors that occur during the development process shall be reported to the debugging modules. Therefore, debugging module APIs shall be used which

• Events that are defined for error analysis in the service station shall be

• Events that are defined for detailed error analysis by experts in the after

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

**powerdown cycle** d

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

–

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Rationale:* After sales analysis

–

following types of events:

stored in the primary event memory.

(are not provided by the diagnostic in AUTOSAR).

*Use Case:* Distinction between service station relevant and after sales relevant events.

<span id="page-50-0"></span>**[RS\_Diag\_04124] Store the current debounce counter value nonvolatile to over a**

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

While the typical DTC operation cycle for a DTC is to start at power up and end at power down, there are different situations, when a particular DTC must define its operation cycle to span multiple ECU power up/down cycles. In this case, the FDC would need to be stored in NVM as it may never make it to 127

*Description:* The diagnostic in AUTOSAR shall be able to store the current debounce counter value non-volatile to over a power-down cycle.

*Rationale:* Support of DTC de-bouncing within several power cycles.

during a single power up.

<span id="page-50-1"></span>**[RS\_Diag\_04118] Optionally support event displacement** d

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

51 of 74

The diagnostic in AUTOSAR shall optionally support event displacement. The

following sequence of different displacement criteria shall be possible:

The diagnostic in AUTOSAR shall support harmonized Driving-/WarmUp

The calculation of Driving-/WarmUp cycles is based on legal requirements.

harmonized Driving-/WarmUp cycle in the centralized OBD Master ECU.

For each Event Memory it shall be indicated if the related event memory (e.g. primary, secondary, mirror) is full and the next event occurs to be stored in this

• Triggering further internal behavior (e.g displacement strategies) • Linking this information to a dedicated Extended Data Record

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* The information that an event memory overflow occurred is very important for

5

— AUTOSAR CONFIDENTIAL —

• Vendor specific UDS-Service

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

–

cycles.

–

*Use Case:* Qualification of OBD-relevant DTCs

<span id="page-51-1"></span>**[RS\_Diag\_04093] Memory overflow indication** d

event memory.

fault analysis.

0. Priority;

0. Occurrence. *Rationale:* Limited hardware (memory resources) in ECU.

<span id="page-51-0"></span>**[RS\_Diag\_04123] Harmonized Driving//WarmUp cycles** d

0. Active/passive status (optional);

*Use Case:* Error memory is full and Valid event is reported to diagnostic in AUTOSAR.

*Rationale:* OBD certification requires vehicle consistent calculations based on a

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

52 of 74

4

**[RS\_Diag\_04109] Provide an interface to retrieve the number of event memory**

*Rationale:* The interface is required from application, to check if event memory entries

Interface shall be provided.

<span id="page-52-1"></span>**[RS\_Diag\_04126] Configurable suppression of events** d

configuration option per event.

activated via API call.

visible and usable in ECU.

exist that influence the ECU behavior.

know how many event memory entries exist.

The diagnostic in AUTOSAR shall provide an interface to retrieve the number of

event memory entries currently stored in Primary, Secondary and Mirror Memory to the application. Additionally, the corresponding Client Server

There is an application message where a status bit must be set as soon as events are stored in the event memory. Therefore, the application needs to

The diagnostic in AUTOSAR shall provide a postbuild/loadable boolean

If this configuration is set to true the event behaves the same as if it is suppressed by API call. An event suppressed by configuration can not be

*Rationale:* Use case-specific configuration of fault memory, only required events are

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*AppliesTo:* CP *Dependencies:* –

<span id="page-52-0"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-72-4)*

*Type:* Valid

*Use Case:* Variant coding

–

<span id="page-52-2"></span>**[RS\_Diag\_04110] SAE J1939 lamp status** d

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

–

–

*Supporting Material:*

**entries** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

53 of 74

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

*Type:* Valid

and Protect Lamp.

**[RS\_Diag\_04111] SAE J1939 Expanded-FreezeFrame** d

<span id="page-53-1"></span>**[RS\_Diag\_04113] Support a set of SAE J1939 DM-messages** d

**DM01** Active Diagnostic Trouble Codes

**DM06** Emission Related Pending DTCs

**DM04** Freeze Frame Parameters **DM05** Diagnostic Readiness 1

**Name Description**

The following DM-messages shall be supported:

**DM02** Previously Active Diagnostic Trouble Codes

**DM11** Diagnostic Data Clear/Reset for Active DTCs

5

— AUTOSAR CONFIDENTIAL —

**DM03** Diagnostic Data Clear/Reset for Previously Active DTCs

5

Document ID 4: AUTOSAR\_RS\_Diagnostics

and Protect Lamp.

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

–

<span id="page-53-0"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

–

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

54 of 74

4

**DM12** Emissions Related Active DTCs

**DM23** Previously Active Emission Related Faults

<span id="page-54-0"></span>**[RS\_Diag\_04241] Support for unsupported SAE J1939 DM-messages** d

*Description:* All DM-messages that are not listed in [\[RS\\_Diag\\_04113\]](#page-53-1) shall be supported by

*Rationale:* An application shall be capable of handling DM-messages that are not directly handled by the implementation of the diagnostics module.

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

**DM13** Stop Start Broadcast **DM19** Calibration Information

**DM21** Diagnostic Readiness 2

**DM25** Expanded Freeze Frame **DM26** Diagnostic Readiness 3

**DM31** DTC to Lamp Association **DM35** Immediate Fault Status

**DM24** SPN Support

**DM28** Permanent DTCs

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HD-OBD

–

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

a generic service.

SAE J1939-73+

**[RS\_Diag\_04137] Definition of replacement failure** d

*Use Case:* Handling of memory access or routine control.

*AppliesTo:* CP *Dependencies:* –

*Type:* Valid

*AppliesTo:* CP

<span id="page-54-1"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Supporting Material:*

55 of 74

*Dependencies:* [\[RS\\_Diag\\_04113\]](#page-53-1)

*Supporting Material:*

4

**DM20** Monitor Performance Ratio SAE J1939-73 Revised SEP2006

**DM29** Regulated DTC Counts (Pending, Permanent, MIL-On, PMIL-On)

Upon filtering the storage of failure reports by central conditions (Storage Condition), it shall be possible to define and store a replacement failure info which then can be stored to the event memory. This replacement failure will

<span id="page-55-0"></span>**[RS\_Diag\_04155] Notify applications and BSW modules about updates of event**

*Description:* The diagnostic in AUTOSAR shall notify other applications / BSW modules about updates of the event-related data in the event memory.

the change of event related data need to get notified.

*Use Case:* Allow OEM specific reaction on updates of the event related data.

**[RS\_Diag\_04160] ResponseOnEvent according to ISO 14229-1** d

*Rationale:* Needed for failure analysis and fault memory tracking. *Use Case:* Inform diagnostic tooling about certain runtime conditions.

*Description:* Diagnostics shall support ResponseOnEvent according to ISO 14229-1.

**[RS\_Diag\_04215] Support of UDS service ReadDataByPeriodicIdentifier (0x2A)** d

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

Changes to the event related data are done internally while evaluating event information passed from the monitoring application. Third parties interested in

represent the actual failure reason.

*Rationale:* Improvement of failure analysis.

–

*Type:* Valid

*Use Case:* – *AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

<span id="page-55-1"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

<span id="page-55-2"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Supporting Material:*

56 of 74

–

–

**related data** d

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

<span id="page-56-0"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

<span id="page-56-1"></span>c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*Description:*

*Supporting Material:*

57 of 74

–

same moment.

*Use Case:* Provide lamp status per DTC to diagnostic testers.

events upon an event is reported.

*Rationale:* After sales analysis.

–

The diagnostic in AUTOSAR shall support UDS service

instead of frequent polling by re-requesting the same data via

**[RS\_Diag\_04217] Adding the Lamp status pertinent to a specific Fault Event/DTC available as DemInternalDataClass shall be codified in the same format of DM31**

**[RS\_Diag\_04165] Triggering of multiple events upon a master event is reported** d

derived event can trigger an own DTC and event memory entry. 5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Description:* The diagnostic in AUTOSAR shall provide the capability to trigger multiple

*Rationale:* From one unique fault source, multiple events shall be derived and each

according to ISO 14229-1.

measurements (e.g. 2ms).

*Use Case:* Monitor measurement values over time by diagnostics.

ReadDataByPeriodicIdentifier (0x2A) with all supported sub-functions

Periodic transmission of measurements/data by the diagnostic server (ECU),

ReadDataByIdentifier. Further it is possible to reach higher update rates of

when a Fault Event memory entry is coming, the related FreezeFrame includes the pertinent DTC lamp status with the SPN number for each kind of lamp. In fact, the format of this data shall also be compliant to the content of the DM31 with the same codification/format and SPNs identification. In other word this solution would ensure that the user is able to retrieve the pertinent lamp status as it becomes a memory entry even if the DM31 request is not done in the

*Description:*

*Rationale:*

*Supporting Material:*

d

4

event related data in different fault memories can be stored.

<span id="page-57-0"></span>**[RS\_Diag\_04031] Notify the Function Inhibition Manager (FIM) upon changes of the event status in order to process them according to the SW components de-**

Storing DTCs from one unique source into different event memories without changing and recompiling the reporting software. A given software can report event status information and depending on configuration multiple DTCs and

Control (enable/disable) of functionalities of SW components based on the

The diagnostic in AUTOSAR shall provide the possibility to suppress DTCs to be visible in diagnostic services. Suppressed DTCs shall be available internally

*Use Case:*

*Supporting Material:*

**pendencies** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**operation** d

58 of 74

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

–

following inhibit condition:

*Rationale:* Event status information for function inhibition

*Use Case:* Usage of event status information for function inhibition

and processed as any other DTCs

*Rationale:* DTCs need to be hidden in certain conditions (e.g. dedicated markets)

<span id="page-57-2"></span>**[RS\_Diag\_04221] In-Use-Monitor Performance Ratio indicates how often the OBD system monitors particular components, compared to the amount of the vehicle**

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

- faults

–

<span id="page-57-1"></span>**[RS\_Diag\_04220] Support DTCs suppression** d

*Use Case:* Hide DTCs in certain markets

–

The diagnostic in AUTOSARs shall provide a means to indicates how often the OBD system monitors particular components, compared to the amount of the vehicle operation.This is done through In-Use-Monitor Performance Ratio (IUMPR). It is defined as the number of times a fault could have been found (=numerator), divided by the number of times the vehicle operation conditions

The diagnostic in AUTOSAR shall provide means to applications to immediately trigger capturing snapshot record data.This captured data shall be stored in the

Snapshot record data would always have the data value at a point in time when a trigger occurs which might be too late as the environmental data already has

The diagnostic in AUTOSAR shall provide parallel access to the fault memory to various clients. Each client shall be able to access the fault memory independent from other clients. Conflicts occurring during parallel access to

Document ID 4: AUTOSAR\_RS\_Diagnostics

5

— AUTOSAR CONFIDENTIAL —

snapshot record if the trigger condition is fulfilled in a later point in time

have been fulfilled (=denominator) as defined in the respective OBD

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

<span id="page-58-0"></span>c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*Description:*

59 of 74

–

<span id="page-58-1"></span>**4.2.2.1 DTC and event-related data**

<span id="page-58-2"></span>**[RS\_Diag\_04162] Parallel fault memory access** d

shared resources shall be resolved.

regulations. *Rationale:* Supporting OBD use cases

–

*Use Case:* Calculation of IUMPR for legal regulation

**[RS\_Diag\_04223] Support Snapshot Records data pre-storage** d

changed since the first fault occurrence *Use Case:* Capture snapshot record data at the first time the fault occurs

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

4

• Software interacting with secondary ECUs in OBD • Software components accessing event memory data

<span id="page-59-1"></span>**[RS\_Diag\_04007] Provide a diagnostic service handling for the applications in-**

Communication with an external diagnostic tools in :

The diagnostic in AUTOSAR shall provide the diagnostic service handling, according to ISO14229-1 v.2013, ISO 15031-5 and ISO 15765-3 for the communication between an AUTOSAR conform ECU and an internal tester or

• Support of OBD and UDS in parallel

*Rationale:* OEMs require parallel access to diagnostics.

an external diagnostic tool). *Rationale:* Only one diagnostic service instance in an ECU.

> • development • manufacturing • service (garage) • OBD scan tools

Communication with an internal tester.

ISO14229-1 v.2013, ISO 15031-5, ISO 15765-3

<span id="page-59-2"></span>**[RS\_Diag\_04021] Handling of different diagnostic sessions in parallel** d

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*Description:*

*Use Case:*

*Supporting Material:*

60 of 74

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

–

<span id="page-59-0"></span>**4.2.3 Diagnostic Communication**

**volved in diagnostic functionality** d

Handle an established diagnostic communication and a parallel diagnostic access request in parallel. This is necessary to open a diagnostic access with high priority and the controlled shutdown of the established diagnostic access

*Rationale:* To prioritize handling of different diagnostic protocols e.g. OBD and normal

*Use Case:* An internal vehicle diagnostic tester communication is interrupted by OBD

<span id="page-60-0"></span>**[RS\_Diag\_04032] Different diagnostic addresses shall be supported by multiple**

*Use Case:* At the service (garage) a fault symptom is based on functionality. The service

Modern ECUs contain more than one functionality (e.g. board computer, instrument cluster). Each functionality shall be addressable by a diagnostic tool with a different diagnostic address. This does not imply that those multiple

diagnostic communication as UDS.

diagnostic access request.

requests are allowed in parallel.

*Rationale:* High flexibility and granularity for addressing of applications

only wants to address this functionality.

*Dependencies:* [\[RS\\_Diag\\_04021\]](#page-59-2) Switch diagnostic communication access

**[RS\_Diag\_04058] Ability to access different event memories** d

*Description:* The diagnostic in AUTOSAR shall support diagnostic services to read or

remove event entries from the configured event memory seperatly.

5

— AUTOSAR CONFIDENTIAL —

The development departments of the OEMs and Suppliers need as much as possible deeper fault/event analysis although the mechanics may have deleted the faults or may not need to know if there are more detailed root causes for an

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

**(physical) channels** d

*Type:* Valid

*AppliesTo:* CP

<span id="page-60-1"></span>c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

–

*Rationale:* Advanced fault analysis

event or fault.

–

with low priority.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:*

61 of 74

4

**[RS\_Diag\_04024] Access and handle specific data elements and data element**

*Use Case:* Transfer environmental / FreezeFrame data of the diagnostic in AUTOSAR.

<span id="page-61-1"></span>**[RS\_Diag\_04015] Timing handling according to ISO15765-3** d

this specification.

conditions.

ISO15765-3

The diagnostic in AUTOSAR shall provide interfaces for applications to access diagnostic data and to process diagnostic services. The size of a diagnostic data element is derived by the interface or provided as an attribute of the API

In ISO15765-3 timing handling for physical and functional communication and error reaction is described. The diagnostic in AUTOSAR shall work according

Timing parameters shall be configurable (see dependencies).

*Rationale:* Ensure a steady and save communication link and guarantee specified timing

<span id="page-61-2"></span>**[RS\_Diag\_04019] Provide confirmation after transmit diagnostic responses to**

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Use Case:* Optimizing of timing for high performance during reprogramming.

*Dependencies:* [\[RS\\_Diag\\_04059\]](#page-17-0) Configuration of timing parameter

*AppliesTo:* CP *Dependencies:* –

<span id="page-61-0"></span>c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* CP

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

**the application** d

62 of 74

–

**groups if requested by an external scan tool** d

call itself. *Rationale:* Optimized usage of resources

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Type:* Valid

*AppliesTo:* CP, AP

*Rationale:*

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Description:*

*Type:* Valid

*AppliesTo:* CP, AP

c*[\(RS\\_Main\\_00011,](#page-70-2) [RS\\_Main\\_00260\)](#page-71-0)*

**fier according to ISO 14229-1** d

*Type:* Valid

*Use Case:* –

63 of 74

*Dependencies:* –

*Supporting Material:*

*Description:* Diagnostic in AUTOSAR shall notify applications about successful or failed

*Use Case:* E.g.reset function. The ECU shall only be reset if the positive response was

<span id="page-62-0"></span>**[RS\_Diag\_04120] Support a predefined AddressAndLengthFormatIdentifier** d

The diagnostic in AUTOSAR shall support a predefined AddressAndLengthFormatIdentifier for UDS service \$23

*Rationale:* AddressAndLengthFormatIdentifier is defined once and afterwards used in

<span id="page-62-1"></span>**[RS\_Diag\_04121] Provide the handling of service DynamicallyDefineDataIdenti-**

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

DynamicallyDefineDataIdentifier according to ISO 14229-1 v.2013.

*Description:* The diagnostic in AUTOSAR shall provide the handling of service

(DynamicallyDefineDataIdentifier with subservice DefineByMemoryAddress),

UDS service 0x3D (WriteMemoryByAddress), UDS service 0x34 (RequestDownload) and UDS service 0x35 (RequestUpload).

(ReadMemoryByAddress), UDS service 0x2C

corresponding UDS services.

ISO14229-1 v.2013

*Rationale:* Standardized ISO 14229-1 v.2013 behavior

*Use Case:* Static configuration of AddressAndLengthFormatIdentifier

Provide application a mean to get notified on transmission results. Some operations shall only be started after the transmission. Without this notification an application will have no knowledge when to start an operation depending on a previous transmission. Service response confirmation is defined by ISO

transmission of diagnostic responses.

14229-1 v.2013.

sent on the bus.

ISO14229-1 v.2013

4

*Description:* Diagnostics shall support generic connections. Addressed information is then

extended or normal and mixed 11 bit addressing formats.

Generic connections are supported for CAN diagnostics using normal fixed or mixed 29 bit addressing formats according to ISO15765-2. Depending on the actual layout of the CAN IDs, generic connections could also be used for

Applications need to know about the actual session and security state, because it is not predictable if the information's lead to a different functional diagnostic

With the diagnostic session which the garage is using, it is allowed to switch

— AUTOSAR CONFIDENTIAL —

With an enhanced diagnostic session which could be used in development and a corresponding security level, it is allowed to change the data within the set of

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Rationale:* Channel and connection configuration optimization through the layers. *Use Case:* Limit the request execution due to vehicle- or ECU states/-conditions.

<span id="page-63-1"></span>**[RS\_Diag\_04011] Provide diagnostic state information to applications** d

between different sets of parameters.

*AppliesTo:* CP *Dependencies:* –

*Type:* Valid

*AppliesTo:* CP

*Dependencies:*

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-70-2)*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

64 of 74

ISO14229-1 v.2013

<span id="page-63-0"></span>**[RS\_Diag\_04153] Support generic connections** d

using MetaData.

c*[\(RS\\_Main\\_00011,](#page-70-2) [RS\\_Main\\_00260\)](#page-71-0)*

–

behavior. *Rationale:* Functional requirement

parameters.

<span id="page-63-2"></span>**[RS\_Diag\_04003] Network independent design** d

–

*Supporting Material:*

All network (CAN, LIN, FlexRay, MOST, Ethernet) dependent parts shall be done outside the diagnostic in AUTOSAR. That means that all interfaces to the

The diagnostic in AUTOSAR describes only the services for communication

transport protocol modules shall be network independent.

*Use Case:* The diagnostic in AUTOSAR has to be network independent. The interface to the transport protocol shall be network independent.

**[RS\_Diag\_04147] Communication with the transport layers to receive and send**

*Description:* The diagnostic in AUTOSAR shall communicate with the transport layer modules to receive and send diagnostic data.

**[RS\_Diag\_04243] Update of constant parameters through diagnostics** d

*Description:* Almost constant parameters shall be updatable via diagnostics. Reading and writing those parameters shall avoid a RAM copy of the data.

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

The size of coding parameter is increasing dramatically. The current FEE concepts require conceptually a RAM copy of the data. This RAM copy shall be

*Use Case:* Support of various transport protocols (ISO-15765-2, ...).

Highest granularity and best option to adapt upcoming networks.

and the behavior of network is out of scope.

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

–

<span id="page-64-0"></span>c*[\(RS\\_Main\\_00011,](#page-70-2) [RS\\_Main\\_00260\)](#page-71-0)*

–

<span id="page-64-1"></span>c*[\(RS\\_Main\\_00011,](#page-70-2) [RS\\_Main\\_00260\)](#page-71-0)*

avoided.

*Use Case:* Coding parameter

*Rationale:* Ensure diagnostic communication.

*Description:*

*Rationale:*

*Supporting Material:*

**diagnostic data** d

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

*Type:* Draft

*AppliesTo:* CP *Dependencies:* –

*Supporting Material:*

*Rationale:*

65 of 74

4

The specification of Software requirements of the function inhibition manager is not a

<span id="page-65-2"></span>**[RS\_Diag\_04166] Several tester conversations in parallel with assigned priorities**

The diagnostic in AUTOSAR shall generally support a configurable amount of tester conversations/connections in parallel. Per tester connection, a priority shall be configurable. The priority is assigned to the tester address (SA of the

part of this specification. For details, please refer to the AUTOSAR\_FIM\_SRS.

<span id="page-65-1"></span>**4.3 Diagnostic requirements for the Adaptive Platform**

UDS request), which identifies the connection.

<span id="page-65-3"></span>**[RS\_Diag\_04209] Pseudo parallel client interaction according to ISO** d

multiple tester conversations in parallel.

easily synchronized.

ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

session.

*Rationale:* ECUs in the Adaptive Platform generally have enough resources to handle

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

*Description:* The diagnostic in AUTOSAR shall support the parallelism defined by the ISO as

*Use Case:* Support of scenarios, where testers in parallel is only allowed, when in default

5

— AUTOSAR CONFIDENTIAL —

pseudo parallel concept, which is defined in ISO 14229-1 under Figure J.2.

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Supporting Material:*

d

*Type:* Valid

*AppliesTo:* AP *Dependencies:* –

*Type:* Valid

*AppliesTo:* AP *Dependencies:* –

66 of 74

*Description:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00011,](#page-70-2) [RS\\_Main\\_00260\)](#page-71-0)*

<span id="page-65-0"></span>**4.2.4 Function Inhibition Manager (FIM)**

4

*Rationale:* ECUs in the Adaptive Platform generally have enough resources to handle

*Use Case:* Support of scenarios, where maximum of testers in parallel shall be allowed

multiple tester conversations in parallel.

The diagnostic in AUTOSAR shall support fully parallel client interaction, where clients are fully shielded from each other and can have different non-default

The diagnostic in AUTOSAR shall generally support the preemption of a tester conversation in case all configured tester connections are currently active and a new connection of a tester with higher priority than an existing one takes place,

A ECU will have limited resources for parallel processing of diagnostic requests

and different requests will have different priorities therefore the need for

it shall abort the lowest priority conversation and accept the new

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

67 of 74

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

ISO 14229-1

sessions.

ISO 14229-1

**[RS\_Diag\_04167] Conversation preemption/abortion** d

connection/conversation.

easily synchronized.

<span id="page-66-2"></span>**[RS\_Diag\_04168] Adding of user-defined transport layers** d

ISO 14229-1

abortion.

<span id="page-66-1"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

<span id="page-66-0"></span>**[RS\_Diag\_04210] Fully parallel client interaction** d

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00011\)](#page-70-2)*

*Type:* Valid

*AppliesTo:* AP *Dependencies:* –

*Type:* Valid

*AppliesTo:* AP *Dependencies:* –

*Type:* Valid

*AppliesTo:* AP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-71-0)*

*Description:*

*Rationale:*

*Supporting Material:*

**vice processors** d

*Description:*

68 of 74

*Type:* Valid

*Type:* Valid

*AppliesTo:* AP

*Dependencies:* [\[RS\\_Diag\\_04097\]](#page-33-1), [\[RS\\_Diag\\_04007\]](#page-59-1)

ISO 14229-1

<span id="page-67-1"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Use Case:* Service processing by software components.

*Rationale:*

layers.

*Description:* The diagnostic in AUTOSAR shall support adding of user-defined transport

implementation with manageable effort/costs.

*Use Case:* Plugability of UDS transport layers, to support different networks.

<span id="page-67-0"></span>**[RS\_Diag\_04169] Provide an interface for external UDS service processors.** d

to delegate the processing to the external application.

**[RS\_Diag\_04170] Provide connection specific meta information to external ser-**

information of other network technologies (like CAN, Flexray).

— AUTOSAR CONFIDENTIAL —

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the connection properties of the tester. 5

For all UDS services, which are NOT processed/implemented internally by diagnostic in AUTOSAR (either by configuration or generally not supported internally), but by external service processors, the diagnostic in AUTOSAR has

The majority of diagnostic services is implemented by the application, where the diagnostic in AUTOSAR has to delegate the service processing to.

The diagnostic in AUTOSAR shall provide connection specific meta-information to the external service processor, which is processing the UDS service request.

Document ID 4: AUTOSAR\_RS\_Diagnostics

At least DoIP shall be supported and the meta-information shall contain Src-IP-Adr/Port and Target-IP-Adr/Port of the request. The meta-information should be designed, that it can later easily extended to also cover connection

Although the Adaptive Platform starts out with Ethernet support, later extension to other networks (CAN, FlexRay) should already be prepared. Additionally there is at least one OEM, which has its own DoIP implementation, which differs from ISO 13400. It should be possible to integrate this DoIP

4

**[RS\_Diag\_04171] Synchronous and asynchronous interaction with external ser-**

The diagnostic in AUTOSAR shall support both types of interaction:

• Calling a service processor synchronously, which means a blocking call until the service processor returns the final result (pos./neg. response,

• Calling a service processor asynchronously, which means a call to the service processor, where the service processor returns, that the job is not yet finished and later reports back to diagnostic in AUTOSAR via a

separate callback, that the service processing has finished.

**[RS\_Diag\_04173] Different signature types, when delegating processing of UDS**

delegating processing of UDS service to the application:

5

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

described in the configuration.

The diagnostic in AUTOSAR shall support the following signatures, when

• Untyped interface, where the entire payload including SID and sub-service is given as a byte array to service processors • Typed interface per SID, sub-service and data element, where a mapping from the UDS parameters/data stream to datatypes is

For long running service processing, which delegate the processing to own worker threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-67-0)

<span id="page-68-0"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*AppliesTo:* AP *Dependencies:* –

**vice processors** d

*Description:*

*Rationale:*

*AppliesTo:* AP

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-67-0)

<span id="page-68-1"></span>c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

**service to the application** d

*Type:* Valid

*Description:*

69 of 74

*Type:* Valid

*Use Case:* Flexibility for service processor implementations.

optional out parameters).

*Use Case:* Flexibility for service processor implementations.

4

Depending on the use case/complexity of the UDS service and its parameters, it is much more efficient to do the parsing/interpretation in the implementation of the service processor. On the other hand, there are use cases, where the description of mapping from UDS data stream to interface type has the benefit, that the service processor implementation may stay unchanged, where the mapping description may be adapted to an altered on the wire representation.

*Rationale:*

*AppliesTo:* AP

*Type:* Valid

*AppliesTo:* AP

*Type:* Valid

*AppliesTo:* AP *Dependencies:* –

*Description:*

70 of 74

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-67-0)

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-67-0)

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

instances.

c*[\(RS\\_Main\\_00260,](#page-71-0) [RS\\_Main\\_00420\)](#page-72-4)*

*Use Case:* Flexibility for service processor implementations.

*Use Case:* Flexibility for service processor implementations.

shall be diagnosed on its own.

diagnosed separately.

<span id="page-69-0"></span>**[RS\_Diag\_04174] Provide SA and TA to external service processors** d

<span id="page-69-1"></span>**[RS\_Diag\_04216] Support for multiple Diagnostic Server Instances** d

*Description:* The diagnostic in AUTOSAR shall provide source and target address to the

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the tester (SA) or on the target.

external service processor, which is processing the UDS service request.

The Diagnostics in AUTOSAR shall be able to handle multiple Diagnostic Server Instances. Each Diagnostic Server Instance shall be addressable by its own set of target address and they shall be almost independent of each other.

Exceptions like EcuReset needs to be coordinated between the server

*Rationale:* Software on AP is grouped in so called SoftwareClusters, and each cluster

*Use Case:* Multiple SoftwareClusters deployed on single AP and each SoftwareCluster is

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

[\[RS\\_Diag\\_04003\]](#page-63-2) [\[RS\\_Diag\\_04005\]](#page-19-1) [\[](#page-19-0) [RS\\_Diag\\_04006\]](#page-19-0) [\[RS\\_Diag\\_04007\]](#page-59-1) [\[RS\\_Diag\\_04011\]](#page-63-1) [\[RS\\_Diag\\_04015\]](#page-61-1) [\[RS\\_Diag\\_04016\]](#page-18-2) [\[RS\\_Diag\\_04019\]](#page-61-2) [\[RS\\_Diag\\_04020\]](#page-18-0) [\[RS\\_Diag\\_04021\]](#page-59-2) [\[RS\\_Diag\\_04024\]](#page-61-0) [\[RS\\_Diag\\_04031\]](#page-57-0) [\[RS\\_Diag\\_04032\]](#page-60-0) [\[RS\\_Diag\\_04033\]](#page-17-1) [\[RS\\_Diag\\_04057\]](#page-49-3) [\[RS\\_Diag\\_04058\]](#page-60-1) [\[RS\\_Diag\\_04059\]](#page-17-0) [\[RS\\_Diag\\_04063\]](#page-32-2) [\[RS\\_Diag\\_04064\]](#page-15-1) [\[RS\\_Diag\\_04100\]](#page-20-1) [\[RS\\_Diag\\_04107\]](#page-23-2) [\[RS\\_Diag\\_04119\]](#page-18-1) [\[RS\\_Diag\\_04120\]](#page-62-0) [\[RS\\_Diag\\_04121\]](#page-62-1) [\[RS\\_Diag\\_04135\]](#page-20-0) [\[RS\\_Diag\\_04147\]](#page-64-0) [\[RS\\_Diag\\_04156\]](#page-22-1) [\[RS\\_Diag\\_04157\]](#page-22-0) [\[RS\\_Diag\\_04159\]](#page-21-1) [\[RS\\_Diag\\_04162\]](#page-58-2) [\[RS\\_Diag\\_04166\]](#page-65-2) [\[RS\\_Diag\\_04189\]](#page-39-0) [\[RS\\_Diag\\_04190\]](#page-39-1) [\[RS\\_Diag\\_04195\]](#page-41-0) [\[RS\\_Diag\\_04198\]](#page-44-0) [\[RS\\_Diag\\_04199\]](#page-44-1) [\[RS\\_Diag\\_04205\]](#page-38-0) [\[RS\\_Diag\\_04206\]](#page-38-1) [\[RS\\_Diag\\_04208\]](#page-45-0) [\[RS\\_Diag\\_04209\]](#page-65-3) [\[RS\\_Diag\\_04210\]](#page-66-0) [\[RS\\_Diag\\_04211\]](#page-41-1) [\[RS\\_Diag\\_04218\]](#page-45-1) [\[RS\\_Diag\\_04220\]](#page-57-1) [\[RS\\_Diag\\_04221\]](#page-57-2) [\[RS\\_Diag\\_04222\]](#page-45-2) [\[RS\\_Diag\\_04223\]](#page-58-0) [\[RS\\_Diag\\_04224\]](#page-46-0)

[\[RS\\_Diag\\_04243\]](#page-64-1)

[\[RS\\_Diag\\_04077\]](#page-22-2)

[\[RS\\_Diag\\_04182\]](#page-36-0) [\[RS\\_Diag\\_04183\]](#page-36-1) [\[RS\\_Diag\\_04185\]](#page-36-2) [\[RS\\_Diag\\_04186\]](#page-37-0) [\[RS\\_Diag\\_04194\]](#page-40-2) [\[RS\\_Diag\\_04204\]](#page-37-1)

[\[RS\\_Diag\\_04230\]](#page-27-1) [\[RS\\_Diag\\_04232\]](#page-28-1) [\[RS\\_Diag\\_04233\]](#page-29-0) [\[RS\\_Diag\\_04234\]](#page-29-1) [\[RS\\_Diag\\_04235\]](#page-30-0) [\[RS\\_Diag\\_04236\]](#page-30-1) [\[RS\\_Diag\\_04237\]](#page-30-2) [\[RS\\_Diag\\_04238\]](#page-31-0) [\[RS\\_Diag\\_04239\]](#page-31-1) [\[RS\\_Diag\\_04240\]](#page-32-0)

Document ID 4: AUTOSAR\_RS\_Diagnostics

<span id="page-70-0"></span>**4.4 Configuration**

<span id="page-70-1"></span>**5 Requirements Tracing**

<span id="page-70-2"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-70-5"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

<span id="page-70-3"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an

71 of 74

<span id="page-70-4"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

Applications

The following tables reference the requirements specified in [\[1\]](#page-72-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

development of reliable systems

standardized software interface for communication between

— AUTOSAR CONFIDENTIAL —

abstraction from hardware

access to ECU data and

**Requirement Description Satisfied by**

[\[RS\\_Diag\\_04002\]](#page-49-2) [\[RS\\_Diag\\_04003\]](#page-63-2) [\[RS\\_Diag\\_04059\]](#page-17-0) [\[RS\\_Diag\\_04067\]](#page-34-0) [\[RS\\_Diag\\_04068\]](#page-13-1) [\[RS\\_Diag\\_04071\]](#page-25-1) [\[RS\\_Diag\\_04091\]](#page-24-1) [\[RS\\_Diag\\_04093\]](#page-51-1) [\[RS\\_Diag\\_04097\]](#page-33-1) [\[RS\\_Diag\\_04098\]](#page-21-0) [\[RS\\_Diag\\_04110\]](#page-52-2) [\[RS\\_Diag\\_04111\]](#page-53-0) [\[RS\\_Diag\\_04112\]](#page-47-3) [\[RS\\_Diag\\_04113\]](#page-53-1) [\[RS\\_Diag\\_04115\]](#page-14-1) [\[RS\\_Diag\\_04117\]](#page-23-1) [\[RS\\_Diag\\_04118\]](#page-50-1) [\[RS\\_Diag\\_04120\]](#page-62-0) [\[RS\\_Diag\\_04121\]](#page-62-1) [\[RS\\_Diag\\_04123\]](#page-51-0) [\[RS\\_Diag\\_04124\]](#page-50-0) [\[RS\\_Diag\\_04126\]](#page-52-1) [\[RS\\_Diag\\_04127\]](#page-16-1) [\[RS\\_Diag\\_04129\]](#page-48-0) [\[RS\\_Diag\\_04131\]](#page-23-0) [\[RS\\_Diag\\_04133\]](#page-32-1) [\[RS\\_Diag\\_04136\]](#page-26-0) [\[RS\\_Diag\\_04137\]](#page-54-1) [\[RS\\_Diag\\_04139\]](#page-47-4) [\[RS\\_Diag\\_04140\]](#page-26-1) [\[RS\\_Diag\\_04141\]](#page-27-0) [\[RS\\_Diag\\_04147\]](#page-64-0) [\[RS\\_Diag\\_04148\]](#page-33-0) [\[RS\\_Diag\\_04150\]](#page-12-3) [\[RS\\_Diag\\_04151\]](#page-25-0) [\[RS\\_Diag\\_04153\]](#page-63-0) [\[RS\\_Diag\\_04155\]](#page-55-0) [\[RS\\_Diag\\_04160\]](#page-55-1) [\[RS\\_Diag\\_04161\]](#page-49-0) [\[RS\\_Diag\\_04163\]](#page-48-1) [\[RS\\_Diag\\_04164\]](#page-15-0) [\[RS\\_Diag\\_04165\]](#page-56-1) [\[RS\\_Diag\\_04166\]](#page-65-2) [\[RS\\_Diag\\_04167\]](#page-66-1) [\[RS\\_Diag\\_04168\]](#page-66-2) [\[RS\\_Diag\\_04169\]](#page-67-0) [\[RS\\_Diag\\_04170\]](#page-67-1) [\[RS\\_Diag\\_04171\]](#page-68-0) [\[RS\\_Diag\\_04172\]](#page-16-0) [\[RS\\_Diag\\_04173\]](#page-68-1) [\[RS\\_Diag\\_04174\]](#page-69-0) [\[RS\\_Diag\\_04177\]](#page-16-2) [\[RS\\_Diag\\_04178\]](#page-35-0) [\[RS\\_Diag\\_04179\]](#page-34-1) [\[RS\\_Diag\\_04180\]](#page-35-2) [\[RS\\_Diag\\_04189\]](#page-39-0) [\[RS\\_Diag\\_04190\]](#page-39-1) [\[RS\\_Diag\\_04192\]](#page-40-0) [\[RS\\_Diag\\_04194\]](#page-40-2) [\[RS\\_Diag\\_04195\]](#page-41-0) [\[RS\\_Diag\\_04196\]](#page-41-2) [\[RS\\_Diag\\_04197\]](#page-43-2) [\[RS\\_Diag\\_04198\]](#page-44-0) [\[RS\\_Diag\\_04199\]](#page-44-1) [\[RS\\_Diag\\_04200\]](#page-12-2) [\[RS\\_Diag\\_04201\]](#page-35-1) [\[RS\\_Diag\\_04202\]](#page-37-2) [\[RS\\_Diag\\_04203\]](#page-42-0) [\[RS\\_Diag\\_04205\]](#page-38-0) [\[RS\\_Diag\\_04206\]](#page-38-1) [\[RS\\_Diag\\_04208\]](#page-45-0) [\[RS\\_Diag\\_04209\]](#page-65-3) [\[RS\\_Diag\\_04210\]](#page-66-0) [\[RS\\_Diag\\_04213\]](#page-47-2) [\[RS\\_Diag\\_04214\]](#page-13-0) [\[RS\\_Diag\\_04215\]](#page-55-2) [\[RS\\_Diag\\_04216\]](#page-69-1) [\[RS\\_Diag\\_04217\]](#page-56-0) [\[RS\\_Diag\\_04218\]](#page-45-1) [\[RS\\_Diag\\_04219\]](#page-40-1) [\[RS\\_Diag\\_04222\]](#page-45-2) [\[RS\\_Diag\\_04224\]](#page-46-0) [\[RS\\_Diag\\_04225\]](#page-14-0) [\[RS\\_Diag\\_04226\]](#page-42-1) [\[RS\\_Diag\\_04227\]](#page-43-0) [\[RS\\_Diag\\_04228\]](#page-43-1) [\[RS\\_Diag\\_04231\]](#page-28-0) [\[RS\\_Diag\\_04241\]](#page-54-0) [\[RS\\_Diag\\_04242\]](#page-46-1) [\[RS\\_Diag\\_04243\]](#page-64-1)

<span id="page-71-0"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

72 of 74

diagnostics means during runtime, for production and

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

services purposes

[\[RS\\_Diag\\_04067\]](#page-34-0) [\[RS\\_Diag\\_04068\]](#page-13-1) [\[RS\\_Diag\\_04097\]](#page-33-1) [\[RS\\_Diag\\_04105\]](#page-24-0) [\[RS\\_Diag\\_04109\]](#page-52-0) [\[RS\\_Diag\\_04110\]](#page-52-2) [\[RS\\_Diag\\_04111\]](#page-53-0) [\[RS\\_Diag\\_04113\]](#page-53-1) [\[RS\\_Diag\\_04124\]](#page-50-0) [\[RS\\_Diag\\_04125\]](#page-25-2) [\[RS\\_Diag\\_04169\]](#page-67-0) [\[RS\\_Diag\\_04170\]](#page-67-1) [\[RS\\_Diag\\_04171\]](#page-68-0) [\[RS\\_Diag\\_04172\]](#page-16-0) [\[RS\\_Diag\\_04173\]](#page-68-1) [\[RS\\_Diag\\_04174\]](#page-69-0) [\[RS\\_Diag\\_04192\]](#page-40-0) [\[RS\\_Diag\\_04204\]](#page-37-1) [\[RS\\_Diag\\_04216\]](#page-69-1) [\[RS\\_Diag\\_04219\]](#page-40-1)

[\[RS\\_Diag\\_04225\]](#page-14-0)

[\[RS\\_Diag\\_04077\]](#page-22-2)

<span id="page-72-4"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-72-5"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-72-0"></span>**6 References**

<span id="page-72-3"></span>**6.2.1 ITEA-EAST**

sion 1.0 or higher

seq.

73 of 74

<span id="page-72-6"></span>[1] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-72-1"></span>**6.1 Deliverables of AUTOSAR**

*AUTOSAR\_SRS\_BSWGeneral.pdf*

<span id="page-72-2"></span>**6.2 Related standards and norms**

1. General Requirements of Basic Software Modules:

2. Specification of the Virtual Functional Bus : *AUTOSAR\_EXP\_VFB.pdf*

3. Software Standardization Template : *AUTOSAR\_TPS\_StandardizationTemplate.pdf*

1. D1.5-General Architecture; ITEAEAST-EEA, Version 1.0; chapter 3, page 72 et

2. D2.1-Embedded Basic Software Structure Requirements; ITEAEAST-EEA, Ver-

3. D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or higher.

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

1. ISO 14229-1 Unified diagnostic services (UDS) Part 1: Specification and Re-

2. ISO 15031-5 Communication between vehicle and external equipment for emissions related diagnostics Part 5: Emissions related diagnostic services (2005-01-

3. ISO 15765-3 Diagnostics on controller area network (CAN) Part 3: Implementa-

4. ISO 15765-4 Diagnostics on controller area network (CAN) Part 4: Requirements

— AUTOSAR CONFIDENTIAL —

Document ID 4: AUTOSAR\_RS\_Diagnostics

tion of unified diagnostic services (UDS on CAN) (2004-10-06)

for emissions-related systems (2005-01-04)

<span id="page-73-0"></span>**6.2.2 ISO**

13)

74 of 74

quirements (v.2013)