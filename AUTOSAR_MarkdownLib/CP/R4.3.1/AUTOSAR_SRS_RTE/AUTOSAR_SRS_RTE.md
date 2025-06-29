**Document Title** Requirements on Runtime

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 083

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

1 of 86

Environment

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Editorial changes

• Added support for

• Added requirement: [\[SRS\\_Rte\\_00253\]](#page-67-0)

Document ID 083: AUTOSAR\_SRS\_RTE

ExtendedBufferAccess: [\[SRS\\_Rte\\_00254\]](#page-63-0), [\[SRS\\_Rte\\_00255\]](#page-63-1), [\[SRS\\_Rte\\_00256\]](#page-64-0), [\[SRS\\_Rte\\_00257\]](#page-64-1), [\[SRS\\_Rte\\_00258\]](#page-65-0), [\[SRS\\_Rte\\_00259\]](#page-65-1), [\[SRS\\_Rte\\_00260\]](#page-65-2)

• Added support for concepts: **–** NVDataHandlingRTE: [\[SRS\\_Rte\\_00245\]](#page-36-0)

[\[SRS\\_Rte\\_00246\]](#page-23-0)

[\[SRS\\_Rte\\_00247\]](#page-66-0), [\[SRS\\_Rte\\_00248\]](#page-66-1), [\[SRS\\_Rte\\_00249\]](#page-67-1), [\[SRS\\_Rte\\_00250\]](#page-67-2), [\[SRS\\_Rte\\_00251\]](#page-23-1)

• Added requirement: [\[SRS\\_Rte\\_00252\]](#page-50-0)

• Removed requirement: [SRS\_Rte\_00125]

• Added support for concepts:

[\[SRS\\_Rte\\_00236\]](#page-32-0) **–** Refined Scheduling of

[\[SRS\\_Rte\\_00238\]](#page-62-0)

[\[SRS\\_Rte\\_00241\]](#page-36-1), [\[SRS\\_Rte\\_00242\]](#page-82-0), [\[SRS\\_Rte\\_00243\]](#page-41-0)

AUTOSAR ECUs: [\[SRS\\_Rte\\_00244\]](#page-63-2)

• Added requirements: [\[SRS\\_Rte\\_00239\]](#page-70-0), [\[SRS\\_Rte\\_00240\]](#page-71-0) • Changed requirements: [\[SRS\\_Rte\\_00084\]](#page-77-0)

• Changed requirements: [\[SRS\\_Rte\\_00155\]](#page-80-0), [\[SRS\\_Rte\\_00154\]](#page-42-0) • Added requirements: [\[SRS\\_Rte\\_00234\]](#page-54-0), [\[SRS\\_Rte\\_00235\]](#page-47-0)

**–** Enhance Port Compatibility:

**–** Enhanced BSW Allocation:

**–** Rapid Prototyping Support for

Document ID 083: AUTOSAR\_SRS\_RTE

Runnables: [\[SRS\\_Rte\\_00237\]](#page-32-1) **–** Provide Activating RTE Event:

**–** EfficientCOMforLargeData:

**–** SenderReceiverSerialization:

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

2 of 86

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

• Changed requirements: [\[SRS\\_Rte\\_00210\]](#page-20-0), [\[SRS\\_Rte\\_00020\]](#page-18-0)

• Added support for concepts: **–** AUTOSAR Scheduler harmonization

**–** Triggered Event

Calibration

Definitions

Enhancement

**–** DLT Concept

**–** Error Handling

• Legal disclaimer revised

• Changed requirement: [\[SRS\\_Rte\\_00005\]](#page-68-0) • Removed requirement: [SRS\_Rte\_00044]

• Legal disclaimer revised

extended

— AUTOSAR CONFIDENTIAL —

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

Document ID 083: AUTOSAR\_SRS\_RTE

**–** VMM AMM Concept

**–** RTE API enhancement

**–** Enhance Measurement and

**–** Avoidance of duplicated Type

**–** Integrity and Scaling at ports

**–** Implicit Communication

**–** A2L Generation Support **–** Support of large data types

**–** Memory related Concepts **–** Build System Enhancement **–** Multi Core Architectures **–** Memory Partitioning

**–** Fixed Data Exchange **–** Variant Handling **–** Time Determinism

2011-04-15 4.0.2

2009-12-18 4.0.1

2009-02-04 3.1.2

2008-08-13 3.1.1

2007-12-21 3.0.1

3 of 86

2.1.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Added requirements: [\[SRS\\_Rte\\_00153\]](#page-41-1), [\[SRS\\_Rte\\_00154\]](#page-42-0), [\[SRS\\_Rte\\_00155\]](#page-80-0), [\[SRS\\_Rte\\_00156\]](#page-42-1), [\[SRS\\_Rte\\_00157\]](#page-43-0), [\[SRS\\_Rte\\_00158\]](#page-43-1), [\[SRS\\_Rte\\_00159\]](#page-43-2), [\[SRS\\_Rte\\_00160\]](#page-26-0), [\[SRS\\_Rte\\_00161\]](#page-27-0) • Changed requirement: [\[SRS\\_Rte\\_00151\]](#page-58-0) • Legal disclaimer revised

• Added requirement: [\[SRS\\_Rte\\_00152\]](#page-33-0) • Changed requirements: [\[SRS\\_Rte\\_00133\]](#page-30-0), [\[SRS\\_Rte\\_00013\]](#page-24-0), [\[SRS\\_Rte\\_00077\]](#page-25-0), [\[SRS\\_Rte\\_00075\]](#page-73-0) • Removed requirement: [SRS\_Rte\_00136]

• Initial release

— AUTOSAR CONFIDENTIAL —

• Date format changed to dd-mm-yyyy

Document ID 083: AUTOSAR\_SRS\_RTE

2006-11-28 2.1

2006-05-16 2.0

2005-05-31 1.0

4 of 86

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

5 of 86

writing from the publisher.

[1 Scope of this document](#page-12-0) 13

[2 Functional Overview](#page-14-0) 15

[3 Requirements Tracing](#page-15-0) 16

[4 Requirements on RTE](#page-18-1) 19

[4.1 Functional Requirements](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.1.1 Interaction with AUTOSAR OS](#page-18-3) . . . . . . . . . . . . . . . . . 19 [\[SRS\\_Rte\\_00020\] Access to OS](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [\[SRS\\_Rte\\_00099\] Decoupling of interrupts](#page-18-4) . . . . . . . . . . . . . 19 [\[SRS\\_Rte\\_00036\] Assignment to OS Applications](#page-19-0) . . . . . . . . . 20 [\[SRS\\_Rte\\_00049\] Construction of task bodies](#page-19-1) . . . . . . . . . . . 20 [\[SRS\\_Rte\\_00193\] Support for Runnable Entity execution chaining](#page-19-2) 20 [\[SRS\\_Rte\\_00210\] Support for inter OS application communication](#page-20-0) 21 [4.1.2 Interaction with AUTOSAR COM](#page-20-1) . . . . . . . . . . . . . . . . 21 [\[SRS\\_Rte\\_00068\] Signal initial values](#page-20-2) . . . . . . . . . . . . . . . . 21 [\[SRS\\_Rte\\_00069\] Communication timeouts](#page-21-0) . . . . . . . . . . . . . 22 [\[SRS\\_Rte\\_00073\] Atomic transport of Data Elements](#page-21-1) . . . . . . . 22 [\[SRS\\_Rte\\_00082\] Standardized communication protocol](#page-21-2) . . . . . 23 [\[SRS\\_Rte\\_00091\] Inter-ECU Marshalling](#page-22-0) . . . . . . . . . . . . . . 23

[\[SRS\\_Rte\\_00181\] Conversion between internal and network data](#page-22-1)

[\[SRS\\_Rte\\_00012\] Multiple instantiated AUTOSAR software com-](#page-24-1)

[\[SRS\\_Rte\\_00017\] Rejection of inconsistent component implemen-](#page-25-1)

[\[SRS\\_Rte\\_00046\] Support for "Executable Entity runs inside" Ex-](#page-28-0)

— AUTOSAR CONFIDENTIAL —

[\[SRS\\_Rte\\_00142\] Support for InterRunnableVariables](#page-29-0) . . . . . . . 30

[\[SRS\\_Rte\\_00246\] Support of Efficient COM for large data](#page-23-0) . . . . . 24 [\[SRS\\_Rte\\_00251\] Array based signal group handling with Com](#page-23-1) . . 24 [4.1.3 Interaction with Application Software Components](#page-23-2) . . . . . . 24 [\[SRS\\_Rte\\_00011\] Support for multiple Application Software Com-](#page-23-3)

[\[SRS\\_Rte\\_00013\] Per-instance memory](#page-24-0) . . . . . . . . . . . . . . . 25 [\[SRS\\_Rte\\_00077\] Instantiation of per-instance memory](#page-25-0) . . . . . . 26

[\[SRS\\_Rte\\_00134\] Runnable Entity categories supported by the RTE](#page-25-2) 27 [\[SRS\\_Rte\\_00072\] Activation of Runnable Entities](#page-26-1) . . . . . . . . . . 27 [\[SRS\\_Rte\\_00160\] Debounced start of Runnable Entities](#page-26-0) . . . . . . 27 [\[SRS\\_Rte\\_00161\] Activation offset of Runnable Entities](#page-27-0) . . . . . . 28 [\[SRS\\_Rte\\_00031\] Multiple Runnable Entities](#page-27-1) . . . . . . . . . . . . 28 [\[SRS\\_Rte\\_00032\] Data consistency mechanisms](#page-27-2) . . . . . . . . . . 28

[types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[ponent instances.](#page-23-3) . . . . . . . . . . . . . . . . . . . . 24

[ponents delivered as binary code shall share code](#page-24-1) . 25

[tations](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[clusive Areas](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29

Document ID 083: AUTOSAR\_SRS\_RTE

[1.1 Document Conventions](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

6 of 86

[\[SRS\\_Rte\\_00033\] Serialized execution of Server Runnable Entities](#page-29-1) 30 [\[SRS\\_Rte\\_00133\] Concurrent invocation of Runnable Entities](#page-30-0) . . . 31 [\[SRS\\_Rte\\_00143\] Mode Switches](#page-30-1) . . . . . . . . . . . . . . . . . . 31 [\[SRS\\_Rte\\_00176\] Sharing of NVRAM data](#page-30-2) . . . . . . . . . . . . . 31 [\[SRS\\_Rte\\_00180\] DataSemantics range check during runtime](#page-31-0) . . 32 [\[SRS\\_Rte\\_00182\] Self Scaling Signals at Port Interfaces](#page-31-1) . . . . . 32 [\[SRS\\_Rte\\_00236\] Support for ModeInterfaceMapping](#page-32-0) . . . . . . . 33 [\[SRS\\_Rte\\_00237\] Time recurrent activation of Runnable Entities](#page-32-1) . 33 [4.1.4 Interaction with Basic Software Components](#page-33-1) . . . . . . . . . 34 [\[SRS\\_Rte\\_00152\] Support for port-defined argument values](#page-33-0) . . . 34 [\[SRS\\_Rte\\_00022\] Interaction with call-backs](#page-33-2) . . . . . . . . . . . . 34 [\[SRS\\_Rte\\_00062\] Local access to basic software components](#page-33-3) . . 34

[\[SRS\\_Rte\\_00169\] Map code and memory allocated by the RTE to](#page-34-0)

[\[SRS\\_Rte\\_00233\] Generation of the Basic Software Module De-](#page-35-2)

[\[SRS\\_Rte\\_00241\] Support for Local or Remote Handling of BSW](#page-36-1)

[\[SRS\\_Rte\\_00170\] Provide used memory sections description](#page-34-1) . . . 35 [\[SRS\\_Rte\\_00177\] Support of NvBlockComponentType](#page-35-0) . . . . . . . 36 [\[SRS\\_Rte\\_00228\] Fan-out NvBlock callback function](#page-35-1) . . . . . . . . 36

[\[SRS\\_Rte\\_00245\] Support of Writing Strategies for NV data](#page-36-0) . . . . 37 [4.1.5 Generation of the BSW Scheduler](#page-36-2) . . . . . . . . . . . . . . . 37 [\[SRS\\_Rte\\_00211\] Cyclic time based scheduling of BSW Schedu-](#page-36-3)

[\[SRS\\_Rte\\_00212\] Activation Offset of BSW Schedulable Entities](#page-37-0) . 38 [\[SRS\\_Rte\\_00213\] Mode Switches for BSW Modules](#page-37-1) . . . . . . . . 38

[\[SRS\\_Rte\\_00215\] API for Mode switch notification to the SchM](#page-37-3) . . 39

[\[SRS\\_Rte\\_00214\] Common Mode handling for Basic SW and Ap-](#page-37-2)

[\[SRS\\_Rte\\_00216\] Triggering of BSW Schedulable Entities by oc-](#page-38-0)

[\[SRS\\_Rte\\_00230\] Triggering of BSW Schedulable Entities by oc-](#page-38-1)

[\[SRS\\_Rte\\_00217\] Synchronized activation of Runnable Entities](#page-39-0)

[\[SRS\\_Rte\\_00218\] API for Triggering BSW modules by Triggered](#page-39-1)

[\[SRS\\_Rte\\_00219\] Support for interlaced execution sequences of](#page-39-2)

[\[SRS\\_Rte\\_00222\] Support shared exclusive areas in BSW Service](#page-40-1)

— AUTOSAR CONFIDENTIAL —

7 of 86

[\[SRS\\_Rte\\_00220\] ECU life cycle dependent scheduling](#page-39-3) . . . . . . 40 [\[SRS\\_Rte\\_00221\] Support for "BSW integration" builds](#page-40-0) . . . . . . 41

[\[SRS\\_Rte\\_00229\] Support for Variant Handling of BSW Modules](#page-40-2) . 41

[memory sections](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35

[scription](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . 36

[Service Calls on Partitioned Systems](#page-36-1) . . . . . . . . . 37

[lable Entities](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . 37

[plication SW](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38

[currence of External Trigger](#page-38-0) . . . . . . . . . . . . . . 39

[currence of Internal Trigger](#page-38-1) . . . . . . . . . . . . . . 39

[and BSW Schedulable Entities](#page-39-0) . . . . . . . . . . . . 40

[Events](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[Runnable Entities and BSW Schedulable Entities](#page-39-2) . . 40

[Modules and the corresponding Service Component](#page-40-1) 41

Document ID 083: AUTOSAR\_SRS\_RTE

[\[SRS\\_Rte\\_00243\] Support for inter-partition communication of](#page-41-0)

[4.1.6 Support for Measurement and Calibration](#page-41-2) . . . . . . . . . . . 42 [\[SRS\\_Rte\\_00153\] Support for Measurement](#page-41-1) . . . . . . . . . . . . 42 [\[SRS\\_Rte\\_00154\] Support for Calibration](#page-42-0) . . . . . . . . . . . . . . 43

[\[SRS\\_Rte\\_00156\] Support for different calibration data emulation](#page-42-1)

[\[SRS\\_Rte\\_00144\] RTE shall support the notification of mode](#page-48-0)

[\[SRS\\_Rte\\_00164\] Ensure a unique naming of generated types vis-](#page-49-0)

[\[SRS\\_Rte\\_00166\] Use the AUTOSAR Standard Types in the global](#page-49-2)

[\[SRS\\_Rte\\_00167\] Encapsulate a Software Component local name](#page-50-1)

— AUTOSAR CONFIDENTIAL —

8 of 86

[\[SRS\\_Rte\\_00018\] Rejection of invalid configurations](#page-48-1) . . . . . . . . 49 [\[SRS\\_Rte\\_00055\] RTE use of global namespace](#page-48-2) . . . . . . . . . . 49

[\[SRS\\_Rte\\_00165\] Suppress identical "C" type re-definitions](#page-49-1) . . . . 50

[\[SRS\\_Rte\\_00252\] Encapsulate a BSW Module local name space](#page-50-0) . 51 [\[SRS\\_Rte\\_00126\] C language support](#page-50-2) . . . . . . . . . . . . . . . . 51 [\[SRS\\_Rte\\_00138\] C++ language support](#page-51-0) . . . . . . . . . . . . . . 52 [\[SRS\\_Rte\\_00051\] RTE API mapping](#page-51-1) . . . . . . . . . . . . . . . . . 52 [\[SRS\\_Rte\\_00048\] RTE Generator input](#page-51-2) . . . . . . . . . . . . . . . 52 [\[SRS\\_Rte\\_00023\] RTE Overheads](#page-52-0) . . . . . . . . . . . . . . . . . . 53 [\[SRS\\_Rte\\_00024\] Source-code AUTOSAR software components](#page-52-1) . 53 [\[SRS\\_Rte\\_00140\] Binary-code AUTOSAR software components](#page-52-2) . 53 [\[SRS\\_Rte\\_00083\] Optimization for source-code components](#page-53-0) . . . 54 [\[SRS\\_Rte\\_00027\] VFB to RTE mapping shall be semantic preserving](#page-53-1) 54 [\[SRS\\_Rte\\_00190\] Support for variable-length Data Types](#page-53-2) . . . . . 55

[\[SRS\\_Rte\\_00157\] Support for calibration parameters in NVRAM](#page-43-0) . 44 [\[SRS\\_Rte\\_00158\] Support separation of calibration parameters](#page-43-1) . . 44 [\[SRS\\_Rte\\_00159\] Sharing of calibration parameters](#page-43-2) . . . . . . . . 44 [\[SRS\\_Rte\\_00189\] A2L Generation Support](#page-43-3) . . . . . . . . . . . . . 44 [4.1.7 General Requirements](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [\[SRS\\_Rte\\_00021\] Per-ECU RTE customization](#page-44-1) . . . . . . . . . . . 45 [\[SRS\\_Rte\\_00065\] Deterministic generation](#page-44-2) . . . . . . . . . . . . . 45 [\[SRS\\_Rte\\_00028\] "1:n" Sender-receiver communication](#page-45-0) . . . . . . 46 [\[SRS\\_Rte\\_00131\] "n:1" Sender-receiver communication](#page-45-1) . . . . . . 46 [\[SRS\\_Rte\\_00029\] "n:1" Client-server communication](#page-45-2) . . . . . . . . 46 [\[SRS\\_Rte\\_00079\] Single asynchronous client-server interaction](#page-46-0) . 47 [\[SRS\\_Rte\\_00080\] Multiple requests of servers](#page-46-1) . . . . . . . . . . . 47 [\[SRS\\_Rte\\_00162\] "1:n" External Trigger communication](#page-46-2) . . . . . . 47 [\[SRS\\_Rte\\_00163\] Support for InterRunnableTriggering](#page-47-1) . . . . . . 48 [\[SRS\\_Rte\\_00235\] Support queued triggers](#page-47-0) . . . . . . . . . . . . . 48 [\[SRS\\_Rte\\_00025\] Static communication](#page-47-2) . . . . . . . . . . . . . . . 48

[BSW modules](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42

[methods](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . 43

[switches via AUTOSAR interfaces](#page-48-0) . . . . . . . . . . 49

[ible in the global namespace](#page-49-0) . . . . . . . . . . . . . 50

[an AUTOSAR Standard Type](#page-49-2) . . . . . . . . . . . . . 50

[space](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 51

Document ID 083: AUTOSAR\_SRS\_RTE

[namespace if the AUTOSAR data type is mapped to](#page-49-2)

[\[SRS\\_Rte\\_00234\] Support for Record Type sub-setting](#page-54-0) . . . . . . 55 [\[SRS\\_Rte\\_00098\] Explicit Sending](#page-55-0) . . . . . . . . . . . . . . . . . . 56 [\[SRS\\_Rte\\_00129\] Implicit Sending](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [\[SRS\\_Rte\\_00128\] Implicit Reception](#page-55-2) . . . . . . . . . . . . . . . . . 56 [\[SRS\\_Rte\\_00141\] Explicit Reception](#page-56-0) . . . . . . . . . . . . . . . . . 57 [\[SRS\\_Rte\\_00092\] Implementation of VFB model "waitpoints"](#page-56-1) . . . 57 [\[SRS\\_Rte\\_00145\] Compatibility mode](#page-57-0) . . . . . . . . . . . . . . . . 58 [\[SRS\\_Rte\\_00146\] Vendor mode](#page-57-1) . . . . . . . . . . . . . . . . . . . 58 [\[SRS\\_Rte\\_00148\] Support "Specification of Memory Mapping"](#page-57-2) . . 58 [\[SRS\\_Rte\\_00149\] Support "Specification of Compiler Abstraction"](#page-58-1) 59 [\[SRS\\_Rte\\_00150\] Support "Specification of Platform Types"](#page-58-2) . . . . 59

[\[SRS\\_Rte\\_00151\] Support RTE relevant requirements of the "Gen-](#page-58-0)

[\[SRS\\_Rte\\_00204\] Support the selection / de-selection of SWC pro-](#page-61-1)

[\[SRS\\_Rte\\_00207\] Support N to M communication patterns while](#page-61-3)

[\[SRS\\_Rte\\_00231\] Support native interface between Rte and Com](#page-62-1)

[\[SRS\\_Rte\\_00238\] Allow enabling of RTE-Feature to get the acti-](#page-62-0)

[\[SRS\\_Rte\\_00247\] The Rte shall execute transformer chains for](#page-66-0)

[\[SRS\\_Rte\\_00248\] The Rte shall provide the buffer for the data](#page-66-1)

[\[SRS\\_Rte\\_00249\] The Rte shall provide transformation errors to](#page-67-1)

— AUTOSAR CONFIDENTIAL —

9 of 86

[\[SRS\\_Rte\\_00206\] Support the selection of a signal provider](#page-61-2) . . . . 62

[\[SRS\\_Rte\\_00232\] Synchronization of runnable entities](#page-62-2) . . . . . . . 63

[\[SRS\\_Rte\\_00244\] Support for bypass](#page-63-2) . . . . . . . . . . . . . . . . 64 [\[SRS\\_Rte\\_00254\] Selectable RP Preparation](#page-63-0) . . . . . . . . . . . . 64 [\[SRS\\_Rte\\_00255\] RP Memory Interface](#page-63-1) . . . . . . . . . . . . . . . 65 [\[SRS\\_Rte\\_00256\] Conditional Bypass](#page-64-0) . . . . . . . . . . . . . . . . 65 [\[SRS\\_Rte\\_00257\] RunnableEntity Bypass](#page-64-1) . . . . . . . . . . . . . . 65 [\[SRS\\_Rte\\_00258\] RTE Generated Service Points](#page-65-0) . . . . . . . . . 66 [\[SRS\\_Rte\\_00259\] Manually Inserted Service Points](#page-65-1) . . . . . . . . 66 [\[SRS\\_Rte\\_00260\] RP Interface Documentation](#page-65-2) . . . . . . . . . . . 67

[\[SRS\\_Rte\\_00171\] Support for fixed and constant data](#page-58-3) . . . . . . . 59 [\[SRS\\_Rte\\_00178\] Data consistency of NvBlockComponentType](#page-59-0) . 60 [\[SRS\\_Rte\\_00179\] Support of Update Flag for Data Reception](#page-59-1) . . . 60 [\[SRS\\_Rte\\_00184\] RTE Status "Never Received"](#page-59-2) . . . . . . . . . . 60 [\[SRS\\_Rte\\_00191\] Support for Variant Handling](#page-60-0) . . . . . . . . . . . 61 [\[SRS\\_Rte\\_00201\] Contract Phase with Variant Handling support](#page-60-1) . 61 [\[SRS\\_Rte\\_00202\] Support for array size variants](#page-61-0) . . . . . . . . . . 62

[eral Requirements on Basic Software Modules"](#page-58-0) . . . 59

[totypes](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[cations](#page-61-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[for Strings and uint8 arrays](#page-62-1) . . . . . . . . . . . . . . 63

[vating Event of Executable Entity](#page-62-0) . . . . . . . . . . . 64

[SWC communication](#page-66-0) . . . . . . . . . . . . . . . . . . 67

[transformation](#page-66-1) . . . . . . . . . . . . . . . . . . . . . 67

[the SWCs](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . 68

Document ID 083: AUTOSAR\_SRS\_RTE

[unresolved variations are affecting these communi-](#page-61-3)

[\[SRS\\_Rte\\_00253\] The RTE shall execute data transformation for](#page-67-0)

[\[SRS\\_Rte\\_00250\] The Rte shall provide size indications of variable](#page-67-2)

[4.1.8 VFB Tracing](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [\[SRS\\_Rte\\_00005\] The RTE generator shall support "trace" builds](#page-68-0) 69 [\[SRS\\_Rte\\_00045\] Standardized VFB tracing interface](#page-68-2) . . . . . . . 69 [\[SRS\\_Rte\\_00008\] VFB tracing configuration](#page-68-3) . . . . . . . . . . . . . 69 [\[SRS\\_Rte\\_00192\] Support multiple trace clients](#page-68-4) . . . . . . . . . . 69 [\[SRS\\_Rte\\_00003\] Tracing of sender-receiver communication](#page-69-0) . . . 70 [\[SRS\\_Rte\\_00004\] Tracing of client-server communication](#page-69-1) . . . . . 70 [4.1.9 Application Software Component Initialization and Finalization](#page-69-2) 70 [\[SRS\\_Rte\\_00052\] Initialization and finalization of components](#page-69-3) . . . 70 [\[SRS\\_Rte\\_00070\] Invocation order of Runnable Entities](#page-70-1) . . . . . . 71

[\[SRS\\_Rte\\_00239\] Support rule-based initialization of composite](#page-70-0)

[\[SRS\\_Rte\\_00059\] RTE API shall pass "in" primitive data types by](#page-72-0)

[\[SRS\\_Rte\\_00060\] RTE API shall pass "in" composite data types](#page-72-1)

[\[SRS\\_Rte\\_00147\] Support for communication infrastructure time-](#page-76-1)

[\[SRS\\_Rte\\_00123\] The RTE shall forward application level errors](#page-78-0)

[\[SRS\\_Rte\\_00124\] API for application level errors during Client](#page-78-1)

— AUTOSAR CONFIDENTIAL —

10 of 86

[\[SRS\\_Rte\\_00089\] Independent access to interface elements](#page-79-0) . . . 80 [\[SRS\\_Rte\\_00137\] API for mismatched ports](#page-79-1) . . . . . . . . . . . . 80

[\[SRS\\_Rte\\_00078\] Support for Data Element Invalidation](#page-76-2) . . . . . . 78 [\[SRS\\_Rte\\_00122\] Support for Transmission Acknowledgement](#page-77-1) . . 78 [\[SRS\\_Rte\\_00094\] Communication and Resource Errors](#page-77-2) . . . . . . 78 [\[SRS\\_Rte\\_00084\] Support infrastructural errors](#page-77-0) . . . . . . . . . . . 78

[\[SRS\\_Rte\\_00061\] "in/out" and "out" parameters](#page-72-2) . . . . . . . . . . 73 [\[SRS\\_Rte\\_00115\] API for data consistency mechanism](#page-73-1) . . . . . . 74 [\[SRS\\_Rte\\_00075\] API for accessing per-instance memory](#page-73-0) . . . . 74 [\[SRS\\_Rte\\_00107\] Support for INFORMATION\\_TYPE attribute](#page-73-2) . . 74 [\[SRS\\_Rte\\_00108\] Support for INIT\\_VALUE attribute](#page-74-0) . . . . . . . . 75 [\[SRS\\_Rte\\_00109\] Support for RECEIVE\\_MODE attribute](#page-74-1) . . . . . 75 [\[SRS\\_Rte\\_00110\] Support for BUFFERING attribute](#page-75-0) . . . . . . . . 76 [\[SRS\\_Rte\\_00111\] Support for CLIENT\\_MODE attribute](#page-75-1) . . . . . . 76 [\[SRS\\_Rte\\_00121\] Support for FILTER attribute](#page-76-0) . . . . . . . . . . . 77

[\[SRS\\_Rte\\_00240\] Support of init runnables for initialization purposes](#page-71-0) 72 [4.1.10 API](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [\[SRS\\_Rte\\_00100\] Compiler independent API](#page-71-2) . . . . . . . . . . . . 72 [\[SRS\\_Rte\\_00168\] Typing of RTE API.](#page-71-3) . . . . . . . . . . . . . . . . 73

[DataPrototypes and compound primitive DataProto-](#page-70-0)

[types](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[value](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73

[by reference](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . 73

[out notification](#page-76-1) . . . . . . . . . . . . . . . . . . . . . 77

[from server to client](#page-78-0) . . . . . . . . . . . . . . . . . . 79

[Server communication](#page-78-1) . . . . . . . . . . . . . . . . . 79

Document ID 083: AUTOSAR\_SRS\_RTE

[SWC/BSW communication within one ECU](#page-67-0) . . . . . 68

[size arrays to SWCs](#page-67-2) . . . . . . . . . . . . . . . . . . 68

[\[SRS\\_Rte\\_00139\] Support for unconnected ports](#page-79-2) . . . . . . . . . . 80 [\[SRS\\_Rte\\_00200\] Support of unconnected R-Ports](#page-80-1) . . . . . . . . . 81 [\[SRS\\_Rte\\_00155\] API to access calibration parameters](#page-80-0) . . . . . . 81 [\[SRS\\_Rte\\_00183\] RTE Read API returning the dataElement value](#page-81-0) 82 [\[SRS\\_Rte\\_00185\] RTE API with Rte\\_IFeedback](#page-81-1) . . . . . . . . . . 82 [\[SRS\\_Rte\\_00203\] API to read system constant](#page-81-2) . . . . . . . . . . . 82 [\[SRS\\_Rte\\_00242\] Support for Cross-Core Exclusive Areas](#page-82-0) . . . . 83 [4.1.11 C/C++ API](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [\[SRS\\_Rte\\_00087\] Software Module Header File generation](#page-82-2) . . . . 83 [4.1.12 Initialization and Finalization Operation](#page-83-0) . . . . . . . . . . . . 84 [\[SRS\\_Rte\\_00116\] RTE Initialization and finalization](#page-83-1) . . . . . . . . 84 [4.1.13 Partition Restarting and Termination](#page-83-2) . . . . . . . . . . . . . . 84 [\[SRS\\_Rte\\_00195\] No activation of Runnable Entities in terminated](#page-83-3)

[or restarting partitions](#page-83-3) . . . . . . . . . . . . . . . . . 84

[\[SRS\\_Rte\\_00196\] Inter-partition communication consistency](#page-84-0) . . . 85 [\[SRS\\_Rte\\_00223\] Callout for partition termination notification](#page-84-1) . . . 85 [\[SRS\\_Rte\\_00224\] Callout for partition restart request](#page-84-2) . . . . . . . 85 [4.1.14 Fault Operation](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [4.2 Non-Functional Requirements](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . 86 [4.2.1 General Requirements](#page-85-2) . . . . . . . . . . . . . . . . . . . . . 86 [\[SRS\\_Rte\\_00064\] AUTOSAR methodology](#page-85-3) . . . . . . . . . . . . . 86 [\[SRS\\_Rte\\_00019\] RTE is the communication infrastructure](#page-85-4) . . . . 86

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

11 of 86

**Bibliography**

<span id="page-11-0"></span>[1] Standardization Template

<span id="page-11-2"></span>[3] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-11-3"></span>[4] Software Component Template

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-11-4"></span>[5] Basic Software Module Description Template

<span id="page-11-5"></span>[6] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement

AUTOSAR\_SWS\_MemoryMapping

AUTOSAR\_SWS\_CompilerAbstraction

<span id="page-11-9"></span>[10] General Requirements on Basic Software Modules

<span id="page-11-7"></span>[8] Specification of Compiler Abstraction

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_SRS\_BSWGeneral

12 of 86

<span id="page-11-10"></span>[11] Specification of Diagnostic Log and Trace

AUTOSAR\_SWS\_DiagnosticLogAndTrace

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-11-6"></span>[7] Specification of Memory Mapping

<span id="page-11-8"></span>[9] Specification of Platform Types

<span id="page-11-1"></span>[2] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

<span id="page-12-0"></span>**1 Scope of this document**

of the AUTOSAR Run-time environment.

13 of 86

sure that at least one feasible implementations is possible.

The goal of AUTOSAR and of this document is to define the requirements and behavior

It is not within the remit of AUTOSAR to consider how the RTE is implemented but however all requirements and behavioral specifications are reviewed internally to en-

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-13-0"></span>**1.1 Document Conventions**

([\[1\]](#page-11-0)).

14 of 86

Traceability ([\[1\]](#page-11-0)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-14-0"></span>**2 Functional Overview**

the RTE is optimal for the ECU.

mapped.

15 of 86

basic software components including the OS.

The Run-Time Environment (RTE) is at the heart of the AUTOSAR ECU architecture. The RTE is the realization (for a particular ECU) of the interfaces of the AUTOSAR Virtual Function Bus (VFB) and thus provides the infrastructure services for communication between Application Software Components as well as facilitating access to

Application Software Components contain system software that is CPU and location independent. This means that, subject to constraints imposed by the system designer, an Application Software Component can be mapped to any available ECU during system configuration. The RTE is responsible for ensuring that components can communicate and that the system continues to function as expected wherever the components are

The RTE encompasses both the *variable elements* of the system infrastructure that arise from the different mappings of components to ECUs as well as *standardized* RTE services. The RTE is generated and/or configured for each ECU to ensure that

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-15-0"></span>**3 Requirements Tracing**

ments of these.

16 of 86

The following table references the requirements specified in [\[2\]](#page-11-1) and links to the fulfill-

**Requirement Description Satisfied by**

BSW data resolved after system start-up

ScheduleTables to an outside time source

transparent to the Software Components

— AUTOSAR CONFIDENTIAL —

<span id="page-15-3"></span>**[RS\_BRF\_00057]** AUTOSAR shall define a memory mapping

<span id="page-15-6"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public

<span id="page-15-5"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of configured

<span id="page-15-4"></span>**[RS\_BRF\_01160]** AUTOSAR shall support BSW distribution on multi-core MCUs

<span id="page-15-8"></span>**[RS\_BRF\_01216]** AUTOSAR OS shall support to synchronize

<span id="page-15-1"></span>**[RS\_BRF\_01240]** AUTOSAR OS shall support communication between OSApplications

<span id="page-15-9"></span>**[RS\_BRF\_01248]** AUTOSAR OS shall support to terminate and restart OSApplications

<span id="page-15-2"></span>**[RS\_BRF\_01316]** AUTOSAR RTE shall support data transformation

<span id="page-15-7"></span>**[RS\_BRF\_01304]** AUTOSAR RTE shall support broadcast communication

mechanism

symbols

AUTOSAR CP Release 4.3.1

[\[SRS\\_Rte\\_00169\]](#page-34-0) [\[SRS\\_Rte\\_00170\]](#page-34-1)

[\[SRS\\_Rte\\_00164\]](#page-49-0) [\[SRS\\_Rte\\_00165\]](#page-49-1) [\[SRS\\_Rte\\_00166\]](#page-49-2) [\[SRS\\_Rte\\_00167\]](#page-50-1) [\[SRS\\_Rte\\_00168\]](#page-71-3) [\[SRS\\_Rte\\_00252\]](#page-50-0)

[\[SRS\\_Rte\\_00191\]](#page-60-0) [\[SRS\\_Rte\\_00201\]](#page-60-1) [\[SRS\\_Rte\\_00202\]](#page-61-0) [\[SRS\\_Rte\\_00203\]](#page-81-2) [\[SRS\\_Rte\\_00204\]](#page-61-1) [\[SRS\\_Rte\\_00206\]](#page-61-2) [\[SRS\\_Rte\\_00207\]](#page-61-3) [\[SRS\\_Rte\\_00229\]](#page-40-2)

[\[SRS\\_Rte\\_00241\]](#page-36-1) [\[SRS\\_Rte\\_00242\]](#page-82-0) [\[SRS\\_Rte\\_00243\]](#page-41-0)

[\[SRS\\_Rte\\_00232\]](#page-62-2)

[\[SRS\\_Rte\\_00210\]](#page-20-0)

[\[SRS\\_Rte\\_00195\]](#page-83-3) [\[SRS\\_Rte\\_00196\]](#page-84-0) [\[SRS\\_Rte\\_00223\]](#page-84-1) [\[SRS\\_Rte\\_00224\]](#page-84-2)

[\[SRS\\_Rte\\_00179\]](#page-59-1) [\[SRS\\_Rte\\_00183\]](#page-81-0)

[\[SRS\\_Rte\\_00247\]](#page-66-0) [\[SRS\\_Rte\\_00248\]](#page-66-1) [\[SRS\\_Rte\\_00249\]](#page-67-1) [\[SRS\\_Rte\\_00250\]](#page-67-2) [\[SRS\\_Rte\\_00251\]](#page-23-1) [\[SRS\\_Rte\\_00253\]](#page-67-0)

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-16-0"></span>**[RS\_BRF\_01320]** AUTOSAR RTE shall schedule SWC and BSW

<span id="page-16-6"></span>**[RS\_BRF\_01328]** AUTOSAR RTE shall support scheduling of

<span id="page-16-1"></span>**[RS\_BRF\_01376]** AUTOSAR RTE shall support automatic re-scaling

<span id="page-16-10"></span>**[RS\_BRF\_01393]** AUTOSAR RTE shall support a bypass selectable after generation of an ECU image

<span id="page-16-11"></span>**[RS\_BRF\_01394]** AUTOSAR shall support a memory interface for RTE-managed buffer access

<span id="page-16-3"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall support mapping

fixed size and dynamic size signals

<span id="page-16-7"></span>**[RS\_BRF\_01568]** AUTOSAR communication stack shall support

<span id="page-16-8"></span>**[RS\_BRF\_01616]** AUTOSAR communication shall support initial values for signals

dedicated optimized module

<span id="page-16-4"></span>**[RS\_BRF\_01816]** AUTOSAR non-volatile memory functionality shall

<span id="page-16-2"></span>**[RS\_BRF\_01649]** AUTOSAR communication shall support

blocks

17 of 86

of signals into transferrable protocol data units

communication of large and dynamic data in a

organize persistent data based on logical memory

— AUTOSAR CONFIDENTIAL —

<span id="page-16-5"></span>**[RS\_BRF\_01384]** AUTOSAR RTE shall support automatic range

checks of data

<span id="page-16-9"></span>**[RS\_BRF\_01392]** AUTOSAR RTE shall support a bypass implementation

executable entities on defined events

and conversion of port data elements

modules

AUTOSAR CP Release 4.3.1

[\[SRS\\_Rte\\_00049\]](#page-19-1) [\[SRS\\_Rte\\_00116\]](#page-83-1) [\[SRS\\_Rte\\_00211\]](#page-36-3) [\[SRS\\_Rte\\_00212\]](#page-37-0) [\[SRS\\_Rte\\_00213\]](#page-37-1) [\[SRS\\_Rte\\_00214\]](#page-37-2) [\[SRS\\_Rte\\_00215\]](#page-37-3) [\[SRS\\_Rte\\_00216\]](#page-38-0) [\[SRS\\_Rte\\_00217\]](#page-39-0) [\[SRS\\_Rte\\_00218\]](#page-39-1) [\[SRS\\_Rte\\_00219\]](#page-39-2) [\[SRS\\_Rte\\_00220\]](#page-39-3) [\[SRS\\_Rte\\_00221\]](#page-40-0) [\[SRS\\_Rte\\_00222\]](#page-40-1) [\[SRS\\_Rte\\_00229\]](#page-40-2) [\[SRS\\_Rte\\_00230\]](#page-38-1)

[\[SRS\\_Rte\\_00162\]](#page-46-2) [\[SRS\\_Rte\\_00163\]](#page-47-1) [\[SRS\\_Rte\\_00216\]](#page-38-0) [\[SRS\\_Rte\\_00230\]](#page-38-1) [\[SRS\\_Rte\\_00235\]](#page-47-0)

[\[SRS\\_Rte\\_00181\]](#page-22-1) [\[SRS\\_Rte\\_00182\]](#page-31-1)

[\[SRS\\_Rte\\_00180\]](#page-31-0)

[\[SRS\\_Rte\\_00244\]](#page-63-2)

[\[SRS\\_Rte\\_00254\]](#page-63-0) [\[SRS\\_Rte\\_00255\]](#page-63-1) [\[SRS\\_Rte\\_00256\]](#page-64-0) [\[SRS\\_Rte\\_00257\]](#page-64-1) [\[SRS\\_Rte\\_00258\]](#page-65-0) [\[SRS\\_Rte\\_00259\]](#page-65-1) [\[SRS\\_Rte\\_00260\]](#page-65-2)

[\[SRS\\_Rte\\_00255\]](#page-63-1) [\[SRS\\_Rte\\_00256\]](#page-64-0) [\[SRS\\_Rte\\_00257\]](#page-64-1) [\[SRS\\_Rte\\_00258\]](#page-65-0) [\[SRS\\_Rte\\_00259\]](#page-65-1) [\[SRS\\_Rte\\_00260\]](#page-65-2)

[\[SRS\\_Rte\\_00251\]](#page-23-1)

[\[SRS\\_Rte\\_00190\]](#page-53-2)

[\[SRS\\_Rte\\_00184\]](#page-59-2)

[\[SRS\\_Rte\\_00246\]](#page-23-0)

[\[SRS\\_Rte\\_00176\]](#page-30-2) [\[SRS\\_Rte\\_00177\]](#page-35-0) [\[SRS\\_Rte\\_00178\]](#page-59-0) [\[SRS\\_Rte\\_00228\]](#page-35-1) [\[SRS\\_Rte\\_00245\]](#page-36-0)

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-17-0"></span>**[RS\_BRF\_02056]** AUTOSAR OS shall support timing protection [\[SRS\\_Rte\\_00193\]](#page-19-2)

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-17-1"></span>**[RS\_BRF\_02272]** AUTOSAR shall offer tracing of application software behavior

18 of 86

AUTOSAR CP Release 4.3.1

[\[SRS\\_Rte\\_00003\]](#page-69-0) [\[SRS\\_Rte\\_00004\]](#page-69-1) [\[SRS\\_Rte\\_00005\]](#page-68-0) [\[SRS\\_Rte\\_00008\]](#page-68-3) [\[SRS\\_Rte\\_00045\]](#page-68-2) [\[SRS\\_Rte\\_00192\]](#page-68-4)

<span id="page-18-1"></span>**4 Requirements on RTE**

<span id="page-18-2"></span>**4.1 Functional Requirements**

<span id="page-18-3"></span>**4.1.1 Interaction with AUTOSAR OS**

**[SRS\_Rte\_00020] Access to OS** d

*Dependencies:* [\[SRS\\_Rte\\_00025\]](#page-47-2)

service interface.

Components.

**[SRS\_Rte\_00099] Decoupling of interrupts** d

periods of time.

Software Components.

be propagated to the RTE.

<span id="page-18-0"></span>*ized interface*.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

19 of 86

*Type:* valid

*Dependencies:* –

<span id="page-18-4"></span>c*()*

*Type:* valid

The requirements in this section all concern how the RTE interacts with the AUTOSAR OS. The AUTOSAR ECU architecture defines all interactions to occur over a *standard-*

available for AUTOSAR Software Components directly.

OS tasks is not made visible to the application.

Specification of the Virtual Functional Bus [\[3\]](#page-11-2)

therefore there can be no direct interaction.

The RTE shall abstract the features of Os from AUTOSAR Software Components. Only the access to the service interface of the RTE shall be

The Application Software Components are intended to be Os independent and therefore should not access any particular Os function directly, except for the

For example, the RTE uses task-based functionality (tasks, resources, events, .) to provide Runnable Entity functionality to the application. The existence of

The Os offers a standardized interface. This interface is accessed by Software Components only via the RTE API and hence access is controlled by the RTE. The Os offers a service interface. This is directly accessible by the Software

The AUTOSAR ECU architecture defines a standardized interface for the OS and an AUTOSAR interface for Application Software Components and

The RTE shall not permit interrupt context to be propagated to Application

To ensure low latency times and determinism, the interrupt context may have to

If Application Software Components were able to execute within an interrupt context they would be able to block the system schedule for unacceptably long

In this requirement, blocking meant to indicate that the RTE shall not suspend (Running->Waiting) the thread of control executing the callback. It is not meant

Document ID 083: AUTOSAR\_SRS\_RTE

*Use Case:* The RTE 'intercepts' interrupts and enables a Runnable Entity to handle the

— AUTOSAR CONFIDENTIAL —

Specification of the Virtual Functional Bus [\[3\]](#page-11-2)

to indicate that the thread cannot be pre-empted. i.e. blocking is "suspended" but not "pre-empted"

notification. The Runnable Entity executes in the context of a task.

When partitioning is in use, the RTE generator shall reject configurations where the Runnable Entities of one Software Component instance are not assigned to

All objects (e.g. resources, alarms) which belong to one OS-Application have access to each other - the OS will kill tasks that attempt direct access without

Efficient access is required - if mapped to different OS applications then the RTE would be required to implement the protection mode switches which would

Where memory protection is used the tasks mapped for a component instance form a single OS Application - this permits intra-component interactions to

The RTE generator shall construct task bodies to execute Runnable Entities and Basic Software Schedulable Entities in a form suitable for the AUTOSAR

The SW-Component description declares the Runnable Entities present in a component. The Basic Software Module description declares the Basic

The mapping of Runnable Entities and Basic Software Schedulable Entities to tasks forms part of the input to the generator. Automatic mapping is too complex a task (and insufficient data is present in the input) to be considered

Runnable Entities and Basic Software Schedulable Entities in a sequence

• tasks with support for interlaced execution of Runnable Entites and

Document ID 083: AUTOSAR\_SRS\_RTE

OS - this will typically be as a function exported with C linkage.

Software Schedulable Entities present in a BSW Module.

c*()*

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00018\]](#page-48-1)

*Dependencies:* [\[SRS\\_Rte\\_00219\]](#page-39-2)

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

20 of 86

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

*Type:* valid

<span id="page-19-1"></span>c*()*

<span id="page-19-0"></span>**[SRS\_Rte\_00036] Assignment to OS Applications** d

tasks within the same OS-Application.

have a significant impact on efficiency.

occur with minimum overhead.

as part of AUTOSAR at this stage.

• tasks with only Runnable Entities

<span id="page-19-2"></span>**[SRS\_Rte\_00193] Support for Runnable Entity execution chaining** d

Basic Software Schedulable Entities

• tasks with only Basic Software Schedulable Entities.

— AUTOSAR CONFIDENTIAL —

mapped to the same task. It is possible to provide

**[SRS\_Rte\_00049] Construction of task bodies** d

being mapped to the same OS application.

The RTE Generator shall allow Runnable Entity monitoring by mapping of the monitored Runnable Entities to one or several OS Tasks and - in case of the

In order to monitor the execution time of Runnable Entities per individual (or several) Runnable Entity, the mechanism of task chaining shall be used so the

The RTE shall be able to activate (chain) the execution of the chained tasks in

Runnable Entities which are configured to be executed sequentially in one OS

execution time monitoring on a fine grained level (individual Runnable Entity or

RTE shall support the communication between Software Component instance that are allocated to different OS applications, where different OS applications

As Software Component instances from different OS applications may be located on different cores and different memory partitions, the communication between them may require the use of dedicated communication and signaling methods like the use of a Cross OS Application Communication Module.

may be located on different memory partitions and/or cores.

The requirements in this section all concern how the RTE interacts with the AUTOSAR COM. The AUTOSAR ECU architecture defines all interaction to occur over a *stan-*

*Description:* The RTE generator shall ensure that signals for which an INIT\_VALUE is

*Rationale:* Data can be read before COM or Efficient COM for large data has provided a

— AUTOSAR CONFIDENTIAL —

first value and applications should be prevented from reading uninitialized data.

Document ID 083: AUTOSAR\_SRS\_RTE

Task shall be able to be spilt to several OS Tasks in order to apply OS

To get the same behavior the chain task mechanism shall be applied.

usage of several OS Tasks - chain the execution of these OS Tasks.

monitoring can be implemented using OS Task monitoring.

order to get the desired Runnable Entity execution order.

several Runnable Entities).

*Use Case:* Multi core support, memory partitioning support

**[SRS\_Rte\_00210] Support for inter OS application communication** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Material:* –

c*[\(RS\\_BRF\\_01240\)](#page-15-1)*

<span id="page-20-2"></span>*dardized interface*.

21 of 86

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-20-0"></span>c*[\(RS\\_BRF\\_02056\)](#page-17-0)*

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00011\]](#page-23-3)

<span id="page-20-1"></span>**4.1.2 Interaction with AUTOSAR COM**

**[SRS\_Rte\_00068] Signal initial values** d

specified are initialized.

The INVALIDATE attribute can be used in conjunction with an INIT\_VALUE to indicate to an Application Software Component that no data has been received

The RTE generator shall include run-time checks for monitoring timeouts

When synchronous intra-task client server communication is optimized to a direct function call, no timeout can occur though clients can still be written to expect a timeout were the configuration to change. Therefore this requirement does not apply when the synchronous client server call is optimized to a direct

Specification of the Virtual Functional Bus [\[3\]](#page-11-2) - timeouts are required within components to prevent infinite blocking and thus apply both to inter-ECU communication (that uses COM or Efficient COM for large data) and intra-ECU communication (that may or may not use COM or Efficient COM for large data).

The RTE shall ensure that the transmission and reception of data elements (regardless whether they are simple or composite), and all arguments of a

Where a parameter is passed by reference rather than by value the RTE is forced to rely on the component not modifying the target of the reference while

This should not be read as requiring COM to treat the transmission as atomic it (or a lower layer in the COM stack) shall remain free to split across multiple

Elements of a record cannot be handled separately by the Application Software Component but, instead, the whole record should be treated as a single atomic

Document ID 083: AUTOSAR\_SRS\_RTE

(network) frames as long as the split is not visible to the RTE.

— AUTOSAR CONFIDENTIAL —

specified in the ECU Configuration for blocking communication.

*Use Case:* A Runnable Entity performs a blocking "read" of a data item. A blocking read will wait forever if no data arrives unless a timeout is applied.

single RTE operation are treated as atomic units.

the parameter is in use by the RTE.

[\[SRS\\_Rte\\_00032\]](#page-27-2) - data consistency.

Specification of the Virtual Functional Bus [\[3\]](#page-11-2)

Software Component Template [\[4\]](#page-11-3)

since COM or Efficient COM for large data or the RTE started.

The INVALIDATE attribute shall be initialized too.

*Dependencies:*

*Supporting*

*Description:*

*Supporting Material:*

*Description:*

*Type:* valid

*Rationale:* –

unit.

*Dependencies:*

*Use Case:*

*Supporting Material:*

<span id="page-21-2"></span>c*()*

22 of 86

c*()*

c*()*

*Use Case:* –

*Type:* valid

[\[SRS\\_Rte\\_00108\]](#page-74-0)

*Material:* Specification of the Virtual Functional Bus [\[3\]](#page-11-2)

<span id="page-21-0"></span>**[SRS\_Rte\_00069] Communication timeouts** d

function call. *Rationale:* Prevent infinite blocking of receivers.

<span id="page-21-1"></span>**[SRS\_Rte\_00073] Atomic transport of Data Elements** d

*Dependencies:* [\[SRS\\_Rte\\_00147\]](#page-76-1)

The RTE shall define and implement the protocol (e.g. message sequences)

channels then both RTEs shall implement the same mapping to be compatible.

[\[SRS\\_Rte\\_00091\]](#page-22-0) - common protocol for COM or Efficient COM for large data

The RTE shall use a common format for transmitting/receiving data elements or parameters of operations between ECUs. On transmission the (target specific) signal data shall be converted to the common format and the reverse operation

It shall be possible to exchange record types between components written in

The RTE is responsible for ensuring that data elements or parameters of operations (e.g. records, parameter lists, .) can be sent between ECUs. Since each ECU may define signals differently in memory a straight transmission cannot be performed and, instead, the sender shall convert the data elements or parameters to a common format before transmission and the reverse

A common communication protocol enables RTEs from different vendors to

The RTE shall generate conversion routines - when configured - for different data types for data elements used in sender-receiver communication within one ECU (high resolution) and data elements used between ECUs (low resolution) to save serial data link bandwidth and non-productive development work.

Document ID 083: AUTOSAR\_SRS\_RTE

transformation shall be performed by the receiving RTE.

*Dependencies:* [\[SRS\\_Rte\\_00082\]](#page-21-2) - defines common message sequence for client-server.

<span id="page-22-1"></span>**[SRS\_Rte\_00181] Conversion between internal and network data types** d

The term "Marshalling" is used synonymously to "Serialization".

— AUTOSAR CONFIDENTIAL —

For communication mechanisms that are not directly provided by the AUTOSAR COM layer (e.g. client-server communication) a standardized protocol that is implemented by every AUTOSAR RTE has to be defined.

**[SRS\_Rte\_00082] Standardized communication protocol** d

for inter-ECU client-server communication.

*Rationale:* This ensures that RTEs of different vendors are interoperable.

*Use Case:* If C/S is mapped to paired COM or Efficient COM for large data message

*Type:* valid

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00062\]](#page-33-3)

transmissions.

performed on reception.

different programming languages.

Software Component Template [\[4\]](#page-11-3)

*Rationale:* Save bandwidth in inter-ECU communication.

<span id="page-22-0"></span>**[SRS\_Rte\_00091] Inter-ECU Marshalling** d

interoperate.

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

23 of 86

c*()*

*Use Case:* –

*Type:* valid

*Dependencies:* –

c*()*

Within one ECU the SWCs want to use data types with high resolutions in computations to get a small epsilon (computational deviation). When the same

representation on the sender side (with loss of precision). On the receiver side

An ECU has many Signals of large and dynamic size. The usage of Efficient COM for large data will save resources in the communication stack (e.g.

Another ECU has only large and dynamic signals being transmitted on request.

The AUTOSAR transformer chain provides means to serialize composite data into a uint8-array representation. This serialized uint8-array shall be passed as

data is transported to another ECU it is converted into the network

*Description:* RTE shall support more than one Interaction layer module. Currently COM and

This ECU may omit COM if no use case out of COM is needed.

*Description:* The Rte shall use the uint8-array API to pass the serialized representation of a

*Use Case:* Usage of transformer with Com-based serialization and Com Interaction to enable the communication with a fixed communication matrix.

Includes Application Software Components, sensor components and actuator compo-

**[SRS\_Rte\_00011] Support for multiple Application Software Component in-**

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* Besides the "traditional" COM a lean module shall be supported giving the option to omit either of them in case they are not needed.

the data is converted back to the original type.

Efficient COM for large data are supported.

<span id="page-23-1"></span>**[SRS\_Rte\_00251] Array based signal group handling with Com** d

composite data to COM when this configured.

<span id="page-23-0"></span>**[SRS\_Rte\_00246] Support of Efficient COM for large data** d

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_BRF\\_01376\)](#page-16-1)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01649\)](#page-16-2)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01316,](#page-15-2) [RS\\_BRF\\_01560\)](#page-16-3)*

buffers).

one entity to COM.

<span id="page-23-2"></span>**4.1.3 Interaction with Application Software Components**

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

<span id="page-23-3"></span>nents.

24 of 86

**stances.** d

The RTE shall support multiple instances of the same

*Rationale:* Repetition of the same Application Software Component type on an ECU to

which is instantiated four times in a vehicle.

<span id="page-24-1"></span>**[SRS\_Rte\_00012] Multiple instantiated AUTOSAR software components deliv-**

duplication. This depends on the implementation of the RTE.

Application/Sensor/Actuator Software Component type mapped to the same

Name space - rules for "instantiating" an application / sensor / actuator have to

• Having one Application Software Component type for the window lifter

• Homogenous SW redundancy is a basic/simple solution for increasing

The RTE generator shall implement multiple instantiations (delivered as binary code) of the AUTOSAR software component type (on the same ECU) through sharing the same Application Software Component code for all instances. Source code deliverables can be instantiated either by code sharing or code

3) Cannot modify binary-code software components and therefore all instances

Code that is to be shared between instances should be re-entrant because of the pre-emptive environment it which it will run. Re-entrant code is indicated by the "supportsMultipleInstantiation" flag in the software component description.

The RTE shall provide per-instance memory to Application Software

— AUTOSAR CONFIDENTIAL —

Components, where each Application Software Component instance has its own copy of memory, not shared with other instances of the same Application

Document ID 083: AUTOSAR\_SRS\_RTE

*Type:* valid

ECU.

be defined. [\[SRS\\_Rte\\_00210\]](#page-20-0)

*Material:* Software Component Template [\[4\]](#page-11-3)

1) VFB metamodel.

2) Requirement to minimise code space.

must use the same object-code.

Software Component Template [\[4\]](#page-11-3)

Software Component type.

**ered as binary code shall share code** d

*Dependencies:* [\[SRS\\_Rte\\_00133\]](#page-30-0)

**[SRS\_Rte\_00013] Per-instance memory** d

promote component reuse.

fault tolerance.

*Description:*

*Dependencies:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

25 of 86

<span id="page-24-0"></span>c*()*

*Use Case:* –

*Type:* valid

*Type:* valid

c*()*

Require variables with lifetime greater than that of a Runnable Entity but remain protected from different instances of the same Software Component type. RTE shall not provide memory shared between instances of an Application

The RTE generator shall instantiate each per-instance memory section of a software component according to the attributes given in its software component

The instantiation of per-instance memory shall be either derived from input information or instantiated automatically by the RTE generator (where such information is not available). In the latter case the address of the per-instance memory is assigned by the RTE generator and therefore is not subject to

The per-instance memory presented as input to the RTE generator shall be

The RTE generator shall ensure that the compiler can detect (and reject)

rejecting invalid APIs (i.e. calls to an unknown port at compile time).

— AUTOSAR CONFIDENTIAL —

The RTE generator is required to reject "invalid" configurations, part of this is

The component description defines the names of the ports that a component "requires" and "provides" and the associated interfaces. The RTE generator

For example, consider a component that has a Port 'p1' with a data items 'a' and 'b'. In this case, the RTE generator will only create an API for the send of data items 'a' and 'b'. Thus an attempt by the component to send any invalid data item, e.g. 'c' on the interface shall be detected by the compiler and a

Document ID 083: AUTOSAR\_SRS\_RTE

Software Component type.

<span id="page-25-0"></span>**[SRS\_Rte\_00077] Instantiation of per-instance memory** d

control by the system integrator. *Rationale:* Required by the Software Component Template

Software Component Template [\[4\]](#page-11-3)

access to undefined RTE API calls.

can then define only the valid API calls.

<span id="page-25-1"></span>**[SRS\_Rte\_00017] Rejection of inconsistent component implementations** d

*Material:* Software Component Template [\[4\]](#page-11-3)

description.

*Use Case:* RAM mirror from NVRAMManager.

warning issued.

*Material:* Software Component Template [\[4\]](#page-11-3)

uniquely identifiable.

Also required for multiple instance support. *Dependencies:* [\[SRS\\_Rte\\_00075\]](#page-73-0) - API for accessing per-instance memory

*Rationale:*

*Supporting*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting*

<span id="page-25-2"></span>c*()*

26 of 86

c*()*

c*()*

*Use Case:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Rationale:* – *Dependencies:* –

**[SRS\_Rte\_00134] Runnable Entity categories supported by the RTE** d

read/write is also allowed.

*Rationale:* Support several kinds of runnable entity implementation kinds.

[\[SRS\\_Rte\\_00098\]](#page-55-0) - Explicit transmission.

*Dependencies:* [\[SRS\\_Rte\\_00128\]](#page-55-2), [\[SRS\\_Rte\\_00129\]](#page-55-1) - Implicit reception and transmission.

*Use Case:* It is easier to reason about time behavior for category 1a Runnable Entities that

*Description:* The RTE shall start/resume a Runnable Entity according to the RTEEvents to

Entities is based on the RTEEvent model [\[4\]](#page-11-3).

do not invoke RTE API calls that (may) not execute in constant time.

Activations of Runnable Entities due to arrival of data from other components, invocation of operations of one port or time based execution of Runnable

Cyclic, time based activation of Runnable Entities; activation of a Runnable Entity due to the arrival of data using the sender-receiver communication

The RTE shall allow the configuration of a debounce start time of Runnable Entities to avoid the same Runnable Entity being executed shortly after each

In case several RTE Events occur within a short time interval there shall only be a limited amount of executions of the Runnable Entity. It shall be possible to define a minimum time which in which all activations are noticed, but the

Document ID 083: AUTOSAR\_SRS\_RTE

Runnable Entity will start only after that period has passed.

— AUTOSAR CONFIDENTIAL —

blocking behavior.

*Material:* Software Component Template [\[4\]](#page-11-3)

<span id="page-26-1"></span>**[SRS\_Rte\_00072] Activation of Runnable Entities** d

which it is linked.

*Dependencies:* [\[SRS\\_Rte\\_00160\]](#page-26-0), [\[SRS\\_Rte\\_00161\]](#page-27-0)

pattern.

other.

*Dependencies:* [\[SRS\\_Rte\\_00072\]](#page-26-1)

*Material:* Software Component Template [\[4\]](#page-11-3)

<span id="page-26-0"></span>**[SRS\_Rte\_00160] Debounced start of Runnable Entities** d

Runnable Entity category:

The RTE shall support the Runnable Entity categories 1a, 1b and 2

• 1a) The Runnable Entity is only allowed to use implicit reading (DataReadAccess) and writing (DataWriteAcess). A category 1a Runnable Entity cannot block and cannot use explicit read/write.

• 1b) The Runnable Entity can use explicit reading and writing

• 2) The Runnable Entity may use explicit reading/writing including

(DataReadAccess). A category 1b Runnable Entity cannot block. Implicit

*Type:* valid

*Description:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

27 of 86

c*()*

*Type:* valid

*Type:* valid

c*()*

Runnable Entities being activated with along timing period and additionally activated on several DataReceivedEvents. If the Runnable Entity has just been executed the RTE shall wait for the defined period until the Runnable Entity is

In order to allows optimizations in the scheduling (smooth cpu load, mapping of Runnable Entities with different periods in the same task to avoid data sharing, etc.), the RTE has to handle the activation offset information from a task shared

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

c*()*

c*()*

*Material:* –

*Type:* valid

*Use Case:* –

*Material:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Supporting*

<span id="page-27-2"></span>c*()*

28 of 86

*Dependencies:* [\[SRS\\_Rte\\_00072\]](#page-26-1)

executed again.

<span id="page-27-1"></span>**[SRS\_Rte\_00031] Multiple Runnable Entities** d

**[SRS\_Rte\_00032] Data consistency mechanisms** d

type.

*Material:* VFB Metamodel

<span id="page-27-0"></span>**[SRS\_Rte\_00161] Activation offset of Runnable Entities** d

*Description:* The RTE shall allow the definition of an activation offset of Runnable Entites.

*Description:* The RTE shall support multiple Runnable Entities in one Software Component

*Rationale:* Runnable Entities are used for servers, receivers, feedback, . etc and therefore each component can have many Runnable Entities.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

reference point for time trigger Runnable Entites.

The RTE shall support one or more mechanism for ensuring data consistency

No direct access to data 'outside' the component instance is possible within

The scope of the mechanism (e.g. exclusive area) shall be all Runnable Entities (that statically specify the same exclusive area - RTE\_IN004) in the software component instance. If consistency between component instances is required then an additional software component can be created to provide

A side effect of a data consistency mechanism may be to prevent other Runnable Entities in different component instances from executing, for

Multiple Runnable Entities can be active within an Application Software Component and therefore a mechanism shall exist to prevent concurrency conflicts. An Application Software Component cannot access the OS directly

An Application Software component, which server function is concurrently called by several clients: in this case multiple executions of runnable entities (associated to each call, supporting "canBeInvokedConcurrently") usually need

To permit an exclusive area to affect all instances of a software component type would be incorrect since component instances are independent and would also open a non-AUTOSAR communication channel between the components. Note: The APIs using in this requirement that are mentioned are only examples of how the APIs may look like - the API presented in the SWS is subject to

The RTE shall support exclusive areas where a Runnable Entity or a Basic Software Schedulable Entity is declared as "running inside" the Exclusive Area. All Runnable Entities in a SW-Component or Basic Software Schedulable Entities that specify the same "runs inside" Exclusive Area shall be scheduled non preemptively with respect to other Runnable Entities respectively Basic

SW-Component template and Basic Software Module Description template that certain Exclusive Areas can be defined that are automatically entered whenever

Document ID 083: AUTOSAR\_SRS\_RTE

example, the RTE may lock out all interrupts for a short period of time. However this is not deemed to be an illegal (non-AUTOSAR) communication channel since the set of affected Runnable Entities is not defined and therefore cannot

within an Application Software Component instance.

appropriate access semantics to the encapsulated data.

and therefore the RTE shall provide the mechanism.

Exclusive areas are an example of a mechanism suitable, e.g.:

<span id="page-28-0"></span>**[SRS\_Rte\_00046] Support for "Executable Entity runs inside" Exclusive Areas** d

"Runs inside" Exclusive Areas satisfies the requirement from the

— AUTOSAR CONFIDENTIAL —

a Executable Entity is invoked by the RTE / Basic Software Scheduler.

be relied upon by a component author.

void RTERunnable\_a(RTEInstance self)

VFB Requirements (VFB\_C60, Sched70)

Software Schedulable Entities in the set.

RTEEnter\_<region>(self); /\* read-modify-write data \*/ RTEExit\_<region>(self);

to access shared data.

AUTOSAR.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

29 of 86

*Type:* valid

c*()*

*Dependencies:* –

} .

change.

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-27-2)

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-27-2)

during activation.

Runnable Entities.

*Material:* SW-Component Template [\[4\]](#page-11-3)

them).

configurable.

SW-Component Template [\[4\]](#page-11-3)

<span id="page-29-0"></span>**[SRS\_Rte\_00142] Support for InterRunnableVariables** d

The RTE shall support InterRunnableVariables.

implement the "variable copies" strategy.

<span id="page-29-1"></span>**[SRS\_Rte\_00033] Serialized execution of Server Runnable Entities** d

A Software Component shall be able to declare one or more InterRunnableVariables used for data consistency purposes. An

Software Component instance access the same data item.

Runnable Entity accesses to the one original data item.

InterRunnableVariable is use when several Runnable Entities of the same

InterRunnableVariables are used to store data item copies to avoid concurrent

InterRunnableVariables satisfy the requirement from the software component template that certain InterRunnableVariables can be defined that can be accessed by Runnable Entities of same software component instance to

Data item write access by Runnable Entity in 10ms task. Several data item read accesses by Runnable Entity in 50ms task. 50ms task can be preempted by 10ms task. Data inconsistency can be prevented if Runnable Entity in 50ms task gets a copy of the original data in an InterRunnableVariable to work on

The RTE shall support serialized and non-serialized execution of Server

The RTE shall complete the processing of one serialized service request

The serialization is applied on the service level, so one server can handle multiple service calls concurrently (this implies that the service's Runnable Entities are mapped to different tasks and there is no shared data between

If serialization is supported by a server and how big the actual queue is shall be

A serialized server only accepts and processes requests atomically and thus avoids potential conflicting concurrent access. Invocation of the server's Runnable Entity shall be encapsulated within an exclusive area when

The NVRAM Manager is capable of handling multiple requests. If for each stored data item there is a separate port generated during configuration the

Document ID 083: AUTOSAR\_SRS\_RTE

before it accepts and dispatches the next request for that server.

simultaneous intra-ECU and inter-ECU execution is possible.

— AUTOSAR CONFIDENTIAL —

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-27-2) - Per-instance scope of exclusive areas. [\[SRS\\_Rte\\_00110\]](#page-75-0) - Support for buffering.

generic serialization mechanism works fine.

BSWMD Template [\[5\]](#page-11-4)

*Use Case:* –

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

30 of 86

*Type:* valid

c*()*

c*()*

The execution of a server is independent of how it is invoked, in particular, whether the call is synchronous or asynchronous is a property of the client and

This requirement explicitly enforces strict serialization of Server Runnable Entities. An RTE generator can optimize a client/server call to a direct function call only if serialization is maintained. This can be done through the insertion of

RTE has to allow and support the concurrent invocation of a Runnable Entity (means several activations of same Runnable Entity at same time) for those Runnable Entities whose attribute "canBeInvokedConcurrently" is set to TRUE. The RTE generator shall reject input configurations requiring several concurrent activations of a Runnable Entity when the attribute "canBeInvokedConcurrently"

Note that this is independent of the Runnable Entities ability to be multiple

ModeDisablingDependency is the only mean by which AUTOSAR allows to

ModeSwitchEvent allows to trigger Runnable Entities on the transitions

different communication modes (telling, whether the SW-C can expect the

Document ID 083: AUTOSAR\_SRS\_RTE

define sets of Runnable Entities that run only in certain modes.

*Use Case:* Direct client-server calls implementation with Runnable Entity implemented as

a server. E.g. needed for Basic-SW services.

*Description:* The RTE shall implement the functionality of ModeSwitchEvent and

communication partners of the ports to be available).

*Description:* Several Application Software Components shall be able to access the same data - through ports - defined in NvBlockComponentType.

— AUTOSAR CONFIDENTIAL —

ModeDisablingDependency.

Initialization and finalization phases,

Software Component Template [\[4\]](#page-11-3) Requirements on Mode Management [\[6\]](#page-11-5)

between modes.

<span id="page-30-2"></span>**[SRS\_Rte\_00176] Sharing of NVRAM data** d

Use cases are, e.g.:

*Supporting Material:*

*Description:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* valid

c*()*

31 of 86

<span id="page-30-1"></span>c*()*

*Type:* valid

c*()*

not the server.

resource locks or other mechanisms.

<span id="page-30-0"></span>**[SRS\_Rte\_00133] Concurrent invocation of Runnable Entities** d

of the Runnable Entity is set to FALSE.

*Rationale:* Requirement from SwCT Runnable Entities description

instantiated or not.

*Material:* Software Component Template [\[4\]](#page-11-3)

*Dependencies:* [\[SRS\\_Rte\\_00012\]](#page-24-1)

**[SRS\_Rte\_00143] Mode Switches** d

*Dependencies:* [\[SRS\\_Rte\\_00144\]](#page-48-0)

*Type:* valid

This permits to lower the amount of NVRAM needed on an ECU and to avoid

Provide functionality in the RTE to enable checking the ranges of data element

If configured during ECU Configuration a violation shall be reported to the DET.

For debugging it is useful to check whether SWCs sending data do provide the data within the specified ranges. In case there is a violation a Development

For integration of SW-Components from different providers the check of the

Even when a SW-Component specifies in the PortInterface that a certain DataElementPrototype value shall be within 0-100 it is technically possible to send a value of 110. The RTE shall be able to check for such range violations. Range check on sender/client side: No propagation of illegal values through the RTE (local and remote). Reaction in case of error: "Out Of Bounds" error code

Range check on receiver/server side: Protection against reception of out of bounds values on the receiver side (assuming the sender has not already checked). Reaction in case of error: "Out Of Bounds" error code in the status

When explicitly specified, the RTE shall support the connection of ports whose interfaces have incompatible data types or incompatible data semantics

sender/server side and the receiver/client side to allow automatic re-scaling in the RTE. A deterministic generation of the re-scaling shall be supported by the

Dedicated connector needs to be modeled on VFB level, and based on that the RTE generator has to create the adapter. The RTE generator is not allowed to

Document ID 083: AUTOSAR\_SRS\_RTE

The RTE shall allow specifying the scaling of signals for ports on the

If specified at SW-Component level a violation shall be reported to the SW-Component and a correction strategy shall be implemented.

duplication of data and the maintenance of this duplicated data in the

engineering processes.

Reduce NVRAM usage.

Error may be raised.

in the status value.

<span id="page-31-1"></span>**[SRS\_Rte\_00182] Self Scaling Signals at Port Interfaces** d

do it completely on its own.

according to the compatibility rules of the SWC-T.

RTE generator independent of its implementation.

— AUTOSAR CONFIDENTIAL —

value.

<span id="page-31-0"></span>**[SRS\_Rte\_00180] DataSemantics range check during runtime** d

values for both S/R and C/S communication.

actual contract is needed in order to detect violations.

*Use Case:* Reuse of common parameters.

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

32 of 86

*Material:* –

c*[\(RS\\_BRF\\_01384\)](#page-16-5)*

*Type:* valid

*Dependencies:* –

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01816\)](#page-16-4)*

*Type:* valid

Avoid writing SWC glue code to interface two different SWCs conversion code

COMPU-METHOD). Hence, no recalculation of signal resolution in the affected

In order to allow deterministic generation of the re-scaling code additional input information might be need to specify the details of the desired re-scaling.

In diagnostics the resolution of signals has to be provided as specified in the ISO document for OBDII (e.g. engine speed). If the RTE could provide these

For the re-scaling of LINEAR to LINEAR data an optional/alternative call-out function from the RTE might be utilized in order to support deterministic

The RTE shall support that ports are connected which are typed by different ModeSwitchInterfaces and where the ModeDeclarationGroupPrototype of the provide port are typed by ModeDeclarationGroup which ModeDeclarations are mapped to ModeDeclarations of the require port. Hereby the number of ModeDeclarations of the require port might be different than the number of

Receiving Software Component has to be connected to a Mode Manager providing a ModeDeclarationGroup with different ModeDeclaration than the

In the case that Software Component is reused scenarios happens that the ModeDeclarationGroup used by the ModeManager is incompatible to the

A) the ModeManager is basically able to differentiate sub-states more fin grained as it is required by the generic ModeUser. But due to the definition of the mode communication it is not possible to use two Mode Switch Ports at the

B) the generic Mode User is basically able to support additionally modes which

Document ID 083: AUTOSAR\_SRS\_RTE

Mode Manager because this would lead to two independent and

— AUTOSAR CONFIDENTIAL —

signals in the correct resolution the SWC is not required to do this

provided by the integrator / sub-system designer (e.g. using a

SWCs is necessary.

re-calculation.

conversion formula specification.

<span id="page-32-0"></span>**[SRS\_Rte\_00236] Support for ModeInterfaceMapping** d

ModeDeclarations of the provide port.

*Rationale:* Mode Manager and mode User are designed independently from each other.

ModeDeclarationGroup used by the ModeUser.

unsynchronized ModeMachineInstances in the RTE.

are not used by all Mode Manager.

<span id="page-32-1"></span>**[SRS\_Rte\_00237] Time recurrent activation of Runnable Entities** d

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

c*()*

33 of 86

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01376\)](#page-16-1)*

*Type:* valid

*Dependencies:* –

user.

For instance

The RTE shall support the time recurrent activation of Runnable Entities. The applicable time period shall be definable by the software component type and

be overwriteable per component instance.

*Rationale:* Support closed loop controllers with different time base

<span id="page-33-0"></span>**[SRS\_Rte\_00152] Support for port-defined argument values** d

infrastructural basic software.

*Use Case:* Access of a SW-C to the NVRAM Manager.

<span id="page-33-2"></span>**[SRS\_Rte\_00022] Interaction with call-backs** d

later point.

*Material:* AUTOSAR Software Component Template [\[4\]](#page-11-3)

therefore lead to data loss. *Dependencies:* [\[SRS\\_Rte\\_00099\]](#page-18-4) - decoupling of interrupts.

*Description:* The mechanism of "port-defined argument values", as defined in the AUTOSAR Software Component Template [\[4\]](#page-11-3), has to be supported.

*Rationale:* To allow the interaction of Application Software Components with the

*Description:* The RTE shall not suspend execution while executing a call-back. *Rationale:* Blocking COM (e.g. in a call-back) could prevent reception of data and

<span id="page-33-3"></span>**[SRS\_Rte\_00062] Local access to basic software components** d

If the RTE cannot process (e.g. pass the information to a Runnable Entity) the call-back immediately then the information must be queued and processed at a

Document ID 083: AUTOSAR\_SRS\_RTE

A call-back is not the same as activation of a Runnable Entity.

— AUTOSAR CONFIDENTIAL —

*Use Case:* Reuse of components in different rasters

<span id="page-33-1"></span>**4.1.4 Interaction with Basic Software Components**

*Description:*

*Supporting*

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Supporting Material:*

c*()*

34 of 86

*Supporting*

c*()*

The RTE shall permit application and basic software components to directly (via RTE) access the AUTOSAR interfaces of basic software components

The RTE generator shall prevent direct access to the AUTOSAR interfaces of remote basic software components. One exception is the BswM module which

• Efficiency - remote access to a basic software component permits only the lowest level of optimization. For example, the RTE generated would

communication to either a direct function call (client-server) or queue

• Control - an ECU integrator can know, a priori, that scheduling will not be affected by components on remote ECUs accessing the basic software

Indirect access to the AUTOSAR interfaces of basic software components located on a remote ECU shall be possible via the inclusion of an Application Software Component on the remote ECU to 'export' an appropriate AUTOSAR

be unable to take advantage of intra-task access to optimize

• On a given ECU, sensor/actuators components are not allowed to communicate with remote ECU abstraction. This means that

sensor/actuator SWCs SHALL be mapped to the same ECU to which the

• Exception: A mode request to the local BswM is also distributed by the RTE to other ECUs which are configured to need the mode request as

See VFB chapter 4.4.2.2. The location of a service can be implemented by a

Efficiency of the interactions between SWC Runnable Entities and generated code. Memory Mapping of calibration parameters. Memory partitioning and memory mapping of PIM and other variables in the same partition as the users.

Document ID 083: AUTOSAR\_SRS\_RTE

located on the same ECU.

is allowed to be accessed on other ECUs as well.

interface to the basic software component.

write (sender-receiver).

*Dependencies:* [\[SRS\\_Rte\\_00018\]](#page-48-1) - rejection invalid configurations.

well.

sections.

This requirement is imposed for two reasons:

and blocking access by local components.

sensor/actuator devices are mapped.

proxy implemented as an AUTOSAR software component.

<span id="page-34-0"></span>**[SRS\_Rte\_00169] Map code and memory allocated by the RTE to memory sec-**

*Description:* The RTE shall map its generated code and allocated memory to RTE memory

*Rationale:* Enable memory mapping control of the whole ECU, not only BSWM and SWC.

— AUTOSAR CONFIDENTIAL —

<span id="page-34-1"></span>**[SRS\_Rte\_00170] Provide used memory sections description** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_00057\)](#page-15-3)*

*Use Case:*

*Supporting*

35 of 86

c*()*

**tions** d

*Description:* The RTE generator shall produce an XML file with a description of memory sections used by the means of the BSW Module template. *Rationale:* Enable memory mapping control of the whole ECU, not only BSWM and SWC. *Dependencies:* [\[SRS\\_Rte\\_00169\]](#page-34-0) - Map code and memory allocated by the RTE to memory

*Rationale:* Allow data to be grouped together in the same NVRAM block to lower the

Efficiency of the interactions between SWC Runnable Entities and generated code. Memory Mapping of calibration parameters. Memory partitioning and memory mapping of PIM and other variables in the same partition as the users.

The RTE shall support NvBlockComponentType by providing a NvRAM and NvROM block to the NVRAM Manager and access to the data stored in the

The RTE shall support the fan-out (take one incoming callback function and distribute it into several callback function calls) of the NvBlock callback function from the NVRAM Manager to multiple Software Component instances which

It is possible to define several users for one NvBlock,but the NVRAM Manager is not able to handle several callback functions. Therefore the callback function

*Type:* valid

*Use Case:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

36 of 86

*Material:* –

<span id="page-35-2"></span>c*[\(RS\\_BRF\\_01816\)](#page-16-4)*

*Type:* valid

c*[\(RS\\_BRF\\_00057\)](#page-15-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01816\)](#page-16-4)*

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00177\]](#page-35-0)

sections.

block.

*Material:* Basic Software Module Description template [\[5\]](#page-11-4)

<span id="page-35-0"></span>**[SRS\_Rte\_00177] Support of NvBlockComponentType** d

amount of needed NVRAM blocks.

*Use Case:* Storage of several small flags in a large NvRAM block.

<span id="page-35-1"></span>**[SRS\_Rte\_00228] Fan-out NvBlock callback function** d

use the corresponding NvBlock.

has to be fan-out by the RTE.

actual generated RTE.

*Use Case:* Two Software Component Instances accessing the same NvBlock.

**[SRS\_Rte\_00233] Generation of the Basic Software Module Description** d

*Rationale:* The Basic Software Module Description provides information how the

*Description:* The RTE Generator shall provide a Basic Software Module Description of the

— AUTOSAR CONFIDENTIAL —

described module interacts with other modules and needs to be integrated.

Document ID 083: AUTOSAR\_SRS\_RTE

*Dependencies:* [\[SRS\\_Rte\\_00169\]](#page-34-0), [\[SRS\\_Rte\\_00170\]](#page-34-1)

BSW Module.

*Use Case:* BSW running on multi core systems.

<span id="page-36-0"></span>**[SRS\_Rte\_00245] Support of Writing Strategies for NV data** d

*Rationale:* Support different write strategies for NV data.

<span id="page-36-2"></span>**4.1.5 Generation of the BSW Scheduler**

Entities.

IPdus.

*Dependencies:* [\[SRS\\_Rte\\_00072\]](#page-26-1)

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Supporting*

37 of 86

**on Partitioned Systems** d

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01160\)](#page-15-4)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01816\)](#page-16-4)*

*Type:* valid

c*()*

*Use Case:* Support the integration of AUTOSAR software.

*Material:* Specification of Basic Software Module Description [\[5\]](#page-11-4)

<span id="page-36-1"></span>**[SRS\_Rte\_00241] Support for Local or Remote Handling of BSW Service Calls**

for routing service calls to the partition as configured.

For systems where the BSW modules can be executed in multiple partitions, the RTE generator shall redirect the BSW service call from a SWC either to the local or to a remote partition based on the partition mapping(s) assigned to the

If a module is available on a local partition, execution within that partition is preferable for performance reasons. If it is not available, the RTE is responsible

The RTE shall provide a mechanism in order to write updated NV data of RAM

Blocks to NV memory with a certain timing schema (writing strategy).

The availability of this mechanism shall be configurable.

*Use Case:* SW-Cs that have to fulfill different functional requirements on NV data handling.

<span id="page-36-3"></span>**[SRS\_Rte\_00211] Cyclic time based scheduling of BSW Schedulable Entities** d

*Description:* The RTE shall support to the cyclic time based scheduling of BSW Schedulable

*Rationale:* Many BSW Modules rely on the cyclic time based call of their Schedulable

*Use Case:* Call of the function "Com\_MainFunctionTx" to achieve periodic sending of

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

Entities in order to fulfill their functionality.

*Supporting*

*Rationale:*

*Supporting*

*Description:*

*Supporting*

*Supporting*

38 of 86

*Material:* –

<span id="page-37-3"></span>c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00144\]](#page-48-0)

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

Entities.

<span id="page-37-0"></span>**[SRS\_Rte\_00212] Activation Offset of BSW Schedulable Entities** d

BSW Schedulable Entities.

<span id="page-37-1"></span>**[SRS\_Rte\_00213] Mode Switches for BSW Modules** d

operating modes of the ECU.

*Use Case:* • Initialization and finalization phases

exiting a mode.

*Dependencies:* [\[SRS\\_Rte\\_00211\]](#page-36-3), [\[SRS\\_Rte\\_00161\]](#page-27-0)

*Description:* The RTE shall allow the definition of an Activation Offset of BSW Schedulable

*Use Case:* Mapping of BSW Schedulable Entities with different periods in the same task

*Rationale:* Conditional scheduling of BSW Schedulable Entities dependent on different

<span id="page-37-2"></span>**[SRS\_Rte\_00214] Common Mode handling for Basic SW and Application SW** d

*Description:* The RTE shall support the coordinated switching of a Mode affecting BSW Modules and Application Software Components.

*Rationale:* Synchronized behavior during a mode transition controlling AUTOSAR BSW Modules and Application Software Components.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Dependencies:* [\[SRS\\_Rte\\_00144\]](#page-48-0), [\[SRS\\_Rte\\_00143\]](#page-30-1), [\[SRS\\_Rte\\_00213\]](#page-37-1)

*Use Case:* ECU initialization and finalization phase.

• Different communication modes

In order to allow optimizations in the scheduling the RTE has to handle the activation offset information from a task shared reference point for time trigger

The RTE shall support Mode Switches for BSW modules. BSW Schedulable Entities are scheduled dependent on modes or are activated by entering and

**[SRS\_Rte\_00215] API for Mode switch notification to the SchM** d

mode manager to the SchM.

occurrence of External Triggers.

order specified by the integrator.

in different BSW Modules.

*Dependencies:* [\[SRS\\_Rte\\_00213\]](#page-37-1), [\[SRS\\_Rte\\_00214\]](#page-37-2)

*Use Case:* See [\[SRS\\_Rte\\_00213\]](#page-37-1)

*Description:* The SchM shall provide APIs for communication of active modes from the BSW

*Rationale:* The SchM needs to disable the execution of certain BSW Schedulable Entities

<span id="page-38-0"></span>**[SRS\_Rte\_00216] Triggering of BSW Schedulable Entities by occurrence of Ex-**

by means of the OS (e.g. expiration of an OS Alarm). Restriction: This is only applicable for intra-ECU usage. *Rationale:* Sporadic and non timing based periodic activation of BSW Schedulable Entities

<span id="page-38-1"></span>**[SRS\_Rte\_00230] Triggering of BSW Schedulable Entities by occurrence of In-**

*Use Case:* Angle periodic triggering of the ignition for a combustion engine.

Entities by the occurrence of Internal Trigger.

by means of the OS (e.g. expiration of an OS Alarm). Restriction: This is only applicable for intra-ECU usage.

*Rationale:* Decoupling from Interrupt Context inside a Basic Software Module.

*Use Case:* An interrupt which shall not exceed a certain WCET activates a BSW

Schedulable Entity to process more time consuming algorithms.

— AUTOSAR CONFIDENTIAL —

order specified by the integrator.

The RTE shall support the triggering of BSW Schedulable Entities by the

Particular BSW Schedulable Entities in BSW dependent from External Triggers shall be executed after occurrence of the event in a defined and deterministic

The occurrence of the External Trigger is either reported via API to the RTE or

The Basic Software Scheduler shall support the triggering of BSW Schedulable

Particular BSW Schedulable Entities in BSW dependent from Internal Events shall be executed after occurrence of the event in a defined and deterministic

The occurrence of the Internal Trigger is either reported via API to the RTE or

Document ID 083: AUTOSAR\_SRS\_RTE

depending on modes, therefore it needs to know the current modes.

This might be implemented via a Port-Based API or a direct C-API.

*Type:* valid

*Supporting*

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00218\]](#page-39-1)

c*[\(RS\\_BRF\\_01328,](#page-16-6) [RS\\_BRF\\_01320\)](#page-16-0)*

**ternal Trigger** d

*Description:*

*Supporting*

**ternal Trigger** d

*Description:*

*Supporting*

39 of 86

*Type:* valid

*Dependencies:* –

*Material:* –

*Material:* –

<span id="page-39-0"></span>c*[\(RS\\_BRF\\_01328,](#page-16-6) [RS\\_BRF\\_01320\)](#page-16-0)*

**Schedulable Entities** d

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

*Supporting*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

40 of 86

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-39-3"></span>c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

**[SRS\_Rte\_00217] Synchronized activation of Runnable Entities and BSW**

*Rationale:* Synchronous activation of routines in AUTOSAR BSW modules and Application

*Use Case:* Angle periodic triggering of the routines in Application Software Components

and Complex Drivers for a combustion engine.

<span id="page-39-1"></span>**[SRS\_Rte\_00218] API for Triggering BSW modules by Triggered Events** d

the occurrence of Triggered Events.

forwarded to the application SWCs.

*Dependencies:* [\[SRS\\_Rte\\_00216\]](#page-38-0), [\[SRS\\_Rte\\_00217\]](#page-39-0)

BSW Modules.

Reduce number of tasks.

**[SRS\_Rte\_00220] ECU life cycle dependent scheduling** d

*Use Case:* See [\[SRS\\_Rte\\_00216\]](#page-38-0)

**ties and BSW Schedulable Entities** d

*Description:* The RTE shall provide an API usable for BSW modules to notify the RTE about

*Rationale:* The sources for Triggered Events may be captured in the BSW and need to be

<span id="page-39-2"></span>**[SRS\_Rte\_00219] Support for interlaced execution sequences of Runnable Enti-**

and BSW Schedulable Entities within the same Os Task.

*Rationale:* Usage of OS Tasks for scheduling of Application Software Components and

— AUTOSAR CONFIDENTIAL —

The RTE shall support the interlaced execution sequences of Runnable Entities

The whole execution sequence for all Runnable Entities and BSW Schedulable Entities which are mapped to the same OS Task can be arbitrarily defined.

Reduce response time of a closed loop control by configuration of a signal flow orientated calculation sequence (plant determination, controller, actuator).

Document ID 083: AUTOSAR\_SRS\_RTE

*Description:* The RTE shall support the triggering of both, Runnable Entities and BSW Schedulable Entities by the same Triggered Events.

Software Components.

The RTE shall support the exclusive Scheduling of BSW modules dependent from the ECU life cycle. Before the RTE is fully initialized (call of Rte\_Start) or after the RTE is finalized (call of Rte\_Stop) only BSW Schedulable Entities shall

The RTE generator shall provide means to generate the API for only for BSW Modules (with the related BSW Scheduling code), excluding the API for

When the input information contains Application Software Component parts

The complete input information must be valid, including the ignored parts.

Coordinated access to shared memory between BSW Schedulable Entities and BSW Runnable Entities of the SAME module (i.e. the AUTOSAR Service which

Coordinate the access to the NvM job buffer from the NvM module Schedulable

Document ID 083: AUTOSAR\_SRS\_RTE

Entities and the NvM server Runnable Entities called by the Application

*Rationale:* Support integration of BSW Modules without Application Software Components.

**[SRS\_Rte\_00222] Support shared exclusive areas in BSW Service Modules and**

*Description:* The RTE shall provide APIs to enter or exit exclusive areas for both, BSW Service Modules and the corresponding Service Component.

has both, a BSW aspect and a SW-C aspect).

<span id="page-40-2"></span>**[SRS\_Rte\_00229] Support for Variant Handling of BSW Modules** d

— AUTOSAR CONFIDENTIAL —

*Rationale:* Support different life-cycles of BSW Modules and Application Software

*Use Case:* Exclusive Scheduling of BSW Modules during start-up and shut-down phase of

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-40-1"></span>c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

be scheduled.

Components.

<span id="page-40-0"></span>**[SRS\_Rte\_00221] Support for "BSW integration" builds** d

Application Software Components.

these shall be ignored in this mode.

*Use Case:* Pre-integration and test of BSW Module packages.

the ECU.

**the corresponding Service Component** d

SW-Components.

*Dependencies:* [\[SRS\\_Rte\\_00046\]](#page-28-0)

*Description:*

*Supporting*

*Description:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

41 of 86

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

The RTE Generator shall support the generation of the BSW scheduling where "PreCompileTime" and "PostBuild" variability is left open and shall be resolved

A simple NvM only needs one Schedulable Entity while the full-featured NvM requires several Schedulable Entities. Both variants can be described in one input information and the generated RTE shall contain means to switch

*Rationale:* Some variability may stay in the input information after the RTE Generation

<span id="page-41-0"></span>**[SRS\_Rte\_00243] Support for inter-partition communication of BSW modules** d

On multi-core systems that use the SchM for parallel execution of BSW modules, the SchM shall provide APIs for the inter-partition communication of modules, including APIs for the initialization of satellites and functions for

The SchM needs to provide mechanisms for inter-partition communication, because invocations of a module function are not assigned to specific

The RTE generator shall create code allowing read out of ECU internal communication data and variable contents. Responsibility of RTE is to supply RAM locations where the measurement data can be read by other SW (e.g. Basic SW, external measurement tools). This read out might be asynchronous

*Rationale:* Measurement is needed to get knowledge about ECU internal behavior when

*Use Case:* Monitor SWC internal signals (e.g.InterRunnableVariables), VFB

*Material:* Software Component Template [\[4\]](#page-11-3) chapter "Measurement & Calibration"

— AUTOSAR CONFIDENTIAL —

communication or mode states.

The RTE is not responsible to deliver the measurement values to ECU external

Document ID 083: AUTOSAR\_SRS\_RTE

between both variants after the generation.

service invocation on a specific partition.

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01160\)](#page-15-4)*

*Type:* valid

*Dependencies:* –

*Description:*

*Supporting*

42 of 86

after the generation.

phase.

*Dependencies:* [\[SRS\\_Rte\\_00201\]](#page-60-1)

c*[\(RS\\_BRF\\_01320,](#page-16-0) [RS\\_BRF\\_01136\)](#page-15-5)*

partitions.

*Use Case:* BSW running on multi core systems.

<span id="page-41-2"></span>**4.1.6 Support for Measurement and Calibration**

to all RTE actions.

ECU is running.

instances.

<span id="page-41-1"></span>**[SRS\_Rte\_00153] Support for Measurement** d

RTE and BSW Scheduler shall support calibration process of ECUs. RTE and BSW Scheduler are not responsible to make parameter or

emulation. RTE and BSW Scheduler are neither responsible to handle exchange of calibration parameter values nor for communication with ECU

physical processes resp. to fit to special project needs or environments.

Software Component Template [\[4\]](#page-11-3) chapter "Measurement & Calibration"

The RTE generator shall support these data emulation methods for calibration

Calibration data is stored in ROM and accessed directly. This method can be

Calibration data accesses are done via one indirection over a pointer table in

Calibration data accesses are done via a base pointer in RAM and over a

RTE accesses calibration parameters located in RAM directly (without any indirection) and copies the values from ROM/FLASH during startup

No overhead. Appropriate HW support present or after rebuild for production

more available RAM present than with InitRAM method, only 1 indirection, no

less RAM needs than single pointered method when calibration is off, activate

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* Calibration is the process of adjusting an ECU SW to fulfill its tasks to control

*Dependencies:* [\[SRS\\_Rte\\_00153\]](#page-41-1) - Support of Measurement: calibration needs means of

**[SRS\_Rte\_00156] Support for different calibration data emulation methods** d

Environment specific adaptation of ECU SW.

used with appropriate calibration hardware.

Methods 2-4 need SW support from RTE.

several modified parameters simultaneously

*Rationale:* Projects in different domains have different requirements and different RAM

— AUTOSAR CONFIDENTIAL —

interpolation curve/map modifications by itself but must support calibration data

c*()*

<span id="page-42-0"></span>**[SRS\_Rte\_00154] Support for Calibration** d

external instances.

measurement to work properly.

ASAP Standard (www.asam.net)

*Use Case:* Adapt ECU SW to motor specific properties.

Single pointered method

Double pointered method

pointer table in ROM/FLASH InitRAM parameter method

purposes: directAccess

RAM

availabilities.

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-42-0) - Support of Calibration.

DirectAccess method:

time for initial copy

Single pointered method:

Double pointered method:

InitRAM parameter method: Only few parameters to calibrate

*Type:* valid

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

43 of 86

*Type:* valid

<span id="page-42-1"></span>c*()*

*Material:* Software Component Template [\[4\]](#page-11-3) chapter "Measurement & Calibration"

<span id="page-43-0"></span>**[SRS\_Rte\_00157] Support for calibration parameters in NVRAM** d

instances without re-flashing the ECU

window lifter speed or enable a SW option

<span id="page-43-1"></span>**[SRS\_Rte\_00158] Support separation of calibration parameters** d

*Description:* RTE shall support separation of calibration parameters *Rationale:* Separation required e.g. due to security reasons *Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-42-0) - Support of Calibration.

<span id="page-43-2"></span>**[SRS\_Rte\_00159] Sharing of calibration parameters** d

CalprmComponentTypes.

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-42-0) - Support of Calibration.

<span id="page-43-3"></span>**[SRS\_Rte\_00189] A2L Generation Support** d

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-42-0) - Support of Calibration.

*Description:* RTE shall support allocation of calibration parameters in NVRAM

*Rationale:* Allocation in NVRAM allows independent parameter manipulation by other

*Use Case:* Modify a NVRAM calibration parameter via a diagnostic service, e.g. modify

functional operation in case of partly corrupted memory.

*Material:* Software Component Template [\[4\]](#page-11-3) chapter "Measurement & Calibration"

*Rationale:* Avoids potential inconsistencies between several calibration parameters for same item on 1 ECU, reduces ECU resource consumption

*Use Case:* Common use of calibration parameters like maximum vehicle speed, left/right steering wheel, temperature sensor interpolation curve, ..

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Material:* Software Component Template [\[4\]](#page-11-3) chapter "Measurement & Calibration"

Separate calibration parameters for monitoring purposes from the other calibration parameters to get independency from parameters for normal

Several software components (and also several instances of software components) shall be able to share same calibration parameters defined in

*Material:* Software Component Template [\[4\]](#page-11-3) chapter "Measurement & Calibration"

*Supporting*

*Supporting*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

c*()*

44 of 86

c*()*

c*()*

*Type:* valid

*Type:* valid

*Type:* valid

*Type:* valid

c*()*

*Description:* The RTE generator shall support the generation of output information in order to support the later generation of a complete A2L file.

*Use Case:* In order to measure some RTE allocated variables the symbols used in the allocation have to be available for the measurement tools.

further usage by subsequent tools.

The RTE generator is allocating the variables which shall be measurable. Therefore the information about the allocated variables shall be exported for

The RTE shall be customizable (generated and/or configured) for each ECU. The RTE generator should avoid, where possible, the use of generic functions

Generic functions are considered to be too computationally expensive since the function needs to dynamically determine what actions to perform (e.g. switch

In contrast, statically configured/generated functions know implicitly what needs to be done and therefore avoid these costs and are therefore considered

An ECU with two or more micro-controllers can be configured using either shared memory (and hence a single OS, single basic software set, etc) or with separate memory (multiple OSs, multiple basic software sets, etc.). In the first case there is only a single ECU according to the AUTOSAR ECU architecture

A given version of a RTE generator from a vendor - for an identical set of input files - shall reproduce, every time it is invoked, the same RTE code with the exception of time-related information in code comments, like 'generated at..',

Document ID 083: AUTOSAR\_SRS\_RTE

and therefore only one RTE. In the second case there are multiple,

and should, instead, favor functions that are configured/generated to

specifically implement the required communication patterns.

necessary for the production of optimal systems.

independent, ECUs and therefore multiple RTEs.

*Rationale:* The generated RTE code shall be equal in case the same generator (version)

*Use Case:* There shall be no difference (other than information in comments) between

RTEs generated by the same generator for the same input files.

— AUTOSAR CONFIDENTIAL —

*Rationale:*

*Supporting*

c*()*

*Dependencies:* –

*Material:* –

<span id="page-44-0"></span>**4.1.7 General Requirements**

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

45 of 86

c*()*

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* –

<span id="page-44-1"></span>**[SRS\_Rte\_00021] Per-ECU RTE customization** d

on parameters).

<span id="page-44-2"></span>**[SRS\_Rte\_00065] Deterministic generation** d

which may differ.

and input information is used.

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

46 of 86

c*()*

c*()*

c*()*

*Material:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Rationale:* –

*Material:* VFB Specification

*Material:* VFB Specification

RTE.

*Material:* VFB Specification

different purposes.

<span id="page-45-0"></span>**[SRS\_Rte\_00028] "1:n" Sender-receiver communication** d

<span id="page-45-1"></span>**[SRS\_Rte\_00131] "n:1" Sender-receiver communication** d

*Dependencies:* [\[SRS\\_Rte\\_00131\]](#page-45-1) - "n:1" communication.

*Dependencies:* [\[SRS\\_Rte\\_00028\]](#page-45-0) - "1:n" communication.

<span id="page-45-2"></span>**[SRS\_Rte\_00029] "n:1" Client-server communication** d

The RTE shall support "1:n" sender-receiver communication.

The RTE shall support "n:1" sender-receiver communication.

scenarios with multiple-senders-single-receiver ("n:1"). *Rationale:* VFB Specification requires support for multiple-senders-one-receiver ("n:1")

is no coordination of requests between clients.

*Dependencies:* VFB requires support multiple-clients-one-server ("n:1") but explicitly does not

— AUTOSAR CONFIDENTIAL —

scenarios with a single-sender-multiple-receivers ("1:n"). *Rationale:* VFB Specification requires support for single-sender-multiple-receiver ("1:n")

Sender-receiver communication is message passing and the RTE shall support

Sender-receiver communication is message passing and the RTE shall support

The RTE shall support multiple-client-single-server ("n:1") client-server

Single-client-multiple-server ("1:n") communication is not required. Such communication raises issues about buffering and selection of results that are application dependent and therefore not considered to be the domain of the

require to support single-client-multiple-server ("1:n") communication

(function invocation) communication. Individual clients are independent - there

The fog light shall serve as backup for the brake light this can be implemented by one "fog light" - server switching fog light on/off and two clients, the "fog light"-client and the "brake light"-client both switching fog lights on and off for

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-46-0"></span>**[SRS\_Rte\_00079] Single asynchronous client-server interaction** d

provided each is to different server operations.

Software Component Template [\[4\]](#page-11-3)

VFB Specification [\[3\]](#page-11-2)

**[SRS\_Rte\_00080] Multiple requests of servers** d

in the RTE or in COM.

interface has a dedicated queue.

<span id="page-46-2"></span>**[SRS\_Rte\_00162] "1:n" External Trigger communication** d

defined by the integrator.

different Software Components.

the reply, for example, through sequence numbers.

server's queue using first-in-first-out semantics.

*Rationale:* Requirement from VFB spec (4.1.4.2 Client-Server Communication)

trigger source to multiple trigger sinks ("1:n").

Restriction: This is only applicable for intra-ECU usage. *Rationale:* Sporadic and non timing based periodic activation of Runnable Entities in

— AUTOSAR CONFIDENTIAL —

The RTE shall support at most one asynchronous call at a time from a single operation in a required port categorized by a client-server interface (i.e. there can only be one outstanding request per "AsynchronousServerCallPoint"). Note that a single client can simultaneously have multiple outstanding requests

When a SW-component instance restarts it may receive a stale reply - replies to a request made before the component was restarted. The RTE shall forward stale replies and it is the job of the SW-component instance to detect and reject

Requirement from VFB spec (4.1.4.2 Client-Server Communication). There is

The RTE shall support the queuing of concurrent calls to a server (by different clients). A server specified using the "BUFFERING queue(n)" attribute may have queued requests from multiple clients. Requests shall be read from the

Depending on the RTE implementation the queue may be present in the either

Queues are applied at the operation level, i.e. each operation in a client-server

The RTE shall support the communication of External Trigger events from one

Document ID 083: AUTOSAR\_SRS\_RTE

The Runnable Entity(s) in the trigger sink(s) linked to the event shall be executed after occurrence of the event in a defined and deterministic order

no queuing (of parameters and return locations) on the client-side and therefore only one single outstanding request can be supported.

c*()*

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

47 of 86

c*()*

<span id="page-46-1"></span>c*()*

*Dependencies:* – *Use Case:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Dependencies:* –

*Dependencies:* [\[SRS\\_Rte\\_00033\]](#page-29-1)

*Use Case:* Angle periodic triggering of the Mass Air Flow calculation for a combustion

The RTE shall support InterRunnableTriggering.

of Runnable Entities of the same component instance. *Rationale:* Decoupling of calculation and processing sequences inside a Software

to process more time consuming exception handling.

A software component instance shall be able to explicitly trigger the execution

A time base triggered Runnable Entity which shall not exceed a certain WCET activates a second Runnable Entity of the same SW-C instance in case of error

External and internal trigger event communication shall support queuing the number of triggers issued by a trigger source. When the trigger source is informed of the end of execution of all triggered executable entities, the RTE shall (if any trigger is in the queue) dequeue a trigger by activating again the

There are use cases existing where it is important to queue the number of activations done by a trigger source when triggers are faster issued in the trigger source as the runnables in the trigger target can be activated.

The RTE shall support only those communication connections known when the RTE is generated - the source(s) and destination(s) of all communication shall

Static communication is considered to include Application Software Component

Document ID 083: AUTOSAR\_SRS\_RTE

access to the publisher-subscriber service - components are statistically configured to access the service and then subscribers are dynamically chosen

— AUTOSAR CONFIDENTIAL —

engine.

<span id="page-47-1"></span>**[SRS\_Rte\_00163] Support for InterRunnableTriggering** d

Component instance.

<span id="page-47-0"></span>**[SRS\_Rte\_00235] Support queued triggers** d

<span id="page-47-2"></span>**[SRS\_Rte\_00025] Static communication** d

be known statically.

from a statically configured set.

triggered executable entities.

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Description:*

48 of 86

*Material:* –

c*[\(RS\\_BRF\\_01328\)](#page-16-6)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01328\)](#page-16-6)*

*Type:* valid

*Rationale:* – *Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01328\)](#page-16-6)*

*Type:* valid

Dynamic communication is deemed too expensive (both at run-time and in code overhead) and would therefore limit the range of devices for which the

In AUTOSAR (and in COM) only static communication connections are

**[SRS\_Rte\_00144] RTE shall support the notification of mode switches via**

*Rationale:* Use the flexibility and configuration mechanisms defined for AUTOSAR

permitted. If dynamic communication will be allowed in future, all specifications

RTE shall use the well defined mechanisms of AUTOSAR interfaces for the communication of active modes from the mode manager to the mode

AUTOSAR. Software Component Template. Version 1.04 - Final, 04 2005 (p.

The RTE generator shall detect, and reject where appropriate, the invalid deployment and communication configuration of application and basic software

Multiple instantiation of a component where the "supportsMultipleInstantiation"

For example, AUTOSAR is required to be interoperable with "legacy ECUs" (Requirement RS\_Main\_00190, AUTOSAR\_MainRequirements\_v2.2\_r.doc, p. 32). The capabilities of such ECUs may not be precisely compatible with AUTOSAR and therefore some configurations, e.g. client-server communication

with the legacy ECU, should be rejected - that's an invalid configuration.

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* The RTE is required to reject "invalid" configurations, e.g. wait point in category 1a or 1b Runnable Entity, interface incompatibility, .

> The RTE generator shall reject the mapping of event-triggered and "communication triggered" Runnable Entities to the same basic task. (An

implementation is possible, if inefficient, for extended tasks).

A valid RTE cannot be generated for an invalid configuration.

— AUTOSAR CONFIDENTIAL —

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

49 of 86

c*()*

<span id="page-48-0"></span>c*()*

*Dependencies:* – *Use Case:* –

**AUTOSAR interfaces** d

*Type:* valid

*Type:* valid

RTE is suitable.

VFB Specification

have to be reworked.

interfaces.

61, L 7-8)

components.

flag is not set.

<span id="page-48-2"></span>**[SRS\_Rte\_00055] RTE use of global namespace** d

*Dependencies:* [\[SRS\\_Rte\\_00143\]](#page-30-1) *Use Case:* See [\[SRS\\_Rte\\_00143\]](#page-30-1)

dependent software component.

<span id="page-48-1"></span>**[SRS\_Rte\_00018] Rejection of invalid configurations** d

*Dependencies:* [\[SRS\\_Rte\\_00062\]](#page-33-3) - local access to basic software.

The RTE specification shall define standard naming conventions for all the symbols created by the RTE generator that are visible within the global

Creating symbol definitions within the global namespace using this naming convention is the exclusive right of the RTE generator. Application and/or basic

The RTE shall define standard naming conventions for all the type symbols created by the RTE generator that are visible within the global namespace. The naming convention shall be defined in a way, that each type requiring an own

software components shall not create symbols defined by this naming

convention within the global namespace.

*Rationale:* Prevents conflicts with symbols created by application and/or basic software

<span id="page-49-0"></span>**[SRS\_Rte\_00164] Ensure a unique naming of generated types visible in the**

implementation within the global namespace is named uniquely.

*Rationale:* Prevent type conflicts within the global namespace caused by integration of

SWC provided from different suppliers.

<span id="page-49-1"></span>**[SRS\_Rte\_00165] Suppress identical "C" type re-definitions** d

identical type definitions.

*Description:* The RTE generator shall suppress the re-definition of compatible type declarations resulting in identical "C" type definition.

*Use Case:* Improvement of code quality by avoidance of type re-definitions.

**the AUTOSAR data type is mapped to an AUTOSAR Standard Type** d

*Rationale:* ECU Extract can contain (compatible) type definitions which are resulting in the

<span id="page-49-2"></span>**[SRS\_Rte\_00166] Use the AUTOSAR Standard Types in the global namespace if**

— AUTOSAR CONFIDENTIAL —

Enabling stricter type checking and suppress compiler errors/warnings.

Document ID 083: AUTOSAR\_SRS\_RTE

*Type:* valid

*Dependencies:* – *Use Case:* –

**global namespace** d

*Use Case:* –

*Material:* –

c*[\(RS\\_BRF\\_01024\)](#page-15-6)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01024\)](#page-15-6)*

*Type:* valid

*Supporting*

50 of 86

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00055\]](#page-48-2)

namespace.

components.

*Material:* All symbols use the prefix "RTE".

*Description:*

*Supporting*

*Description:*

*Supporting*

c*()*

The RTE shall suppress the re-declaration of AUTOSAR data types mapped to the AUTOSAR Standard Types and shall use directly the AUTOSAR Standard

The RTE generator shall encapsulate a Software Component local name space for declarations and definitions for APIs and types related to one Software

From a SW-C providers point of view this is the only name space which can be ensured by the SW-C provider. Therefore the RTE Generator has to provide the mapping from the SW-C locally used names within the application header file to

declarations and definitions for APIs and types related to one BSW Module.

*Rationale:* Improving code quality by avoidance of type casts in case of communication

with Basic Software and in case of library calls.

<span id="page-50-1"></span>**[SRS\_Rte\_00167] Encapsulate a Software Component local name space** d

the names used within the global namespace.

<span id="page-50-0"></span>**[SRS\_Rte\_00252] Encapsulate a BSW Module local name space** d

*Use Case:* Support embedding of SW-Components in different ECUs by avoiding type

*Description:* The RTE generator shall encapsulate a BSW Module local name space for

*Use Case:* Support embedding of BSW Modules in different ECUs by avoiding type

can be ensured by the BSW Module provider.

*Rationale:* From a BSW Module providers point of view this is the only name space which

*Description:* The RTE generator shall support SW-Components and BSW Modules created

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Description:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Supporting*

*Material:* –

c*[\(RS\\_BRF\\_01024\)](#page-15-6)*

*Type:* valid

*Dependencies:* – *Use Case:* –

51 of 86

*Material:* –

c*[\(RS\\_BRF\\_01024\)](#page-15-6)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_BRF\\_01024\)](#page-15-6)*

*Type:* valid

Types instead.

Component.

*Dependencies:* [\[SRS\\_Rte\\_00055\]](#page-48-2), [\[SRS\\_Rte\\_00087\]](#page-82-2)

*Dependencies:* [\[SRS\\_Rte\\_00055\]](#page-48-2), [\[SRS\\_Rte\\_00087\]](#page-82-2)

conflicts.

<span id="page-50-2"></span>**[SRS\_Rte\_00126] C language support** d

using 'ANSI C'.

*Rationale:* Support common used programming language.

conflicts.

*Supporting Material:*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

52 of 86

*Dependencies:* – *Use Case:* –

*Type:* valid

c*()*

c*()*

Specification of the Virtual Functional Bus [\[3\]](#page-11-2)

Specification of the Virtual Functional Bus [\[3\]](#page-11-2)

<span id="page-51-0"></span>**[SRS\_Rte\_00138] C++ language support** d

<span id="page-51-1"></span>**[SRS\_Rte\_00051] RTE API mapping** d

generator.

on configuration.

names.

functions.

<span id="page-51-2"></span>**[SRS\_Rte\_00048] RTE Generator input** d

databases/files.

using ISO C++.

*Rationale:* Support common used programming language.

ANSI/ISO 9899-1989, "Programming Languages - C"

*Description:* The RTE generator shall support SW-Components and BSW Modules created

ISO/IEC 14882-1998, "Programming Languages - C++"

The hiding of signatures is desirable for two reasons:

component is compiled, such as the instance name.

*Description:* The RTE generator shall accept input consisting of zero or more

*Rationale:* It is not reasonable to expect input as a single file. The RTE generator shall

— AUTOSAR CONFIDENTIAL —

collect information from multiple input files and check their consistency.

Document ID 083: AUTOSAR\_SRS\_RTE

The RTE specification shall define a standard naming convention for all RTE API artifacts visible by a component author that are created by the RTE

The names of RTE API artifacts shall not include the component instance

The names of generated RTE functions may be long (to ensure name uniqueness) and therefore unwieldy for users to reference directly.

The generated function name may include information not known when the

At the point the component is written the component instance name is not defined (deployment has not be performed) and therefore the component instance name cannot be included in the API. However, the instance name is required by the RTE generator when actually generating the RTE to ensure name uniqueness and therefore the RTE generator shall implement a well-defined API mapping from the RTE API to the generated RTE API

The requirement for an API mapping enables the signature of generated RTE functions to be hidden from users and permits targeted optimization depending

• Provide each Software Component type description in a separate input

• Be prepared to not find any input file and provide proper error reporting.

AUTOSAR design flow does not restrict input to one source and therefore RTE

The RTE generator shall provide a configuration option specifying the overall design goal of the generated RTE - minimizing memory and/or run-time

Unfortunately, the different feasible directions of optimizations can contradict each other and only a trade-off close to the overall design goal can be found. But this may sufficient in order to meet the constraints of the ECU or the mapping of that special functionality to the ECU is not possible, anyway. Thus, this requirement requests that the RTE generator should be able to generate RTEs that fit on a wide a range of devices as possible (obviously depending on

VFB\_C20 - Rephrased since requirement is inherently untestable - one can never know when requirements have been minimized (e.g. local minima). However, rejection does not absolve an implementation from a general

The test is - does the generated RTE fit for the ECUs resources, but not more!

• Provide the System description in a separate input file.

*Dependencies:* –

file.

<span id="page-52-0"></span>**[SRS\_Rte\_00023] RTE Overheads** d

overhead.

*Type:* valid

generator must be flexible.

configuration and component deployment).

*Use Case:* The RTE generator shall generate RTEs for the ECUs needs with respect to the given resources (processor speed, memory, etc.).

*Description:* The RTE shall support AUTOSAR software components where the source is

*Rationale:* AUTOSAR software components as source-code increase the optimization

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

available ("source-code software components").

requirement to be "efficient" with ECU resources.

<span id="page-52-1"></span>**[SRS\_Rte\_00024] Source-code AUTOSAR software components** d

potential for the generated RTE.

<span id="page-52-2"></span>**[SRS\_Rte\_00140] Binary-code AUTOSAR software components** d

*Material:* Software Component Template [\[4\]](#page-11-3)

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting*

c*()*

53 of 86

c*()*

*Description:* The RTE shall support AUTOSAR software components where only the object code ("binary-code software components") is available. *Rationale:* Binary-code AUTOSAR software components are required for IP hiding.

Support for binary-code AUTOSAR software components requires the same

The RTE generator should provide optimized communication when the source-code of an Application Software Component is available.

[\[SRS\\_Rte\\_00023\]](#page-52-0) - minimize overheads, has been rephrased from the specification of VFB\_C20 to be testable. This requirement is considered testable provided the "contemporary" solution is suitable for comparison.

known when a binary-code component is compiled.

**[SRS\_Rte\_00027] VFB to RTE mapping shall be semantic preserving** d

required to be semantic preserving.

*Description:* The RTE generator shall configure the RTE to implement the specified communication paths while retaining their semantics.

Optimizations envisaged include elimination of the RTE for that communication

Conversion of intra-task S-R communication to direct variable write. This can only be performed for source-code components since the deployment is not

VFB\_C20 requires that optimizations should enable the RTE to impose zero

When comparing solutions, one should make sure that the AUTOSAR system

The mapping from VFB model expressed in the XML input to generated RTE is

Document ID 083: AUTOSAR\_SRS\_RTE

This requirement applies regardless of whether communication is done by COM, by the RTE directly or if the RTE generator optimizes the generated RTE

to bypasses the RTE completely for certain communication paths.

*Use Case:* The RTE generator is not permitted to modify the semantics of communication, for example, converting synchronous to asynchronous.

— AUTOSAR CONFIDENTIAL —

overhead when compared with "contemporary" implementations.

example, by using the "SupportsMultipleInstantiation" attribute of the

has the same features as the "contemporary solution", for

Software Component Template [\[4\]](#page-11-3)

compiler type and compiler version.

**[SRS\_Rte\_00083] Optimization for source-code components** d

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Rationale:* VFB\_C20

channel.

"Implementation" class.

*Supporting Material:*

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting*

<span id="page-53-2"></span>c*()*

54 of 86

*Type:* valid

*Dependencies:* –

*Material:* VFB\_C10

<span id="page-53-1"></span>c*()*

<span id="page-53-0"></span>c*()*

The RTE shall support the transfer of data with variable size (could be bigger

The support of variable length data allows a more efficient utilization of resources in the ECU and on the communication busses. It also supports the implementation of dynamic communication protocols (like SAE J1939). Handling of strings with always a fixed length is not preferable, since a lot of

The usage of an always fixed size would result in wasting runtime and

sizes will complicate the APIs and waste configuration freedom.

ECU's, e.g. Central ECU and Instrument Cluster. • Transferring the content of a received SMS to display it.

The alternative usage of a couple of interfaces and signals to serve different

• Primitive byte arrays which are similar to strings but are not zero

The RTE shall support that ports are connected which are typed by different interfaces and where the elements of the provide port are typed by composite data types which composite elements are mapped to elements of the require port. Hereby the require port might contain only a sub set of the elements

Since the handling of data in a consistent manner requires using a record type, it shall be allowed at the receiver of a RecordType to only receive a sub-set of the sent record data elements. Since different receivers do require a different

4 wheel speed signals and the movement direction signal are provided in one record. If a receiver is only interested in the movement direction information all of the other information from this record does not have to be considered at this

Document ID 083: AUTOSAR\_SRS\_RTE

— AUTOSAR CONFIDENTIAL —

• Transferring message and information strings of variable length between

**[SRS\_Rte\_00190] Support for variable-length Data Types** d

• primitive byte arrays

terminated.

<span id="page-54-0"></span>**[SRS\_Rte\_00234] Support for Record Type sub-setting** d

contained in the provide port.

sub-set of the provided data.

specific receiver.

• strings

than 8 bytes but has a fixed maximum size). The variable length support shall be applicable to

ECU resources will be allocated by this approach.

bandwidth in case of not used but reserved space.

• Transferring (variable) strings to a display.

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

55 of 86

*Dependencies:* –

*Material:* –

*Material:* –

c*[\(RS\\_BRF\\_01568\)](#page-16-7)*

*Type:* valid

*Dependencies:* –

The RTE shall provide a mechanism for making requests for explicit sending of

data-element in a provided port. Using the DataSendPoint, a Runnable Entity

data-element (which may cause an immediate send depending on component

[\[SRS\\_Rte\\_00134\]](#page-25-2), [\[SRS\\_Rte\\_00128\]](#page-55-2) and [\[SRS\\_Rte\\_00129\]](#page-55-1) - The current SwCT and VFB specifications require that the Runnable Entity is of cat 2 for explicit sending. This situation is being revised so that cat 1b and 2 will be able

The RTE shall provide a mechanism for the implicit sending of data elements. The mechanism shall grant write-access to a data element of a provided port

potentially modify the DataElement in the pPort. The Runnable Entity has free access to the data-element while it is running but the Runnable Entity should

When using DataWriteAccess the new values of the data-element are made available, by the RTE, when the Runnable Entity returns. Depending on the configuration the RTE may either have nothing to do or it may need to actually

The presence of DataWriteAccess means that the Runnable Entity will

ensure that the data-element is in a consistent state when it returns.

[\[SRS\\_Rte\\_00134\]](#page-25-2) and [\[SRS\\_Rte\\_00128\]](#page-55-2) - Previous SwCT and VFB specifications required that the Runnable Entity is (at most?) of cat 1b. This situation is being revised so that cat 1a are allowed to access DataReadAccess

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

that may be freely changed until the Runnable Entity returns.

AUTOSAR signals (i.e. an implementation of DataSendPoint). The DataSendPoint of a Runnable Entity references an instance of a

and communication configuration).

Software Component Template [\[4\]](#page-11-3)

initiate sending of the data element.

Software Component Template [\[4\]](#page-11-3)

and DataWriteAccess.

VFB Specification [\[3\]](#page-11-2)

<span id="page-55-2"></span>**[SRS\_Rte\_00128] Implicit Reception** d

*Rationale:* Implementation of internal component model from VFB Specification.

VFB Specification [\[3\]](#page-11-2)

*Rationale:* Implementation of internal component model from VFB Specification.

to access DataSendPoints (e.g. extended to cat 1b).

can use an explicit RTE API call to write new values of the specified

c*()*

<span id="page-55-0"></span>**[SRS\_Rte\_00098] Explicit Sending** d

**[SRS\_Rte\_00129] Implicit Sending** d

*Type:* valid

*Description:*

*Dependencies:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Supporting Material:*

c*()*

56 of 86

*Use Case:* –

*Type:* valid

<span id="page-55-1"></span>c*()*

*Use Case:* –

*Type:* valid

The RTE shall provide a mechanism for the implicit reception of data elements. The mechanism shall grant read-access to a data element of a required port that will not be modified by the RTE and may be freely read until the Runnable

The presence of DataReadAccess means that the Runnable Entity will require access to the DataElement in the rPort. The Runnable Entity expects that the contents of this data does not change during execution of the Runnable Entity.

The RTE shall provide a mechanism for making requests for explicit reception

The RTE API shall support wait points at which Runnable Entities will block

A category 2 Runnable Entity shall, through the RTE API, be able to suspend

This requirement does not mean that "wait points" shall be explicitly specified in the API and could be satisfied by blocking calls that suspend the caller until an

Document ID 083: AUTOSAR\_SRS\_RTE

its execution (i.e. block) until a well-defined event occurs.

*Rationale:* Runnable Entities need to be able to suspend execution (block) until a defined

— AUTOSAR CONFIDENTIAL —

event (defined in the VFB meta-model) occurs.

of AUTOSAR signals (i.e. an implementation of DataReceivePoint). The DataReceivePoint of a Runnable Entity references an instance of a data-element in a required port. Using the DataReceivePoint, a Runnable Entity can use an explicit RTE API call to receive new values of the specified

data-element (e.g. the 'next' value is read out of the local queue).

*Rationale:* Implementation of internal component model from VFB Specification.

*Dependencies:* [\[SRS\\_Rte\\_00134\]](#page-25-2), [\[SRS\\_Rte\\_00128\]](#page-55-2), [\[SRS\\_Rte\\_00098\]](#page-55-0), and

<span id="page-56-1"></span>**[SRS\_Rte\_00092] Implementation of VFB model "waitpoints"** d

until an "RTEEvent" occurs.

event occurs.

*Dependencies:* [\[SRS\\_Rte\\_00027\]](#page-53-1)

[\[SRS\\_Rte\\_00134\]](#page-25-2) and [\[SRS\\_Rte\\_00129\]](#page-55-1) - Previous SwCT and VFB specifications required that the Runnable Entity is (at most?) of cat 1b. This situation is being revised so that cat 1a are allowed to access DataReadAccess

*Description:*

*Rationale:* –

*Use Case:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Dependencies:*

*Supporting Material:*

*Description:*

*Supporting*

*Description:*

57 of 86

c*()*

c*()*

Entity returns.

and DataWriteAccess.

VFB Specification [\[3\]](#page-11-2)

[\[SRS\\_Rte\\_00129\]](#page-55-1)

<span id="page-56-0"></span>**[SRS\_Rte\_00141] Explicit Reception** d

*Material:* VFB Specification [\[3\]](#page-11-2)

Software Component Template [\[4\]](#page-11-3)

*Use Case:* • Waiting for the arrival of data

<span id="page-57-0"></span>**[SRS\_Rte\_00145] Compatibility mode** d

*Dependencies:* [\[SRS\\_Rte\\_00146\]](#page-57-1)

<span id="page-57-1"></span>**[SRS\_Rte\_00146] Vendor mode** d

*Dependencies:* [\[SRS\\_Rte\\_00145\]](#page-57-0)

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

<span id="page-57-2"></span>c*()*

c*()*

*Type:* valid

*Use Case:* –

*Material:* –

*Type:* valid

*Use Case:* –

*Material:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting*

58 of 86

c*()*

• Waiting for the return of a call

source code and object code components.

*Description:* The RTE Generator may provide a vendor operating mode allowing

for an additional reduction of the RTE overhead.

*Description:* The document "Specification of Memory Mapping" shall be supported by RTE

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

**[SRS\_Rte\_00148] Support "Specification of Memory Mapping"** d

*Rationale:* To allow the integration of several software modules in one ECU.

implementations.

*Material:* Specification of Memory Mapping [\[7\]](#page-11-6)

vendor-specific optimizations.

integration environment.

Software Component Template [\[4\]](#page-11-3)

This requirement is a special case of [\[SRS\\_Rte\\_00027\]](#page-53-1).

The RTE Generator shall provide a compatibility operating mode that guarantees compatibility between different RTE implementations both for

For IP hiding purposes a component may be delivered as object code only. Then it has to be precompiled against a header file created by an RTE implementation that may not be the RTE implementation that is used in the

The vendor mode does not need to rely on predefined data structures and gives the individual RTE implementations the freedom for further optimizations

<span id="page-58-1"></span>**[SRS\_Rte\_00149] Support "Specification of Compiler Abstraction"** d

RTE implementations.

*Material:* Specification of Compiler Abstraction [\[8\]](#page-11-7)

implementations.

*Material:* Specification of Platform Types [\[9\]](#page-11-8)

**ments on Basic Software Modules"** d

**[SRS\_Rte\_00150] Support "Specification of Platform Types"** d

*Description:* The document "Specification of Compiler Abstraction" shall be supported by

*Description:* The document "Specification of Platform Types" shall be supported by RTE

<span id="page-58-0"></span>**[SRS\_Rte\_00151] Support RTE relevant requirements of the "General Require-**

Modules" shall be supported by RTE implementations: [SRS\_BSW\_00007] [SRS\_BSW\_00101] [SRS\_BSW\_00161] [SRS\_BSW\_00300] [SRS\_BSW\_00305] [SRS\_BSW\_00307] [SRS\_BSW\_00308] [SRS\_BSW\_00310] [SRS\_BSW\_00312] [SRS\_BSW\_00326] [SRS\_BSW\_00327] [SRS\_BSW\_00330] [SRS\_BSW\_00336] [SRS\_BSW\_00337] [SRS\_BSW\_00338] [SRS\_BSW\_00342] [SRS\_BSW\_00345] [SRS\_BSW\_00346] [SRS\_BSW\_00347] [SRS\_BSW\_00353] [SRS\_BSW\_00397] [SRS\_BSW\_00399] [SRS\_BSW\_00400] [SRS\_BSW\_00405] [SRS\_BSW\_00407] [SRS\_BSW\_00415] [SRS\_BSW\_00447]

requirements needs to be taken into account for the RTE.

— AUTOSAR CONFIDENTIAL —

<span id="page-58-3"></span>**[SRS\_Rte\_00171] Support for fixed and constant data** d

The following requirements of the "General Requirements on Basic Software

General Requirements on Basic Software Modules [\[10\]](#page-11-9), only a subset of the

Document ID 083: AUTOSAR\_SRS\_RTE

c*()*

<span id="page-58-2"></span>c*()*

c*()*

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

*Type:* valid

*Supporting*

*Description:*

*Supporting Material:*

c*()*

59 of 86

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting*

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Use Case:* –

<span id="page-59-1"></span>c*[\(RS\\_BRF\\_01816\)](#page-16-4)*

*Type:* valid

*Supporting*

*Rationale:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

60 of 86

*Material:* –

c*[\(RS\\_BRF\\_01304\)](#page-15-7)*

*Type:* valid

c*()*

between SWCs.

several SWCs.

avogadro).

access.

*Material:* Software Component Template [\[4\]](#page-11-3)

software component.

<span id="page-59-2"></span>**[SRS\_Rte\_00184] RTE Status "Never Received"** d

*Rationale:* Allows polling for updates.

updated.

*Dependencies:* [\[SRS\\_Rte\\_00110\]](#page-75-0)

*Dependencies:* [\[SRS\\_Rte\\_00176\]](#page-30-2)

*Description:* The RTE shall support the access to fixed and constant data shareable

*Rationale:* SWCs shall be able to access fixed data which are commonly defined for

*Use Case:* Definition of general constant values to be used by many SWCs (like pi,

*Description:* The RTE shall protect the data defined in NvBlockComponentType against

concurrent write and read access (by SWCs or NVRAM Manager).

The data of a NvBlockComponentType is shared amongst SWCs (and also with the NVM). The data needs to be protected against concurrent write and read

In case of Sender Receiver communication with last is best semantics, if the configuration requires, RTE shall support an update flag that indicates whether there has been an update of the data since the last read operation from the Software Component to the data element. The update flag shall be set during reception of the data by the RTE and reset during the read operation from the

This allows a Runnable Entity - that is, e.g., triggered by the FlexRay cycle - to

It shall be possible to refrain from re-reading the data element, if the data is not

Document ID 083: AUTOSAR\_SRS\_RTE

take action depending on the availability of new data.

— AUTOSAR CONFIDENTIAL —

<span id="page-59-0"></span>**[SRS\_Rte\_00178] Data consistency of NvBlockComponentType** d

**[SRS\_Rte\_00179] Support of Update Flag for Data Reception** d

The RTE shall support the RTE-Status "never received". This is the new initial status of each data element for which it is configured. This initial status will be

With the support of variant handling it is also possible to leave some variation until the RTE generation. Then the RTE Generator needs to support the

• Using the same ECU (hardware and software) for several vehicle lines. This leads to different communication matrices, which need to be used depending in which vehicle line the ECU is build in. Also the functionality

compatible interfaces to implement the sum of the system functionality.

• A project can choose out of different existing implementations of AUTOSAR SWCs respectively SW-compositions with same or

The RTE shall support the generation of the Application Software Component header file where "PreCompileTime" or "PostBuildLoadable" variability is left

Some variability may be defined as having the binding time "PreCompileTime" or "PostBuildLoadable". This variability has to be represented in the generated

Document ID 083: AUTOSAR\_SRS\_RTE

The existence of a Port is specified to be variable with a binding time "PreCompile". Then in the application software component header file the corresponding APIs could be wrapped in #IFDEFs so the compiler can actually

When the binding time is PostBuildLoadable the application software component header file shall consider the superset of all possible variants.

— AUTOSAR CONFIDENTIAL —

cleared when the first reception occurs.

system start or partition restart.

Variant Handling mechanism.

resolution of these variation points.

<span id="page-60-0"></span>**[SRS\_Rte\_00191] Support for Variant Handling** d

*Rationale:* This additional status establishes the possibility to check, whether a data

element has been changed since system start or partition restart.

*Use Case:* Get the information whether involved data have been received at any time since

*Description:* The RTE shall support the resolution and implementation of the AUTOSAR

may be slightly different in each vehicle line.

This addresses pre-built variant handling.

**[SRS\_Rte\_00201] Contract Phase with Variant Handling support** d

application software component header file.

benefit from the binding during compiling.

open and shall be resolved later.

*Description:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

61 of 86

*Material:* –

<span id="page-60-1"></span>c*[\(RS\\_BRF\\_01136\)](#page-15-5)*

*Type:* valid

*Dependencies:* –

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01616\)](#page-16-8)*

*Type:* valid

*Dependencies:* –

*Supporting*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

62 of 86

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-15-5)*

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-61-3"></span>c*[\(RS\\_BRF\\_01136\)](#page-15-5)*

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-15-5)*

*Type:* valid

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-15-5)*

*Type:* valid

<span id="page-61-0"></span>**[SRS\_Rte\_00202] Support for array size variants** d

*Dependencies:* This shall be resolved until "PreCompile" time.

component to run or not.

*Rationale:* Handling of optional functionality.

*Use Case:* Disabling trailer functionality if not used.

Entities shall be suppressed.

<span id="page-61-2"></span>**[SRS\_Rte\_00206] Support the selection of a signal provider** d

source post-build loadable.

to the ECU.

via the network.

to implement scalable algorithms.

model attribute.

*Description:* The RTE generator shall be able generate arrays whose size is depending on a

"Length of Arrays, size of Calibration Axis": depending on the system, the number of cylinders varies, values required per cylinder are combined in arrays

The RTE shall support the configuration - post-build time - a software

When the SWC does not run, the RTE needs to behave as if the software component does not exist, therefore all RTE events for that SWC's Runnable

*Rationale:* Software supporting a variable - but fixed during runtime - number of entities.

<span id="page-61-1"></span>**[SRS\_Rte\_00204] Support the selection / de-selection of SWC prototypes** d

*Dependencies:* The behavior of a "deselected" SW-Component prototype shall be defined.

*Description:* RTE shall support selection of a signal provider at "PostBuildLoadable" time.

— AUTOSAR CONFIDENTIAL —

The provider of a signal could come from one/several internal software

component, or via a network signal. The RTE shall support the selection of the

Support variants where the source of a signal can be either internal or external

A system where in one variant the temperature sensor is connected to the local ECU and is available locally, another variant the temperature value is provided

Document ID 083: AUTOSAR\_SRS\_RTE

**[SRS\_Rte\_00207] Support N to M communication patterns while unresolved vari-**

1:N or N:1 communication shall be possible.

one publisher is actually sending the data.

*Rationale:* Allow an easy access to data natively supported by Com.

<span id="page-62-2"></span>**[SRS\_Rte\_00232] Synchronization of runnable entities** d

This shall be available for PostBuildLoadable variants.

<span id="page-62-1"></span>**[SRS\_Rte\_00231] Support native interface between Rte and Com for Strings and**

The RTE shall support the synchronization of runnable entities.

*Rationale:* In some cases, multiple sensors or actuators have to be acquired or driven by different runnable entities at the same point of time.

— AUTOSAR CONFIDENTIAL —

activated, set, etc...) at the same point of time.

*Dependencies:* Global time service for synchronization over ECU is required.

synchronized between ECUs.

*Use Case:* On a Flexray cluster, some processus are time triggered and shall be

Synchronization means that the mechanisms that implement the runnable entity activation (OsAlarm, OsTask, OsEvent, etc...) are triggered (expired,

Synchronization shall be possible even if runnable entity are mapped to

different OsTasks, different OsPartitions, different cores or even different ECUs.

Document ID 083: AUTOSAR\_SRS\_RTE

In a system N:M communication shall be allowed when this communication is subject to a variation point. After all affecting variants have been resolved only

Some variants will have multiple components publish the same data. The receivers require the data from any publisher. But after variant resolving only

Com does support the sending / receiving of an array of uint8 natively. The Rte shall use this native interface if the communicated data type is supported by

**ations are affecting these communications** d

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-15-5)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* valid

Com.

*Description:*

*Rationale:*

*Supporting*

**uint8 arrays** d

*Description:*

*Supporting*

*Description:*

*Supporting*

63 of 86

*Material:* –

<span id="page-62-0"></span>c*[\(RS\\_BRF\\_01216\)](#page-15-8)*

c*()*

**[SRS\_Rte\_00238] Allow enabling of RTE-Feature to get the activating Event of**

*Rationale:* The Executable Entity's code shall be able to identify the actually activating

of the activated Executable Entity.

It is possible to request the activation of one Executable Entity by several Events. It shall be possible to identify the activating Event during the execution

A Executable Entity is defined to be activated by a "TimingEvent" as well as by a "DataReceivedEvent". During the execution of the Executable Entity the code needs to distinguish which activation source actually triggered the execution.

The RTE shall provide support for implementation of software component

A bypass consists in reading/modifying/writing a data for testing or rapid

A Rapid Prototyping tool/software vendor provides an implementation that can be integrated on a standard RTE. A Tier 1 supplier integrates the Rapid

Prototyping software in an AUTOSAR ECU. The Rapid Prototyping tool is used by an OEM on the ECU provided by the Tier 1 supplier to evaluate/test new

A "hookable" flag attached to data permits the RTE generator to enable RP preparation for the data element and thus ensure that resources are only

"Interesting" signals generated/consumed by SWCs are prepared for RP and subsequently made available for presentation to RP tool users by the RTE

Document ID 083: AUTOSAR\_SRS\_RTE

— AUTOSAR CONFIDENTIAL —

*Rationale:* To support the integration on a standard RTE of different implementations of

Event which caused the current execution of this Executable Entity.

**Executable Entity** d

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01392\)](#page-16-9)*

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-63-1"></span>c*[\(RS\\_BRF\\_01393\)](#page-16-10)*

<span id="page-63-2"></span>**[SRS\_Rte\_00244] Support for bypass** d

bypass.

prototyping purpose.

control algorithms.

<span id="page-63-0"></span>**[SRS\_Rte\_00254] Selectable RP Preparation** d

generator.

*Description:* The RTE shall support selectable data preparation for RP.

allocated where they are required.

bypass tools and software.

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

64 of 86

c*()*

*Type:* valid

**[SRS\_Rte\_00255] RP Memory Interface** d

*Description:* The RTE shall support a write-read access pattern for RP prepared data.

*Description:* The RP memory interface provided by the RTE shall support the enabling or

*Use Case:* Algorithm under test, i.e. the bypass functionality, is erroneous and the original

*Description:* The RTE generator shall support disabling the execution of runnable entities.

— AUTOSAR CONFIDENTIAL —

RP enables the bypass of existing functionality and therefore it may be necessary to disable the original runnable entity to prevent unwanted

The enable/disable decision is dynamic and may be selected by, for example, calibration tools, either prior to system start or change during run-time. The conditional execution of the original RunnableEntity is unrelated to the normal conditionality of the invocation, e.g. due to the presence of pre-scalers created by the RTE generator when multiple RteEvents are mapped to the task.

The introduction of bypass functionality replaces an existing algorithm and to reduce system load the original algorithm is not executed. The switch between the two algorithms occurs during run-time so that the behavior of the two can

Document ID 083: AUTOSAR\_SRS\_RTE

entity and thus disable the bypass functionality.

RP enables the bypass of existing functionality however the selection is dynamic and therefore it may be necessary to re-enable the original runnable

buffer rather than the data element.

value as modified by the RP tool.

disabling of bypass functionality.

algorithm must be re-enabled.

The write-read pattern results in the RTE generator writing each associated RP prepared data element to a RP buffer and subsequently reading from the RP

These modifications ensure that if an RP tool patches the write to the RP buffer then the value that is written by the RP tool to the RP buffer will be used by subsequent RTE generated code instead of the actual API parameter.

An RP tool intercepts writes to the RP global buffer and uses bypass functionality to change the written value. Since the RTE no longer uses the original but performs subsequent reads from the RP global buffer it will use the

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

<span id="page-64-0"></span>c*[\(RS\\_BRF\\_01393,](#page-16-10) [RS\\_BRF\\_01394\)](#page-16-11)*

<span id="page-64-1"></span>c*[\(RS\\_BRF\\_01393,](#page-16-10) [RS\\_BRF\\_01394\)](#page-16-11)*

**[SRS\_Rte\_00257] RunnableEntity Bypass** d

side-effects.

be compared.

**[SRS\_Rte\_00256] Conditional Bypass** d

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Use Case:*

65 of 86

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

66 of 86

*Dependencies:* –

*Material:* –

<span id="page-65-2"></span>c*[\(RS\\_BRF\\_01393,](#page-16-10) [RS\\_BRF\\_01394\)](#page-16-11)*

*Dependencies:* –

*Material:* –

*Type:* valid

*Material:* –

*Type:* valid

c*[\(RS\\_BRF\\_01393,](#page-16-10) [RS\\_BRF\\_01394\)](#page-16-11)*

<span id="page-65-0"></span>**[SRS\_Rte\_00258] RTE Generated Service Points** d

the stimulation occurs.

bypass values.

<span id="page-65-1"></span>**[SRS\_Rte\_00259] Manually Inserted Service Points** d

generated service points.

exported for subsequent tools.

contains multiple functionality.

c*[\(RS\\_BRF\\_01393,](#page-16-10) [RS\\_BRF\\_01394\)](#page-16-11)*

transferred to/from the RP tool.

*Description:* The RTE shall support the generation of service points.

A service point is a call of a service function provided by the service component

Data is sampled and/or stimulated at service points. During either sampling or stimulation the data is read and/or written from the memory associated with the data to/from a local buffer during the execution of the service point and hence

A service point placed before a runnable entity can be used to trigger the RP system. A service point placed after a runnable entity can be used to sample

In this scenario the service function signature of the BSW that provides the service is known by the SWC developer and manually inserted into the SWC's code when it is developed. The description of these service points is both an input to, and output from, the RTE generator however the generator's role is restricted to validating the manual service points do not conflict with the

Note that there is no requirement for the RTE generator to insert calls within generated code for manually inserted service points. However the RTE generator must ensure that the description of the SWC's service hooks is

A SWC developer implements the service function calls at the required positions within the RunnableEntity's code, typically one right before and a second one right after every area to be prepared for bypassing. This mechanism might be used in migration scenarios where a RunnableEntity

Document ID 083: AUTOSAR\_SRS\_RTE

— AUTOSAR CONFIDENTIAL —

The service function is responsible for sampling (reading) and stimulating (writing) the bypass data. The action of sampling may then trigger the RP system to perform the bypass (this may involve the communication of the sampled data to an external system for computation) ready for reading when

(typically a BSW module, not a SwServiceComponentType).

*Description:* The RTE generator shall support manually inserted service points within SWCs.

The RP interface documentation shall describe the elements of the RP memory interface provided by the RTE and their relationship to the bypassed SWCs and

The RP interface documentation provides the standardized mechanism for an RP tool to determine the use of memory, e.g. buffers and flags, of the RP

(including their relationship to SWCs) and their usage (e.g. the use as pre- and

The RP interface documentation describes the symbol of the buffer used by the RP memory interface to implement the write-read cycle. Using this information, along with address information from the linker output, the RP tool can provide

The Rte shall execute transformer chains for SWC communication for Senders,

Modification or extension of data is often necessary within the communication between Software Components in inter-ECU communication in a way which is

Extend the data with checksums which are created at the sender's and checked

Data Transformation requires space to be executed on. As the Rte coordinates

Document ID 083: AUTOSAR\_SRS\_RTE

the execution of transformers, also the Rte has to provide the buffer the

Receivers, Servers and Clients of Sender/Receiver and Client/Server

Serialize complex data which are sent over a communication bus and

<span id="page-66-1"></span>**[SRS\_Rte\_00248] The Rte shall provide the buffer for the data transformation** d

— AUTOSAR CONFIDENTIAL —

The same documentation also describes the generated service points

**[SRS\_Rte\_00247] The Rte shall execute transformer chains for SWC communi-**

**[SRS\_Rte\_00260] RP Interface Documentation** d

service points.

prepared RTE.

post-hooks).

direct access to the buffer.

inter-ECU communication.

at the receiver's side RTE.

transformers work on.

transparent for the Software Components.

de-serialized them at the receiver's RTE.

*Description:* The Rte shall provide the buffer for the data transformation.

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

**cation** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

67 of 86

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01316\)](#page-15-2)*

*Type:* valid

*Use Case:* –

*Material:* –

*Dependencies:* SRS\_Rte\_00247

<span id="page-66-0"></span>c*[\(RS\\_BRF\\_01393,](#page-16-10) [RS\\_BRF\\_01394\)](#page-16-11)*

<span id="page-67-1"></span>**[SRS\_Rte\_00249] The Rte shall provide transformation errors to the SWCs** d

*Description:* The Rte shall provide transformation errors to the SWCs to enable them to

*Use Case:* Safety related SWCs want to distinguish between deserialization error and

*Rationale:* SWCs are not only interested in the fact that communication failed but they also

**[SRS\_Rte\_00253] The RTE shall execute data transformation for SWC/BSW com-**

*Description:* The Rte shall execute data transformation for SWC/BSW communication for

<span id="page-67-2"></span>**[SRS\_Rte\_00250] The Rte shall provide size indications of variable size arrays to**

— AUTOSAR CONFIDENTIAL —

*Description:* The Rte shall provide size indications of variable size arrays to SWCs.

*Use Case:* Bus load efficient transmission of arrays with a variable size.

Senders, Receivers of Sender/Receiver intra-ECU communication.

Transformation of data is often necessary within the communication between Software Components or Basic Software Modules in intra-ECU communication

Transform different representations of data structures between Software Components or Basic Software Modules within one ECU - e.g. between

SWCs which send variable size arrays to other SWCs are the only instances which know how many elements of the variable size array are filled with valid data. These SWC can indicate the number of valid elements to the Rte. Then, the Rte can consider that information and transmit only the valid elements to

Document ID 083: AUTOSAR\_SRS\_RTE

might need more detailed information which transformer failed with which error.

react accordingly to errors.

failed checksum checking.

in a transparent way.

the receiver. *Dependencies:* SRS\_Rte\_00202, SRS\_Rte\_00247

NvBlockSwComponentType and DCM.

c*[\(RS\\_BRF\\_01316\)](#page-15-2)*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

**SWCs** d

*Rationale:*

*Supporting*

68 of 86

*Material:* –

c*[\(RS\\_BRF\\_01316\)](#page-15-2)*

*Material:* –

<span id="page-67-0"></span>c*[\(RS\\_BRF\\_01316\)](#page-15-2)*

*Type:* valid

*Dependencies:* SRS\_Rte\_00247

**munication within one ECU** d

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01316\)](#page-15-2)*

*Type:* valid

<span id="page-68-1"></span>**4.1.8 VFB Tracing**

*Type:* valid

*Use Case:* DLT, Debugging

*Material:* VFB90, VFB\_C10

etc).

<span id="page-68-3"></span>**[SRS\_Rte\_00008] VFB tracing configuration** d

traced.

*Material:* VFB Specification (VFB90)

<span id="page-68-4"></span>**[SRS\_Rte\_00192] Support multiple trace clients** d

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-68-0)

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-68-0)

*Description:*

*Supporting*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_02272\)](#page-17-1)*

*Type:* valid

*Use Case:* –

c*[\(RS\\_BRF\\_02272\)](#page-17-1)*

*Description:*

*Supporting*

69 of 86

*Type:* valid

*Use Case:* –

c*[\(RS\\_BRF\\_02272\)](#page-17-1)*

<span id="page-68-0"></span>**[SRS\_Rte\_00005] The RTE generator shall support "trace" builds** d

*Rationale:* Allow monitoring of VFB communication and runtime behavior.

statically during RTE generation.

*Dependencies:* [\[SRS\\_Rte\\_00045\]](#page-68-2), [\[SRS\\_Rte\\_00008\]](#page-68-3)

<span id="page-68-2"></span>**[SRS\_Rte\_00045] Standardized VFB tracing interface** d

If the RTE provides means for tracing which cost additional RAM and/or ROM and/or RUNTIME in the ECU. It shall be possible to switch these features off

In 'trace' build the RTE implementation shall provide a standardized interface to

When in 'trace' build the RTE generator inserts hook calls at interesting points (e.g. API invocation, interactions with COM, task start, Runnable Entity start,

existing trace tools quickly - this will promote the adoption of AUTOSAR ECUs.

The VFB tracing interface shall be configurable to interface with the AUTOSAR

If the RTE is configured for tracing communication across the VFB, it shall be possible to detail the configuration of the RTE for what has to be logged and

Document ID 083: AUTOSAR\_SRS\_RTE

VFB Specification (VFB90); VFB Specification V1.03, Sect. 4.4.3, p. 94 An RTE implementation can define 'null' implementations of the hooks - to enable an RTE to build - but then permit them to be re-implemented by tool vendors to target vendor specific interfaces to standard tracing tools.

make data values and events available to VFB tracing tools.

*Rationale:* By defining a standardized VFB tracing interface tool vendors can adapt

Diagnostic Log and Trace [\[11\]](#page-11-10) functionality.

*Rationale:* Tracing only of interesting signals/activations/system states, to reduce

— AUTOSAR CONFIDENTIAL —

overhead in RAM+RUNTIME.

*Description:* The RTE Generator shall be able to support multiple trace clients for the same

*Rationale:* It shall be possible to configure several trace functions on the same trace event.

*Use Case:* The Debugger and the Diagnostic Log and Trace (DLT) are interested in the

The individual trace functions shall not need to know about each other.

The 'trace' builds of the RTE generator shall support tracing of sender-receiver

The 'trace' builds of the RTE generator shall support the tracing of client-server

The RTE should provide means for the tracing of transported signals of client-server communication. It should be possible to trace both intra-ECU and

The RTE should provide means for the tracing of transported signals of sender-receiver communication. It should be possible to trace both intra-ECU

*Type:* valid

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

70 of 86

*Material:* –

c*[\(RS\\_BRF\\_02272\)](#page-17-1)*

*Type:* valid

*Use Case:* –

c*[\(RS\\_BRF\\_02272\)](#page-17-1)*

*Type:* valid

*Use Case:* –

c*[\(RS\\_BRF\\_02272\)](#page-17-1)*

*Type:* valid

trace event.

same trace event.

signals on the VFB.

<span id="page-69-0"></span>**[SRS\_Rte\_00003] Tracing of sender-receiver communication** d

and inter-ECU communication. *Rationale:* Log data and supply it for debugging purposes.

<span id="page-69-1"></span>**[SRS\_Rte\_00004] Tracing of client-server communication** d

inter-ECU communication. *Rationale:* Log data and supply it for debugging purposes.

<span id="page-69-2"></span>**4.1.9 Application Software Component Initialization and Finalization**

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-69-3"></span>**[SRS\_Rte\_00052] Initialization and finalization of components** d

*Dependencies:* [\[SRS\\_Rte\\_00008\]](#page-68-3)

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-68-0)

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-68-0)

*Material:* VFB Specification (VFB90)

*Material:* VFB Specification (VFB90)

communication.

The RTE shall support initialization and finalization of Application Software

The term "initialization of a component" refers to the phase of a software components life cycle which will be executed before entering the normal operational mode, normally in order to set up an appropriate environment for

The term "finalization of a component" refers to the phase of a software

states to run states and back to the inoperational states of the

conceptually with modules of the basic software via the RTE.

*Description:* The RTE generator shall respect the invocation order of Runnable Entities as

SW-Components or in the configuration of the RTE.

The invocation order of Runnable Entities may be of importance to the

A control loop implemented with several SW-Components. The execution of the individual Runnable Entities of this control loop shall be respected by the

Document ID 083: AUTOSAR\_SRS\_RTE

The invocation order may be provided with the description of the

**[SRS\_Rte\_00239] Support rule-based initialization of composite DataPrototypes**

— AUTOSAR CONFIDENTIAL —

Reading application specific parameters from non-volatile RAM while initialization application specific software component, writing application specific parameters to the non-volatile RAM while finalization of the Application

components life cycle which will be executed after the normal operational mode, normally in order to reset the operational environment to a determined state.

The general ECU life-cycle is characterized by transitions from inoperational

ECUStateManager. When in run states the OS scheduler is responsible for the ECUs schedule and Runnable Entities will be executed with respect to the OS scheduler. In all other states the ECUStateManager is responsible for schedule of the ECU, but Runnable Entities can only be executed in synchronous and sequential way. Since the initialization and finalization phase of components refer to the transition from inoperational state to run states or vice versa, the Runnable Entities given for initialization and finalization can be executed synchronously as well as asynchronously depending on the intention of the system designer. That means the RTE shall provide means to invoke those Runnable Entities in the one or the other way and shall ensure that Runnable Entities of Application Software Components always communicate at least

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

<span id="page-70-0"></span>c*()*

71 of 86

*Type:* valid

*Dependencies:* –

c*()*

Components.

*Dependencies:* SWS ECUStateManager

*Material:* VFB Specification (Sched42)

Software Component.

generated RTE code.

*Material:* Software Component Template [\[4\]](#page-11-3)

**and compound primitive DataPrototypes** d

<span id="page-70-1"></span>**[SRS\_Rte\_00070] Invocation order of Runnable Entities** d

specified in the input information.

functionality of the algorithm or its timing.

executing the application.

The RTE shall support the rule-based initialization of composite DataPrototypes and compound primitive DataPrototypes.

R-Port feature of RTE shall be used which ends up in a plenty of

• explicit list of values, rest shall be initialized with a given value

Init values are required at sender and receiver side if the UNCONNECTED

The RTE shall support the execution of initialization runnable entities as a part of startup sequence controlled by the Bsw Manager and delay the start of

The rule shall support the following cases: • same value for all elements

<span id="page-71-0"></span>**[SRS\_Rte\_00240] Support of init runnables for initialization purposes** d

timing events until the end of the startup sequence.

*Rationale:* Simpler approach to initialize data inside a software-component other than to

*Use Case:* Define initialization runnables without being aware of integration details like

*Description:* The RTE API (for a particular programming language) shall be compiler and

statement about RTE implementation and not RTE behavior.

— AUTOSAR CONFIDENTIAL —

There shall be no need to change an Application Software Component

In addition the RTE should, ideally, also be retargetable (i.e. portable) with minimum effort. This is explicitly not stated as an RTE requirement since it is a

source-code when the component is moved between ECUs and/or the compiler

Document ID 083: AUTOSAR\_SRS\_RTE

ValueSpecifications.

use mode-management.

ECU modes.

*Material:* Software Component Template [\[4\]](#page-11-3)

<span id="page-71-2"></span>**[SRS\_Rte\_00100] Compiler independent API** d

is changed.

platform independent.

*Use Case:* SWCs with many interfaces

*Type:* valid

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Supporting*

<span id="page-71-1"></span>**4.1.10 API**

*Rationale:*

*Supporting Material:*

<span id="page-71-3"></span>c*()*

72 of 86

*Type:* valid

*Dependencies:* – *Use Case:* –

c*()*

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

For parameters which are typed by an AUTOSAR data type the RTE API shall either use data types related to the whole AUTOSAR data type or data types

Dependent from the SWCs implementation either usage of Base Type related types (comprising only the "C" implementation aspect) or full AUTOSAR data type related types (comprising the semantic of the data type as well) is more advantageous. This depends how many library functions are used in the SW-C's implementation. In general the RTE shall support both typing to avoid unnecessary type casts as far as possible and to support strong type checking.

In the context of this requirement, primitive data types include integers (both

related to the used Base Type. The kind of API is defined in the SWC-Description and is part of the contract phase input.

**[SRS\_Rte\_00168] Typing of RTE API.** d

*Use Case:* Strong type checking with a static code analyzer.

string) shall be passed by value.

*Rationale:* Pass by value is efficient for small data types.

**[SRS\_Rte\_00059] RTE API shall pass "in" primitive data types by value** d

*Description:* An API input parameter that is a primitive data type (with the exception of a

signed and unsigned), floating point and opaque types.

<span id="page-72-1"></span>**[SRS\_Rte\_00060] RTE API shall pass "in" composite data types by reference** d

*Description:* The RTE API shall pass all input parameters that are composite data types (i.e.

*Description:* The RTE API shall pass 'in/out' and "out" formal parameters by reference. *Rationale:* Required so that modifications to the actual parameters made by the called

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

a record or an array) or strings by reference.

*Rationale:* Pass by reference is efficient for large data types.

*Material:* [\[SRS\\_Rte\\_00036\]](#page-19-0) - Assignment to OS Applications.

function are visible to the caller.

<span id="page-72-2"></span>**[SRS\_Rte\_00061] "in/out" and "out" parameters** d

*Type:* valid

*Description:*

*Rationale:*

*Supporting*

*Dependencies:* –

*Material:* –

<span id="page-72-0"></span>c*[\(RS\\_BRF\\_01024\)](#page-15-6)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* –

*Supporting*

*Supporting Material:*

c*()*

c*()*

73 of 86

*Use Case:* –

*Material:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting*

*Description:*

*Supporting Material:*

*Description:*

74 of 86

c*()*

<span id="page-73-1"></span>**[SRS\_Rte\_00115] API for data consistency mechanism** d

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-27-2) - data consistency mechanism.

**[SRS\_Rte\_00075] API for accessing per-instance memory** d

*Rationale:* Required by the software component template *Dependencies:* [\[SRS\\_Rte\\_00013\]](#page-24-0) - per-instance memory.

per-instance memory for reading and writing.

and RTEExit API calls should be used.

<span id="page-73-2"></span>**[SRS\_Rte\_00107] Support for INFORMATION\_TYPE attribute** d

values "data" and "event".

in an AUTOSAR interface.

*Rationale:* Required by VFB Specification.

*Material:* VFB Requirements (VFB\_C60, Sched70)

*Description:* The RTE shall provide an API to access the data consistency mechanism(s). *Rationale:* The data mechanism may rely on AUTOSAR OS mechanisms (e.g. resources)

which cannot be accessed directly by Application Software Components.

The RTE generator shall generate an API in the application header file through

which the Runnable Entities of a component instance can access their

"per-instance memory" is synonymous to "Individual data of a component

The RTE does not impose a data consistency mechanism on access to per-instance memory. If a component requires consistency then the RTEEnter

The RTE generator shall support the INFORMATION\_TYPE attribute with

The RTE generator shall support different information types for each data item

The RTE generator shall raise a configuration-time error if the specification of

Document ID 083: AUTOSAR\_SRS\_RTE

INFORMATION\_TYPE is inconsistent for sender and receiver.

— AUTOSAR CONFIDENTIAL —

instance" described in Software Component Template [\[4\]](#page-11-3)

*Supporting*

c*()*

<span id="page-73-0"></span>c*()*

*Supporting Material:*

*Type:* valid

*Description:*

*Supporting*

*Description:*

75 of 86

*Type:* valid

*Dependencies:* – *Use Case:* –

c*()*

c*()*

VFB Specification v1.03, p. 40

Buffering shall be "last\_is\_best".

VFB Specification v1.03, Section 4.1.7.4 VFB Specification v1.03, Table 4-15 VFB Specification v1.04, p. 61 line 14

Specification of an initial value is required.

Specification of "LIVELIHOOD" is required.

The "TIME\_FOR\_RESYNC" is not specified.

direct support if AUTOSAR COM is used).

shall use the specifications for the receiver.

*Use Case:* The INIT\_VALUE is different in the sender- and receiver com spec.

attribute (sender and receiver).

<span id="page-74-1"></span>**[SRS\_Rte\_00109] Support for RECEIVE\_MODE attribute** d

"activation\_of\_runnable\_entity".

an AUTOSAR interface.

*Rationale:* Derived from the VFB Specification.

*Dependencies:* [\[SRS\\_Rte\\_00068\]](#page-20-2) - Signal initial values.

*Material:* VFB Specification v1.03, p. 42

*Rationale:* The input information can contain conflicting values for the INIT\_VALUE

"data\_read\_access", "wake\_up\_of\_wait\_point" and

— AUTOSAR CONFIDENTIAL —

The "LIVELIHOOD" is not specified.

<span id="page-74-0"></span>**[SRS\_Rte\_00108] Support for INIT\_VALUE attribute** d

Specification of "TIME\_FOR\_RESYNC" is required.

When "data" is specified, the RTE shall presume the following; Receive mode shall be (explicit read) "data\_read\_access".

When "event" is specified, the RTE shall presume the following:

An attempt to redefine the presumptions shall cause a configuration time error.

The RTE generator shall support the INIT\_VALUE attribute for both intra-ECU and inter-ECU communication (though the latter is expected to requires no

If an initial value is specified for a receiver and not a sender (or vice versa) the RTE generator shall apply the same initial value to both sender and receiver. If an initial value is specified for both sender and receiver the RTE generator

The RTE generator shall support the RECEIVE\_MODE attribute with the values

The RTE generator shall support different receive modes for each data item in

Document ID 083: AUTOSAR\_SRS\_RTE

Failure to fulfill the presumptions shall cause a configuration time error.

*Supporting Material:*

*Type:* valid

*Rationale:* –

*Use Case:* –

*Type:* valid

*Rationale:* –

*Use Case:* –

*Description:*

76 of 86

*Description:*

*Supporting Material:*

c*()*

<span id="page-75-0"></span>c*()*

VFB Specification v1.03, p. 43

port name and data item name.

include the port name and data item name.

configuration time.

**[SRS\_Rte\_00110] Support for BUFFERING attribute** d

item in an AUTOSAR interface.

VFB Specification v1.03, p. 43

data shall overwrite existing data.

<span id="page-75-1"></span>**[SRS\_Rte\_00111] Support for CLIENT\_MODE attribute** d

*Dependencies:* [\[SRS\\_Rte\\_00049\]](#page-19-1) - construction of task bodies.

"synchronous" and "asynchronous".

operation in an AUTOSAR interface.

*Dependencies:* [\[SRS\\_Rte\\_00033\]](#page-29-1) - Serialization of Server Runnable Entities.

When "last\_is\_best" is specified the RTE generator

shall include the port name and data item name.

include the port name and data item name.

Shall discard new data if the queue is full.

When "data\_read\_access" is specified the RTE generator shall create a non-blocking read API for the data item. The name of the API could include the

When "wake\_up\_of\_wait\_point" is specified the RTE generator shall create a blocking read API for the data item. The name of the API shall include the port name and data item name. The API could support a timeout specified at

When "activation\_of\_runnable\_entity" is specified the RTE generator shall invoke a Runnable Entity when data is received passing the received data as parameters to the Runnable Entity. The name of the Runnable Entity could

The RTE generator shall support the BUFFERING attribute with the values "last\_is\_best" (sender/receiver only), "queue" and "no" (client/server only). The RTE generator shall support different buffering specifications for each data

Shall create a non-consuming read API for the data item. The name of the API

Shall create a consuming read API for the data item. The name of the API shall

Shall store received data shall be stored in a single-element queue and new

Shall store received data in a queue (the length of which is specified by the

When "no" or "queue" is specified for client/server see [\[SRS\\_Rte\\_00033\]](#page-29-1).

The RTE generator shall support the CLIENT\_MODE attribute with the values

The RTE generator shall support different client mode specifications for each

Document ID 083: AUTOSAR\_SRS\_RTE

When "queue" is specified for sender/receiver the RTE generator

"queue" attribute value) accessed on a first-in-first-out basis.

— AUTOSAR CONFIDENTIAL —

Note the queues may be implemented by either the RTE or by COM.

*Supporting Material:*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00069\]](#page-21-0)

*Description:*

*Supporting*

*Description:*

*Supporting Material:*

<span id="page-76-2"></span>c*()*

77 of 86

<span id="page-76-1"></span>c*()*

d

<span id="page-76-0"></span>c*()*

VFB Specification v1.03, p. 51

**[SRS\_Rte\_00121] Support for FILTER attribute** d

deployment.

*Material:* VFB Specification v1.03, p. 44

When "synchronous" is specified the RTE generator

API could include the port name and operation name.

When "asynchronous" is specified the RTE generator

both Runnable Entities are mapped to the same task.

value shall specify the filter type used.

*Rationale:* Same behavior independent of RTE implementation and component

**[SRS\_Rte\_00147] Support for communication infrastructure time-out notification**

*Use Case:* When the "vehicle speed" signals is not updated because of communication

The value is specified as "timeout" in combination with

— AUTOSAR CONFIDENTIAL —

The RTE shall support the notification of time-outs on cyclically received

The deadline monitoring has to be enabled for these signals and the callback

This is only applicable for sender-receiver communication with info-type "data".

infrastructure errors it needs to be indicated to the SW-Components interested.

The value is specified as "aliveTimeout" in the Software Component Template

Document ID 083: AUTOSAR\_SRS\_RTE

"needsOutdatedIndication" in the System Template (SystemSignal). COM already performs the "deadline monitoring" and notifies the RTE.

in an AUTOSAR interface.

signals/signal-groups via COM.

has to be configured in COM.

*Rationale:* Indicate the missing update of signals received via COM.

nonBSW Feature list (v0.40) F049

[\[4\]](#page-11-3) (Required ComSpec).

the API could include the port name and operation name.

should ignore any timeout specified for intra-task communication.

Shall create an API that invokes the operation synchronously. The name of the

Shall support a timeout specified at the configuration time. The RTE generator

Shall create an API that invokes the operation asynchronously. The name of

Reject configurations that specify asynchronous invocation of server where

The RTE generator shall support the FILTER attribute. If specified, the attribute

The RTE generator shall support different filter specifications for each data item

The RTE generator shall ensure that value-based filtering is available for all receivers whether communication occurs via COM or is handled by the RTE.

**[SRS\_Rte\_00078] Support for Data Element Invalidation** d

components.

communication.

<span id="page-77-2"></span>**[SRS\_Rte\_00094] Communication and Resource Errors** d

*Dependencies:* [\[SRS\\_Rte\\_00084\]](#page-77-0) - Support infrastructural errors.

be defined by WP RTE.

<span id="page-77-0"></span>**[SRS\_Rte\_00084] Support infrastructural errors** d

Software Component Template [\[4\]](#page-11-3)

invalid Data Element shall be supported.

**[SRS\_Rte\_00122] Support for Transmission Acknowledgement** d

The RTE shall support the invalidation of Data Elements.

*Rationale:* The "canInvalidate" communication attribute shall be visible to the software

*Description:* The RTE generator shall support Transmission Acknowledgement for outgoing

acknowledgement and handle the successful / failed transmission.

The RTE shall handle errors related to communication or resources. The RTE is required to handle communication errors (e.g. message transmission failed) and resource errors (e.g. network not available) and to

VFB v1.03 explicitly delegates the definition of the error handling mechanism to

Document ID 083: AUTOSAR\_SRS\_RTE

notify the relevant software component through the RTE API.

— AUTOSAR CONFIDENTIAL —

*Rationale:* Allow the transmitting Application Software Component to wait for the

The RTE shall provide an API to invalidate a Data Element and to query if a Data Element has been invalidated. Also a notification on the reception of an

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* valid

*Rationale:* –

*Use Case:* –

*Type:* valid

*Supporting*

*Description:*

*Supporting Material:*

c*()*

78 of 86

c*()*

*Use Case:* Data invalid

*Description:*

*Supporting*

<span id="page-77-1"></span>c*()*

The RTE API shall support the forwarding of infrastructural errors (see [\[3\]](#page-11-2)) to components. This can occur synchronously with API calls (e.g. read, send) or asynchronously (i.e. activation of Runnable Entity). Infrastructural errors include communication and resource errors and are split into two groups:

If the RTE detects an error which is specific to the current processed data.

If the RTE detects an error which is not specific to the current processed data.

The RTE shall pass the application error ID together with the communication reply from the server to the client. The RTE shall only pass the application

For client-server communication, the application SW components require a method to transfer application specific errors under the condition that there are

The remaining bit0..bit5 may describe the specific error.

<span id="page-78-0"></span>**[SRS\_Rte\_00123] The RTE shall forward application level errors from server to**

*Use Case:* A crypto library provides a server. An application error should be returned if the

**[SRS\_Rte\_00124] API for application level errors during Client Server communi-**

— AUTOSAR CONFIDENTIAL —

The RTE shall communicate application level errors on the same path as

The RTE shall receive error information from the server operation's return

This requirement enables the efficient use of return values to pass error IDs. By a common use of the return value for structural and application errors, the

Document ID 083: AUTOSAR\_SRS\_RTE

Immediate Infrastructure Error:

Overlayed Errors are set using bit6.

*Dependencies:* [\[SRS\\_Rte\\_00094\]](#page-77-2) - Communication and Resource Errors.

Software Component Template [\[4\]](#page-11-3)

error, if no structural error is present.

*Dependencies:* [\[SRS\\_Rte\\_00124\]](#page-78-1) - API for application level server errors.

arguments of the call are miss-configured.

structural errors of the communication stack.

application only has to check once for "OK". *Dependencies:* [\[SRS\\_Rte\\_00123\]](#page-78-0) - Forwarding of application level server errors.

no structural errors on the communication path.

Overlayed Error:

VFB Specification [\[3\]](#page-11-2)

*Rationale:* VFB Specification [\[3\]](#page-11-2)

*Description:*

*Use Case:* –

*Type:* valid

*Supporting Material:*

c*()*

**client** d

*Description:*

*Rationale:*

*Supporting*

<span id="page-78-1"></span>c*()*

**cation** d

*Description:*

*Rationale:*

79 of 86

*Material:* –

*Type:* valid

value.

*Use Case:*

*Supporting*

c*()*

*Material:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting*

c*()*

80 of 86

c*()*

Rte\_StatusType sqrt(Rte\_Instance self, Double p, Double \*result)

if (p < (Double)0.0) } /\* Set application error \* (API to be defined) \*/

\*result = (Double)sqrt(p); return RTE\_E\_OK;

*Rationale:* Required by the VFB Specification

VFB Specification

over different channels.

but shall have no effect.

<span id="page-79-2"></span>**[SRS\_Rte\_00139] Support for unconnected ports** d

*Material:* Software Component Template [\[4\]](#page-11-3)

<span id="page-79-1"></span>**[SRS\_Rte\_00137] API for mismatched ports** d

return ERROR\_IMAGINARY\_NUMBER;

<span id="page-79-0"></span>**[SRS\_Rte\_00089] Independent access to interface elements** d

between the same end-points (ports).

the input parameters and return "no error".

*Description:* The RTE API shall support independent access to data items (sender-receiver

Data items (or operations) in an interface form multiple logical channels

Each logical channel is handled independently - data can be sent and received or operations invoked without reference to other logical channels. Since logical channels are independent there is not guarantee of consistency between sends

The RTE generator shall provide null API calls for data elements or operations

The API for an unconnected provided data element or operation shall discard

A provided sender-receiver port defines two data elements 'a' and 'b' yet is required by a port with only element 'a'. The API call for 'b' shall be generated

Document ID 083: AUTOSAR\_SRS\_RTE

— AUTOSAR CONFIDENTIAL —

for ports where more elements/operations are provided than required.

interface) or operations (client-server interface).

}

{

{

The RTE shall handle ports, whether required or provided, that are not

a dedicated status code that the server is not connected.

In a variant rich system design unconnected ports can occur.

input parameters and return "no error".

possible to generate an RTE anyways.

generation if strict checking is enabled.

<span id="page-80-0"></span>**[SRS\_Rte\_00155] API to access calibration parameters** d

parameters.

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-42-0) - Support of Calibration.

*Use Case:* The RTE Generator issues a warning for each unconnected R-Port during the

*Rationale:* The SW-C source code shall use a dedicated API to access the calibration

— AUTOSAR CONFIDENTIAL —

unconnected ports for software components.

The APIs for an unconnected required sender/receiver port shall return a dedicated status code that the sender is not connected. The result value shall

The API to call a client-server port for an unconnected required port shall return

The API to collect the result from an asynchronous client-server port for an unconnected required port shall return a dedicated status code that the server

The API for an unconnected provided sender/receiver port shall discard the

In a component based system design there is a high chance to end up with

The RTE Generator shall support generating an RTE with unconnected

The strict checking of unconnected R-Ports shall be supported via configuration

During the development of an ECU there are intermediate building states when not all needed communication partners are available yet, however it shall be

The SW-C and basic software module source code shall be independent from the actual calibration method (data emulation with SW or HW support) chosen for the needed calibration parameters. To abstract from the different access methods to calibration parameters the RTE and SchM shall provide an API.

Document ID 083: AUTOSAR\_SRS\_RTE

*Type:* valid

connected.

be the init value.

is not connected.

*Material:* Software Component Template [\[4\]](#page-11-3)

R-Ports.

as well.

*Dependencies:* [\[SRS\\_Rte\\_00139\]](#page-79-2)

*Use Case:* A not connected port of a software component.

<span id="page-80-1"></span>**[SRS\_Rte\_00200] Support of unconnected R-Ports** d

*Dependencies:* [\[SRS\\_Rte\\_00200\]](#page-80-1)

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Description:*

81 of 86

c*()*

*Material:* –

*Type:* valid

*Type:* valid

c*()*

The SW-C code uses the same API call regardless whether the calibration parameter is stored directly in ROM or is stored in a structure to support data

For explicit sender-receiver communication, when it is configured, the RTE generator shall provide an API returning the value of a primitive DataElement

Many calls to RTE\_Read() are expected for Application SWCs. Allow the RTE to generate efficient code which does not need special code optimization

The RTE shall provide an API to read a system constant value. This API shall

Document ID 083: AUTOSAR\_SRS\_RTE

be usable for the C-preprocessor code or the C-compiler code. Support for the following kinds if information shall be generated:

• Read the actual value of the SystemConstantDef • Read the setting of an attribute (e.g. array size)

— AUTOSAR CONFIDENTIAL —

• Check the existence of a variable element

emulation with SW support.

compilers to benefit from.

<span id="page-81-1"></span>**[SRS\_Rte\_00185] RTE API with Rte\_IFeedback** d

<span id="page-81-2"></span>**[SRS\_Rte\_00203] API to read system constant** d

*Material:* Software Component Template [\[4\]](#page-11-3) chapter "Measurement & Calibration"

directly in the C-language return statement of the API. *Rationale:* When the SWC implementation does not need the Std\_ReturnType value, this more efficient API returns the result as a return value.

*Description:* The RTE shall support the generation of an API to retrieve the transmission acknowledgement in an implicit communication. *Rationale:* Allow to query the transmission state also for implicit communication.

*Use Case:* Enable a Runnable Entity to check whether the information provided from the last execution (in an implicit API) has actually been transmitted.

<span id="page-81-0"></span>**[SRS\_Rte\_00183] RTE Read API returning the dataElement value** d

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01304\)](#page-15-7)*

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Supporting*

*Description:*

82 of 86

c*()*

c*()*

The software module implementation can use the value of the system constant

The software module implementation can query the existence of a variable

This is applicable for Basic Software as well as for application software

is [\[SRS\\_Rte\\_00171\]](#page-58-3) which might lead to the same implementation.

The existence of a Port is specified to be variable with a binding time "PreCompile". The implementation of the SWC can query the value of the system constant used to enable/disable the port, in order to change its

On multi-core systems, the APIs to enter and exit exclusive areas shall ensure that no two entities may run inside the same exclusive area at any one time, neither by preemption nor by parallel execution of multiple entities on different

The RTE Generator shall create exactly one software module header file to be explicitly included in each C/C++ application or basic software component type that defines that component's RTE API. There may be a hierarchy of include

Required to define API mapping and to perform optimizations and monitoring

The software component header file is generated and can therefore include component specific information, including task header files for zero-overhead

Document ID 083: AUTOSAR\_SRS\_RTE

— AUTOSAR CONFIDENTIAL —

For systems where the BSW modules can safely be executed in multiple partitions, possibly running on multiple cores, access to shared data shall be

*Dependencies:* This requirement is dedicated to variant handing, a more generic requirement

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Material:* –

c*[\(RS\\_BRF\\_01160\)](#page-15-4)*

<span id="page-82-1"></span>**4.1.11 C/C++ API**

*Description:*

*Rationale:*

83 of 86

*Dependencies:* – *Use Case:* –

*Type:* valid

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-15-5)*

*Type:* valid

in its execution code.

<span id="page-82-0"></span>**[SRS\_Rte\_00242] Support for Cross-Core Exclusive Areas** d

<span id="page-82-2"></span>**[SRS\_Rte\_00087] Software Module Header File generation** d

targeted for specific components.

files implicitly included.

access to OS facilities.

protected across partition and core boundaries.

element.

behavior.

cores.

*Use Case:* BSW running on multi core systems.

*Dependencies:* [\[SRS\\_Rte\\_00046\]](#page-28-0)

components.

This requirement does not preclude a component including its own header files.

The RTE generator shall provide mechanisms to initialize and finalize the RTE

Step 1: set all initial values of the communication and mode machine instances

The RTE startup shall support the startup of SW-C and BSW modules mapped to different OS applications, specifically different cores and memory partitions.

treat the communication with application SW-Cs like unconnected remote

Step2: start the schedule and communication of all application SW-Cs

*Use Case:* Initialize the mode management and the scheduling of BSW before initializing

<span id="page-83-3"></span>**[SRS\_Rte\_00195] No activation of Runnable Entities in terminated or restarting**

When a partition is terminated or restarting, the RTE shall ensure that RTEEvents will not activate Runnable Entities of the terminated or restarting OS-Application (RTE may use OS means to implement this requirement).

environment has been cleaned up. This should be enforced by RTE.

— AUTOSAR CONFIDENTIAL —

Terminated partitions shall not be executed. The RTE shall ensure that they will

During restarting activities partitions are not ready to be executed before their

Document ID 083: AUTOSAR\_SRS\_RTE

and executing the Application SW-Components.

<span id="page-83-1"></span>Requirements for component finalization are considered above [\[SRS\\_Rte\\_00052\]](#page-69-3).

*Supporting Material:*

*Type:* valid

*Description:*

*Supporting*

**partitions** d

*Description:*

*Rationale:*

*Supporting*

84 of 86

*Material:* –

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01320\)](#page-16-0)*

*Type:* valid

c*()*

AUTOSAR design flow.

<span id="page-83-0"></span>**4.1.12 Initialization and Finalization Operation**

in two steps:

communication

<span id="page-83-2"></span>**4.1.13 Partition Restarting and Termination**

not resuscitate in any way.

*Use Case:* Error handling strategy in case of a memory or timing fault. Avoid usage of potentially inconsistent data.

*Dependencies:* [\[SRS\\_Rte\\_00223\]](#page-84-1), [\[SRS\\_Rte\\_00224\]](#page-84-2)

**[SRS\_Rte\_00116] RTE Initialization and finalization** d

start the schedule of BSW modules

*Rationale:* Support the initialization of the BSW Scheduler and the RTE.

When two SWCs communicate, if one SWC is on a terminated partition (resp. a partition being restarted), it should behave for the initiating SWC as if it was mapped on a shutdown remote ECU (resp. an ECU being restarted). The RTE may provide the feedback with a timeout error immediately.

Servers on terminated partitions will not answer and server calls should result

Servers' feedback should be dropped if the client is terminated or has been

Received data during a restart should be discarded and init values should be

The RTE generator shall provide an API to indicate to the RTE that a partition needs to be restarted. This API should restore an initial RTE environment for

In case of restart, the partition is first terminated from the ProtectionHook, and

Document ID 083: AUTOSAR\_SRS\_RTE

the partition and re-activate communication with this partition.

— AUTOSAR CONFIDENTIAL —

needs to be restarted when the infrastructure is ready. Init values will be expected by the restarted SWCs.

*Use Case:* Call from the OSRestartTask, after the BSW have been also notified.

Avoid inconsistent feedback to clients (sequence number needed).

*Description:* The RTE generator shall provide an API to indicate to the RTE that a partition

c*[\(RS\\_BRF\\_01248\)](#page-15-9)*

*Description:*

*Rationale:*

*Supporting*

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01248\)](#page-15-9)*

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-84-2"></span>c*[\(RS\\_BRF\\_01248\)](#page-15-9)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01248\)](#page-15-9)*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

85 of 86

*Type:* valid

<span id="page-84-0"></span>**[SRS\_Rte\_00196] Inter-partition communication consistency** d

in timeouts for the clients.

proposed to the SWCs.

restarted since it sent the request.

*Use Case:* Avoid transmission of potentially inconsistent data.

<span id="page-84-1"></span>**[SRS\_Rte\_00223] Callout for partition termination notification** d

*Rationale:* The RTE should stop communications with the specified partition.

will be terminated or restarted.

*Use Case:* Call from a ProtectionHook / ErrorHandling manager.

**[SRS\_Rte\_00224] Callout for partition restart request** d

Errors are directly reported to invoking Software Component (see [\[SRS\\_Rte\\_00094\]](#page-77-2)).

*Description:* The RTE generator shall operate according to the AUTOSAR methodology.

All communication between Application Software Components and between Application Software Components and basic software components shall occur,

Note that communication between modules within the basic software and to

communication involving Application Software Components. This requirement is not intended to prevent the RTE generator providing optimizations that bypass the RTE such as optimizing client-server to direct function call.

This requirement applies regardless of whether communication is done by COM, by the RTE directly or if the RTE generator optimizes the generated RTE to bypasses the RTE completely for certain communication paths. The phrase "at least conceptually" is used to indicate that on the conceptual (model M2/M1 levels) all communication occurs via the virtual function bus and, since the RTE is the realization of the VFB for an ECU, via the RTE. However this is only conceptual since the actual implementation (model M0 level) may not use the RTE for communication. For example, client-server communication conceptually occurs via the RTE but may be implemented as a direct function

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

This is a basic requirement and ensures that the RTE controls all

<span id="page-85-4"></span>**[SRS\_Rte\_00019] RTE is the communication infrastructure** d

at least conceptually, via the RTE.

call (and hence bypass the RTE).

shared libraries does NOT occur through the RTE.

<span id="page-85-0"></span>**4.1.14 Fault Operation**

<span id="page-85-2"></span>**4.2.1 General Requirements**

*Type:* valid

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting*

*Description:*

*Supporting Material:*

c*()*

86 of 86

*Dependencies:* – *Use Case:* –

c*()*

<span id="page-85-1"></span>**4.2 Non-Functional Requirements**

<span id="page-85-3"></span>**[SRS\_Rte\_00064] AUTOSAR methodology** d

*Material:* AUTOSAR Methodology

*Rationale:* AUTOSAR ECU architecture

VFB Specification