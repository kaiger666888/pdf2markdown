• New requirements for CP and AP

CP and AP

Logging)

CP and AP

CP and AP

CP and AP

published

5

1 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

support

• Correction of requirement assignment to

• Added further requirements for SOVD support (e.g. for SW Update and

• Correction of requirement assignment to

• Correction of requirement assignment to

• Additional requirement for SW Cluster

• Correction of requirement assignment to

• Changed Document Status from Final to

support in AUTOSAR Classic

• Renamed to RS Diagnostics

• New requirements for CP and AP

• New requirements for CP and AP

• New requirements for CP and AP

• Additional requirements for SOVD

• New requirements for CP and AP

**Document Title** Requirements on Diagnostics

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 4

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

4

• No content changes

• Minor corrections

requirements

"Foundation"–

conformance

services

virtual ECUs

PDU router

5

2 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

• New requirements for CP and AP

• New requirements for CP and AP

• Update of requirements tracing

• New requirments for CP and AP

• Merge and alignment with AP

• Common requirements for CP and AP

• –Migration of document to standard

• Additional requirements for ISO14229-1

• Parallel processing of OBD and UDS

• Independent fault memory access for

• Clarification of bootloader interaction

• Interfaces for DCM communication via

• Rework of document structure

• Restructured document

• Restructured chapter 4

• Removed reference to HIS

• Parallel access for DEM

• Structural optimization of document

• Structural optimization of document

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

2015-07-31 4.2.2

• Support of WWH-OBD (Major change)

("RequestFileTransfer"), (Change)

• Added new requirements for runtime errors and transient errors (Change)

• New requirement for processing a new

• New requirement for event management

• OBD-specific configuration capabilities

• Support of UDS service \$38

• Aging of events (Change)

request in DEM

mechanisms in DEM

• Event de-bouncing in DEM

Record handling in DEM

• Support of SAE J1939

Document

according to

Tracing

5

3 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

BSW04088)

• Freeze Frame and Extended Data

• Link Requiriement with BSW Feature

• Updating format of requirements

TPS\_StandardizationTemplate

• Clarification of DET functionality

• Formal Rework for Requirements

• Clarification of DET functionality (remove

in DCM and DEM

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

• Document structure reworked and

• Introduce the approach for functional

• Improvement of DEM behavior

• Added requirements for further diagnostic modules (DLT/DET)

• Remove requirement BSW04062

• Added requirement [SRS\_Diag\_04082]

• Document meta information extended

• Small layout adaptations made

diagnostics of SW-Cs

• Legal disclaimer revised

• Legal disclaimer revised

• "Advice for users" revised

• Legal Disclaimer revised

• Minor formal changes

• Initial Release

4 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

• "Revision Information" added

for OBDII support

4

extended

description

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2010-09-30 3.1.5

2008-08-13 3.1.1

2007-12-21 3.0.1

2007-01-24 2.1.15

2006-11-28 2.1

2006-05-16 2.0

2005-05-31 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of the Document](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-12-0) 13

[3 Conventions to be used](#page-13-0) 14

[4 Requirements Specification](#page-14-0) 15

[4.1 Common Diagnostic requirements for Classic and Adaptive Platform](#page-14-1) . . 15 [\[RS\\_Diag\\_04200\] Support event combination](#page-14-2) . . . . . . . . . . . . . . . . 15

[\[RS\\_Diag\\_04150\] Support the primary fault memory defined by ISO](#page-14-3)

[\[RS\\_Diag\\_04214\] Support the user defined fault memories defined by](#page-14-4)

[\[RS\\_Diag\\_04068\] The diagnostic in AUTOSAR shall support event spe-](#page-15-0)

[\[RS\\_Diag\\_04225\] The diagnostic in AUTOSAR shall support event spe-](#page-15-1)

[\[RS\\_Diag\\_04115\] The optional parameter DTCSettingControlOption-](#page-16-0)

[\[RS\\_Diag\\_04064\] Provide configurable buffer sizes for storage of the](#page-16-1)

[\[RS\\_Diag\\_04172\] Inform external service processors about outcome of](#page-16-2)

[\[RS\\_Diag\\_04127\] Configurable record numbers and trigger options for](#page-17-0)

[\[RS\\_Diag\\_04033\] Support the upload/download services for read-](#page-18-0)

[\[RS\\_Diag\\_04119\] Handle the execution of diagnostic services according](#page-18-2)

[\[RS\\_Diag\\_04016\] Support "Busy handling" by sending a negative re-](#page-19-0)

6 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

[\[RS\\_Diag\\_04177\] Custom diagnostic services](#page-17-1) . . . . . . . . . . . . . . . 18 [\[RS\\_Diag\\_04059\] Configuration of timing parameters](#page-17-2) . . . . . . . . . . . 18

[\[RS\\_Diag\\_04020\] Suppress responses to diagnostic tool requests](#page-18-1) . . . . 19

[\[RS\\_Diag\\_04006\] Manage session handling](#page-19-1) . . . . . . . . . . . . . . . . . 20 [\[RS\\_Diag\\_04005\] Manage Security Access level handling](#page-20-0) . . . . . . . . . 21 [\[RS\\_Diag\\_04135\] Support UDS service \\$38 \(RequestFileTransfer\)](#page-20-1) . . . . 21 [\[RS\\_Diag\\_04098\] Interact with standard bootloader](#page-20-2) . . . . . . . . . . . . 21 [\[RS\\_Diag\\_04159\] Control of DTC storage](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [\[RS\\_Diag\\_04157\] Reporting of DTCs and related data](#page-21-1) . . . . . . . . . . . 22 [\[RS\\_Diag\\_04156\] Support DTCFunctionalUnit](#page-21-2) . . . . . . . . . . . . . . . 22

[ing/writing data in an ECU in an extended and manufacturer](#page-18-0)

[14229-1](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[ISO 14229-1](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[\(According to ISO 14229-1 Appendix D\)](#page-15-0) . . . . . . . . . . . . . 16

[cific time base debounce counters](#page-15-1) . . . . . . . . . . . . . . . . 16

[limited to GroupOfDTC](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17

[events, status information and environmental data](#page-16-1) . . . . . . . 17

[the final response](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17

[DTCSnapshotRecords and DTCExtendedDataRecords](#page-17-0) . . . . 18

[specific diagnostic session](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19

[to the assigned diagnostic session](#page-18-2) . . . . . . . . . . . . . . . . 19

[sponse 0x78](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[cific debounce counters to improve signal quality internally](#page-15-0)

[Record as part of UDS service ControlDTCSetting shall be](#page-16-0)

**Contents**

[\[RS\\_Diag\\_04077\] Uses standard mechanisms provided by persistency](#page-22-0)

[\[RS\\_Diag\\_04071\] Process events according to their defined importance](#page-24-1)

[\[RS\\_Diag\\_04140\] Aging for UDS status bits "confirmedDTC" and "test-](#page-25-1)

[\[RS\\_Diag\\_04063\] Process a dedicated event identifier for each moni-](#page-29-2)

[\[RS\\_Diag\\_04148\] Provide capabilities to inform applications about diag-](#page-30-0)

[\[RS\\_Diag\\_04097\] Decentralized and modular diagnostic configuration in](#page-30-1)

[\[RS\\_Diag\\_04067\] Provide the diagnostic status information according to](#page-31-0)

[\[RS\\_Diag\\_04201\] Support a configuration to assign specific events to a](#page-32-0)

[\[RS\\_Diag\\_04180\] Process all UDS Services related to diagnostic fault](#page-32-1)

[\[RS\\_Diag\\_04182\] Provide an application interface to change operation](#page-32-2)

[\[RS\\_Diag\\_04186\] Notify applications about the start or restart of an op-](#page-33-2)

7 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

[\[RS\\_Diag\\_04183\] Notify interested parties about event status changes](#page-33-0) . . 34 [\[RS\\_Diag\\_04185\] Notify applications about the clearing of an event](#page-33-1) . . . 34

[\[RS\\_Diag\\_04204\] Provide the current status of each warning indicator.](#page-33-3) . . 34

[\[RS\\_Diag\\_04179\] Provide interfaces for monitoring application.](#page-31-1) . . . . . . 32 [\[RS\\_Diag\\_04178\] Support operation cycles according to ISO 14229-1](#page-31-2) . . 32

[toring path to support an autonomous handling of different](#page-29-2)

[events/faults](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[nostic data changes](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31

[applications](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[ISO 14229-1](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[customer specific DTC](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33

[memory of ISO 14229-1 internally](#page-32-1) . . . . . . . . . . . . . . . . 33

[cycles states](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[eration cycle](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[\[RS\\_Diag\\_04125\] Event debounce counter shall be configurable](#page-24-2) . . . . . 25 [\[RS\\_Diag\\_04136\] Configurable "confirmed" threshold](#page-25-0) . . . . . . . . . . . 26

[\[RS\\_Diag\\_04232\] Access rights in client certificates](#page-25-2) . . . . . . . . . . . . 26 [\[RS\\_Diag\\_04233\] Access granularity of diagnostic services](#page-26-0) . . . . . . . . 27 [\[RS\\_Diag\\_04234\] Binary compatibility of white list for individual access](#page-27-0) . 28 [\[RS\\_Diag\\_04235\] Client certificate validity](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [\[RS\\_Diag\\_04236\] Client certificate target identification](#page-27-2) . . . . . . . . . . . 28 [\[RS\\_Diag\\_04237\] Client certificate evaluation](#page-28-0) . . . . . . . . . . . . . . . . 29 [\[RS\\_Diag\\_04238\] Logging certificate evaluation](#page-28-1) . . . . . . . . . . . . . . 29 [\[RS\\_Diag\\_04239\] Diagnostic services in deauthenticated state](#page-28-2) . . . . . . 29 [\[RS\\_Diag\\_04240\] Application based authentication](#page-29-0) . . . . . . . . . . . . . 30 [\[RS\\_Diag\\_04133\] Aging for event memory entries](#page-29-1) . . . . . . . . . . . . . 30

[\[RS\\_Diag\\_04131\] Consistent event management mechanisms](#page-22-1) . . . . . . 23 [\[RS\\_Diag\\_04117\] Configurable behavior for DTC deletion](#page-22-2) . . . . . . . . . 23 [\[RS\\_Diag\\_04107\] Provide defensive behavior](#page-22-3) . . . . . . . . . . . . . . . . 23 [\[RS\\_Diag\\_04105\] Event memory management](#page-23-0) . . . . . . . . . . . . . . . 24 [\[RS\\_Diag\\_04091\] Notification about valid freeze frame data to applications](#page-23-1)24 [\[RS\\_Diag\\_04151\] Event status handling](#page-24-0) . . . . . . . . . . . . . . . . . . . 25

[modules](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[like priority and/or severity](#page-24-1) . . . . . . . . . . . . . . . . . . . . 25

[FailedSinceLastClear"](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . 26

[\[RS\\_Diag\\_04205\] Support of SnapshotRecords](#page-34-0) . . . . . . . . . . . . . . . 35 [\[RS\\_Diag\\_04206\] Support of ExtendedDataRecords](#page-34-1) . . . . . . . . . . . . 35

[shotRecords and ExtendedDataRecords](#page-35-0) . . . . . . . . . . . . 36

[and ExtendedDataRecords](#page-35-1) . . . . . . . . . . . . . . . . . . . . 36

[conditions](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[conditions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[the configured event memory](#page-36-2) . . . . . . . . . . . . . . . . . . . 37

[fined in ISO 14229-2](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . 38

[quests](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[curity management of ISO 14229 internally](#page-39-2) . . . . . . . . . . . 40

[cessed or not](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[diagnostic security level changes on each tester connection.](#page-40-1) . 41

[Dentifier](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[degradation](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[cording to ISO 14229-1](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42

[and send diagnostic data](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43

[memory entries](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[anism at runtime to decide if a UDS request shall be pro-](#page-40-0)

[\[RS\\_Diag\\_04189\] Support a fine grained configuration for Snap-](#page-35-0)

[\[RS\\_Diag\\_04190\] Usage of internal data elements in SnapshotRecords](#page-35-1)

[\[RS\\_Diag\\_04192\] Provide the ability to handle event specific enable](#page-35-2)

[\[RS\\_Diag\\_04219\] Provide the ability to handle event specific storage](#page-36-0)

[\[RS\\_Diag\\_04195\] Chronological reporting order of the DTCs located in](#page-36-2)

[\[RS\\_Diag\\_04196\] UDS Service handling for all diagnostic services de-](#page-37-2)

[\[RS\\_Diag\\_04203\] Common checks on all supported UDS Services Re-](#page-38-0)

[\[RS\\_Diag\\_04198\] Process all UDS Services related to session and se-](#page-39-2)

[\[RS\\_Diag\\_04199\] Provide a configurable UDS service execution mech-](#page-40-0)

[\[RS\\_Diag\\_04208\] Inform the application about diagnostic session and](#page-40-1)

[\[RS\\_Diag\\_04218\] Support of UDS service 0x2F InputOutputControlByI-](#page-40-2)

[\[RS\\_Diag\\_04222\] Independence of clearing DTC status and system](#page-41-0)

[\[RS\\_Diag\\_04224\] Support the UDS service 0x31 \(RoutineControl\) ac-](#page-41-1)

[\[RS\\_Diag\\_04147\] Communication with the transport layers to receive](#page-42-0)

[\[RS\\_Diag\\_04109\] Provide an interface to retrieve the number of event](#page-43-1)

8 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

[\[RS\\_Diag\\_04242\] The DoIP module shall support Vehicle Internal Testers.](#page-41-2) 42

[\[RS\\_Diag\\_04244\] Support sub-function 0x04 of UDS service 0x19.](#page-42-1) . . . . 43 [\[RS\\_Diag\\_04245\] Support sub-function 0x06 of UDS service 0x19.](#page-42-2) . . . . 43 [\[RS\\_Diag\\_04058\] Ability to access different event memories](#page-42-3) . . . . . . . 43 [\[RS\\_Diag\\_04160\] ResponseOnEvent according to ISO 14229-1](#page-43-0) . . . . . 44

[\[RS\\_Diag\\_04194\] ClearDTC shall be accessible for applications](#page-36-1) . . . . . 37

[\[RS\\_Diag\\_04211\] Persistent storage of DTC status and environmental data3](#page-37-0)8 [\[RS\\_Diag\\_04220\] Support DTCs suppression](#page-37-1) . . . . . . . . . . . . . . . . 38

[\[RS\\_Diag\\_04226\] Diagnostic session check](#page-38-1) . . . . . . . . . . . . . . . . . 39 [\[RS\\_Diag\\_04227\] Common check for Security Access](#page-38-2) . . . . . . . . . . . 39 [\[RS\\_Diag\\_04228\] Common check for Message lengths](#page-39-0) . . . . . . . . . . 40 [\[RS\\_Diag\\_04197\] Clearing the user defined fault memory](#page-39-1) . . . . . . . . . 40

[\[RS\\_Diag\\_04246\] Support of UDS service DynamicallyDefineDataIden-](#page-44-0)

[\[RS\\_Diag\\_04215\] Support of UDS service ReadDataByPeriodicIdenti-](#page-44-1)

[\[RS\\_Diag\\_04124\] Store the current debounce counter value nonvolatile](#page-46-1)

[\[RS\\_Diag\\_04270\] Notify applications about the changes of enable con-](#page-46-2)

[\[RS\\_Diag\\_04271\] Support of Transmit Certificate](#page-47-0) . . . . . . . . . . . . . . 48 [\[RS\\_Diag\\_04272\] Support of secure data coding](#page-47-1) . . . . . . . . . . . . . . 48 [\[RS\\_Diag\\_04209\] Pseudo parallel client interaction according to ISO](#page-47-2) . . . 48 [4.2 Diagnostic requirements for the Classic Platform](#page-48-0) . . . . . . . . . . . . . 49 [4.2.1 Functional Requirements](#page-48-1) . . . . . . . . . . . . . . . . . . . . . 49 [\[RS\\_Diag\\_04112\] The DEM module shall support DTCs according](#page-48-2)

[\[RS\\_Diag\\_04139\] Support subfunction 0x42 of UDS service 0x19](#page-48-3) . 49 [\[RS\\_Diag\\_04129\] Provide OBD-specific configuration capabilities](#page-49-0) . . 50 [\[RS\\_Diag\\_04163\] Parallel OBD and UDS processing](#page-49-1) . . . . . . . . . 50 [\[RS\\_Diag\\_04161\] Provide support for the ASMIP algorithm](#page-49-2) . . . . . 50 [\[RS\\_Diag\\_04230\] Support of UDS service 0x29 \(Authentication\)](#page-50-0) . . 51 [4.2.2 Fault Memory Management](#page-50-1) . . . . . . . . . . . . . . . . . . . . 51 [\[RS\\_Diag\\_04002\] The Diagnostic event \(fault\) management shall](#page-50-2)

[\[RS\\_Diag\\_04057\] Classification of events for series production,](#page-51-0)

[\[RS\\_Diag\\_04155\] Notify applications and BSW modules about up-](#page-54-2)

[\[RS\\_Diag\\_04217\] Adding the Lamp status pertinent to a specific](#page-55-0)

[\[RS\\_Diag\\_04165\] Triggering of multiple events upon a master](#page-55-1)

9 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

[\[RS\\_Diag\\_04123\] Harmonized Driving//WarmUp cycles](#page-51-1) . . . . . . . 52 [\[RS\\_Diag\\_04126\] Configurable suppression of events](#page-51-2) . . . . . . . . 52 [\[RS\\_Diag\\_04110\] SAE J1939 lamp status](#page-52-0) . . . . . . . . . . . . . . . 53 [\[RS\\_Diag\\_04111\] SAE J1939 Expanded-FreezeFrame](#page-52-1) . . . . . . . . 53 [\[RS\\_Diag\\_04113\] Support a set of SAE J1939 DM-messages](#page-53-0) . . . . 54 [\[RS\\_Diag\\_04241\] Support for unsupported SAE J1939 DM-messages5](#page-54-0)5 [\[RS\\_Diag\\_04137\] Definition of replacement failure](#page-54-1) . . . . . . . . . . 55

[\[RS\\_Diag\\_04248\] Support of session control service](#page-44-2) . . . . . . . . . . . . 45 [\[RS\\_Diag\\_04249\] Support of session layer service](#page-45-0) . . . . . . . . . . . . . 46 [\[RS\\_Diag\\_04093\] Memory overflow indication](#page-45-1) . . . . . . . . . . . . . . . . 46 [\[RS\\_Diag\\_04118\] Optionally support event displacement](#page-45-2) . . . . . . . . . 46 [\[RS\\_Diag\\_04120\] Support a predefined AddressAndLengthFormatIdentifier4](#page-46-0)7

[tifier \(0x2C\) with subfunction 0x01 \(defineByIdentifier\)](#page-44-0) . . . . . 45

[fier \(0x2A\)](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[to over a powerdown cycle](#page-46-1) . . . . . . . . . . . . . . . . . . . . 47

[ditions](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[to SAE J1939](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . 49

[be established as Basic SW Module](#page-50-2) . . . . . . . . . . 51

[OBD and expert usage](#page-51-0) . . . . . . . . . . . . . . . . . . 52

[dates of event related data](#page-54-2) . . . . . . . . . . . . . . . . 55

[shall be codified in the same format of DM31](#page-55-0) . . . . . 56

[event is reported](#page-55-1) . . . . . . . . . . . . . . . . . . . . . 56

[Fault Event/DTC available as DemInternalDataClass](#page-55-0)

[\[RS\\_Diag\\_04031\] Notify the Function Inhibition Manager \(FIM\)](#page-55-2)

[\[RS\\_Diag\\_04221\] In-Use-Monitor Performance Ratio indicates](#page-56-0)

[\[RS\\_Diag\\_04250\] Support subfunction 0x1A and 0x56 of UDS ser-](#page-56-2)

[\[RS\\_Diag\\_04253\] Support separated DTCs for UDS and OBD](#page-57-1)

[4.2.3 Diagnostic Communication](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [\[RS\\_Diag\\_04021\] Handling of different diagnostic sessions in parallel](#page-60-1) 61

[\[RS\\_Diag\\_04032\] Different diagnostic addresses shall be sup-](#page-60-2)

[\[RS\\_Diag\\_04024\] Access and handle specific data elements and](#page-60-3)

[\[RS\\_Diag\\_04019\] Provide confirmation after transmit diagnostic re-](#page-61-0)

[\[RS\\_Diag\\_04121\] Provide the handling of service DynamicallyDe-](#page-61-1)

[\[RS\\_Diag\\_04247\] Support of UDS service DynamicallyDefine-](#page-63-1)

[\[RS\\_Diag\\_04167\] Conversation preemption/abortion](#page-64-3) . . . . . . . . . . . . 65 [\[RS\\_Diag\\_04168\] Adding of user-defined transport layers](#page-65-0) . . . . . . . . . 66

[\[RS\\_Diag\\_04169\] Provide an interface for external UDS service proces-](#page-65-1)

10 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

[\[RS\\_Diag\\_04153\] Support generic connections](#page-61-2) . . . . . . . . . . . . 62 [\[RS\\_Diag\\_04011\] Provide diagnostic state information to applications6](#page-62-0)3 [\[RS\\_Diag\\_04003\] Network independent design](#page-62-1) . . . . . . . . . . . . 63 [\[RS\\_Diag\\_04243\] Update of constant parameters through diagnostics6](#page-63-0)4

[\[RS\\_Diag\\_04015\] Timing handling according to ISO14229-2](#page-63-2) . . . . 64 [4.2.4 Function Inhibition Manager \(FIM\)](#page-64-0) . . . . . . . . . . . . . . . . 65 [4.3 Diagnostic requirements for the Adaptive Platform](#page-64-1) . . . . . . . . . . . . 65 [\[RS\\_Diag\\_04166\] Several tester conversations in parallel with assigned](#page-64-2)

[\[RS\\_Diag\\_04223\] Support Snapshot Records data pre-storage](#page-56-1) . . . 57

[\[RS\\_Diag\\_04252\] Support of SAE J1979-2](#page-57-0) . . . . . . . . . . . . . . 58

[\[RS\\_Diag\\_04254\] Independent CP Software Cluster development](#page-58-0) . 59 [\[RS\\_Diag\\_04255\] Support of nested data elements for the DID](#page-58-1) . . . 59 [4.2.2.1 DTC and event-related data](#page-59-0) . . . . . . . . . . . . . . . 60

[upon changes of the event status in order to process](#page-55-2)

[how often the OBD system monitors particular com](#page-56-0)[ponents, compared to the amount of the vehicle op-](#page-56-0)

[them according to the SW components dependencies](#page-55-2) 56

[eration](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[vice 0x19](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . 57

[based on J1979-2](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58

[ple diagnostic server instances \(virtual ECUs\)](#page-59-2) . 60

[ported by multiple \(physical\) channels](#page-60-2) . . . . . . . . . 61

[tool](#page-60-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[sponses to the application](#page-61-0) . . . . . . . . . . . . . . . . 62

[fineDataIdentifier according to ISO 14229-1](#page-61-1) . . . . . . 62

[data element groups if requested by an external scan](#page-60-3)

[DataIdentifier \(0x2C\) with subfunction 0x02 \(de-](#page-63-1)

[priorities](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[sors.](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[fineByMemoryAddress\)](#page-63-1) . . . . . . . . . . . . . . . . . 64

[\[RS\\_Diag\\_04162\] Parallel fault memory access](#page-59-1) . . . . . . . 60

[\[RS\\_Diag\\_04164\] Independent event memories for multi-](#page-59-2)

[\[RS\\_Diag\\_04170\] Provide connection specific meta information to ex-](#page-65-2)

[\[RS\\_Diag\\_04171\] Synchronous and asynchronous interaction with ex-](#page-66-0)

[\[RS\\_Diag\\_04173\] Different signature types, when delegating processing](#page-66-1)

[5 Requirements Tracing](#page-72-0) 73

[6 References](#page-74-0) 75

[A Change history of AUTOSAR traceable items](#page-75-0) 76

11 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

[lease R23-11](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [A.1.1 Added Requirements in R23-11](#page-75-2) . . . . . . . . . . . . . . . . . 76 [A.1.2 Changed Requirements in R23-11](#page-75-3) . . . . . . . . . . . . . . . . 76 [A.1.3 Deleted Requirements in R23-11](#page-75-4) . . . . . . . . . . . . . . . . . 76

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-75-1)

[6.1 Deliverables of AUTOSAR](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [6.2 Related standards and norms](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . 75 [6.2.1 ITEA-EAST](#page-74-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [6.2.2 ISO](#page-74-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[\[RS\\_Diag\\_04174\] Provide SA and TA to external service processors](#page-67-0) . . . 68 [\[RS\\_Diag\\_04216\] Support for multiple Diagnostic Server Instances](#page-67-1) . . . . 68 [\[RS\\_Diag\\_04251\] Support of UDS service 0x29 \(Authentication\)](#page-67-2) . . . . . 68 [\[RS\\_Diag\\_04256\] Support of SOVD](#page-67-3) . . . . . . . . . . . . . . . . . . . . . 68 [\[RS\\_Diag\\_04257\] Capability Description](#page-68-0) . . . . . . . . . . . . . . . . . . . 69 [\[RS\\_Diag\\_04258\] Discovering of Entities and Resources](#page-68-1) . . . . . . . . . 69 [\[RS\\_Diag\\_04259\] Fault Memory Access](#page-68-2) . . . . . . . . . . . . . . . . . . . 69 [\[RS\\_Diag\\_04260\] Read / Write Access](#page-68-3) . . . . . . . . . . . . . . . . . . . 69 [\[RS\\_Diag\\_04261\] Configuration Access](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [\[RS\\_Diag\\_04262\] Control of Operations](#page-69-1) . . . . . . . . . . . . . . . . . . . 70 [\[RS\\_Diag\\_04263\] Support of Target Modes](#page-69-2) . . . . . . . . . . . . . . . . . 70 [\[RS\\_Diag\\_04264\] SOVD specific Locking/Semaphore mechanism](#page-70-0) . . . . 71 [\[RS\\_Diag\\_04265\] Software Update](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . 71 [\[RS\\_Diag\\_04266\] Bulk data](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [\[RS\\_Diag\\_04267\] Logging](#page-70-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [\[RS\\_Diag\\_04268\] Authentication](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . 72 [\[RS\\_Diag\\_04269\] SOVD 2 UDS Adapter](#page-71-1) . . . . . . . . . . . . . . . . . . . 72 [4.4 Configuration](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

[ternal service processors](#page-65-2) . . . . . . . . . . . . . . . . . . . . . 66

[ternal service processors](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67

[of UDS service to the application](#page-66-1) . . . . . . . . . . . . . . . . . 67

<span id="page-11-0"></span>**1 Scope of the Document**

be given to related work groups.

considered in this specification

this specification

are to be specified

specific to Classic Platform and Adaptive Platform.

This document specifies system requirements of AUTOSAR Diagnostic. It is meant to be independent of any particular implementation and it contains foundation requirements, common to AUTOSAR Classic and Adaptive Platform, as well as requirements

In the Classic Platform chapter the handling of the legislated OBD and enhanced Diagnostics shall be achieved. As far as possible the set of diagnostic basic software elements should consist of already existing elements of modules of automotive software. Only in case of good reasons valid elements of basic software should be part of the set. If such the definition of these valid elements is not part of this work package. Nevertheless the information about basic software elements additionally required shall

In the Adaptive Platform chapter, some constraints should be notify related to the Adaptive environment: - only support for Ethernet as physical communication infrastructure will be provided, and no other typical bus communication is planned for release 1.0; on these grounds, all classical SRS Diagnostics requirements referring to standards (i.e. J1939) considering other bus protocols (i.e. FlexRay, CAN .. ) were not

- due to insufficient information about the car domains where the AUTOSAR Adaptive Platform will apply, OBD protocol (standardized as ISO 15031) is also not subject of

- Release 1.0 of AUTOSAR Adaptive Platform is planned to be a learning environment for future development as a consequence its interfaces are described with ICC1 (Interface Conformance Class) granularity level, meaning that no internal DM interfaces

12 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

<span id="page-12-0"></span>**2 Acronyms and Abbreviations**

DEM Diagnostic Event Manager

DM Diagnostic Management

DTC Diagnostic Trouble Code

ECU Electronic Control Unit

RTE Runtime Environment

IDL Interface Description Language

OBD On-board Diagnostic (standardized as ISO 15031)

SA Source Address (diagnostics address of the tester)

TA Target Address (diagnostic address of the ECU)

vices)

SID Service Identifier (hexa number to uniquely identify UDS ser-

SWC Software Component (could refer either to Classic Platform SW-C or to Adaptive Platform SW-C)

UDS Unified Diagnostic Specification standardized as ISO 14229

**Table 2.1: Acronyms and Abbreviations**

13 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

0x22 for Read Data by Identifier service

0x2E for Write to Non-Volatile memory service

DID Diagnostic Identifier

CAN Controller Area Network (communication bus)

DoIP Diagnostic over IP - transport protocol for diagnostic services standardized as ISO 13400

**Abbreviation / Acronym: Description:**

<span id="page-13-0"></span>**3 Conventions to be used**

they are used modifies the force of these words.

specification.

the specification.

different course.

this label.

In requirements, the following specific semantics are used :

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY" and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in which

• SHALL: This word means that the definition is an absolute requirement of the

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

• MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

• SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to inter operate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to inter operate with another implementation, which does not

include the option (except, of course, for the feature the option provides).

14 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

<span id="page-14-0"></span>**4 Requirements Specification**

<span id="page-14-2"></span>**[RS\_Diag\_04200] Support event combination** d

ISO 14229-1.

*Rationale:* Storage of fault information for workshops.

*Dependencies:* Production line, garage after reparation,...

defined by ISO 14229-1. *Rationale:* Independent storage of fault information.

*Rationale:* Advanced fault analysis

trigger a single DTC.

technician in the service workshop.

**Platform**

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

–

*Use Case:*

*Supporting Material:*

*Use Case:*

*AppliesTo:* CP, AP

*Dependencies:* –

**1** d

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

<span id="page-14-1"></span>**4.1 Common Diagnostic requirements for Classic and Adaptive**

*Description:* The diagnostic in AUTOSAR shall allow combining several individual events to

<span id="page-14-3"></span>**[RS\_Diag\_04150] Support the primary fault memory defined by ISO 14229-1** d

*Use Case:* The primary fault memory is used to store fault information that is related to

<span id="page-14-4"></span>**[RS\_Diag\_04214] Support the user defined fault memories defined by ISO 14229-**

*Description:* The diagnostic in AUTOSAR shall support the user defined fault memories

*Description:* The diagnostic in AUTOSAR shall support the primary fault memory defined by

Improved clustering and judging of events/faults. Several internal hardware faults of an electronic control unit can be mapped onto a single "ECU internal"

defects in the vehicle and helps the workshops to identify the fault and repair it.

User defined fault memories are used by OEM and Tier1 during development or for storing warranty relevant information inside. This information is also available for workshops or repairing the vehicle if the information stored in the user defined memory it is helpful for this task (e.g. to distinguish defective

maintenance such as miss calibration from obvious malfunctions).

5

15 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

failure to reduce the number of Diagnostic Trouble Codes shown to the

4

<span id="page-15-0"></span>**[RS\_Diag\_04068] The diagnostic in AUTOSAR shall support event specific debounce counters to improve signal quality internally (According to ISO 14229-1**

> The following types of debounce mechanisms shall be supported: The diagnostic in AUTOSAR module shall provide the ability to configure the jump behavior including jump up and jump down threshold value of the debounce counter in case of pre-passed or pre-failed event reporting. If failure detection jitters (e.g. sporadically reported pre-passed events), failure detection must not be delayed or prevented. The provision of jumping behavior of the debounce counter shall ensure the failure detection time because debouncing always starts from a defined starting point.This type of counters can be managed

> All applications and system modules can report events. The diagnostic module processes all these events and is able to provide a central de-bounce behavior

The diagnostic in AUTOSAR shall support event specific time base debounce counters. The time based debouncing use a configurable time instead of counter threshold. The time is reloaded and running after the last monitor result/event status is different to the previous. After the time is exceeded the event has qualified.This type of counters can be managed either internally or

All applications and system modules can report events. The diagnostic module processes all these events and is able to provide a central de-bounce behavior

ISO 14229-1 v.2013

either internally or externally.

for event classification and status management.

for event classification and status management.

16 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

<span id="page-15-1"></span>**[RS\_Diag\_04225] The diagnostic in AUTOSAR shall support event specific time**

*Rationale:* Advanced fault analysis

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

externally.

*Rationale:* Advanced fault analysis

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Supporting Material:*

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

**Appendix D)** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

**base debounce counters** d

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

<span id="page-16-0"></span>**[RS\_Diag\_04115] The optional parameter DTCSettingControlOptionRecord as**

*Rationale:* Currently, no other use case for parameter DTCSettingControlOptionRecord is

*Use Case:* Fault storage is activated and deactivated for one specific DTC or for all DTCs.

<span id="page-16-1"></span>**[RS\_Diag\_04064] Provide configurable buffer sizes for storage of the events,**

from the number of events or event related data size.

*Use Case:* In case of large systems with many events a selection of events shall take place to fulfill NVRAM / RAM constraints of smaller processors.

<span id="page-16-2"></span>**[RS\_Diag\_04172] Inform external service processors about outcome of the final**

5

17 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

DTCSettingControlOptionRecord needs to be used. Therefore, the usage of

Diagnostic in AUTOSAR shall provide configurable buffer sizes to store events, status information and environmental data. Due to resource limitation, only a few of the possible event related data is stored in the ECU. The system designer shall be able to dedicate an amount of non-volatile memory to be

Storage of all event related data is not feasible due to the amount of required memory. This configurable buffer sizes allow to dedicate memory independent

For each UDS service which diagnostic in AUTOSAR delegates to a application for processing, it shall inform the application, whether a response has been

For long running service processing, which delegate the processing to separate threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

**part of UDS service ControlDTCSetting shall be limited to GroupOfDTC** d

ISO14229-1 does not specify how the parameter

the parameter shall be limited to GroupOfDTC.

known than the usage for GroupOfDTC.

ISO14229-1 v.2013

**status information and environmental data** d

used for fault memory storage.

successfully sent out or not.

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**response** d

*Description:*

*Rationale:*

*AppliesTo:* CP, AP

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-65-1)

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

4

<span id="page-17-0"></span>**[RS\_Diag\_04127] Configurable record numbers and trigger options for DTCSnap-**

*Use Case:* Flexible handling of DTCSnapshotRecords and DTCExtendedDataRecords

*Description:* The diagnostic in AUTOSAR shall support the configuration of custom

The diagnostic in AUTOSAR module shall provide the capability to configure record numbers and trigger options for the storage of DTCSnapshotRecords

In some cases diagnostic services beyond the set of services standardized in

Most of the services that are in ISO 14229-1 and are also specified by AUTOSAR. Modifying the existing services behavior or adding customized behavior to existing services (e.g. not having session P2 timing values in the positive response to diagnostic session control or adding specific services such

Every physical layer requires specific timing parameter values therefore it is necessary to include the ability to configure the timing constraints depending on the used network. The timing parameters are set to default values when a

communication starts and shall be changeable at runtime.

5

18 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Use Case:* The diagnostic communication can be done at different networks (e.g.

*Use Case:* Flexibility for service processor implementations.

and DTCExtendedDataRecords.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Rationale:* Advanced fault analysis

–

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Description:*

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* [RS\_DEXT\_00047]

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

**shotRecords and DTCExtendedDataRecords** d

<span id="page-17-1"></span>**[RS\_Diag\_04177] Custom diagnostic services** d

diagnostic services.

ISO 14229-1 are needed.

as "data log" services).

<span id="page-17-2"></span>**[RS\_Diag\_04059] Configuration of timing parameters** d

CAN/LIN/FlexRay/Ethernet).

*Rationale:* Usability with different networks.

4

<span id="page-18-0"></span>**[RS\_Diag\_04033] Support the upload/download services for reading/writing data**

The diagnostic in AUTOSAR shall support the UDS services

RequestDownload, RequestUpload, TransferData, RequestTransferExit (0x34-0x37) according to ISO 14229-1:2013. Note that in the Classic Platform these services are usually also implemented inside the bootloader which is out

Downloading configuration or application data during end of line or

development. Another use case is uploading data blocks from the ECU for

suppressPosRspMsgIndicationBit and the defined behavior according to ISO

In most cases, the positive responses are not relevant for functional requests to set the vehicle in a certain state. This can be a sequence of service 0x85, 0x28 and functional 0x3E during reprogramming to keep the vehicle in a 'silent' state

**in an ECU in an extended and manufacturer specific diagnostic session** d

of scope of this requirement. *Rationale:* Provide means to upload and download data blocks.

ISO14229-1 v.2013

14229-1:2013.

ISO14229-1 v.2013

evaluation or verification purposes.

<span id="page-18-1"></span>**[RS\_Diag\_04020] Suppress responses to diagnostic tool requests** d

The diagnostic in AUTOSAR shall support the

*Rationale:* The tester is not interested in the positive response in certain situations. It prevents bus burst as result of a functional request.

without normal bus communication and DTC setting switched off.

<span id="page-18-2"></span>**[RS\_Diag\_04119] Handle the execution of diagnostic services according to the**

5

19 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

If a diagnostic session transition occurs (initiated by UDS Service 0x10), the diagnostic in AUTOSAR shall only maintain active diagnostic functionality if supported in the new session and if not prohibited by security access.

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Description:*

*Use Case:*

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Description:*

*AppliesTo:* CP, AP

**assigned diagnostic session** d

*AppliesTo:* CP, AP

c*[\(RS\\_Main\\_00011,](#page-72-2) [RS\\_Main\\_00260\)](#page-72-1)*

4

<span id="page-19-0"></span>**[RS\_Diag\_04016] Support "Busy handling" by sending a negative response 0x78**

*Description:* The diagnostic in AUTOSAR shall provide the sending of the negative response

*Rationale:* Ensure a steady and save communication link and guarantee specified timing

*Use Case:* When an application cannot provide the response in the protocol specific time

0x78 in order get more time to build up the final positive or negative response.

The diagnostic in AUTOSAR shall support the transition from a default session to any other session, also back to the default session. (A diagnostic session

Some diagnostic services are not available in the default session. Therefore it is necessary to have information about the current session and no service which is connected to a non default session will be processed in the default

Special services need a different session than the default session, e.g. Reduction of communication traffic on the network in order to get more

20 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

performance for the flash programming.

*Dependencies:* [\[RS\\_Diag\\_04005\]](#page-20-0) SecurityAccess level handling

enables a specific set of diagnostic services and/or functionality).

*Use Case:* Deactivation of fault management and normal communication during ECU

*Rationale:* No interruption of diagnostic functionality

ISO14229-1 v.2013

conditions.

ISO14229-1 v.2013

<span id="page-19-1"></span>**[RS\_Diag\_04006] Manage session handling** d

session.

–

reprogramming

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP, AP

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

d

<span id="page-20-0"></span>**[RS\_Diag\_04005] Manage Security Access level handling** d

*Use Case:* Not all diagnostic services are allowed in each security level.

<span id="page-20-1"></span>**[RS\_Diag\_04135] Support UDS service \$38 (RequestFileTransfer)** d

*Description:* The diagnostic in AUTOSAR shall support UDS service 0x38

information about the file system *Use Case:* Upload of files (e.g. data files, graphics, navigation data...)

*Dependencies:* [\[RS\\_Diag\\_04059\]](#page-17-2) Configuration of timing parameter

bootloader (according HIS [FL-504]).

during transition to the bootloader.

(e.g. engine speed) before activating the bootloader.

5

21 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

ISO 14229-1 v.2013

<span id="page-20-2"></span>**[RS\_Diag\_04098] Interact with standard bootloader** d

("RequestFileTransfer").

The diagnostic in AUTOSAR shall manage the handling of the UDS-service 0x27 (SecurityAccess) and also the Security level handling. The accessibility of the services (service identifier) in the actual security level shall be checked.

Some diagnostic services are in dependence to a security access level. Therefore it is necessary to have information about the current level and no service which is restricted by security will be processed without authorization.

The requestFileTransfer service is used by the client to initiate a file data transfer from either the client to the server or from the server to the client (download or upload). Additionally, this service has capabilities to retrieve

Integration of a standard bootloader into the AUTOSAR architecture.

• If the diagnostic in AUTOSAR is requested to change into the programming session (\$1002), it shall either send the final response and then activate the bootloader or it shall not send the final response and activate the bootloader where the activate the bootloader and the final response shall be sent by the

• The diagnostic in AUTOSAR shall be able to check environmental conditions

(RCRRP, retrigger the timeout supervision of the diagnostic client) response

• The diagnostic in AUTOSAR shall provide a configurable NRC 0x78

*Description:*

*Rationale:*

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Rationale:*

*Supporting Material:*

*Description:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

–

4

*Description:* The diagnostic in AUTOSAR shall support control of DTC storage via UDS

*Use Case:* No DTCs storage when functional communication is deactivated during ECU

*Description:* The diagnostic in AUTOSAR shall provide the reporting of DTCs and related

*Description:* The diagnostic in AUTOSAR shall support DTCFunctionalUnit according to ISO

22 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* Bootloader concept has to be standardized within AUTOSAR.

*Use Case:* Usage of "off-the-shelf" bootloader

<span id="page-21-0"></span>**[RS\_Diag\_04159] Control of DTC storage** d

service 0x85. *Rationale:* Avoiding unwanted storage of DTCs.

reprogramming.

<span id="page-21-1"></span>**[RS\_Diag\_04157] Reporting of DTCs and related data** d

*Rationale:* Report failure memory data to the requester. *Use Case:* All services reporting fault memory data.

<span id="page-21-2"></span>**[RS\_Diag\_04156] Support DTCFunctionalUnit** d

14229-1. *Rationale:* Compliance to ISO 14229-1. *Use Case:* OEM-specific use of DTCs.

–

–

–

data.

–

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

<span id="page-22-0"></span>**[RS\_Diag\_04077] Uses standard mechanisms provided by persistency modules**

*Use Case:* Triggered data storage during normal ECU operation to avoid loss of volatile

*Description:* All memory locations shall use the same event management mechanisms.

*Use Case:* Allow only ClearAllDTCs and therefore optimization of ClearDTC behavior.

*Description:* For safety-related applications, the diagnostic in AUTOSAR shall ensure data integrity of fault information stored in non-volatile memory.

5

23 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* Error protection of fault memory is needed for safety-related applications

Usually, only ClearAllDTCs is used for the deletion of DTCs. Therefore, a configurable behavior which optionally limits the deletion of DTCs to

d

*Description:* –

*Dependencies:* –

*Use Case:* – *AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

*AppliesTo:* CP, AP

*Rationale:* Non volatile data storage

–

c*[\(RS\\_Main\\_00130,](#page-72-3) [RS\\_Main\\_00440\)](#page-73-1)*

–

*Rationale:* OEM specific behavior

–

data / event information.

*Rationale:* Ensure identical event management behavior.

<span id="page-22-2"></span>**[RS\_Diag\_04117] Configurable behavior for DTC deletion** d

ClearAllDTCs.

<span id="page-22-3"></span>**[RS\_Diag\_04107] Provide defensive behavior** d

*Use Case:* Fault memory could have been corrupted

<span id="page-22-1"></span>**[RS\_Diag\_04131] Consistent event management mechanisms** d

4

Use the optional CRC and redundancy capabilities provided by the AUTOSAR persistency modules for stored fault memory blocks. Only blocks assigned to error events of high severity can be protected. These blocks can be stored in non-volatile memory when the error event is confirmed (before shutdown of the

The diagnostic in AUTOSAR shall be able to handle valid events, update existing event memory entries or replace events in case of a full event memory. The processing is triggered externally (e.g. by the reported event status) or

The diagnostic in AUTOSAR shall be enabled to notify other applications (or system modules) about valid freeze frame data (e.g. time stamp). If this functionality is configured for an event, it shall be executed every time a valid

Additionally this functionality provides a simple way for providing this data to other components (every time valid data is available) to avoild cyclic polling.

Providing freeze frame data (like time stamp) to applications or system

depends on internal information (e.g. value of debounce counter

<span id="page-23-1"></span>**[RS\_Diag\_04091] Notification about valid freeze frame data to applications** d

*Use Case:* The information provided by this functionality is needed by modules like a

24 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

freeze frame is stored in the event memory.

special 'Diagnostic active response handler'.

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-73-0)*

ECU)

<span id="page-23-0"></span>**[RS\_Diag\_04105] Event memory management** d

*Rationale:* Support of fault storage and analysis *Use Case:* Support of fault storage and analysis

ISO 14229-1 v.2013

modules.

–

\timer,occurrence counter, ...)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

<span id="page-24-0"></span>**[RS\_Diag\_04151] Event status handling** d

*AppliesTo:* CP, AP

–

*Rationale:* ISO14229-1 v.2013

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

**ority and/or severity** d

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-73-0)*

*Supporting Material:*

*Description:* Diagnostics shall support event status handling. *Rationale:* Support OEM specific event status handling

*Use Case:* Evaluation of monitor results and deriving corresponding actions from them

<span id="page-24-1"></span>**[RS\_Diag\_04071] Process events according to their defined importance like pri-**

• Healed events can be overwritten;

<span id="page-24-2"></span>**[RS\_Diag\_04125] Event debounce counter shall be configurable** d

ControlDTCSetting is set to "disabled".

informed to restart the event detection.

informed to restart the event detection.

*Use Case:* Improved clustering and judging of events.

ISO14229-1 v.2013

*Rationale:* Flexible usage of internal debouncing

–

- ISO14229-1 v.2013,Annex D3) representing their importance like:

The events shall be sorted or assigned to a specific priority (e.g. Severity Mask

• Privileged storing in case of Event Buffer filled up with less privileged events.

It shall be configurable if the debounce counter shall be frozen or reset, when at

In case of switching the enable conditions to "fulfilled" the monitor needs to be

In case of switching ControlDTCSetting to "re-enabled" the monitor needs to be

least one enable condition for the event is set to "not fulfilled" or when

25 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

<span id="page-25-0"></span>**[RS\_Diag\_04136] Configurable "confirmed" threshold** d

*Rationale:* Flexible usage of local legislated requirements.

may be different between the two.

<span id="page-25-2"></span>**[RS\_Diag\_04232] Access rights in client certificates** d

• Role based access rights • Dynamic access rights

threshold.

(Driving Cycles).

(Driving Cycles).

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* – *Use Case:* – *AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

**FailedSinceLastClear"** d

–

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Description:* The diagnostic in AUTOSAR shall support a postbuild configurable "confirmed"

<span id="page-25-1"></span>**[RS\_Diag\_04140] Aging for UDS status bits "confirmedDTC" and "test-**

The diagnostic in AUTOSAR shall provide the capability to age both the confirmedDTC bit and the testFailedSinceLastClear bit after a configurable number of aging cycles has been reached. The value at which each bit is aged

The client certificate extensions shall contain well-defined data with diagnostic

For role based access rights, the ECU maintains information about diagnostic services allowed to be executed if the tester has gained authentication in that role. The valid client certificate sets the tester into that role. Certificates can

For dynamic access rights, the certificate contains a whitelist of allowed diagnostic services to be executed. The white list access shall allow wildcards 5

access rights. The following access rights types shall be available:

contain multiple roles to be active at the same point in time.

5

26 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

Support different legislated requirements in different markets (US/EURO). For the US market the MIL and the ConfirmedDTC is activated after 2 DCY

For the EUR market the MIL and the ConfirmedDTC is activated after 3 DCY

4

*Use Case:* The OEM PKI issues a certificate for a repair shop with role based or individual

logical 'Or' operation shall be applied.

access rights for diagnostic services.

Concept 636 "Security Extensions"

<span id="page-26-0"></span>**[RS\_Diag\_04233] Access granularity of diagnostic services** d

• service Id and sub-function (SF)

current dynamic access rights (white list).

Concept 636 "Security Extensions"

• service ID (SID)

• data identifier (DID) • routine identifier (RID).

specified by AUTOSAR.

and content.

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

4 on PDU level. Both access right types can be active at any point in time and a

The structured data layout of the certificate's access rights content shall be

Only well-defined client certificate shall be accepted by diagnostics in AUTOSAR that allows a standardized handling and evaluation of certificates

Certificates provide role based and individual access rights definition. Diagnostics in AUTOSAR shall provide a diagnostic service access right by evaluation properties of services to be executed in the following order:

A service can be executed, if any of the above properties is part of the role or

A definition is required how, the diagnostic service is identified to be executed.

Especially the level of granularity is important to reduce the resource consumption to a minimum. The SID check is very coarse but efficient, for services with sub-function the sub-function can be taken into account. Further

services with DIDs and RIDs are identified by this identifier only.

*Use Case:* An authentication state allows to execute any ECU reset service, is restricted to extended session, allows 5 DIDs and one RID to be executed.

27 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

<span id="page-27-0"></span>**[RS\_Diag\_04234] Binary compatibility of white list for individual access** d

*Use Case:* A certain binary layout for a white list shall define a well-defined set of diagnostic services that are allowed to be executed.

Concept 636 "Security Extensions"

Concept 636 "Security Extensions"

<span id="page-27-2"></span>**[RS\_Diag\_04236] Client certificate target identification** d

vehicle line or ECU type.

one type of ECU.

*Rationale:* Control the certificates validity on defined targets only.

Concept 636 "Security Extensions"

<span id="page-27-1"></span>**[RS\_Diag\_04235] Client certificate validity** d

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

*Supporting Material:*

*Description:* Diagnostics in AUTOSAR shall specify the white list binary layout. This layout

*Rationale:* A definition is required how a white list shall look like so it can be downloaded

*Description:* Diagnostics in AUTOSAR shall evaluate the client certificates validity period and refuse expired our not yet valid certificates.

*Rationale:* Control the certificate lifetime and limit the potential of outdated certificates. *Use Case:* The OEM PKI issues a certificate (e.g. for a repair shop) for a defined period.

Diagnostics in AUTOSAR shall provide standardized means for target

*Use Case:* The OEM PKI issues a certificate for a vehicle with a certain VIN or an only for

28 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

identification. A target can be identified by OEM defined criteria such as VIN,

into any ECU software independent from the used implementation.

shall be compatible for all ECUs independent from the endianness in place.

Diagnostics in AUTOSAR shall use the diagnostic policy manager to evaluate client certificates from service 0x29 requests. The result of a certificate

evaluation is the decision if the certificate is valid and which diagnostic services are allowed for execution. Based on the active certificate it grants access for

AUTOSAR shall define the semantics for the certificate payload. This allows to have a standardized check for certificate validities and evaluation of contained

certificate. A set of diagnostic services is available to the diagnostic tester after

A repair shop diagnostic tester initiates an authentication by sending its

The diagnostic policy manager shall report a security event every time a certificate is passed for evaluation. The event data shall contain at least the

A certificated with extended access rights is provided by the diagnostic tester. A security event provides information about that specific certificate was

<span id="page-28-0"></span>**[RS\_Diag\_04237] Client certificate evaluation** d

access rights.

authentication.

<span id="page-28-1"></span>**[RS\_Diag\_04238] Logging certificate evaluation** d

provided to the ECU.

authentication states.

state.

received diagnostic requests.

Concept 636 "Security Extensions"

result of the certificate evaluation.

Concept 636 "Security Extensions"

<span id="page-28-2"></span>**[RS\_Diag\_04239] Diagnostic services in deauthenticated state** d

*Description:* Diagnostics in AUTOSAR shall have a configuration to allow execution of dedicated diagnostic services in deauthenticated state.

*Use Case:* Sending a service 0x29 in deauthenticated state to reach an authentication

5

29 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* At least the services to authenticate the tester, shall be available in all

*Rationale:* Forensic analysis and interested parties require information which kind of access was requested and granted to diagnostic testers.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

4

*Description:* Diagnostics in AUTOSAR shall provide means to applications to change the authentication state of unauthenticated connections. *Rationale:* An individual authentication with each ECU in the vehicle might be take too

*Use Case:* An application based centralized authentication broadcast is required to gain

*Rationale:* Remove information from fault memory that is not relevant for a repair action. *Use Case:* Network timeout fault that has been detected, but is not in active state any

<span id="page-29-2"></span>**[RS\_Diag\_04063] Process a dedicated event identifier for each monitoring path**

*Rationale:* A monitoring path shall be uniquely identified by its unique event ID value. *Use Case:* Unique fault identification which can be used for enhanced debugging.

5

30 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

For the internal administration the diagnostic in AUTOSAR needs a unique identification of each monitoring path. This identification shall be handled via an

**to support an autonomous handling of different events/faults** d

event ID value (Integer).

The diagnostic in AUTOSAR shall support aging for event memory entries to remove entries from the event memory which have not failed for a specific

Concept 636 "Security Extensions"

much time some for some applications.

access to a set of diagnostic services.

Concept 636 "Security Extensions"

<span id="page-29-1"></span>**[RS\_Diag\_04133] Aging for event memory entries** d

more.

–

number of operating cycles.

<span id="page-29-0"></span>**[RS\_Diag\_04240] Application based authentication** d

*Supporting Material:*

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

4

<span id="page-30-0"></span>**[RS\_Diag\_04148] Provide capabilities to inform applications about diagnostic**

*Use Case:* Applications needs to be informed about a status change of a DTC to be able

<span id="page-30-1"></span>**[RS\_Diag\_04097] Decentralized and modular diagnostic configuration in appli-**

(which is in case of OBD2 certification relevant).

Applications can provide diagnostic information. The diagnostic in AUTOSAR module shall be able to generate ports to be connected to these applications in

• As of today functions and associated diagnostics are developed by several parties. Thus for each function and its monitoring application (e.g. torque management in an engine controller)the diagnostic capabilities are defined separately and will not necessarily be coordinated during development. • System integration and combination of diagnostics for accessibility through diagnostic in AUTOSAR requires that the individual functions and diagnostic features are connected to be compiled as a complete diagnostic system

Because of decentralized configuration and interface requirements each application shall provide and implement diagnostic interfaces to allow code

1. develop decentralized modular software and its diagnostics without

3. link diagnostic data from applications to the diagnostic in AUTOSAR.

permanent interaction with other application developers.

5

31 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

2. Combine modules and extract module-specific diagnostic data.

elements and associated triggers. *Rationale:* Applications requires information about data changes.

order access this diagnostic data.

generation and port connection

Use-case example:

Use-case summary:

to react on this DTC status.

The diagnostic in AUTOSAR modules shall provide capabilities to inform applications about diagnostic data changes. The capabilities shall cover the provision of corresponding interfaces and configuration options for data

*Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

**data changes** d

*Description:*

*Supporting Material:*

**cations** d

*Description:*

*Rationale:*

*Use Case:*

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

–

4

<span id="page-31-0"></span>**[RS\_Diag\_04067] Provide the diagnostic status information according to ISO**

The diagnostic in AUTOSAR shall provide the diagnostic status information according to the DTCStatusMask, ISO 14229-1 v.2013 (refer to DTC status

AUTOSAR Diagnostics shall provide an interface to monitoring application for reporting and processing monitor results. The reported result shall uniquely be

Test results reported by monitoring applications are handled diagnostic in AUTOSAR internally. The interaction between diagnostic in AUTOSAR and the

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420,](#page-73-0) [RS\\_Main\\_00260\)](#page-72-1)*

*Rationale:* Advanced fault analysis

c*[\(RS\\_Main\\_00420,](#page-73-0) [RS\\_Main\\_00260\)](#page-72-1)*

ISO 14229-1 v.2013

mask), Annex D5

ISO 14229-1 v.2013

identified by an EventID.

by using the provided interface.

*Use Case:* Improved fault and event tracking and analysis

<span id="page-31-1"></span>**[RS\_Diag\_04179] Provide interfaces for monitoring application.** d

application is realized using a dedicated interface.

<span id="page-31-2"></span>**[RS\_Diag\_04178] Support operation cycles according to ISO 14229-1** d

*Use Case:* Starting of an operation cycle triggers many types of system reactions.

*Rationale:* Operation cycles are essential for event status management.

*Use Case:* Monitoring applications report test results as soon as valid results are available

*Description:* The diagnostic in AUTOSAR shall provide a configurable set of system cycles that may qualify the event in an additional manner.

5

32 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Dependencies:* –

*Supporting Material:*

**14229-1** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

4

<span id="page-32-0"></span>**[RS\_Diag\_04201]Support a configuration to assign specific events to a customer**

*Rationale:* Events are used diagnostic in AUTOSAR internally only. An external scan tool

*Use Case:* Internal monitor results (e.g. driver can be experienced) are observable via a

<span id="page-32-1"></span>**[RS\_Diag\_04180] Process all UDS Services related to diagnostic fault memory of**

requests a DTC number which was assigned to one or multiple events/monitors.

Service implementation of all UDS services, which are related to fault memory

management, all fault memory related UDS services have to be processed

shall be implemented internally within diagnostic in AUTOSAR without delegating the processing/part of the processing to external modules.

Since diagnostic in AUTOSAR is also responsible for fault memory

*Use Case:* Fault memory handling like 0x85, 0x14, 0x19 have to be processed internally.

<span id="page-32-2"></span>**[RS\_Diag\_04182] Provide an application interface to change operation cycles**

*Description:* Operation cycles handled by the diagnostic in AUTOSAR can be restarted by

*Use Case:* Monitoring application restarts an operation cycle. This triggers some status

33 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* Operation cycle state transitions are trigger conditions for event status

management according to ISO 14229-1.

changes for the relevant events.

ISO 14229-1 v.2013 and ISO 15031-5

*Description:* Assignment of events to customer specific or standardized DTCs.

scan tool enabling external fault analysis.

*Supporting Material:*

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

**ISO 14229-1 internally** d

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

c*[\(RS\\_Main\\_00060\)](#page-72-5)*

*Dependencies:* [\[RS\\_Diag\\_04178\]](#page-31-2)

internally.

ISO 14229-1

application.

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Description:*

*Rationale:*

*Supporting Material:*

**states** d

**specific DTC** d

<span id="page-33-0"></span>**[RS\_Diag\_04183] Notify interested parties about event status changes** d

*Use Case:* The application gets informed about relevant event status change.

<span id="page-33-1"></span>**[RS\_Diag\_04185] Notify applications about the clearing of an event** d

status information and event related data. *Rationale:* Monitor reinitialization can be triggered by the clear notification.

*Description:* Interested monitoring application shall be notified about the clearing of event

*Use Case:* After the event status is cleared diagnostic in AUTOSAR informs the relevant monitoring application which can be reinitialized.

<span id="page-33-2"></span>**[RS\_Diag\_04186] Notify applications about the start or restart of an operation**

*Description:* Interested monitoring application shall be informed about the start or restart of

*Rationale:* Monitor reinitialization can be triggered by the start of an operation cycle.

*Use Case:* A monitor application gets initialized after diagnostic in AUTOSAR informs it

from the assigned events according to ISO 14229-1. The

5

34 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

The diagnostic in AUTOSAR shall derive the current warning indicator status

The warning indicator status is used to activate or deactivate indicators like lamps, text message or a beep. The state is calculated in diagnostic in

AUTOSAR wherefore the information needs to be distribution to the application.

warningIndicatorRequested bit shall be set according to ISO 14229-1.

about the start of a relevant operation cycle.

<span id="page-33-3"></span>**[RS\_Diag\_04204] Provide the current status of each warning indicator.** d

notification.

operation cycles.

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-72-5)*

*Description:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-72-5)*

**cycle** d

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-72-5)*

*Description:* Event status change report shall be available for application subscribing for the

*Rationale:* Event specific status information is handled diagnostic in AUTOSAR internally,

the change of the status might be relevant for monitoring or other applications.

4

The diagnostic in AUTOSAR shall support SnapshotRecords according to ISO

The diagnostic in AUTOSAR shall support ExtendedDataRecords according to

Each DTC can optionally have one or more ExtendedDataRecords. The record numbers shall be configurable. Only a atomic update of the whole record shall be supported. The storage trigger shall be configurable per Extended data number. The configurable trigger is based on the following DTC status bit

transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

35 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

FaultDetectionCounterThreshold\_Reached.

Each DTC can optionally have one or more SnapshotDataRecords. The supported record numbers shall be configurable. Only a atomic update of the whole record shall be supported. The storage trigger shall be configurable per snapshot record number. The configurable trigger is based on the following DTC status bit transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

The environmental data shall be captured from external applications.

*Use Case:* Indications of certain malfunctions to the driver (e.g. Malfunction Indicator

FaultDetectionCounterThreshold\_Reached.

*Use Case:* Improved clustering and judging of events/faults.

<span id="page-34-1"></span>**[RS\_Diag\_04206] Support of ExtendedDataRecords** d

*Use Case:* Improved clustering and judging of events/faults.

Lamp (MIL)).

14229-1.

*Rationale:* Advanced fault analysis.

ISO 14229-1

ISO 14229-1.

*Dependencies:* [\[RS\\_Diag\\_04189\]](#page-35-0)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

*Rationale:* Advanced fault analysis.

ISO 14229-1

*Dependencies:* [\[RS\\_Diag\\_04189\]](#page-35-0)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

<span id="page-34-0"></span>**[RS\_Diag\_04205] Support of SnapshotRecords** d

c*[\(RS\\_Main\\_00060,](#page-72-5) [RS\\_Main\\_00420\)](#page-73-0)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-35-0"></span>**[RS\_Diag\_04189] Support a fine grained configuration for SnapshotRecords and**

*Use Case:* diagnostic in AUTOSAR collects SnapshotRecord data from different

internal data element shall be reported.

application and merges diagnostic information into one DID.

<span id="page-35-1"></span>**[RS\_Diag\_04190] Usage of internal data elements in SnapshotRecords and Ex-**

*Rationale:* Some data objects that are internally generated by the diagnostic in AUTOSAR can be retrieved by UDS service 0x19 ReadDTCInformation.

*Use Case:* Reading Operation Cycle Counter, Fault Detection Counter and Occurrence

<span id="page-35-2"></span>**[RS\_Diag\_04192] Provide the ability to handle event specific enable conditions** d

*Rationale:* Support mechanisms to avoid large amounts of event memory entries in case

*Use Case:* In certain vehicle conditions, such as engine cranking, it shall be avoided to

evaluate the result of a monitoring application for a certain time.

36 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

The diagnostic in AUTOSAR shall support enable conditions per event. If an event specific enable condition is not fulfilled, the reported event status is not

It shall be possible to assign the diagnostic in AUTOSAR internal data elements like Operation Cycle Counter, Fault Detection Counter (FDC) and Occurrence Counter to Snapshot- and ExtendedDataRecords. While reading the Snapshotor ExtendedDataRecord the current value of the diagnostic in AUTOSAR

The diagnostic in AUTOSAR shall be able to handle fine grained layout configurations for event related data. Data elements might be collected from different applications and merged to different DIDs or ExtendedDataRecords.

**ExtendedDataRecords** d

*AppliesTo:* CP, AP

*Dependencies:* –

**tendedDataRecords** d

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* [\[RS\\_Diag\\_04205\]](#page-34-0)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

Counter.

processed.

of specific ECU conditions.

*Description:*

*Description:*

*Rationale:* Advanced fault analysis.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

*Description:*

<span id="page-36-0"></span>**[RS\_Diag\_04219] Provide the ability to handle event specific storage conditions**

(pendingDTC) and 3 (confirmedDTC) are not set to 1. *Rationale:* Support mechanisms to avoid event memory entries in situations where the

event related data for that root cause is stored.

<span id="page-36-1"></span>**[RS\_Diag\_04194] ClearDTC shall be accessible for applications** d

event related data is of no interest.

The diagnostic in AUTOSAR shall support storage conditions per event. A storage condition is used to block the process of storing event related data (e.g. snapshot records) because that data would in that situation of no interest and it is not necessary to spent non-volatile memory for this event related data. If an event specific storage condition is not fulfilled and a trigger to store event related data occurs, no event related data is captured and UDS status bits 2

For certain events only safety related information (e.g. via Fim) are derived but the further processing can be skipped as another root cause is active and only

The service ClearDTC provided by the diagnostic in AUTOSAR supports the functionality of clearing the DTCs of a specified memory origin. This service shall be available not only inside the diagnostic in AUTOSAR, but also for the

The UDS job 0x14 ClearDiagnosticInformation supports only the clearing of primary memory. Clearing of user defined memory origins is usually handled by

user defined memory using the ClearDTC service in diagnostic in AUTOSAR.

the application, that is why the ClearDTC service shall be provided.

*Use Case:* A routine control UDS job activates application, which clears the DTCs of a

<span id="page-36-2"></span>**[RS\_Diag\_04195] Chronological reporting order of the DTCs located in the con-**

*Use Case:* When processing 0x19 UDS job, DTCs are returned in the chronological order.

37 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

occurrences (e.g. represented by a time stamp or odometer value).

*Description:* The diagnostic in AUTOSAR shall be able to handle the order of event

d

*Description:*

*AppliesTo:* CP, AP

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00060\)](#page-72-5)*

*Rationale:* Advanced fault analysis.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

application.

*Dependencies:* –

*Use Case:*

*Description:*

*Rationale:*

*AppliesTo:* CP, AP

**figured event memory** d

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

<span id="page-37-0"></span>**[RS\_Diag\_04211] Persistent storage of DTC status and environmental data** d

*Description:* The diagnostic in AUTOSAR shall support the non-volatile storage for event

environmental data shall be stored non-volatile.

*Use Case:* Status information is stored non-volatile over power cycles.

and processed as any other DTCs

services defined in ISO 14229-2.

*Use Case:* Interaction with UDS compliant tester on Ethernet.

*Rationale:* DTCs need to be hidden in certain conditions (e.g. dedicated markets)

<span id="page-37-2"></span>**[RS\_Diag\_04196] UDS Service handling for all diagnostic services defined in ISO**

*Description:* The diagnostic in AUTOSAR shall implement the protocol handling for all UDS

38 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* The diagnostic in AUTOSAR shall be the central service handler for UDS

ISO 14229-1 Appendix D

<span id="page-37-1"></span>**[RS\_Diag\_04220] Support DTCs suppression** d

*Use Case:* Hide DTCs in certain markets

diagnostics.

ISO 14229

–

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Supporting Material:*

*Description:*

*Supporting Material:*

**14229-2** d

*Rationale:* According to the ISO 14229-1 UDS specification a set of status information and

status and environmental data parameters required by ISO 14229-1.

The diagnostic in AUTOSAR shall provide the possibility to suppress DTCs to be visible in diagnostic services. Suppressed DTCs shall be available internally

<span id="page-38-0"></span>**[RS\_Diag\_04203] Common checks on all supported UDS Services Requests** d

*Use Case:* It must verified if the services requested is supported or not (i.g. ClearDTC,...)

*Description:* For UDS services the support for Diagnostic session shall be checked by the

*Description:* For UDS services the support for Diagnostic security level shall be checked by

39 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Use Case:* To protect services from being accessed by non-authorized users.

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by applications as

diagnostic module.

service processor.

ISO 14229

<span id="page-38-1"></span>**[RS\_Diag\_04226] Diagnostic session check** d

diagnostic module.

service processor.

ISO 14229

*Use Case:* Session change should allow only specified changes.

<span id="page-38-2"></span>**[RS\_Diag\_04227] Common check for Security Access** d

the diagnostic module.

service processor.

ISO 14229

For UDS services the support for the requested SID shall be checked by the diagnostic module. If the service ID is valid and depending on the service ID, the potential sub-function identifier shall be checked for support by the

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by a applications as

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by applications as

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

<span id="page-39-0"></span>**[RS\_Diag\_04228] Common check for Message lengths** d

diagnostic module.

service processor.

ISO 14229

requests.

ISO 14229-1

**agement of ISO 14229 internally** d

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Description:* For UDS services the support for Message length shall be checked by the

*Use Case:* The message length must be checked and if it does not respect a predefined

range , the requested service will be rejected.

*Rationale:* Provide a standardized way to clear user defined fault memory.

obsolete, which were incompatible to each.

<span id="page-39-2"></span>**[RS\_Diag\_04198] Process all UDS Services related to session and security man-**

*Rationale:* Session and security management is an integral part of general UDS service handling and has therefore to be implemented internally.

5

40 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

<span id="page-39-1"></span>**[RS\_Diag\_04197] Clearing the user defined fault memory** d

ISO 14229 draft document:

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by applications as

The clearance of user defined fault memory shall be possible according to the

"02\_ISO\_14229-1\_Comments-Summary\_2016-09-13.docx" via diagnostic

OEM and TIER1 using the user defined fault memory need to clear the user defined memory. A standardized way make OEM or TIER1 specific solutions

Service implementation of all UDS services, which are related to session and security management (DiagnosticSessionControl, SecurityAccess and TesterPresent from 'Diagnostic and Communication Management functional unit'), shall be implemented internally within diagnostic in AUTOSAR without delegating the processing/part of the processing to external modules. This does NOT exclude, that diagnostic in AUTOSAR does callout to external application for instance to get/check certain security keys. But the state machine/protocol is handled internally by diagnostic in AUTOSAR.

4

<span id="page-40-0"></span>**[RS\_Diag\_04199] Provide a configurable UDS service execution mechanism at**

<span id="page-40-1"></span>**[RS\_Diag\_04208] Inform the application about diagnostic session and diagnostic**

session or security level and the affected tester connection.

<span id="page-40-2"></span>**[RS\_Diag\_04218] Support of UDS service 0x2F InputOutputControlByIDentifier** d

*Description:* The Diagnostic Management shall support the ISO 14229-1 service 0x2F

*Use Case:* In workshop or production checks with the input and output channels of the

41 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

Session changes happen asynchronously to service processor

whether a received UDS service request shall be processed or rejected.

In case the currently active UDS session or security level change on a tester

implementations. But there exists functionality that needs to react on session

conversation, the diagnostic in AUTOSAR shall provide a notification mechanism for the application, to inform the applications about the new

*Description:* The diagnostic in AUTOSAR shall support to query configured application,

*Rationale:* Infrastructural/OEM specific supervisor components decide about service

execution on a basis of ECU/vehicle state.

*Use Case:* Control of service access centrally done in one application.

**security level changes on each tester connection.** d

*Use Case:* Flexibility for service processor implementations.

InputOutputControlByIDentifier

ECU is needed.

ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

*Rationale:* Allow to simulate input values and to control output values

**runtime to decide if a UDS request shall be processed or not** d

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*Description:*

*Rationale:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Supporting Material:*

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-65-1)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

*Supporting Material:*

*Use Case:* General diagnostic protocol processing.

ISO 14229

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

changes.

<span id="page-41-0"></span>**[RS\_Diag\_04222] Independence of clearing DTC status and system degradation**

Clearing of DTCs must not influence the system degradation. Otherwise on a clear, the system would go to normal operation and cause serious issues with

To achieve clearing of DTC status information and simultaneously keep the system degradation, it shall be possible for events to not to change their failed status upon a call of clear. Nevertheless status bytes of DTCs which are not

*Description:* Independence of clearing DTC status and system degradation

related to system degradation shall be cleared

<span id="page-41-1"></span>**[RS\_Diag\_04224] Support the UDS service 0x31 (RoutineControl) according to**

*Description:* The diagnostic in AUTOSAR shall support the ISO 14229-1 service 0x31

<span id="page-41-2"></span>**[RS\_Diag\_04242] The DoIP module shall support Vehicle Internal Testers.** d

*Description:* In addition to external tester, The DoIP module shall support Vehicle Internal

*Use Case:* DoIP testers not just resides outside vehicle network but also possible to reside inside vehicle network. Support in vehicle DoIP communication.

42 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

Testers and shall reference the ISO standards 13400-2 for this purpose.

ISO 13400-2, Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Transport protocol and network layer services ISO 13400-2

*Rationale:* RoutineControl is an integral part of ISO 14229-1 and used in most ECUs for customer specific actions triggered by diagnostic services.

RoutineControl with all sub-functions

*Use Case:* Diagnostic tester starts a routine in the server.

ISO 14229-1

*Rationale:* Support in vehicle DoIP communication.

extension with Internal tester concept.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

functionalities (e.g. wrong actuation)

ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

d

*Rationale:*

*Use Case:*

*Supporting Material:*

**ISO 14229-1** d

*Supporting Material:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

<span id="page-42-0"></span>**[RS\_Diag\_04147] Communication with the transport layers to receive and send**

*Description:* The diagnostic in AUTOSAR shall communicate with the transport layer modules to receive and send diagnostic data.

*Use Case:* Support of various transport protocols (ISO-15765-2, ...).

<span id="page-42-1"></span>**[RS\_Diag\_04244] Support sub-function 0x04 of UDS service 0x19.** d

*Rationale:* Provide means to retrieve snapshot records.

ISO 14229-1

*Rationale:* Provide means to retrieve statistical data.

ISO 14229-1

*Rationale:* Advanced fault analysis

*Description:* The diagnostic in AUTOSAR shall support sub-function 0x04 of UDS service 0x19 to retrieve snapshot records stored for DTCs.

*Use Case:* capture data at various points in time when faults occur in the system.

<span id="page-42-2"></span>**[RS\_Diag\_04245] Support sub-function 0x06 of UDS service 0x19.** d

<span id="page-42-3"></span>**[RS\_Diag\_04058] Ability to access different event memories** d

*Description:* The diagnostic in AUTOSAR shall support sub-function 0x06 of UDS service 0x19 to retrieve extended data records stored for DTCs.

*Use Case:* Provide system internal statistical information assigned to a certain DTC.

*Description:* The diagnostic in AUTOSAR shall support diagnostic services to read or

remove event entries from the configured event memory seperatly.

5

43 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* Ensure diagnostic communication.

**diagnostic data** d

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00011,](#page-72-2) [RS\\_Main\\_00260\)](#page-72-1)*

*Dependencies:* –

*Supporting Material:*

4

The development departments of the OEMs and Suppliers need as much as possible deeper fault/event analysis although the mechanics may have deleted the faults or may not need to know if there are more detailed root causes for an

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

**entries** d

*Description:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-73-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

event or fault.

<span id="page-43-0"></span>**[RS\_Diag\_04160] ResponseOnEvent according to ISO 14229-1** d

*Rationale:* Needed for failure analysis and fault memory tracking. *Use Case:* Inform diagnostic tooling about certain runtime conditions.

*Description:* Diagnostics shall support ResponseOnEvent according to ISO 14229-1.

<span id="page-43-1"></span>**[RS\_Diag\_04109] Provide an interface to retrieve the number of event memory**

*Rationale:* The interface is required from application, to check if event memory entries

44 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

exist that influence the ECU behavior.

know how many event memory entries exist.

The diagnostic in AUTOSAR shall provide an interface to retrieve the number of event memory entries currently stored in Primary and user defined memories to the application. Additionally, the corresponding Client Server Interface shall be

There is an application message where a status bit must be set as soon as events are stored in the event memory. Therefore, the application needs to

–

–

provided.

<span id="page-44-0"></span>**[RS\_Diag\_04246] Support of UDS service DynamicallyDefineDataIdentifier**

The diagnostic in AUTOSAR shall support UDS service DynamicallyDefineDataIdentifier (0x2C) with subfunction 0x01

*Use Case:* Read operations for tailored data identifier that are build out of a collection of

<span id="page-44-1"></span>**[RS\_Diag\_04215] Support of UDS service ReadDataByPeriodicIdentifier (0x2A)** d

instead of frequent polling by re-requesting the same data via

The diagnostic in AUTOSAR shall support the UDS service 0x10

and restrict certain services to be executed only in certain sessions.

into default session will stop all started diagnostic activity in that session.

*Rationale:* Sessions are a key aspect to control that an active tester connection is given

*Use Case:* Execute certain diagnostic services only in timing secured sessions, fall back

45 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

(SessionControl) with all its mandatory sub-functions and allow to define the vehicle manufacturer specific and system supplier specific sub-functions.

ReadDataByPeriodicIdentifier (0x2A) with all supported sub-functions

Periodic transmission of measurements/data by the diagnostic server (ECU),

ReadDataByIdentifier. Further it is possible to reach higher update rates of

The diagnostic in AUTOSAR shall support UDS service

parts or full content of existing data identifiers with UDS service 0x22/0x2A.

(defineByIdentifier) according to ISO 14229-1.

*Rationale:* UDS defines this service to allow the client to dynamically define a data

**(0x2C) with subfunction 0x01 (defineByIdentifier)** d

identifier at a later point in time.

according to ISO 14229-1.

measurements (e.g. 2ms).

<span id="page-44-2"></span>**[RS\_Diag\_04248] Support of session control service** d

*Use Case:* Monitor measurement values over time by diagnostics.

*Description:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

–

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-73-0)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

<span id="page-45-0"></span>**[RS\_Diag\_04249] Support of session layer service** d

systems (e.g.keep alive logic).

ISO-14229-2. *Rationale:* OSI compliant network adaption.

<span id="page-45-1"></span>**[RS\_Diag\_04093] Memory overflow indication** d

fault analysis.

stored in this event memory.

• Vendor specific UDS-Service

<span id="page-45-2"></span>**[RS\_Diag\_04118] Optionally support event displacement** d

2. Active/passive status (optional);

*Rationale:* Limited hardware (memory resources) in ECU.

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

–

1. Priority;

3. Occurrence.

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Description:* The diagnostic in AUTOSAR shall support the session layer services defined by

For each Event Memory it shall be indicated if the related event memory (e.g. primary and user defined memories) is full and the next event occurs to be

The diagnostic in AUTOSAR shall optionally support event displacement. The

following sequence of different displacement criteria shall be possible:

*Use Case:* Error memory is full and Valid event is reported to diagnostic in AUTOSAR.

46 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Use Case:* Organizing the diagnostic communication within heterogeneous network

*Rationale:* The information that an event memory overflow occurred is very important for

• Triggering further internal behavior (e.g displacement strategies) • Linking this information to a dedicated Extended Data Record

<span id="page-46-0"></span>**[RS\_Diag\_04120] Support a predefined AddressAndLengthFormatIdentifier** d

The diagnostic in AUTOSAR shall support a predefined AddressAndLengthFormatIdentifier for UDS service 0x23

*Rationale:* AddressAndLengthFormatIdentifier is defined once and afterwards used in

(DynamicallyDefineDataIdentifier (only CP) with subservice

<span id="page-46-1"></span>**[RS\_Diag\_04124] Store the current debounce counter value nonvolatile to over a**

*Description:* The diagnostic in AUTOSAR shall be able to store the current debounce counter value non-volatile to over a power-down cycle.

<span id="page-46-2"></span>**[RS\_Diag\_04270] Notify applications about the changes of enable conditions** d

*Description:* Interested monitoring application shall be notified when the state of an event

*Rationale:* Allow applications to know if the current read event status is a current value and event reports are not blocked by disabled event processing.

5

47 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

Safety concepts on application level depend on current event states (pass/fail) of certain monitors. The information on the current assigned enabled conditions is essential to evaluate if the current event status processing is disabled and the read event status might not reflect the state that is reported by the monitor.

assigned enable condition has changed.

DefineByMemoryAddress), UDS service 0x3D (WriteMemoryByAddress), UDS service 0x34 (RequestDownload) and UDS service 0x35 (RequestUpload).

While the typical DTC operation cycle for a DTC is to start at power up and end at power down, there are different situations, when a particular DTC must define its operation cycle to span multiple ECU power up/down cycles. In this case, the FDC would need to be stored in NVM as it may never make it to 127

(ReadMemoryByAddress), UDS service 0x2C

corresponding UDS services.

ISO14229-1 v.2013

*Use Case:* Static configuration of AddressAndLengthFormatIdentifier

*Rationale:* Support of DTC de-bouncing within several power cycles.

during a single power up.

*Description:*

*AppliesTo:* CP, AP

c*[\(RS\\_Main\\_00011,](#page-72-2) [RS\\_Main\\_00260\)](#page-72-1)*

*Dependencies:* –

**powerdown cycle** d

*AppliesTo:* CP, AP

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*AppliesTo:* CP, AP

*Dependencies:* –

4

require an implementation in scope of an application.

the signature inside the certificate is accepted.

<span id="page-47-2"></span>**[RS\_Diag\_04209] Pseudo parallel client interaction according to ISO** d

*Use Case:* Storing of authenticated variant coding or other parameters via diagnostics.

Concept 646 "Security Extensions Harmonized" – ISO 14229-1 –

*Description:* The diagnostic in AUTOSAR shall support the parallelism defined by the ISO as

5

48 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

pseudo parallel concept, which is defined in ISO 14229-1 under Figure J.2.

Diagnostics in AUTOSAR shall support the ISO 14229-1:2020 service 0x29 "Authentication" with the sub-function "TransmitCertificate" allows a client to write certificates for different use cases into the server. Some of the use cases can be directly internally handled inside the AUTOSAR modules while others

Security related applications rely on the use of certificates. Among the use

Diagnostics in AUTOSAR shall support secure coding of authenticated data. A manufacturer signed certificate containing a public key followed by one or more write data requests is ensures the integrity of the data. Only data that matches

Secure coding data is already used in almost all ECUs and a standardized mechanism to secure and authenticate data writing shall be provided by

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

<span id="page-47-0"></span>**[RS\_Diag\_04271] Support of Transmit Certificate** d

*Rationale:* Possibility to upload a certificate into the server.

• secure variant coding • secure time update

<span id="page-47-1"></span>**[RS\_Diag\_04272] Support of secure data coding** d

AUTOSAR.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

Authentication Service 0x29

cases are:

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

4 *Use Case:* Support of scenarios, where testers in parallel is only allowed, when in default

<span id="page-48-2"></span>**[RS\_Diag\_04112] The DEM module shall support DTCs according to SAE J1939**

The diagnostic in AUTOSAR shall support subfunction 0x42 of UDS service 0x19 to retrieve WWH-OBD-specific DTCs matching the requested DTC status

49 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

<span id="page-48-0"></span>**4.2 Diagnostic requirements for the Classic Platform**

*Description:* The DEM module shall support DTCs according to SAE J1939-73.

<span id="page-48-3"></span>**[RS\_Diag\_04139] Support subfunction 0x42 of UDS service 0x19** d

mask and severity mask record.

*Use Case:* Improved fault and event tracking and analysis

Support of WWH-OBD

session.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

<span id="page-48-1"></span>**4.2.1 Functional Requirements**

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HD-OBD

*Dependencies:* DEM, J1939DCM

–

*Rationale:* Support of WWH-OBD

*AppliesTo:* CP

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

ISO 14229-1

*Supporting Material:*

d

<span id="page-49-0"></span>**[RS\_Diag\_04129] Provide OBD-specific configuration capabilities** d

• OBD- ECU kind 3: ECU acts as non-OBD ECU

*Description:* Diagnostics shall support the parallel processing of OBD and UDS protocols.

*Use Case:* Parallel reception of diagnostic requests from multiple testers.

<span id="page-49-2"></span>**[RS\_Diag\_04161] Provide support for the ASMIP algorithm** d

Regulation 13 CCR section 1968.2.

Vehicles can be equipped with On-board testers which send diagnostic requests at any arbitrary point in time. Legislative OBD requests need to be processed independently from a UDS requests from On-board testers.

The diagnostic in AUTOSARs shall consider the ASMIP algorithm (Alternative Statistical MIL Illumination Protocol) according to the Californian Code of

5

50 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

capabilities:

ECU)

bus communication). *Rationale:* UseCase-specific module configuration. *Use Case:* Optimization of RAM/ROM consumption.

<span id="page-49-1"></span>**[RS\_Diag\_04163] Parallel OBD and UDS processing** d

The diagnostic in AUTOSAR shall provide the following configuration

• OBD- ECU kind 1: ECU acts as OBD Master ECU (Master or Primary ECU) • OBD- ECU kind 2: ECU acts as OBD Slave ECU (Dependent / Secondary

The diagnostic in AUTOSAR shall both provide corresponding configuration parameters to switch on/switch off module-specific OBD functionality.

Depending on the configured use case, the associated application interfaces shall be provided to connect different OBD-ECU kinds on application level (via

*Description:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP *Dependencies:* –

–

–

*Rationale:* Supporting OBD use cases.

*Use Case:* Dynamical threshold modification.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

4

Diagnostics in AUTOSAR shall support the ISO 14229-1:2020 service 0x29 Authentication with sub-functions for "Authentication with PKI Certificate Exchange (APCE)" to grant access to diagnostic services. The service shall be

The authentication service provides a standardized way in authenticating a tester and ECU and grant access to diagnostic services depending on the

diagnostic services that are explicitly allowed to be executed for a repair shop.

Concept 636 "Security Extensions" - C5, ISO14229-1:2020 Authentication

implemented as internal service (in the BSW) without interaction with

*Use Case:* A repair shop diagnostic tester authenticates with an ECU to gain access to

<span id="page-50-2"></span>**[RS\_Diag\_04002] The Diagnostic event (fault) management shall be established**

*Use Case:* Improved fault and event tracking and analysis for Service, assembly line,

51 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

The Diagnostic event (error) management shall be a Basic SW Module

described in the Diagnostic WP. Diagnostic event (error) management is out of

<span id="page-50-0"></span>**[RS\_Diag\_04230] Support of UDS service 0x29 (Authentication)** d

applications over middleware.

scope for Mode Management.

OBD-SCAN-Tool

certificate content.

Service 0x29

<span id="page-50-1"></span>**4.2.2 Fault Memory Management**

*Rationale:* SW Architecture

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-72-4)*

**as Basic SW Module** d

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

–

<span id="page-51-0"></span>**[RS\_Diag\_04057] Classification of events for series production, OBD and expert**

department are stored in the secondary error memory.

(are not provided by the diagnostic in AUTOSAR).

*Rationale:* OBD certification requires vehicle consistent calculations based on a

*Use Case:* Distinction between service station relevant and after sales relevant events.

following types of events:

<span id="page-51-1"></span>**[RS\_Diag\_04123] Harmonized Driving//WarmUp cycles** d

<span id="page-51-2"></span>**[RS\_Diag\_04126] Configurable suppression of events** d

configuration option per event.

activated via API call.

visible and usable in ECU.

stored in the primary event memory.

The diagnostic in AUTOSAR shall support a classification of events for the

• Events that are defined for error analysis in the service station shall be

Errors that occur during the development process shall be reported to the debugging modules. Therefore, debugging module APIs shall be used which

The diagnostic in AUTOSAR shall support harmonized Driving-/WarmUp

The calculation of Driving-/WarmUp cycles is based on legal requirements.

harmonized Driving-/WarmUp cycle in the centralized OBD Master ECU.

The diagnostic in AUTOSAR shall provide a postbuild/loadable boolean

If this configuration is set to true the event behaves the same as if it is suppressed by API call. An event suppressed by configuration can not be

*Rationale:* Use case-specific configuration of fault memory, only required events are

5

52 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

• Events that are defined for detailed error analysis by experts in the after sale

**usage** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* After sales analysis

–

cycles.

–

*Use Case:* Variant coding

*Use Case:* Qualification of OBD-relevant DTCs

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

4

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

53 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* CP *Dependencies:* –

–

<span id="page-52-0"></span>**[RS\_Diag\_04110] SAE J1939 lamp status** d

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

and Protect Lamp.

<span id="page-52-1"></span>**[RS\_Diag\_04111] SAE J1939 Expanded-FreezeFrame** d

and Protect Lamp.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

<span id="page-53-0"></span>**[RS\_Diag\_04113] Support a set of SAE J1939 DM-messages** d

**DM01** Active Diagnostic Trouble Codes

**DM06** Emission Related Pending DTCs

**DM12** Emissions Related Active DTCs

**DM13** Stop Start Broadcast **DM19** Calibration Information

**DM21** Diagnostic Readiness 2

**DM25** Expanded Freeze Frame **DM26** Diagnostic Readiness 3

**DM31** DTC to Lamp Association **DM35** Immediate Fault Status **DM53** Active Service Only DTCs

**DM54** Previously Active Service Only DTCs

**DM24** SPN Support

**DM28** Permanent DTCs

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HD-OBD

–

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*AppliesTo:* CP *Dependencies:* –

*Supporting Material:*

**DM04** Freeze Frame Parameters **DM05** Diagnostic Readiness 1

**Name Description**

The following DM-messages shall be supported:

**DM02** Previously Active Diagnostic Trouble Codes

**DM11** Diagnostic Data Clear/Reset for Active DTCs

**DM23** Previously Active Emission Related Faults

**DM03** Diagnostic Data Clear/Reset for Previously Active DTCs

**DM20** Monitor Performance Ratio SAE J1939-73 Revised SEP2006

**DM29** Regulated DTC Counts (Pending, Permanent, MIL-On, PMIL-On)

**DM55** Diagnostic Data Clear/Reset for All Service Only DTCs

54 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Description:*

<span id="page-54-0"></span>**[RS\_Diag\_04241] Support for unsupported SAE J1939 DM-messages** d

a generic service.

SAE J1939-73+

*Rationale:* Improvement of failure analysis.

–

–

<span id="page-54-1"></span>**[RS\_Diag\_04137] Definition of replacement failure** d

represent the actual failure reason.

*AppliesTo:* CP

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Use Case:* – *AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

**related data** d

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Dependencies:* [\[RS\\_Diag\\_04113\]](#page-53-0)

*Use Case:* Handling of memory access or routine control.

*Description:* All DM-messages that are not listed in [\[RS\\_Diag\\_04113\]](#page-53-0) shall be supported by

*Rationale:* An application shall be capable of handling DM-messages that are not directly handled by the implementation of the diagnostics module.

> Upon filtering the storage of failure reports by central conditions (Storage Condition), it shall be possible to define and store a replacement failure info which then can be stored to the event memory. This replacement failure will

<span id="page-54-2"></span>**[RS\_Diag\_04155] Notify applications and BSW modules about updates of event**

Changes to the event related data are done internally while evaluating event information passed from the monitoring application. Third parties interested in

*Description:* The diagnostic in AUTOSAR shall notify other applications / BSW modules about updates of the event-related data in the event memory.

the change of event related data need to get notified.

55 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Use Case:* Allow OEM specific reaction on updates of the event related data.

<span id="page-55-0"></span>**[RS\_Diag\_04217] Adding the Lamp status pertinent to a specific Fault Event/DTC available as DemInternalDataClass shall be codified in the same format of DM31**

<span id="page-55-1"></span>**[RS\_Diag\_04165] Triggering of multiple events upon a master event is reported** d

derived event can trigger an own DTC and event memory entry.

event related data in different fault memories can be stored.

<span id="page-55-2"></span>**[RS\_Diag\_04031] Notify the Function Inhibition Manager (FIM) upon changes of the event status in order to process them according to the SW components**

5

56 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

Storing DTCs from one unique source into different event memories without changing and recompiling the reporting software. A given software can report event status information and depending on configuration multiple DTCs and

Control (enable/disable) of functionalities of SW components based on the

*Description:* The diagnostic in AUTOSAR shall provide the capability to trigger multiple

*Rationale:* From one unique fault source, multiple events shall be derived and each

when a Fault Event memory entry is coming, the related FreezeFrame includes the pertinent DTC lamp status with the SPN number for each kind of lamp. In fact, the format of this data shall also be compliant to the content of the DM31 with the same codification/format and SPNs identification. In other word this solution would ensure that the user is able to retrieve the pertinent lamp status as it becomes a memory entry even if the DM31 request is not done in the

d

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

**dependencies** d

*AppliesTo:* CP *Dependencies:* –

*Description:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

same moment.

*Use Case:* Provide lamp status per DTC to diagnostic testers.

events upon an event is reported.

following inhibit condition:

*Rationale:* Event status information for function inhibition

*Use Case:* Usage of event status information for function inhibition

*Rationale:* After sales analysis.

–

–

- faults

4

<span id="page-56-0"></span>**[RS\_Diag\_04221] In-Use-Monitor Performance Ratio indicates how often the OBD system monitors particular components, compared to the amount of the vehicle**

> The diagnostic in AUTOSARs shall provide a means to indicates how often the OBD system monitors particular components, compared to the amount of the vehicle operation.This is done through In-Use-Monitor Performance Ratio (IUMPR). It is defined as the number of times a fault could have been found (=numerator), divided by the number of times the vehicle operation conditions

The diagnostic in AUTOSAR shall provide means to applications to immediately trigger capturing snapshot record data.This captured data shall be stored in the

Snapshot record data would always have the data value at a point in time when a trigger occurs which might be too late as the environmental data already has

The diagnostic in AUTOSAR shall support subfunction 0x1A and 0x56 of UDS service 0x19 to retrieve information for emission related DTCs and supported

snapshot record if the trigger condition is fulfilled in a later point in time.

have been fulfilled (=denominator) as defined in the respective OBD

*Supporting Material:*

**operation** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

–

regulations. *Rationale:* Supporting OBD use cases

–

–

ECU data.

*Use Case:* Calculation of IUMPR for legal regulation

<span id="page-56-1"></span>**[RS\_Diag\_04223] Support Snapshot Records data pre-storage** d

changed since the first fault occurrence. *Use Case:* Capture snapshot record data at the first time the fault occurs.

*Rationale:* Required to fulfill SAE J1979-2 and enhanced diagnostics.

<span id="page-56-2"></span>**[RS\_Diag\_04250] Support subfunction 0x1A and 0x56 of UDS service 0x19** d

5

57 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

4

*Use Case:* Support of legislated diagnostic requirements and enhanced diagnostic

*Description:* AUTOSAR shall support OBD services according to SAE J1979-2

*Rationale:* Legislation requires vehicle manufacturer to report emission related information

<span id="page-57-1"></span>**[RS\_Diag\_04253] Support separated DTCs for UDS and OBD based on J1979-2** d

*Description:* SAE J1979-2 based UDS communication shall report a different 3 byte DTC number than for none J1979-2 UDS communication.

*Rationale:* A further set of 3 Byte DTCs is required to avoid conflicts with UDS enhanced

58 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

Some manufacturers don't want to fully change to SAE J1979-2 support with UDS and will only support the J1979-2 functionality on the limited UDS subset

support.

<span id="page-57-0"></span>**[RS\_Diag\_04252] Support of SAE J1979-2** d

via diagnostics.

diagnostics.

–

defined by J1979-2.

*Use Case:* Develop emission related ECUs with AUTOSAR.

–

–

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Supporting Material:*

<span id="page-58-0"></span>**[RS\_Diag\_04254] Independent CP Software Cluster development** d

interfaces are related to

**–** 0x22 ReadDataByIdentifier

**–** 0x2E WriteDataByIdentifier

**–** 0x24 ReadScalingDataByIdentifier

**–** 0x2F InputOutputControlByIdentifier **–** 0x31 RoutineControl Supported

**–** \$09 Request Vehicle Information

**–** \$01 Request Current Powertrain Diagnostic Data

*Use Case:* Change diagnostic related functionality in an Application Software Clusters

The Dcm shall support the usage of nested data elements for the DID

Nested data types are a commonly used case in AUTOSAR application

The user wants to access a nested data type in a PortPrototype of the application to be used in the description of diagnostic content (e.g. the

for the interaction between the Dcm and application software.

59 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

sender/receiver and RID routine interaction between the Dcm and application

software. Consequently, the AUTOSAR diagnostic stack shall support this case

without rebuild of the Host Software Clusters

<span id="page-58-1"></span>**[RS\_Diag\_04255] Support of nested data elements for the DID** d

definition of a Diagnostic Data Identifier).

• UDS Services

• OBD Services

• Diagnostic Monitors

The diagnostic in AUTOSAR shall support the flexible implementation of diagnostic capabilities in Application Software Clusters. Hence, widely used

application dependent behavior shall be post-build configurable. Widely used

interfaces applicable for Application Software Clusters shall avoid precompile-time configurability. Configuration parameters adopting to

*Description:*

*Rationale:* -

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

–

software.

ISO14229-1

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

The diagnostic in AUTOSAR shall provide parallel access to the fault memory to various clients. Each client shall be able to access the fault memory independent from other clients. Conflicts occurring during parallel access to

<span id="page-59-0"></span>**4.2.2.1 DTC and event-related data**

–

*Description:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

–

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

**stances (virtual ECUs)** d

<span id="page-59-1"></span>**[RS\_Diag\_04162] Parallel fault memory access** d

shared resources shall be resolved.

• Support of OBD and UDS in parallel

• Software interacting with secondary ECUs in OBD • Software components accessing event memory data

<span id="page-59-2"></span>**[RS\_Diag\_04164] Independent event memories for multiple diagnostic server in-**

*Description:* The diagnostic in AUTOSAR shall provide multiple sets of independent event

60 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* Individual assignment of fault memories to dedicated diagnostic servers.

stored in other virtual ECUs.

may have unintended side-effects.

memories that can store information independently from each other.

ECUs with multiple independent diagnostic servers. Common faults of the host ECU shall be stored in each of the virtual ECU which is affected by such a fault. Common faults need to be stored in each virtual ECU to ensure that storing and clearing of fault entries has no or little side-effects with the information

This use-case assumes that the cost to store a common fault in multiple event memory entries is accepted because sharing of a single event memory entry

*Rationale:* OEMs require parallel access to diagnostics.

<span id="page-60-0"></span>**4.2.3 Diagnostic Communication**

–

–

**groups if requested by an external scan tool** d

call itself. *Rationale:* Optimized usage of resources

with low priority.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*AppliesTo:* CP *Dependencies:* –

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

**(physical) channels** d

*AppliesTo:* CP

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

<span id="page-60-1"></span>**[RS\_Diag\_04021] Handling of different diagnostic sessions in parallel** d

*Rationale:* To prioritize handling of different diagnostic protocols e.g. OBD and normal

*Use Case:* An internal vehicle diagnostic tester communication is interrupted by OBD

<span id="page-60-2"></span>**[RS\_Diag\_04032] Different diagnostic addresses shall be supported by multiple**

*Use Case:* At the service (garage) a fault symptom is based on functionality. The service

<span id="page-60-3"></span>**[RS\_Diag\_04024] Access and handle specific data elements and data element**

*Use Case:* Transfer environmental / FreezeFrame data of the diagnostic in AUTOSAR.

5

61 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

The diagnostic in AUTOSAR shall provide interfaces for applications to access diagnostic data and to process diagnostic services. The size of a diagnostic data element is derived by the interface or provided as an attribute of the API

Modern ECUs contain more than one functionality (e.g. board computer, instrument cluster). Each functionality shall be addressable by a diagnostic tool with a different diagnostic address. This does not imply that those multiple

diagnostic communication as UDS.

diagnostic access request.

requests are allowed in parallel.

*Rationale:* High flexibility and granularity for addressing of applications

only wants to address this functionality.

*Dependencies:* [\[RS\\_Diag\\_04021\]](#page-60-1) Switch diagnostic communication access

Handle an established diagnostic communication and a parallel diagnostic access request in parallel. This is necessary to open a diagnostic access with high priority and the controlled shutdown of the established diagnostic access

4

<span id="page-61-0"></span>**[RS\_Diag\_04019] Provide confirmation after transmit diagnostic responses to**

Provide application a mean to get notified on transmission results. Some operations shall only be started after the transmission. Without this notification an application will have no knowledge when to start an operation depending on a previous transmission. Service response confirmation is defined by ISO

*Description:* Diagnostic in AUTOSAR shall notify applications about successful or failed

*Use Case:* E.g.reset function. The ECU shall only be reset if the positive response was

<span id="page-61-1"></span>**[RS\_Diag\_04121] Provide the handling of service DynamicallyDefineDataIdenti-**

*Description:* Diagnostics shall support generic connections. Addressed information is then

5

62 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* Channel and connection configuration optimization through the layers. *Use Case:* Limit the request execution due to vehicle- or ECU states/-conditions.

DynamicallyDefineDataIdentifier according to ISO 14229-1 v.2013.

*Description:* The diagnostic in AUTOSAR shall provide the handling of service

transmission of diagnostic responses.

14229-1 v.2013.

sent on the bus.

ISO14229-1 v.2013

*Rationale:* Standardized ISO 14229-1 v.2013 behavior

ISO14229-1 v.2013

<span id="page-61-2"></span>**[RS\_Diag\_04153] Support generic connections** d

using MetaData.

*Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

**the application** d

*AppliesTo:* CP

*Dependencies: Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*Use Case:* – *AppliesTo:* CP *Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

**fier according to ISO 14229-1** d

c*[\(RS\\_Main\\_00011,](#page-72-2) [RS\\_Main\\_00260\)](#page-72-1)*

*Rationale:*

–

4

extended or normal and mixed 11 bit addressing formats.

<span id="page-62-0"></span>**[RS\_Diag\_04011] Provide diagnostic state information to applications** d

between different sets of parameters.

Generic connections are supported for CAN diagnostics using normal fixed or mixed 29 bit addressing formats according to ISO15765-2. Depending on the actual layout of the CAN IDs, generic connections could also be used for

Applications need to know about the actual session and security state, because it is not predictable if the information's lead to a different functional diagnostic

With the diagnostic session which the garage is using, it is allowed to switch

All network (CAN, LIN, FlexRay, MOST, Ethernet) dependent parts shall be done outside the diagnostic in AUTOSAR. That means that all interfaces to the

The diagnostic in AUTOSAR describes only the services for communication

transport protocol modules shall be network independent.

*Use Case:* The diagnostic in AUTOSAR has to be network independent. The interface to the transport protocol shall be network independent.

63 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

Highest granularity and best option to adapt upcoming networks.

and the behavior of network is out of scope.

With an enhanced diagnostic session which could be used in development and a corresponding security level, it is allowed to change the data within the set of

*Dependencies:*

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

–

behavior. *Rationale:* Functional requirement

parameters.

<span id="page-62-1"></span>**[RS\_Diag\_04003] Network independent design** d

–

–

c*[\(RS\\_Main\\_00011,](#page-72-2) [RS\\_Main\\_00260\)](#page-72-1)*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP *Dependencies:* –

<span id="page-63-0"></span>**[RS\_Diag\_04243] Update of constant parameters through diagnostics** d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00011\)](#page-72-2)*

*AppliesTo:* CP *Dependencies:* –

*AppliesTo:* CP *Dependencies:* –

avoided.

*Use Case:* Coding parameter

–

c*[\(RS\\_Main\\_00011,](#page-72-2) [RS\\_Main\\_00260\)](#page-72-1)*

time.

–

c*[\(RS\\_Main\\_00011,](#page-72-2) [RS\\_Main\\_00260\)](#page-72-1)*

conditions.

ISO14229-2

*Description:* Almost constant parameters shall be updatable via diagnostics. Reading and writing those parameters shall avoid a RAM copy of the data.

<span id="page-63-1"></span>**[RS\_Diag\_04247] Support of UDS service DynamicallyDefineDataIdentifier**

The diagnostic in AUTOSAR shall support UDS service DynamicallyDefineDataIdentifier (0x2C) with subfunction 0x02

(defineByMemoryAddress) according to ISO 14229-1.

*Use Case:* Read operations for tailored data identifier that are build out of a collection of

*Rationale:* Ensure a steady and save communication link and guarantee specified timing

64 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Use Case:* Optimizing of timing for high performance during reprogramming.

UDS defines this service to allow the client to dynamically define a data identifier based on known and individual memory addresses at a later point in

parts or full content of existing data identifiers with UDS service 0x22/0x2A.

In ISO14229-2 timing handling for physical and functional communication and error reaction is described. The diagnostic in AUTOSAR shall work according this specification. Timing parameters shall be configurable (see dependencies).

**(0x2C) with subfunction 0x02 (defineByMemoryAddress)** d

<span id="page-63-2"></span>**[RS\_Diag\_04015] Timing handling according to ISO14229-2** d

*Dependencies:* [\[RS\\_Diag\\_04059\]](#page-17-2) Configuration of timing parameter

The size of coding parameter is increasing dramatically. The current FEE concepts require conceptually a RAM copy of the data. This RAM copy shall be

<span id="page-64-0"></span>**4.2.4 Function Inhibition Manager (FIM)**

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

The specification of Software requirements of the function inhibition manager is not a

<span id="page-64-2"></span>**[RS\_Diag\_04166] Several tester conversations in parallel with assigned priorities**

The diagnostic in AUTOSAR shall generally support a configurable amount of tester conversations/connections in parallel. Per tester connection, a priority shall be configurable. The priority is assigned to the tester address (SA of the

The diagnostic in AUTOSAR shall generally support the preemption of a tester conversation in case all configured tester connections are currently active and a new connection of a tester with higher priority than an existing one takes place,

A ECU will have limited resources for parallel processing of diagnostic requests

and different requests will have different priorities therefore the need for

it shall abort the lowest priority conversation and accept the new

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

65 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

part of this specification. For details, please refer to the AUTOSAR\_FIM\_SRS.

<span id="page-64-1"></span>**4.3 Diagnostic requirements for the Adaptive Platform**

UDS request), which identifies the connection.

multiple tester conversations in parallel.

easily synchronized.

<span id="page-64-3"></span>**[RS\_Diag\_04167] Conversation preemption/abortion** d

connection/conversation.

easily synchronized.

ISO 14229-1

abortion.

ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00011\)](#page-72-2)*

*Rationale:* ECUs in the Adaptive Platform generally have enough resources to handle

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

<span id="page-65-0"></span>**[RS\_Diag\_04168] Adding of user-defined transport layers** d

layers.

*Rationale:*

*AppliesTo:* AP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-72-1)*

*Description:*

*Rationale:*

*Supporting Material:*

**vice processors** d

*Description:*

*AppliesTo:* AP

*Dependencies:* [\[RS\\_Diag\\_04097\]](#page-30-1)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-65-1)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*AppliesTo:* AP *Dependencies:* –

*Use Case:* Service processing by software components.

*Use Case:* Flexibility for service processor implementations.

ISO 14229-1

*Description:* The diagnostic in AUTOSAR shall support adding of user-defined transport

implementation with manageable effort/costs.

*Use Case:* Plugability of UDS transport layers, to support different networks.

<span id="page-65-1"></span>**[RS\_Diag\_04169] Provide an interface for external UDS service processors.** d

to delegate the processing to the external application.

<span id="page-65-2"></span>**[RS\_Diag\_04170] Provide connection specific meta information to external ser-**

information of other network technologies (like CAN, Flexray).

66 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the connection properties of the tester.

Although the Adaptive Platform starts out with Ethernet support, later extension to other networks (CAN, FlexRay) should already be prepared. Additionally there is at least one OEM, which has its own DoIP implementation, which differs from ISO 13400. It should be possible to integrate this DoIP

For all UDS services, which are NOT processed/implemented internally by diagnostic in AUTOSAR (either by configuration or generally not supported internally), but by external service processors, the diagnostic in AUTOSAR has

The majority of diagnostic services is implemented by the application, where the diagnostic in AUTOSAR has to delegate the service processing to.

The diagnostic in AUTOSAR shall provide connection specific meta-information to the external service processor, which is processing the UDS service request.

At least DoIP shall be supported and the meta-information shall contain Src-IP-Adr/Port and Target-IP-Adr/Port of the request. The meta-information should be designed, that it can later easily extended to also cover connection

<span id="page-66-0"></span>**[RS\_Diag\_04171] Synchronous and asynchronous interaction with external ser-**

callback, that the service processing has finished.

<span id="page-66-1"></span>**[RS\_Diag\_04173] Different signature types, when delegating processing of UDS**

delegating processing of UDS service to the application:

67 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

given as a byte array to service processors

out parameters).

*Use Case:* Flexibility for service processor implementations.

configuration.

*Use Case:* Flexibility for service processor implementations.

The diagnostic in AUTOSAR shall support both types of interaction:

• Calling a service processor synchronously, which means a blocking call until the service processor returns the final result (pos./neg. response, optional

service processor, where the service processor returns, that the job is not yet finished and later reports back to diagnostic in AUTOSAR via a separate

• Calling a service processor asynchronously, which means a call to the

For long running service processing, which delegate the processing to own worker threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

The diagnostic in AUTOSAR shall support the following signatures, when

• Untyped interface, where the entire payload including SID and sub-service is

• Typed interface per SID, sub-service and data element, where a mapping from the UDS parameters/data stream to datatypes is described in the

Depending on the use case/complexity of the UDS service and its parameters, it is much more efficient to do the parsing/interpretation in the implementation of the service processor. On the other hand, there are use cases, where the description of mapping from UDS data stream to interface type has the benefit, that the service processor implementation may stay unchanged, where the mapping description may be adapted to an altered on the wire representation.

**vice processors** d

*Description:*

*Rationale:*

*Description:*

*Rationale:*

*AppliesTo:* AP

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-65-1)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*AppliesTo:* AP

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-65-1)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

**service to the application** d

<span id="page-67-0"></span>**[RS\_Diag\_04174] Provide SA and TA to external service processors** d

<span id="page-67-1"></span>**[RS\_Diag\_04216] Support for multiple Diagnostic Server Instances** d

*Rationale:* Software on AP is grouped in so called SoftwareClusters, and each cluster

*Use Case:* Multiple SoftwareClusters deployed on single AP and each SoftwareCluster is

Exchange (APCE)" to grant access to diagnostic services.

*Use Case:* A repair shop diagnostic tester authenticates with an ECU to gain access to

*Description:* Diagnostics within AUTOSAR shall support an SOVD endpoint according the

5

68 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Use Case:* Flexibility for service processor implementations.

shall be diagnosed on its own.

<span id="page-67-2"></span>**[RS\_Diag\_04251] Support of UDS service 0x29 (Authentication)** d

diagnosed separately.

certificate content.

<span id="page-67-3"></span>**[RS\_Diag\_04256]**{DRAFT} **Support of SOVD** d

*Rationale:* Provide vehicle access for backends

*AppliesTo:* AP

*Description:*

*Description:*

*Rationale:*

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

*Dependencies:* [\[RS\\_Diag\\_04169\]](#page-65-1)

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

instances.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Description:* The diagnostic in AUTOSAR shall provide source and target address to the

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the tester (SA) or on the target.

external service processor, which is processing the UDS service request.

The Diagnostics in AUTOSAR shall be able to handle multiple Diagnostic Server Instances. Each Diagnostic Server Instance shall be addressable by its own set of target address and they shall be almost independent of each other.

Exceptions like EcuReset needs to be coordinated between the server

Diagnostics in AUTOSAR shall support the ISO 14229-1:2020 service 0x29 Authentication with sub-functions for "Authentication with PKI Certificate

The authentication service provides a standardized way in authenticating a tester and ECU and grant access to diagnostic services depending on the

diagnostic services that are explicitly allowed to be executed for a repair shop.

ASAM specification "'SOVD - Service Oriented Vehicle Diagnostics V1.0.0"'.

4

*Use Case:* Modernized diagnostic approach in the automotive industry

Capability Description Content"'.

<span id="page-68-1"></span>**[RS\_Diag\_04258]**{DRAFT} **Discovering of Entities and Resources** d

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Discovering of

*Use Case:* A client to traverse the topology to find out, which methods can be used for

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Fault Handling"'.

*Description:* Diagnostics in AUTOSAR shall support the "'API methods for data ressource

5

69 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Access to

*AppliesTo:* AP

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP

*Dependencies:* ISO14229-1

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

<span id="page-68-0"></span>**[RS\_Diag\_04257]**{DRAFT} **Capability Description** d

*Rationale:* Essential part of the SOVD protocol

*Use Case:* SOVD is a self-describing protocol

*Rationale:* Essential part of the SOVD protocol

which resources.

<span id="page-68-2"></span>**[RS\_Diag\_04259]**{DRAFT} **Fault Memory Access** d

*Rationale:* Essential part of the SOVD protocol

<span id="page-68-3"></span>**[RS\_Diag\_04260]**{DRAFT} **Read / Write Access** d

read / write access"'. *Rationale:* Essential part of the SOVD protocol

*Use Case:* Providing fault memory data

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

Entities and Resources"'.

4

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Configuration"'.

*Use Case:* Components and Apps need to be configured to a specific environment, e.g.,

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Support of Target

70 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

vehicle equipment, country, customer demand, variant coding, etc.

Diagnostics in AUTOSAR shall support the "'API Methods for Control of

Operations"'. The following limitations in Operation capabilities related to SOVD methods: I/O control adjustments are not supported for the SOVD server in Adaptive Platforms, as the UDS service for I/O control is also not supported,

*Use Case:* Reading and writing various kinds of data

<span id="page-69-0"></span>**[RS\_Diag\_04261]**{DRAFT} **Configuration Access** d

<span id="page-69-1"></span>**[RS\_Diag\_04262]**{DRAFT} **Control of Operations** d

*Rationale:* Essential part of the SOVD protocol

*Use Case:* Remote procedure calls and adjustment of values

*Use Case:* Controlling and preparing states/modes of target entities

<span id="page-69-2"></span>**[RS\_Diag\_04263]**{DRAFT} **Support of Target Modes** d

*Rationale:* Essential part of the SOVD protocol

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

yet.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

Modes"'.

*Rationale:* Essential part of the SOVD protocol

*Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

*Description:*

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

<span id="page-70-0"></span>**[RS\_Diag\_04264]**{DRAFT} **SOVD specific Locking/Semaphore mechanism** d

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Locking"'.

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Software

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Handling of

*Description:* Diagnostics in AUTOSAR shall support the "'API Methods for Logging"'.

71 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

*Use Case:* Gain exclusive access to a single client for specific resources

*Rationale:* Essential part of the SOVD protocol

<span id="page-70-1"></span>**[RS\_Diag\_04265]**{DRAFT} **Software Update** d

*Rationale:* Optional part of the SOVD protocol

*Use Case:* SOVD approach to update software

Update"'.

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

<span id="page-70-3"></span>**[RS\_Diag\_04267]**{DRAFT} **Logging** d

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Rationale:* Essential part of the SOVD protocol

*Use Case:* Aggregation of logging information

<span id="page-70-2"></span>**[RS\_Diag\_04266]**{DRAFT} **Bulk data** d

bulk-data"'. *Rationale:* Optional part of the SOVD protocol

*Use Case:* Handling of larger bulk data like kernel-dump files

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

Diagnostics in AUTOSAR shall support the "'Authentication of SOVD clients"' AUTOSAR shall mandate a security solution based on OAuth as defined in the

chapter 6.15 Authentication of SOVD clients. SOVD does not mandate compared to AUTOSAR this solution as this chapter is only informative.

*Use Case:* Enabling authorization and validation process to protect the resources of any

*Description:* Diagnostics in AUTOSAR shall support the "'Classic Diagnostic Adapter"'.

72 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

accessible entity in a car against misuse.

<span id="page-71-0"></span>**[RS\_Diag\_04268]**{DRAFT} **Authentication** d

*Rationale:* Essential part of the SOVD protocol

<span id="page-71-1"></span>**[RS\_Diag\_04269]**{DRAFT} **SOVD 2 UDS Adapter** d

*Use Case:* Adapter to access UDS-based ECUs via SOVD

*Rationale:* Optional part of SOVD protocol

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

c*[\(RS\\_Main\\_00260,](#page-72-1) [RS\\_Main\\_00420\)](#page-73-0)*

*Description:*

*AppliesTo:* AP *Dependencies:* –

*AppliesTo:* AP *Dependencies:* –

<span id="page-71-2"></span>**4.4 Configuration**

[\[RS\\_Diag\\_04006\]](#page-19-1) [\[RS\\_Diag\\_04011\]](#page-62-0) [\[RS\\_Diag\\_04015\]](#page-63-2) [\[RS\\_Diag\\_04016\]](#page-19-0) [\[RS\\_Diag\\_04019\]](#page-61-0) [\[RS\\_Diag\\_04020\]](#page-18-1) [\[RS\\_Diag\\_04021\]](#page-60-1) [\[RS\\_Diag\\_04024\]](#page-60-3) [\[RS\\_Diag\\_04031\]](#page-55-2) [\[RS\\_Diag\\_04032\]](#page-60-2) [\[RS\\_Diag\\_04033\]](#page-18-0) [\[RS\\_Diag\\_04057\]](#page-51-0) [\[RS\\_Diag\\_04058\]](#page-42-3) [\[RS\\_Diag\\_04059\]](#page-17-2) [\[RS\\_Diag\\_04063\]](#page-29-2) [\[RS\\_Diag\\_04064\]](#page-16-1) [\[RS\\_Diag\\_04107\]](#page-22-3) [\[RS\\_Diag\\_04119\]](#page-18-2) [\[RS\\_Diag\\_04120\]](#page-46-0) [\[RS\\_Diag\\_04121\]](#page-61-1) [\[RS\\_Diag\\_04135\]](#page-20-1) [\[RS\\_Diag\\_04147\]](#page-42-0) [\[RS\\_Diag\\_04156\]](#page-21-2) [\[RS\\_Diag\\_04157\]](#page-21-1) [\[RS\\_Diag\\_04159\]](#page-21-0) [\[RS\\_Diag\\_04162\]](#page-59-1) [\[RS\\_Diag\\_04166\]](#page-64-2) [\[RS\\_Diag\\_04189\]](#page-35-0) [\[RS\\_Diag\\_04190\]](#page-35-1) [\[RS\\_Diag\\_04195\]](#page-36-2) [\[RS\\_Diag\\_04198\]](#page-39-2) [\[RS\\_Diag\\_04199\]](#page-40-0) [\[RS\\_Diag\\_04205\]](#page-34-0) [\[RS\\_Diag\\_04206\]](#page-34-1) [\[RS\\_Diag\\_04208\]](#page-40-1) [\[RS\\_Diag\\_04209\]](#page-47-2) [\[RS\\_Diag\\_04211\]](#page-37-0) [\[RS\\_Diag\\_04218\]](#page-40-2) [\[RS\\_Diag\\_04220\]](#page-37-1) [\[RS\\_Diag\\_04221\]](#page-56-0) [\[RS\\_Diag\\_04222\]](#page-41-0) [\[RS\\_Diag\\_04223\]](#page-56-1) [\[RS\\_Diag\\_04224\]](#page-41-1) [\[RS\\_Diag\\_04243\]](#page-63-0) [\[RS\\_Diag\\_04247\]](#page-63-1) [\[RS\\_Diag\\_04250\]](#page-56-2) [\[RS\\_Diag\\_04252\]](#page-57-0) [\[RS\\_Diag\\_04253\]](#page-57-1) [\[RS\\_Diag\\_04254\]](#page-58-0) [\[RS\\_Diag\\_04255\]](#page-58-1)

[\[RS\\_Diag\\_04182\]](#page-32-2) [\[RS\\_Diag\\_04183\]](#page-33-0) [\[RS\\_Diag\\_04185\]](#page-33-1) [\[RS\\_Diag\\_04186\]](#page-33-2) [\[RS\\_Diag\\_04194\]](#page-36-1) [\[RS\\_Diag\\_04204\]](#page-33-3)

[\[RS\\_Diag\\_04230\]](#page-50-0) [\[RS\\_Diag\\_04232\]](#page-25-2) [\[RS\\_Diag\\_04233\]](#page-26-0) [\[RS\\_Diag\\_04234\]](#page-27-0) [\[RS\\_Diag\\_04235\]](#page-27-1) [\[RS\\_Diag\\_04236\]](#page-27-2) [\[RS\\_Diag\\_04237\]](#page-28-0) [\[RS\\_Diag\\_04238\]](#page-28-1) [\[RS\\_Diag\\_04239\]](#page-28-2) [\[RS\\_Diag\\_04240\]](#page-29-0)

[\[RS\\_Diag\\_04059\]](#page-17-2) [\[RS\\_Diag\\_04067\]](#page-31-0) [\[RS\\_Diag\\_04068\]](#page-15-0) [\[RS\\_Diag\\_04071\]](#page-24-1) [\[RS\\_Diag\\_04091\]](#page-23-1) [\[RS\\_Diag\\_04093\]](#page-45-1) [\[RS\\_Diag\\_04097\]](#page-30-1) [\[RS\\_Diag\\_04098\]](#page-20-2) [\[RS\\_Diag\\_04110\]](#page-52-0) [\[RS\\_Diag\\_04111\]](#page-52-1) [\[RS\\_Diag\\_04112\]](#page-48-2) [\[RS\\_Diag\\_04113\]](#page-53-0) [\[RS\\_Diag\\_04115\]](#page-16-0) [\[RS\\_Diag\\_04117\]](#page-22-2) [\[RS\\_Diag\\_04118\]](#page-45-2) [\[RS\\_Diag\\_04120\]](#page-46-0) [\[RS\\_Diag\\_04121\]](#page-61-1) [\[RS\\_Diag\\_04123\]](#page-51-1) [\[RS\\_Diag\\_04124\]](#page-46-1) [\[RS\\_Diag\\_04126\]](#page-51-2) [\[RS\\_Diag\\_04127\]](#page-17-0) [\[RS\\_Diag\\_04129\]](#page-49-0) [\[RS\\_Diag\\_04131\]](#page-22-1) [\[RS\\_Diag\\_04133\]](#page-29-1) [\[RS\\_Diag\\_04136\]](#page-25-0) [\[RS\\_Diag\\_04137\]](#page-54-1) [\[RS\\_Diag\\_04139\]](#page-48-3) [\[RS\\_Diag\\_04140\]](#page-25-1) [\[RS\\_Diag\\_04147\]](#page-42-0) [\[RS\\_Diag\\_04148\]](#page-30-0) [\[RS\\_Diag\\_04150\]](#page-14-3) [\[RS\\_Diag\\_04151\]](#page-24-0) [\[RS\\_Diag\\_04153\]](#page-61-2) [\[RS\\_Diag\\_04155\]](#page-54-2)

5

<span id="page-72-0"></span>**5 Requirements Tracing**

<span id="page-72-5"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-72-4"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

Communication Interface

<span id="page-72-3"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[RS\\_Diag\\_04077\]](#page-22-0)

access to ECU data and services

<span id="page-72-1"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_Diag\\_04002\]](#page-50-2) [\[RS\\_Diag\\_04003\]](#page-62-1)

5

73 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

The following tables reference the requirements specified in [\[1\]](#page-74-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-72-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Diag\\_04003\]](#page-62-1) [\[RS\\_Diag\\_04005\]](#page-20-0)

**Requirement Description Satisfied by**

4

[\[RS\\_Diag\\_04160\]](#page-43-0) [\[RS\\_Diag\\_04161\]](#page-49-2) [\[RS\\_Diag\\_04163\]](#page-49-1) [\[RS\\_Diag\\_04164\]](#page-59-2) [\[RS\\_Diag\\_04165\]](#page-55-1) [\[RS\\_Diag\\_04166\]](#page-64-2) [\[RS\\_Diag\\_04167\]](#page-64-3) [\[RS\\_Diag\\_04168\]](#page-65-0) [\[RS\\_Diag\\_04169\]](#page-65-1) [\[RS\\_Diag\\_04170\]](#page-65-2) [\[RS\\_Diag\\_04171\]](#page-66-0) [\[RS\\_Diag\\_04172\]](#page-16-2) [\[RS\\_Diag\\_04173\]](#page-66-1) [\[RS\\_Diag\\_04174\]](#page-67-0) [\[RS\\_Diag\\_04177\]](#page-17-1) [\[RS\\_Diag\\_04178\]](#page-31-2) [\[RS\\_Diag\\_04179\]](#page-31-1) [\[RS\\_Diag\\_04180\]](#page-32-1) [\[RS\\_Diag\\_04189\]](#page-35-0) [\[RS\\_Diag\\_04190\]](#page-35-1) [\[RS\\_Diag\\_04192\]](#page-35-2) [\[RS\\_Diag\\_04194\]](#page-36-1) [\[RS\\_Diag\\_04195\]](#page-36-2) [\[RS\\_Diag\\_04196\]](#page-37-2) [\[RS\\_Diag\\_04197\]](#page-39-1) [\[RS\\_Diag\\_04198\]](#page-39-2) [\[RS\\_Diag\\_04199\]](#page-40-0) [\[RS\\_Diag\\_04200\]](#page-14-2) [\[RS\\_Diag\\_04201\]](#page-32-0) [\[RS\\_Diag\\_04203\]](#page-38-0) [\[RS\\_Diag\\_04205\]](#page-34-0) [\[RS\\_Diag\\_04206\]](#page-34-1) [\[RS\\_Diag\\_04208\]](#page-40-1) [\[RS\\_Diag\\_04209\]](#page-47-2) [\[RS\\_Diag\\_04214\]](#page-14-4) [\[RS\\_Diag\\_04215\]](#page-44-1) [\[RS\\_Diag\\_04216\]](#page-67-1) [\[RS\\_Diag\\_04217\]](#page-55-0) [\[RS\\_Diag\\_04218\]](#page-40-2) [\[RS\\_Diag\\_04219\]](#page-36-0) [\[RS\\_Diag\\_04222\]](#page-41-0) [\[RS\\_Diag\\_04224\]](#page-41-1) [\[RS\\_Diag\\_04225\]](#page-15-1) [\[RS\\_Diag\\_04226\]](#page-38-1) [\[RS\\_Diag\\_04227\]](#page-38-2) [\[RS\\_Diag\\_04228\]](#page-39-0) [\[RS\\_Diag\\_04241\]](#page-54-0) [\[RS\\_Diag\\_04242\]](#page-41-2) [\[RS\\_Diag\\_04243\]](#page-63-0) [\[RS\\_Diag\\_04244\]](#page-42-1) [\[RS\\_Diag\\_04245\]](#page-42-2) [\[RS\\_Diag\\_04247\]](#page-63-1) [\[RS\\_Diag\\_04248\]](#page-44-2) [\[RS\\_Diag\\_04249\]](#page-45-0) [\[RS\\_Diag\\_04251\]](#page-67-2) [\[RS\\_Diag\\_04256\]](#page-67-3) [\[RS\\_Diag\\_04257\]](#page-68-0) [\[RS\\_Diag\\_04258\]](#page-68-1) [\[RS\\_Diag\\_04259\]](#page-68-2) [\[RS\\_Diag\\_04260\]](#page-68-3) [\[RS\\_Diag\\_04261\]](#page-69-0) [\[RS\\_Diag\\_04262\]](#page-69-1) [\[RS\\_Diag\\_04263\]](#page-69-2) [\[RS\\_Diag\\_04264\]](#page-70-0) [\[RS\\_Diag\\_04265\]](#page-70-1) [\[RS\\_Diag\\_04266\]](#page-70-2) [\[RS\\_Diag\\_04267\]](#page-70-3) [\[RS\\_Diag\\_04268\]](#page-71-0) [\[RS\\_Diag\\_04269\]](#page-71-1) [\[RS\\_Diag\\_04270\]](#page-46-2) [\[RS\\_Diag\\_04271\]](#page-47-0) [\[RS\\_Diag\\_04272\]](#page-47-1)

[\[RS\\_Diag\\_04067\]](#page-31-0) [\[RS\\_Diag\\_04068\]](#page-15-0) [\[RS\\_Diag\\_04097\]](#page-30-1) [\[RS\\_Diag\\_04105\]](#page-23-0) [\[RS\\_Diag\\_04109\]](#page-43-1) [\[RS\\_Diag\\_04110\]](#page-52-0) [\[RS\\_Diag\\_04111\]](#page-52-1) [\[RS\\_Diag\\_04113\]](#page-53-0) [\[RS\\_Diag\\_04124\]](#page-46-1) [\[RS\\_Diag\\_04125\]](#page-24-2) [\[RS\\_Diag\\_04169\]](#page-65-1) [\[RS\\_Diag\\_04170\]](#page-65-2) [\[RS\\_Diag\\_04171\]](#page-66-0) [\[RS\\_Diag\\_04172\]](#page-16-2) [\[RS\\_Diag\\_04173\]](#page-66-1) [\[RS\\_Diag\\_04174\]](#page-67-0) [\[RS\\_Diag\\_04192\]](#page-35-2) [\[RS\\_Diag\\_04204\]](#page-33-3) [\[RS\\_Diag\\_04216\]](#page-67-1) [\[RS\\_Diag\\_04219\]](#page-36-0) [\[RS\\_Diag\\_04225\]](#page-15-1) [\[RS\\_Diag\\_04246\]](#page-44-0) [\[RS\\_Diag\\_04251\]](#page-67-2) [\[RS\\_Diag\\_04256\]](#page-67-3) [\[RS\\_Diag\\_04257\]](#page-68-0) [\[RS\\_Diag\\_04258\]](#page-68-1) [\[RS\\_Diag\\_04259\]](#page-68-2) [\[RS\\_Diag\\_04260\]](#page-68-3) [\[RS\\_Diag\\_04261\]](#page-69-0) [\[RS\\_Diag\\_04262\]](#page-69-1) [\[RS\\_Diag\\_04263\]](#page-69-2) [\[RS\\_Diag\\_04264\]](#page-70-0) [\[RS\\_Diag\\_04265\]](#page-70-1) [\[RS\\_Diag\\_04266\]](#page-70-2) [\[RS\\_Diag\\_04267\]](#page-70-3) [\[RS\\_Diag\\_04268\]](#page-71-0) [\[RS\\_Diag\\_04269\]](#page-71-1) [\[RS\\_Diag\\_04270\]](#page-46-2) [\[RS\\_Diag\\_04271\]](#page-47-0) [\[RS\\_Diag\\_04272\]](#page-47-1)

[\[RS\\_Diag\\_04077\]](#page-22-0)

**Table 5.1: RequirementsTracing**

74 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

4

**Requirement Description Satisfied by**

<span id="page-73-0"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-73-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access

to non-volatile memory

software standards and consolidate de-facto standards for basic software

<span id="page-74-0"></span>**6 References**

<span id="page-74-3"></span>**6.2.1 ITEA-EAST**

sion 1.0 or higher

quirements (v.2013)

seq.

<span id="page-74-4"></span>**6.2.2 ISO**

13)

<span id="page-74-5"></span>[1] Main Requirements

AUTOSAR\_FO\_RS\_Main

<span id="page-74-1"></span>**6.1 Deliverables of AUTOSAR**

*AUTOSAR\_SRS\_BSWGeneral.pdf*

<span id="page-74-2"></span>**6.2 Related standards and norms**

1. General Requirements of Basic Software Modules:

2. Specification of the Virtual Functional Bus : *AUTOSAR\_EXP\_VFB.pdf*

3. Software Standardization Template : *AUTOSAR\_TPS\_StandardizationTemplate.pdf*

1. D1.5-General Architecture; ITEAEAST-EEA, Version 1.0; chapter 3, page 72 et

2. D2.1-Embedded Basic Software Structure Requirements; ITEAEAST-EEA, Ver-

3. D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or higher.

1. ISO 14229-1 Unified diagnostic services (UDS) Part 1: Specification and Re-

2. ISO 15031-5 Communication between vehicle and external equipment for emissions related diagnostics Part 5: Emissions related diagnostic services (2005-01-

3. ISO 15765-3 Diagnostics on controller area network (CAN) Part 3: Implementa-

4. ISO 15765-4 Diagnostics on controller area network (CAN) Part 4: Requirements

75 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics

tion of unified diagnostic services (UDS on CAN) (2004-10-06)

for emissions-related systems (2005-01-04)

<span id="page-75-0"></span>**A Change history of AUTOSAR traceable items**

[\[RS\\_Diag\\_04270\]](#page-46-2) Notify applications about the changes of enable conditions

links in the document.

**AUTOSAR Release R23-11**

[\[RS\\_Diag\\_04271\]](#page-47-0) Support of Transmit Certificate [\[RS\\_Diag\\_04272\]](#page-47-1) Support of secure data coding

<span id="page-75-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-75-4"></span>**A.1.3 Deleted Requirements in R23-11**

<span id="page-75-2"></span>**A.1.1 Added Requirements in R23-11**

**Number Heading**

none

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-75-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Requirements in R23-11**

76 of 76 Document ID 4: AUTOSAR\_FO\_RS\_Diagnostics