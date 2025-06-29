• New requirements for CP and AP • Structural optimization of document

• Update of requirements tracing

• New requirments for CP and AP • Common requirements for CP and

• Merge and alignment with AP

• –Migration of document to standard

• Parallel processing of OBD and UDS

• Independent fault memory access for

• Clarification of bootloader interaction • Interfaces for DCM communication

Document ID 004: AUTOSAR\_SRS\_Diagnostic

• Rework of document structure

• Minor corrections

requirements

"Foundation"–

services

— AUTOSAR CONFIDENTIAL —

virtual ECUs

via PDU router

AP

• Restructured document

• Restructured chapter 4 • Removed reference to HIS

• Additional requirements for ISO14229-1 conformance • Parallel access for DEM

<span id="page-0-0"></span>**Document Title** Requirements on Diagnostic

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 004

**Document Status** Final

**Part of Standard Release** 1.4.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

2015-07-31 4.2.2

1 of 60

• Support of WWH-OBD (Major

• Support of UDS service \$38

• Aging of events (Change)

• OBD-specific configuration capabilities in DCM and DEM • Event de-bouncing in DEM

Record handling in DEM • Support of SAE J1939

Document

according to

Tracing

extended

description

— AUTOSAR CONFIDENTIAL —

new request in DEM • New requirement for event

("RequestFileTransfer"), (Change) • Added new requirements for runtime errors and transient errors (Change)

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

Document ID 004: AUTOSAR\_SRS\_Diagnostic

• Improvement of DEM behavior

• Added requirements for further diagnostic modules (DLT/DET)

(remove BSW04088)

diagnostics of SW-Cs

• Legal disclaimer revised

change)

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

2010-09-30 3.1.5

2 of 60

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Remove requirement BSW04062

[\[SRS\\_Diag\\_04082\]](#page-0-0) for OBDII

• Added requirement

• Legal disclaimer revised

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Legal Disclaimer revised

• Minor formal changes

• Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

• Small layout adaptations made

support

extended

2008-08-13 3.1.1

2007-12-21 3.0.1

2007-01-24 2.1.15

2006-11-28 2.1

2006-05-16 2.0

2005-05-31 1.0

3 of 60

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

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 60

writing from the publisher.

**Table of Contents**

5 of 60

[1 Scope of the Document](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-9-1) 10

[3 Conventions to be used](#page-10-0) 11

[4 Requirements Specification](#page-11-0) 12

[4.1 Common Diagnostic requirements for Classic and Adaptive Platform](#page-11-1) . 12 [\[SRS\\_Diag\\_04200\] Support event combination](#page-11-2) . . . . . . . . . . . . . . 12

[\[SRS\\_Diag\\_04150\] Support the primary fault memory defined by ISO](#page-11-3)

[\[SRS\\_Diag\\_04214\] Support the user defined fault memories defined by](#page-12-0)

[\[SRS\\_Diag\\_04115\] The optional parameter DTCSettingControlOption-](#page-13-0)

[\[SRS\\_Diag\\_04164\] Independent event memories for multiple diagnostic](#page-13-1)

[\[SRS\\_Diag\\_04064\] Provide configurable buffer sizes for storage of the](#page-13-2)

[\[SRS\\_Diag\\_04172\] Inform external service processors about outcome](#page-14-0)

[\[SRS\\_Diag\\_04127\] Configurable record numbers and trigger options for](#page-14-1)

[\[SRS\\_Diag\\_04033\] Support the upload/download services for read-](#page-15-1)

[\[SRS\\_Diag\\_04119\] Handle the execution of diagnostic services accord-](#page-16-0)

[\[SRS\\_Diag\\_04016\] Support "Busy handling" by sending a negative re-](#page-16-1)

— AUTOSAR CONFIDENTIAL —

[\[SRS\\_Diag\\_04177\] Custom diagnostic services](#page-14-2) . . . . . . . . . . . . . . 15 [\[SRS\\_Diag\\_04059\] Configuration of timing parameters](#page-15-0) . . . . . . . . . . 16

[\[SRS\\_Diag\\_04020\] Suppress responses to diagnostic tool requests](#page-15-2) . . 16

[\[SRS\\_Diag\\_04006\] Manage session handling](#page-16-2) . . . . . . . . . . . . . . . 17 [\[SRS\\_Diag\\_04005\] Manage Security Access level handling](#page-17-0) . . . . . . . 18 [\[SRS\\_Diag\\_04135\] Support UDS service \\$38 \(RequestFileTransfer\)](#page-17-1) . . 18 [\[SRS\\_Diag\\_04100\] Interface for logging and tracing](#page-18-0) . . . . . . . . . . . 19 [\[SRS\\_Diag\\_04098\] Interact with standard bootloader](#page-18-1) . . . . . . . . . . . 19 [\[SRS\\_Diag\\_04159\] Control of DTC storage](#page-19-0) . . . . . . . . . . . . . . . . 20 [\[SRS\\_Diag\\_04157\] Reporting of DTCs and related data](#page-19-1) . . . . . . . . . 20 [\[SRS\\_Diag\\_04156\] Support DTCFunctionalUnit](#page-19-2) . . . . . . . . . . . . . 20

[ing/writing data in an ECU in an extended and manufacturer](#page-15-1)

[\[SRS\\_Diag\\_04068\] Event specific debounce algorithms](#page-12-1) . . . . . . . . . 13

[Record as part of UDS service ControlDTCSetting shall be](#page-13-0)

[14229-1](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[ISO 14229-1](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[limited to GroupOfDTC](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14

[server instances \(virtual ECUs\)](#page-13-1) . . . . . . . . . . . . . . . . . 14

[events, status information and environmental data](#page-13-2) . . . . . . 14

[of the final response](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15

[DTCSnapshotRecords and DTCExtendedDataRecords](#page-14-1) . . . 15

[specific diagnostic session](#page-15-1) . . . . . . . . . . . . . . . . . . . 16

[ing to the assigned diagnostic session](#page-16-0) . . . . . . . . . . . . . 17

[sponse 0x78](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[\[SRS\\_Diag\\_04077\] Uses standard mechanisms provided by persistency](#page-19-3)

[\[SRS\\_Diag\\_04091\] Notification about valid freeze frame data to applica-](#page-21-1)

[\[SRS\\_Diag\\_04071\] Process events according to their defined impor-](#page-22-0)

[\[SRS\\_Diag\\_04140\] Aging for UDS status bits "confirmedDTC" and "test-](#page-23-0)

[\[SRS\\_Diag\\_04063\] Process a dedicated event identifier for each mon-](#page-23-2)

[\[SRS\\_Diag\\_04148\] Provide capabilities to inform applications about di-](#page-24-0)

[\[SRS\\_Diag\\_04097\] Decentralized and modular diagnostic configuration](#page-24-1)

[\[SRS\\_Diag\\_04067\] Provide the diagnostic status information according](#page-25-0)

[\[SRS\\_Diag\\_04201\] Support a configuration to assign specific events to](#page-26-1)

[\[SRS\\_Diag\\_04180\] Process all UDS Services related to diagnostic fault](#page-26-2)

[\[SRS\\_Diag\\_04182\] Provide an application interface to change operation](#page-27-0)

[\[SRS\\_Diag\\_04186\] Notify applications about the start or restart of an](#page-27-3)

[\[SRS\\_Diag\\_04202\] Report DTCs getting active to the error logging mod-](#page-28-1)

[\[SRS\\_Diag\\_04189\] Support a fine grained configuration for Snap-](#page-29-1)

[\[SRS\\_Diag\\_04190\] Usage of internal data elements in Snap-](#page-30-0)

— AUTOSAR CONFIDENTIAL —

6 of 60

[\[SRS\\_Diag\\_04183\] Notify interested parties about event status changes](#page-27-1) 28 [\[SRS\\_Diag\\_04185\] Notify applications about the clearing of an event](#page-27-2) . . 28

[\[SRS\\_Diag\\_04204\] Provide the current status of each warning indicator.](#page-28-0) 29

[\[SRS\\_Diag\\_04205\] Support of SnapshotRecords](#page-28-2) . . . . . . . . . . . . . 29 [\[SRS\\_Diag\\_04206\] Support of ExtendedDataRecords](#page-29-0) . . . . . . . . . . 30

[\[SRS\\_Diag\\_04179\] Provide interfaces for monitoring application.](#page-25-1) . . . . 26 [\[SRS\\_Diag\\_04178\] Support operation cycles according to ISO 14229-1](#page-26-0) 27

[\[SRS\\_Diag\\_04131\] Consistent event management mechanisms](#page-20-0) . . . . 21 [\[SRS\\_Diag\\_04117\] Configurable behavior for DTC deletion](#page-20-1) . . . . . . . 21 [\[SRS\\_Diag\\_04107\] Provide defensive behavior](#page-20-2) . . . . . . . . . . . . . . 21 [\[SRS\\_Diag\\_04105\] Event memory management](#page-21-0) . . . . . . . . . . . . . 22

[\[SRS\\_Diag\\_04151\] Event status handling](#page-21-2) . . . . . . . . . . . . . . . . . 22

[\[SRS\\_Diag\\_04125\] Event debounce counter shall be configurable](#page-22-1) . . . 23 [\[SRS\\_Diag\\_04136\] Configurable "confirmed" threshold](#page-22-2) . . . . . . . . . 23

[\[SRS\\_Diag\\_04133\] Aging for event memory entries](#page-23-1) . . . . . . . . . . . 24

[itoring path to support an autonomous handling of different](#page-23-2)

[modules](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[tions](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[tance like priority and/or severity](#page-22-0) . . . . . . . . . . . . . . . . 23

[FailedSinceLastClear"](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24

[events/faults](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[agnostic data changes](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25

[in applications](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[to ISO 14229-1](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[a customer specific DTC](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27

[memory of ISO 14229-1 internally](#page-26-2) . . . . . . . . . . . . . . . 27

[cycles states](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[operation cycle](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[ule/system](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[shotRecords and ExtendedDataRecords](#page-29-1) . . . . . . . . . . . 30

[shotRecords and ExtendedDataRecords](#page-30-0) . . . . . . . . . . . 31

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[\[SRS\\_Diag\\_04192\] Provide the ability to handle event specific enable](#page-30-1)

[\[SRS\\_Diag\\_04219\] Provide the ability to handle event specific storage](#page-30-2)

[\[SRS\\_Diag\\_04195\] Chronological reporting order of the DTCs located](#page-31-1)

[\[SRS\\_Diag\\_04211\] Persistent storage of DTC status and environmental](#page-31-2)

[\[SRS\\_Diag\\_04196\] UDS Service handling for all diagnostic services de-](#page-31-3)

[\[SRS\\_Diag\\_04203\] Common checks on all supported UDS Services](#page-32-0)

[\[SRS\\_Diag\\_04198\] Process all UDS Services related to session and](#page-33-0)

[\[SRS\\_Diag\\_04199\] Provide a configurable UDS service execution](#page-33-1)

[\[SRS\\_Diag\\_04208\] Inform the application about diagnostic session and](#page-33-2)

[\[SRS\\_Diag\\_04218\] Support of UDS service 0x2F InputOutputControl-](#page-34-0)

[4.2 Diagnostic requirements for the Classic Platform](#page-34-1) . . . . . . . . . . . . 35 [4.2.1 Functional Requirements](#page-34-2) . . . . . . . . . . . . . . . . . . . . 35 [\[SRS\\_Diag\\_04213\] Support the mirror fault memory defined by](#page-34-3)

[\[SRS\\_Diag\\_04112\] The DEM module shall support DTCs accord-](#page-34-4)

[\[SRS\\_Diag\\_04057\] Classification of events for series production,](#page-37-0)

[\[SRS\\_Diag\\_04124\] Store the current debounce counter value non-](#page-37-1)

[\[SRS\\_Diag\\_04109\] Provide an interface to retrieve the number of](#page-39-0)

— AUTOSAR CONFIDENTIAL —

7 of 60

[\[SRS\\_Diag\\_04118\] Optionally support event displacement](#page-37-2) . . . . . 38 [\[SRS\\_Diag\\_04123\] Harmonized Driving//WarmUp cycles](#page-38-0) . . . . . 39 [\[SRS\\_Diag\\_04093\] Memory overflow indication](#page-38-1) . . . . . . . . . . . 39

[\[SRS\\_Diag\\_04126\] Configurable suppression of events](#page-39-1) . . . . . . 40

[\[SRS\\_Diag\\_04139\] Support subfunction 0x42 of UDS service 0x19](#page-35-0) 36 [\[SRS\\_Diag\\_04129\] Provide OBD-specific configuration capabilities](#page-35-1) 36 [\[SRS\\_Diag\\_04163\] Parallel OBD and UDS processing](#page-36-0) . . . . . . . 37 [\[SRS\\_Diag\\_04161\] Provide support for the ASMIP algorithm](#page-36-1) . . . 37 [4.2.2 Fault Memory Management](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [\[SRS\\_Diag\\_04002\] The Diagnostic event \(fault\) management shall](#page-36-3)

[\[SRS\\_Diag\\_04197\] Clearing the user defined fault memory](#page-32-1) . . . . . . . 33

[\[SRS\\_Diag\\_04194\] ClearDTC shall be accessible for applications](#page-31-0) . . . 32

[conditions](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[conditions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[in the configured event memory](#page-31-1) . . . . . . . . . . . . . . . . 32

[data](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[fined in ISO 14229-2](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . 33

[Requests](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[security management of ISO 14229 internally](#page-33-0) . . . . . . . . . 34

[processed or not](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34

[diagnostic security level changes on each tester connection.](#page-33-2) 34

[ByIDentifier.](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[ISO 14229-1](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . 35

[ing to SAE J1939](#page-34-4) . . . . . . . . . . . . . . . . . . . . 35

[be established as Basic SW Module](#page-36-3) . . . . . . . . . 37

[OBD and expert usage](#page-37-0) . . . . . . . . . . . . . . . . . 38

[volatile to over a powerdown cycle](#page-37-1) . . . . . . . . . . 38

[event memory entries](#page-39-0) . . . . . . . . . . . . . . . . . 40

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[mechanism at runtime to decide if a UDS request shall be](#page-33-1)

[\[SRS\\_Diag\\_04110\] SAE J1939 lamp status](#page-39-2) . . . . . . . . . . . . . 40 [\[SRS\\_Diag\\_04111\] SAE J1939 Expanded-FreezeFrame](#page-40-0) . . . . . . 41 [\[SRS\\_Diag\\_04113\] Support a set of SAE J1939 DM-messages](#page-40-1) . . 41 [\[SRS\\_Diag\\_04137\] Definition of replacement failure](#page-41-0) . . . . . . . . 42

[\[SRS\\_Diag\\_04160\] ResponseOnEvent according to ISO 14229-1](#page-41-2) . 42

[updates of event related data](#page-41-1) . . . . . . . . . . . . . 42

[dentifier \(0x2A\)](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43

[shall be codified in the same format of DM31](#page-42-1) . . . . 43

[event is reported](#page-42-2) . . . . . . . . . . . . . . . . . . . . 43

[them according to the SW components dependencies](#page-43-0) 44

[applications involved in diagnostic functionality](#page-44-1) . . . 45

[parallel](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[ported by multiple \(physical\) channels](#page-44-3) . . . . . . . . 45

[tool](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[responses to the application](#page-46-0) . . . . . . . . . . . . . . 47

[matIdentifier](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . 47

[DefineDataIdentifier according to ISO 14229-1](#page-47-0) . . . 48

[tions](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[ceive and send diagnostic data](#page-48-1) . . . . . . . . . . . . 49

Document ID 004: AUTOSAR\_SRS\_Diagnostic

[data element groups if requested by an external scan](#page-45-1)

[Fault Event/DTC available as DemInternalDataClass](#page-42-1)

[upon changes of the event status in order to process](#page-43-0)

[\[SRS\\_Diag\\_04162\] Parallel fault memory access](#page-43-2) . . . . . 44

[\[SRS\\_Diag\\_04155\] Notify applications and BSW modules about](#page-41-1)

[\[SRS\\_Diag\\_04215\] Support of UDS service ReadDataByPeriodicI-](#page-42-0)

[\[SRS\\_Diag\\_04217\] Adding the Lamp status pertinent to a specific](#page-42-1)

[\[SRS\\_Diag\\_04165\] Triggering of multiple events upon a master](#page-42-2)

[\[SRS\\_Diag\\_04031\] Notify the Function Inhibition Manager \(FIM\)](#page-43-0)

[4.2.3 Diagnostic Communication](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [\[SRS\\_Diag\\_04007\] Provide a diagnostic service handling for the](#page-44-1)

[\[SRS\\_Diag\\_04021\] Handling of different diagnostic sessions in](#page-44-2)

[\[SRS\\_Diag\\_04032\] Different diagnostic addresses shall be sup-](#page-44-3)

[\[SRS\\_Diag\\_04024\] Access and handle specific data elements and](#page-45-1)

[\[SRS\\_Diag\\_04019\] Provide confirmation after transmit diagnostic](#page-46-0)

[\[SRS\\_Diag\\_04120\] Support a predefined AddressAndLengthFor-](#page-46-1)

[\[SRS\\_Diag\\_04121\] Provide the handling of service Dynamically-](#page-47-0)

[\[SRS\\_Diag\\_04011\] Provide diagnostic state information to applica-](#page-47-2)

[\[SRS\\_Diag\\_04147\] Communication with the transport layers to re-](#page-48-1)

[4.2.4 Function Inhibition Manager \(FIM\)](#page-48-2) . . . . . . . . . . . . . . . 49 [4.2.5 Defaut Error Tracer \(DET\)](#page-48-3) . . . . . . . . . . . . . . . . . . . . 49

— AUTOSAR CONFIDENTIAL —

8 of 60

[\[SRS\\_Diag\\_04058\] Ability to access different event memories](#page-45-0) . . . 46

[\[SRS\\_Diag\\_04015\] Timing handling according to ISO15765-3](#page-45-2) . . . 46

[\[SRS\\_Diag\\_04153\] Support generic connections](#page-47-1) . . . . . . . . . . 48

[\[SRS\\_Diag\\_04003\] Network independent design](#page-48-0) . . . . . . . . . . 49

[4.2.2.1 DTC and event-related data](#page-43-1) . . . . . . . . . . . . . . 44

[\[SRS\\_Diag\\_04090\] A configurable list of error report receivers shall](#page-48-4)

[\[SRS\\_Diag\\_04086\] Report errors shall contain a dedicated set of](#page-49-0)

[\[SRS\\_Diag\\_04087\] The Default Error Tracer shall provide a devel-](#page-49-1)

[\[SRS\\_Diag\\_04089\] The DET module shall support fan-out of re-](#page-49-2)

[\[SRS\\_Diag\\_04085\] The Default Error Tracer shall provide an inter-](#page-50-0)

[\[SRS\\_Diag\\_04101\] The DET module shall forward its trace events](#page-50-1)

[\[SRS\\_Diag\\_04143\] The Default Error Tracer shall provide an inter-](#page-51-0)

[\[SRS\\_Diag\\_04144\] The Default Error Tracer shall provide an inter-](#page-51-1)

[\[SRS\\_Diag\\_04145\] The Default Error Tracer shall forward received](#page-51-2)

[\[SRS\\_Diag\\_04146\] The Default Error Tracer shall forward received](#page-52-0)

[\[SRS\\_Diag\\_04209\] Pseudo parallel client interaction according to ISO](#page-53-0) . 54 [\[SRS\\_Diag\\_04210\] Fully parallel client interaction](#page-53-1) . . . . . . . . . . . . 54 [\[SRS\\_Diag\\_04167\] Conversation preemption/abortion](#page-53-2) . . . . . . . . . . 54 [\[SRS\\_Diag\\_04168\] Adding of user-defined transport layers](#page-54-0) . . . . . . . 55

[4.3 Diagnostic requirements for the Adaptive Platform](#page-52-1) . . . . . . . . . . . 53 [\[SRS\\_Diag\\_04166\] Several tester conversations in parallel with as-](#page-52-2)

[\[SRS\\_Diag\\_04169\] Provide an interface for external UDS service pro-](#page-54-1)

[\[SRS\\_Diag\\_04170\] Provide connection specific meta information to ex-](#page-54-2)

[\[SRS\\_Diag\\_04171\] Synchronous and asynchronous interaction with ex-](#page-55-0)

[\[SRS\\_Diag\\_04173\] Different signature types, when delegating process-](#page-55-1)

[5 Requirements Tracing](#page-57-1) 58

[6 References](#page-59-0) 60

— AUTOSAR CONFIDENTIAL —

9 of 60

[6.1 Deliverables of AUTOSAR](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [6.2 Related standards and norms](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . 60 [6.2.1 ITEA-EAST](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [6.2.2 ISO](#page-59-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60

[\[SRS\\_Diag\\_04174\] Provide SA and TA to external service processors](#page-56-0) . 57 [\[SRS\\_Diag\\_04216\] Support for multiple Diagnostic Server Instances](#page-56-1) . . 57 [4.4 Configuration](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[be provided](#page-48-4) . . . . . . . . . . . . . . . . . . . . . . . 49

[information](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50

[opment error report reception service](#page-49-1) . . . . . . . . 50

[ceived error reports](#page-49-2) . . . . . . . . . . . . . . . . . . . 50

[face to receive error reports](#page-50-0) . . . . . . . . . . . . . . 51

[to the DLT](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . 51

[face to receive runtime error reports](#page-51-0) . . . . . . . . . 52

[face to receive transient fault reports](#page-51-1) . . . . . . . . . 52

[runtime error reports to configured integrator code](#page-51-2) . 52

[transient fault reports to configured integrator code](#page-52-0) . 53

[signed priorities](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . 53

[cessors.](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[ternal service processors](#page-54-2) . . . . . . . . . . . . . . . . . . . . 56

[ternal service processors](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56

[ing of UDS service to the application](#page-55-1) . . . . . . . . . . . . . . 56

Document ID 004: AUTOSAR\_SRS\_Diagnostic

<span id="page-9-0"></span>**1 Scope of the Document**

be given to related work groups.

considered in this specification

this specification

are to be specified

10 of 60

specific to Classic Platform and Adaptive Platform.

<span id="page-9-1"></span>**2 Acronyms and Abbreviations**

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

Document ID 004: AUTOSAR\_SRS\_Diagnostic

DTC Diagnostic Trouble Code

ECU Electronic Control Unit

RTE Runtime Environment

<span id="page-10-0"></span>**3 Conventions to be used**

they are used modifies the force of these words.

specification.

11 of 60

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

Document ID 004: AUTOSAR\_SRS\_Diagnostic

— AUTOSAR CONFIDENTIAL —

0x22 for Read Data by Identifier service

0x2E for Write to Non-Volatile memory service

full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to inter operate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to inter operate with another implementation, which does not

include the option (except, of course, for the feature the option provides).

<span id="page-11-1"></span>**4.1 Common Diagnostic requirements for Classic and Adaptive**

*Description:* The diagnostic in AUTOSAR shall allow combining several individual events to

<span id="page-11-3"></span>**[SRS\_Diag\_04150] Support the primary fault memory defined by ISO 14229-1** d

*Description:* The diagnostic in AUTOSAR shall support the primary fault memory defined by

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Improved clustering and judging of events/faults. Several internal hardware faults of an electronic control unit can be mapped onto a single "ECU internal"

failure to reduce the number of Diagnostic Trouble Codes shown to the

<span id="page-11-0"></span>**4 Requirements Specification**

<span id="page-11-2"></span>**[SRS\_Diag\_04200] Support event combination** d

trigger a single DTC.

ISO 14229-1.

*Rationale:* Storage of fault information for workshops.

*Dependencies:* Production line, garage after reparation,...

technician in the service workshop.

*Rationale:* Advanced fault analysis

different course.

this label.

**Platform**

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Use Case:*

12 of 60

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP, AP

*Use Case:* The primary fault memory is used to store fault information that is related to

<span id="page-12-0"></span>**[SRS\_Diag\_04214] Support the user defined fault memories defined by ISO**

*Description:* The diagnostic in AUTOSAR shall support the user defined fault memories

relevant for workshops or repairing the vehicle.

defined by ISO 14229-1. *Rationale:* Independent storage of fault information.

<span id="page-12-1"></span>**[SRS\_Diag\_04068] Event specific debounce algorithms** d

• time based;

*Rationale:* Advanced fault analysis

*Supporting*

**14229-1** d

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

13 of 60

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Material:* ISO 14229-1 v.2013

defects in the vehicle and helps the workshops to identify the fault and repair it.

User defined fault memories are used by OEM and Tier1 during development or for storing warranty relevant information inside. This information is not

The diagnostic in AUTOSAR shall support event specific debounce counters to improve signal quality internally. The following types of debounce mechanisms shall be supported: According to ISO 14229-1 Appendix D, the diagnostic in AUTOSAR module shall provide the ability to configure the jump behavior including jump up and jump down threshold value of the debounce counter in case of pre-passed or pre-failed event reporting. If failure detection jitters (e.g. sporadically reported pre-passed events), failure detection must not be delayed

jumpdown to avoid losing an event reporting a pre-failed status. The provision of jumping behavior of the debounce counter shall ensure the failure detection time because debouncing always starts from a defined starting point. The time based debouncing use a configurable time instead of counter threshold. The time is reloaded and running after the last monitor result/event status is

different to the previous. After the time is exceeded the event has qualified. The

All applications and system modules can report events. The diagnostic module processes all these events and is able to provide a central de-bounce behavior

Document ID 004: AUTOSAR\_SRS\_Diagnostic

or prevented. For example, a monitoring configuration does NOT use

• counter based (According to ISO 14229-1 Appendix D);

following debouncing mechanisms shall be supported:

• handling of external debouncing.

for event classification and status management.

— AUTOSAR CONFIDENTIAL —

*Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

**instances (virtual ECUs)** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

*Material:* ISO14229-1 v.2013

<span id="page-13-0"></span>**[SRS\_Diag\_04115] The optional parameter DTCSettingControlOptionRecord as**

*Rationale:* Currently, no other use case for parameter DTCSettingControlOptionRecord is

*Use Case:* Fault storage is activated and deactivated for one specific DTC or for all DTCs.

<span id="page-13-1"></span>**[SRS\_Diag\_04164] Independent event memories for multiple diagnostic server**

*Description:* The diagnostic in AUTOSAR shall provide multiple sets of independent event

<span id="page-13-2"></span>**[SRS\_Diag\_04064] Provide configurable buffer sizes for storage of the events,**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Individual assignment of fault memories to dedicated diagnostic servers.

stored in other virtual ECUs.

**status information and environmental data** d

may have unintended side-effects.

memories that can store information independently from each other.

ECUs with multiple independent diagnostic servers. Common faults of the host ECU shall be stored in each of the virtual ECU which is affected by such a fault. Common faults need to be stored in each virtual ECU to ensure that storing and clearing of fault entries has no or little side-effects with the information

This use-case assumes that the cost to store a common fault in multiple event memory entries is accepted because sharing of a single event memory entry

DTCSettingControlOptionRecord needs to be used. Therefore, the usage of

**part of UDS service ControlDTCSetting shall be limited to GroupOfDTC** d

ISO14229-1 does not specify how the parameter

the parameter shall be limited to GroupOfDTC.

known than the usage for GroupOfDTC.

*Supporting*

*Description:*

*Supporting*

*Use Case:*

*Supporting*

14 of 60

Diagnostic in AUTOSAR shall provide configurable buffer sizes to store events, status information and environmental data. Due to resource limitation, only a few of the possible event related data is stored in the ECU. The system designer shall be able to dedicate an amount of non-volatile memory to be

Storage of all event related data is not feasible due to the amount of required memory. This configurable buffer sizes allow to dedicate memory independent

For each UDS service which diagnostic in AUTOSAR delegates to a application for processing, it shall inform the application, whether a response has been

For long running service processing, which delegate the processing to separate threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

The diagnostic in AUTOSAR module shall provide the capability to configure record numbers and trigger options for the storage of DTCSnapshotRecords

used for fault memory storage.

successfully sent out or not.

*Use Case:* Flexibility for service processor implementations.

and DTCExtendedDataRecords.

**SnapshotRecords and DTCExtendedDataRecords** d

<span id="page-14-2"></span>**[SRS\_Diag\_04177] Custom diagnostic services** d

from the number of events or event related data size.

*Use Case:* In case of large systems with many events a selection of events shall take place to fulfill NVRAM / RAM constraints of smaller processors.

<span id="page-14-0"></span>**[SRS\_Diag\_04172] Inform external service processors about outcome of the final**

<span id="page-14-1"></span>**[SRS\_Diag\_04127] Configurable record numbers and trigger options for DTC-**

*Use Case:* Flexible handling of DTCSnapshotRecords and DTCExtendedDataRecords

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Description:*

*Rationale:*

*Supporting Material:*

**response** d

*Description:*

*Rationale:*

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* AP

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Description:*

*Supporting*

15 of 60

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

*Rationale:* Advanced fault analysis

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Applies to:* CP, AP

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

16 of 60

d

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Applies to:* CP

*Material:* ISO14229-1 v.2013

*Dependencies: Supporting*

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00260\)](#page-58-0)*

*Dependencies:* RS\_DEXT\_00047

*Rationale:*

*Description:* The diagnostic in AUTOSAR shall support the configuration of custom

In some cases diagnostic services beyond the set of services standardized in

Every physical layer requires specific timing parameter values therefore it is necessary to include the ability to configure the timing constraints depending on the used network. The timing parameters are set to default values when a

communication starts and shall be changeable at runtime.

<span id="page-15-1"></span>**[SRS\_Diag\_04033] Support the upload/download services for reading/writing data in an ECU in an extended and manufacturer specific diagnostic session**

The diagnostic in AUTOSAR shall support the UDS services

RequestDownload, RequestUpload, TransferData, RequestTransferExit (0x34-0x37) according to ISO 14229-1:2013. Note that in the Classic Platform these services are usually also implemented inside the bootloader which is out

Downloading configuration or application data during end of line or

development. Another use case is uploading data blocks from the ECU for

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Use Case:* The diagnostic communication can be done at different networks (e.g.

diagnostic services.

ISO 14229-1 are needed.

<span id="page-15-0"></span>**[SRS\_Diag\_04059] Configuration of timing parameters** d

CAN/LIN/FlexRay/Ethernet).

of scope of this requirement. *Rationale:* Provide means to upload and download data blocks.

evaluation or verification purposes.

<span id="page-15-2"></span>**[SRS\_Diag\_04020] Suppress responses to diagnostic tool requests** d

— AUTOSAR CONFIDENTIAL —

*Rationale:* Usability with different networks.

*Type:* Valid

*Applies to:* CP

*Material:* ISO14229-1 v.2013

**assigned diagnostic session** d

*Material:* ISO14229-1 v.2013

*Dependencies: Supporting*

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP

*Dependencies: Supporting*

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP

*Dependencies: Supporting*

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

17 of 60

**0x78** d

*Description:*

The diagnostic in AUTOSAR shall support the

*Rationale:* The tester is not interested in the positive response in certain situations. It prevents bus burst as result of a functional request.

without normal bus communication and DTC setting switched off.

<span id="page-16-0"></span>**[SRS\_Diag\_04119] Handle the execution of diagnostic services according to the**

*Use Case:* Deactivation of fault management and normal communication during ECU

<span id="page-16-1"></span>**[SRS\_Diag\_04016] Support "Busy handling" by sending a negative response**

*Description:* The diagnostic in AUTOSAR shall provide the sending of the negative response

*Rationale:* Ensure a steady and save communication link and guarantee specified timing

*Use Case:* When an application cannot provide the response in the protocol specific time

— AUTOSAR CONFIDENTIAL —

0x78 in order get more time to build up the final positive or negative response.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

14229-1:2013.

*Rationale:* No interruption of diagnostic functionality

reprogramming

conditions.

<span id="page-16-2"></span>**[SRS\_Diag\_04006] Manage session handling** d

*Material:* ISO14229-1 v.2013

suppressPosRspMsgIndicationBit and the defined behavior according to ISO

In most cases, the positive responses are not relevant for functional requests to set the vehicle in a certain state. This can be a sequence of service 0x85, 0x28 and functional 0x3E during reprogramming to keep the vehicle in a 'silent' state

If a diagnostic session transition occurs (initiated by UDS Service 0x10), the diagnostic in AUTOSAR shall only maintain active diagnostic functionality if supported in the new session and if not prohibited by security access.

*Description:*

*Use Case:*

The diagnostic in AUTOSAR shall support the transition from a default session to any other session, also back to the default session. (A diagnostic session

Some diagnostic services are not available in the default session. Therefore it is necessary to have information about the current session and no service which is connected to a non default session will be processed in the default

enables a specific set of diagnostic services and/or functionality).

Special services need a different session than the default session, e.g. Reduction of communication traffic on the network in order to get more

The diagnostic in AUTOSAR shall manage the handling of the UDS-service 0x27 (SecurityAccess) and also the Security level handling. The accessibility of the services (service identifier) in the actual security level shall be checked.

Some diagnostic services are in dependence to a security access level. Therefore it is necessary to have information about the current level and no service which is restricted by security will be processed without authorization.

The requestFileTransfer service is used by the client to initiate a file data transfer from either the client to the server or from the server to the client (download or upload). Additionally, this service has capabilities to retrieve

Document ID 004: AUTOSAR\_SRS\_Diagnostic

— AUTOSAR CONFIDENTIAL —

performance for the flash programming.

*Dependencies:* [\[SRS\\_Diag\\_04005\]](#page-17-0) SecurityAccess level handling

<span id="page-17-0"></span>**[SRS\_Diag\_04005] Manage Security Access level handling** d

*Use Case:* Not all diagnostic services are allowed in each security level.

<span id="page-17-1"></span>**[SRS\_Diag\_04135] Support UDS service \$38 (RequestFileTransfer)** d

*Description:* The diagnostic in AUTOSAR shall support UDS service 0x38

information about the file system *Use Case:* Upload of files (e.g. data files, graphics, navigation data...)

*Dependencies:* [\[SRS\\_Diag\\_04059\]](#page-15-0) Configuration of timing parameter

("RequestFileTransfer").

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Rationale:*

*Supporting*

18 of 60

*Type:* Valid

*Applies to:* CP

*Material:* ISO 14229-1 v.2013

*Dependencies: Supporting*

session.

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Supporting*

19 of 60

*Type:* Valid

<span id="page-18-0"></span>**[SRS\_Diag\_04100] Interface for logging and tracing** d

received.

control requests.

session control.

<span id="page-18-1"></span>**[SRS\_Diag\_04098] Interact with standard bootloader** d

The diagnostic in AUTOSAR shall provide an interface for DLT to transport log and trace data using a diagnostic service. Logging and tracing data are sent via this service and control requests from the logging and tracing modules are

For this purpose the ResponseOnEvent service is implemented. The diagnostic in AUTOSAR should provide an interface for DLT to send data and receive

Logging and trace needs an interface to send LogAndTrace data out of the ECU. A bus independent access to the ECU over standardized diagnostic is provided. This is available during production phase and provides a secured

Because log and trace messages are event triggered and the storage on the

• Advanced Diagnostic Tracing, optional via telematics services

Integration of a standard bootloader into the AUTOSAR architecture. • If the diagnostic in AUTOSAR is requested to change into the

response during transition to the bootloader.

— AUTOSAR CONFIDENTIAL —

*Rationale:* Bootloader concept has to be standardized within AUTOSAR.

*Use Case:* Usage of "off-the-shelf" bootloader

programming session (\$1002), it shall either send the final response and then activate the bootloader or it shall not send the final response and activate the bootloader where the activate the bootloader and the final response shall be sent by the bootloader (according HIS [FL-504]). • The diagnostic in AUTOSAR shall be able to check environmental conditions (e.g. engine speed) before activating the bootloader. • The diagnostic in AUTOSAR shall provide a configurable NRC 0x78 (RCRRP, retrigger the timeout supervision of the diagnostic client)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

ECU is limited, these messages must be sent when they occur.

*Use Case:* • Transmitting log and trace data during a diagnostic session

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid *Description:* –

*Supporting*

d

20 of 60

*Supporting*

data.

*Supporting*

<span id="page-19-0"></span>**[SRS\_Diag\_04159] Control of DTC storage** d

service 0x85. *Rationale:* Avoiding unwanted storage of DTCs.

reprogramming.

<span id="page-19-1"></span>**[SRS\_Diag\_04157] Reporting of DTCs and related data** d

*Rationale:* Report failure memory data to the requester. *Use Case:* All services reporting fault memory data.

<span id="page-19-2"></span>**[SRS\_Diag\_04156] Support DTCFunctionalUnit** d

14229-1. *Rationale:* Compliance to ISO 14229-1. *Use Case:* OEM-specific use of DTCs.

*Description:* The diagnostic in AUTOSAR shall support control of DTC storage via UDS

*Use Case:* No DTCs storage when functional communication is deactivated during ECU

*Description:* The diagnostic in AUTOSAR shall provide the reporting of DTCs and related

*Description:* The diagnostic in AUTOSAR shall support DTCFunctionalUnit according to ISO

<span id="page-19-3"></span>**[SRS\_Diag\_04077] Uses standard mechanisms provided by persistency modules**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Non volatile data storage

c*[\(RS\\_Main\\_00130,](#page-57-3) [RS\\_Main\\_00440\)](#page-58-2)*

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

21 of 60

*Supporting*

*Description:*

*Supporting*

*Supporting*

data / event information.

<span id="page-20-0"></span>**[SRS\_Diag\_04131] Consistent event management mechanisms** d

management mechanisms. *Rationale:* Ensure identical event management behavior.

<span id="page-20-1"></span>**[SRS\_Diag\_04117] Configurable behavior for DTC deletion** d

ClearAllDTCs.

<span id="page-20-2"></span>**[SRS\_Diag\_04107] Provide defensive behavior** d

*Use Case:* Fault memory could have been corrupted

*Rationale:* OEM specific behavior

*Description:* All memory locations except mirror memory shall use the same event

Usually, only ClearAllDTCs is used for the deletion of DTCs. Therefore, a configurable behavior which optionally limits the deletion of DTCs to

*Use Case:* Allow only ClearAllDTCs and therefore optimization of ClearDTC behavior.

*Description:* For safety-related applications, the diagnostic in AUTOSAR shall ensure data integrity of fault information stored in non-volatile memory. *Rationale:* Error protection of fault memory is needed for safety-related applications

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Use Case:* Triggered data storage during normal ECU operation to avoid loss of volatile

Use the optional CRC and redundancy capabilities provided by the AUTOSAR persistency modules for stored fault memory blocks. Only blocks assigned to error events of high severity can be protected. These blocks can be stored in non-volatile memory when the error event is confirmed (before shutdown of the

The diagnostic in AUTOSAR shall be able to handle valid events, update existing event memory entries or replace events in case of a full event memory.

The processing is triggered externally (e.g. by the reported event status) or

The diagnostic in AUTOSAR shall be enabled to notify other applications (or system modules) about valid freeze frame data (e.g. time stamp). If this functionality is configured for an event, it shall be executed every time a valid

Additionally this functionality provides a simple way for providing this data to other components (every time valid data is available) to avoild cyclic polling.

Providing freeze frame data (like time stamp) to applications or system

depends on internal information (e.g. value of debounce counter

<span id="page-21-1"></span>**[SRS\_Diag\_04091] Notification about valid freeze frame data to applications** d

freeze frame is stored in the event memory.

special 'Diagnostic active response handler'.

*Use Case:* The information provided by this functionality is needed by modules like a

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Supporting Material:*

*Description:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

22 of 60

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-58-1)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Material:* ISO 14229-1 v.2013

modules.

<span id="page-21-2"></span>**[SRS\_Diag\_04151] Event status handling** d

*Description:* Diagnostics shall support event status handling. *Rationale:* Support OEM specific event status handling

ECU)

<span id="page-21-0"></span>**[SRS\_Diag\_04105] Event memory management** d

*Rationale:* Support of fault storage and analysis *Use Case:* Support of fault storage and analysis

\timer,occurrence counter, ...)

*Use Case:* Evaluation of monitor results and deriving corresponding actions from them

<span id="page-22-0"></span>**[SRS\_Diag\_04071] Process events according to their defined importance like pri-**

• Healed events can be overwritten;

<span id="page-22-1"></span>**[SRS\_Diag\_04125] Event debounce counter shall be configurable** d

ControlDTCSetting is set to "disabled".

informed to restart the event detection.

informed to restart the event detection.

<span id="page-22-2"></span>**[SRS\_Diag\_04136] Configurable "confirmed" threshold** d

— AUTOSAR CONFIDENTIAL —

*Rationale:* Flexible usage of internal debouncing

events.

*Use Case:* Improved clustering and judging of events.

The events shall be sorted or assigned to a specific priority (e.g. Severity Mask

• Privileged storing in case of Event Buffer filled up with less privileged

It shall be configurable if the debounce counter shall be frozen or reset, when at

In case of switching the enable conditions to "fulfilled" the monitor needs to be

In case of switching ControlDTCSetting to "re-enabled" the monitor needs to be

Document ID 004: AUTOSAR\_SRS\_Diagnostic

least one enable condition for the event is set to "not fulfilled" or when

- ISO14229-1 v.2013,Annex D3) representing their importance like:

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

**ority and/or severity** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Rationale:* ISO14229-1 v.2013

*Material:* ISO14229-1 v.2013

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

23 of 60

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00420\)](#page-58-1)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

**FailedSinceLastClear"** d

*Type:* Valid

*Rationale:* – *Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

24 of 60

threshold.

(Driving Cycles).

(Driving Cycles).

*Rationale:* Flexible usage of local legislated requirements.

may be different between the two.

<span id="page-23-1"></span>**[SRS\_Diag\_04133] Aging for event memory entries** d

number of operating cycles.

**to support an autonomous handling of different events/faults** d

more.

*Description:* The diagnostic in AUTOSAR shall support a postbuild configurable "confirmed"

<span id="page-23-0"></span>**[SRS\_Diag\_04140] Aging for UDS status bits "confirmedDTC" and "test-**

The diagnostic in AUTOSAR shall provide the capability to age both the confirmedDTC bit and the testFailedSinceLastClear bit after a configurable number of aging cycles has been reached. The value at which each bit is aged

The diagnostic in AUTOSAR shall support aging for event memory entries to remove entries from the event memory which have not failed for a specific

*Rationale:* Remove information from fault memory that is not relevant for a repair action. *Use Case:* Network timeout fault that has been detected, but is not in active state any

<span id="page-23-2"></span>**[SRS\_Diag\_04063] Process a dedicated event identifier for each monitoring path**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Support different legislated requirements in different markets (US/EURO). For the US market the MIL and the ConfirmedDTC is activated after 2 DCY

For the EUR market the MIL and the ConfirmedDTC is activated after 3 DCY

For the internal administration the diagnostic in AUTOSAR needs a unique identification of each monitoring path. This identification shall be handled via an

*Rationale:* A monitoring path shall be uniquely identified by its unique event ID value. *Use Case:* Unique fault identification which can be used for enhanced debugging.

<span id="page-24-0"></span>**[SRS\_Diag\_04148] Provide capabilities to inform applications about diagnostic**

*Use Case:* Applications needs to be informed about a status change of a DTC to be able

<span id="page-24-1"></span>**[SRS\_Diag\_04097] Decentralized and modular diagnostic configuration in appli-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Applications can provide diagnostic information. The diagnostic in AUTOSAR module shall be able to generate ports to be connected to these applications in

Because of decentralized configuration and interface requirements each application shall provide and implement diagnostic interfaces to allow code

The diagnostic in AUTOSAR modules shall provide capabilities to inform applications about diagnostic data changes. The capabilities shall cover the provision of corresponding interfaces and configuration options for data

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

**data changes** d

*Description:*

*Supporting*

**cations** d

*Description:*

*Rationale:*

25 of 60

event ID value (Integer).

elements and associated triggers. *Rationale:* Applications requires information about data changes).

order access this diagnostic data.

generation and port connection

to react on this DTC status.

*Description:*

*Supporting*

• As of today functions and associated diagnostics are developed by several parties. Thus for each function and its monitoring application (e.g. torque management in an engine controller)the diagnostic capabilities are defined separately and will not necessarily be

• System integration and combination of diagnostics for accessibility through diagnostic in AUTOSAR requires that the individual functions and diagnostic features are connected to be compiled as a complete diagnostic system (which is in case of OBD2 certification relevant).

0. develop decentralized modular software and its diagnostics without

0. link diagnostic data from applications to the diagnostic in AUTOSAR.

The diagnostic in AUTOSAR shall provide the diagnostic status information according to the DTCStatusMask, ISO 14229-1 v.2013 (refer to DTC status

AUTOSAR Diagnostics shall provide an interface to monitoring application for reporting and processing monitor results. The reported result shall uniquely be

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Test results reported by monitoring applications are handled diagnostic in AUTOSAR internally. The interaction between diagnostic in AUTOSAR and the

permanent interaction with other application developers. 0. Combine modules and extract module-specific diagnostic data.

<span id="page-25-0"></span>**[SRS\_Diag\_04067] Provide the diagnostic status information according to ISO**

*Use Case:*

*Applies to:* CP *Dependencies:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Type:* Valid

*Applies to:* CP, AP

*Material:* ISO 14229-1 v.2013

c*[\(RS\\_Main\\_00420,](#page-58-1) [RS\\_Main\\_00260\)](#page-58-0)*

*Rationale:* Advanced fault analysis

*Material:* ISO 14229-1 v.2013

c*[\(RS\\_Main\\_00420,](#page-58-1) [RS\\_Main\\_00260\)](#page-58-0)*

mask), Annex D5

*Use Case:* Improved fault and event tracking and analysis

identified by an EventID.

<span id="page-25-1"></span>**[SRS\_Diag\_04179] Provide interfaces for monitoring application.** d

application is realized using a dedicated interface.

— AUTOSAR CONFIDENTIAL —

*Supporting*

**14229-1** d

*Description:*

*Supporting*

*Description:*

*Rationale:*

26 of 60

Use-case example:

Use-case summary:

coordinated during development.

*Use Case:* Monitoring applications report test results as soon as valid results are available

*Description:* The diagnostic in AUTOSAR shall provide a configurable set of system cycles that may qualify the event in an additional manner.

<span id="page-26-1"></span>**[SRS\_Diag\_04201] Support a configuration to assign specific events to a cus-**

*Rationale:* Events are used diagnostic in AUTOSAR internally only. An external scan tool

*Use Case:* Internal monitor results (e.g. driver can be experienced) are observable via a

<span id="page-26-2"></span>**[SRS\_Diag\_04180] Process all UDS Services related to diagnostic fault memory**

for MirrorMemory shall be excluded (0x19 10 and 0x19 11).

— AUTOSAR CONFIDENTIAL —

requests a DTC number which was assigned to one or multiple events/monitors.

Service implementation of all UDS services, which are related to fault memory (ClearDiagnosticInformation and ReadDTCInformation from 'Stored Data Transmission functional unit'), shall be implemented internally within diagnostic in AUTOSAR without delegating the processing/part of the processing to external modules. The MirrorMemory is not supported, wherefore the services

Since diagnostic in AUTOSAR is also responsible fault memory management, all fault memory related UDS services (0x85, 0x14, 0x19) have to be processed

Document ID 004: AUTOSAR\_SRS\_Diagnostic

<span id="page-26-0"></span>**[SRS\_Diag\_04178] Support operation cycles according to ISO 14229-1** d

*Use Case:* Starting of an operation cycle triggers many types of system reactions.

*Description:* Assignment of events to customer specific or standardized DTCs.

scan tool enabling external fault analysis.

*Rationale:* Operation cycles are essential for event status management.

*Material:* ISO 14229-1 v.2013 and ISO 15031-5

by using the provided interface.

*Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Supporting*

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

**tomer specific DTC** d

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

**of ISO 14229-1 internally** d

internally.

*Use Case:* General diagnostic protocol processing.

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Description:*

*Rationale:*

27 of 60

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Supporting*

**states** d

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP, AP

c*[\(RS\\_Main\\_00060\)](#page-57-4)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-57-4)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-57-4)*

*Type:* Valid

**cycle** d

28 of 60

*Dependencies:* SRS\_Diag\_04178

notification.

*Material:* ISO 14229-1

<span id="page-27-0"></span>**[SRS\_Diag\_04182] Provide an application interface to change operation cycles**

*Description:* Operation cycles handled by the diagnostic in AUTOSAR can be started,

*Use Case:* Monitoring application starts an operation cycle. This triggers some status

<span id="page-27-1"></span>**[SRS\_Diag\_04183] Notify interested parties about event status changes** d

*Use Case:* The application gets informed about relevant event status change.

<span id="page-27-2"></span>**[SRS\_Diag\_04185] Notify applications about the clearing of an event** d

status information and event related data. *Rationale:* Monitor reinitialization can be triggered by the clear notification.

*Description:* Interested monitoring application shall be notified about the clearing of event

*Use Case:* After the event status is cleared diagnostic in AUTOSAR informs the relevant monitoring application which can be reinitialized.

<span id="page-27-3"></span>**[SRS\_Diag\_04186] Notify applications about the start or restart of an operation**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Description:* Event status change report shall be available for application subscribing for the

*Rationale:* Event specific status information is handled diagnostic in AUTOSAR internally,

the change of the status might be relevant for monitoring or other applications.

*Rationale:* Operation cycle state transitions are trigger conditions for event status

stopped or restarted by application.

changes for the relevant events.

management according to ISO 14229-1.

*Description:* Interested monitoring application shall be informed about the start or restart of

*Rationale:* Monitor reinitialization can be triggered by the start of an operation cycle.

*Use Case:* A monitor application gets initialized after diagnostic in AUTOSAR informs it

<span id="page-28-0"></span>**[SRS\_Diag\_04204] Provide the current status of each warning indicator.** d

from the assigned events according to ISO 14229-1. The

*Use Case:* Indications of certain malfunctions to the driver (e.g. Malfunction Indicator

<span id="page-28-1"></span>**[SRS\_Diag\_04202] Report DTCs getting active to the error logging module/sys-**

*Description:* Diagnostics in AUTOSAR shall report DTCs to the error logging module/system

diagnostic in AUTOSAR forwards it to the logging system The logging system inserts the action to the log list

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

The application sets an event status

<span id="page-28-2"></span>**[SRS\_Diag\_04205] Support of SnapshotRecords** d

To have an overview of all log, trace error messages and to set all of them in

the correct context with the error events reported to the diagnostic in AUTOSAR, it is important to have all this messages and events in one list (context). This makes an analysis of the reported errors more efficient and gives a correct picture of the ongoing sequences, which report an error.

The diagnostic in AUTOSAR shall derive the current warning indicator status

The warning indicator status is used to activate or deactivate indicators like lamps, text message or a beep. The state is calculated in diagnostic in

AUTOSAR wherefore the information needs to be distribution to the application.

warningIndicatorRequested bit shall be set according to ISO 14229-1.

about the start of a relevant operation cycle.

operation cycles.

Lamp (MIL)).

c*[\(RS\\_Main\\_00060,](#page-57-4) [RS\\_Main\\_00420\)](#page-58-1)*

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-57-4)*

*Description:*

*Rationale:*

**tem** d

*Rationale:*

*Use Case:*

29 of 60

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

The diagnostic in AUTOSAR shall support SnapshotRecords according to ISO

The diagnostic in AUTOSAR shall support ExtendedDataRecords according to

Each DTC can optionally have one or more ExtendedDataRecords. The record numbers shall be configurable. Only a atomic update of the whole record shall be supported. The storage trigger shall be configurable per Extended data number. The configurable trigger is based on the following DTC status bit

transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

<span id="page-29-1"></span>**[SRS\_Diag\_04189] Support a fine grained configuration for SnapshotRecords**

— AUTOSAR CONFIDENTIAL —

The diagnostic in AUTOSAR shall be able to handle fine grained layout configurations for event related data. Data elements might be collected from different applications and merged to different DIDs or ExtendedDataRecords.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

FaultDetectionCounterThreshold\_Reached.

Each DTC can optionally have one or more SnapshotDataRecords. The supported record numbers shall be configurable. Only a atomic update of the whole record shall be supported. The storage trigger shall be configurable per snapshot record number. The configurable trigger is based on the following DTC status bit transitions: TestFailed\_Set; Confirmed\_Set; Pending\_Set

The environmental data shall be captured from external applications.

FaultDetectionCounterThreshold\_Reached.

*Use Case:* Improved clustering and judging of events/faults.

<span id="page-29-0"></span>**[SRS\_Diag\_04206] Support of ExtendedDataRecords** d

*Use Case:* Improved clustering and judging of events/faults.

ISO 14229-1.

*Rationale:* Advanced fault analysis.

*Dependencies:* [\[SRS\\_Diag\\_04189\]](#page-29-1)

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

*Rationale:* Advanced fault analysis.

*Material:* ISO 14229-1

**and ExtendedDataRecords** d

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

30 of 60

14229-1.

*Rationale:* Advanced fault analysis.

*Dependencies:* [\[SRS\\_Diag\\_04189\]](#page-29-1)

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

*Material:* ISO 14229-1

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP

*Use Case:* diagnostic in AUTOSAR collects SnapshotRecord data from different

internal data element shall be reported.

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

**tendedDataRecords** d

*Type:* Valid

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Description:*

31 of 60

*Description:*

*Dependencies:* SRS\_Diag\_04205

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

Counter.

processed.

of specific ECU conditions.

*Description:*

d

d

application and merges diagnostic information into one DID.

<span id="page-30-0"></span>**[SRS\_Diag\_04190] Usage of internal data elements in SnapshotRecords and Ex-**

*Rationale:* Some data objects that are internally generated by the diagnostic in AUTOSAR can be retrieved by UDS service 0x19 ReadDTCInformation.

*Use Case:* Reading Operation Cycle Counter, Fault Detection Counter and Occurrence

<span id="page-30-1"></span>**[SRS\_Diag\_04192] Provide the ability to handle event specific enable conditions**

*Rationale:* Support mechanisms to avoid large amounts of event memory entries in case

*Use Case:* In certain vehicle conditions, such as engine cranking, it shall be avoided to

evaluate the result of a monitoring application for a certain time.

<span id="page-30-2"></span>**[SRS\_Diag\_04219] Provide the ability to handle event specific storage conditions**

*Rationale:* Support mechanisms to avoid event memory entries in situations where the

— AUTOSAR CONFIDENTIAL —

event related data is of no interest.

The diagnostic in AUTOSAR shall support enable conditions per event. If an event specific enable condition is not fulfilled, the reported event status is not

The diagnostic in AUTOSAR shall support storage conditions per event. If an event specific storage condition is not fulfilled, no event related data is captured and UDS status bits 2 (PendingDTC) and 3 (ConfirmedDTC) is not processed.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

It shall be possible to assign the diagnostic in AUTOSAR internal data elements like Operation Cycle Counter, Fault Detection Counter (FDC) and Occurrence Counter to Snapshot- and ExtendedDataRecords. While reading the Snapshotor ExtendedDataRecord the current value of the diagnostic in AUTOSAR

For certain events only safety related information (e.g. via Fim) are derived but the further processing can be skipped as another root cause is active and only

The service ClearDTC provided by the diagnostic in AUTOSAR supports the functionality of clearing the DTCs of a specified memory origin. This service shall be available not only inside the diagnostic in AUTOSAR, but also for the

The UDS job 0x14 ClearDiagnosticInformation supports only the clearing of primary memory. Clearing of user defined memory origins is usually handled by

user defined memory using the ClearDTC service in diagnostic in AUTOSAR.

the application, that is why the ClearDTC service shall be provided.

*Use Case:* A routine control UDS job activates application, which clears the DTCs of a

<span id="page-31-1"></span>**[SRS\_Diag\_04195] Chronological reporting order of the DTCs located in the con-**

*Use Case:* When processing 0x19 UDS job, DTCs are returned in the chronological order.

<span id="page-31-2"></span>**[SRS\_Diag\_04211] Persistent storage of DTC status and environmental data** d

*Description:* The diagnostic in AUTOSAR shall support the non-volatile storage for event

environmental data shall be stored non-volatile.

*Use Case:* Status information is stored non-volatile over power cycles.

*Rationale:* According to the ISO 14229-1 UDS specification a set of status information and

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

status and environmental data parameters required by ISO 14229-1.

occurrences (e.g. represented by a time stamp or odometer value).

*Description:* The diagnostic in AUTOSAR shall be able to handle the order of event

event related data for that root cause is stored.

<span id="page-31-0"></span>**[SRS\_Diag\_04194] ClearDTC shall be accessible for applications** d

*Use Case:*

*Description:*

*Rationale:*

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00060\)](#page-57-4)*

*Rationale:* Advanced fault analysis.

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

*Material:* ISO 14229-1 Appendix D

application.

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

**figured event memory** d

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Supporting*

32 of 60

<span id="page-31-3"></span>c*[\(RS\\_Main\\_00011\)](#page-57-2)*

**[SRS\_Diag\_04196] UDS Service handling for all diagnostic services defined in**

*Description:* The diagnostic in AUTOSAR shall implement the protocol handling for all UDS

<span id="page-32-0"></span>**[SRS\_Diag\_04203] Common checks on all supported UDS Services Requests** d

The following checks shall be implemented by diagnostic in AUTOSAR on all

The diagnostic in AUTOSAR shall be UDS compliant and shall do general checks, which can be done on UDS protocol level centrally, independently whether the service is processed internally or externally by a applications as

The clearance of user defined fault memory shall be possible according to the

"02\_ISO\_14229-1\_Comments-Summary\_2016-09-13.docx" via diagnostic

OEM and TIER1 using the user defined fault memory need to clear the user defined memory. A standardized way make OEM or TIER1 specific solutions

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* The diagnostic in AUTOSAR shall be the central service handler for UDS

services defined in ISO 14229-2.

*Use Case:* Interaction with UDS compliant tester on Ethernet.

supported UDS services: SID and sub-function format - Diagnostic session level - Diagnostic security level

- Message length

service processor.

*Use Case:* General diagnostic protocol processing.

<span id="page-32-1"></span>**[SRS\_Diag\_04197] Clearing the user defined fault memory** d

*Rationale:* Provide a standardized way to clear user defined fault memory.

obsolete, which were incompatible to each.

— AUTOSAR CONFIDENTIAL —

ISO 14229 draft document:

requests.

diagnostics.

**ISO 14229-2** d

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Use Case:*

33 of 60

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229

*Supporting*

*Description:*

*Supporting*

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Material:* ISO 14229

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* –

*Type:* Valid

*Description:*

*Rationale:*

34 of 60

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

changes.

*Material:* ISO 14229-1

**management of ISO 14229 internally** d

*Use Case:* General diagnostic protocol processing.

**runtime to decide if a UDS request shall be processed or not** d

<span id="page-33-0"></span>**[SRS\_Diag\_04198] Process all UDS Services related to session and security**

*Rationale:* Session and security management is an integral part of general UDS service handling and has therefore to be implemented internally.

<span id="page-33-1"></span>**[SRS\_Diag\_04199] Provide a configurable UDS service execution mechanism at**

whether a received UDS service request shall be processed or rejected.

In case the currently active UDS session or security level change on a tester

implementations. But there exists functionality that needs to react on session

Document ID 004: AUTOSAR\_SRS\_Diagnostic

conversation, the diagnostic in AUTOSAR shall provide a notification mechanism for the application, to inform the applications about the new

*Description:* The diagnostic in AUTOSAR shall support to query configured application,

*Rationale:* Infrastructural/OEM specific supervisor components decide about service

<span id="page-33-2"></span>**[SRS\_Diag\_04208] Inform the application about diagnostic session and diagnos-**

session or security level and the affected tester connection.

— AUTOSAR CONFIDENTIAL —

Session changes happen asynchronously to service processor

execution on a basis of ECU/vehicle state.

*Use Case:* Control of service access centrally done in one application.

**tic security level changes on each tester connection.** d

Service implementation of all UDS services, which are related to session and security management (DiagnosticSessionControl, SecurityAccess and TesterPresent from 'Diagnostic and Communication Management functional unit'), shall be implemented internally within diagnostic in AUTOSAR without delegating the processing/part of the processing to external modules. This does NOT exclude, that diagnostic in AUTOSAR does callout to external application for instance to get/check certain security keys. But the state machine/protocol is handled internally by diagnostic in AUTOSAR.

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

<span id="page-34-2"></span>**4.2.1 Functional Requirements**

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Material:* ISO 14229-1 v.2013

*Use Case:*

*Supporting*

d

35 of 60

*Supporting*

d

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

*Use Case:* Flexibility for service processor implementations.

InputOutputControlByIDentifier.

ECU is needed.

ISO 14229-1.

memory.

*Rationale:* Allow to simulate input values and to control output values.

<span id="page-34-1"></span>**4.2 Diagnostic requirements for the Classic Platform**

workshops or to repair the vehicle.

<span id="page-34-0"></span>**[SRS\_Diag\_04218] Support of UDS service 0x2F InputOutputControlByIDentifier.**

*Description:* The Diagnostic Management shall support the ISO 14229-1 service 0x2F

*Use Case:* In workshop or production checks with the input and output channels of the

<span id="page-34-3"></span>**[SRS\_Diag\_04213] Support the mirror fault memory defined by ISO 14229-1** d

*Description:* The diagnostic in AUTOSAR shall support the mirror fault memory defined by

<span id="page-34-4"></span>**[SRS\_Diag\_04112] The DEM module shall support DTCs according to SAE J1939**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Mirror fault memory is used by OEM and Tier1 during development or for storing warranty relevant information inside. DTCs in the mirror memory are triggered along with a DTC in the primary fault memory, but it has different event related data stored and it is not cleared by clearing the primary fault memory. The information stored in the mirror memory is not relevant for

*Rationale:* Extended storage of fault information independent from the primary fault

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Supporting*

36 of 60

*Supporting*

*Description:*

*Supporting*

*Description:*

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HD-OBD

*Dependencies:* DEM, J1939DCM

*Rationale:* Support of WWH-OBD

*Material:* Support of WWH-OBD

capabilities:

ECU)

bus communication). *Rationale:* UseCase-specific module configuration. *Use Case:* Optimization of RAM/ROM consumption.

Secondary ECU)

*Description:* The DEM module shall support DTCs according to SAE J1939-73.

<span id="page-35-0"></span>**[SRS\_Diag\_04139] Support subfunction 0x42 of UDS service 0x19** d

<span id="page-35-1"></span>**[SRS\_Diag\_04129] Provide OBD-specific configuration capabilities** d

mask and severity mask record.

*Use Case:* Improved fault and event tracking and analysis

The diagnostic in AUTOSAR shall support subfunction 0x42 of UDS service 0x19 to retrieve WWH-OBD-specific DTCs matching the requested DTC status

The diagnostic in AUTOSAR shall provide the following configuration

• OBD- ECU kind 1: ECU acts as OBD Master ECU (Master or Primary

• OBD- ECU kind 2: ECU acts as OBD Slave ECU (Dependent /

The diagnostic in AUTOSAR shall both provide corresponding configuration parameters to switch on/switch off module-specific OBD functionality.

Depending on the configured use case, the associated application interfaces shall be provided to connect different OBD-ECU kinds on application level (via

Document ID 004: AUTOSAR\_SRS\_Diagnostic

• OBD- ECU kind 3: ECU acts as non-OBD ECU

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Rationale:*

*Supporting*

*Description:*

*Supporting*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

**as Basic SW Module** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Description:*

*Supporting*

37 of 60

*Rationale:* Supporting OBD use cases. *Use Case:* Dynamical threshold modification.

<span id="page-36-2"></span>**4.2.2 Fault Memory Management**

*Rationale:* SW Architecture

<span id="page-36-0"></span>**[SRS\_Diag\_04163] Parallel OBD and UDS processing** d

*Description:* Diagnostics shall support the parallel processing of OBD and UDS protocols.

*Use Case:* Parallel reception of diagnostic requests from multiple testers.

<span id="page-36-1"></span>**[SRS\_Diag\_04161] Provide support for the ASMIP algorithm** d

Regulation 13 CCR section 1968.2.

scope for Mode Management.

OBD-SCAN-Tool

Vehicles can be equipped with On-board testers which send diagnostic requests at any arbitrary point in time. Legislative OBD requests need to be processed independently from a UDS requests from On-board testers.

The diagnostic in AUTOSARs shall consider the ASMIP algorithm (Alternative Statistical MIL Illumination Protocol) according to the Californian Code of

<span id="page-36-3"></span>**[SRS\_Diag\_04002] The Diagnostic event (fault) management shall be established**

*Use Case:* Improved fault and event tracking and analysis for Service, assembly line,

— AUTOSAR CONFIDENTIAL —

The Diagnostic event (error) management shall be a Basic SW Module

described in the Diagnostic WP. Diagnostic event (error) management is out of

Document ID 004: AUTOSAR\_SRS\_Diagnostic

<span id="page-37-0"></span>**[SRS\_Diag\_04057] Classification of events for series production, OBD and ex-**

stored in the primary event memory.

(are not provided by the diagnostic in AUTOSAR).

*Use Case:* Distinction between service station relevant and after sales relevant events.

<span id="page-37-1"></span>**[SRS\_Diag\_04124] Store the current debounce counter value nonvolatile to over**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

While the typical DTC operation cycle for a DTC is to start at power up and end at power down, there are different situations, when a particular DTC must define its operation cycle to span multiple ECU power up/down cycles. In this case, the FDC would need to be stored in NVM as it may never make it to 127

*Description:* The diagnostic in AUTOSAR shall be able to store the current debounce counter value non-volatile to over a power-down cycle.

*Rationale:* Support of DTC de-bouncing within several power cycles.

during a single power up.

<span id="page-37-2"></span>**[SRS\_Diag\_04118] Optionally support event displacement** d

following types of events:

The diagnostic in AUTOSAR shall support a classification of events for the

sale department are stored in the secondary error memory. Errors that occur during the development process shall be reported to the debugging modules. Therefore, debugging module APIs shall be used which

• Events that are defined for error analysis in the service station shall be

• Events that are defined for detailed error analysis by experts in the after

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

**a powerdown cycle** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

*Rationale:* After sales analysis

**pert usage** d

*Description:*

*Supporting*

*Use Case:*

*Supporting*

38 of 60

The diagnostic in AUTOSAR shall optionally support event displacement. The

following sequence of different displacement criteria shall be possible:

The diagnostic in AUTOSAR shall support harmonized Driving-/WarmUp

The calculation of Driving-/WarmUp cycles is based on legal requirements.

harmonized Driving-/WarmUp cycle in the centralized OBD Master ECU.

For each Event Memory it shall be indicated if the related event memory (e.g. primary, secondary, mirror) is full and the next event occurs to be stored in this

• Triggering further internal behavior (e.g displacement strategies) • Linking this information to a dedicated Extended Data Record

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* The information that an event memory overflow occurred is very important for

— AUTOSAR CONFIDENTIAL —

• Vendor specific UDS-Service

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Use Case:*

39 of 60

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

cycles.

*Use Case:* Qualification of OBD-relevant DTCs

<span id="page-38-1"></span>**[SRS\_Diag\_04093] Memory overflow indication** d

event memory.

fault analysis.

0. Priority;

0. Occurrence.

*Rationale:* Limited hardware (memory resources) in ECU.

<span id="page-38-0"></span>**[SRS\_Diag\_04123] Harmonized Driving//WarmUp cycles** d

0. Active/passive status (optional);

*Use Case:* Error memory is full and Valid event is reported to diagnostic in AUTOSAR.

*Rationale:* OBD certification requires vehicle consistent calculations based on a

<span id="page-39-0"></span>**[SRS\_Diag\_04109] Provide an interface to retrieve the number of event memory**

*Rationale:* The interface is required from application, to check if event memory entries

Interface shall be provided.

<span id="page-39-1"></span>**[SRS\_Diag\_04126] Configurable suppression of events** d

visible and usable in ECU.

<span id="page-39-2"></span>**[SRS\_Diag\_04110] SAE J1939 lamp status** d

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

and Protect Lamp.

exist that influence the ECU behavior.

know how many event memory entries exist.

configuration can not be activated via API call.

*Rationale:* Use case-specific configuration of fault memory, only required events are

The diagnostic in AUTOSAR shall provide an interface to retrieve the number of

event memory entries currently stored in Primary, Secondary and Mirror Memory to the application. Additionally, the corresponding Client Server

There is an application message where a status bit must be set as soon as events are stored in the event memory. Therefore, the application needs to

The diagnostic in AUTOSAR shall provide a postbuild/loadable boolean configuration option per event. If this configuration is set to true the event

behaves the same as if it is suppressed by API call. An event suppressed by

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

Document ID 004: AUTOSAR\_SRS\_Diagnostic

— AUTOSAR CONFIDENTIAL —

*Supporting*

**entries** d

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

*Description:*

40 of 60

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00420\)](#page-58-1)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Use Case:* Variant coding

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

*Rationale:* Support of SAE J1939-73 *Use Case:* Diagnostics in HDV, HDOBD

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

<span id="page-40-0"></span>**[SRS\_Diag\_04111] SAE J1939 Expanded-FreezeFrame** d

<span id="page-40-1"></span>**[SRS\_Diag\_04113] Support a set of SAE J1939 DM-messages** d

**Name Description**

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

*Applies to:* CP

41 of 60

DM02 Previously Active Diagnostic Trouble Codes

DM11 Diagnostic Data Clear/Reset for Active DTCs

DM23 Previously Active Emission Related Faults

— AUTOSAR CONFIDENTIAL —

DM03 Diagnostic Data Clear/Reset for Previously Active DTCs

DM20 Monitor Performance Ratio SAE J1939-73 Revised SEP2006

DM29 Regulated DTC Counts (Pending, Permanent, MIL-On, PMIL-On)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

and Protect Lamp.

The composite and DTC-specific lamp status of the following lamps shall be supported: Malfunction Indicator Lamp, Red Stop Lamp, Amber Warning Lamp

*Supporting*

*Description:*

*Supporting*

*Description:*

*Dependencies:* –

*Material:* –

*Type:* Valid

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Supporting*

42 of 60

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

*Rationale:* Improvement of failure analysis.

<span id="page-41-0"></span>**[SRS\_Diag\_04137] Definition of replacement failure** d

represent the actual failure reason.

Upon filtering the storage of failure reports by central conditions (Storage Condition), it shall be possible to define and store a replacement failure info which then can be stored to the event memory. This replacement failure will

<span id="page-41-1"></span>**[SRS\_Diag\_04155] Notify applications and BSW modules about updates of event**

*Description:* The diagnostic in AUTOSAR shall notify other applications / BSW modules about updates of the event-related data in the event memory.

the change of event related data need to get notified.

*Use Case:* Allow OEM specific reaction on updates of the event related data.

<span id="page-41-2"></span>**[SRS\_Diag\_04160] ResponseOnEvent according to ISO 14229-1** d

*Rationale:* Needed for failure analysis and fault memory tracking. *Use Case:* Inform diagnostic tooling about certain runtime conditions.

*Description:* Diagnostics shall support ResponseOnEvent according to ISO 14229-1.

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

Changes to the event related data are done internally while evaluating event information passed from the monitoring application. Third parties interested in

*Supporting*

*Description:*

*Supporting*

**related data** d

*Rationale:*

*Supporting*

<span id="page-42-0"></span>**[SRS\_Diag\_04215] Support of UDS service ReadDataByPeriodicIdentifier (0x2A)**

The diagnostic in AUTOSAR shall support UDS service

instead of frequent polling by re-requesting the same data via

<span id="page-42-1"></span>**[SRS\_Diag\_04217] Adding the Lamp status pertinent to a specific Fault Event/DTC available as DemInternalDataClass shall be codified in the same format of**

<span id="page-42-2"></span>**[SRS\_Diag\_04165] Triggering of multiple events upon a master event is reported**

*Description:* The diagnostic in AUTOSAR shall provide the capability to trigger multiple

*Rationale:* From one unique fault source, multiple events shall be derived and each

derived event can trigger an own DTC and event memory entry.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

— AUTOSAR CONFIDENTIAL —

according to ISO 14229-1.

measurements (e.g. 2ms).

same moment.

*Use Case:* Provide lamp status per DTC to diagnostic testers.

events upon an event is reported.

*Rationale:* After sales analysis.

*Use Case:* Monitor measurement values over time by diagnostics.

ReadDataByPeriodicIdentifier (0x2A) with all supported sub-functions

Periodic transmission of measurements/data by the diagnostic server (ECU),

ReadDataByIdentifier. Further it is possible to reach higher update rates of

when a Fault Event memory entry is coming, the related FreezeFrame includes the pertinent DTC lamp status with the SPN number for each kind of lamp. In fact, the format of this data shall also be compliant to the content of the DM31 with the same codification/format and SPNs identification. In other word this solution would ensure that the user is able to retrieve the pertinent lamp status as it becomes a memory entry even if the DM31 request is not done in the

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Description:*

*Rationale:*

*Supporting*

**DM31** d

*Description:*

*Supporting*

d

43 of 60

d

Storing DTCs from one unique source into different event memories without changing and recompiling the reporting software. A given software can report event status information and depending on configuration multiple DTCs and

Control (enable/disable) of functionalities of SW components based on the

The diagnostic in AUTOSAR shall provide parallel access to the fault memory to various clients. Each client shall be able to access the fault memory independent from other clients. Conflicts occurring during parallel access to

event related data in different fault memories can be stored.

<span id="page-43-0"></span>**[SRS\_Diag\_04031] Notify the Function Inhibition Manager (FIM) upon changes of the event status in order to process them according to the SW components**

following inhibit condition:

*Rationale:* Event status information for function inhibition

*Use Case:* Usage of event status information for function inhibition

shared resources shall be resolved.

• Support of OBD and UDS in parallel

• Software interacting with secondary ECUs in OBD • Software components accessing event memory data

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* OEMs require parallel access to diagnostics.

- faults

<span id="page-43-1"></span>**4.2.2.1 DTC and event-related data**

<span id="page-43-2"></span>**[SRS\_Diag\_04162] Parallel fault memory access** d

*Use Case:*

*Supporting*

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

**dependencies** d

*Description:*

*Supporting*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Description:*

*Use Case:*

*Supporting*

44 of 60

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

45 of 60

*Applies to:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

**(physical) channels** d

<span id="page-44-0"></span>**4.2.3 Diagnostic Communication**

**volved in diagnostic functionality** d

an external diagnostic tool). *Rationale:* Only one diagnostic service instance in an ECU.

> • development • manufacturing • service (garage) • OBD scan tools

*Material:* ISO14229-1 v.2013, ISO 15031-5, ISO 15765-3

with low priority.

Communication with an internal tester.

<span id="page-44-2"></span>**[SRS\_Diag\_04021] Handling of different diagnostic sessions in parallel** d

*Rationale:* To prioritize handling of different diagnostic protocols e.g. OBD and normal

*Use Case:* An internal vehicle diagnostic tester communication is interrupted by OBD

<span id="page-44-3"></span>**[SRS\_Diag\_04032] Different diagnostic addresses shall be supported by multiple**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

diagnostic communication as UDS.

diagnostic access request.

<span id="page-44-1"></span>**[SRS\_Diag\_04007] Provide a diagnostic service handling for the applications in-**

Communication with an external diagnostic tools in :

The diagnostic in AUTOSAR shall provide the diagnostic service handling, according to ISO14229-1 v.2013, ISO 15031-5 and ISO 15765-3 for the communication between an AUTOSAR conform ECU and an internal tester or

Handle an established diagnostic communication and a parallel diagnostic access request in parallel. This is necessary to open a diagnostic access with high priority and the controlled shutdown of the established diagnostic access

Modern ECUs contain more than one functionality (e.g. board computer, instrument cluster). Each functionality shall be addressable by a diagnostic tool with a different diagnostic address. This does not imply that those multiple

requests are allowed in parallel.

*Rationale:* High flexibility and granularity for addressing of applications

only wants to address this functionality.

*Dependencies:* [\[SRS\\_Diag\\_04021\]](#page-44-2) Switch diagnostic communication access

<span id="page-45-0"></span>**[SRS\_Diag\_04058] Ability to access different event memories** d

*Description:* The diagnostic in AUTOSAR shall support diagnostic services to read or

remove event entries from the configured event memory seperatly.

<span id="page-45-1"></span>**[SRS\_Diag\_04024] Access and handle specific data elements and data element**

*Use Case:* Transfer environmental / FreezeFrame data of the diagnostic in AUTOSAR.

— AUTOSAR CONFIDENTIAL —

<span id="page-45-2"></span>**[SRS\_Diag\_04015] Timing handling according to ISO15765-3** d

The development departments of the OEMs and Suppliers need as much as possible deeper fault/event analysis although the mechanics may have deleted the faults or may not need to know if there are more detailed root causes for an

The diagnostic in AUTOSAR shall provide interfaces for applications to access diagnostic data and to process diagnostic services. The size of a diagnostic data element is derived by the interface or provided as an attribute of the API

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Use Case:* At the service (garage) a fault symptom is based on functionality. The service

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Rationale:* Advanced fault analysis

event or fault.

**groups if requested by an external scan tool** d

call itself. *Rationale:* Optimized usage of resources

*Description:*

*Supporting*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

46 of 60

In ISO15765-3 timing handling for physical and functional communication and error reaction is described. The diagnostic in AUTOSAR shall work according

Timing parameters shall be configurable (see dependencies). *Rationale:* Ensure a steady and save communication link and guarantee specified timing

<span id="page-46-0"></span>**[SRS\_Diag\_04019] Provide confirmation after transmit diagnostic responses to**

*Description:* Diagnostic in AUTOSAR shall notify applications about successful or failed

*Use Case:* E.g.reset function. The ECU shall only be reset if the positive response was

<span id="page-46-1"></span>**[SRS\_Diag\_04120] Support a predefined AddressAndLengthFormatIdentifier** d

The diagnostic in AUTOSAR shall support a predefined AddressAndLengthFormatIdentifier for UDS service \$23

*Rationale:* AddressAndLengthFormatIdentifier is defined once and afterwards used in

— AUTOSAR CONFIDENTIAL —

(DynamicallyDefineDataIdentifier with subservice DefineByMemoryAddress),

Document ID 004: AUTOSAR\_SRS\_Diagnostic

UDS service 0x3D (WriteMemoryByAddress), UDS service 0x34 (RequestDownload) and UDS service 0x35 (RequestUpload).

(ReadMemoryByAddress), UDS service 0x2C

corresponding UDS services.

*Use Case:* Static configuration of AddressAndLengthFormatIdentifier

Provide application a mean to get notified on transmission results. Some operations shall only be started after the transmission. Without this notification an application will have no knowledge when to start an operation depending on a previous transmission. Service response confirmation is defined by ISO

*Use Case:* Optimizing of timing for high performance during reprogramming.

*Dependencies:* [\[SRS\\_Diag\\_04059\]](#page-15-0) Configuration of timing parameter

transmission of diagnostic responses.

*Type:* Valid

*Applies to:* CP

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

**the application** d

*Rationale:*

*Type:* Valid

*Applies to:* CP,AP

*Material:* ISO14229-1 v.2013

*Dependencies: Supporting*

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Description:*

47 of 60

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* ISO15765-3

this specification.

14229-1 v.2013.

sent on the bus.

conditions.

*Description:*

*Supporting*

*Supporting*

*Material:* ISO14229-1 v.2013

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00260\)](#page-58-0)*

**tifier according to ISO 14229-1** d

*Material:* ISO14229-1 v.2013

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Use Case:* – *Applies to:* CP *Dependencies:* –

*Type:* Valid

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

behavior.

parameters.

*Rationale:* Functional requirement

*Dependencies:*

*Supporting*

*Description:*

*Use Case:*

48 of 60

*Supporting*

<span id="page-47-0"></span>**[SRS\_Diag\_04121] Provide the handling of service DynamicallyDefineDataIden-**

*Description:* Diagnostics shall support generic connections. Addressed information is then

extended or normal and mixed 11 bit addressing formats.

Generic connections are supported for CAN diagnostics using normal fixed or mixed 29 bit addressing formats according to ISO15765-2. Depending on the actual layout of the CAN IDs, generic connections could also be used for

Applications need to know about the actual session and security state, because it is not predictable if the information's lead to a different functional diagnostic

With the diagnostic session which the garage is using, it is allowed to switch

— AUTOSAR CONFIDENTIAL —

With an enhanced diagnostic session which could be used in development and a corresponding security level, it is allowed to change the data within the set of

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Channel and connection configuration optimization through the layers. *Use Case:* Limit the request execution due to vehicle- or ECU states/-conditions.

<span id="page-47-2"></span>**[SRS\_Diag\_04011] Provide diagnostic state information to applications** d

between different sets of parameters.

DynamicallyDefineDataIdentifier according to ISO 14229-1 v.2013.

*Description:* The diagnostic in AUTOSAR shall provide the handling of service

*Rationale:* Standardized ISO 14229-1 v.2013 behavior

<span id="page-47-1"></span>**[SRS\_Diag\_04153] Support generic connections** d

using MetaData.

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

**diagnostic data** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Supporting*

d

49 of 60

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00260\)](#page-58-0)*

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00260\)](#page-58-0)*

<span id="page-48-3"></span>**4.2.5 Defaut Error Tracer (DET)**

<span id="page-48-2"></span>**4.2.4 Function Inhibition Manager (FIM)**

*Rationale:* Ensure diagnostic communication.

<span id="page-48-0"></span>**[SRS\_Diag\_04003] Network independent design** d

All network (CAN, LIN, FlexRay, MOST, Ethernet) dependent parts shall be done outside the diagnostic in AUTOSAR. That means that all interfaces to the

The diagnostic in AUTOSAR describes only the services for communication

transport protocol modules shall be network independent.

*Use Case:* The diagnostic in AUTOSAR has to be network independent. The interface to the transport protocol shall be network independent.

<span id="page-48-1"></span>**[SRS\_Diag\_04147] Communication with the transport layers to receive and send**

The specification of Software requirements of the function inhibition manager is not a

<span id="page-48-4"></span>**[SRS\_Diag\_04090] A configurable list of error report receivers shall be provided**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

part of this specification. For details, please refer to the AUTOSAR\_FIM\_SRS.

*Description:* The diagnostic in AUTOSAR shall communicate with the transport layer modules to receive and send diagnostic data.

*Use Case:* Support of various transport protocols (ISO-15765-2, ...).

Highest granularity and best option to adapt upcoming networks.

and the behavior of network is out of scope.

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

**report reception service** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Use Case:*

*Supporting*

**ports** d

50 of 60

*Description:* The Default Error Tracer shall support a configurable list of functions for fan-out

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-49-0"></span>**[SRS\_Diag\_04086] Report errors shall contain a dedicated set of information** d

which the error has been detected and the error ID itself. *Rationale:* For optimal support of the error tracing some tracing information is necessary.

<span id="page-49-1"></span>**[SRS\_Diag\_04087] The Default Error Tracer shall provide a development error**

*Rationale:* It shall be possible to perform error tracing during development of applications.

<span id="page-49-2"></span>**[SRS\_Diag\_04089] The DET module shall support fan-out of received error re-**

— AUTOSAR CONFIDENTIAL —

During software development phase a applictaion has received an unexpected response by a BSW module. By generating a development error and reporting

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Description:* The Default Error Tracer shall be accessible by applications to report

it to the DET, configuration errors can be detected.

development error.

location of the error source will be supported.

Error reports, which the Default Error Tracer receives, shall consist of the ID of the reporting module, the ID of reporting instance, the ID of the API service in

During software development phase a BSW module has been called using wrong parameters. Due to communication of some tracing information the

of received error reports. This list can be empty. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298).

*Description:* The Default Error Tracer shall forward each received error report by calling each element of a configurable list of functions. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298)

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-50-0"></span>**[SRS\_Diag\_04085] The Default Error Tracer shall provide an interface to receive**

*Description:* The Default Error Tracer shall provide an interface to get a development error

<span id="page-50-1"></span>**[SRS\_Diag\_04101] The DET module shall forward its trace events to the DLT** d

• This error is forwarded by the DET to the DLT

— AUTOSAR CONFIDENTIAL —

During software development phase a BSW module has been called using wrong parameters. By generating a development error and reporting it to the

The DET receives trace events from errors from the BSW and application during debugging time. If a DLT module exists, these events should be forwarded to the DLT to collect logs and traces only in one instance.

To have an overview of all log, trace and error messages and to set all of them in the correct context, it is important to have all these messages and events in one list (context). Also it is not practicable to use more than one mechanism to report errors, logs and traces to a debugging interface. So all these sources

• A debugging scenario, an application or BSW Module uses the DET

• The DLT turns these events in the DLT format and sends it over the debugging interface, together with all the other logs and traces

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* An interface will be needed to enable handling of development errors

DET, configuration errors can be detected.

should be routed to the DLT.

interface to trace an error

*Applies to:* CP *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

report.

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00100\)](#page-57-5)*

**error reports** d

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

51 of 60

*Applies to:* CP *Dependencies:* –

*Supporting*

<span id="page-51-0"></span>**[SRS\_Diag\_04143] The Default Error Tracer shall provide an interface to receive**

to allow continuation of intended program flow.

continue appropriate in a deterministic manner.

to allow continuation of intended program flow.

*Use Case:* • CAN controller goes offline due to bit-flip in its control register

seldom occurring transient hardware faults.

*Rationale:* An interface will be needed to enable handling of transient faults, caused by

<span id="page-51-2"></span>**[SRS\_Diag\_04145] The Default Error Tracer shall forward received runtime error**

— AUTOSAR CONFIDENTIAL —

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-51-1"></span>**[SRS\_Diag\_04144] The Default Error Tracer shall provide an interface to receive**

The Default Error Tracer shall provide an interface to get a runtime error report, issued by BSW modules. The Default Error Tracer returns to the caller in order

The Default Error Tracer shall provide an interface to get a transient fault report, issued by BSW modules. The Default Error Tracer returns to the caller in order

• Peripheral action lasts accidentally longer than expected (and specified)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

An interface will be needed to enable handling of runtime errors, caused by seldom occurring systematic faults. The caller will handle the error and

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-57-2)*

**runtime error reports** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

**transient fault reports** d

*Type:* Valid

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00100\)](#page-57-5)*

**reports to configured integrator code** d

*Supporting*

52 of 60

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00100\)](#page-57-5)*

The Default Error Tracer shall propagate all received runtime error reports using configurable callout. The received callout return value shall be returned to the reporter of the runtime error. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in

order to allow continuation of intended program flow. *Rationale:* Integrator shall be able to recognize runtime errors and to handle in an

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-52-0"></span>**[SRS\_Diag\_04146] The Default Error Tracer shall forward received transient fault**

allow continuation of intended program flow.

controller as intended.

<span id="page-52-1"></span>**4.3 Diagnostic requirements for the Adaptive Platform**

<span id="page-52-2"></span>**[SRS\_Diag\_04166] Several tester conversations in parallel with assigned priori-**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

*Rationale:* Integrator shall be able to recognize transient faults and to handle in an appropriate manner and to advice the reporter.

The Default Error Tracer shall propagate all received transient fault report using configurable callout. The received callout return value shall be returned to the reporter of the transient fault. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in order to

• CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall re-initialize the CAN controller. • CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall treat offline state of CAN

appropriate manner.

*Description:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

**ties** d

53 of 60

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00100\)](#page-57-5)*

*Applies to:* CP *Dependencies:* –

*Material:* –

*Type:* Valid

c*[\(RS\\_Main\\_00011,](#page-57-2) [RS\\_Main\\_00100\)](#page-57-5)*

**reports to configured integrator code** d

The diagnostic in AUTOSAR shall generally support a configurable amount of tester conversations/connections in parallel. Per tester connection, a priority shall be configurable. The priority is assigned to the tester address (SA of the

UDS request), which identifies the connection.

<span id="page-53-0"></span>**[SRS\_Diag\_04209] Pseudo parallel client interaction according to ISO** d

multiple tester conversations in parallel.

easily synchronized.

*Rationale:* ECUs in the Adaptive Platform generally have enough resources to handle

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

*Description:* The diagnostic in AUTOSAR shall support the parallelism defined by the ISO as

*Use Case:* Support of scenarios, where testers in parallel is only allowed, when in default

*Rationale:* ECUs in the Adaptive Platform generally have enough resources to handle

*Use Case:* Support of scenarios, where maximum of testers in parallel shall be allowed

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

multiple tester conversations in parallel.

<span id="page-53-2"></span>**[SRS\_Diag\_04167] Conversation preemption/abortion** d

pseudo parallel concept, which is defined in ISO 14229-1 under Figure J.2.

The diagnostic in AUTOSAR shall support fully parallel client interaction, where clients are fully shielded from each other and can have different non-default

*Description:*

*Supporting*

*Applies to:* AP *Dependencies:* –

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Type:* Valid

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

*Supporting*

*Description:*

*Supporting*

54 of 60

*Material:* ISO 14229-1

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00011\)](#page-57-2)*

session.

sessions.

<span id="page-53-1"></span>**[SRS\_Diag\_04210] Fully parallel client interaction** d

The diagnostic in AUTOSAR shall generally support the preemption of a tester conversation in case all configured tester connections are currently active and a new connection of a tester with higher priority than an existing one takes place,

A ECU will have limited resources for parallel processing of diagnostic requests

Although the Adaptive Platform starts out with Ethernet support, later extension to other networks (CAN, FlexRay) should already be prepared. Additionally there is at least one OEM, which has its own DoIP implementation, which differs from ISO 13400. It should be possible to integrate this DoIP

and different requests will have different priorities therefore the need for

it shall abort the lowest priority conversation and accept the new

*Use Case:* Support for vehicle internal and external testers in parallel, which can not be

*Description:* The diagnostic in AUTOSAR shall support adding of user-defined transport

implementation with manageable effort/costs.

*Use Case:* Plugability of UDS transport layers, to support different networks.

<span id="page-54-1"></span>**[SRS\_Diag\_04169] Provide an interface for external UDS service processors.** d

to delegate the processing to the external application.

— AUTOSAR CONFIDENTIAL —

For all UDS services, which are NOT processed/implemented internally by diagnostic in AUTOSAR (either by configuration or generally not supported internally), but by external service processors, the diagnostic in AUTOSAR has

The majority of diagnostic services is implemented by the application, where the diagnostic in AUTOSAR has to delegate the service processing to.

Document ID 004: AUTOSAR\_SRS\_Diagnostic

connection/conversation.

easily synchronized.

<span id="page-54-0"></span>**[SRS\_Diag\_04168] Adding of user-defined transport layers** d

abortion.

layers.

*Description:*

*Rationale:*

*Supporting*

*Rationale:*

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Type:* Valid

*Applies to:* AP *Dependencies:* –

c*[\(RS\\_Main\\_00260\)](#page-58-0)*

*Description:*

*Rationale:*

*Supporting*

55 of 60

*Type:* Valid

*Applies to:* AP

*Material:* ISO 14229-1

<span id="page-54-2"></span>c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

*Dependencies:* SRS\_Diag\_04097, SRS\_Diag\_04007

*Use Case:* Service processing by software components.

*Applies to:* AP *Dependencies:* –

*Material:* ISO 14229-1

**[SRS\_Diag\_04170] Provide connection specific meta information to external ser-**

information of other network technologies (like CAN, Flexray).

<span id="page-55-0"></span>**[SRS\_Diag\_04171] Synchronous and asynchronous interaction with external**

The diagnostic in AUTOSAR shall support both types of interaction:

• Calling a service processor synchronously, which means a blocking call until the service processor returns the final result (pos./neg. response,

• Calling a service processor asynchronously, which means a call to the service processor, where the service processor returns, that the job is not yet finished and later reports back to diagnostic in AUTOSAR via a

separate callback, that the service processing has finished.

<span id="page-55-1"></span>**[SRS\_Diag\_04173] Different signature types, when delegating processing of UDS**

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

For long running service processing, which delegate the processing to own worker threads, the asynchronous callback model is more efficient, while for simple service processors the strict synchronous model is easier to implement.

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the connection properties of the tester.

*Use Case:* Flexibility for service processor implementations.

optional out parameters).

*Use Case:* Flexibility for service processor implementations.

The diagnostic in AUTOSAR shall provide connection specific meta-information to the external service processor, which is processing the UDS service request.

At least DoIP shall be supported and the meta-information shall contain Src-IP-Adr/Port and Target-IP-Adr/Port of the request. The meta-information should be designed, that it can later easily extended to also cover connection

**vice processors** d

*Description:*

*Type:* Valid

*Applies to:* AP *Dependencies:* –

**service processors** d

*Type:* Valid

*Description:*

*Rationale:*

56 of 60

*Applies to:* AP

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

**service to the application** d

*Type:* Valid

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

The diagnostic in AUTOSAR shall support the following signatures, when

• Untyped interface, where the entire payload including SID and sub-service is given as a byte array to service processors • Typed interface per SID, sub-service and data element, where a mapping from the UDS parameters/data stream to datatypes is

Depending on the use case/complexity of the UDS service and its parameters, it is much more efficient to do the parsing/interpretation in the implementation of the service processor. On the other hand, there are use cases, where the description of mapping from UDS data stream to interface type has the benefit, that the service processor implementation may stay unchanged, where the mapping description may be adapted to an altered on the wire representation.

delegating processing of UDS service to the application:

described in the configuration.

<span id="page-56-0"></span>**[SRS\_Diag\_04174] Provide SA and TA to external service processors** d

*Description:* The diagnostic in AUTOSAR shall provide source and target address to the

*Rationale:* Sometimes the reaction of service processor implementations on a UDS request depend on the tester (SA) or on the target.

<span id="page-56-1"></span>**[SRS\_Diag\_04216] Support for multiple Diagnostic Server Instances** d

*Rationale:* Software on AP is grouped in so called SoftwareClusters, and each cluster

*Use Case:* Multiple SoftwareClusters deployed on single AP and each SoftwareCluster is

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

external service processor, which is processing the UDS service request.

The Diagnostics in AUTOSAR shall be able to handle multiple Diagnostic Server Instances. Each Diagnostic Server Instance shall be addressable by its own set of target address and they shall be almost independent of each other.

Exceptions like EcuReset needs to be coordinated between the server

*Use Case:* Flexibility for service processor implementations.

*Use Case:* Flexibility for service processor implementations.

shall be diagnosed on its own.

diagnosed separately.

*Description:*

*Rationale:*

*Applies to:* AP

*Type:* Valid

*Applies to:* AP

*Type:* Valid

*Applies to:* AP *Dependencies:* –

*Description:*

57 of 60

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

*Dependencies:* SRS\_Diag\_04169

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

instances.

c*[\(RS\\_Main\\_00260,](#page-58-0) [RS\\_Main\\_00420\)](#page-58-1)*

[\[SRS\\_Diag\\_04003\]](#page-48-0) [\[SRS\\_Diag\\_04005\]](#page-17-0) [\[SRS\\_Diag\\_04006\]](#page-16-2) [\[SRS\\_Diag\\_04007\]](#page-44-1) [\[SRS\\_Diag\\_04011\]](#page-47-2) [\[SRS\\_Diag\\_04015\]](#page-45-2) [\[SRS\\_Diag\\_04016\]](#page-16-1) [\[SRS\\_Diag\\_04019\]](#page-46-0) [\[SRS\\_Diag\\_04020\]](#page-15-2) [\[SRS\\_Diag\\_04021\]](#page-44-2) [\[SRS\\_Diag\\_04024\]](#page-45-1) [\[SRS\\_Diag\\_04031\]](#page-43-0) [\[SRS\\_Diag\\_04032\]](#page-44-3) [\[SRS\\_Diag\\_04033\]](#page-15-1) [\[SRS\\_Diag\\_04057\]](#page-37-0) [\[SRS\\_Diag\\_04058\]](#page-45-0) [\[SRS\\_Diag\\_04059\]](#page-15-0) [\[SRS\\_Diag\\_04063\]](#page-23-2) [\[SRS\\_Diag\\_04064\]](#page-13-2) [\[SRS\\_Diag\\_04085\]](#page-50-0) [\[SRS\\_Diag\\_04086\]](#page-49-0) [\[SRS\\_Diag\\_04087\]](#page-49-1) [\[SRS\\_Diag\\_04089\]](#page-49-2) [\[SRS\\_Diag\\_04090\]](#page-48-4) [\[SRS\\_Diag\\_04100\]](#page-18-0) [\[SRS\\_Diag\\_04101\]](#page-50-1) [\[SRS\\_Diag\\_04107\]](#page-20-2) [\[SRS\\_Diag\\_04119\]](#page-16-0) [\[SRS\\_Diag\\_04120\]](#page-46-1) [\[SRS\\_Diag\\_04121\]](#page-47-0) [\[SRS\\_Diag\\_04135\]](#page-17-1) [\[SRS\\_Diag\\_04143\]](#page-51-0) [\[SRS\\_Diag\\_04144\]](#page-51-1) [\[SRS\\_Diag\\_04145\]](#page-51-2) [\[SRS\\_Diag\\_04146\]](#page-52-0) [\[SRS\\_Diag\\_04147\]](#page-48-1) [\[SRS\\_Diag\\_04156\]](#page-19-2) [\[SRS\\_Diag\\_04157\]](#page-19-1) [\[SRS\\_Diag\\_04159\]](#page-19-0) [\[SRS\\_Diag\\_04162\]](#page-43-2) [\[SRS\\_Diag\\_04166\]](#page-52-2) [\[SRS\\_Diag\\_04189\]](#page-29-1) [\[SRS\\_Diag\\_04190\]](#page-30-0) [\[SRS\\_Diag\\_04195\]](#page-31-1) [\[SRS\\_Diag\\_04198\]](#page-33-0) [\[SRS\\_Diag\\_04199\]](#page-33-1) [\[SRS\\_Diag\\_04205\]](#page-28-2) [\[SRS\\_Diag\\_04206\]](#page-29-0) [\[SRS\\_Diag\\_04208\]](#page-33-2) [\[SRS\\_Diag\\_04209\]](#page-53-0) [\[SRS\\_Diag\\_04210\]](#page-53-1) [\[SRS\\_Diag\\_04211\]](#page-31-2)

[\[SRS\\_Diag\\_04218\]](#page-34-0)

[\[SRS\\_Diag\\_04146\]](#page-52-0)

[\[SRS\\_Diag\\_04077\]](#page-19-3)

[\[SRS\\_Diag\\_04182\]](#page-27-0) [\[SRS\\_Diag\\_04183\]](#page-27-1) [\[SRS\\_Diag\\_04185\]](#page-27-2) [\[SRS\\_Diag\\_04186\]](#page-27-3) [\[SRS\\_Diag\\_04194\]](#page-31-0) [\[SRS\\_Diag\\_04204\]](#page-28-0)

[\[SRS\\_Diag\\_04085\]](#page-50-0) [\[SRS\\_Diag\\_04143\]](#page-51-0) [\[SRS\\_Diag\\_04144\]](#page-51-1) [\[SRS\\_Diag\\_04145\]](#page-51-2)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

<span id="page-57-0"></span>**4.4 Configuration**

<span id="page-57-1"></span>**5 Requirements Tracing**

<span id="page-57-2"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-57-4"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

<span id="page-57-5"></span>**[RS\_Main\_00100]** AUTOSAR shall provide

<span id="page-57-3"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an

58 of 60

Applications

standardized software interface for communication between

standardized Basic Software

abstraction from hardware

— AUTOSAR CONFIDENTIAL —

The following tables reference the requirements specified in [**?**, ] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

development of reliable systems

**Requirement Description Satisfied by**

[\[SRS\\_Diag\\_04002\]](#page-36-3) [\[SRS\\_Diag\\_04003\]](#page-48-0) [\[SRS\\_Diag\\_04059\]](#page-15-0) [\[SRS\\_Diag\\_04067\]](#page-25-0) [\[SRS\\_Diag\\_04068\]](#page-12-1) [\[SRS\\_Diag\\_04071\]](#page-22-0) [\[SRS\\_Diag\\_04091\]](#page-21-1) [\[SRS\\_Diag\\_04093\]](#page-38-1) [\[SRS\\_Diag\\_04097\]](#page-24-1) [\[SRS\\_Diag\\_04098\]](#page-18-1) [\[SRS\\_Diag\\_04110\]](#page-39-2) [\[SRS\\_Diag\\_04111\]](#page-40-0) [\[SRS\\_Diag\\_04112\]](#page-34-4) [\[SRS\\_Diag\\_04113\]](#page-40-1) [\[SRS\\_Diag\\_04115\]](#page-13-0) [\[SRS\\_Diag\\_04117\]](#page-20-1) [\[SRS\\_Diag\\_04118\]](#page-37-2) [\[SRS\\_Diag\\_04120\]](#page-46-1) [\[SRS\\_Diag\\_04121\]](#page-47-0) [\[SRS\\_Diag\\_04123\]](#page-38-0) [\[SRS\\_Diag\\_04124\]](#page-37-1) [\[SRS\\_Diag\\_04126\]](#page-39-1) [\[SRS\\_Diag\\_04127\]](#page-14-1) [\[SRS\\_Diag\\_04129\]](#page-35-1) [\[SRS\\_Diag\\_04131\]](#page-20-0) [\[SRS\\_Diag\\_04133\]](#page-23-1) [\[SRS\\_Diag\\_04136\]](#page-22-2) [\[SRS\\_Diag\\_04137\]](#page-41-0) [\[SRS\\_Diag\\_04139\]](#page-35-0) [\[SRS\\_Diag\\_04140\]](#page-23-0) [\[SRS\\_Diag\\_04147\]](#page-48-1) [\[SRS\\_Diag\\_04148\]](#page-24-0) [\[SRS\\_Diag\\_04150\]](#page-11-3) [\[SRS\\_Diag\\_04151\]](#page-21-2) [\[SRS\\_Diag\\_04153\]](#page-47-1) [\[SRS\\_Diag\\_04155\]](#page-41-1) [\[SRS\\_Diag\\_04160\]](#page-41-2) [\[SRS\\_Diag\\_04161\]](#page-36-1) [\[SRS\\_Diag\\_04163\]](#page-36-0) [\[SRS\\_Diag\\_04164\]](#page-13-1) [\[SRS\\_Diag\\_04165\]](#page-42-2) [\[SRS\\_Diag\\_04166\]](#page-52-2) [\[SRS\\_Diag\\_04167\]](#page-53-2) [\[SRS\\_Diag\\_04168\]](#page-54-0) [\[SRS\\_Diag\\_04169\]](#page-54-1) [\[SRS\\_Diag\\_04170\]](#page-54-2) [\[SRS\\_Diag\\_04171\]](#page-55-0) [\[SRS\\_Diag\\_04172\]](#page-14-0) [\[SRS\\_Diag\\_04173\]](#page-55-1) [\[SRS\\_Diag\\_04174\]](#page-56-0) [\[SRS\\_Diag\\_04177\]](#page-14-2) [\[SRS\\_Diag\\_04178\]](#page-26-0) [\[SRS\\_Diag\\_04179\]](#page-25-1) [\[SRS\\_Diag\\_04180\]](#page-26-2) [\[SRS\\_Diag\\_04189\]](#page-29-1) [\[SRS\\_Diag\\_04190\]](#page-30-0) [\[SRS\\_Diag\\_04192\]](#page-30-1) [\[SRS\\_Diag\\_04194\]](#page-31-0) [\[SRS\\_Diag\\_04195\]](#page-31-1) [\[SRS\\_Diag\\_04196\]](#page-31-3) [\[SRS\\_Diag\\_04197\]](#page-32-1) [\[SRS\\_Diag\\_04198\]](#page-33-0) [\[SRS\\_Diag\\_04199\]](#page-33-1) [\[SRS\\_Diag\\_04200\]](#page-11-2) [\[SRS\\_Diag\\_04201\]](#page-26-1) [\[SRS\\_Diag\\_04202\]](#page-28-1) [\[SRS\\_Diag\\_04203\]](#page-32-0) [\[SRS\\_Diag\\_04205\]](#page-28-2) [\[SRS\\_Diag\\_04206\]](#page-29-0) [\[SRS\\_Diag\\_04208\]](#page-33-2) [\[SRS\\_Diag\\_04209\]](#page-53-0) [\[SRS\\_Diag\\_04210\]](#page-53-1) [\[SRS\\_Diag\\_04213\]](#page-34-3) [\[SRS\\_Diag\\_04214\]](#page-12-0) [\[SRS\\_Diag\\_04215\]](#page-42-0) [\[SRS\\_Diag\\_04216\]](#page-56-1) [\[SRS\\_Diag\\_04217\]](#page-42-1) [\[SRS\\_Diag\\_04218\]](#page-34-0)

[\[SRS\\_Diag\\_04219\]](#page-30-2)

[\[SRS\\_Diag\\_04077\]](#page-19-3)

[\[SRS\\_Diag\\_04067\]](#page-25-0) [\[SRS\\_Diag\\_04068\]](#page-12-1) [\[SRS\\_Diag\\_04097\]](#page-24-1) [\[SRS\\_Diag\\_04105\]](#page-21-0) [\[SRS\\_Diag\\_04109\]](#page-39-0) [\[SRS\\_Diag\\_04110\]](#page-39-2) [\[SRS\\_Diag\\_04111\]](#page-40-0) [\[SRS\\_Diag\\_04113\]](#page-40-1) [\[SRS\\_Diag\\_04124\]](#page-37-1) [\[SRS\\_Diag\\_04125\]](#page-22-1) [\[SRS\\_Diag\\_04169\]](#page-54-1) [\[SRS\\_Diag\\_04170\]](#page-54-2) [\[SRS\\_Diag\\_04171\]](#page-55-0) [\[SRS\\_Diag\\_04172\]](#page-14-0) [\[SRS\\_Diag\\_04173\]](#page-55-1) [\[SRS\\_Diag\\_04174\]](#page-56-0) [\[SRS\\_Diag\\_04192\]](#page-30-1) [\[SRS\\_Diag\\_04204\]](#page-28-0) [\[SRS\\_Diag\\_04216\]](#page-56-1) [\[SRS\\_Diag\\_04219\]](#page-30-2)

Document ID 004: AUTOSAR\_SRS\_Diagnostic

**Requirement Description Satisfied by**

diagnostics means during runtime, for production and

services purposes

<span id="page-58-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-58-2"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

59 of 60

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

— AUTOSAR CONFIDENTIAL —

<span id="page-58-0"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

<span id="page-59-0"></span>**6 References**

<span id="page-59-3"></span>**6.2.1 ITEA-EAST**

sion 1.0 or higher

quirements (v.2013)

seq.

<span id="page-59-4"></span>**6.2.2 ISO**

13)

60 of 60

<span id="page-59-1"></span>**6.1 Deliverables of AUTOSAR**

*AUTOSAR\_SRS\_BSWGeneral.pdf*

<span id="page-59-2"></span>**6.2 Related standards and norms**

1. General Requirements of Basic Software Modules:

2. Specification of the Virtual Functional Bus : *AUTOSAR\_EXP\_VFB.pdf*

3. Software Standardization Template : *AUTOSAR\_TPS\_StandardizationTemplate.pdf*

4. D1.5-General Architecture; ITEAEAST-EEA, Version 1.0; chapter 3, page 72 et

5. D2.1-Embedded Basic Software Structure Requirements; ITEAEAST-EEA, Ver-

6. D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or higher.

7. ISO 14229-1 Unified diagnostic services (UDS) Part 1: Specification and Re-

8. ISO 15031-5 Communication between vehicle and external equipment for emissions related diagnostics Part 5: Emissions related diagnostic services (2005-01-

9. ISO 15765-3 Diagnostics on controller area network (CAN) Part 3: Implementa-

10. ISO 15765-4 Diagnostics on controller area network (CAN) Part 4: Requirements

— AUTOSAR CONFIDENTIAL —

Document ID 004: AUTOSAR\_SRS\_Diagnostic

tion of unified diagnostic services (UDS on CAN) (2004-10-06)

for emissions-related systems (2005-01-04)