• Added test cases for LT, E2E and

Management and State Management

• Added new sections for Health

• Added test cases for CM, REST, EMO, DIAG, PER, IAM, UCM and

• Added cross reference links to

• Updated limitations for CRYPTO • Removed acronyms which are

• Changed format for Actors (App,

• Changed Document Status from

• Added new sections and test cases for Security Management, Network Management and Cryptography • Added more test cases for CM,

Events, Services etc.)

EMO, TS, and E2E

Final to published

1 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

corresponding Test Configuration in

already part of AUTOSAR glossary

• Removed REST test cases

**Document Title** System Tests of Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 890

Platform

**Document Change History**

CRYPTO

CRYPTO

the test cases

• Changed format for RS traceability

• Added new section and test cases

• Added RS traceability for test cases • Added ISO 9646 framework and

• Added more test cases for CM,

REST, EMO, and UCM

• Test case for Update and

• Test case for E2E is added

• Initial release

2 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Test case for RESTful communication is added • Test case for Security is added

mapping on system test architecture

Configuration Management is added

for Time Synchronization • Added more test cases for CM,

EMO, and DIAG

items

2019-03-29 19-03

2018-10-31 18-10

2018-03-31 18-03

2017-10-27 17-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Acronyms and abbreviations](#page-10-0) 11

[2 Scope of Document](#page-11-0) 12

[3 Limitations](#page-14-0) 15

[4 Test configuration and test steps for Communication Management](#page-15-0) 16

[4.1 Test System](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.1 Test configurations Communication Management](#page-15-2) . . . . . . 16 [4.1.2 Test configurations SignalToService](#page-16-0) . . . . . . . . . . . . . . 17 [4.2 Test cases](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.1 \[STS\\_CM\\_00001\] Local and remote service discovery.](#page-17-1) . . . 18 [4.2.2 \[STS\\_CM\\_00002\] Communication for Methods.](#page-18-0) . . . . . . . 19

[4.2.3 \[STS\\_CM\\_00003\] Communication for Events based on](#page-20-0)

[4.2.4 \[STS\\_CM\\_00004\] Communication for Events based on](#page-22-0)

[4.2.7 \[STS\\_CM\\_00007\] Service discovery evaluating service con-](#page-28-0)

[4.2.8 \[STS\\_CM\\_00008\] Service contract versioning for](#page-30-0)

[4.2.9 \[STS\\_CM\\_00009\] Service contract versioning for Method](#page-32-0)

[4.2.10 \[STS\\_CM\\_00010\] Service contract versioning for Field com-](#page-33-0)

[4.3 Test cases Signal-To-Service](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [4.3.1 \[STS\\_S2S\\_00001\] Signal-To-Service Translation for](#page-35-1)

[4.3.2 \[STS\\_S2S\\_00002\] Signal-To-Service Translation for](#page-37-0)

[4.4 Test cases DDS](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.4.1 \[STS\\_DDS\\_00001\] Service discovery using DDS binding.](#page-39-1) . . 40

[4.4.2 \[STS\\_DDS\\_00002\] Event communication using DDS binding](#page-40-0)

[5 Test configuration and test steps for Execution Management](#page-46-0) 47

4 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[5.1 Test System](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [5.1.1 Test configurations](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47

[4.4.3 \[STS\\_DDS\\_00003\] Field communication using DDS binding.](#page-42-0) 43 [4.4.4 \[STS\\_DDS\\_00004\] Method communication using DDS binding.](#page-43-0) 44

[4.2.5 \[STS\\_CM\\_00005\] Communication for Fields.](#page-25-0) . . . . . . . . . 26 [4.2.6 \[STS\\_CM\\_00006\] Communication for Field Notification.](#page-26-0) . . . 27

[polling-based style.](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21

[event-based style.](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23

[tract version.](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[Event\(event-based\) communication.](#page-30-0) . . . . . . . . . . . . . . 31

[communication.](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33

[munication.](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[Event\(Incoming signal\).](#page-35-1) . . . . . . . . . . . . . . . . . . . . . 36

[Event\(Outgoing signal\).](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38

[\(event based\).](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[2.1 Supported hardware](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Overview of test architecture](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Table of Contents**

[5.1.1.1 STC\\_EMO\\_00001](#page-46-3) . . . . . . . . . . . . . . . . . . . 47 [5.1.1.2 STC\\_EMO\\_00002](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [5.1.1.3 STC\\_EMO\\_00003](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [5.1.1.4 STC\\_EMO\\_00004](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [5.1.1.5 STC\\_EMO\\_00005](#page-52-0) . . . . . . . . . . . . . . . . . . . 53

[machine state.](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[machine state to Shutdown](#page-54-0) . . . . . . . . . . . . . . . . . . . 55

[cutables based on the dependency with other processes](#page-55-0) . . 56

[Function Group state](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . 58

[Processes from directly starting other Processes](#page-58-0) . . . . . . 59

[configured in the Execution Manifest](#page-59-0) . . . . . . . . . . . . . 60

[rameters from different Processes](#page-61-0) . . . . . . . . . . . . . . . 62

[self initiated graceful shutdown of Processes](#page-63-0) . . . . . . . . . 64

[set of cores](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[group of Processes](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67

[havior](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69

[Processes](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[its activities](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

[cution of the process](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73

[POSIX process for each Executable instance and shall](#page-59-0) [launch the process with the scheduling policy and priority](#page-59-0)

[multiple instantiation of Executable with different startup pa-](#page-61-0)

[binding of processes and its associated threads to specified](#page-65-0)

[the configuration of OS resource budgets for Process and](#page-66-0)

[covery actions in case an Process deviates from normal be-](#page-68-0)

[ment shall be used by the Processes for cyclic triggering of](#page-71-0)

[API to the Process to support deterministic redundant exe-](#page-72-0)

[5.2 Test cases](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [5.2.1 \[STS\\_EMO\\_00001\] Startup of applications with change of](#page-53-1)

[5.2.2 \[STS\\_EMO\\_00002\] Shutdown of applications with change of](#page-54-0)

[5.2.3 \[STS\\_EMO\\_00003\] Ordered Startup and Shutdown of Exe-](#page-55-0)

[5.2.4 \[STS\\_EMO\\_00004\] Startup of applications with change of](#page-57-0)

[5.2.5 \[STS\\_EMO\\_00005\] Execution Management shall prevent](#page-58-0)

[5.2.6 \[STS\\_EMO\\_00006\] Execution Management shall create one](#page-59-0)

[5.2.7 \[STS\\_EMO\\_00007\] Execution Management shall support](#page-61-0)

[5.2.8 \[STS\\_EMO\\_00008\] Execution Management shall support](#page-63-0)

[5.2.9 \[STS\\_EMO\\_00009\] Execution Management shall support](#page-65-0)

[5.2.10 \[STS\\_EMO\\_00010\] Execution Management shall support](#page-66-0)

[5.2.11 \[STS\\_EMO\\_00011\] Execution Management shall support re-](#page-68-0)

[5.2.12 \[STS\\_EMO\\_00012\] Only Execution Management shall start](#page-69-0)

[5.2.13 \[STS\\_EMO\\_00013\] The API provided by Execution Manage-](#page-71-0)

[5.2.14 \[STS\\_EMO\\_00014\] Execution Management shall provide](#page-72-0)

[6 Test configuration and test steps for Diagnostics](#page-75-0) 76

5 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[6.1 Test System](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [6.1.1 Test configurations](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . 76

[6.1.1.1 STC\\_DIAG\\_00001](#page-75-3) . . . . . . . . . . . . . . . . . . . 76 [6.1.1.2 STC\\_DIAG\\_00002](#page-76-0) . . . . . . . . . . . . . . . . . . . 77

[DataByIdentifier \(0x22\) by external Tester via UDS messages](#page-77-1)

[Control \(0x31\) by external Tester via UDS messages over Do](#page-79-0)

[Present \(0x3E\) by External Tester via UDS messages over](#page-80-0)

[DataByIdentifier \(0x2E\) by External Tester via UDS mes-](#page-82-0)

[putOutputControlByIdentifier \(0x2F\) by External Tester via](#page-83-0)

[ClearDTC \(0x14\) by External Tester via UDS messages over](#page-85-0)

[rityAccess \(0x27\) by External Tester via UDS messages over](#page-86-0)

[DTCInformation \(0x19\) by External Tester via UDS mes-](#page-88-0)

[over DoIP.](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[IP.](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80

[DoIP.](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81

[sages over DoIP.](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . 83

[UDS messages over DoIP.](#page-83-0) . . . . . . . . . . . . . . . . . . . 84

[DoIP.](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86

[DoIP.](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[sages over DoIP.](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89

[snapshot data.](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[0x85.](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93

[mation to external service processors.](#page-94-0) . . . . . . . . . . . . . 95

[urable.](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95

[vide the reporting of DTCs and related data.](#page-96-0) . . . . . . . . . 97

[DTC" and "testFailedSinceLastClear"](#page-98-0) . . . . . . . . . . . . . 99

[When ControlDTCSetting is set to "Disabled"](#page-99-0) . . . . . . . . . 100

[Pending response \(0x78\) during excess payload](#page-101-0) . . . . . . . 102

[DataByIdentifier \(0x2E\) by external Tester for receiving the](#page-101-0)

[6.2 Test cases](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [6.2.1 \[STS\\_DIAG\\_00001\] Utilization of Diagnostic service Read](#page-77-1)

[6.2.2 \[STS\\_DIAG\\_00002\] Utilization of Diagnostic service Routine](#page-79-0)

[6.2.3 \[STS\\_DIAG\\_00003\] Utilization of Diagnostic service Tester](#page-80-0)

[6.2.4 \[STS\\_DIAG\\_00004\] Utilization of Diagnostic service Write](#page-82-0)

[6.2.5 \[STS\\_DIAG\\_00005\] Utilization of Diagnostic service In-](#page-83-0)

[6.2.6 \[STS\\_DIAG\\_00006\] Utilization of Diagnostic service](#page-85-0)

[6.2.7 \[STS\\_DIAG\\_00007\] Utilization of Diagnostic service Secu-](#page-86-0)

[6.2.8 \[STS\\_DIAG\\_00008\] Utilization of Diagnostic service Read](#page-88-0)

[6.2.9 \[STS\\_DIAG\\_00009\] Storing and Reading of DTC status and](#page-91-0)

[6.2.10 \[STS\\_DIAG\\_00010\] Control of DTC storage via UDS service](#page-92-0)

[6.2.11 \[STS\\_DIAG\\_00011\] Provide connection specific meta infor-](#page-94-0)

[6.2.12 \[STS\\_DIAG\\_00012\] Event debounce counter shall be config-](#page-94-1)

[6.2.13 \[STS\\_DIAG\\_00013\] The diagnostic in AUTOSAR shall pro-](#page-96-0)

[6.2.14 \[STS\\_DIAG\\_00014\] Aging for UDS status bits "confirmed-](#page-98-0)

[6.2.15 \[STS\\_DIAG\\_00015\] Debounce counter shall be frozen,](#page-99-0)

[6.2.16 \[STS\\_DIAG\\_00016\] Utilization of Diagnostic service Write](#page-101-0)

6 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[6.2.17 \[STS\\_DIAG\\_00017\] Utilization of the UDS service Request](#page-102-0)

[7 Test configuration and test steps for Logging and Tracing](#page-104-0) 105

[7.1 Test System](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.1.1 Test configurations](#page-104-2) . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.2 Test cases](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [7.2.1 \[STS\\_LT\\_00001\] Receiving of log messages from LT module](#page-105-1)

[7.2.2 \[STS\\_LT\\_00002\] Receiving of log messages from LT mod-](#page-106-0)

[7.2.3 \[STS\\_LT\\_00003\] Support of conversion function, get current](#page-107-0)

[8.1 Test System](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [8.1.1 Test configurations](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . . . 110 [8.2 Test cases](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.2.1 \[STS\\_PER\\_00001\] Storing an integer in a key-value database.1](#page-110-1)11 [8.2.2 \[STS\\_PER\\_00002\] Storing a float in a key-value database.](#page-110-2) . 111 [8.2.3 \[STS\\_PER\\_00003\] Storing a string in a key-value database.](#page-111-0) 112 [8.2.4 \[STS\\_PER\\_00004\] Storing a string in a file.](#page-112-0) . . . . . . . . . . 113

[8.2.5 \[STS\\_PER\\_00005\] Storing an integer in a key-value](#page-112-1)

[8.2.6 \[STS\\_PER\\_00006\] Storing a string in a file and retrieving it](#page-113-0)

[8.2.7 \[STS\\_PER\\_00007\] Exceeding the maximum allowed limit for](#page-114-0)

[8.2.8 \[STS\\_PER\\_00008\] Storing and retrieving a string in an en-](#page-115-0)

[9.1 Test System](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [9.1.1 Test configurations](#page-116-2) . . . . . . . . . . . . . . . . . . . . . . . . 117 [9.2 Test cases](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [9.2.1 \[STS\\_IAM\\_00001\] Rejecting local service usage by an unau-](#page-117-1)

[9.2.2 \[STS\\_IAM\\_00002\] Rejecting events sent by an unauthorized](#page-118-0)

[9.2.3 \[STS\\_IAM\\_00003\] Rejecting events if no application is au-](#page-119-0)

[9.2.4 \[STS\\_IAM\\_00004\] Adaptive application providing access](#page-120-0)

7 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[9 Test configuration and test steps for Identity and Access Management](#page-116-0) 117

[8 Test configuration and test steps for Persistency](#page-109-0) 110

[Download \(0x34\) according to the ISO 14229-1 in manufac](#page-102-0)[turer specific diagnostic session or extended diagnostic ses-](#page-102-0)

[by external Tester and remote control of application's default](#page-105-1)

[log level.](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[ules of several ECUs.](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . 107

[active severity level by LT module](#page-107-0) . . . . . . . . . . . . . . . 108

[database and retrieving it after reboot.](#page-112-1) . . . . . . . . . . . . . 113

[after reboot.](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 114

[storage](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115

[crypted file](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116

[thorized application](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . 118

[application](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119

[thorized to receive them](#page-119-0) . . . . . . . . . . . . . . . . . . . . . 120

[control decisions](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . 121

[sion.](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103

[10 Test configuration and test steps for Update and Configuration Management](#page-122-0) 123

[10.1 Test System](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [10.1.1 Test configurations](#page-122-2) . . . . . . . . . . . . . . . . . . . . . . . . 123 [10.2 Test cases](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.1 \[STS\\_UCM\\_00001\] Check, if an update of a SW package is](#page-123-1)

[10.2.2 \[STS\\_UCM\\_00002\] Update a SW package, on user request.](#page-124-0) 125 [10.2.3 \[STS\\_UCM\\_00003\] Installing a SW package on user approval.1](#page-126-0)27

[10.2.4 \[STS\\_UCM\\_00004\] Uninstalling a SW package, on user re-](#page-127-0)

[10.2.5 \[STS\\_UCM\\_00005\] Rollback to previous version, after cor-](#page-128-0)

[10.2.6 \[STS\\_UCM\\_00006\] Read update history on an adaptive plat-](#page-129-0)

[10.2.7 \[STS\\_UCM\\_00007\]Data Transfer from Multiple](#page-129-1)

[10.2.8 \[STS\\_UCM\\_00008\]Install/Update/Removal of SW Package](#page-130-0)

[10.2.9 \[STS\\_UCM\\_00009\]Cancel Install/Update operation of SW](#page-132-0)

[10.2.10 \[STS\\_UCM\\_00010\] Update underlying Operating System,](#page-133-0)

[10.2.11 \[STS\\_UCM\\_00011\] Update Adaptive Platform's Functional](#page-135-0)

[10.2.12 \[STS\\_UCM\\_00012\] Validate SW manifest and report invalid](#page-136-0)

[10.2.14 \[STS\\_UCM\\_00014\] Check, if an update is available and](#page-138-0)

[11 Test configuration and test steps for E2E Protection](#page-143-0) 144

[11.1 Test System](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [11.1.1 Test configurations E2E Protection](#page-143-2) . . . . . . . . . . . . . . . 144 [11.2 Test cases](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [11.2.1 \[STS\\_E2E\\_00001\] E2E Protection from AP to AP \(Event](#page-144-1)

[10.2.13 \[STS\\_UCM\\_00013\] Install/Update authenticated SW package.](#page-137-0) 138

[10.2.15 \[STS\\_UCM\\_00015\] Orchestrating a vehicle update.](#page-140-0) . . . . . 141

[11.2.2 \[STS\\_E2E\\_00002\] Corrupting App Affecting Communication](#page-146-0) 147

[11.2.3 \[STS\\_E2E\\_00003\] E2E Protection from AP to AP \(Method](#page-149-0)

[12.1 Test System](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [12.1.1 Test configurations](#page-152-2) . . . . . . . . . . . . . . . . . . . . . . . . 153 [12.2 Test cases](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [12.2.1 \[STS\\_TS\\_00001\] Check APIs of Offset Slave TimeBase \(TB\)](#page-153-1) 154

[12 Test configuration and test steps for Time Synchronization](#page-152-0) 153

8 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[available.](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124

[quest.](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128

[rupted SW package installation.](#page-128-0) . . . . . . . . . . . . . . . . 129

[form, on demand.](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . 130

[clients,Simultaneously.](#page-129-1) . . . . . . . . . . . . . . . . . . . . . 130

[from multiple clients,sequentially.](#page-130-0) . . . . . . . . . . . . . . . . 131

[Package .](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133

[on user request.](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . 134

[Clusters, on user request.](#page-135-0) . . . . . . . . . . . . . . . . . . . . 136

[SW manifest if found inconsistent.](#page-136-0) . . . . . . . . . . . . . . . 137

[syncing with backend server.](#page-138-0) . . . . . . . . . . . . . . . . . . 139

[Communication\)](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . . 145

[Communication\)](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . 150

[12.2.2 \[STS\\_TS\\_00002\] TimeSynchronization of applications be-](#page-154-0)

[12.2.3 \[STS\\_TS\\_00003\] Check APIs of Offset Master TimeBase](#page-157-0)

[12.2.4 \[STS\\_TS\\_00004\] Check APIs of Offset Master TB which im-](#page-158-0)

[12.2.5 \[STS\\_TS\\_00005\] Check APIs of Offset Master TB which im-](#page-160-0)

[13.1 Test System](#page-164-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 165 [13.1.1 Test configurations](#page-164-2) . . . . . . . . . . . . . . . . . . . . . . . . 165 [13.2 Test cases for Secure Communication](#page-165-0) . . . . . . . . . . . . . . . . . . 166 [13.2.1 \[STS\\_SEC\\_00001\] Message authentication](#page-165-1) . . . . . . . . . . 166 [13.2.2 \[STS\\_SEC\\_00002\] Message confidentiality and integrity](#page-166-0) . . 167

[13 Test configuration and test steps for Security Management](#page-164-0) 165

[14 Test configuration and test steps for Network Management](#page-168-0) 169

[14.1 Test System](#page-168-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [14.1.1 Test configurations NM](#page-168-2) . . . . . . . . . . . . . . . . . . . . . 169 [14.2 Test cases Network Management](#page-169-0) . . . . . . . . . . . . . . . . . . . . . 170 [14.2.1 \[STS\\_NM\\_00001\] Basic Network Management functionality](#page-169-1)

[14.2.2 \[STS\\_NM\\_00002\] Basic Network Management functionality](#page-171-0)

[15.1 Test System](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [15.1.1 Test configurations](#page-173-2) . . . . . . . . . . . . . . . . . . . . . . . . 174 [15.2 Test cases](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [15.2.1 \[STS\\_CRYPTO\\_00001\] Encrypting and decrypting data us-](#page-174-1)

[15.2.2 \[STS\\_CRYPTO\\_00002\] Encrypting and decrypting data us-](#page-175-0)

[15.2.3 \[STS\\_CRYPTO\\_00003\] Generation and verification of mes-](#page-178-0)

[15.2.4 \[STS\\_CRYPTO\\_00004\] Generation and verification of digital](#page-180-0)

[15.2.7 \[STS\\_CRYPTO\\_00007\] Authenticated symmetric encryption](#page-184-0)

[15.2.8 \[STS\\_CRYPTO\\_00008\] Key wrapping/unwrapping and key](#page-187-0)

[15.2.9 \[STS\\_CRYPTO\\_00009\] Restriction of the allowed usage](#page-192-0)

9 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[15.2.5 \[STS\\_CRYPTO\\_00005\] Generation of hash value.](#page-182-0) . . . . . . 183 [15.2.6 \[STS\\_CRYPTO\\_00006\] Generation of random number.](#page-183-0) . . . 184

[15 Test configuration and test steps for Cryptography](#page-173-0) 174

[tween ECUs.](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 155

[\(TB\) which do not impact other TB.](#page-157-0) . . . . . . . . . . . . . . 158

[pact Sync Master TB.](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . 159

[pact Offset Slave TB on the other ECU.](#page-160-0) . . . . . . . . . . . . 161

[of ECUs in same NM Cluster.](#page-169-1) . . . . . . . . . . . . . . . . . . 170

[of ECUs not in same partial network Cluster.](#page-171-0) . . . . . . . . . 172

[ing an algorithm for symmetric encryption/decryption primi-](#page-174-1)

[ing an algorithm for asymmetric encryption/decryption primi-](#page-175-0)

[tives.](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175

[tives.](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176

[sage authentication code.](#page-178-0) . . . . . . . . . . . . . . . . . . . . 179

[signature.](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 181

[and decryption.](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . . 185

[encapsulation/decapsulation.](#page-187-0) . . . . . . . . . . . . . . . . . . 188

[scope for keys and secret seeds.](#page-192-0) . . . . . . . . . . . . . . . . 193

[15.2.10 \[STS\\_CRYPTO\\_00010\] Exchange of symmetric keys by](#page-195-0)

[15.2.11 \[STS\\_CRYPTO\\_00011\] Import and export of keys and secret](#page-197-0)

[15.2.12 \[STS\\_CRYPTO\\_00012\] Generation/derivation of crypto-](#page-201-0)

[15.2.13 \[STS\\_CRYPTO\\_00013\] PKI/X.509 - handling of certificate](#page-203-0)

[15.2.14 \[STS\\_CRYPTO\\_00014\] PKI/X.509 - verification of certifi-](#page-209-0)

[15.2.15 \[STS\\_CRYPTO\\_00015\] Encryption and decryption of ran-](#page-214-0)

[15.2.16 \[STS\\_CRYPTO\\_00016\] Identification and version control of](#page-218-0)

[15.2.17 \[STS\\_CRYPTO\\_00017\] Run-time properties of PrivateKey,](#page-221-0)

[15.2.18 \[STS\\_CRYPTO\\_00018\] Run-time properties of crypto-](#page-227-0)

[16 Test configuration and test steps for Platform Health Management](#page-232-0) 233

[16.1 Test System](#page-232-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 233 [16.1.1 Test configurations of Health Monitoring](#page-232-2) . . . . . . . . . . . . 233 [16.2 Test cases](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [16.2.1 \[STS\\_HM\\_00001\] HM Performing Alive Supervision](#page-233-1) . . . . . 234 [16.2.2 \[STS\\_HM\\_00002\] HM for Deadline Supervision](#page-234-0) . . . . . . . 235 [16.2.3 \[STS\\_HM\\_00003\] HM for Logical Supervision](#page-236-0) . . . . . . . . 237

[16.2.4 \[STS\\_PHM\\_00004\]Determination of Local Supervision Sta-](#page-237-0)

[16.2.5 \[STS\\_PHM\\_00005\] Determination of Global Supervision](#page-239-0)

[17.1 Test System](#page-242-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 243 [17.1.1 Test configurations](#page-242-2) . . . . . . . . . . . . . . . . . . . . . . . . 243 [17.1.1.1 STC\\_SM\\_00001](#page-242-3) . . . . . . . . . . . . . . . . . . . . 243

[17.2 Test cases](#page-243-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 244 [17.2.1 \[STS\\_SM\\_00001\] Evaluate State Management shall coordi-](#page-243-1)

[18 References](#page-247-0) 248

10 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[17 Test configuration and test steps for State Management](#page-242-0) 243

[Diffie-Hellman\(DH\)/Elliptic Curve DH\(ECDH\) key agreement.](#page-195-0) 196

[seeds.](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 198

[graphic keys and secret seeds.](#page-201-0) . . . . . . . . . . . . . . . . . 202

[signing request \(CSR\) and certificates.](#page-203-0) . . . . . . . . . . . . 204

[tificate status protocol \(OCSP\).](#page-209-0) . . . . . . . . . . . . . . . . . 210

[domly accessed data using "counter mode" stream cipher.](#page-214-0) . 215

[cryptographic objects and key slots.](#page-218-0) . . . . . . . . . . . . . . 219

[SignerPrivateCtx, and KeyDecapsulatorPrivateCtx.](#page-221-0) . . . . . 222

[pherCtx, and KeyDecapsulatorPrivateCtx.](#page-227-0) . . . . . . . . . . . 228

[tus from Supervised Entity.](#page-237-0) . . . . . . . . . . . . . . . . . . . 238

[Status from Supervised Entity.](#page-239-0) . . . . . . . . . . . . . . . . . 240

[nate and control multiple sets of Applications.](#page-243-1) . . . . . . . . . 244

[graphic primitives - SymmetricBlockCipherCtx, AuthCi-](#page-227-0)

[cates with certificate revocation list \(CRL\) and by online cer-](#page-209-0)

<span id="page-10-0"></span>**1 Acronyms and abbreviations**

**Description:**

IUT Implementation Under Test NRC Negative Response Code RS Requirement Specification

SM State Manager ST System Test

[References\)](#page-247-0).

**Abbreviation / Acronym:**

The glossary below includes terms, acronyms and abbreviations relevant to

System Test Specification that are not included in the AUTOSAR Glossary (see

11 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-11-0"></span>**2 Scope of Document**

<span id="page-11-1"></span>**2.1 Supported hardware**

supported hardware for test configurations.

<span id="page-11-2"></span>**2.2 Overview of test architecture**

test step (e.g. sending message) to IUT.

The system test cases are used to validate RS items in order to confirm whether requirements of functional cluster are satisfied by the AUTOSAR Adaptive Platform Demonstrator. Each test case is applicable with the coupled specification release.

In this release, Requirement Specifications of CM (someip), EMO, DIA, LT, PER, IAM,

For the current release, **Raspberry Pi 3 Model B** and **Raspberry Pi 4** shall be the

In this section, System Test architecture is described according to ISO 9646 test architecture manner. In System Test, FC tester is called as LT (Lower Tester) which stimulate and observe IUT (Implementation Under Test) behavior. AP instances is called as IUT (Implementation Under Test) which is the test target. Applications is called as UT (Upper Tester) which is stimulated by LT (Lower Tester) and take an action to request

12 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

UCM, E2E, TS, SEC, NM and CRYPTO are in the scope of this document.

**Figure 2.1: System Test architecture**

The following picture describing that mapping to System Test implementation. In ST demonstrator, TCP (Test Coordination Procedures) is realized by stimulating application via Diagnostics routine service. PCO (Point of Control and Observation) is realized by requesting action via ARA::API, and receive/ transmit Ethernet message so that IUT could react. Application send message after certain step is passed so that test system

13 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

could observe what happens on System under test.

**Figure 2.2: Map to System Test implementation**

14 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-14-0"></span>**3 Limitations**

tions

There are several limitations in this document.

and implement use case scenarios

test cases may not cover whole TB types.

• DIAG traceability is obsolete as SRS is changed to RS

not corresponding to practical use of asymmetric keys)

generation is not in the scope of the system test.

used across different test cases

• Test cases may not cover whole RS as specified against test cases

• Test Setup and configurations are for reference purpose only and may cover

• Test cases may not be fully covered by corresponding system test implementa-

• System test cases are just examples, since there could be many ways to define

• LT does not have any RS traceability. Traceability will be added in next release

• Time Base (TB) of Time Synchronization has five TB types. (Synchronized Master TB, Offset Master TB, Synchronized Slave TB, Offset Slave TB, Pure Local TB.) RS\_TimeSynchronization describes multiple TB types as scope, but system

• In Cryptography test cases [\[STS\\_CRYPTO\\_00002\] Encrypting and decrypting](#page-175-0) [data using an algorithm for asymmetric encryption/decryption primitives](#page-175-0) and [\[STS\\_CRYPTO\\_00004\] Generation and verification of digital signature,](#page-180-0) both public and private keys are used by the test application to simplify the test case (i.e.

• In Cryptography test case [\[STS\\_CRYPTO\\_00006\] Generation of random num](#page-183-0)[ber,](#page-183-0) only deterministic random number generation is tested; true random number

• Even if the behaviour is different, same application and/or service numbers are

15 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• In the E2E test case, the common parts of the E2E profiles are checked

broader scope than represented by test cases in corresponding sections

<span id="page-15-0"></span>**4 Test configuration and test steps for**

<span id="page-15-2"></span>**4.1.1 Test configurations Communication Management**

**Description** Standard Jenkins server for Communication Management test

The Jenkins Server, running the job with the Communication Management test ([CM Tester]) is connected via Ethernet to [ECU1] hosting the System Test Application [CMApp01] (as well as [CMApp04] on the alternative configuration) and [ECU2] hosting the System Test Applications [CMApp02], [CMApp03], [CMApp04] and [CMApp05].

The communication between [CM Tester] and the applications on the ECU may take

16 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Description** Scenario 2 Variant 2 - Reference Deployment

The [CM Tester] is supposed to collect the results.

**Communication Management**

<span id="page-15-1"></span>**4.1 Test System**

**Configuration ID** STC\_CM\_00001

**Configuration ID** STC\_CM\_00002

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**Figure 4.1: Illustration of test setup for Communication Management**

The Jenkins Server, running the [CM Tester] is connected to ECU1 - Adaptive Platform

17 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-16-0"></span>**4.1.2 Test configurations SignalToService**

**ECU 2** Classic platform ECU, 192.168.100.3 **Jenkins** Jenkins Server, 192.168.100.10

The [CM Tester] is supposed to collect the results.

**Description** Test configuration for SignalToService Translation testcases.

**Configuration ID** STC\_S2S\_00001

and ECU2 - Classic Platform.

**ECU 1** Hardware, 192.168.100.5

<span id="page-17-0"></span>**4.2 Test cases**

**Affected**

**Trace to RS Criteria**

**Functional Cluster**

**Reference to Test Environment**

**Configuration Parameters**

<span id="page-17-1"></span>**4.2.1 [STS\_CM\_00001] Local and remote service discovery.**

**ID** STS\_CM\_00001 **State** Draft

Communication Management

Events and Fields.

[CMService03].

Driving.

necessary. **Pre-conditions** - [CM Tester] is connected to both ECUs.

State.

[ECU2].

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [CMApp02]

**Post-conditions** CM Tester is disconnected to both ECUs.

Offer service [CMService01].

[ECU2] is changed to Driving.

[CMApp02] and [CMApp03].

works, establishing the correct communication paths.

**Test Objective** To verify that the applications are able to offer, request and stop services and that service discovery

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

- [CMService01]: Offered by [CMApp02], requested by [CMApp01]. - [CMService02]: Offered by [CMApp02], requested by [CMApp03]. - [CMService03]: Offered by [CMApp01], requested by [CMApp02].

**Summary** First, the [CMApp02] and [CMApp03] applications on [ECU2] are started when Machine State for

- [CMService04]: Not available, requested by [CMApp03].

[CMApp03] requests the service [CMService02].

[CMApp03] requests the service [CMService04].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request change of Machine State to Driving for

5

18 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00105], [RS\_CM\_00107], [RS\_CM\_00211]

- The existing communication services comprise the following (service names are arbitrary):

- [CMService01], [CMService02], [CMService03] and [CMService04] are attributes of Methods,

The [CMApp02] offers the services [CMService01] and [CMService02] and requests the service

Then [CMApp02] again offer service [CMService02] and initial reconnection is established between

Then the [CMApp01] application on [ECU1] is started when Machine State for [ECU1] is changed to

The [CMApp01] stops offering service [CMService03]. All services are supposed to be found once available. If a service is not available, the requesting application is expected to have the possibility to assess the availability. Note: As for order of offering, no particular order of offering and requesting is

- [CMApp01] on [ECU1] and [CMApp02], [CMApp03] on [ECU2] are shut down according to Machine

Machine State for [ECU2] is changed to

Driving.

The [CM Tester] trigger application [CMApp02] to Stop Offering service [CMService02].

The [CMApp01] offers the service [CMService03] and requests the service [CMService01].

Service discovery callback with a handle for service [CMService02] is received by

Service discovery callback with a handle for service [CMService02] is received by

Machine State for [ECU1] is changed to

Service discovery callback with a handle for service [CMService03] received by

Service discovery callback with a handle for service [CMService01] is received by

[CMApp03].

[CMApp03].

Driving.

[CMApp02].

[CMApp01].

Service is not available.

Service is not available.

Service is not available.

4

**Step 3** [CMApp02]

**Step 4** [CMApp03]

**Step 5** [CM Tester]

**Step 6** [CMApp02]

**Step 7** [CMApp02]

**Step 8** [CM Tester]

**Step 9** [CMApp01]

**Step 10** [CMApp02]

**Step 11** [CMApp01]

**Step 12** [CMApp03]

**Step 13** [CMApp01]

**Step 14** [CMApp02]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

Offer service [CMService02].

Offer service [CMService02].

Request service [CMService03].

Offer service [CMService03].

Request service [CMService03].

Request service [CMService01].

Request service [CMService04].

Request service [CMService03]

<span id="page-18-0"></span>**4.2.2 [STS\_CM\_00002] Communication for Methods.**

Communication Management

**Test Objective** To verify that the applications are able to offer, request and receive services and that communication

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00211], [RS\_CM\_00212], [RS\_CM\_00213],

work in a one-to-n communication topology for Methods.

[RS\_CM\_00214], [RS\_CM\_00215], [RS\_CM\_00225]

STC\_CM\_00002 in [Test configurations Communication Management](#page-15-2)

5

19 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_CM\_00002 **State** Draft

Stop offering service [CMService03].

Request change of Machine State to Driving for

[CMService02].

[ECU1].

Request service [CMService02].

Trigger Application [CMApp02] to Stop Offering service

Service discovery callback with a handle for service [CMService05] is received by [CMApp05] [ECU2].

Service discovery callback with a handle for service [CMService05] is received by [CMApp05] [ECU1].

Service discovery callback with a handle for service [CMService06] is received by [CMApp04] [ECU1].

Data is received from [CMApp04] over

[CMApp05] [ECU2]

service [CMService05].

4

- [CMService05]: Offered by [CMApp04], requested by [CMApp05]. - [CMService06]: Offered by [CMApp02], requested by [CMApp04]. - [CMService07]: Offered by [CMApp03], requested by [CMApp04]. - [CMService05] service receives requested services synchronously.

- [CMService07] service is an attribute for fire & forget methods. **Summary** Firstly the [CMApp04] application on [ECU1] offers the service [CMService05]. This service is

Then [CMApp04] again request service [CMService06].

one [CMApp04] instance on [ECU1] as fire & forget service call.

and another by triggering applications.

one [CMApp04] instance on [ECU1].

synchronous service call.

synchronous service call.

service [CMService06].

service call by notification.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Receive vehicle data over service [CMService05] from

5

20 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

down according to Machine State.

Offer service [CMService05].

Request service [CMService05].

Request service [CMService05].

Offer service [CMService06].

Request service [CMService06].

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

**Main Test Execution**

**Step 1** [CMApp04]

**Step 4** [CMApp02]

**Step 5** [CMApp04]

**Step 2** [CMApp05] [ECU2]

**Step 3** [CMApp05] [ECU1]

**Step 6** [CMApp05] [ECU2]

[CMApp04].

- The existing communication services comprise the following (service names are arbitrary):

- [CMService06] service receives requested services asynchronously. One by querying applications

requested by one [CMApp05] instance on [ECU2] and another [CMApp05] instance on [ECU1]. The [CMApp02] application on [ECU2] offers the service [CMService06]. This service is requested by

The [CMApp05] on [ECU2] receives data over service [CMService05] from [CMApp04] as

The [CMApp05] on [ECU1] receives data over service [CMService05] from [CMApp04] as

The [CMApp04] receives data as asynchronous service call by querying application [CMApp02] over

The [CMApp03] application on [ECU2] offers service [CMService07]. This service is requested by

- [CMApp04], [CMApp05] on [ECU1] and [CMApp02], [CMApp03], [CMApp05] on [ECU2] are shut

Then [CMApp04] receives data over service [CMService06] from [CMApp02] as asynchronous

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

**Configuration Parameters**

Data is received from [CMApp04] over

[CMApp05] [ECU1]

[CMApp04]

[CMApp02]

[ECU1].

[CMApp04]

service [CMService05].

Data is received over service [CMService06] by querying application

Service discovery callback with a handle for service [CMService06] is received by [CMApp04] [ECU1].

Service discovery callback with a handle for service [CMService07] may or may not be received by [CMApp04]

is notified that the result is available and can be received from application

[CMApp04] over service [CMService06].

4

<span id="page-20-0"></span>**4.2.3 [STS\_CM\_00003] Communication for Events based on polling-based**

**Test Objective** To verify that the applications are able to offer, subscribe, receive and stop subscribing services and

to receive events and access them in polling-based style.

[RS\_CM\_00201], [RS\_CM\_00202], [RS\_CM\_00206]

- Service [CMService08] is an attribute of Events.

STC\_CM\_00002 in [Test configurations Communication Management](#page-15-2)

- [CMService08]: Offered by [CMApp04], requested by [CMApp05].

**ID** STS\_CM\_00003 **State** Draft

Communication Management

that communication work in a one-to-n communication topology for Events. The applications are able

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00104], [RS\_CM\_00105], [RS\_CM\_00106],

- The existing communication services comprise the following (service names are arbitrary):

[CM Tester] trigger application [CMApp04] [ECU2] to start offering service [CMService08] and then

5

- Reception of services from Server to Proxy is possible using pooling-based style.

**Summary** First [CM Tester] request applications on [ECU1] and [ECU2] to change Machine State to Driving. [CM Tester] Request extended diagnostic session on [ECU1] and [ECU2]

> application [CMApp04][ECU2]or[ECU1] start offering service [CMService08]. Service [CMService08] is subscribed by application [CMApp05] instance on [ECU1]. The application [CMApp05] [ECU1] Queue received events, <n> being the queue length.

> > 5

21 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive vehicle data over service [CMService05] from

Request service [CMService07] by fire & forget methods.

Receive vehicle data over service [CMService06].

Receive vehicle data over service [CMService06].

Request service [CMService06].

Offer service [CMService07].

**Step 7** [CMApp05] [ECU1]

**Step 8** [CMApp04]

**Step 9** [CMApp04]

**Step 10** [CMApp03]

**Step 11** [CMApp04]

**Step 12** [CMApp04]

**style.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

[CMApp04].

4

service [CMService08].

service [CMService08].

[CMService08].

[CMService08].

application [CMApp04].

application [CMApp04].

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

State.

**Main Test Execution**

**Step 2** [CM Tester]

**Step 3** [CMApp05][ECU1]

**Step 4** [CMApp05] [ECU1]

**Step 5** [CMApp05][ECU2]

**Step 6** [CMApp05] [ECU2]

**Step 7** [CMApp05][ECU1]

subscribing service [CMService08].

- Both ECUs are in Machine State Parking.

**Step 1** [CM Tester] Request change of Machine State to Driving for [ECU1] and [ECU2].

Subscribe to service [CMService08].

Subscribe to service [CMService08].

service [CMService08].

**Test Steps Pass Criteria**

Trigger Application [CMApp04][ECU2] to Start Offering

Queue received events, <n> being the queue length

Queue received events, <n> being the queue length

Monitor state of subscription over service [CMService08].

5

22 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Service [CMService08] is subscribed by application [CMApp05] instance on [ECU2]. The application [CMApp05] [ECU2] Queue received events, <n> being the queue length.

4

The application [CMApp05] [ECU1] monitors state of subscription, which is offered by [CMApp04] of

The application [CMApp05] [ECU2] monitors state of subscription, which is offered by [CMApp04] of

The application [CMApp05] [ECU2] poll for receiving events from application [CMApp04] over service

The application [CMApp05] [ECU1] poll for receiving events from application [CMApp04] over service

[CM Tester] will trigger application [CMApp04] [ECU1] to start sending service [CMService08]. The application [CMApp04] [ECU2] will send service event over service [CMService08].

[CM Tester] trigger application [CMApp05] [ECU2] and application [CMApp05] [ECU1] to stop

The application [CMApp05] [ECU2] Monitor state of subscription from service [CMService08] of

The application [CMApp05] [ECU1] Monitor state of subscription from service [CMService08] of

- [CMApp04], [CMApp05] on [ECU2] and [CMApp05] on [ECU1] are shut down according to Machine

[CMApp05] [ECU1]

[CMApp04].

gets the current status of subscription and notification if it changes from service [CMService08] of application

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

gets the current status of subscription and notification if it changes from service [CMService08] of application

[CMApp05] [ECU2]

[CMApp05] [ECU2]

[CMApp05] [ECU1]

[CMApp05] [ECU2]

[CMApp05] [ECU1]

subscription from service [CMService05].

subscription from service [CMService05].

[CMApp04].

[CMApp04].

Event is not received over service [CMService05] of application

Event is not received over service [CMService05] of application

gets the current status of subscription, i.e. [CMApp05] [ECU2] has stopped

gets the current status of subscription, i.e. [CMApp05] [ECU2] has stopped

[CMApp04].

4

Monitor state of subscription over service [CMService08].

Trigger Application [CMApp04][ECU2] to Start sending

Poll for receiving events from application [CMApp04] over

Poll for receiving events from application [CMApp04] over

Trigger Application [CMApp05][ECU2] to Stop subscription

Trigger Application [CMApp05][ECU1] to Stop subscription

Monitor state of subscription from service [CMService08]

Monitor state of subscription from service [CMService08]

<span id="page-22-0"></span>**4.2.4 [STS\_CM\_00004] Communication for Events based on event-based style.**

services and that communication work in a one-to-n communication topology for Events. The

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00104], [RS\_CM\_00105], [RS\_CM\_00106],

**Test Objective** To verify that the applications are able to offer, subscribe, monitor, receive and stop subscribing

STC\_CM\_00002 in [Test configurations Communication Management](#page-15-2)

5

23 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_CM\_00004 **State** Draft

[RS\_CM\_00201], [RS\_CM\_00203], [RS\_CM\_00206]

Communication Management

applications are able to receive events and access them in event-based style.

send only 10 service event [CMService08]

service [CMService08].

service [CMService08].

service [CMService08].

of service [CMService08]

of service [CMService08]

of application [CMApp04].

of application [CMApp04].

**Step 8** [CMApp05][ECU2]

**Step 10** [CMApp04] [ECU2]

**Step 11** [CMApp05] [ECU2]

**Step 12** [CMApp05] [ECU1]

**Step 13** [CM Tester]

**Step 14** [CM Tester]

**Step 15** [CMApp05] [ECU2]

**Step 16** [CMApp05] [ECU1]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Step 9** [CM Tester]

4

- Reception of services from Server to Client is possible using event-based style. **Summary** First [CM Tester] request applications on [ECU1] and [ECU2] to change Machine State to Driving. [CM Tester] Request extended diagnostic session [ECU1] and [ECU2].

- [CMService05]: Offered by [CMApp04], requested by [CMApp05].

application [CMApp04][ECU1] start offering service [CMService05].

- Service [CMService05] is an attribute of Events.

service [CMService05].

service [CMService05].

subscribing service [CMService05].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request change of Machine State to Driving for [ECU1]

Trigger Application [CMApp04][ECU1] to Start Offering

Queue received events, <n> being the queue length.

5

24 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CMApp04]

[CMApp04]

[CMApp04].

[CMApp04].

State.

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [CM Tester]

**Step 3** [CMApp05] [ECU1]

**Step 4** [CMApp05] [ECU1]

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

and [ECU2].

service [CMService05].

Subscribe to service [CMService05].

- The existing communication services comprise the following (service names are arbitrary):

[CM Tester] trigger application [CMApp04] [ECU1] to start offering service [CMService05] and then

The application [CMApp05] [ECU2] monitors state of subscription, which is offered by [CMApp04] of

The application [CMApp05] [ECU1] monitors state of subscription, which is offered by [CMApp04] of

[CM Tester] will trigger application [CMApp04] [ECU1] to start sending service [CMService05]. The application [CMApp04] [ECU1] will send service event over service [CMService05].

[CMApp05] [ECU2] Get triggered when receiving event over service [CMService05] of application

[CMApp05] [ECU1] Get triggered when receiving event over service [CMService05] of application

[CM Tester] trigger application [CMApp05] [ECU2] and application [CMApp05] [ECU1] to stop

[CMApp05] [ECU1] Monitor state of subscription from service [CMService05] of application

[CMApp05] [ECU2] Monitor state of subscription from service [CMService05] of application

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

- [CMApp04], [CMApp05] on [ECU1] and [CMApp05] on [ECU2] are shut down according to Machine

Service [CMService05] is subscribed by an application [CMApp05] instance on [ECU1]. The application [CMApp05] [ECU1] Queue received events, <n> being the queue length. Service [CMService05] is subscribed by another application [CMApp05] instance on [ECU2]. The application [CMApp05] [ECU2] Queue received events, <n> being the queue length.

**Configuration Parameters**

[CMApp05] [ECU1]

[CMApp05] [ECU2]

[CMApp05] [ECU2]

[CMApp05] [ECU1]

[CMApp05] [ECU1]

[CMApp05] [ECU2]

subscription from service [CMService05].

subscription from service [CMService05].

same time from service [CMService05].

of application [CMApp04].

[CMApp04].

[CMApp04].

gets the current status of subscription and notification if it changes from service [CMService05] of application

gets the current status of subscription and notification if it changes from service [CMService05] of application

Events received and read them at the

Events received and read them at the same time from service [CMService05]

gets the current status of subscription, i.e.[CMApp05] [ECU1] has stopped the

gets the current status of subscription, i.e.[CMApp05] [ECU2] has stopped the

4

**Step 5** [CMApp05] [ECU2]

**Step 6** [CMApp05] [ECU2]

**Step 7** [CMApp05][ECU1]

**Step 8** [CMApp05][ECU2]

**Step 10** [CMApp04] [ECU1]

**Step 11** [CMApp05] [ECU2]

**Step 12** [CMApp05] [ECU1]

**Step 13** [CM Tester]

**Step 14** [CM Tester]

**Step 15** [CMApp05] [ECU1]

**Step 16** [CMApp05] [ECU2]

**Step 9** [CM Tester]

Subscribe to service [CMService05].

Queue received events, <n> being the queue length.

Monitor state of subscription over service [CMService05].

Monitor state of subscription over service [CMService05].

Trigger Application [CMApp04][ECU2] to Start sending

Get triggered when receiving event over service [CMService05] of application [CMApp04].

Get triggered when receiving event over service

Trigger Application [CMApp05][ECU2] to Stop subscription

Trigger Application [CMApp05][ECU1] to Stop subscription

Monitor state of subscription from service [CMService05]

Monitor state of subscription from service [CMService05]

25 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

service [CMService05].

[CMService05].

of service [CMService05]

of service [CMService05]

of application [CMApp04].

of application [CMApp04].

send service event [CMService05].

<span id="page-25-0"></span>**4.2.5 [STS\_CM\_00005] Communication for Fields.**

communication work for Fields.

Communication Management

[RS\_CM\_00221]

[CMApp04].

[CMApp04].

**Pre-conditions** - [CM Tester] is connected to [CMApp05].

**Post-conditions** CM Tester is disconnected from CMApp05.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [CM Tester]

**Step 3** [CMApp05]

**Step 4** [CMApp04]

**Configuration Parameters**

**ID** STS\_CM\_00005 **State** Draft

**Test Objective** To verify that the applications are able to query (get) and modify (set) field value and that

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

- [CMService05]: Offered by [CMApp04], requested by [CMApp05].

[CMApp04] sends normal return code notification to [CMApp05].

- Through successful service discovery, a communication is established.

[CMApp05] returns a normal return code to [CM Tester].

- A field without a setter and without a getter shall not exist.

- The field shall contain at least a getter or a setter.

**Test Steps Pass Criteria**

Request [CMApp05] to get the current field value of

Request [CMApp04] to get the current field value of

Provides a method to get the current field value of service

5

26 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Request change of Machine State to Driving.

service [CMService05] [CMApp04].

service [CMService05] [CMApp04].

[CMService05] [CMApp04].

- Both ECUs are in Machine State Parking.

**Summary** Initially [CM Tester] requests applications to change Machine State to Driving.

[RS\_CM\_00216], [RS\_CM\_00217], [RS\_CM\_00218], [RS\_CM\_00219], [RS\_CM\_00220],

- The existing communication services comprise the following (service names are arbitrary):

[CM Tester] requests [CMApp05] to get the current field value of service [CMService05] [CMApp04]. In turn [CMApp05] requests [CMApp04] to get the current field value of service [CMService05]

The [CMApp04] provides a method to get the current field value of service [CMService05] [CMApp04]. [CM Tester] requests [CMApp05] to set the current field value of service [CMService05] [CMApp04]. In turn [CMApp05] requests [CMApp04] to set the current field value of service [CMService05]

The [CMApp04] provides a method to set the current field value of service [CMService05] [CMApp04].

Note: As for order of offering, no particular order of offering and requesting is necessary.

- [CMApp04] on [ECU1] and [CMApp05] on [ECU1] are shut down according to Machine State.

[CMApp04]

[CMApp05].

[CMApp05]

[CMApp04].

Receives the request from application

Receives response message from

Receives the default field value (e.g. zero) of [CMService05][CMApp04].

Receives the request from application

Receives response message from

Receives response from[CMApp04].

Receives the request from application

Receives response message from

Receives the set field value (set in the

Receives termination notification

[CM Tester]

[CMApp04]

[CMApp05].

[CMApp05]

[CMApp04].

[CMApp05]

[CM Tester]

[CMApp04]

[CMApp05].

[CMApp05]

[CMApp04].

[CM Tester]

previous steps) of [CMService05][CMApp04].

from[CMApp04].

4

Returns the current field value of service [CMService05][CMApp04] to [CM Tester].

service [CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05] [CMApp04].

service [CMService05] [CMApp04].

Returns the set field value of service [CMService05][CMApp04] to [CM Tester].

sends normal response to [CMApp05].

returns a normal return code to CM tester

Request [CMApp05] to set the current field value of

Request [CMApp04] to set the field value of service

Provides a method to set the current field value of service

Request [CMApp05] to get the set field value of service

Request [CMApp04] to get the current field value of

<span id="page-26-0"></span>**4.2.6 [STS\_CM\_00006] Communication for Field Notification.**

**ID** STS\_CM\_00006 **State** Draft

[RS\_CM\_00221], [RS\_CM\_00226], [RS\_CM\_00227]

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

- [CMService05]: Offered by [CMApp04], requested by [CMApp05].

5

27 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Communication Management

**Test Objective** To verify that the applications are able to receive notifications and that communication work for Fields.

[RS\_CM\_00216], [RS\_CM\_00217], [RS\_CM\_00218], [RS\_CM\_00219], [RS\_CM\_00220],

- The existing communication services comprise the following (service names are arbitrary):

Provides a method to get the current field value of service

**Step 5** [CMApp05]

**Step 6** [CM Tester]

**Step 7** [CMApp05]

**Step 8** [CMApp04]

**Step 9** [CMApp04]

**Step 10** [CMApp05]

**Step 11** [CM Tester]

**Step 12** [CMApp05]

**Step 13** [CMApp04]

**Step 14** [CMApp05]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

4

[CM Tester] requests [CMApp05] to subscribe [FIELD1] event notification of service

[CMApp04] sends normal return code of [FIELD1] event subscription to [CMApp05].

In turn [CMApp05] requests [CMApp04] to set value <x> to [FIELD1] of service

[CMApp04] sends normal return code of setting [FIELD1] to [CMApp05].

[CM Tester] requests [CMApp05] to confirm receiving event notification.

- Through successful service discovery, a communication is established.

**Post-conditions** CM Tester is disconnected from CMApp05. [CMApp04] and [CMApp05] are shut down according to

In turn [CMApp05] requests [CMApp04] to subscribe [FIELD1] event notification of service

[CM Tester] requests [CMApp05] to set value <x> (not default value) to [FIELD1] of service

Note: As for order of offering, no particular order of offering and requesting is necessary.

[CMApp04]

[CMApp05].

[CMApp05]

[CMApp04].

[CM Tester]

Receives the request from application

Receives response message from

Receives the return code.

**Summary** Initially [CM Tester] requests applications to change Machine State to Driving.

[CMApp05] returns a normal return code to [CM Tester].

[CMApp05] sends a normal return code to [CM Tester].

[CMApp04] sends event notification of changing [FIELD1] value. [CMApp05] receives event notification of changing [FIELD1] value.

[CMApp05] sends received event notifications to [CM Tester].

[CM Tester] receives normal return code.

[CM Tester] receives event notification.

- Both ECUs are in Machine State Parking.

- A field without a notifier shall not exist. - The field shall contain at least one notifier.

**Test Steps Pass Criteria**

Request change of Machine State to Driving.

Requests [CMApp05] to subscribe [FIELD1] event notification of service [CMService05][CMApp04].

Requests [CMApp04] to subscribe [FIELD1] event notification of service [CMService05][CMApp04].

Returns a normal return code to [CM Tester].

Sends normal return code of [FIELD1] event subscription

Requests [CMApp05] to set value <x> (not default value) to [FIELD1] of service [CMService05][CMApp04].

5

28 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05][CMApp04].

After a time <tx>,

**Pre-conditions** - [CM Tester] is connected to [CMApp05].

Machine State.

to [CMApp05].

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [CM Tester]

**Step 3** [CMApp05]

**Step 4** [CMApp04]

**Step 5** [CMApp05]

**Step 6** [CM Tester]

Receives the request from application

Receives response message from

Receives the normal return code.

Receives event notification of changing

[CMApp04]

[CMApp05].

[CMApp05]

[CMApp04].

[CM Tester]

[CMApp05]

[CM Tester]

Receives event notification.

[FIELD1] value.

4

Requests [CMApp04] to set value <x> to [FIELD1] of

Sends normal return code of setting [FIELD1] to

Sends event notification of changing [FIELD1] value.

Sends received event notification to [CM Tester].

evaluating service version and black listed version. **ID** STS\_CM\_00007 **State** Draft

- [CMServiceA\_V2\_0] is offered by [CMApp01].

Communication Management

**Trace to SWS** [SWS\_CM\_99003], [SWS\_CM\_10202]

- CMServiceA\_V1\_0: • Event\_A - CMServiceA\_V1\_1: • Event\_A • Event\_B - CMServiceA\_V1\_2: • Event\_A

[RS\_CM\_00700], [RS\_CM\_00701]

After time <tx>, requests [CMApp05] to confirm receiving

<span id="page-28-0"></span>**4.2.7 [STS\_CM\_00007] Service discovery evaluating service contract version.**

**Test Objective** To verify whether service discovery can establish the communication path between applications by

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

- [CMServiceA\_V1\_0] is offered by [CMApp01], requested by [CMApp02]. - [CMServiceA\_V1\_1] is offered by [CMApp01], requested by [CMApp03]. - [CMServiceA\_V1\_2] is offered by [CMApp03], requested by [CMApp02].

- [CMApp02] blacklisted version 1.2 in required instance i.e. [CMServiceA\_V1\_1].

5

29 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- The existing communication services comprise the following (service names are arbitrary):

5

Sends a normal return code to [CM Tester].

service [CMService05][CMApp04].

**Step 7** [CMApp05]

**Step 8** [CMApp04]

**Step 9** [CMApp05]

**Step 10** [CMApp04]

**Step 11** [CM Tester]

**Step 12** [CMApp05]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

[CMApp05].

event notification.

Machine state on [ECU1] changed to

handle for service [CMServiceA\_V1\_0] should be received by [CMApp02]

Machine state on [ECU2] changed to

(CMServiceA\_V1\_1 is blacklisted).

handle for service [CMServiceA\_V1\_1] should be received by [CMApp03]

driving.

driving.

(Exact match).

(Exact match).

4

• Event\_B • Event\_C - CMServiceA\_V2\_0: • Event\_D

[CMServiceA\_V1\_1].

respectively.

[CMServiceA\_V1\_0]

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

**Step 2** [CMApp01] offer service CMServiceA\_V1\_0

State.

[ECU1].

[ECU2]

**Main Test Execution**

**Summary** [CMApp01] and [CMApp02] are on [ECU1] and [CMApp03] is on [ECU2].

• CMApp01 - CMApp02 (Exact match)

• CMApp01 - CMApp03 (Exact match)

(Backward compatibility with CMServiceA\_V1\_0).

**Test Steps Pass Criteria**

**Step 3** [CMApp02] request service CMServiceA\_V1\_0 Service discovery callback with a

**Step 5** [CMApp03] request service CMServiceA\_V1\_1 No matching service found

**Step 8** [CMApp02] request service [CMServiceA\_V1\_0] No matching service found

**Step 9** [CMApp03] again request for service [CMServiceA\_V1\_1] Service discovery callback with a

5

30 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Both ECUs are in Machine State Parking.

**Step 1** [CMTester] Request machine state change to driving for

**Step 4** [CMTester] Request machine state change to driving for

**Step 6** [CMApp01] stop offering service [CMServiceA\_V1\_0].

**Step 7** [CMApp01] offer service [CMServiceA\_V1\_1]

**Step 10** [CMApp03] offer service [CMServiceA\_V1\_2].

• CMApp01 - CMApp03 (No matching service found)

• CMApp01 - CMApp02 (CMServiceA\_V1\_1 is blacklisted)

4

[CMApp03] is started when the machine state for [ECU2] changes to driving and requests the service

Connection is established between [CMApp01 - CMApp02] and not between [CMApp01 - CMApp03].

[CMApp01] stop offering the service [CMServiceA\_V1\_0] and offer service [CMServiceA\_V1\_1]. [CMApp02] and [CMApp03] again request for service [CMServiceA\_V1\_0] and [CMServiceA\_V1\_1]

[CMApp03] offers the service [CMServiceA\_V1\_2] and [CMApp02] again request for service

Connection is established between [CMApp02-CMApp03] with service [CMServiceA\_V1\_2]

Note: All the steps will be triggered by CMTester and result will be sent back to CMTester.

Connection is established between [CMApp01 - CMApp03] and not between [CMApp01 - CMApp02].

- [CMApp01], [CMApp02] on [ECU1] and [CMApp03] on [ECU2] are shut down according to Machine

[CMApp01] and [CMApp02] are started when machine state for [ECU1] changes to driving. [CMApp01] offers the service [CMServiceA\_V1\_0] and [CMApp02] request for the same.

handle for service [CMServiceA\_V1\_2] should be received by [CMApp02] (Backward compatible with CMServiceA\_V1\_0).

4 **Step 11** [CMApp02] request service [CMServiceA\_V1\_0]. Service discovery callback with a

**Step 15** [CMApp03] request service [CMServiceA\_V1\_1]. No matching service found.

**Test Objective** To verify whether Communication Management supports service contract versioning for

STC\_CM\_00002 in [Test configurations Communication Management](#page-15-2)

- [CMServiceA\_V1\_0] is offered by [CMApp01], requested by [CMApp02] - [CMServiceA\_V1\_2] is offered by [CMApp03], requested by [CMApp02]

[CMApp01] and [CMApp02] are started when machine state for [ECU1] changes to driving.

[CMApp02] request and subscribe to service [CMServiceA\_V1\_0] and receives the events from

5

<span id="page-30-0"></span>**4.2.8 [STS\_CM\_00008] Service contract versioning for Event(event-based)**

**Step 12** [CMApp01] stop offering service [CMServiceA\_V1\_1]. **Step 13** [CMApp03] stop offering service [CMServiceA\_V1\_2] **Step 14** [CMApp01] offer service [CMServiceA\_V2\_0].

Event(event-based) communication. **ID** STS\_CM\_00008 **State** Draft

**Trace to SWS** [SWS\_CM\_99003], [SWS\_CM\_01010], [SWS\_CM\_09004]

- [CMServiceA\_V2\_0] is offered by [CMApp01]

**Summary** [CMApp01] and [CMApp02] are on [ECU1] and [CMApp03] is on [ECU2].

[CMApp01] offers the service [CMServiceA\_V1\_0].

[CMApp02] stop find service [CMServiceA\_V1\_0]. [CMApp02] request for service [CMServiceA\_V1\_2].

[CMApp02] matching service not found [CMServiceA\_V1\_2].

5

31 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Communication Management

[RS\_CM\_00500]

- CMServiceA\_V1\_0: • Event\_A - CMServiceA\_V1\_2: • Event\_A • Event\_B • Event\_C - CMServiceA\_V2\_0: • Event\_D

[CMApp01].

**communication.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Machine state on [ECU1] changed to

handle for service [CMServiceA\_V1\_0] should be received by [CMApp02]

State should be kSubscribed.

[CMServiceA\_V1\_0].

driving.

[CMApp02] should receive the event data from [CMApp01] over service

Machine state on [ECU2] changed to

handle for service [CMServiceA\_V1\_2] should be received by [CMApp02] (Backward compatible with CMServiceA\_V1\_0).

State should be kSubscribed.

[CMServiceA\_V1\_2].

[CMApp02] should receive the event data from [CMApp03] over service

driving.

(Exact match).

4

[CMApp02] request for service [CMServiceA\_V1\_0] and subscribe to received service

Note: All the steps will be triggered by CMTester and result will be sent back to CMTester.

[CMServiceA\_V1\_2].

[CMServiceA\_V1\_2].

- Both ECUs are in Machine State Parking.

**Step 1** [CMTester] Request machine state change to driving for

**Step 4** [CMApp02] subscribe to service [CMServiceA\_V1\_0] **Step 5** [CMApp02] Get the state of subscription for service [CMServiceA\_V1\_0]

**Step 7** [CMApp02] Get triggered when receiving events from

**Step 8** [CMApp02] stop find service [CMServiceA\_V1\_0].

**Step 11** [CMApp03] offer service [CMServiceA\_V1\_2].

[CMServiceA\_V1\_2]. **Step 15** [CMApp02] Get the state of subscription for service [CMServiceA\_V1\_2].

**Step 10** [CMTester] Request machine state change to driving for

**Step 12** [CMApp01] stop offering service [CMServiceA\_V1\_0].

**Step 14** [CMApp02] subscribe and set receive handler to service

**Step 16** [CMTester] Trigger application [CMApp03] to start sending the event over service [CMServiceA\_V1\_2].

application [CMApp03] over service [CMServiceA\_V1\_2].

32 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 17** [CMApp02] Get triggered when receiving events from

**Step 6** [CMTester] Trigger application [CMApp01] to start sending the event over service [CMServiceA\_V1\_0].

**Test Steps Pass Criteria**

application [CMApp01] over service [CMServiceA\_V1\_0].

**Step 9** [CMApp02] request service [CMServiceA\_V1\_2]. No matching service found

**Step 13** [CMApp02] request service [CMServiceA\_1\_0]. Service discovery callback with a

**Step 3** [CMApp02] request service CMServiceA\_V1\_0 Service discovery callback with a

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

**Step 2** [CMApp01] offer service CMServiceA\_V1\_0

State..

[ECU1]

[ECU2]

**Main Test Execution**

4 [CMApp03] is started when the machine state for [ECU2] changes to driving and offer service

- [CMApp01], [CMApp02] on [ECU1] and [CMApp03] on [ECU2] are shut down according to Machine

<span id="page-32-0"></span>**4.2.9 [STS\_CM\_00009] Service contract versioning for Method communication.**

**Test Objective** To verify whether Communication Management supports service contract versioning for Method.

STC\_CM\_00002 in [Test configurations Communication Management](#page-15-2)

- [CMServiceB\_V1\_0] is offered by [CMApp02], requested by [CMApp01] - [CMServiceB\_V1\_1] is offered by [CMApp02], requested by [CMApp03]

[CMApp01] and [CMApp02] are started when machine state for [ECU1] changes to driving

[CMApp01] receives data from [CMApp02] over [CMServiceB\_V1\_0] as synchronous service call [CMApp03] is started when the machine state for [ECU2] changes to driving and request for service

[CMApp02] stop offering the service [CMServiceB\_V1\_0] and offer service [CMServiceB\_V1\_1]. [CMApp01] and [CMApp03] again request for service [CMServiceB\_V1\_0] and [CMServiceB\_V1\_1]

Connection is established between [CMApp01] - [CMApp02] and [CMApp02] - [CMApp03] over

[CMApp01] receives data from [CMApp02] over [CMServiceB\_V1\_1] as synchronous service call. [CMApp03] receives data from [CMApp02] over [CMServiceB\_V1\_1] as synchronous service call.

- [CMApp01], [CMApp02] on [ECU1] and [CMApp03] on [ECU2] are shut down according to Machine

• CMApp01 - CMApp02 (Backward compatible with [CMServiceB\_V1\_0])

Note: All the steps will be triggered by CMTester and result will be sent back to CMTester.

5

33 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_CM\_00009 **State** Draft

- [CMServiceB\_V2\_0] is offered by [CMApp02]

**Summary** [CMApp01] and [CMApp02] are on [ECU1] and [CMApp03] is on [ECU2].

[CMApp02] offers the service [CMServiceB\_V1\_0]. [CMApp01] request for service [CMServiceB\_V1\_0].

• CMApp02 - CMApp03 (Exact match)

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

[CMApp03] matching service not found.

Communication Management

[RS\_CM\_00500], [RS\_CM\_00501]

**Trace to SWS** [SWS\_CM\_99003], [SWS\_CM\_01010], [SWS\_CM\_09004]

- CMServiceB\_V1\_0: • Method\_A - CMServiceB\_V1\_1: • Method\_A • Method\_B - CMServiceB\_V2\_0: • Method\_C

[CMServiceB\_V1\_1].

service [CMServiceB\_V1\_1].

respectively.

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

State.

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Machine state on [ECU1] changed to

handle for service [CMServiceB\_V1\_0] should be received by [CMApp01]

[CMApp01] should receive data from

Machine state on [ECU2] changed to

handle for service [CMServiceB\_V1\_1] should be received by [CMApp01] (Backward compatible with [CMServiceB\_V1\_0]).

[CMApp01] should receive data from

handle for service [CMServiceB\_V1\_1] should be received by [CMApp03]

[CMApp03] should receive data from

[CMApp02] over service [CMServiceB\_V1\_1].

[CMApp02] over service [CMServiceB\_V1\_1].

(Exact match).

driving.

driving.

(Exact match).

[CMApp02] over service [CMServiceB\_V1\_0].

4

**Step 3** [CMApp01] request service [CMServiceB\_V1\_0] Service discovery callback with a

**Step 6** [CMApp03] request service [CMServiceB\_V1\_1]. No matching service found.

**Step 9** [CMApp01] request service [CMServiceB\_V1\_0] Service discovery callback with a

**Step 11** [CMApp03] again request service [CMServiceB\_V1\_1] Service discovery callback with a

<span id="page-33-0"></span>**4.2.10 [STS\_CM\_00010] Service contract versioning for Field communication.**

**Test Objective** To verify whether Communication Management supports service contract versioning for Field

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

5

34 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_CM\_00010 **State** Draft

Communication Management

[RS\_CM\_00500], [RS\_CM\_00501]

**Trace to SWS** [SWS\_CM\_99003], [SWS\_CM\_01010], [SWS\_CM\_09004]

**Step 1** [CMTester] Request machine state change to driving for

**Step 4** [CMApp01] receive the data from [CMApp02] by calling Method\_A over [CMServiceB\_V1\_0]

**Step 5** [CMTester] Request machine state change to driving for

**Step 7** [CMApp02] stop offering service [CMServiceB\_V1\_0].

**Step 10** [CMApp01] receive the data from [CMApp02] by calling Method\_A over [CMServiceB\_V1\_1]

**Step 12** [CMApp03] receive the data from [CMApp02] over [CMServiceB\_V1\_1]

communication.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Step 8** [CMApp02] offer service [CMServiceB\_V1\_1]

**Step 2** [CMApp02] offer service [CMServiceB\_V1\_0]

[ECU1]

[ECU2]

4

[CMApp01] and [CMApp02] are started when machine state for [ECU1] changes to driving.

[CMApp03] stop offering the service [CMServiceC\_V1\_0] and offer service [CMServiceC\_V1\_1]. [CMApp01] and [CMApp02] again request for service [CMServiceC\_V1\_0] and [CMServiceC\_V1\_1]

Connection is established between [CMApp01] - [CMApp03] and [CMApp02] - [CMApp03] over

• CMApp01 - CMApp03 (backward compatible with CMServiceC\_V1\_0)

[CMApp01] sets the field value of [CMApp03] over service [CMServiceC\_V1\_1]. [CMApp02] gets the field value from [CMApp03] over [CMServiceC\_V1\_1].

[CMApp01] and [CMApp02] receives the notification from [CMApp03] over service

5

35 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Note: All the steps will be triggered by CMTester and result will be sent back to CMTester.

- [CMApp01], [CMApp02] on [ECU1] and [CMApp03] on [ECU2] are shut down according to Machine

Machine state on [ECU1] changed to

driving.

[CMApp03] is started when the machine state for [ECU2] changes to driving.

[CMApp01] get the current field value from [CMApp03] over [CMServiceC\_V1\_0].

- [CMServiceC\_V1\_0] is offered by [CMApp03], requested by [CMApp01] - [CMServiceC\_V1\_1] is offered by [CMApp03], requested by [CMApp02]

- [CMServiceC\_V2\_0] is offered by [CMApp03]

**Summary** [CMApp01] and [CMApp02] are on [ECU1] and [CMApp03] is on [ECU2].

[CMApp03] offers the service [CMServiceC\_V1\_0]. [CMApp01] request for service [CMServiceC\_V1\_0]. [CMApp01] subscribe to service [CMServiceC\_V1\_0].

[CMApp03] update the field value of [CMServiceC\_V1\_0].

[CMApp02] request for service [CMServiceC\_V1\_1].

• CMApp02 - CMApp03 (Exact match)

[CMApp02] matching service not found.

service [CMServiceC\_V1\_1].

[CMApp03] updates the field value.

**Step 1** [CMTester] Request machine state change to driving for

**Step 2** [CMApp03] register the get and set handler for [CMServiceC\_V1\_0]

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

[CMServiceC\_V1\_1].

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

State.

[ECU1]

**Main Test Execution**

respectively.

[CMApp01] receives the notification over service [CMServiceC\_V1\_0].

[CMApp01] and [CMApp02] subscribe to service [CMServiceC\_V1\_1].

- CMServiceC\_V1\_0: • Field\_A - CMServiceB\_V1\_1: • Field\_A • Field\_B - CMServiceB\_V2\_0: • Field\_C

**Configuration Parameters**

4

**Step 4** [CMApp01] request service CMServiceC\_V1\_0 Service discovery callback with a

**Step 6** [CMApp01] get the field value over [CMServiceC\_V1\_0]. Default field value should be received

**Step 7** [CMApp03] update the field value of [CMServiceC\_V1\_0] [CMApp01] should receive the

**Step 8** [CMApp02] request service [CMServiceC\_V1\_1] No matching service found.

**Step 12** [CMApp01] request service [CMServiceC\_V1\_0] Service discovery callback with a

**Step 13** [CMApp02] request service [CMServiceC\_V1\_1] Service discovery callback with a

<span id="page-35-1"></span>**4.3.1 [STS\_S2S\_00001] Signal-To-Service Translation for Event(Incoming sig-**

**Test Objective** To verify whether application on Classic Platform and Adaptive Platform are able to perform event communication using Signal-To-Service Translation (Incoming signal).

5

36 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_S2S\_00001 **State** Draft

Communication Management

[RS\_CM\_00004]

**Step 3** [CMApp03] offer service CMServiceC\_V1\_0

**Step 5** [CMApp01] subscribe to service [CMServiceC\_V1\_0]

**Step 9** [CMApp03] stop offering service [CMServiceC\_V1\_0] **Step 10** [CMApp03] register the get and set handler for [CMServiceC\_V1\_1] **Step 11** [CMApp03] offer service [CMServiceC\_V1\_1]

**Step 14** [CMApp01] and [CMApp02] subscribe to service [CMServiceC\_V1\_1]

[CMServiceC\_V1\_1] **Step 16** [CMApp02] get the field value from [CMApp03] over [CMServiceC\_V1\_1]

**Step 17** [CMApp03] update the field value of service [CMServiceC\_V1\_1]

<span id="page-35-0"></span>**4.3 Test cases Signal-To-Service**

**nal).**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Step 15** [CMApp01] set the field value of [CMApp03] over service

AUTOSAR AP R21-11

handle for service [CMServiceC\_V1\_0] should be received by [CMApp01]

handle for service [CMServiceC\_V1\_1] should be received by [CMApp01] (Backward compatible with CMServiceC\_V1\_0).

handle for service [CMServiceC\_V1\_1] should be received by [CMApp02]

[CMApp02] should receive the field value from [CMApp03] over service

[CMApp01] and [CMApp02] should receive the notification from [CMApp03] over service [CMServiceC\_V1\_1].

(Exact match).

by [CMApp01].

(Exact match).

[CMServiceC\_V1\_1].

notification over service [CMServiceC\_V1\_0]

Machine state on [ECU1] changed to

Driving.

4

- [CMService4] is offered by [S2S\_Translator], requested by [CMApp01]

• ISignalGroup1 - Pdu1 ISignal1(uint8) ISignal2(uint16)

[CMApp01] is started when the machine state for [ECU1] changes to Driving. First on Classic Platform ECU the state of ISignalIPduGroup is active.

Connection is established between [S2S\_Translator-CMApp01].

respectively and [CMApp01] receives the Event\_B and Event\_C. On Classic Platform ECU ISignalIPduGroup changes to inactive.

- ECU2, GatewayECU: Classic Platform and ECU1: Adaptive Platform.

- CAN communication channel should be in COMM\_FULL\_COMMUNICATION state.

5

37 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[S2S\_Translator] stop offering service [CMService4].

- [S2S\_Translator] and [CMApp01] are on ECU1.

**Test Steps Role of S2S Translator Pass Criteria**

- ECU1 is in machine state Parking.

ECU2 - GatewayECU: CAN GatewayECU - ECU1: Ethernet

[S2S\_Translator] offers the service [CMService4] and [CMApp01] request for the same.

Applicaton on Classic Platform ECU sends the Pdu0 on the CAN channel which is forwarded on

[S2S\_Translator] send the Event\_A with data received in ISignal0 and [CMApp01] receives the

[S2S\_Translator] send the Event\_B and Event\_C with data received in ISignal1 and ISignal2

Applicaton on Classic Platform ECU sends the Pdu1 on the CAN which is forwarded on ethernet by

- Incoming signal from application on Classic Platform to application [CMApp01] on Adaptive Platform.

STC\_S2S\_00001 in [Test configurations SignalToService](#page-16-0)

- CMService4: • Event\_A • Event\_B • Event\_C - ISignalIPduGroup:

- Mapping:

• ISignal0(uint8) - Pdu0

• Direction - Out

ethernet by GatewayECU.

Event\_A.

GatewayECU.

**Pre-conditions** - [CM Tester] is connected to both ECUs.

- Connections:

**Post-conditions** CM Tester is disconnected to both ECUs.

machine state change to Driving for [ECU1]

**Main Test Execution**

**Step 1** [CMTester] Request

• Event\_A - ISignal0 • Event\_B - ISignal1 • Event\_C - ISignal2

**Summary** [S2S\_Translator] and [CMApp01] are on [ECU1-Adaptive Platform].

**Reference to Test Environment**

**Configuration Parameters**

Service discovery callback with a handle for service [CMService4] should be received by [CMApp01].

[CMApp01] should receive the Event\_A with data in ISignal0.

[CMApp01] should receive the Event\_B and Event\_C with data in ISigna1 and ISignal2 respectively.

No matching service found.

4

S2S\_Translator should offer the service CMService4.

[S2S\_Translator] send the Event\_A with data received

[S2S\_Translator] send the Event\_B and Event\_C with data received in ISignal1 and ISignal2 respectively.

[S2S\_Translator] should stop offering the service [CMService4].

<span id="page-37-0"></span>**4.3.2 [STS\_S2S\_00002] Signal-To-Service Translation for Event(Outgoing sig-**

**Test Objective** To verify whether application on Classic Platform and Adaptive Platform are able to perform event communication using Signal-To-Service Translation (outgoing signal).

- [CMService5] is offered by [CMApp01], requested by [S2S\_Translator]

5

38 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Outgoing signal from application on Adaptive Platform to application on Classic Platform.

**ID** STS\_S2S\_00002 **State** Draft

STC\_S2S\_00001 in [Test configurations SignalToService](#page-16-0)

Communication Management

• ISignal0(uint8) - Pdu0 • ISignal1(uint16) - Pdu1

• Direction - In

• Event\_A - ISignal0 • Event\_B - ISignal1

[RS\_CM\_00004]

- CMService5: • Event\_A • Event\_B - ISignalIPduGroup:

- Mapping:

in ISignal0.

**Step 2** Change the status

**Step 3** [CMApp01] request for the

**Step 4** [CMApp01] subscribe for

**Step 5** Application on Classic

**Step 6** Application on Classic

**Step 7** Change the state of

**nal).**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

ISignalIPduGroup to active.

service [CMService4]

the service [CMService4]

Platform ECU sends the Pdu0 on the CAN channel which is forwarded on ethernet by GatewayECU.

Platform ECU sends the Pdu1 on the CAN channel which is forwarded on ethernet by GatewayECU.

IsignalIPduGroup to

inactive.

**Step 8** [CMApp01] request service [CMService4]

Machine state on [ECU1] changed to

Service discovery callback with a handle for service [CMService5]

Application on Classic Platform ECU should receive the ISignal0.

Application on Classic Platform ECU should receive the ISigna1.

should be received by [S2S\_Translator].

Driving.

4

On Classic Platform ECU Changes the state of ISignalIPduGroup to active.

[S2S\_Translator] sends the Pdu0 to Application on Classic Platform ECU.

On Classic Platform ECU Changes the state of ISignalIPduGroup to inactive.

- ECU2, GatewayECU: Classic Platform and ECU1: Adaptive Platform.

- CAN communication channel should be in COMM\_FULL\_COMMUNICATION state.

S2S\_Translator should request for the service CMService5.

[S2S\_Translator] should send the Pdu0 to Application on Classic Platform ECU.

[S2S\_Translator] should send the Pdu1 to Application on Classic Platform ECU.

39 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Summary** [S2S\_Translator] and [CMApp01] are on [ECU1-Adaptive Platform]. [CMApp01] offers the service [CMService5].

[CMApp01] sends the Event\_A.

[CMApp01] send the Event\_B.

**Pre-conditions** - [CM Tester] is connected to both ECUs.

- Connections:

**Post-conditions** CM Tester is disconnected to both ECUs.

machine state change to Driving for [ECU1]

service [CMService5]

ISignalIPduGroup to active.

**Main Test Execution**

**Step 1** [CMTester] Request

**Step 2** [CMApp01] offer the

**Step 3** Change the status

**Step 4** [S2S\_Translator] subscribe

**Step 5** [CMApp01] send the

**Step 6** [CMApp01] send the

**Step 7** Change the state of

for the service [CMService5]

Event\_A.

Event\_B.

inactive. **Step 8** [CMApp01] stop offering

ISignalIPduGroup to

the service [CMService5]

[S2S\_Translator] request for the service [CMService5].

[S2S\_Translator] subscribe the service [CMService5].

[S2S\_Translator] sends the Pdu1 to [CMApp01].

[CMApp01] stop offering the service [CMService5].

- [S2S\_Translator] and [CMApp01] are on ECU1.

**Test Steps Role of S2S Translator Pass Criteria**

[S2S\_Translator] stop finding the service.

- ECU1 is in machine state Parking.

ECU2 - GatewayECU: CAN GatewayECU - ECU1: Ethernet

Connection is established between [CMApp01-S2S\_Translator].

<span id="page-39-0"></span>**4.4 Test cases DDS**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

<span id="page-39-1"></span>**4.4.1 [STS\_DDS\_00001] Service discovery using DDS binding.**

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00105]

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

- [DDSService01] is offered by [DDSApp01], requested by [DDSApp02]. - [DDSService02] is offered by [DDSApp01], requested by [DDSApp03]. - The communication services comprise the following (names are arbitrary):

[DDSApp01], [DDSApp02], [DDSApp03] are started when the machine state for [ECU1] and [ECU2]

**ID** STS\_DDS\_00001 **State** Draft

**Test Objective** To verify the service discovery using DDS binding.

Communication Management

• DDSService01: **–** Event\_A **–** Event\_B • DDSService02: **–** Event\_C

• DdsServiceInterfaceDeployment Note: The service and event names are arbitrary. **Summary** [DDSApp01] and [DDSApp02] are on [ECU1], [DDSApp03] is on [ECU2].

> [DDSApp01] offers the service [DDSService01]. [DDSApp02] requests for [DDSService01].

[DDSApp03] requests for [DDSService02].

[DDSApp03] requests for [DDSService02].

[DDSApp02] requests for [DDSService02].

- Both the ECUs are in machine state Parking.

**Test Steps Pass Criteria**

Connection is established between [DDSApp01] and [DDSApp02].

Connection is established between [DDSApp01] and [DDSApp03].

[DDSApp01] stops offering the service [DDSService01] and offers [DDSService02].

Note: All the steps will be triggered by DDSTester and the result will be sent back to it.

5

40 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Connection is not established as service is not available.

Connection is not established as service is not available. [DDSApp01] stops offering the service [DDSService02].

- Service:

- Deployment:

changes to Driving.

**Pre-conditions** - [DDSTester] is connected to both ECU.

**Main Test Execution**

**Post-conditions** [DDSTester] is disconnected from both ECUs.

Machine state on [ECU1] and [ECU2]

handle for service [DDSService01] should be received by [DDSApp02].

handle for service [DDSService02] should be received by [DDSApp03].

changed to Driving.

4

**Step 3** [DDSApp02] request for the service [DDSService01]. Service discovery callback with a

**Step 7** [DDSApp03] request for the service [DDSService02]. Service discovery callback with a

<span id="page-40-0"></span>**4.4.2 [STS\_DDS\_00002] Event communication using DDS binding (event**

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00103], [RS\_CM\_00104], [RS\_CM\_00105],

[DDSApp01], [DDSApp02] and [DDSApp03] are started when the machine state for [ECU1] and

5

[DDSApp01] offers the service [DDSService01] and [DDSApp02] request for the same.

5

41 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 4** [DDSApp03] request for the service [DDSService02]. Service not available.

**Step 8** [DDSApp02] request for the service [DDSService01]. Service not available.

**Test Objective** To verify the event communication using DDS deployment (event based). **ID** STS\_DDS\_00002 **State** Draft

[RS\_CM\_00106], [RS\_CM\_00201], [RS\_CM\_00203]

• DdsServiceInterfaceDeployment.

• DdsProvidedServiceInstance • DdsRequiredServiceInstance Note: The service and event names are arbitrary. **Summary** [DDSApp01] and [DDSApp02] are on [ECU1] and [DDSApp03] is on [ECU2].

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

- [DDSService01] is offered by [DDSApp01], requested by [DDSApp02]. - [DDSService02] is offered by [DDSApp01], requested by [DDSApp03].

**Step 1** [DDSTester] request the machine state change to Driving

on [ECU1] and [ECU2].

**Step 2** [DDSApp01] offer the service [DDSService01].

**Step 5** [DDSApp01] Stop offer service [DDSService01]. **Step 6** [DDSApp01] offer service [DDSService02].

**Step 9** [DDSApp01] Stop offer service [DDSService02].

Communication Management

• DDSService01: **–** Event\_A **–** Event\_B • DDSService02: **–** Event\_C

[ECU2] changes to Driving.

- Service:

- Deployment:

- Instance:

**based).**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Machine state on [ECU1] and [ECU2]

handle for service [DDSService01] should be received by [DDSApp02].

[DDSApp02] should receive the status

should get triggered for Event\_A in [DDSApp02] with data sent by

should get triggered for Event\_B in [DDSApp02] with data sent by

[DDSApp02] should receive the status

handle for service [DDSService02] should be received by [DDSApp03].

changed to Driving.

as KSubscribed.

[DDSApp01].

[DDSApp01].

as kNotSubscribed.

4

[DDSApp01] stop offering the [DDSService01] and offer [DDSService02].

**Step 3** [DDSApp02] request for the service [DDSService01]. Service discovery callback with a

**Step 7** [DDSApp01] send the Event\_A. Registered EventReceiveHandler

**Step 8** [DDSApp01] send the Event\_B. Registered EventReceiveHandler

**Step 13** [DDSApp03] request for the service [DDSService02]. Service discovery callback with a

5

42 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[DDSApp03] requests and subscribes for [DDSService02].

[DDSApp01] stops offering the service [DDSService02].

- Both the ECUs are in machine state Parking.

**Test Steps Pass Criteria**

[DDSApp02] subscribes for [DDSService01].

[DDSApp01] sends the Event\_A.

[DDSApp01] sends the Event\_B.

[DDSApp01] sends the Event\_C.

[DDSApp01].

[DDSApp01].

[DDSApp01].

**Pre-conditions** - [DDSTester] is connected to both ECU.

**Main Test Execution**

**Post-conditions** [DDSTester] is disconnected from both ECUs.

on [ECU1] and [ECU2].

**Step 2** [DDSApp01] offer the service [DDSService01].

**Step 4** [DDSApp02] registers the EventReceiveHandler for Event\_A and Event\_B.

[DDSService01].

[DDSService01].

Event\_C.

**Step 5** [DDSApp02] subscribe for the service [DDSService01]. **Step 6** [DDSApp02] Monitor state of subscription over service

**Step 9** [DDSApp02] Unsubscribe for the service [DDSService01]. **Step 10** [DDSApp02] Monitor state of subscription over service

**Step 11** [DDSApp01] stop offering the service [DDSService01].

**Step 12** [DDSApp01] offer the service [DDSService02].

**Step 14** [DDSApp03] register the EventReceiveHandler for

**Step 15** [DDSApp03] subscribe for the service [DDSService02].

**Step 1** [DDSTester] request the machine state change to Driving

4

[DDSApp02] registered EventReceiveHandler for Event\_A gets triggered with the data sent by

[DDSApp02] registered EventReceiveHandler for Event\_B gets triggered with the data sent by

[DDSApp03] registered EventReceiveHandler for Event\_C gets triggered with the data sent by

Note: All the steps will be triggered by DDSTester and the result will be sent back to it.

should get triggered for Event\_C in [DDSApp03] with data sent by

[DDSApp01].

4 **Step 16** [DDSApp01] send the Event\_C. Registered EventReceiveHandler

[RS\_CM\_00216], [RS\_CM\_00217], [RS\_CM\_00218], [RS\_CM\_00219], [RS\_CM\_00220],

- [DDSService03] is offered by [DDSApp01], requested by [DDSApp02] and [DDSApp03].

[DDSApp01], [DDSApp02] and [DDSApp03] are started when the machine state for [ECU1] and

[DDSApp02] gets the value of Field\_A and receives the initial value over service [DDSService03].

[DDSApp03] gets the value of Field\_A and receives the value sent in set call of Field\_A.

Note: All the steps will be triggered by DDSTester and the result will be sent back to it.

5

43 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 17** [DDSApp01] stop offering the service [DDSService02].

**Test Objective** To verify the Field communication using DDS binding.

Communication Management

• DDSService03:

[ECU2] changes to Driving.

**Pre-conditions** - [DDSTester] is connected to both ECU.

**Post-conditions** [DDSTester] is disconnected from both ECUs.

- Service:

- Deployment:

- Instance:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**ID** STS\_DDS\_00003 **State** Draft

[RS\_CM\_00221], [RS\_CM\_00226], [RS\_CM\_00227]

• DdsServiceInterfaceDeployment.

[DDSApp01] offers the service [DDSService03].

[DDSApp01] updates the Field\_A value.

[DDSApp03] subscribe for [DDSService03]. [DDSApp01] updates the Field\_A value.

- Both the ECUs are in machine state Parking.

[DDSApp02] subscribes for the service [DDSService03].

• DdsProvidedServiceInstance • DdsRequiredServiceInstance Note: The service and Field names are arbitrary. **Summary** [DDSApp01] and [DDSApp02] are on [ECU1] and [DDSApp03] is on [ECU2].

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

**–** Field\_A - Notifier, Setter and Getter

[DDSApp02] and [DDSApp03] requests for the service [DDSService03].

[DDSApp02] sets the value of Field\_A over service [DDSService03].

[DDSApp02] receives the notification with the updated field value.

[DDSApp03] sets the value of Field\_A over the service [DDSService03].

<span id="page-42-0"></span>**4.4.3 [STS\_DDS\_00003] Field communication using DDS binding.**

Machine state on [ECU1] and [ECU2]

handle for service [DDSService03] should be received by [DDSApp02].

handle for service [DDSService03] should be received by [DDSApp03].

[DDSApp02] should receive the initial

[DDSApp02] should receive the return value with the data sent in set call of

notification with updated value of

[DDSApp03] should receive the updated value of Field\_A.

receive the notification with updated

[DDSApp03] should receive the return value and [DDSApp02] should receive the notification with the data sent in Set

changed to Driving.

value of Field\_A.

value of Field\_A.

call of Field\_A.

Field\_A.

Field\_A.

4

**Step 4** [DDSApp02] request for the service [DDSService03]. Service discovery callback with a

**Step 5** [DDSApp03] request for the service [DDSService03]. Service discovery callback with a

**Step 9** [DDSApp01] update the value of Field\_A. [DDSApp02] should receive the

**Step 12** [DDSApp01] update the value of Field\_A. [DDSApp02] and [DDSApp03] should

[RS\_CM\_00211], [RS\_CM\_00212], [RS\_CM\_00213], [RS\_CM\_00225], [RS\_CM\_00214],

- [DDSService04] is offered by [DDSApp01], requested by [DDSApp02]. - [DDSService05] is offered

5

<span id="page-43-0"></span>**4.4.4 [STS\_DDS\_00004] Method communication using DDS binding.**

STC\_CM\_00001 in [Test configurations Communication Management](#page-15-2)

5

44 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

**Step 1** [DDSTester] request the machine state change to Driving

**Step 2** [DDSApp01] register the GetHandler and SetHandler for

**Step 3** [DDSApp01] initialize the Field\_A and offer the service

**Step 6** [DDSApp02] subscribe for the service [DDSService03]. **Step 7** [DDSApp02] get the value of Field\_A over the service

**Step 8** [DDSApp02] set the value of Field\_A over the service

**Step 10** [DDSApp03] get the value of Field\_A over the service

**Step 11** [DDSApp03] subscribe for the service [DDSService03].

**Test Objective** To verify the Method communication using DDS binding.

Communication Management

• DDSService04:

[RS\_CM\_00215]

- Service:

**ID** STS\_DDS\_00004 **State** Draft

by [DDSApp01], requested by [DDSApp03].

**Step 13** [DDSApp03] set the value of Field\_A over service [DDSService03].

on [ECU1] and [ECU2].

Field\_A.

[DDSService03].

[DDSService03].

[DDSService03].

[DDSService03].

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Machine state on [ECU1] and [ECU2]

handle for service [DDSService04] should be received by [DDSApp02].

[DDSApp02] should receive the return data from the Method\_A over the service [DDSService04].

[DDSApp02] should receive the return data from the Method\_B over the service [DDSService04].

handle for service [DDSService05] should be received by [DDSApp03].

[DDSApp01] Method\_D should get

invoked with input data.

[DDSApp02] should receive the return data from the Method\_C over the service [DDSService05].

changed to Driving.

4

**–** Method\_A **–** Method\_B

**–** Method\_C

**–** Method\_D - fire & forget

• DdsServiceInterfaceDeployment.

Note: The service and Method names are arbitrary. **Summary** [DDSApp01] and [DDSApp02] are on [ECU1] and [DDSApp03] is on [ECU2].

• DdsProvidedServiceInstance • DdsRequiredServiceInstance

• DDSService05:

[ECU2] changes to Driving.

[DDSApp02] requests for the same.

[DDSApp03] requests for the same.

[DDSApp03] calls the Method\_D.

**Step 1** [DDSTester] request the machine state change to Driving

**Step 4** [DDSApp02] receive the data synchronously by calling the Method\_A over the service [DDSService04].

**Step 5** [DDSApp02] receive the data synchronously by calling the Method\_B over the service [DDSService04].

**Step 8** [DDSApp03] receive the data asynchronously by calling

the Method\_C over the service [DDSService05].

- Both the ECUs are in machine state Parking.

**Test Steps Pass Criteria**

**Step 3** [DDSApp02] request for the service [DDSService04]. Service discovery callback with a

**Step 7** [DDSApp03] request for the service [DDSService05]. Service discovery callback with a

5

45 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Pre-conditions** - [DDSTester] is connected to both ECU.

**Main Test Execution**

**Post-conditions** [DDSTester] is disconnected from both ECUs.

on [ECU1] and [ECU2].

**Step 2** [DDSApp01] offer the service [DDSService04].

**Step 6** [DDSApp01] offer the service [DDSService05].

**Step 9** [DDSApp03] call the Method\_D over the service [DDSService05].

- Deployment:

- Instance:

4

[DDSApp01], [DDSApp02] and [DDSApp03] are started when the machine state for [ECU1] and

[DDSApp01] offers the service [DDSService04] with MethodCallProcessingMode as kPoll and

[DDSApp02] calls the Method\_A and receives the data synchronously from [DDSApp01]. [DDSApp02] calls the Method\_B and receives the data synchronously from [DDSApp01]. [DDSApp01] offers the service [DDSService05] with MethodCallProcessingMode as kEvent and

[DDSApp03] calls the Method\_C and receives the data asynchronously from [DDSApp01].

Note: All the steps will be triggered by DDSTester and the result will be sent back to it.

4

46 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 10** [DDSApp01] stop offering the service [DDSService04] and

[DDSService05].

<span id="page-46-0"></span>**5 Test configuration and test steps for Execution**

**Figure 5.1: Illustration of test setup for Execution Management.**

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

The communication between Exec Tester and the applications on the ECU may take

47 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Management**

<span id="page-46-2"></span>**5.1.1 Test configurations**

<span id="page-46-3"></span>**5.1.1.1 STC\_EMO\_00001**

**Configuration ID** STC\_EMO\_00001

**ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

[EMOApp03], [EMOApp04] and [EMOApp05].

The Exec Tester is supposed to check the pass criteria.

**Description** Standard Jenkins server for Execution Management test

<span id="page-46-1"></span>**5.1 Test System**

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

The communication between Exec Tester and the applications on the ECU may take

48 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Description** Standard Jenkins server for Execution Management test

[EMOApp03], [EMOApp04], [EMOApp05] and [EMOApp06].

The Exec Tester is supposed to check the pass criteria.

**5.1.1.1.1 Machine Manifest**

**5.1.1.1.2 Application Manifest**

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

<span id="page-47-0"></span>**5.1.1.2 STC\_EMO\_00002**

**Configuration ID** STC\_EMO\_00002

**ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**Machine States**

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

*Off Running Fallback*

*Diag Off On*

*Activate*

DeterministicClient cycleTimeValue *CycleTimeValue1*

executionDependency [EMOApp02].*Running*

executionDependency [EMOApp03].*Running*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig functionGroup [FG2].*Activate*

**Description** Standard Jenkins server for Execution Management test

Process ModeDependentStartupConfig functionGroup [FG2].*On* and [FG2].*Activate*

49 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**5.1.1.2.1 Machine Manifest**

**5.1.1.2.2 Application Manifest**

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

**Application Name EMOApp06**

<span id="page-48-0"></span>**5.1.1.3 STC\_EMO\_00003**

**Configuration ID** STC\_EMO\_00003

**ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**Machine States**

**Function Groups**

**FG1**

**FG2**

enterTimeoutValue *EnterTimeValue1*

enterTimeoutValue *EnterTimeValue2*

Timeout exitTimeoutValue *ExitTimeValue1*

Timeout exitTimeoutValue *ExitTimeValue2*

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

The communication between Exec Tester and the applications on the ECU may take

place over the Diagnostics functional cluster in form of diagnostic messages.

state MachineState *Driving*

state MachineState *Parking*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Parking*

Process ModeDependentStartupConfig machineMode *Parking*

Process shallRunOn ProcessorCore CoreId 1 and 2

5

50 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

timeout EnterExit

timeout EnterExit

[EMOApp03], [EMOApp04] and [EMOApp05].

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

**5.1.1.3.2 Application Manifest**

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

**Application Name EMOApp02**

**5.1.1.3.3 ProcessToMachineMapping**

**5.1.1.3.1 Machine Manifest**

**Machine States**

**PerStateTimeout**

PerStateTimeout1

PerStateTimeout2

The Exec Tester is supposed to check the pass criteria.

4

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

The communication between Exec Tester and the applications on the ECU may take

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

*Activate*

memUsage *MEMLIM1*

*Off On*

5

51 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

Process shallRunOn ProcessorCore CoreId 1 and 2

Process shallRunOn ProcessorCore CoreId 3 and 4

Process shallRunOn ProcessorCore CoreId 3 and 4

**Description** Standard Jenkins server for Execution Management test

The Exec Tester is supposed to check the pass criteria.

**ResourceGroup1** cpuUsage *CPULIM1*

**ResourceGroup2** cpuUsage *CPULIM2*

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

<span id="page-50-0"></span>**5.1.1.4 STC\_EMO\_00004**

**Configuration ID** STC\_EMO\_00004

[EMOApp03] and [EMOApp04].

**5.1.1.4.1 Machine Manifest**

**Machine States**

**Function Groups**

**OsModuleInstantiation ResourceGroups**

**FG1**

**ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

4

**5.1.1.4.2 Application Manifest**

Process ModeDependentStartupConfig

Process ModeDependentStartupConfig

Process ModeDependentStartupConfig

Process1 ModeDependentStartupConfig

Process2 ModeDependentStartupConfig

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

memUsage *MEMLIM2*

machineMode *Driving*

machineMode *Driving*

functionGroup [FG1].*On*

functionGroup [FG1].*On*

functionGroup [FG2].*On*

schedulingPriority 2

startupConfig

52 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

schedulingPolicy *schedulingPolicyFifo*

schedulingPriority 3

schedulingPriority 0

schedulingPriority 4

schedulingPriority 1

startupConfig

schedulingPolicy *schedulingPolicyRoundRobin*

executionDependency [EMOApp02].*Running* schedulingPolicy *schedulingPolicyOther*

schedulingPolicy *schedulingPolicyFifo*

schedulingPolicy *schedulingPolicyRoundRobin*

environmentVariable Key : APP\_PATH Value : /home/user1

environmentVariable Key : APP\_PATH Value : /home/user2

optionArgument : inputfile\_2 CommandLineOptionKindEnum : commandLineLongForm optionName : filename

startupOption

optionArgument : inputfile\_1 CommandLineOptionKindEnum : commandLineLongForm optionName : filename

startupOption

**5.1.1.4.3 Process Configuration**

<span id="page-52-0"></span>**5.1.1.5 STC\_EMO\_00005**

**Configuration ID** STC\_EMO\_00005

**5.1.1.5.1 Application Manifest**

Process1 ModeDependentStartupConfig

Process2 ModeDependentStartupConfig

**Application Name EMOApp02**

**ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**Process Name Executable Reference** *EMOApp02Process EMOApp02Exec EMOApp03Process EMOApp03Exec EMOApp04Process EMOApp04Exec EMOApp05Process1 EMOApp05Exec EMOApp05Process2 EMOApp05Exec*

**Description** Standard Jenkins server for Execution Management test

The Exec Tester is supposed to check the pass criteria.

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02]

The communication between Exec Tester and the applications on the ECU may take

53 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

functionGroup [FG1].*On* cycleTimeValue *TimeVal1*

numberOfWorkers 2 functionGroup [FG2].*On* cycleTimeValue *TimeVal1*

numberOfWorkers 2

place over the Diagnostics functional cluster in form of diagnostic messages.

**5.1.1.5.2 Process Configuration**

<span id="page-53-0"></span>**5.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

Manager.

**Process Name Executable Reference** *EMOApp02Process1 EMOApp02Exec EMOApp02Process2 EMOApp02Exec*

<span id="page-53-1"></span>**5.2.1 [STS\_EMO\_00001] Startup of applications with change of machine state.**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State and that applications associated with the new Machine State are started.

• Machine State Driving, in which all System Test Applications [EMOApp02], [EMOApp03],

A change of Machine State from *Startup* to *Parking* is requested and it is verified that [EMOApp02],

A change of Machine State from *Parking* to *Driving* is requested and the startup of the applications [EMOApp02], [EMOApp03], [EMOApp04] and [EMOApp05] associated with this Machine State is verified.

**ID** STS\_EMO\_00001 **State** Draft

[RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

[EMOApp04] and [EMOApp05] shall start is defined.

[EMOApp03], [EMOApp04] and [EMOApp05] are not started.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Parking* for ECU2.

**Test Steps Pass Criteria**

Request for change of Machine State to *Parking* from Execution

5

54 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Software components on ECU2 are initialized.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Query execution status of [EMOApp02].

Query execution status of [EMOApp03].

Execution Management

[STC\\_EMO\\_00001](#page-46-3)

**Summary** When initialized the system state is *Startup*.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Parking*.

[EMOApp02] is not executed.

[EMOApp03] is not executed.

4

<span id="page-54-0"></span>**5.2.2 [STS\_EMO\_00002] Shutdown of applications with change of machine**

- Machine State Driving, in which all System Test Applications [EMOApp02], [EMOApp03], [EMOApp04]

**Summary** A change of Machine State from *Driving* to *Shutdown* is requested and the Shutdown of the applications

5

55 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[EMOApp02], [EMOApp03], [EMOApp04] and [EMOApp05] is verified by logging the messages at the

**Test Objective** Verification, that the execution management functional cluster executes a well-defined shutdown sequence for all configured and running applications, When shut-down is initiated

**ID** STS\_EMO\_00002 **State** Draft

[RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

and [EMOApp05] shall start is defined. - ECU ID for ECU2 is set to ECU2

- [EMOApp02] has LT Application ID APPID2. - Context ID for [EMOApp02] is set to CTX2 - [EMOApp03] has LT Application ID APPID3. - Context ID for [EMOApp03] is set to CTX3 - [EMOApp04] has LT Application ID APPID4. - Context ID for [EMOApp04] is set to CTX4 - [EMOApp05] has LT Application ID APPID5. - Context ID for [EMOApp05] is set to CTX5

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Manager.

**state to Shutdown**

Execution Management

[STC\\_EMO\\_00001](#page-46-3)

termination of application.

**Step 8** [SM]

Query execution status of [EMOApp04].

Query execution status of [EMOApp05].

Query execution status of [EMOApp02].

Query execution status of [EMOApp03].

Query execution status of [EMOApp04].

Query execution status of [EMOApp05].

Request change of Machine State to *Driving* for ECU2.

Request for change of Machine State to *Driving* from Execution

AUTOSAR AP R21-11

[EMOApp04] is not executed.

[EMOApp05] is not executed.

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] is executed.

[EMOApp03] is executed.

[EMOApp04] is executed.

[EMOApp05] is executed.

4

- Applications [EMOApp02], [EMOApp03], [EMOApp04] and [EMOApp05] are registered for logging and

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Postconditions**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

Manager.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Shutdown* for ECU2.

Observe the log for applications [EMOApp02], [EMOApp03],

**Test Steps Pass Criteria**

Request for change of Machine State to *Shutdown* from Execution

<span id="page-55-0"></span>**5.2.3 [STS\_EMO\_00003] Ordered Startup and Shutdown of Executables based**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State

5

56 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

with other processes. Also to verify the ordered shutdown of the processes.

**ID** STS\_EMO\_00003 **State** Draft

[RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

and that applications associated with the new Machine State are started considering the dependency

- ECU2 is in Machine State Driving. - Operating system on ECU2 has booted.

default log level is set to Verbose.

[EMOApp04] and [EMOApp05]

**on the dependency with other processes**

Execution Management

[STC\\_EMO\\_00002](#page-47-0)

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Shutdown*.

Message with context ID CTX2 and application ID APPID2 is received which is logged at [EMOApp02] application

Message with context ID CTX3 and application ID APPID3 is received which is logged at [EMOApp03] application

Message with context ID CTX4 and application ID APPID4 is received which is logged at [EMOApp04] application

Message with context ID CTX5 and application ID APPID5 is received which is logged at [EMOApp05] application

termination

termination

termination

termination

4

- Machine State *Driving*, in which System Test Applications [EMOApp02], [EMOApp03] and [EMOApp04] shall start is defined. Dependency with other process is configured as mentioned in section 5.2.1.2.2

A change of Machine State from *Startup* to *Driving* is requested and the startup of the applications [EMOApp02], [EMOApp03] and [EMOApp04] associated with this Machine State are verified in the order of [EMOApp02], [EMOApp03] and [EMOApp04] by logging the messages at the Start of application

A change of Machine State from *Driving* to *Parking* is requested and the termination of the applications [EMOApp02], [EMOApp03] and [EMOApp04] is verified in the order of [EMOApp04], [EMOApp03] and

[EMOApp02] by logging the messages at the termination of application processes.

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

Manager.

Application Manifest.

**Summary** When initialized the system state is *Startup*.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Observe the log for applications [EMOApp02]

Observe the log for applications [EMOApp03]

Observe the log for applications [EMOApp04]

Request change of Machine State to *Shutdown* for ECU2.

5

57 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

- ECU2 is in Machine State *Startup*. - Function Group State for [FG2] is *Off*. - Operating system on ECU2 has booted.

processes.

- ECU ID for ECU2 is set to *ECU2*

- [EMOApp02] has LT Application ID *APPID2* - Context ID for [EMOApp02] is set to *CTX2* - [EMOApp03] has LT Application ID *APPID3* - Context ID for [EMOApp03] is set to *CTX3* - [EMOApp04] has LT Application ID *APPID4* - Context ID for [EMOApp04] is set to *CTX4* - [EMOApp05] has LT Application ID *APPID5* - Context ID for [EMOApp05] is set to *CTX5* - [EMOApp06] has LT Application ID *APPID6* - Context ID for [EMOApp06] is set to *CTX6*

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [EMOApp02] application startup

Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [EMOApp03] application startup

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [EMOApp04] application startup

termination

termination

termination

4

<span id="page-57-0"></span>**5.2.4 [STS\_EMO\_00004] Startup of applications with change of Function Group**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Function Group State and that Applications associated with the new Function Group State are started.

- Function Group State *Activate* and Function Group State *On* of [FG2] in which System Test Application

- Function Group State *Activate* of [FG2] in which System Test Application [EMOApp06] shall start is

A change of Function Group State of [FG2] to *On* is requested and the startup of the application

5

58 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

A change of Function Group State of [FG2] to *Activate* is requested and the startup of [EMOApp06]

**ID** STS\_EMO\_00004 **State** Draft

[RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

[EMOApp05] associated with this Function Group State is verified.

associated with this Function Group State is verified.

TCP connection between Exec Tester and ECU2 is closed.

- Software components on ECU2 are initialized.

Execution Management

[STC\\_EMO\\_00002](#page-47-0)

defined

[EMOApp05] shall start is defined.

**Summary** When initialized the Function Group State of [FG2] is *Off*.

- Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Request for change of Machine State to *Parking* from Execution

Observe the log for applications [EMOApp04]

Observe the log for applications [EMOApp03]

Observe the log for applications [EMOApp02]

**Step 7** [SM]

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**state**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

Manager.

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Parking*.

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [EMOApp04] application

Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [EMOApp03] application

Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [EMOApp02] application

4

**Test Steps Pass Criteria**

Request for change of Function Group State [FG2] to *On* from

Request change of Function Group State [FG2] to *Activate*.

Request for change of Function Group State [FG2] to *Activate* from

<span id="page-58-0"></span>**5.2.5 [STS\_EMO\_00005] Execution Management shall prevent Processes from**

- Machine State Driving, in which all System Test Applications [EMOApp02] and [EMOApp03] shall start is defined and Machine State Parking in which Applications [EMOApp04] and [EMOApp05] shall start is

Create or fork a Process from [EMOApp02] Process and verify that no child Processes are created from

Execute [EMOApp05] Process from [EMOApp03] Process and verify that the [EMOApp05] Process is not

- Each of the Applications [EMOApp02], [EMOApp03], [EMOApp04] and [EMOApp05] have one

**Summary** A change of Machine State from *Startup* to *Driving* is requested. Start of [EMOApp02] and [EMOApp03]

5

59 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that the execution management shall prevent Processes from directly starting other

[RS\_EM\_00009], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

**ID** STS\_EMO\_00005 **State** Draft

Request change of Function Group State [FG2] to *On*.

Query execution status of [EMOApp05].

Query execution status of [EMOApp06].

**directly starting other Processes**

Processes

Execution Management

[STC\\_EMO\\_00003](#page-48-0)

Executable invoked by a Process

invoked from [EMOApp03] Process.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

[EMOApp02] Process.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Processes from Execution Manager is checked.

- Software components on ECU2 are initialized.

defined.

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 6** [Exec Tester]

Execution Manager.

Execution Manager.

**Step 2** [SM]

**Step 5** [SM]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

AUTOSAR AP R21-11

Function Group State [FG2] for ECU2 is changed to *On*.

Function Group State [FG2] for ECU2 is changed to *Activate*.

[EMOApp06] is executed.

[EMOApp05] is executed.

4

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to Driving for ECU2.

Fork or create a Process from [EMOApp02]

Get the Process ID of the Execution Manager

Get the Process ID of [EMOApp02] Process

Get the Parent Process ID of [EMOApp02] Process

Get the Child Processes of Process ID *APPID2*

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

**Step 3** Query execution status of [EMOApp02] [EMOApp02] Process is

**Step 9** Query execution status of [EMOApp03] [EMOApp03] Process is

<span id="page-59-0"></span>**5.2.6 [STS\_EMO\_00006] Execution Management shall create one POSIX pro-**

**scheduling policy and priority configured in the Execution Manifest**

[RS\_EM\_00002], [RS\_EM\_00009], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

5

60 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that the one POSIX process is created for each Executable instance configured and the

**ID** STS\_EMO\_00006 **State** Draft

Execution Management

[STC\\_EMO\\_00004](#page-50-0)

**cess for each Executable instance and shall launch the process with the**

scheduling policy and priority for the process is assigned as specified in the Execution Manifest.

Execute or Invoke [EMOApp05] Process from [EMOApp03] Process

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 4** [EMOApp02]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 8** [Exec Tester]

**Step 10** [EMOApp03]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment** Manager.

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

Received the Process ID of Execution Manager.

Received the Process ID of [EMOApp02] Process

The Parent Process ID of [EMOApp02] Process is received as *EXMPID*

No child Processes of [EMOApp02] Process shall be

[EMOApp05] Process is not

executed

*EXMPID*

*APPID2*

received.

executed

executed

4

is defined with [EMOApp03].Process having dependency on [EMOApp02].Process

scheduling policy as schedulingPolicyFifo and scheduling priority 4.

**Summary** A change of Machine State from Startup to Driving is requested.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to Driving for ECU2.

Query execution status of [EMOApp02] Process

Get the Process ID of the Execution Manager

Get the Process ID of the [EMOApp02] Process

Get the scheduling policy of [EMOApp02] Process

Get the scheduling priority of [EMOApp02] Process

5

61 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Get the Process ID of the [EMOApp03] Process

Get the Parent Process ID of [EMOApp03]

Get the Parent Process ID of [EMOApp02]

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

respectively for [EMOApp02].Process and schedulingPolicyOther and 0 respectively for

- Machine State Driving, in which Processes [EMOApp02].Process and [EMOApp03].Process shall start

The scheduling policy and scheduling priority are configured as schedulingPolicyRoundRobin and 3

- Function Group State On of [FG2] in which Process [EMOApp04].Process shall start is defined with

Start of [EMOApp02].Process from the Execution Manager with the configured scheduling policy (schedulingPolicyRoundRobin) and priority (3) is checked. Start of [EMOApp03].Process from the Execution Manager with the configured scheduling policy (schedulingPolicyOther) and priority (0) is checked after the start of [EMOApp02].Process, since [EMOApp03].Process has dependency on

A change of Function Group State of [FG1] to On is requested and the startup of the Process [EMOApp04].Process is verified with the configured scheduling policy (schedulingPolicyFifo) and

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

Manager.

[EMOApp03].Process

[EMOApp02].Process

scheduling priority (4). **Pre-conditions** - Exec Tester is connected to ECU2 via TCP. AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

Received the Process ID of Execution Manager.

Received the Process ID of [EMOApp02] Process.

The Parent Process ID of [EMOApp02] is received as

Scheduling policy is received as

Scheduling priority is received

Received the Process ID of [EMOApp03] Process.

The Parent Process ID of [EMOApp03] is received as

executed

*EXMPID*

*APPID2*

*EXMPID*

as 3

*APPID3*

*EXMPID*

SCHED\_RR

SCHED\_OTHER

as 0

*APPID4*

*EXMPID*

as 4

SCHED\_FIFO

4

<span id="page-61-0"></span>**5.2.7 [STS\_EMO\_00007] Execution Management shall support multiple instan-**

**Test Objective** Verification that Execution Management shall support multiple instantiation of Executable from different

[RS\_EM\_00010], [RS\_EM\_00002], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

Function Group State *On* of [FG1] in which Process [EMOApp05].Process1 shall start is defined with

Function Group State *On* of [FG1] in which Process [EMOApp05].Process2 shall start is defined with

5

62 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5

**tiation of Executable with different startup parameters from different Pro-**

Get the scheduling policy of [EMOApp03] Process

Get the scheduling priority of [EMOApp02] Process

Request change of Function Group State [FG2] to *On*.

Get the Process ID of the [EMOApp04] Process

Get the scheduling policy of [EMOApp04] Process

Get the scheduling priority of [EMOApp04] Process

POSIX processes with different startup parameters. **ID** STS\_EMO\_00007 **State** Draft

schedulingPolicy : schedulingPolicyRoundRobin

Environment Variable : APP\_PATH = /home/user1

StartupOption : filename = inputfile\_1

Execution Management

[STC\\_EMO\\_00004](#page-50-0)

following StartupConfig

schedulingPriority : 1

following StartupConfig

Get the Parent Process ID of [EMOApp04]

Request for change of Function Group State [FG2] to *On* from

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

**Step 14** [Exec Tester]

**Step 15** [Exec Tester]

**Step 16** [Exec Tester]

**Step 17** [Exec Tester]

**Step 18** [Exec Tester]

**cesses**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Execution Manager.

**Step 13** [SM]

AUTOSAR AP R21-11

Scheduling policy is received as

Scheduling priority is received

Function Group State [FG2] for ECU2 is changed to *On*.

Received the Process ID of [EMOApp04] Process.

The Parent Process ID of [EMOApp04] is received as

Scheduling policy is received as

Scheduling priority is received

4

A change of Function Group State of [FG2] to *On* is requested. startup of the Process

It is verified that the same Executable *EMOApp05Exec* is invoked from both the Processes

[EMOApp05].Process1 and [EMOApp05].Process2 with different startup parameters as specified below:

Note: *EMOApp05Exec* shall invoke a main program with 3 arguments which specifies argument count,

schedulingPolicy : schedulingPolicyFifo

StartupOption : filename = inputfile\_2

[EMOApp05].Process1 is verified

[EMOApp05].Process2 is verified

argument : filename = inputfile\_1

argument : filename = inputfile\_2

argument list and environment list.

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

scheduling policy : schedulingPolicyFifo

[EMOApp05].Process1

scheduling priority : 1

[EMOApp05].Process2

scheduling priority : 2

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Execution Manager

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

Environment Variable : APP\_PATH = /home/user2

scheduling policy : schedulingPolicyRoundRobin

environment variable : APP\_PATH = /home/user1

environment variable : APP\_PATH = /home/user2

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Function Group State [FG1] to *On*.

Query execution status of [EMOApp05].Process1

Get the Process ID of the [EMOApp05].Process1

Get the scheduling policy of [EMOApp05].Process1

Get the scheduling priority of [EMOApp05].Process1

5

63 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Request for change of Function Group State [FG1] to *On* from

**Summary** A change of Function Group State of [FG1] to *On* is requested. startup of the Process

schedulingPriority : 2

4

AUTOSAR AP R21-11

Function Group State [FG1] for ECU2 is changed to *On*.

[EMOApp05].Process1 is

Received the Process ID of [EMOApp05].Process1

Scheduling policy is received as

Scheduling priority is received

executed

*APPID5*

as 1

SCHED\_RR

SCHED\_RR

received is

/home/user1

executed

*APPID5*

as 2

received is

/home/user2

SCHED\_FIFO

4

**Step 7** [EMOApp05].Process1

**Step 9** [EMOApp05].Process1

**Step 8** [Exec Tester]

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 13** [Exec Tester]

**Step 14** [Exec Tester]

**Step 15** [Exec Tester]

**Step 16** [Exec Tester]

**Step 18** [Exec Tester]

**Step 20** [Exec Tester]

**Step 17** [EMOApp05].Process2

**Step 19** [EMOApp05].Process1

**Step 12** [SM]

Read the arguments

Execution Manager

Read the arguments

Get the arguments of [EMOApp05].Process1

Get the environment variables of [EMOApp05].Process1

Request change of Function Group State [FG2] to *On*.

Query execution status of [EMOApp05].Process2

Get the Process ID of the [EMOApp05].Process2

Get the scheduling policy of [EMOApp05].Process2

Get the scheduling priority of [EMOApp05].Process2

Get the environment variables of [EMOApp05].Process2

**ID** STS\_EMO\_00008 **State** Draft

<span id="page-63-0"></span>**5.2.8 [STS\_EMO\_00008] Execution Management shall support self initiated**

**Test Objective** Verification that Execution Management shall support self initiated graceful shutdown of processes.

5

64 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Get the arguments of [EMOApp05].Process2

Read the environment variables

**graceful shutdown of Processes**

Request for change of Function Group State [FG2] to *On* from

Read the environment variables

AUTOSAR AP R21-11

Scheduling policy is received as

Check if only one argument is received and the argument

filename = inputfile\_1

Check if the environment variable APP\_PATH has

Function Group State [FG2] for ECU2 is changed to *On*.

[EMOApp05].Process2 is

Received the Process ID of [EMOApp05].Process2

Scheduling policy is received as

Scheduling priority is received

Check if only one argument is received and the argument

filename = inputfile\_2

Check if the environment variable APP\_PATH has

4

Machine State Driving, in which all System Test Applications [EMOApp02] shall start is defined

Initiate self termination from [EMOApp02] Process and check that Execution Manager supports the self

[RS\_EM\_00011], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

**Summary** A change of Machine State from Startup to Driving is requested. Start of [EMOApp02] Process is

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 7** [Exec Tester]

**Step 5** [EMOApp02] Process

**Step 6** [EMOApp02] Process

Manager.

Execution Management

[STC\\_EMO\\_00003](#page-48-0)

initiated shutdown of Process **Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

> - ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

Get the Process ID of the [EMOApp02] Process1

Report kTerminating state using API

Get the list of currently running process

Exit from [EMOApp02] Process

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

ExecutionClient::ReportExecutionState to Execution Manager

65 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

checked.

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

Received the Process ID of [EMOApp02] Process

Check if *APPID2* does not exist in the list of currently running

executed

*APPID2*

process

<span id="page-65-0"></span>**5.2.9 [STS\_EMO\_00009] Execution Management shall support binding of pro-**

**Test Objective** Verification that the Execution Management shall support the binding of processes and its associated

- Machine State Driving, in which all System Test Applications [EMOApp02], [EMOApp03], [EMOApp04]

Start of [EMOApp02] Process is checked. Also it is checked that [EMOApp02] Process runs on core 1

Assign core 1 to thread created inside [EMOApp02] Process and it is checked that the thread runs in

Assign core 3 to thread created inside [EMOApp02] Process and it is checked that the thread does not

Threads are created inside the [EMOApp02] Process and it is checked that threads are running on core 1

**cesses and its associated threads to specified set of cores**

threads to specific set of cores as specified in the Execution Manifest.

[RS\_EM\_00008], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

- [EMOApp02].Process and [EMOApp03].Process are mapped to cores 1 and 2 - [EMOApp04].Process and [EMOApp05].Process are mapped to cores 3 and 4

**ID** STS\_EMO\_00009 **State** Draft

Execution Management

[STC\\_EMO\\_00003](#page-48-0)

or 2.

core 1.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

and [EMOApp05] shall start is defined

**Summary** A change of Machine State from Startup to Driving is requested.

and 2 as configured in the Execution Manifest.

- Software components on ECU2 are initialized.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

run in core 3, since core 3 is not set for [EMOApp02] Process

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

Get the Process ID of the [EMOApp02] Process1

Get the core in which [EMOApp02] Process is running

Create a thread *APP2ProcThread1* inside the [EMOApp02] Process

5

66 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [EMOApp02] Process

Manager.

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

Received the Process ID of [EMOApp02] Process

Check if the [EMOApp02] Process is running in core 1 or 2

executed

*APPID2*

Check if the thread

Check if the thread

Check if the thread

Check if the thread

core 1 or 2

core 1 or 2

core 1 or 2

core 1

4

Get the core in which the thread *APP2ProcThread1* is running

Get the core in which the thread *APP2ProcThread1* is running

Get the core in which the thread *APP2ProcThread2* is running

Get the core in which the thread *APP2ProcThread2* is running

**ID** STS\_EMO\_00010 **State** Draft

Execution Management

[STC\\_EMO\\_00004](#page-50-0)

*MEMLIM2* respectively

specified in bytes

mapped to *ResourceGroup2*

defined

<span id="page-66-0"></span>**5.2.10 [STS\_EMO\_00010] Execution Management shall support the configuration of OS resource budgets for Process and group of Processes**

**Test Objective** Verification that the execution management shall assign the ResourceGroup to process or group of

[RS\_EM\_00005], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

processes based on the configuration in the Execution Manifest and also to verify that the CPU limit and memory limit assigned to ResourceGroup is based on the configuration in the Execution Manifest.

- Machine State Driving, in which System Test Applications [EMOApp02] and [EMOApp03] shall start is

- [EMOApp02] and [EMOApp03] Process are mapped to *ResourceGroup1* and [EMOApp04] Process is

Hint: CPU limit is specified as percentage of the total CPU capacity on the machine and Memory limit is

- Function Group State On of [FG1] in which [EMOApp04] Process1 shall start is defined

5

67 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- *ResourceGroup1* is configured with CPU limit and Memory limit as *CPULIM1* and *MEMLIM1* respectively. *ResourceGroup2* is configured with CPU limit and Memory limit as *CPULIM2* and

- Two ResourceGroups *ResourceGroup1* and *ResourceGroup2* are configured

Create a thread *APP2ProcThread2* inside the [EMOApp02] Process

Assign core 1 to the thread *APP2ProcThread1*

Assign core 3 to the thread *APP2ProcThread2*

**Step 7** [Exec Tester]

**Step 9** [Exec Tester]

**Step 11** [Exec Tester]

**Step 13** [Exec Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Step 8** [EMOApp02] Process

**Step 10** [EMOApp02] Process

**Step 12** [EMOApp02] Process

AUTOSAR AP R21-11

*APP2ProcThread1* is running in

*APP2ProcThread1* is running in

*APP2ProcThread2* is running in

*APP2ProcThread2* is running in

4

CPU limit and Memory limit are *CPULIM1* and *MEMLIM1* respectively.

CPU limit and Memory limit are *CPULIM2* and *MEMLIM2* respectively.

Start of [EMOApp02] Process is checked. Then start of [EMOApp03] Process is checked Get the Resource Group of [EMOApp02] and [EMOApp03] Process and check if the Resource Group assigned is *ResourceGroup1* Get the CPU and Memory limit of Resource Group *ResourceGroup1* and check if the

A change of Function Group State of [FG1] to On is requested and startup of the [EMOApp04] Process is verified Get the Resource Group of [EMOApp04] Process and check if the Resource Group assigned is *ResourceGroup2*. Get the CPU and Memory limit of Resource Group *ResourceGroup2* and check if the

**Summary** A change of Machine State from *Startup* to *Driving* is requested.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

Get the ResourceGroup of [EMOApp02] Process

Get the ResourceGroup of [EMOApp03] Process

Query execution status of [EMOApp04] Process

Get the ResourceGroup of [EMOApp04] Process

Get the CPU limit of *ResourceGroup2*

Get the Memory limit of *ResourceGroup2*

Request change of Function Group State [FG1] to *On*

Request for change of Function Group State [FG1] to On from

68 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Get the CPU limit of *ResourceGroup1*

Get the Memory limit of *ResourceGroup1*

Query execution status of [EMOApp03]

Execution Manager.

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG1] is *Off* - Operating system on ECU2 has booted.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

**Step 13** [Exec Tester]

**Step 14** [Exec Tester]

**Step 10** [SM]

Manager.

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

CPU limit is received as

Memory limit is received as

ResourceGroup is received as

Function Group State [FG1] for ECU2 is changed to *On*.

ResourceGroup is received as

[EMOApp04] Process is

CPU limit is received as

Memory limit is received as

*ResourceGroup2*

[EMOApp03] Process is

*ResourceGroup1*

*ResourceGroup1*

ResourceGroup is received as

executed

*CPULIM1*

*MEMLIM1*

executed

executed

*CPULIM2*

*MEMLIM2*

[PHM] is started

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

[EMOApp03] Process is

Machine State for ECU2 is changed to *Parking*.

executed

executed

<span id="page-68-0"></span>**5.2.11 [STS\_EMO\_00011] Execution Management shall support recovery ac-**

- Machine State *Driving*, in which System Test Applications [EMOApp02] and [EMOApp03] shall start is

[EMOApp02] Process is not terminated within the configured exitTimeoutValue *ExitTimeVal1* Execution Manager notifies Platform Health Management that timeout is detected for [EMOApp02] Process. Platform Health Management shall trigger Recovery action to restart the Process.

**tions in case an Process deviates from normal behavior**

**Test Objective** Verification that the Execution Manager shall support recovery actions when the Process is not

[RS\_EM\_00013], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

- exitTimeoutValue is configured as *ExitTimeVal1* for Machine State Driving

terminated within the configured exit timeout value. **ID** STS\_EMO\_00011 **State** Draft

- Machine States *Driving* and *Parking* are configured

Start of [EMOApp02] and [EMOApp03] Process is checked A change of Machine State from *Driving* to *Parking* is requested.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

Query execution status of [EMOApp03] Process

Request change of Machine State to *Parking* for ECU2.

Request for change of Machine State to *Parking* from Execution

5

69 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Request for change of Machine State to *Driving* from Execution

**Test Steps Pass Criteria**

**Summary** A change of Machine State from *Startup* to *Driving* is requested.

- Software components on ECU2 are initialized.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Query execution status of [PHM].

Execution Management

[STC\\_EMO\\_00003](#page-48-0)

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

defined

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 1** [Exec Tester]

**Step 2** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [SM]

Manager.

Manager.

**Step 3** [SM]

[EMOApp02] Process is

Operation succeeded

be finished in time

State change request could not

[EMOApp02] Process is not

executed

terminated.

4

After the *ExitTimeVal1* timer expires. Query execution status of

Execution Manager shall notify Platform Health Management about

Request to Execution Manager to Restart the [EMOApp02] Process

Report error to State Manager that the state transition request is not

<span id="page-69-0"></span>**5.2.12 [STS\_EMO\_00012] Only Execution Management shall start Processes**

**Test Objective** Verification that all the processes are started by Execution Manager other than system specific

[RS\_EM\_00009], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103],

- Machine State Driving, in which System Test Applications [EMOApp02] and [EMOApp03] shall start is

- Machine State Parking, in which System Test Applications [EMOApp04] and [EMOApp05] shall start is

Get the parent Process ID of [EMOApp02] and [EMOApp03] Process and check if it is equal to the

Get the parent Process ID of [EMOApp04] and [EMOApp05] Process and check if it is equal to the

5

70 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Check if all the Application Processes which are configred in the Application Manifest files are invoked by

processes directly started by the OS outside of AP. **ID** STS\_EMO\_00012 **State** Draft

**Summary** A change of Machine State from *Startup* to *Driving* is requested.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Process Id of Execution Manager

Process Id of Execution Manager

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Execution Manager **Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Start of [EMOApp02] and [EMOApp03] Process is checked

A change of Machine State from Driving to Parking is requested. Start of [EMOApp04] and [EMOApp05] Process is checked

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [EXM]

**Step 11** [PHM]

**Step 12** [EXM]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

Start *ExitTimeVal1* timer

[EMOApp02] Process

Execution Management

[STC\\_EMO\\_00003](#page-48-0)

defined

defined

timeout

fulfilled

4

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

Request change of Machine State to *Driving* for ECU2.

Get the Process ID of the Execution Manager

Query execution status of [EMOApp02] Process

Query execution status of [EMOApp03] Process

Get the Parent Process ID of [EMOApp02] Process

Get the Parent Process ID of [EMOApp03] Process

Query execution status of [EMOApp04] Process

Query execution status of [EMOApp05] Process

Get the Parent Process ID of [EMOApp04] Process

Get the Parent Process ID of [EMOApp05] Process

71 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Get the Process ID of [EMOApp04] Process

Get the Process ID of [EMOApp05] Process

Request change of Machine State to *Parking* for ECU2.

Request for change of Machine State to *Parking* from Execution

Get the Process ID of [EMOApp02] Process

Get the Process ID of [EMOApp03] Process

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**Step 12** [Exec Tester]

**Step 13** [Exec Tester]

**Step 14** [Exec Tester]

**Step 15** [Exec Tester]

**Step 16** [Exec Tester]

**Step 17** [Exec Tester]

Manager.

**Step 11** [SM]

Manager.

**Step 2** [SM]

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

Received the Process ID of Execution Manager.

[EMOApp02] Process is

[EMOApp03] Process is

Received the Process ID of [EMOApp02] Process

The Parent Process ID of [EMOApp02] Process is received as *EXMPID*

Received the Process ID of [EMOApp03] Process

The Parent Process ID of [EMOApp03] Process is received as *EXMPID*

Machine State for ECU2 is changed to *Parking*.

[EMOApp04] Process is

[EMOApp05] Process is

Received the Process ID of [EMOApp04] Process

The Parent Process ID of [EMOApp04] Process is received as *EXMPID*

Received the Process ID of [EMOApp05] Process

The Parent Process ID of [EMOApp05] Process is received as *EXMPID*

*EXMPID*

executed

executed

*APPID2*

*APPID3*

executed

executed

*APPID4*

*APPID5*

<span id="page-71-0"></span>**5.2.13 [STS\_EMO\_00013] The API provided by Execution Management shall be**

- Machine State Driving, in which System Test Application [EMOApp02] shall start is defined

Create a continuous loop in [EMOApp02] Process. Inside the loop invoke WaitForNextActivation and then invoke DLT log message to log the current time stamp value, if return value of WaitForNextActivation is

Check if the difference in time stamp value between two DLT log messages is *CycleTimeValue1*.

**used by the Processes for cyclic triggering of its activities**

**Test Objective** Verification of the API provided by Execution Management for cyclic triggering of the activities of

[RS\_EM\_00052], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

- cycleTimeValue for [EMOApp02] Process is configured as *CycleTimeValue1*

**ID** STS\_EMO\_00012 **State** Draft

- [EMOApp02] has LT Application ID APPID2 - Context ID for [EMOApp02] is set to CTX2 **Summary** A change of Machine State from *Startup* to *Driving* is requested. Start of [EMOApp02] Process is checked.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

Invoke DeterministicClient::WaitForNextActivation Hint: The call shall be made inside while loop

Start a Continuous While Loop

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

Check if the Process reports ExecutionState kRunning to Execution

5

72 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Processes.

Execution Management

[STC\\_EMO\\_00002](#page-47-0)

kRun.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [EMOApp02]

**Step 5** [EMOApp02]

**Step 6** [EMOApp02]

Manager.

Manager

AUTOSAR AP R21-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

Check if Deterministic-Client::WaitForNextActivation

returns kRun

ExecutionState kRunning is

executed

reported

4

<span id="page-72-0"></span>**5.2.14 [STS\_EMO\_00014] Execution Management shall provide API to the Process to support deterministic redundant execution of the process**

**Test Objective** Verification that the Execution Management shall provide API to the Processes to support deterministic

[RS\_EM\_00052], [RS\_EM\_00053], [RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

- Function Group State On of [FG1] in which Process [EMOApp02].Process1 and Process

**Summary** Create a continuous loop in EMOAPP2Exec which is triggered by [EMOApp02].Process1 and

- Same EMOApp02Exec is invoked from both [EMOApp02].Process1 and [EMOApp02].Process2

Invoke DeterministicClient::WaitForNextActivation API inside the loop. Check if the return value kRegisterServices, kServiceDiscovery, kInit, kRun is received in a sequence by both the Processes

Once the return value of WaitForNextActivation is kRun. Invoke DeterministicClient::RunWorkerPool API

Invoke DeterministicClient::GetRandom() API for container element <ContElem1> and check if the returned random number is <RandNum1> for [EMOApp02].Process1 and also check if the returned

Invoke DeterministicClient::GetRandom() API for container element <ContElem2> and check if the returned random number is <RandNum2> for [EMOApp02].Process1 and also check if the returned

Invoke DeterministicClient::GetActivationTime API and check if the time value is <TimeVal1\_1> for [EMOApp02].Process1 and also check for [EMOApp02].Process2 if the time value is <TimeVal1\_1> Invoke DeterministicClient::GetNextActivationTime and check if the time value is <TimeVal1\_2> for [EMOApp02].Process1 and also check if the time value is <TimeVal1\_2> for [EMOApp02].Process2 Hint: The API's RunWorkerPool, GetRandom, GetActivationTime, GetNextActivationTime shall be invoked within the loop, only when the return value of WaitForNextActivation is kRun. Also the API's shall be invoked within the cycle time value <TimeVal1>, before WaitForNextActivation is triggered again.

5

73 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Invoke DLT log message to log the current time stamp value

Hint: The call shall be made inside while loop after

Observe the log messages of [EMOApp02] Process

**ID** STS\_EMO\_00014 **State** Draft

redundant execution of the process.

[EMOApp02].Process2 shall start is defined

[EMOApp02].Process1 and [EMOApp02].Process2

random number is <RandNum1> for [EMOApp02].Process2

random number is <RandNum2> for [EMOApp02].Process2

Execution Management

[STC\\_EMO\\_00005](#page-52-0)

[EMOApp02].Process2

with 2 container elements.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

- Software components on ECU2 are initialized.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

WaitForNextActivation

**Step 7** [EMOApp02]

**Step 8** [Exec Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

AUTOSAR AP R21-11

Check if the difference in time stamp value between two consecutive DLT messages is

*CycleTimeValue1*

4

TCP connection between Exec Tester and ECU2 is closed.

Request change of Function Group State [FG1] to *On*.

Query execution status of [EMOApp02] Process1

Query execution status of [EMOApp02] Process2

Invoke DeterministicClient::WaitForNextActivation. Hint: The call shall be made inside while loop

**Test Steps Pass Criteria**

Request for change of Function Group State [FG1] to *On* from

Check if the Process reports ExecutionState kRunning to Execution

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [EMOApp02]

**Step 6** [EMOApp02]

**Step 7** [EMOApp02]

**Step 8** [EMOApp02]

**Step 9** [EMOApp02]

Manager

Execution Manager.

Start a Continuous While Loop

Observe the return value of

Observe the return value of

DeterministicClient::WaitForNextActivation.

DeterministicClient::WaitForNextActivation.

5

74 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

AUTOSAR AP R21-11

Function Group State [FG1] for ECU2 is changed to *On*.

[EMOApp02] Process1 is

[EMOApp02] Process2 is

ExecutionState kRunning is reported by [EMOApp02]

ExecutionState kRunning is reported by [EMOApp02]

Check if the return value of

Client::WaitForNextActivation is kRegisterServices for [EMOApp02].Process1 Check if the return value of

Client::WaitForNextActivation is kRegisterServices for [EMOApp02].Process2

Client::WaitForNextActivation is kServiceDiscovery for [EMOApp02].Process1 Check if the return value of

Client::WaitForNextActivation is kServiceDiscovery for [EMOApp02].Process2

Client::WaitForNextActivation is kInit for [EMOApp02].Process1 Check if the return value of

Client::WaitForNextActivation is kInit for [EMOApp02].Process2

Check if the return value of

Check if the return value of

executed

executed

Process1

Process2

Deterministic-

Deterministic-

Deterministic-

Deterministic-

Deterministic-

Deterministic-

Deterministic-

Deterministic-

4

**Step 10** [EMOApp02]

**Step 11** [EMOApp02]

**Step 12** [EMOApp02]

**Step 13** [EMOApp02]

**Step 14** [EMOApp02]

**Step 15** [EMOApp02]

Observe the return value of

worker\_runnable method

worker\_runnable method

DeterministicClient::WaitForNextActivation.

Invoke DeterministicClient::RunWorkerPool API with parameter runnable object which holds the worker\_runnable method and

Invoke GetRandom() API for container element <*ContElem1*> within

Invoke GetRandom() API for container element <*ContElem2*> within

another parameter which holds container elements

Invoke DeterministicClient::GetActivationTime API

Invoke DeterministicClient::GetNextActivationTime API

75 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

AUTOSAR AP R21-11

Check if the return value of

Client::WaitForNextActivation is kRun for [EMOApp02].Process1 Check if the return value of

Client::WaitForNextActivation is kRun for [EMOApp02].Process2

check if the returned random number is <*RandNum1*> for [EMOApp02].Process1 check if the returned random number is <*RandNum1*> for [EMOApp02].Process2

check if the returned random number is <*RandNum2*> for [EMOApp02].Process1 check if the returned random number is <*RandNum2*> for [EMOApp02].Process2

check if the time value is <TimeVal1\_1> for [EMOApp02].Process1 check if the time value is <TimeVal1\_1> for [EMOApp02].Process2

check if the time value is <TimeVal1\_2> for [EMOApp02].Process1 check if the time value is <TimeVal1\_2> for [EMOApp02].Process2

<span id="page-75-0"></span>**6 Test configuration and test steps for Diagnostics**

The Jenkins Server running the job with the [Diagnostic Tester] is connected via Ethernet to [ECU1] hosting the System Test Application [DIAGApp01] respectively. The [Diagnostic Tester] will open TCP connections on port 13400 and send diagnostic data

**Figure 6.1: Illustration of test setup for Diagnostics.**

76 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-75-1"></span>**6.1 Test System**

<span id="page-75-2"></span>**6.1.1 Test configurations**

<span id="page-75-3"></span>**6.1.1.1 STC\_DIAG\_00001**

**Configuration ID** STC\_DIAG\_00001

as UDS requests in DoIP packets.

**ECU 1** Hardware, 192.168.100.5 **Jenkins** Jenkins Server, 192.168.100.10

**Description** Standard Jenkins server for diagnostic test

<span id="page-76-0"></span>**6.1.1.2 STC\_DIAG\_00002**

**Configuration ID** STC\_DIAG\_00002

as UDS requests in DoIP packets.

DEM Configuration Parameters :

- to "Calculated"

- firmed"

**ECU 1** Hardware, 192.168.100.5 **Jenkins** Jenkins Server, 192.168.100.10

**Description** Standard Jenkins server for diagnostic test

The Jenkins Server running the job with the [Diagnostic Tester] is connected via Ethernet to [ECU1] hosting the System Test Application [DIAGApp01] respectively. The [Diagnostic Tester] will open TCP connections on port 13400 and send diagnostic data

**Figure 6.2: Illustration of test setup for Diagnostics.**

- DiagnosticMemoryDestination.typeOfFreezeFrameRecordNumeration should be set

- DiagnosticCommonProps.memoryEntryStorageTrigger should be configured to "con

77 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- DiagnosticTroubleCodeProps.maxNumberFreezeFrameRecords should be "1"

- DiagnosticMemoryDestination should be configured for the DTC

- DiagnosticEnableCondition should be configured for DiagnosticEvent

- DiagnosticTroubleCodeProps.freezeFrame reference should exists

- DiagnosticTroubleCodeProps.snapshotRecordContent should be configured

- DiagnosticFreezeFrame.recordNumber should be configured to "1"

- DiagnosticOperationCycle.cycleAutostart should be configured as "false"

- DiagnosticOperationCycle.automaticEnd should be configured as "false"

- DiagnosticEvent.eventClearAllowed should be configured as "always"

- DiagnosticOperationCycle.cycleStatusStorage should be configured as "false

- DiagnosticEvent.clearEventBehavior should be configured as "onlyThisCycleAndRea

- DiagnosticEvent.recoverableInSameOperationCycle should be configured as "true"

- <1000> service instance should be configured for DiagnosticOperationCycleInterface

- <1002> service instance should be configured for DiagnosticDTCInformationInterface

<span id="page-77-1"></span>**6.2.1 [STS\_DIAG\_00001] Utilization of Diagnostic service ReadDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service ReadDataByIdentifier (0x22) by external Tester

5

78 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- <1001> service instance should be configured for DiagnosticConditionInterface

- <1003> service instance should be configured for DiagnosticMonitorInterface

- <1004> service instance should be configured for DiagnosticEventInterface

**(0x22) by external Tester via UDS messages over DoIP.**

via UDS messages over DoIP.

Diagnostic

[STC\\_DIAG\\_00001](#page-75-3)

**ID** STS\_DIAG\_00001 **State** Draft

RS\_Diag\_04196, RS\_Diag\_04203, RS\_Diag\_04172

- DiagnosticFreezeFrame.trigger should be "confirmed"

- DiagnosticFreezeFrame.update should be "true"

- OperationCycle should be configured

- diness"

<span id="page-77-0"></span>**6.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

4

**Summary** This basic test tries to query the value of a variable contained by [DIAGApp01] on [ECU1] over the AP

• Service instance with DID <0x0099> is NOT configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Receive UDS response and save value of <int1> in <var1>.

Start mechanism to change the value of <int1> by <delta>.

Start mechanism to read value of <int1> and return it as DID

Receive UDS response and save value of <int1> in <var2>.

Send UDS Request to query data with a non-implemented

79 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Service instance for service ReadDataByIdentifier with DID <0x0001> is configured.

Diagnostics Module. The UDS service ReadDataByIdentifier (0x22) is used. The AP Diagnostics Module has to call a service in the Application Layer to retrieve the requested information and send it back as UDS response. If an unknown identifier is queried, a negative response must be sent.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 6** [DIAGApp01]

**Step 8** [DIAGApp01]

**Step 9** [Diagnostic Tester]

**Step 10** [Diagnostic Tester]

DID:

data.

**Step 5** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

- Diagnostics module:

type : Default(0x00)

UDS-Payload: 0x22 ...

Send Routing Activation Response

UDS-Service: ReadDataByIdentifier

Send UDS Request to query value of <int1>:

Start mechanism to read the value of <int1>.

Send UDS Request to query value of <int1>:

UDS-Service: ReadDataByIdentifier

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

UDS-Payload: 0x22 ...

AUTOSAR AP R21-11

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Positive response received (0x62 ...). Payload of UDS response contains DID data. Compare values of <var1> and <var2>. <var2> should be greater

Tester receives negative response:

than <var1> by <delta> i.e. <var2>=<var1> + <delta>.

0x7F 0x22 0x31.

<span id="page-79-0"></span>**6.2.2 [STS\_DIAG\_00002] Utilization of Diagnostic service RoutineControl (0x31)**

**Test Objective** Verification of correct behavior of Diagnostic service RoutineControl (0x31) by external Tester via UDS

RS\_Diag\_04224, RS\_Diag\_04196, RS\_Diag\_04203, RS\_Diag\_04006 RS\_Diag\_04172

[DIAGService01] in [DIAGApp01] - In this [DIAGService01], two different contents are available

• Service instance for service RoutineControl with RID <0x0001> is configured and only

RoutineControl (0x31). In DefaultSession, execution is not allowed and a negative response is sent. After switching to ExtendedDiagnosticSession, the routine is started and a positive response is sent.

**by external Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00002 **State** Draft

available in Extended Diagnostic Session. • Service Diagnostic Session Control is configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. - [DIAGApp01] sends <Content1> via [DIAGService01].

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS request to change content of [DIAGService01]:

Send UDS request to start an Extended Diagnostic Session:

Send UDS request to change content of [DIAGService01]

5

80 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

Send Routing Activation Response

UDS-Service: DiagnosticSessionControl

UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

UDS-Payload: 0x10 0x03

from <Content1> to <Content2>: UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

**Summary** This test tries to start a routine in [DIAGApp01] over the AP Diagnostics Module and the UDS service

messages over DoIP.

[STC\\_DIAG\\_00001](#page-75-3)

• <Content1> • <Content2> - Diagnostics module:

- The following service is configured

Diagnostic

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 2** [DIAGApp01]

type : Default(0x00)

**Configuration Parameters**

AUTOSAR AP R21-11

Negative response received: Service Not Supported in Active Session

Positive response received (0x50

(0x7F 0x31 0x7F).

0x03).

Content of Service is changed to

Positive response received (0x71 ...).

sub-functionNotSupported is received

Negative response received: Service Not Supported in Active Session

Positive response received (0x50

<Content2>

0x01).

Negative response

(0x7F 0x10 0x12).

(0x7F 0x31 0x7F).

4

Start mechanism to change content of [DIAGService01]

Send UDS request to start an Default Diagnostic Session:

Send UDS request to start an Invalid Diagnostic Session:

Send UDS request to change content of [DIAGService01]:

**by External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00003 **State** Draft

<span id="page-80-0"></span>**6.2.3 [STS\_DIAG\_00003] Utilization of Diagnostic service TesterPresent (0x3E)**

**Test Objective** Verification of correct behavior of Diagnostic service TesterPresent (0x3E) by External Tester via UDS

**Summary** TesterPresent request is sent to indicate that previously activated non-default (e.g. extended) session

5

81 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Service instance for service RoutineControl with RID <0x0001> is configured and only

will still be active. The UDS service RoutineControl (0x31) is executed to check if Extended session is active (Any other service which is supported in extended session may be used). Positive response is received for the TesterPresent request if suppressPosRspMsgIndicationBit is set to FALSE. No response is expected (by Client) from Server if, suppressPosRspMsgIndicationBit is set to TRUE

• Service Diagnostic Session Control and Extended Diagnostic Session time out is configured.

RS\_Diag\_04196, RS\_Diag\_04203, RS\_Diag\_04006, RS\_Diag\_04020

available in Extended Diagnostic Session.

• TesterPresent is configured.

Return from Subfunction Start of Routine with RID

UDS-Service: DiagnosticSessionControl

UDS-Service: DiagnosticSessionControl

from <Content1> to <Content2>

Receive UDS response.

UDS-Payload: 0x10 0x01

UDS-Payload: 0x10 0x50

UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

messages over DoIP.

[STC\\_DIAG\\_00001](#page-75-3)

Diagnostics module:

Diagnostic

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

**Step 10** [Diagnostic Tester]

**Step 11** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

<0x0001>.

Positive response received

Positive response received

Positive response received

Negative response received: Service Not Supported in Active Session (0x7F 0x31 0x7F (NRC)).

Positive response received

(0x50 0x03).

(0x50 0x03).

(0x7E 0x00).

(0x71 ...).

4

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS request to start an Extended Diagnostic Session:

UDS-Service: DiagnosticSessionControl(SID 0x10)

Wait for time <t1> such that <t1> is less than Diagnostic

1) <t2> is greater than Diagnostic session timer timeout. 2) <t2> is less than sum of Extended session timer and

Send UDS request RoutineControl to confirm if Extended

Send UDS request Tester Present with suppressPosRspMsg

**Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

Send Routing Activation Response

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

**Step 10** [Diagnostic Tester]

**Step 11** [Diagnostic Tester]

**Step 2** [DIAGApp01]

type : Default(0x00)

UDS-Payload: 0x10 0x03

session timer timeout.

IndicationBit is set to FALSE.

Wait for time <t2> such that -

Diagnostic session timer timeout.

UDS-Payload: 0x31 0x01 ...

Diagnostic Session to time out

UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

UDS-Payload: 0x10 0x03

session timer timeout.

UDS-Service: DiagnosticSessionControl

UDS-Service: RoutineControl (SID 0x31)

Stop sending TesterPresent and wait for Extended

Send UDS request RoutineControl to confirm if Extended

Send UDS request to start an Extended Diagnostic Session:

Wait for time <t1> such that <t1> is less than Diagnostic

5

82 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

UDS-Payload: 0x3E 0x00

Session is active.

Session is active.

UDS-Service: TesterPresent (SID 0x3E)

No response received for UDS request TesterPresent.

Positive response received

(0x71 ...).

4

<span id="page-82-0"></span>**6.2.4 [STS\_DIAG\_00004] Utilization of Diagnostic service WriteDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service WriteDataByIdentifier (0x2E) by External Tester

**Summary** This basic test tries to query the value of <int1> contained by [DIAGApp01] on [ECU1] over the AP

5

83 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<int1> is read back using UDS service ReadDataByIdentifier (0x22).

Diagnostics module: - Service instances for service ReadDataByIdentifier and WriteDataByIdentifier

Diagnostics Module. The UDS service ReadDataByIdentifier (0x22) is used and then the value of <int1> is overwritten by UDS service WriteDataByIdentifier (0x2E). Overwritten value of the variable

Send UDS request TesterPresent with suppressPosRspMsg

1) <t2> is greater than Diagnostic session timer timeout. 2) <t2> is less than sum of Extended session timer and

Send UDS request RoutineControl to confirm if Extended

**(0x2E) by External Tester via UDS messages over DoIP.**

IndicationBit is set to TRUE. UDS-Service: TesterPresent UDS-Payload: 0x3E 0x80

Wait for time <t2> such that -

Diagnostic session timer timeout.

UDS-Service: RoutineControl UDS-Payload: 0x31 ...

via UDS messages over DoIP.

with DID <0x0001> are configured.

Diagnostic

[STC\\_DIAG\\_00001](#page-75-3)

type : Default(0x00)

Send Routing Activation Response

**ID** STS\_DIAG\_00004 **State** Draft

RS\_Diag\_04196, RS\_Diag\_04203, RS\_Diag\_04172

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Session is active.

**Step 12** [Diagnostic Tester]

**Step 13** [Diagnostic Tester]

**Step 14** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Configuration Parameters**

Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Positive response received (0x6E ...)

Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Both values should be equal.

after successful write.

4

Send UDS Request to query value of <int1>:

Receive UDS response with value of <int1>.

Send UDS request to query value of <int1>

Send UDS Request to overwrite value of <int1> with <int2>

Receive UDS response with value of <int1> and store it in

<span id="page-83-0"></span>**6.2.5 [STS\_DIAG\_00005] Utilization of Diagnostic service InputOutputControl ByIdentifier (0x2F) by External Tester via UDS messages over DoIP.**

**Test Objective** Verification of correct behavior of Diagnostic service InputOutputControlByIdentifier (0x2F) by External

5

84 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

Wait for invocation.

UDS-Service: WriteDataByIdentifier UDS-Payload: 0x2E ...

UDS-Service: ReadDataByIdentifier UDS-Payload: 0x22 ...

Wait for invocation.

Compare <var> and <int2> values.

Tester via UDS messages over DoIP.

RS\_Diag\_04218, RS\_Diag\_04172

**ID** STS\_DIAG\_00004 **State** Draft

Receive UDS response.

**Step 3** [Diagnostic Tester]

**Step 4** [DIAGApp01]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [DIAGApp01]

**Step 10** [Diagnostic Tester]

**Step 11** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

<var>.

Diagnostic

[STC\\_DIAG\\_00001](#page-75-3)

Implementation of method ShortTermAdjustment for DID <0x0001> is invoked.

DID data with desired shorttermadjustment.

Implementation of method FreezeCurrentState for DID <0x0001> is invoked.

Implementation of method

ResetToDefault for DID <0x0001> is

Positive response received (0x6F ...). Payload of UDS response contains DID data reset to default .

DID data .

invoked.

Positive response received (0x6F ...). Payload of UDS response contains

Positive response received (0x6F ...). Payload of UDS response contains

4

,ResettoDefault for InputOutputControlByIdentifier for DID <0x001>are available

values of the input for DID <0x0001> and verify the output as desired

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS Request for ShortTermAdjustment to value <x> for DID <0x0001> SID :0x2F ,InputOutputcontrolParameter = 0x03(ShortTermAdjustment) Payload : 0x2F 0x00 0x01 03 ...

Receive UDS response with desired ShortTermAdjustment

Send UDS Request to Freeze State of DID<0x001>

Receive UDS response with Current State Freezed.

85 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

SID :0x2F ,InputOutputcontrolParameter = 0x02(FreezeCurrentState) UDS-Payload: 0x2F ...

Send UDS request to ResetToDefault SID :0x2F ,InputOutputcontrolParameter =

Diagnostics module: - Service instances for service InputOutputControlByIdentifier with DID <0x0001> are configured. - Methods ShortTermAdjustment , FreezeCurrentState ,ReturnControlToECU

ShortTermAdjustment/FreezeCurrentState/ResettoDefault/FreezeCurrentState for DID <0x001> contained by [DIAGApp01]on [ECU1] over the AP Diagnostics Module. This test tries to substitute

**Configuration Parameters**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [DIAGApp01]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

**Step 10** [DIAGApp01]

**Step 11** [Diagnostic Tester]

**Summary** This basic test tries to send request for

type : Default(0x00)

Wait for invocation.

Wait for invocation.

0x01(ResetToDefault) UDS-Payload: 0x2F ...

Wait for invocation.

Receive UDS response

Send Routing Activation Response

Check if requested

status of cleared DTC.

Check if DTC is available.

Positive response (0x59)with no available DTC is received

response.

GroupofDTC<gtc1> is present in the configured group of DTC. If yes, Send

Positive response received (0x54 ...). Payload of UDS response contains

<span id="page-85-0"></span>**6.2.6 [STS\_DIAG\_00006] Utilization of Diagnostic service ClearDTC (0x14) by**

**Test Objective** Verification of correct behavior of Diagnostic service ClearDTC (0x14) by External Tester via UDS

- Service instances for service Clear DTC(0x14) are configured.

**External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00006 **State** Draft

RS\_Diag\_04196, RS\_Diag\_04203

- GroupofDTC <gtc1> is configured.

Send Routing Activation Response

Payload : 0x14 0xFF 0xFF 0x33

Receive UDS response

related to event <e1>

Receive UDS response

SID :0x19 Payload : 0x19 ..

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of Service Clear DTC is invoked.

Send UDS request to read cleared GroupofDTC<gtc1>

Invoke implementation of Diagnostic Service Read DTC

5

86 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

messages over DoIP.

[STC\\_DIAG\\_00001](#page-75-3)

Diagnostics module:

type : Default(0x00)

event <e1> SID :0x14

Diagnostic

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [DIAGApp01]

**Step 8** [Diagnostic Tester]

**Configuration Parameters**

**Summary**

4

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of service Clear DTC is invoked.Check

Prepare to start session change to extended session

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of service Clear DTC is invoked.Check if

**(0x27) by External Tester via UDS messages over DoIP.**

<span id="page-86-0"></span>**6.2.7 [STS\_DIAG\_00007] Utilization of Diagnostic service SecurityAccess**

**Test Objective** Verification of correct behavior of Diagnostic service SecurityAccess (0x27) by External Tester via

5

87 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive positive response for session change

**Step 9** [Diagnostic Tester]

**Step 10** [DIAGApp01]

**Step 11** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Step 13** [DIAGApp01]

**Step 14** [DiagnosticTester]

**Step 15** [Diagnostic Tester]

**Step 16** [DIAGApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Step 17** [Diagnostic Tester]

event <e1> SID :0x14

SID : 0x10

SID :0x10

event <e1> SID : 0x14

Payload: 0x10 0x03

Payload : 0x50 0x03

Payload: 0x14 0xFF 0xFF 0x35

requested DTC group is available.

Receive UDS response

UDS messages over DoIP.

RS\_Diag\_04005, RS\_Diag\_04172

Diagnostic

**ID** STS\_DIAG\_00007 **State** Draft

Payload: 0x14 0xFF FF .

Length of requested request

Receive UDS response for Clear DTC.

Send UDS request for session change

AUTOSAR AP R21-11

If length of requested UDS request is

Negative response received (0x7F

Group of DTC is not available,Send

Negative response received (0x7F

NRC-31 .

0x14 0x31...)

incorrect send NRC-13.

0x14 0x13...).

Seed (2 bytes of random number)is generated successfully and response

Check if the received Key is equal to internally generated key ,if yes send

Positive response (0x67 ..) is received

Provide value of <var1> as a

Positive response (0x62 0x00 0x01

response

var1 )

positive response

is sent

4

**Summary** This basic test tries to get an access of an ECU using Diagnostic service Security Access and try to

- Service instances for Service ReadDataByIdentifier with DID <0x0001> are configured.

access some secured parameters (DID <0x0001>)of an ECU. Tester first request for SEED, ECU responds with the SEED Value(random 2 byte number). Tester then generates the Key using the received SEED(Lower nibble of each byte masked with 0 ,Note that this could be OEM specific we are considering this as an example for demonstration) and send it to an ECU.ECU then verifies the key and grants access (Positive Response) .If Length of the request /sub function is not supported, then

- Service instances for service Security access are configured

- Sub functions (SecurityAccessType) are configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS request to gain SecurityAccessType - 1

Implementation of method RequestSeed is invoked

Send Request to read a secured paramter <var1> using

5

88 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Routing Activation Request (0x00005) with Activation

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 6** [DIAGApp01]

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [DIAGApp01]

**Step 10** [DiagnosticTester]

**Step 5** [Diagnostic Tester]

**Configuration Parameters**

[STC\\_DIAG\\_00001](#page-75-3)

Diagnostics module:

ECU shall send NRC

type : Default(0x00)

Payload - 0x27 01 ..

Send Request to SendKey

Receive positive response.

Payload : 0x22 0x00 0x01

Invoke Service ReadDataByIdentifier

Receive UDS Service response

ReadDID Service SID : 0x22

Invoke method to verify received key

Payload : 0x27 0x02 ...

SID : 0x27

SID: 0x27

Send Routing Activation Response

4

<span id="page-88-0"></span>**6.2.8 [STS\_DIAG\_00008] Utilization of Diagnostic service ReadDTCInformation**

**Test Objective** Verification of correct behavior of Diagnostic service ReadDTCInformation (0x19) by external Tester

- Service instances for service ReadDTCInformation (0x19) are configured. - Events <e1>, <e2> to <en> and corresponding DTCs are configured.

5

89 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**(0x19) by External Tester via UDS messages over DoIP.**

Send UDS request to gain SecurityAccessType -1

Implementation of Method - RequestSeed is invoked.

Send UDS request to gain SecurityAccessType - 2

Implementation of Method - RequestSeed is invoked.

**Step 11** [Diagnostic Tester]

**Step 12** [DIAGApp01]

**Step 13** [Diagnostic Tester]

**Step 14** [Diagnostic Tester]

**Step 15** [DIAGApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Configuration Parameters**

**Step 16** [Diagnostic Tester]

SID : 0x27

SID : 0x27

Payload - 0x27 01 ..

Receive UDS response

Payload - 0x27 02 ..

Receive UDS response

via UDS messages over DoIP.

Diagnostic

[STC\\_DIAG\\_00001](#page-75-3)

Diagnostics module:

type : Default(0x00)

**ID** STS\_DIAG\_00008 **State** Draft

RS\_Diag\_04190 RS\_Diag\_04195 RS\_Diag\_04201

**Summary** Tester queries the DTCs and its related information by DTC Status Mask. **Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

AUTOSAR AP R21-11

Check the length of the UDS security request, if the length is not correct

Negative response received (0x7F

Check if the sub function

or not. If not send NRC-12

(SecurityAccessType -2) is supported

Negative response (0x7F 0x27 0x12)

send NRC-13

0x27 0x13 ...)

4

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [DIAGApp01]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

event <e1>

SID :0x19

Request is sent with Payload:

<reportDTCByStatusMask>

<DTCStatusMask>

Receive UDS response

related to event <e1>

<DTCStatusMask>

SID : 0x19

Request is sent with Payload:

<reportDTCSnapshotIdentification>

**Step 3** [Diagnostic Tester]

SID :0x19

<DTCStatusMask>

Receive UDS response

Send Routing Activation Response

<reportNumberOfDTCByStatusMask>

Mask related to event <e1> Request is sent with Payload:

Send UDS request to report number of DTCs by Status

Implementation of Service ReadDTCInformation is invoked.

Send UDS request to report DTCs by Status Mask related to

Implementation of Service ReadDTCInformation is invoked.

Send UDS request to report DTC Snapshot Identification

5

90 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

AUTOSAR AP R21-11

Send number of DTCs in response if requested DTCs with status mask is

Positive response is received with

<reportNumberOfDTCByStatus-

<DTCStatusAvailabilityMask> <DTCFormatIdentifier> <DTCCountHighByte> <DTCCountLowByte>

Send list of DTCs as response if requested DTCs with status masks

Positive response is received with

<reportDTCByStatusMask> <DTCStatusAvailabilityMask>

are present.

<DTCHighByte> <DTCMiddleByte> <DTCLowByte> <statusOfDTC>

Payload: 0x59

present.

Payload: 0x59

Mask>

Send list of DTCs along with Snapshot Record Number as response if requested DTCs with DTC Snapshot Record Number are

Positive response is received with

<reportDTCSnapshotIdentification> <DTCStatusAvailabilityMask>

<DTCSnapshotRecordNumber>

Send DTCs with DTC Snapshot Record information as response if requested DTCs with DTC Snapshot Record information are present.

Positive response is received with Payload: 0x59 <reportDTCSnapshotRecordByDTCNumber> <DTCStatusAvailabilityMask>

<DTCSnapshotRecordNumber> <DTCSnapshotRecordNumberOfI-

< DTCSnapshotRecordData 1> < DTCSnapshotRecordData n>

<DTCHighByte> <DTCMiddleByte> <DTCLowByte> <statusOfDTC>

dentifiers>

<dataIdentifierMSB> <dataIdentifierLSB>

present

Payload: 0x59

<DTCHighByte> <DTCMiddleByte> <DTCLowByte>

4

Implementation of Service ReadDTCInformation is invoked.

Send UDS request to report DTC Snapshot Record by DTC

Implementation of Service ReadDTCInformation is invoked.

91 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<reportDTCSnapshotRecordByDTCNumber>

**Step 10** [DIAGApp01]

**Step 11** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Step 13** [DIAGApp01]

**Step 14** [Diagnostic Tester]

SID : 0x19

<DTCStatusMask> <DTCHighByte> <DTCMiddleByte> <DTCLowByte>

Receive UDS response

Number related to event <e1> Request is sent with Payload:

<DTCSnapshotRecordNumber>

Receive UDS response

<span id="page-91-0"></span>**6.2.9 [STS\_DIAG\_00009] Storing and Reading of DTC status and snapshot data.**

**Test Objective** Storing and Reading of DTC status and snapshot data in the primary fault memory defined by ISO

1. DiagnosticMonitor should be configured for DiagnosticEvent <Event0>

4. DiagnosticTroubleCodeUds.udsDtcValue should be configured as "1"

**Summary** This test case covers Reporting of Event from DiagnosticMonitor Application, Notification of

2. DTC should be configured for the DiagnosticEvent <Event0>

RS\_Diag\_04178, RS\_Diag\_04186, RS\_Diag\_04148, RS\_Diag\_04183, RS\_Diag\_04151,

5. DiagnosticEvent.eventFailureCycleCounterThreshold should be configured as "127"

EventStatus change, Notification of DTCStatus change, Setting of OperationCycle, Setting of enable condition, Notification about changing state of enable condition, Getting DTC and Event status, Notification about snapshot data change, Reading DTC status and Snapshot data by using

- Proxies should be available for DiagnosticOperationCycleInterface, DiagnosticConditionInterface, DiagnosticDTCInformationInterface, DiagnosticMonitorInterface and DiagnosticEventInterface

> [DIAGApp01] SetNotifier() of

[DIAGApp01]

should be called. [DIAGApp01]

should be called.

[DIAGApp01]

0x40.

DiagnosticOperationCycleInterface method should be called with kOperationCycleStart.

SetDTCStatusChangedNotifier()

SetEventStatusChangedNotifier()

It should return EventStatusByte as

**ID** STS\_DIAG\_00009 **State** Draft

RS\_Diag\_04150, RS\_Diag\_04127, RS\_Diag\_04136,

14229-1.

Diagnostic

[STC\\_DIAG\\_00002](#page-76-0)

Diagnostics module:

3. agingAllowed should be "false"

ReadDTCInformation service 0x19.

Send Routing Activation Response.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Call SetOperationCycle with "kOperationCycleStart" for

5

92 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Routing Activation Request (0x00005) with Activation

**Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 3** [DIAGApp01]

**Step 4** [DIAGApp01]

type : Default(0x00).

Call GetEventStatus.

"Event0".

**Configuration Parameters**

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

should be called. [DIAGApp01]

should be called. [DIAGApp01]

Change for DID 1.

[DIAGApp01]

[DIAGApp01]

[DiagnosticManager]

0x03.

as 0x2F

with kReenabled.

It should return 0x01.

as 0x50.

4

**Step 5** [DIAGApp01]

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

**Step 8** [DIAGApp01]

**Step 9** [DIAGApp01]

**Step 10** [DIAGApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Step 11** [Diagnostic Tester]

Call GetCurrentStatus.

Call GetCondition for "Event0".

DiagnosticMonitor Application.

Call GetEventStatus.

Call GetCurrentStatus

of DID 1 19 04 0xFF.

Diagnostic

RS\_Diag\_04159

[STC\\_DIAG\\_00002](#page-76-0)

Call SetCondition with "kConditionTrue" for "Event0"

Call ReportMonitorAction with MonitorAction as kFailed from

Call ReadDTCInformation (0x19) for reading snapShotData

<span id="page-92-0"></span>**6.2.10 [STS\_DIAG\_00010] Control of DTC storage via UDS service 0x85.**

**Test Objective** The diagnostic in AUTOSAR shall support control of DTC storage via UDS service 0x85.

5

93 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_DIAG\_00010 **State** Draft

AUTOSAR AP R21-11

It should return UdsDtcStatusBitType

InitMonitorReason() should be called

InitMonitorReason() should be called with MonitorAction as kFailed.

SetDTCStatusChangedNotifier()

SetEventStatusChangedNotifier()

SetSnapshotRecordUpdatedNotifier() should be called for snapShotData

It should return EventStatusByte as

It should return UdsDtcStatusBitType

It should return stored DTC status and SnapShot data of DID 1.

[DIAGApp01]

0xC5 0x001.

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

SetControlDtcStatusNotifier should be called after changing the ControlDTCSetting. [Diagnostic Tester]

DM should send positive response as

GetControlDTCStatus should return DTC status as kDTCSettingOn.

SetControlDtcStatusNotifier should be called after changing the ControlDTCSetting.

GetControlDTCStatus should return DTC status as kDTCSettingOff.

SetControlDtcStatusNotifier should be called after changing the ControlDTCSetting.

GetControlDTCStatus should return DTC status as kDTCSettingOn.

4

1. DiagnosticMonitor should be configured for DiagnosticEvent <Event0>

4. DiagnosticTroubleCodeUds.udsDtcValue should be configured as "1"

**Summary** This test case covers functionality of service 0x85 and Re-enabling of ControlDTCSettings by calling

5. DiagnosticEvent.eventFailureCycleCounterThreshold should be configured as "127"

2. DTC should be configured for the DiagnosticEvent <Event0>

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Request for service 0x85 (ControlDTCSetting) 0x85 0x01

Request for service 0x85 (ControlDTCSetting) 0x85 0x02

94 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Configuration Parameters**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

**Step 8** [DIAGApp01]

**Step 5** [Diagnostice Tester]

Diagnostics module:

EnableControlDtc.

type : Default(0x00).

0xFFFFFF.

0xFFFFFF.

Send Routing Activation Response.

Call GetControlDTCStatus.

Call GetControlDTCStatus.

Call EnableControlDtc.

Call GetControlDTCStatus.

3. agingAllowed should be "false"

[DIAGApp01]

[Diagnostic Tester]

Application should receive the meta information containing SA, TA, Source Port, Target Port, Target Address Type, RequestHandle.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

<span id="page-94-0"></span>**6.2.11 [STS\_DIAG\_00011] Provide connection specific meta information to ex-**

**Test Objective** The diagnostic in AUTOSAR shall provide connection specific meta-information to the external service

1. Service instance for service ReadDataByIdentifier with DID <0x0001> is configured.

information of other network technologies (like CAN, Flexray).

2. Service instance with DID <0x0099> is NOT configured. **Summary** Provides connection specific meta-information to external service processors **Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

<span id="page-94-1"></span>**6.2.12 [STS\_DIAG\_00012] Event debounce counter shall be configurable.**

**Test Objective** Debounce counter should be frozen, when at least one enable condition for the event is set to "not

5

95 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_DIAG\_00011 **State** Draft

processor, which is processing the UDS service request. At least DoIP shall be supported and the meta-information shall contain Src-IP-Adr/Port and Target-IP-Adr/Port of the request. The meta-information should be designed, that it can later easily extended to also cover connection

**ternal service processors.**

Diagnostic

RS\_Diag\_04170

[STC\\_DIAG\\_00001](#page-75-3)

Diagnostics module:

type : Default(0x00).

UDS-Payload: 0x22 ...

fulfilled".

Send Routing Activation Response.

Send UDS Request to query value of <int1> UDS-Service: ReadDataByIdentifier

**ID** STS\_DIAG\_00012 **State** Draft

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Configuration Parameters**

4

1. DiagnosticMonitor should be configured for DiagnosticEvent "Event0"

4. DiagnosticTroubleCodeUds.udsDtcValue should be configured as "1"

7. DiagnosticAging.agingCycle shall refer to operation cycle as "POWER" 8. DiagEventDebounceCounterBased.counterIncrementStepSize should be "64" 9. DiagEventDebounceCounterBased.counterFailedThreshold should be "2" 10. DiagnosticDebounceAlgorithmProps.debounceBehavior should be "freeze" **Summary** This test case covers, the debounce counter shall be frozen, when at least one enable condition for

5. DiagnosticEvent.eventFailureCycleCounterThreshold should be configured as "127"

the event is set to "not fulfilled" and in case of switching the enable conditions to "fulfilled" the monitor

- Proxies should be available for DiagnosticOperationCycleInterface, DiagnosticConditionInterface, DiagnosticDTCInformationInterface, DiagnosticMonitorInterface and DiagnosticEventInterfac

> [DIAGApp01] SetNotifier() of

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

changed to false.

return 64.

with kReenabled.

DiagnosticOperationCycleInterface method should be called with kOperationCycleStart.

InitMonitorReason() should be called

GetFaultDetectionCounter should

Enable condtion state should be

2. DTC should be configured for the DiagnosticEvent "Event0"

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 3** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [DIAGApp01]

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

type : Default(0x00).

"Event0"

Send Routing Activation Response.

from DiagnosticMonitor Application

Call GetFaultDetectionCounter

**Configuration Parameters**

Diagnostic

RS\_Diag\_04125

[STC\\_DIAG\\_00002](#page-76-0)

Diagnostics module:

3. agingAllowed should be "true"

6. DiagnosticAging.threshold shall be "2"

needs to be informed to restart the event detection. **Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized.

**Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Call SetOperationCycle with "kOperationCycleStart" for

Call SetCondition with "kConditionTrue" for "Event0"

Call ReportMonitorAction with MonitorAction as kPrefailed

Call SetCondition with "kConditionFalse" for "Event0"

5

96 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Routing Activation Request (0x00005) with Activation

GetFaultDetectionCounter should

InitMonitorReason() should be called

GetFaultDetectionCounter should

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

return 127.

with kReenabled.

return 64.

4

<span id="page-96-0"></span>**6.2.13 [STS\_DIAG\_00013] The diagnostic in AUTOSAR shall provide the report-**

1. DiagnosticMonitor should be configured for DiagnosticEvent <Event0>

4. DiagnosticTroubleCodeUds.udsDtcValue should be configured as "1"

5. DiagnosticEvent.eventFailureCycleCounterThreshold should be configured as "127"

- Proxies should be available for DiagnosticOperationCycleInterface, DiagnosticConditionInterface, DiagnosticDTCInformationInterface, DiagnosticMonitorInterface and DiagnosticEventInterface

2. DTC should be configured for the DiagnosticEvent <Event0>

**Summary** The diagnostic in AUTOSAR shall provide the reporting of DTCs and related data.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

5

97 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

Call ReportMonitorAction with MonitorAction as kPrefailed

Call SetCondition with "kConditionTrue" for "Event0"

Call ReportMonitorAction with MonitorAction as kPrefailed

**Test Objective** The diagnostic in AUTOSAR shall provide the reporting of DTCs and related data.

**ID** STS\_DIAG\_00013 **State** Draft

from DiagnosticMonitor Application

from DiagnosticMonitor Application

Call GetFaultDetectionCounter

**ing of DTCs and related data.**

Diagnostic

RS\_Diag\_04157

[STC\\_DIAG\\_00002](#page-76-0)

Diagnostics module:

type : Default(0x00).

3. agingAllowed should be "false"

Call GetFaultDetectionCounter

**Step 8** [DIAGApp01]

**Step 9** [DIAGApp01]

**Step 10** [DIAGApp01]

**Step 11** [DIAGApp01]

**Step 12** [DIAGApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Configuration Parameters**

SetControlDtcStatusNotifier should be called after changing the ControlDTCSetting. [Diagnostic Manager]

DM should send positive response as

GetControlDTCStatus should return DTC status as kDTCSettingOff.

DiagnosticOperationCycleInterface method should be called with kOperationCycleStart.

SetDTCStatusChangedNotifier()

SetEventStatusChangedNotifier()

It should return EventStatusByte as

It should return UdsDtcStatusBitType

InitMonitorReason() should be called

InitMonitorReason() should not be called with MonitorAction as kFailed.

SetDTCStatusChangedNotifier()

SetEventStatusChangedNotifier()

SetSnapshotRecordUpdatedNotifier()

It should return previously stored DTC status and SnapShot data of DID 1.

[DIAGApp01]

0xC5 0x002.

[DIAGApp01]

[DIAGApp01] SetNotifier() of

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

[DIAGApp01]

should not be called .

should not be called .

should not be called for snapShotData Change for DID 1.

[DiagnosticManager]

with kReenabled.

0x40.

as 0x50.

should not be called. [DIAGApp01]

should not be called.

4

**Step 2** [DIAGApp01]

**Step 3** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [DIAGApp01]

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

**Step 8** [DIAGApp01]

**Step 9** [DIAGApp01]

**Step 10** [Diagnostic Tester]

of DID 1 19 04 0xFF.

0xFFFFFF.

"Event0".

Send Routing Activation Response.

Call GetControlDTCStatus.

Call GetEventStatus.

Call GetCurrentStatus.

DiagnosticMonitor Application.

Request for service 0x85 (ControlDTCSetting) 0x85 0x02

Call SetOperationCycle with "kOperationCycleStart" for

Call SetCondition with "kConditionTrue" for "Event0"

Call ReportMonitorAction with MonitorAction as kFailed from

Call ReadDTCInformation (0x19) for reading snapShotData

98 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-98-0"></span>**6.2.14 [STS\_DIAG\_00014] Aging for UDS status bits "confirmedDTC" and "test-**

**Test Objective** The diagnostic in AUTOSAR shall provide the capability to age both the confirmedDTC bit and the

1. DiagnosticMonitor should be configured for DiagnosticEvent "Event0"

4. DiagnosticTroubleCodeUds.udsDtcValue should be configured as "1"

7. DiagnosticAging.agingCycle shall refer to operation cycle as "POWER" **Summary** The diagnostic in AUTOSAR shall support aging for event memory entries to remove entries from the event memory which have not failed for a specific number of operating cycles.

5. DiagnosticEvent.eventFailureCycleCounterThreshold should be configured as "127"

- Proxies should be available for DiagnosticOperationCycleInterface, DiagnosticConditionInterface, DiagnosticDTCInformationInterface, DiagnosticMonitorInterface and DiagnosticEventInterface

> [DIAGApp01] SetNotifier() of

[DIAGApp01]

[DIAGApp01]

with kReenabled.

DiagnosticOperationCycleInterface method should be called with kOperationCycleStart.

InitMonitorReason() should be called

InitMonitorReason() should not be called with MonitorAction as kFailed.

2. DTC should be configured for the DiagnosticEvent "Event0"

at which each bit is aged may be different between the two.

**ID** STS\_DIAG\_00014 **State** Draft

RS\_Diag\_04133, RS\_Diag\_04140

3. agingAllowed should be "true"

6. DiagnosticAging.threshold shall be 2

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Call SetOperationCycle with "kOperationCycleStart" for

Call SetCondition with "kConditionTrue" for "Event0"

Call ReportMonitorAction with MonitorAction as kFailed from

5

99 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Routing Activation Request (0x00005) with Activation

**Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

testFailedSinceLastClear bit after a configurable number of aging cycles has been reached. The value

**FailedSinceLastClear"**

Diagnostic

[STC\\_DIAG\\_00002](#page-76-0)

Diagnostics module:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 3** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [DIAGApp01]

type : Default(0x00).

"Event0".

Send Routing Activation Response.

DiagnosticMonitor Application.

**Configuration Parameters**

DiagnosticOperationCycleInterface method should be called with kOperationCycleEnd.

DiagnosticOperationCycleInterface method should be called with kOperationCycleStart.

InitMonitorReason() should be called with MonitorAction as kPassed.

DiagnosticOperationCycleInterface method should be called with kOperationCycleStart.

InitMonitorReason() should be called with MonitorAction as kPassed.

DiagnosticOperationCycleInterface method should be called with kOperationCycleEnd.

It should return DTC status as 0x20.

[DIAGApp01] SetNotifier() of

[DIAGApp01] SetNotifier() of

[DIAGApp01]

[DIAGApp01] SetNotifier() of

[DIAGApp01]

[DIAGApp01] SetNotifier() of

[DiagnosticManager]

4

Call SetOperationCycle with "kOperationCycleEnd" for

Call SetOperationCycle with "kOperationCycleStart" for

Call ReportMonitorAction with MonitorAction as kPassed

Call SetOperationCycle with "kOperationCycleStart" for

Call ReportMonitorAction with MonitorAction as kPassed

Call SetOperationCycle with "kOperationCycleEnd" for

Call ReadDTCInformation (0x19) for reading snapShotData

**Test Objective** Testing the debounce counter behavior when ControlDTCSetting is set to "disabled".

1. DiagnosticMonitor should be configured for DiagnosticEvent "Event0"

5

100 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5

2. DTC should be configured for the DiagnosticEvent "Event0"

**ID** STS\_DIAG\_00015 **State** Draft

<span id="page-99-0"></span>**6.2.15 [STS\_DIAG\_00015] Debounce counter shall be frozen, When Con-**

from DiagnosticMonitor Application.

from DiagnosticMonitor Application.

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

**Step 8** [DIAGApp01]

**Step 9** [DIAGApp01]

**Step 10** [DIAGApp01]

**Step 11** [DIAGApp01]

**Step 12** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

"Event0".

"Event0".

"Event0".

"Event0".

Diagnostic

RS\_Diag\_04125

[STC\\_DIAG\\_00002](#page-76-0)

Diagnostics module:

3. agingAllowed should be "true"

of DID 1 19 04 0xFF.

**trolDTCSetting is set to "Disabled"**

[DIAGApp01] SetNotifier() of

[DIAGApp01]

[DIAGApp01]

[Diagnostic Manager]

return 64.

0xC5 0x002. [DIAGApp01]

[DIAGApp01]

return 64.

with kReenabled.

DiagnosticOperationCycleInterface method should be called with kOperationCycleStart.

InitMonitorReason() should be called

GetFaultDetectionCounter should

DM should send positive response as

SetControlDtcStatusNotifier should be called after changing the ControlDTCSetting.

GetFaultDetectionCounter should

4

5. DiagnosticEvent.eventFailureCycleCounterThreshold should be configured as "127"

4. DiagnosticTroubleCodeUds.udsDtcValue should be configured as "1"

7. DiagnosticAging.agingCycle shall refer to operation cycle as "POWER" 8. DiagEventDebounceCounterBased.counterIncrementStepSize should be "64" 9. DiagEventDebounceCounterBased.counterFailedThreshold should be "2" 10. DiagnosticDebounceAlgorithmProps.debounceBehavior should be "freeze" **Summary** This test case covers, the debounce counter should be frozen, When ControlDTCSetting is set to

6. DiagnosticAging.threshold shall be "2"

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Call SetOperationCycle with "kOperationCycleStart" for

Call SetCondition with "kConditionTrue" for "Event0"

Call ReportMonitorAction with MonitorAction as kPrefailed

Call ReportMonitorAction with MonitorAction as kPrefailed

5

101 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Routing Activation Request (0x00005) with Activation

**Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

"disabled".

type : Default(0x00).

"Event0"

Send Routing Activation Response.

from DiagnosticMonitor Application

from DiagnosticMonitor Application

Call GetFaultDetectionCounter

[Diagnostice Tester] Request for service 0x85 (ControlDTCSetting) 0x85 0x02 0xFFFFFF.

Call GetFaultDetectionCounter

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 3** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [DIAGApp01]

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

**Step 8** [DIAGApp01]

**Step 9** [DIAGApp01]

4

- Proxies should be available for DiagnosticOperationCycleInterface, DiagnosticConditionInterface, DiagnosticDTCInformationInterface, DiagnosticMonitorInterface and DiagnosticEventInterfac

SetControlDtcStatusNotifier should be called after changing the ControlDTCSetting. [Diagnostic Manager]

DM should send positive response as

GetFaultDetectionCounter should

[DIAGApp01]

0xC5 0x001.

[DIAGApp01]

return 127.

4

<span id="page-101-0"></span>**6.2.16 [STS\_DIAG\_00016] Utilization of Diagnostic service WriteDataByIdenti-**

**Test Objective** Receiving the NRC (0x78) requestCorrectlyReceivedPending response, while the write operation is

**Summary** The basic test tries to see if the tester receives an NRC(0x78) in case of excess payload during the

5

102 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**fier (0x2E) by external Tester for receiving the Pending response (0x78)**

• Service instance for service WriteDataByIdentifier and ReadDataByIdentifier with DID

write operation. This NRC indicates that the WriteDataByIdentifier (0x2E) request was received correctly, and that all parameters in the message are valid, but due to excess payload, the next write action to be performed is not yet completed and the server is not yet ready to receive another request.

Request for service 0x85 (ControlDTCSetting) 0x85 0x01

Call ReportMonitorAction with MonitorAction as kPrefailed

from DiagnosticMonitor Application

Call GetFaultDetectionCounter

**Step 10** [DIAGApp01]

**Step 11** [DIAGApp01]

**Step 12** [DIAGApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Configuration Parameters**

0xFFFFFF.

**during excess payload**

been performed.

RS\_Diag\_04016

[STC\\_DIAG\\_00001](#page-75-3)

- Diagnostics module:

type : Default(0x00)

Send Routing Activation Response

Diagnostic

**ID** STS\_DIAG\_00016 **State** Draft

<0x0001> are configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Implementation of method Write is

The negative response message with NRC (0x78) will be repeated by the server until the previous UDS requested service is completed and then the final negative or positive

response is received.

invoked

4

<span id="page-102-0"></span>**6.2.17 [STS\_DIAG\_00017] Utilization of the UDS service RequestDownload**

**Test Objective** Verification of the working of UDS services such as RequestDownload in the extended diagnostic

• Service instance for service RequestDownload is configured. **Summary** This test tries to find out that following UDS service RequestDownload(0x34) according to ISO

5

103 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

14229-1 shall only be executed in the extended diagnostic session and should send a negative

**(0x34) according to the ISO 14229-1 in manufacturer specific diagnos-**

Send UDS Request to overwrite the values <int1>:

Send UDS Request to Read the values of <int1>

**tic session or extended diagnostic session.**

**ID** STS\_DIAG\_00017 **State** Draft

response if called for in the default session. **Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

UDS-Service: WriteDataByIdentifier

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x2E ...

Wait for invocation.

UDS-Payload: 0x22 ...

Receive UDS response.

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

session.

Diagnostic

RS\_Diag\_04033

[STC\\_DIAG\\_00001](#page-75-3)

- Diagnostics module:

type : Default(0x00)

Send Routing Activation Response

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Configuration Parameters**

(0x7F 0x31 0x7F)

0x03).

4

104 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send UDS Request to change content of [DIAGService01]:

Send UDS request to start an Extended Diagnostic Session:

Send UDS request to change content of [DIAGService01]:

UDS-Service: Request download UDS-Payload: 0x34 0x01

UDS-Payload: 0x10 0x03

Receive UDS response.

UDS-Service: Request download UDS-Payload: 0x34 0x01

UDS-Service: DiagnosticSessionControl

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

AUTOSAR AP R21-11

Negative response received: Service not Supported in Active Session

Positive response received (0x50

Receive a positive response.

<span id="page-104-0"></span>**7 Test configuration and test steps for Logging and**

The Jenkins Server, running the job with the LT Tester, is connected via Ethernet to [ECU1] hosting the System Test Application [LTApp01] and [ECU2] hosting the System Test Application [LTApp02]. The LT Tester opens TCP connections on port 3490 and receives log messages from the LT module.

**Figure 7.1: Illustration of test setup for Logging and Tracing.**

105 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Tracing**

<span id="page-104-1"></span>**7.1 Test System**

<span id="page-104-2"></span>**7.1.1 Test configurations**

**Configuration ID** STC\_LT\_00001

**Description** Standard Jenkins server for LT test

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

Tester receives log messages every

The messages are received for all log levels in context with ID CTX1 and contain ECU ID ECU1, and Application ID APPID1.

Messages with log level Verbose are no longer received. Messages with lower log level are still coming in with

Messages with log level Debug are no longer received. Messages with lower log level are still coming in with

Messages with log level Info are no longer received. Messages with lower log level are still coming in with

Messages with log level Warn are no longer received. Messages with lower log level are still coming in with

0.5 seconds.

time-stamp.

time-stamp.

time-stamp.

time-stamp.

<span id="page-105-1"></span>**7.2.1 [STS\_LT\_00001] Receiving of log messages from LT module by external**

**Test Objective** Verification that all sent log messages from LT module are received by external Tester, that they carry

**Summary** The LT Tester has to connect to the LT module, which has to receive and forward the log messages

checked, whether the respective log messages disappear.

• Software components on [ECU1] are initialized. • Video Provider's default log level is set to Verbose.

**Test Steps Pass Criteria**

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

5

106 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

the correct attributes like Application ID and ECU ID, and that the remote control of the application's

from the Application Layer. First, log messages on all log levels with correct attributes are expected. Then the applications default log level is consecutively lowered to more restrictive values and it is

**Tester and remote control of application's default log level.**

default log level works.

Logging and Tracing

**ID** STS\_LT\_00001 **State** Draft

RS traceability will be added in next release

- LT module in ECU1 is configured properly:

- [LTApp01] has LT Application ID APPID1. - Context ID for [LTApp01] is set to CTX1

**Pre-conditions** [LT Tester] is connected to [ECU1] via TCP socket on Port 3490.

**Post-conditions** TCP connection between [LT Tester] and [ECU1] is closed.

Receive log messages with time-stamp.

STC\_LT\_00001 in [Test configurations](#page-104-2)

- ECU ID for ECU1 is set to ECU1

<span id="page-105-0"></span>**7.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [LT Tester]

**Step 2** [LT Tester]

**Step 3** [LT Tester]

**Step 4** [LT Tester]

**Step 5** [LT Tester]

to Debug.

to Info.

to Warn.

to Error.

**Configuration Parameters**

time-stamp .

4

<span id="page-106-0"></span>**7.2.2 [STS\_LT\_00002] Receiving of log messages from LT modules of several**

**Test Objective** Verification that all log messages from multiple ECUs are received and that they carry the correct

**Summary** The LT Tester has to connect to the LT modules on the different ECUs. These have to receive and

forward the log messages from the different applications in the Application Layers. First, log messages from [ECU1] on all log levels with correct attributes are expected. Then a connection to

[ECU2] is established and additional messages with correct attributes are expected.

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

attributes like Application ID and ECU ID. **ID** STS\_LT\_00002 **State** Draft

STC\_LT\_00001 in [Test configurations](#page-104-2)

- ECU ID for [ECU1] is set to ECU1 - [LTApp01] has LT Application ID APPID1. - Context ID for [LTApp01] is set to CTX1 - ECU ID for [ECU2] is set to ECU2 - [LTApp02] has LT Application ID APPID2. - Context ID for [LTApp02] is set to CTX2

**Pre-conditions** - LT Tester is connected to [ECU1] via TCP socket on Port 3490. - [LTApp01] default log level is set to Verbose. - [LTApp02] default log level is set to Verbose. **Post-conditions** TCP connections between Jenkins server and both ECUs are closed.

**Test Steps Pass Criteria**

Second LT Client connects to [ECU2] on Port 3490

5

107 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive log messages.

using TCP.

- LT modules in both ECUs are configured properly.

Logging and Tracing

**Trace to RS Criteria** RS traceability will be added in next release

**Step 6** [LT Tester]

**Step 7** [LT Tester]

**ECUs.**

**Affected**

**Functional Cluster**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [LT Tester]

**Step 2** [LT Tester]

**Configuration Parameters**

to Fatal.

to Off.

AUTOSAR AP R21-11

Messages with log level Error are no longer received. Messages with lower log level are still coming in with

No log messages are received.

Tester receives log messages every 0.5

The messages are received for all log levels in context with ID CTX1 and contain ECU ID ECU1, and Application ID

seconds.

APPID1.

Client connected.

Messages from [ECU1] are still received

Tester additionally receives log messages

The additional messages are received for log level Verbose in context with ID CTX2 and contain ECU ID ECU2, and Application ID APPID2.

from ECU2 every 0.5 seconds.

Messages with log level

Log level response as Debug/Warn/Info/Error.

Debug/Warn/Info/Error are received.

Log data provided as string in Hex

Log data provided as string in Hex

every 0.5 seconds.

4

<span id="page-107-0"></span>**7.2.3 [STS\_LT\_00003] Support of conversion function, get current active sever-**

**Test Objective** Verification that, LT module supports conversion function to get logged data in hexadecimal/binary

**Summary** LT Tester connects to ECU1 to start validation of functionalities of LT module. LT tester queries

format as a string. Verification that, LT module provides information of current severity level.

LTAPP01 to get logged data in HEX/Binary format. LTAPP01 returns logged data into string with Hex/Binary representation. LT Tester queries LTAPP01 to check current log severity level.

**Step 3** [LT Tester]

**Affected**

**Functional Cluster**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [LT Tester]

**Step 2** [LT Tester]

**Step 3** [LTAPP01]

**Step 4** [LT Tester]

**Step 5** [LTAPP01]

**Step 6** [LT Tester]

**Configuration Parameters**

Receive log messages

**ID** STS\_LT\_00003 **State** Draft

STC\_LT\_00004 in [Test configurations](#page-104-2)

- ECU ID for [ECU1] is set to ECU1 - [LTApp01] has LT Application ID APPID1. - Context ID for [LTApp01] is set to CTX1

**Pre-conditions** - LT Tester is connected to [ECU1] via TCP socket on Port 3490. - [LTApp01] default log level is set to Verbose. **Post-conditions** TCP connections between Jenkins server and both ECUs are closed.

log level to Debug/Warn/Info/Error.

hexadecimal format .

Get log data in string.

representation.

**Test Steps Pass Criteria**

Send request to query LTAPP01 log data in

Send request to query current log level.

Send request to query change of [LTApp01] default

Prepare to send log data as a string in hexadecimal

Send current log level as Debug/Warn/Info/Error.

5

108 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- LT modules on ECU1 is configured properly.

Logging and Tracing

**Trace to RS Criteria** RS traceability will be added in next release

**ity level by LT module**

Log data provided as string in binary.

4

109 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send request to query LTAPP01 log data in binary

Prepare to send log data as a string in binary

**Step 7** [LT Tester]

**Step 8** [LTAPP01]

**Step 9** [LT Tester]

format.

representation.

Get log data in string.

<span id="page-109-0"></span>**8 Test configuration and test steps for Persistency**

The Jenkins Server, running the job with the Persistency Tester is connected via Ethernet to ECU1 hosting the Persistency Test Application. The Persistency Tester is

The communication with the Persistency Test Application may take place over the Diagnostics functional cluster in form of diagnostic messages. The functionality of the Persistency Test Application described in the test steps may for example entirely be contained in routines that are implementation of subroutines of instances of the Diagnostic service RoutineControl. This service also provides a means to transport data

**Figure 8.1: Illustration of test setup for Persistency.**

110 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

from the Persistency Tester to the Persistency Test Application and vice versa.

<span id="page-109-1"></span>**8.1 Test System**

<span id="page-109-2"></span>**8.1.1 Test configurations**

**Configuration ID** STC\_PER\_00001

**ECU 1** Hardware, 192.168.100.5 **Jenkins** Jenkins Server, 192.168.100.10

supposed to check the pass criteria.

**Description** Standard Jenkins server for Persistency test

Originally written integer value is

And values of <intData> and <retInt

returned.

Data> are equal.

<span id="page-110-0"></span>**8.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Configuration Parameters**

<span id="page-110-1"></span>**8.2.1 [STS\_PER\_00001] Storing an integer in a key-value database.**

- File system contains an empty file for the key-value database.

**Summary** Integer data is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

**ID** STS\_PER\_00001 **State** Draft

[RS\_PER\_00003], [RS\_PER\_00010]

STC\_PER\_00001 in [Test configurations](#page-109-2)

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Retrieve integer from key-value database using the associated key and store it in variable <retIntData>.

<span id="page-110-2"></span>**8.2.2 [STS\_PER\_00002] Storing a float in a key-value database.**

**ID** STS\_PER\_00002 **State** Draft

[RS\_PER\_00003], [RS\_PER\_00010]

STC\_PER\_00001 in [Test configurations](#page-109-2)

**Test Objective** Verification that float data can be stored in a key-value database and that it can be retrieved again,

- File system contains an empty file for the key-value database.

5

111 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Post-conditions** TCP connection between Persistency Tester and ECU1 is closed.

using the associated key.

Persistency

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

using the associated key.

Persistency

**Test Objective** Verification, that integer data can be stored in a key-value database and that it can be retrieved again,

Originally written float value is

Originally written string value is

StringData> are equal.

And Values of <stringData> and <ret

returned.

FloatData> are equal

And Values of <floatData> and <ret

returned.

4 **Summary** Float data is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

using the associated key.

Persistency

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Configuration Parameters**

**Step 1** [PERApp01]

**Step 2** [PERApp01]

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store float <floatData> with associated key <floatKey> in

Retrieve float from key-value database using the associated

<span id="page-111-0"></span>**8.2.3 [STS\_PER\_00003] Storing a string in a key-value database.**

- File system contains an empty file for the key-value database.

**Summary** A string is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

112 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_PER\_00003 **State** Draft

[RS\_PER\_00003], [RS\_PER\_00010]

STC\_PER\_00001 in [Test configurations](#page-109-2)

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Retrieve string from key-value database using the associated key and store it in variable <retStringData>.

Store string <stringData> with associated key <stringKey> in

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

**Test Objective** Verification that string data can be stored in a key-value database and that it can be retrieved again,

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

key and store it in variable <retFloatData>.

File opened successfully.

StringData> are equal.

retrieved.

Originally written string value is

And Values of <stringData> and <ret

<span id="page-112-0"></span>**8.2.4 [STS\_PER\_00004] Storing a string in a file.**

Persistency

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Step 3** [PERApp01]

**Step 4** [PERApp01]

Close file.

Open file.

**ing it after reboot.**

Persistency

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

<retStringData>.

again using the associated key.

[RS\_PER\_00001], [RS\_PER\_00002]

STC\_PER\_00001 in [Test configurations](#page-109-2)

**ID** STS\_PER\_00005 **State** Draft

**Configuration Parameters**

**Test Objective** Verification that a string can be stored in a file and retrieved again, using a file stream.

**ID** STS\_PER\_00004 **State** Draft

[RS\_PER\_00004], [RS\_PER\_00010]

STC\_PER\_00001 in [Test configurations](#page-109-2)

value is compared to the original one.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

**Pre-conditions** - Persistency tester is connected to ECU1.

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

Write string <stringData> to file via file stream.

**Test Steps Pass Criteria**

Retrieve string from file via file stream and store it in variable

<span id="page-112-1"></span>**8.2.5 [STS\_PER\_00005] Storing an integer in a key-value database and retriev-**

**Test Objective** Verification, that integer data can be stored in a key-value database and, after a reboot, retrieved

5

113 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Summary** A string is stored in a file, using a file stream. It is then retrieved again from the file and the retrieved

- File stream successfully opened file and the file should be empty

Database file is opened.

returned.

Data> are equal.

Originally written integer value is

And Values of <intData> and <retInt

4

**Summary** Integer data is stored in a key-value database. A reboot is performed and the integer data is retrieved again from the database. The retrieved value is then compared to the original one.

- File for key-value database opened successfully and the file should be empty

<span id="page-113-0"></span>**8.2.6 [STS\_PER\_00006] Storing a string in a file and retrieving it after reboot.**

**Test Objective** Verification, that string data can be stored in a file and, after a reboot, retrieved again using a file

**Summary** String data is stored in a file using a file stream provided by the Persistency Functional Cluster. A

5

114 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- File stream successfully opened file and the file should be empty

reboot is performed and the string data is retrieved again from the file. The retrieved value is then

File system contains an empty file for the key-value database.

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Wait until ECU1 has rebooted and PERApp01 is initialized.

Retrieve integer from key-value database using the associated key and store it in variable <retIntData>.

**ID** STS\_PER\_00006 **State** Draft

STC\_PER\_00001 in [Test configurations](#page-109-2)

compared to the original one.

**Pre-conditions** - Persistency tester is connected to ECU1.

[RS\_PER\_00001], [RS\_PER\_00002], [RS\_PER\_00004]

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

Request reboot.

Open database.

stream.

Persistency

**Configuration Parameters**

**Main Test Execution**

**Step 1** [PERApp01]

**Step 2** [Persistency Tester]

**Step 3** [Persistency Tester]

**Step 4** [PERApp01]

**Step 5** [PERApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

File opened successfully.

StringData> are equal.

retrieved.

Originally written string value is

And Values of <stringData> and <ret

All storage requests are accepted

with no errors.

4

**Test Steps Pass Criteria**

Wait until ECU1 has rebooted and PERApp01 is initialized.

Retrieve string from file via file stream and store it in variable

Testing the reporting of used storage to the application.

- File system contains an empty file for the key-value database.

**ID** STS\_PER\_00007 **State** Draft

[RS\_PER\_00011], [RS\_PER\_00017]

STC\_PER\_00001 in [Test configurations](#page-109-2)

shall be denied by Persistency cluster.

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

<intData> with associated key <intKey> in key-value database, till reaching the maximum allowed limit <int

**Post-conditions** TCP connection between Persistency Tester and ECU1 is closed.

**Step 1** [PERApp01] Using a loop, store multiple copies of integer

**Pre-conditions** - Persistency tester is connected to ECU1.

MaxLimit>

<span id="page-114-0"></span>**8.2.7 [STS\_PER\_00007] Exceeding the maximum allowed limit for storage**

**Test Objective** Verification that application can't exceed the maximum limit assigned to it in persistent storage. And

- A configured max storage limit (Persistency-Deployment.maximumAllowedSize) for the application of

copies shall exceed the maximum allowed limit of storage for the application. This last storage request

size <intMaxLimit>. Limit is to be chosen as multiple of integer size (for simplicity). **Summary** Integer data is stored as multiple copies in a key-value database using a loop. At one step, the stored

- File for key-value database opened successfully and the file should be empty

5

115 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Write string <stringData> to file via file stream.

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Step 5** [PERApp01]

**Step 6** [PERApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

**Step 3** [Persistency Tester]

**Step 4** [Persistency Tester]

Close file.

Open file.

<retStringData>.

Persistency

Request reboot.

The reported used storage shall be increasing till reaching the maximum allowed limit <intMaxLimit>

Storage request is denied.

File opened successfully.

retrieved.

Originally written string value is

And Values of <stringData> (before it is encrypted) and <retStringData> (after it is decrypted) are equal.

4

<span id="page-115-0"></span>**8.2.8 [STS\_PER\_00008] Storing and retrieving a string in an encrypted file**

**Test Objective** Verification that a string can be encrypted and stored in a file and decrypted again while retrieving it

**Summary** A string is stored in a file, using a file stream, in an encrypted form. It is then retrieved again from the file and decrypted. The decrypted value is compared to the original one.

- File stream successfully opened file and the file should be empty

CryptoJob and CryptoNeed are configured referencing any arbitary Encryption/Decryption algorithm.

Interface to use: ara::per::GetCurrentKeyValueStorageSize

**Step 2** [PERApp01] Inside the loop, keep polling on the used storage of the key-value database.

(ara::core::InstanceSpecifier kvs)

**Step 3** [PERApp01] After the loop, Try to store another integer in

**ID** STS\_PER\_00008 **State** Draft

STC\_PER\_00001 in [Test configurations](#page-109-2)

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Write string <stringData> to file via file stream, using the

Retrieve string from file via file stream and store it in variable

116 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

configured job of secured storage.

the same database.

from the file.

Persistency

[RS\_PER\_00005]

**Pre-conditions** - Persistency tester is connected to ECU1.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Step 3** [PERApp01]

**Step 4** [PERApp01]

Close file.

Open file.

<retStringData>.

**Configuration Parameters**

<span id="page-116-0"></span>**9 Test configuration and test steps for Identity and**

Identity and Access Management (IAM) requires each component to implement Policy Enforcement Point (PEP), which shall contact IAM to check access authorization of the

System Test specification targets to check the PEP for Communication Management

The Jenkins Server, running the job with the IAM Tester is connected via Ethernet to

The communication with the ITA may take place over the Diagnostics functional cluster

117 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Description** Standard Jenkins server for Identity and Access Management test

**Access Management**

<span id="page-116-1"></span>**9.1 Test System**

requesting application.

<span id="page-116-2"></span>**9.1.1 Test configurations**

**Configuration ID** STC\_IAM\_00001

in form of diagnostic messages.

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

[ECU1] hosting the IAM Test Application (ITA).

The IAM Tester is supposed to check the pass criteria.

(FT-CM).

**Figure 9.1: Illustration of test setup for Identity and Access Management.**

<span id="page-117-1"></span>**9.2.1 [STS\_IAM\_00001] Rejecting local service usage by an unauthorized appli-**

**Test Objective** Verification that unauthorized applications are not allowed to use services offered by another

[RS\_IAM\_00001], [RS\_IAM\_00002], [RS\_IAM\_00007], [RS\_IAM\_00010]

- [IAMApp01] offers and registers [IAMService01], [IAMService02], and [IAMService03] - [IAMApp02] is authorized to use [IAMService02] but not [IAMService01] and [IAMService03] - [IAMApp03] is authorized to use [IAMService03] but not [IAMService01] and [IAMService02]

- [IAMApp03] can successfully use [IAMService03] but fails to use [IAMService01] and [IAMService02]

**Summary** - [IAMApp02] can successfully use [IAMService02] but fails to use [IAMService01] and [IAMService03]

5

118 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_IAM\_00001 **State** Draft

Identity and Access Management

STC\_IAM\_00001 in [Test configurations](#page-116-2)

- Software components on [ECU1] are initialized.

- [ECU1] is in Machine State Parking.

<span id="page-117-0"></span>**9.2 Test cases**

**cation**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

application.

**Pre-conditions** - IAM Tester is connected to [ECU1]

Service discovery callback with a handle for [IAMService02] is received

Service discovery callback with a handle for [IAMService03] is received

by [IAMApp02].

by [IAMApp03].

Service is not available.

Service is not available.

Service is not available.

Service is not available.

4

<span id="page-118-0"></span>**9.2.2 [STS\_IAM\_00002] Rejecting events sent by an unauthorized application**

- [IAMApp03] is authorized to subscribe for [Event11] and [Event21]

- [IAMApp02] can successfully send [Event21] but fails to send [Event22]

- [IAMApp01] offers and registers [IAMService01] and is authorized to send [Event11] and [Event12] - [IAMApp02] offers and registers [IAMService02] and is authorized to send [Event21] but not

- [IAMApp03] can successfully receive [Event11] from [IAMApp01] and [Event21] from [IAMApp02]

- [IAMApp03] fails to receive [Event12] from [IAMApp01] and [Event22] from [IAMApp02] 5

119 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Post-conditions** TCP connections between IAM Tester and [ECU1] is closed.

Offers service [IAMService01]

Offers service [IAMService02]

Offers service [IAMService03]

Requests service [IAMService02]

Requests service [IAMService03]

Requests service [IAMService01]

Requests service [IAMService03]

Requests service [IAMService01]

Requests service [IAMService02]

Identity and Access Management

[RS\_IAM\_00002], [RS\_IAM\_00007]

[Event22]

STC\_IAM\_00001 in [Test configurations](#page-116-2)

**Summary** - [IAMApp01] can successfully send [Event11] and [Event12]

**Test Objective** Verification that unauthorized applications are not allowed to send events. **ID** STS\_IAM\_00002 **State** Draft

**Test Steps Pass Criteria**

**Main Test Execution**

**Step 1** [IAMApp01]

**Step 2** [IAMApp01]

**Step 3** [IAMApp01]

**Step 4** [IAMApp02]

**Step 5** [IAMApp03]

**Step 6** [IAMApp02]

**Step 7** [IAMApp02]

**Step 8** [IAMApp03]

**Step 9** [IAMApp03]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Subscription is successful.

Subscription is successful.

[Event11]

[Event21]

is not notified.

[IAMApp03] receives notification for

Event is dropped silently. [IAMApp02]

[IAMApp03] receives notification for

[IAMApp03] does not receive notification for [Event12]

4

<span id="page-119-0"></span>**9.2.3 [STS\_IAM\_00003] Rejecting events if no application is authorized to re-**

- [IAMApp01] offers and registers [IAMService01] and is authorized to send [Event11] and [Event12] - [IAMApp02] offers and registers [IAMService02] and is authorized to send [Event21] but not

**Test Objective** Verification that unauthorized applications are not allowed to receive events. **ID** STS\_IAM\_00003 **State** Draft

Identity and Access Management

[RS\_IAM\_00002], [RS\_IAM\_00007]

STC\_IAM\_00001 in [Test configurations](#page-116-2)

**Summary** - [IAMApp01] can successfully send [Event11] and [Event12]

- [IAMApp03] is authorized to receive [Event11]

- [IAMApp02] can successfully send [Event21] but fails to send [Event22] - [IAMApp03] can successfully receive [Event11] from [IAMApp01] - [IAMApp03] fails to subscribe for [Event12], [Event21] and [Event22]

5

120 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving.

Offers service [IAMService02] with [Event21]

Subscribes for [Event11]

Subscribes for [Event21]

Sends [Event11]

Sends [Event22]

Sends [Event21]

Sends [Event12]

[Event22]

**Test Steps Pass Criteria**

Offers service [IAMService01] with [Event11] and [Event12]

**Post-conditions** TCP connections between IAM Tester and [ECU1] is closed.

**Pre-conditions** - IAM Tester is connected to [ECU1]

**Main Test Execution**

**Step 1** [IAMApp01]

**Step 2** [IAMApp02]

**Step 3** [IAMApp03]

**Step 4** [IAMApp03]

**Step 5** [IAMApp01]

**Step 6** [IAMApp02]

**Step 7** [IAMApp02]

**Step 8** [IAMApp01]

**ceive them**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Subscription is successful.

[Event11]

[Event12]

[Event21]

is not notified.

[IAMApp03] receives notification for

[Event12] is dropped and [IAMApp03] does not receive notification for

[Event21] is dropped and [IAMApp03] does not receive notification for

Event is dropped silently. [IAMApp02]

4

<span id="page-120-0"></span>**9.2.4 [STS\_IAM\_00004] Adaptive application providing access control deci-**

**Test Objective** Verification that an interface is provided by adaptive platform to facilitate access control decisions by

- [IAMApp02] is authorized to use resources controlled by [IAMApp01] - [IAMApp03] is NOT authorized to use resources controlled by [IAMApp01]

- [IAMApp02] can successfully access resources controlled by [IAMApp01] - [IAMApp03] can NOT access resources controlled by [IAMApp01]

5

121 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [IAMApp01] is an OEM application implementing PDP for access control decisions for certain

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving.

Offers service [IAMService02] with [Event21]

Subscribes for [Event11]

Sends [Event11]

Sends [Event12]

Sends [Event21]

Sends [Event22]

adaptive application.

resources

**Pre-conditions** - IAM Tester is connected to [ECU1]

**Summary** - [IAMApp01] gets requests to access resources

**ID** STS\_IAM\_00004 **State** Draft

Identity and Access Management

[RS\_IAM\_00009], [RS\_IAM\_00010]

STC\_IAM\_00001 in [Test configurations](#page-116-2)

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving.

**Test Steps Pass Criteria**

Offers service [IAMService01] with [Event11] and [Event12]

**Post-conditions** TCP connections between IAM Tester and [ECU1] is closed.

**Pre-conditions** - IAM Tester is connected to [ECU1]

**Main Test Execution**

**Step 1** [IAMApp01]

**Step 2** [IAMApp02]

**Step 3** [IAMApp03]

**Step 4** [IAMApp01]

**Step 5** [IAMApp01]

**Step 6** [IAMApp02]

**Step 7** [IAMApp02]

**sions**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

[IAMApp01] is registered as PDP in the corresponding PEP (e.g. in PER

PEP in the corresponding function cluster (e.g. PER) checks with [IAMApp01] and the request is

PEP in the corresponding function cluster (e.g. PER) checks with [IAMApp01] and the request is NOT

function cluster)

granted

granted

4

122 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Post-conditions** TCP connections between IAM Tester and [ECU1] is closed.

vehicle maintenance)

(e.g. a memory location)

(e.g. a memory location)

**Test Steps Pass Criteria**

Offers PDP for resources (e.g. memory locations related to

Send request to access resource controlled by [IAMApp01]

Send request to access resource controlled by [IAMApp01]

**Main Test Execution**

**Step 1** [IAMApp01]

**Step 2** [IAMApp02]

**Step 3** [IAMApp03]

<span id="page-122-0"></span>**10 Test configuration and test steps for Update and**

The Update and Configuration Management (UCM) is responsible for update / installation / uninstallation of an Adaptive Application, an Adaptive platform itself and its underlying Operating System.There could be two use cases, Diagnostic use case and Over The Air (OTA)use case. The System Test Specification checks the functionalities

The Jenkins Server is running the job with the UCM Tester which is connected via

**Figure 10.1: Illustration of test setup for Update and Configuration Management.**

123 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Configuration Management**

provided by UCM irrespective of the use cases mentioned earlier.

**Description** Standard Jenkins server for Update and Configuration Management test

Ethernet to the [ECU1] which is hosting the UCM Test Application.

The UCM Tester is supposed to check the pass criteria.

<span id="page-122-1"></span>**10.1 Test System**

<span id="page-122-2"></span>**10.1.1 Test configurations**

**Configuration ID** STC\_UCM\_00001

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

Payload of response contains SW version and name from UCM.

Requested package is downloaded

successfully.

<span id="page-123-1"></span>**10.2.1 [STS\_UCM\_00001] Check, if an update of a SW package is available.**

**Test Objective** Verification to check that, an Update of a SW Package is available on backend system and download

[RS\_UCM\_00010], [RS\_UCM\_00002], [RS\_UCM\_00013], [RS\_UCM\_00014]

**Summary** - UCMApp01 queries UCM to check Current SW version/name, UCMApp01 then queries to the

backend system to check if any updated are available. If any updates are available, present the list of available SW packages to user. User then selects the required package and request UCMApp01 to

the SW package, if an update is available. **ID** STS\_UCM\_00001 **State** Draft

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- [UCMApp01] is configured. - [Diagnostic module] is configured.

download the requested package.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send a request to [UCMApp01] to read current SW version

Start the mechanism to query read current SW version /

Send a request to [UCMApp01] to read available SW version

Start mechanism to read all available SW Version/Name list

Send a request to download package <xyz> from available SW version/name list received from backend system.

Start mechanism to download SW package as per specified

5

124 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive response from [UCMApp01] and store it in

Receive response from [UCMApp01] and store it in

**Pre-conditions** - UCM Tester is connected to [ECU1].

and name from UCM

name from UCM

<UCM\_SWVersion>

and name from Backend system

<backend\_SWVersion\_List>

in the request.

<span id="page-123-0"></span>**10.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

**Step 7** [UCMTester]:

**Step 8** [UCMApp01]:

**Configuration Parameters**

Downloaded SW package list is populated successfully

If result == success

an update.

Send an ACK message after successful initialization for performing

4

[RS\_UCM\_00011], [RS\_UCM\_00003], [RS\_UCM\_00023], [RS\_UCM\_00017], [RS\_UCM\_00030],

available with it. UCM supports atomic activation(i.e. After successful transfer of multiple SW packages ,activation of all the updates/SW packages can happen on a single command) User initiates multiple SW package updates. After successful update, UCMApp01 reads SW versions/name to verify that SW packages are updated successfully. If an update was not successful then it presents Failure

**Summary** - UCMApp01 intends to perform multiple SW package updates. It has multiple SW packages/Updates

Send a request to read list of downloaded SW Packages

Start mechanism to provide list of downloaded SW packages

<span id="page-124-0"></span>**10.2.2 [STS\_UCM\_00002] Update a SW package, on user request.**

**Test Objective** Verification that, a SW package is updated successfully on user request **ID** STS\_UCM\_00002 **State** Draft

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

- SW Package is downloaded and available locally to be updated.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources.

Starts mechanism to initialize it for approval.

per Package manifest (SW Version and name)

Start mechanism to update a SW package.

Send request(Trigger from user) to update a SW package

Send request (user approval) to update a SW package as

5

125 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

[RS\_UCM\_00021]

to user. **Pre-conditions** - UCM Tester is connected to [ECU1].

transfer.

- [UCMApp01] is configured. - [Diagnostic module] is configured.

**Step 9** [UCMTester]:

**Step 10** [UCMApp01]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMApp01]:

**Configuration Parameters**

ACK from UCM after successful update of SW package

SW Cluster information should be equal to the SW Cluster package that was requested to be updated.

Persistent data is updated in kvs database by UCM as expected.

Persistent data is not updated in KVS

database by UCM

4

Send a request to read progress status of an update.

Start mechanism to provide progress status of an update of

Receive response of successful update of the package.

Start mechanism to provide SW Cluster information.

Send request to get SW Cluster information

Receive response for SW Cluster information.

Send request to Activate updated packages.

Receive response of successful Activation

Start mechanism to check SW Package dependencies.

Read value of Persistent data associated with the SW

Send request (user approval)to update a SW package as

per Package manifest (SW version and name)

Send request to read progress status of an Update.

Receive response of unsuccessful update of the SW

Read value of Persistent data associated with the SW

126 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to provide progress status of an update of

Start mechanism to update a SW package

**Step 13** Repeat Steps 1 to 12, to update another SW package.

**Step 7** [UCMTester]:

**Step 8** [UCMApp01]:

**Step 9** [UCMTester]:

**Step 10** [UCMTester]:

**Step 11** [UCMApp01]:

**Step 12** [UCMTester]:

**Step 14** [UCMTester]:

**Step 15** [UCMApp01]:

**Step 16** [UCMTester]:

**Step 17** [UCMApp01]:

**Step 18** [UCMTester]:

**Step 19** [UCMApp01]:

**Step 20** [UCMTester]:

**Step 21** [UCMTester]:

**Step 22** [UCMTester]:

**Step 23** [UCMTester]:

package.

the SW package

package.

package.

SW package.

Result == success

ACK from UCM after successful installation of SW package

SW version/name received as response should be equal to the requested SW version to be installed.

Persistent data read is as expected .

<span id="page-126-0"></span>**10.2.3 [STS\_UCM\_00003] Installing a SW package on user approval.**

[RS\_UCM\_00011], [RS\_UCM\_00001], [RS\_UCM\_00013], [RS\_UCM\_00017]

**Summary** UCMApp01 has the SW package available which is to be installed. UCMTester sends user approval

for installation of a SW package to UCMApp01. UCMApp01 then queries UCM to perform SW

**Test Objective** Verification that, a SW package is installed successfully on user request. **ID** STS\_UCM\_00003 **State** Draft

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources and return Result based on availability of resource.

Send request (user approval) to install a SW package as per

Start mechanism to install a SW package and write/Store Persistent data associated with the SW package.

Response of successful installation of package

Send request to read current SW version/name

package from KVS database

Read Persistent data associated with the installed SW

127 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Package manifest (SW Version/name).

- [UCMApp01] is configured. - [Diagnostic module] is configured.

package installation. **Pre-conditions** - UCM Tester is connected to [ECU1].

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMTester]:

**Step 7** [UCMApp01]:

transfer

**Configuration Parameters**

ACK from UCM after successful uninstallation of SW package

NACK from UCM after unsuccessful installation of SW package

Persistent data should be deleted /

not available

<span id="page-127-0"></span>**10.2.4 [STS\_UCM\_00004] Uninstalling a SW package, on user request.**

**Test Objective** Verification that, a SW package is uninstalled successfully on user request. **ID** STS\_UCM\_00004 **State** Draft

[RS\_UCM\_00004], [RS\_UCM\_00005], [RS\_UCM\_00018]

**Summary** UCMApp01 has the information about the SW package to be uninstalled. UCMTester sends user

approval for uninstallation of a SW package to UCMApp01. UCMApp01 then queries UCM to perform

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

Start mechanism to uninstall a SW package.

Start mechanism to uninstall a SW package

Response of unsuccessful installation of package

Read Persistent data associated with the uninstalled SW

128 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Response of successful uninstallation of package

**Test Steps Pass Criteria**

Send request (Trigger from user) to uninstall a SW package and Persistent data associated with the SW package as per

Send request (Trigger from user) to uninstall a SW package

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- [UCMApp01] is configured. - [Diagnostic module] is configured.

SW package uninstallation.

**Pre-conditions** - UCM Tester is connected to [ECU1].

Package manifest.

as per package manifest

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

**Step 7** [UCMApp01]:

package

**Configuration Parameters**

Installation status is received as

NACK for unsuccessful Rollback

ACK from UCM after successful

Failed

rollback.

<span id="page-128-0"></span>**10.2.5 [STS\_UCM\_00005] Rollback to previous version, after corrupted SW**

**Test Objective** Verification that, a SW package is rolled back to its previous version after corrupted SW package

**Summary** - UCMTester queries UCMApp01 to update a SW package .Update of SW package fails.UCM informs

UCMApp01 about the corruption. UCMApp01 then queries UCM to roll back to the previous working

**package installation.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMTester]:

**Step 7** [UCMApp01]:

**Step 8** [UCMTester]:

**Step 9** [UCMTester]:

**Step 10** [UCMApp01]:

**Step 11** [UCMTester]:

**Configuration Parameters**

installation on an adaptive Platform

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to install a SW package as per Package

Send request to get SW package installation status.

Start mechanism to get Installation status of a requested

Send request to perform rollback to Previous SW version.

Send Request to rollback to previous SW package version.

129 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to rollback to previous SW package

Start mechanism to rollback to Previous SW version

Receive response of unsuccessful Rollback

Receive response of successful Rollback

Start mechanism to install a SW package.

Receive response of installation status.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- [UCMApp01] is configured. - [Diagnostic module] is configured.

SW version. **Pre-conditions** - UCM Tester is connected to [ECU1].

manifest.

SW package.

**ID** STS\_UCM\_00005 **State** Draft

[RS\_UCM\_00008], [RS\_UCM\_00001], [RS\_UCM\_00023]

ACK from UCM

NACK from UCM

available.

Response from [UCMApp01] regarding update history is received. Update history may contain

Response from [UCMApp01] regarding update history is not

information like-Update version ,Time stamp, Previous version ,AUTO updated ,User updated etc.

<span id="page-129-0"></span>**10.2.6 [STS\_UCM\_00006] Read update history on an adaptive platform, on de-**

**Test Objective** Verification that, an update history of an adaptive platform is available and can be read, on demand.

**Summary** - UCMApp01 queries UCM to read Update history, UCM checks if update history is available or not. If

available, it returns update information like last update time stamp, update on user approval/auto

**ID** STS\_UCM\_00006 **State** Draft

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Start mechanism to read Update history of the platform.

Send request to read update history of an adaptive platform.

Receive response from UCMApp01 with update history data.

Send request to read update history of an adaptive platform.

Start mechanism to read Update history of the platform.

Receive response from UCMApp01 with no history data.

**ID** STS\_UCM\_00007 **State** Draft

<span id="page-129-1"></span>**10.2.7 [STS\_UCM\_00007]Data Transfer from Multiple clients,Simultaneously.**

**Test Objective** Verification to check that mutiple clients can perform data transfer of SW Packages ,simultaneously.

5

130 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

[RS\_UCM\_00032]

approved. **Pre-conditions** - UCM Tester is connected to [ECU1].

- [UCMApp01] is configured. - [Diagnostic module] is configured.

**mand.**

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

SWPackageList = SW Package 1

,SW Package 2

4

- UCMApp02 also starts data trasfer of SW Package 2, simultaneously.

- UCM allows UCMApp01 /UCMApp02 to perform data Trasnfer, simultaneously.

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to UCMApp01 to transfer SW Package 1

Start mechanism to prepare for accepting SW Package 1

Start mechanism to prepare for accepting SW Package 2

Send a request to get information about transferred SW

**ID** STS\_UCM\_00008 **State** Draft

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

Receive response of list of SW Packages transferred to UCM

<span id="page-130-0"></span>**10.2.8 [STS\_UCM\_00008]Install/Update/Removal of SW Package from multiple**

5

131 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification to check that mutiple clients can perform Install/Update/Removal of SW packages,

Send request to UCMApp02 for data transfer of SW

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

[RS\_UCM\_00019]

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [UCMApp01] is configured. - [UCMApp02] is configured. - [Diagnostic module] is configured. **Summary** - UCMApp01 starts data transfer of SW package 1.

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp02]:

**Step 5** [UCMTester]:

**Affected Functional Cluster**

**Reference to Test Environment**

Package 2

Package list

**Step 6** [UCMApp01/UCMApp02]:

**clients,sequentially.**

sequentially.

Status = Reject

UCMState = Busy/READY

4

**Summary** - UCMApp01 queries UCM to Install/Update/Remove SW Package 1, UCMApp02 also queries UCM to

- UCM rejects Install/Update/Removal request from UCMApp02. UCMApp02 has to wait untill

[RS\_UCM\_00024], [RS\_UCM\_00026], [RS\_UCM\_00002]

Install/Update/Remove SW Package 2 ,simultaneously.

**Test Steps Pass Criteria**

- Software components on [ECU1] are initialized.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Send request to read current SW version.

Start mechanism to provide current SW version.

Receive response of current SW version and store it in

Send a request to Install/Update/Remove SW Package 1 to

Start mechanism to Install/Update/Remove SW Package 1.

Send a request to read current SW version to UCMApp02

Receive response as a SW version and store it in <var2>

Send a request to Install/Update/Remove SW Package 2 to

Start mechanism to Install/Update/Remove SW package

Receive response as status of Install/Update/Removal

Start mechanism to provide UCM state

state changes to READY

Send a request to UCMApp02 to get current status of UCM

Receive response as UCM state .If State = Busy ,wait untill

5

132 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to provide current SW version

UCMApp01 finishes Install/Update/Removal of SW package 1.

- [UCMApp01] is configured. - [UCMApp02] is configured. - [Diagnostic module] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

**Step 7** [UCMApp02]:

**Step 8** [UCMTester]:

**Step 9** [UCMTester]:

**Step 10** [UCMApp02]:

**Step 11** [UCMTester]:

**Step 12** [UCMTester]:

**Step 13** [UCMApp02]:

**Step 14** [UCMTester]:

<var1>.

UCMApp01.

UCMApp02

4

Send request to UCMApp02 to Install/Update/Removal SW

Start mechanism to prepare for Install/Update/Removal of

Receive response as successful Install/Update/Removal of

Start mechanism to send SW version of newly installed SW

Receive response as SW version of newly installed SW

**Test Objective** Verification to check that Install/Update operation from the client can be Cancelled.

[RS\_UCM\_00020], [RS\_UCM\_00002], [RS\_UCM\_00003]

- UCMApp01 later realises that there are some discrepancies, it issues Cancel request to cancel

**ID** STS\_UCM\_00009 **State** Draft

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

ongoing Install/Update of SW Package.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to read current version of the installed SW

Start mechanism to provide current version of SW Package.

5

133 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [UCMApp01] is configured. - [Diagnostic module] is configured. **Summary** - UCMApp01 queries UCM to install/Update a SW Package 2.

**Pre-conditions** - UCM Tester is connected to [ECU1].

Package.

<span id="page-132-0"></span>**10.2.9 [STS\_UCM\_00009]Cancel Install/Update operation of SW Package .**

**Step 15** [UCMTester]:

**Step 16** [UCMApp02]:

**Step 17** [UCMTester]:

**Step 18** [UCMTester]:

**Step 19** [UCMApp02]:

**Step 20** [UCMTester]:

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

Package 2

SW Package 2

SW Package 2

Package

Package

Send a request to read SW version

<var1> and <var2> are equal (New SW Package 2 Install/update is cancelled succesfully)

4

<span id="page-133-0"></span>**10.2.10 [STS\_UCM\_00010] Update underlying Operating System, on user re-**

[RS\_UCM\_00011], [RS\_UCM\_00023], [RS\_UCM\_00030], [RS\_UCM\_00029]

**Summary** - UCMApp01 has an Update available for underlying Operating System. User selects to update the

5

134 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

available OS package. After successful update, UCMApp01 reads SW version/name to verify that OS

package is updated successfully. If update was not successful then present Failure to user.

**Test Objective** Verification that, underlying Operating System is updated successfully on user request

**ID** STS\_UCM\_00010 **State** Draft

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

- OS Package is downloaded and available locally to be updated.

**Test Steps Pass Criteria**

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- [UCMApp01] is configured. - [Diagnostic module] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

Receive response of current SW version and store it in

Send a request to Install/Update SW Package 2

Start mechanism to Install/Update SW Package 2

Send a request to cancel ongoing Install/Update of SW

Prepare to cancel ongoing operation and send an ACK for

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

**Step 7** [UCMApp01]:

**Step 8** [UCMTester]:

**Step 9** [UCMApp01]:

**Step 10** [UCMTester]:

**quest.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

<var1>.

Package 2

successful cancellation.

Send a request to read SW version.

Start mechanism to provide SW version.

Receive response of current SW version.

If result == success

an update.

Send an ACK message after successful initialization for performing

Current SW version/name should be equal to the SW version/name requested to be Updated

ACK from UCM after successful update of OS package

4

Send request to check availability of resources for data

Start mechanism to check availability of resources.

Start mechanism to initialize it for approval.

per Package manifest (SW Version and name)

Start mechanism to update the OS package.

Send a request to read progress status of an update.

Start mechanism to provide progress status of an update of

Receive response of successful update of the OS package.

Send request to Activate updated OS package.

Receive response of successful Activation

Package manifest (SW version and name)

Start mechanism to update the OS package

Send request to read progress status of an Update.

Receive response of unsuccessful update of the OS

Start mechanism to check OS Package dependencies.

Send request (user approval) to update OS package as per

Start mechanism to provide progress status of an update of

135 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send request(Trigger from user) to update the OS package.

Send request (user approval) to update the OS package as

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMApp01]:

**Step 7** [UCMTester]:

**Step 8** [UCMApp01]:

**Step 9** [UCMTester]:

**Step 10** [UCMTester]:

**Step 11** [UCMApp01]:

**Step 12** [UCMTester]:

**Step 13** [UCMTester]:

**Step 14** [UCMApp01]:

**Step 15** [UCMTester]:

**Step 16** [UCMTester]:

**Step 17** [UCMTester]:

the OS package

package.

OS package.

transfer.

If result == success

an update.

Send an ACK message after successful initialization for performing

Current SW version/name should be equal to the SW version/name requested to be Updated

ACK from UCM after successful update of SW package

<span id="page-135-0"></span>**10.2.11 [STS\_UCM\_00011] Update Adaptive Platform's Functional Clusters, on**

[RS\_UCM\_00011], [RS\_UCM\_00023], [RS\_UCM\_00030], [RS\_UCM\_00028]

**Summary** - UCMApp01 has an Update available for Functional Cluster. User selects to update the available

- SW Package is downloaded and available locally to be updated.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources.

Send request(Trigger from user) to update the SW package

Send request (user approval) to update the SW package as

package with Functional Cluster component. After successful update, UCMApp01 reads SW version/name to verify that SW package is updated successfully. If update was not successful then

**Test Objective** Verification that, Functional Cluster is updated successfully on user request **ID** STS\_UCM\_00011 **State** Draft

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

with Functional Cluster component.

Start mechanism to initialize it for approval.

per Package manifest (SW Version and name)

Start mechanism to update the SW package.

Send a request to read progress status of an update.

Start mechanism to provide progress status of an update of

Receive response of successful update of the SW package.

5

136 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [UCMApp01] is configured. - [Diagnostic module] is configured.

present Failure to user.

**Pre-conditions** - UCM Tester is connected to [ECU1].

**user request.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMApp01]:

**Step 7** [UCMTester]:

**Step 8** [UCMApp01]:

**Step 9** [UCMTester]:

SW package.

transfer.

**Configuration Parameters**

4

Send request to Activate updated SW package.

Receive response of successful Activation

Package manifest (SW version and name)

Start mechanism to update the SW package

Send request to read progress status of an Update.

Receive response of unsuccessful update of the SW

Start mechanism to check SW Package dependencies.

Send request (user approval) to update SW package as per

Start mechanism to provide progress status of an update of

<span id="page-136-0"></span>**10.2.12 [STS\_UCM\_00012] Validate SW manifest and report invalid SW manifest**

**Test Objective** Verification that, SW manifest received during a SW update is consistent. If it is found to be inconsitent

**Summary** - Downloaded SW packages are available locally (with some discrepencies in the SW manifest). When

- SW Packages SW1 and SW2 is downloaded and available locally to be updated.

5

137 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

manifest. If there are discrepencies then it should report invalid manifest.

UCM receives a command to install the SW package, UCM first checks consistency of the SW

- SW1 is a SW package with consistent manifest, SW2 is a SW package with an inconsistent manifest.

**Step 10** [UCMTester]:

**Step 11** [UCMApp01]:

**Step 12** [UCMTester]:

**Step 13** [UCMTester]:

**Step 14** [UCMApp01]:

**Step 15** [UCMTester]:

**Step 16** [UCMTester]:

**Step 17** [UCMTester]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

the SW package

package.

**if found inconsistent.**

[RS\_UCM\_00012]

**Pre-conditions** - UCM Tester is connected to [ECU1].

then it should report manifest error.

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- Software components on [ECU1] are initialized.

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- [UCMApp01] is configured. - [Diagnostic module] is configured.

**ID** STS\_UCM\_00012 **State** Draft

AUTOSAR AP R21-11

Current SW version/name should be equal to the SW version/name requested to be Updated

If result == success

an update.

Send an ACK message after successful initialization for performing

Current SW version/name should be equal to the SW version/name requested to be updated.

Inconsistent manifest error is

reported by UCM.

4

**Test Steps Pass Criteria**

Send request to check availability of the resources for data

Send request(trigger from user) to update the SW package.

Send request (user approval) to update the SW package

Start mechanism to submit the SW package SW1 to be

Send request to get the status of the SW package update.

Start mechanism to provide progress status of an update of

Receive response of successful update of the SW package.

Send request to activate updated SW package.

Receive response of successful Activation.

Start mechanism to check SW Package dependencies.

Send request (user approval) to update the SW package

Start mechanism to submit the SW package SW2 to be

Receive response invalid manifest and update request will

<span id="page-137-0"></span>**10.2.13 [STS\_UCM\_00013] Install/Update authenticated SW package.**

**Test Objective** Verification that, the SW package being installed/updated is from an authenticated source.

5

138 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_UCM\_00013 **State** Draft

Start mechanism to check availability of resources.

Start mechanism to initialize it for approval.

**Step 1** [UCM Tester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMApp01]:

**Step 7** [UCMTester]:

**Step 8** [UCMApp01]:

**Step 9** [UCMTester]:

**Step 10** [UCMTester]:

**Step 11** [UCMApp01]:

**Step 12** [UCMTester]:

**Step 13** [UCMTester]:

**Step 14** [UCMApp01]:

**Step 15** [UCMTester]:

SW2.

updated to UCM.

be discarded.

transfer.

SW1.

updated to UCM.

the SW package SW1.

If result = = success.

ACK from UCM of successful authentication of the SW package.

ACK of successful update/install of

NACK for signature authentication

the SW package.

failure.

4

**Summary** - SW package to be updated/installed is available locally. If the signature of the SW package does not

- SW Package SW1 with valid signature, SW package SW2 with invalid signature are downloaded and

Update and Configuration Management

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- [UCMApp01] is configured. - [Diagnostic module] is configured.

match then discard the operation.

- [ECU1] is in Machine State Parking.

available locally to be updated/installed. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to check availability of the resources for the

Start mechanism to check availability of the resources.

Send request to update/install the SW package SW1.

Start mechanism to submit SW package SW1 to be

Send a request to read progress status of an update.

Start mechanism to provide status of the update/install.

Send a request to update/install SW package SW2.

Start mechanism to submit SW package SW2 to be

<span id="page-138-0"></span>**10.2.14 [STS\_UCM\_00014] Check, if an update is available and syncing with**

**Test Objective** Verification to check that, UCM Master shall check if Update of a SW Package is available on back-end

5

139 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

system and download the SW package, if an update is available.

**ID** STS\_UCM\_00014 **State** Draft

[RS\_UCM\_00006]

**Pre-conditions** - UCM Tester is connected to [ECU1].

data transfer.

installed/updated to UCM.

installed/updated to UCM.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCM Tester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMApp01]:

**Step 7** [UCMTester]:

**Step 8** [UCMApp01]:

**backend server.**

**Configuration Parameters**

4

**Summary** - Back-end system queries to the UCM Master to check te the available software packages. UCM

- Software components on [ECU1]and [ECU2] are initialized.

- [ECU1] and [ECU2] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and OTA Client is closed.

Notify CampaignState Idle to [OTA Client]

Notify CampaignState Idle to [UCMTester]

Notify CampaignState Syncing to [OTA Client]

Notify CampaignState Syncing to [UCMTester]

Receive response from [UCM] and store it in

Receive list of available software packages from

5

140 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Send a request to OTA Client for current SW version and

Start the mechanism to query read current SW version / name from UCM Master using GetSwClusterInfo.

Start the mechanism to query read current SW version /

Master queries UCMAPP01 to check Current SW version/name, if any updates are available then the vehicle package and software packages are downloaded from back-end server to UCM Master.

Update and Configuration Management

[RS\_UCM\_00033], [RS\_UCM\_00036]

STC\_UCM\_00001 in [Test configurations](#page-122-2)

- OTA Client connected to UCM Master. - UCM Master is connected to all UCM. - UCM Tester is connected to [ECU1]. - [ECU1] and [ECU2] are connected.

- [OTA Client] is configured. - [UCM Master] is configured. - [UCMApp01] is configured. - [Diagnostic module] is configured.

**Pre-conditions** - UCM Tester is connected to OTA client.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMMaster]:

**Step 2** [OTA Client]:

**Step 3** [UCMTester]:

**Step 4** [UCMMaster]:

**Step 5** [OTA Client]:

**Step 6** [OTA Client]:

**Step 7** [UCMMaster]:

**Step 8** [UCMMaster]:

**Step 9** [OTA Client]:

name.

name from UCM.

<UCM\_SWVersion>.

[UCMMaster].

**Configuration Parameters**

AUTOSAR AP R21-11

CampaignState Notification received

CampaignState Notification received

by UCM tester.

by UCM tester.

Payload of response contains SW version and name from all UCM aggregated by UCM Master.

Downloads Software package

CampaignState Notification received

Downloads Software package

successfully.

by UCM tester.

successfully.

4

Receive list of available software packages from [OTA

Send vehicle package and required software packages to

Notify CampaignState VehiclePackage Transfer to [OTA

Notify CampaignState VehiclePackage Transfer to

Transfer required software packages to [UCMMaster].

**Test Objective** Verification to check that, UCM Master shall orchestrate the update of software package downloaded

**Summary** - UCM Master parses the Vehicle package manifest and orchestrate the vehile update campaign. 5

141 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[RS\_UCM\_00034], [RS\_UCM\_00035], [RS\_UCM\_00036], [RS\_UCM\_00037], [RS\_UCM\_00038],

<span id="page-140-0"></span>**10.2.15 [STS\_UCM\_00015] Orchestrating a vehicle update.**

**ID** STS\_UCM\_00015 **State** Draft

Update and Configuration Management

[RS\_UCM\_00042], [RS\_UCM\_00043]

- [Vehicle State Manager] is configured. - [Driver Application] is configured. - [UCM Master] is configured. - [UCMApp01] is configured. - [Diagnostic module] is configured.

Compute the required software update

Transfer vehicle package to [UCMMaster].

**Step 10** [UCMTester]:

**Step 11** [UCMTester]:

**Step 12** [UCMTester]:

**Step 13** [OTA Client]:

**Step 14** [UCMMaster]:

**Step 15** [OTA Client]:

**Step 16** [OTA Client]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Client].

[OTA Client].

Client].

[UCMTester].

from backend.

STC\_UCM\_00015

- [OTA Client] is configured.

Downloads Vehicle package

Notification received by [OTA Client].

Notification received by [UCM Tester]

Notification received by [UCM

Notification received by [UCM

Downloads Vehicle package successfully in UCM.

Notification received by [OTA Client].

Notification received by [UCM Tester].

Notification received by [OTA Client]

Notification received by [UCM Tester].

Notification received by [UCM

Master].

successfully.

Master].

Master].

4

**Pre-conditions** - UCM Tester is connected to OTA client.

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [OTA Client]:

**Step 3** [UCMMaster]:

**Step 4** [OTA Client]:

**Step 5** [UCMMaster]:

**Step 7** [UCMMaster]:

**Step 9** [UCMMaster]:

**Step 10** [OTA Client]:

**Step 11** [UCMMaster]:

**Step 12** [UCMMaster]:

**Step 13** [OTA Client]:

**Step 14** [UCMMaster]:

**Step 15** [Vehicle State Manager]:

[OTA Client].

[UCMTester].

**Step 8** [Driver Application]:

Client].

Tester].

**Step 6** [Vehicle State Manager]:

- OTA Client connected to UCM Master. - UCM Master is connected to all UCM.

- UCM Tester is connected to [ECU1]. - [ECU1] and [ECU2] are connected.

Transfer vehicle package to [OTA Client].

Transfer vehicle package to [UCMMaster].

Send request for safety policy.

Send safe to update notification.

Sends user approval for transfer.

Transfer software package to [UCM].

Send request for safety policy.

Send safe to update notification.

Send request for user approval for transfer.

- UCM Master is connected to Vehicle State Manager. - UCM Master is connected to Driver Application.

- [ECU1] and [ECU2] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and OTA Client is closed.

**Test Steps Pass Criteria**

Notify CamapignState as APPROVAL\_TRANSFER to [OTA

Notify CamapignState as APPROVAL\_TRANSFER to [UCM

Notify CamapignState as TRANSFERRING to [OTA Client].

Notify CamapignState as TRANSFERRING to [UCM Tester].

Notify CamapignState as APPROVAL\_PROCESSING to

Notify CamapignState as APPROVAL\_PROCESSING to

5

142 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Software components on [ECU1]and [ECU2] are initialized.

Notification received by [UCM

Notification received by [OTA Client].

Notification received by [UCM Tester].

Notification received by [OTA Client].

Notification received by [UCM Tester].

Notification received by [UCM

Notification received by [UCM

Notification received by [OTA Client].

Notification received by [UCM Tester]

Notification received by [OTA Client].

Notification received by [UCM Tester].

Activation history from [UCM master].

Master].

Master].

Master].

4

Send request for user approval for processing.

Notify CamapignState as PROCESSING to [OTA Client].

Notify CamapignState as PROCESSING to [UCMTester].

Notify CamapignState as APPROVAL\_ACTIVATE to [OTA

Notify CamapignState as APPROVAL\_ACTIVATE to

Sends user approval for processing.

Process software package to [UCM].

Send request for safety policy.

Send safe to update notification.

Sends user approval for activate.

Activate software package to [UCM].

finish software package to [UCM].

Gethistory request to [UCMMaster].

Send request for user approval for activate.

Notify CamapignState as ACTIVATED to [OTA Client].

Notify CamapignState as ACTIVATED to [UCMTester].

Notify CamapignState as IDLE to [OTA Client].

Notify CamapignState as IDLE to [UCMTester].

143 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 16** [UCMMaster]:

**Step 18** [UCMMaster]:

**Step 19** [OTA Client]:

**Step 20** [UCMMaster]:

**Step 21** [UCMMaster]:

**Step 22** [OTA Client]:

**Step 23** [UCMMaster]:

**Step 25** [UCMMaster]:

**Step 27** [UCMMaster]:

**Step 28** [UCMMaster]:

**Step 29** [OTA Client]:

**Step 30** [UCMMaster]:

**Step 31** [UCMMaster]:

**Step 32** [OTA Client]:

**Step 33** [OTA Client]:

**Step 26** [Driver Application]:

**Step 24** [Vehicle State Manager]:

Client].

[UCMTester].

**Step 17** [Driver Application]:

<span id="page-143-0"></span>**11 Test configuration and test steps for E2E**

**Figure 11.1: Illustration of test setup for STC-E2E-00001.**

144 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Description** Nominal AP Apps for E2E Protection + Corrupting App Intervention

**Protection**

**Configuration ID** STC\_E2E\_00001

**Configuration ID** STC\_E2E\_00002

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

<span id="page-143-2"></span>**11.1.1 Test configurations E2E Protection**

**Description** Nominal AP Apps for E2E Protection

<span id="page-143-1"></span>**11.1 Test System**

**Figure 11.2: Illustration of test setup for STC-E2E-00002.**

The Jenkins Server, running the job with the E2E protection test ([E2E Tester]) is con-

The communication between [E2E Tester] and the applications on ECU may take place

<span id="page-144-1"></span>**11.2.1 [STS\_E2E\_00001] E2E Protection from AP to AP (Event Communication)**

- The existing communication services comprise the following (service & data names are arbitrary):

**Test Objective** To verify that the E2E protection is done properly between applications in adaptive platforms

- [E2EService01]: Offered by [E2EApp01], requested by [E2EApp02].

5

145 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- <Data1> is protected by E2E, sent by [E2EApp01] and received by [E2EApp02].

over the Diagnostics functional cluster in form of diagnostic messages.

nected via Ethernet to [ECU1] and [ECU2].

Safety

<span id="page-144-0"></span>**11.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

The [E2E Tester] is supposed to collect the results.

**ID** STS\_E2E\_00001 **State** Draft

- Event based communication.

**Trace to RS Criteria** [RS\_E2E\_08539], [RS\_E2E\_08540], [RS\_E2E\_08543], [RS\_E2E\_08544]

STC\_E2E\_00001 in [Test configurations E2E Protection](#page-143-2)

[E2EApp02] reads ProfileCheckStatus = Ok

[E2EApp02] receives correct value of

<Data1> is always received with correct

ProfileCheckStatus is always = OK except

[E2EApp02] reads ProfileCheckStatus =

<Data1>

values.

Step8

Repeated

4 **Summary** [E2EService01] is offered by [E2EApp01] on ECU1 and is requested by [E2EApp02] on ECU2. [E2EApp01] sends <Data1> to [E2EApp02] in a certain cycle time. If it cannot be sent within a certain cycle time, E2E will detect an error.

- [E2EApp01] and [E2EApp02] are shut down according to Machine State.

**Pre-conditions** - [E2E Tester] is connected to both ECUs.

**Post-conditions** E2E Tester is disconnected to both ECUs.

started up.

values.

**Step 7** Repeat setp4 to step6 for 10 times.

from Execution Manager.

Offer service [E2EService01].

Request service [E2EService01].

The length of <Data1> is 4kbyte

Execute Update for <Data1>.

Repeated in a certain cycle time.

Wait for more than cycle time.

certain cycle time.

(Note that not all test steps are represented exactly.)

Send E2E protected <Data1> with arbitrary

Call GetProfileCheckStatus() for <Data1>.

Every time length of <Data1> is changed.

<Data1> is not sent once in 10 times within a

The following sequence diagram shows the schematic operation of STS\_E2E\_00001.

146 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Main Test Execution**

**Step 1** [E2E Tester]

**Step 2** [E2EApp01]

**Step 3** [E2EApp02]

**Step 4** [E2EApp01]

**Step 5** [E2EApp02]

**Step 6** [E2EApp02]

**Step 8** [E2EApp01]

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request for change of Machine State to Driving

Machine State for ECU1 and ECU2 are changed to Driving, and [E2EApp01] and [E2EApp02] are

**Figure 11.3: Sequence diagram of STS\_E2E\_00001.**

<span id="page-146-0"></span>**11.2.2 [STS\_E2E\_00002] Corrupting App Affecting Communication**

**ID** STS\_E2E\_00002 **State** Draft

Safety

[RS\_E2E\_08548]

**Affected Functional**

**Reference to Test Environment**

**Cluster**

**Test Objective** To verify that the Corrupting App to simulate a corrupted communication is detected by E2E

**Trace to RS Criteria** [RS\_E2E\_08529], [RS\_E2E\_08534], [RS\_E2E\_08545], [RS\_E2E\_08546], [RS\_E2E\_08547],

5

147 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

STC\_E2E\_00002 in [Test configurations E2E Protection](#page-143-2)

4

- [E2EService01]: Offered by [E2EApp01], requested by [E2EApp02].

**Summary** [E2EService01] is offered by [E2EApp01] on ECU1 and is requested by [E2EApp02] on ECU2.

[E2EApp02] detects the corrupted data thanks to the E2E protection.

- [E2EApp01] and [E2EApp02] are shut down according to Machine State.

[E2EApp01] sends <Data1> to [E2EApp02].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request for change of Machine State to Driving

Machine State for ECU1 and ECU2 are changed to Driving, and [E2EApp01] and [E2EApp02] are

Send E2E protected <Data1> twice with arbitrary

• Call GetProfileCheckStatus() for

• Call GetE2EStateMachineState()

5

148 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

corrupted data.

**Pre-conditions** - [E2E Tester] is connected to both ECUs.

**Post-conditions** E2E Tester is disconnected to both ECUs.

started up.

values.

from Execution Manager.

Offer service [E2EService01].

<Data1>

Request service [E2EService01].

- <Data1> is protected by E2E, sent by [E2EApp01] and received by [E2EApp02].

- The existing communication services comprise the following (service & data names are arbitrary):

- [E2EDataCorrupter01] to send <Data1>, with similar message format as sent by [E2EApp01]

[E2EDataCorrupter01] sends the same communication data sent by [E2EApp01], but it has

[E2EApp02]

• reads ProfileCheckStatus = Ok

• reads SMState = Valid

- maxDeltaCounter is set to 5. - windowSizeInit is set to 2. - windowSizeValid is set to 2. - windowSizeInvalid is set to 2. - minOkStateInit is set to 1. - maxErrorStateInit is set to 1. - minOkStateValid is set to 1. - maxErrorStateValid is set to 1. - minOkStateInvalid is set to 1. - maxErrorStateInvalid is set to 1. - clearFromValidToInvalid is set to 0. - Event based communication.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [E2E Tester]

**Step 2** [E2EApp01]

**Step 3** [E2EApp02]

**Step 4** [E2EApp01]

**Step 5** [E2EApp02]

• reads ProfileCheckStatus = Error

• reads ProfileCheckStatus = Error

• reads ProfileCheckStatus = Ok

[E2EApp02]

[E2EApp02]

[E2EApp02]

[E2EApp02]

[E2EApp02]

(CRC error) • reads SMState = Valid

(CRC error)

• reads SMState = Invalid

• reads SMState = Valid

• reads ProfileCheckStatus = WrongSequence • reads SMState = Valid

• reads ProfileCheckStatus =

• reads SMState = Invalid

Repeated

4

Send the same communication data as <Data1> sent by [E2EApp01], but it has corrupted data.

Send the same communication data as <Data1> sent by [E2EApp01], but it has the corrupted

Send E2E protected <Data1> with arbitrary

(The Counter value which added maxDeltaCounter or more should be set.)

Send the same communication data as <Data1> sent by [E2EApp01], but it has the corrupted Counter field and the recalculated CRC field for

Send the same communication data as <Data1> sent by [E2EApp01], but it has the same Counter

The following sequence diagram shows the schematic operation of STS\_E2E\_00002.

149 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 6** [E2EDataCorrupter01]

**Step 7** [E2EDataCorrupter01]

**Step 9** [E2EDataCorrupter01]

**Step 10** [E2EDataCorrupter01]

**Step 8** [E2EApp01]

DataID field.

values.

<Data1>.

value as last time.

(Note that not all test steps are represented exactly.)

**Figure 11.4: Sequence diagram of STS\_E2E\_00002.**

<span id="page-149-0"></span>**11.2.3 [STS\_E2E\_00003] E2E Protection from AP to AP (Method Communica-**

**Test Objective** To verify that the E2E protection is done properly between applications in adaptive platforms

5

150 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_E2E\_00003 **State** Draft

Safety

**tion)**

**Affected Functional**

**Cluster**

4

- [E2EService01]: Offered by [E2EApp01], requested by [E2EApp02]. - [E2EService01] service receives requested services synchronously.

**Summary** [E2EService01] is offered by [E2EApp01] on ECU1 and is requested by [E2EApp02] on ECU2.

- [E2EApp01] and [E2EApp02] are shut down according to Machine State.

- The existing communication services comprise the following (service & data names are arbitrary):

The [E2EApp02] on [ECU2] receives data over service [E2EService01] from [E2EApp01] as

[E2EApp02]

value.

service [E2EService01].

Data is received from [E2EApp01] over

ProfileCheckStatus is always = Ok [E2EApp02] always receives the correct

[E2EApp02] reads ProfileCheckStatus = Ok

STC\_E2E\_00001 in [Test configurations E2E Protection](#page-143-2)

- <Data1> is an argument to the [E2EService01].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request for change of Machine State to Driving

Machine State for ECU1 and ECU2 are changed to Driving, and [E2EApp01] and [E2EApp02] are

- Method based communication.

synchronous service call.

from Execution Manager.

Offer service [E2EService01].

Call GetProfileCheckStatus().

Every time <Data1> is changed.

argument <Data1>.

Store received data. **Step 7** Repeat setp3 to step6 for multiple times.

(Note that not all test steps are represented exactly.)

[E2EApp01].

Request service [E2EService01] with the

Receive data over service [E2EService01] from

The following sequence diagram shows the schematic operation of STS\_E2E\_00003.

151 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Pre-conditions** - [E2E Tester] is connected to both ECUs.

**Post-conditions** E2E Tester is disconnected to both ECUs.

started up.

**Trace to RS Criteria** [RS\_E2E\_08541]

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [E2E Tester]

**Step 2** [E2EApp01]

**Step 3** [E2EApp02]

**Step 4** [E2EApp02]

**Step 5** [E2EApp02]

**Step 6** [E2EApp02]

**Configuration Parameters**

**Figure 11.5: Sequence diagram of STS\_E2E\_00003.**

152 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-152-0"></span>**12 Test configuration and test steps for Time**

**Figure 12.1: Illustration of test setup for Time Synchronization.**

The Jenkins Server, running the job with the Time Synchronization test ([TS Tester]) is connected via Ethernet to [ECU1] hosting the System Test Application [TSApp01] and

The communication between [TS Tester] and the applications on ECU may take place

153 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

over the Diagnostics functional cluster in form of diagnostic messages.

[ECU2] hosting the System Test Application [TSApp02].

The [TS Tester] is supposed to collect the results.

**Description** Standard Jenkins server for Time Synchronization test

**Synchronization**

<span id="page-152-1"></span>**12.1 Test System**

<span id="page-152-2"></span>**12.1.1 Test configurations**

**Configuration ID** STC\_TS\_00001

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

The Offset Slave TB on [ECU1] is found

Rate deviation is got successfully.

Time Base Status is got successfully.

The getType is Offset Slave TB.

successfully.

<span id="page-153-0"></span>**12.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [TS Tester]

**Step 2** [TSApp01]

**Step 3** [TSApp01]

**Step 4** [TSApp01]

**Step 5** [TSApp01]

**Step 6** [TSApp01]

**Step 7** [TSApp01]

**Configuration Parameters**

**Cluster**

<span id="page-153-1"></span>**12.2.1 [STS\_TS\_00001] Check APIs of Offset Slave TimeBase (TB)**

**Test Objective** Verification that whether APIs of a Offset Slave TB can be used correctly.

**Trace to RS Criteria** [RS\_TS\_00005], [RS\_TS\_00012], [RS\_TS\_00013], [RS\_TS\_00017], [RS\_TS\_00021],

- [ECU1] has a Offset Slave TB and a Synchronized Slave TB. - [ECU2] has a Offset Master TB and a Synchronized Master TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Mater TB on [ECU2].

**ID** STS\_TS\_00001 **State** Draft

[RS\_TS\_00026], [RS\_TS\_00030]

- [ECU1] is synced by [ECU2]. - [ECU2] is Global Time Master.

**Summary** Verification that [TSApp01] can use APIs of Offset Slave TB.

- [ECU1] is in Machine State Parking.

**Test Steps Pass Criteria**

from Execution Manager.

and [TSApp01] is started up.

Find the Offset Slave TB on [ECU1].

Configure the Offset Slave TB on [ECU1].

Get rate deviation of the Offset Slave TB on

Get Time Base Status of the Offset Slave TB on

Get a getType of the Offset Slave TB on [ECU1].

5

154 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Set Offset value of the Offset Slave TB on

Request for change of Machine State to Driving

Machine State for [ECU1] is changed to Driving,

- [TSApp01] is shut down according to Machine State.

**Pre-conditions** - [TS Tester] is connected to [ECU1].

**Post-conditions** [TS Tester] is disconnected to [ECU1].

[ECU1].

[ECU1].

[ECU1].

STC\_TS\_00001 in [Test configurations](#page-152-2)

Time Synchronization

Offset value is the value set in Step 7.

Current time is got successfully.

Current time is the specified time.

4

Get Offset value of the Offset Slave TB on

Get current time of the Offset Slave TB on

Start the timer of the Offset Slave TB on [ECU1] so that the timer will expire at the specified time.

When time-up is notified. Get current time of the

<span id="page-154-0"></span>**12.2.2 [STS\_TS\_00002] TimeSynchronization of applications between ECUs.**

**Test Objective** Verification that synchronization between the application on [ECU1] and [ECU2] can correctly be

- [ECU1] has a Offset Slave TimeBase(TB) and a Synchronized Slave TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The existing communication services comprise the following (service & data names are arbitrary):

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Mater TB on [ECU2].

• [TSService01]: Offered by [TSApp01], requested by [TSApp02]. • [TSService01]: [TSApp01] send a synchronization time to [TSApp02].

- [TSApp01] and [TSApp02] are shut down according to Machine State.

5

155 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

Offset Slave TB on [ECU1].

**ID** STS\_TS\_00002 **State** Draft

- [ECU1] is synced by [ECU2]. - [ECU2] is Global Time Master.

- Event based communication.

**Pre-conditions** - [TS Tester] is connected to both ECUs.

**Post-conditions** [TS Tester] is disconnected to both ECUs.

**Summary** Verification that [TSApp01] and [TSApp02] can be synchronized.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

**Trace to RS Criteria** [RS\_TS\_00005], [RS\_TS\_00026], [RS\_TS\_20052], [RS\_TS\_20053]

STC\_TS\_00001 in [Test configurations](#page-152-2)

Time Synchronization

**Step 8** [TSApp01]

**Step 9** [TSApp01]

**Step 10** [TSApp01]

**Step 11** [TSApp01]

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

**Cluster**

[ECU1].

[ECU1].

done.

The Offset Slave TB on [ECU1] is found

The Offset Master TB on [ECU2] is found

Both current times are almost same.

successfully.

successfully.

4

Request for change of Machine State to Driving

Machine State for [ECU1] and [ECU2] are changed to Driving, and [TSApp01] and

from Execution Manager.

[TSApp02] are started up.

Offer service [TSService01].

Request service [TSService01].

Find the Offset Slave TB on [ECU1].

Configure the Offset Slave TB on [ECU1].

Configure the Offset Master TB on [ECU2].

Get current time of the Offset Slave TB on

Decide a future synchronization time based on the current time so that [TSApp01] and [TSApp02] will be notified simultaneously and

Start the timer of the Offset Slave TB on [ECU1] so that the timer will expire at the synchronization

Send the synchronization time to [TSApp02].

Get current time of the Offset Master TB on

Start the timer of the Offset Master TB on [ECU2] so that the timer will expire at the synchronization

Get the current time and store the current time.

156 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive the synchronization time from

Receive notify from the timer at the

synchronization time.

Find the Offset Master TB on [ECU2].

**Step 1** [TS Tester]

**Step 2** [TSApp01]

**Step 3** [TSApp02]

**Step 4** [TSApp01]

**Step 5** [TSApp01]

**Step 6** [TSApp02]

**Step 7** [TSApp02]

**Step 8** [TSApp01]

**Step 9** [TSApp01]

**Step 10** [TSApp01]

**Step 11** [TSApp01]

**Step 12** [TSApp02]

**Step 13** [TSApp02]

**Step 14** [TSApp02]

[ECU1].

sync then.

[TSApp01].

[ECU2].

time.

**Step 15** [TSApp01][TSApp02]

**Step 16** [TSApp01][TSApp02]

time.

**Figure 12.2: Sequence diagram of STS\_TS\_00002. [e.g] TSApp01 and TSApp02 sync at**

157 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**7:05.**

The Offset Master TB on [ECU2] is found

The Synch Master TB on [ECU2] is found

The getType is Offset Master TB.

Offset value is the value set in Step 5.

Current time is approximately that Offset value got in Step 6 added time value got in

Current time is got successfully.

successfully.

successfully.

Step 7.

<span id="page-157-0"></span>**12.2.3 [STS\_TS\_00003] Check APIs of Offset Master TimeBase (TB) which do**

**Test Objective** Verification that whether APIs of Offset Master TB can be used correctly.

**Trace to RS Criteria** [RS\_TS\_00005], [RS\_TS\_00012], [RS\_TS\_00013], [RS\_TS\_00017], [RS\_TS\_00026],

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

**Summary** Test case 3 calls APIs of Offset Master TB on [ECU2] and confirms whether it works properly.

- The Offset Master TB on [ECU2] depend on the Synchronized Master TB on [ECU2].

The test scope is APIs which impact only Offset Master TB on [ECU2], do not impact Sync Master

**ID** STS\_TS\_00003 **State** Draft

STC\_TS\_00001 in [Test configurations](#page-152-2)

- [ECU2] is in Machine State Parking.

**Test Steps Pass Criteria**

from Execution Manager.

and [TSApp02] is started up.

Find the Offset Master TB on [ECU2].

Find the Synch Master TB on [ECU2].

Get a getType of the Offset Master TB on

Set Offset value of the Offset Master TB on

Get Offset value of the Offset Master TB on

Get current time of the Synch Master TB on

Get current time of the Offset Master TB on

5

158 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Request for change of Machine State to Driving

Machine State for [ECU2] is changed to Driving,

- [TSApp02] is shut down according to Machine State.

- [ECU2] is Global Time Master.

Time Synchronization

[RS\_TS\_00029]

TB on [ECU2]. **Pre-conditions** - [TS Tester] is connected to [ECU2].

**Post-conditions** [TS Tester] is disconnected to [ECU2].

[ECU2].

[ECU2].

[ECU2].

[ECU2].

[ECU2].

**not impact other TB.**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [TS Tester]

**Step 2** [TSApp02]

**Step 3** [TSApp02]

**Step 4** [TSApp02]

**Step 5** [TSApp02]

**Step 6** [TSApp02]

**Step 7** [TSApp02]

**Step 8** [TSApp02]

**Configuration Parameters**

**Cluster**

Current time is the specified time.

The Offset Master TB on [ECU2] is found

The Synch Master TB on [ECU2] is found

successfully.

successfully.

4

<span id="page-158-0"></span>**12.2.4 [STS\_TS\_00004] Check APIs of Offset Master TB which impact Sync**

**Test Objective** Verification that APIs of Offset Master TB which impact Sync Master TB work properly and APIs of

Start the timer of the Offset Master TB on [ECU2], so that the timer will expire at the

When time-up is notified. Get current time of the

Time Base Status of Offset Master TB work properly.

**Trace to RS Criteria** [RS\_TS\_00010], [RS\_TS\_00014], [RS\_TS\_00015], [RS\_TS\_00018], [RS\_TS\_00021],

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

**Summary** Set rate correction of Offset Master TB and confirm it is reflected by the value of rate deviation of

Get Time Base Status by calling API and confirm that It is got successfully.

5

159 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- The Offset Master TB on [ECU2] depend on the Synchronized Master TB on [ECU2].

Set Global time of Offset Master TB and confirm it is reflected by Offset Master TB and Sync

Set User data of Offset Master TB and confirm it is reflected by Offset Master TB and Sync Master

specified time.

Offset Master TB on [ECU2].

**ID** STS\_TS\_00004 **State** Draft

STC\_TS\_00001 in [Test configurations](#page-152-2)

Offset Master TB and Sync Master TB .

- [ECU2] is in Machine State Parking.

**Test Steps Pass Criteria**

from Execution Manager.

and [TSApp02] is started up.

Find the Offset Master TB on [ECU2].

Find the Synch Master TB on [ECU2].

Request for change of Machine State to Driving

Machine State for [ECU2] is changed to Driving,

- [TSApp02] is shut down according to Machine State.

- [ECU2] is Global Time Master.

Time Synchronization

[RS\_TS\_00026]

Master TB.

**Pre-conditions** - [TS Tester] is connected to [ECU2].

**Post-conditions** [TS Tester] is disconnected to [ECU2].

TB.

**Step 9** [TSApp02]

**Step 10** [TSApp02]

**Master TB.**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [TS Tester]

**Step 2** [TSApp02]

**Step 3** [TSApp02]

**Configuration Parameters**

**Cluster**

The value of rate deviation is the value set in

The value of rate deviation is the value set in

The time is approximately the value set in

The time is approximately the value set in

The time is approximately the value set in

The time is approximately the value set in

Time Base Status is got successfully.

The value of User Data is the value set in

Update Counter is got successfully.

Synch Status is got successfully.

Status Flag is got successfully.

Creation Time is got successfully.

Step 4 minus one.

Step 4 minus one.

step 7.

step 7.

step 10.

step 10.

Step 13.

4

Set rate correction of the Offset Master TB on

Get rate deviation of the Offset Master TB on

Get rate deviation of the Synch Master TB on

Set Global time of the Offset Master TB on

Get current time of the Offset Master TB on

Get current time of the Synch Master TB on

Set Global time of the Offset Master TB on [ECU2] by API of <UpdateTime>.

Get current time of the Offset Master TB on

Get current time of the Synch Master TB on

Set User Data of the Offset Master TB on

Get Time Base Status of the Offset Master on

Get User Data of the Time Base Status of the

Get Update Counter of the Time Base Status of

Get Synch Status of the Time Base Status of the

Get Status Flag of the Time Base Status of the

Get Creation Time of the Time Base Status of

5

160 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Offset Master on [ECU2].

the Offset Master on [ECU2].

Offset Master on [ECU2].

Offset Master on [ECU2].

the Offset Master on [ECU2].

[ECU2] by API of <SetTime>.

**Step 4** [TSApp02]

**Step 5** [TSApp02]

**Step 6** [TSApp02]

**Step 7** [TSApp02]

**Step 8** [TSApp02]

**Step 9** [TSApp02]

**Step 10** [TSApp02]

**Step 11** [TSApp02]

**Step 12** [TSApp02]

**Step 13** [TSApp02]

**Step 14** [TSApp02]

**Step 15** [TSApp02]

**Step 16** [TSApp02]

**Step 17** [TSApp02]

**Step 18** [TSApp02]

**Step 19** [TSApp02]

[ECU2].

[ECU2].

[ECU2].

[ECU2].

[ECU2].

[ECU2].

[ECU2].

[ECU2].

[ECU2].

Time Leap is got successfully.

Time Base Status is got successfully.

The value of User Data is the value set in Step 13. User data is common value between Offset Master TB and Sync Master TB.

4

<span id="page-160-0"></span>**12.2.5 [STS\_TS\_00005] Check APIs of Offset Master TB which impact Offset**

Get Time Leap of the Time Base Status of the

Get Time Base Status of the Sync Master on

Get User Data of the Time Base Status of the

**Test Objective** Verification that APIs of setting Global Time and User data work properly.

**Trace to RS Criteria** [RS\_TS\_00007], [RS\_TS\_00010], [RS\_TS\_00011], [RS\_TS\_00015], [RS\_TS\_00021],

- [ECU1] has a Offset Slave TimeBase(TB) and a Synchronized Slave TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The existing communication services comprise the following (service & data names are arbitrary):

Set Global time of Offset Master TB and confirm it is reflected by Offset Master TB on [ECU2] and

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Master TB on [ECU2].

• [TSService01]: Offered by [TSApp02], requested by [TSApp01].

**Summary** Set User data of Offset Master TB and confirm it is reflected by Offset Master TB on [ECU2] and

- [TSApp01] and [TSApp02] are shut down according to Machine State.

5

161 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• [TSService01]: [TSApp02] send a global time and user data to [TSApp01].

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

**ID** STS\_TS\_00005 **State** Draft

STC\_TS\_00001 in [Test configurations](#page-152-2)

- [ECU1] is synced by [ECU2]. - [ECU2] is Global Time Master.

- Event based communication.

Offset Slave TB on [ECU1].

Offset Slave TB on [ECU1].

**Pre-conditions** - [TS Tester] is connected to both ECUs.

**Post-conditions** [TS Tester] is disconnected to both ECUs.

User data is sent from Master TB to Slave TB.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Time Synchronization

[RS\_TS\_00026]

Offset Master on [ECU2].

Sync Master on [ECU2].

[ECU2].

**Slave TB on the other ECU.**

**Step 20** [TSApp02]

**Step 21** [TSApp02]

**Step 22** [TSApp02]

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

**Cluster**

The Offset Master TB on [ECU2] is found

The Offset Slave TB on [ECU1] is found

Time Base Status is got successfully.

The value of User Data is the value set in

Current time is approximately the value set in

Time Base Status is got successfully.

The value of User Data is the value set in Step 6. User data is common value between Master TB on [ECU2] and Slave TB on

Current time is approximately the value set in

successfully.

successfully.

Step 6.

step 9.

[ECU1].

step 9.

4

Request for change of Machine State to Driving

Machine State for [ECU1] and [ECU2] are changed to Driving, and [TSApp01] and

from Execution Manager.

[TSApp02] are started up.

Offer service [TSService01].

Request service [TSService01].

Find the Offset Master TB on [ECU2].

Find the Offset Slave TB on [ECU1].

Set User Data of the Offset Master TB on

Get Time Base Status of the Offset Master TB on

Get User Data of Time Base Status of the Offset

Set a Global time of the Offset Master TB by API

Get current time of the Offset Master TB on

The Global time set in step 9 and User data set in step 6 is sent to [TSApp01] and wait until [TSApp01] has confirmed Global time and User

Receive a set Global time and User Data from

Get Time Base Status of the Offset Slave TB on

Get User Data of Time Base Status of the Offset

Set a Global time of the Offset Master TB by API

5

162 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Get current time of the Offset Slave TB on

**Step 1** [TS Tester]

**Step 2** [TSApp02]

**Step 3** [TSApp01]

**Step 4** [TSApp02]

**Step 5** [TSApp01]

**Step 6** [TSApp02]

**Step 7** [TSApp02]

**Step 8** [TSApp02]

**Step 9** [TSApp02]

**Step 10** [TSApp02]

**Step 11** [TSApp02]

**Step 12** [TSApp01]

**Step 13** [TSApp01]

**Step 14** [TSApp01]

**Step 15** [TSApp01]

**Step 16** [TSApp02]

[ECU2].

[ECU2].

Master TB on [ECU2].

of <SetTime>.

[ECU2].

Data.

[TSApp02].

[ECU1].

[ECU1].

Slave TB on [ECU1].

of <UpdateTime>.

Current time is approximately the value set in

Current time is approximately the value set in

Both current times are almost same.

step 16.

step 16.

4

163 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Get current time of the Offset Master TB on

The set Global time is sent to [TSApp01].

Get current time of the Offset Slave TB on

Receive a set global time from [TSApp02] and wait until Global Time on [ECU1] has been

**Step 17** [TSApp02]

**Step 18** [TSApp02]

**Step 19** [TSApp01]

**Step 20** [TSApp01]

[ECU2].

updated.

[ECU1].

**Figure 12.3: Sequence diagram of STS\_TS\_00005.**

164 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-164-0"></span>**13 Test configuration and test steps for Security**

Security Management is responsible for aspects related to Secure Communication and

The purpose of Secure Communication is to ensure message confidentiality, integrity and authentication. These capabilities are offered as a library to facilitate reusability.

Protected Runtime Environment ensures inter-process separation (spatial, time and

System Tests target to check successful communication of messages using secure

Jenkins Server, running the job with Security Tester is connected via Ethernet to

[ECU1] sends the data to [ECU2]. Man-in-middle attack is performed through Jenkins

165 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

resource) and protection against memory corruption attacks.

channels, irrespective of underlying libraries and cypher suites.

[ECU1] hosting the Security Test Application (STA) and [ECU2].

The Security Tester is supposed to check pass criteria.

**Management**

Protected Runtime Environment.

<span id="page-164-2"></span>**13.1.1 Test configurations**

Server.

**Configuration ID** STC\_SEC\_00001

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**Description** Standard Jenkins server for Security test

<span id="page-164-1"></span>**13.1 Test System**

**Figure 13.1: Illustration of test setup for Security Management.**

**Test Objective** Verification that the messages from only authentic source are considered and replay attacks are

[RS\_SEC\_04001], [RS\_SEC\_04002], [RS\_SEC\_04003], [RS\_SEC\_04004]

- Secure channels and cypher suites are peoperly configured in the manifest. - Secure channel configurations for the applications are provided by manifests.

- Messages are securely transferred from sender [ECU1] to the receiver [ECU2]

5

166 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-165-0"></span>**13.2 Test cases for Secure Communication**

**ID** STS\_SEC\_00001 **State** Draft

STC\_SEC\_00001 in [Test configurations](#page-164-2)

- Any replay attacks are unsuccessful

- Messages are successfully authenticated and verified

<span id="page-165-1"></span>**13.2.1 [STS\_SEC\_00001] Message authentication**

prevented.

Security

**Summary** This test case aims to verify that

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

Message authentication successful, which means message received from

Message authentication fails which means message was not sent by [SECApp01]. Message is discarded and replay attack is unsuccessful.

[SECApp01]

4

- Secure channel between [SECApp01] on [ECU1] and [SECApp02] on [ECU2] exists - [ATTACKER] is configured on Jenkins to listen to the same port as [SECApp02]

- Software components on [ECU1] and [ECU2] are initialized

**Post-conditions** TCP connections between Security Tester and [ECU1] and [ECU2] is closed.

**Test Steps Pass Criteria**

Create a payload "Hello World" and send using secure

Perform replay attack by sending message "Hello World" to

<span id="page-166-0"></span>**13.2.2 [STS\_SEC\_00002] Message confidentiality and integrity**

**ID** STS\_SEC\_00002 **State** Draft

STC\_SEC\_00001 in [Test configurations](#page-164-2)

**Pre-conditions** - Security Tester is connected to [ECU1] and [ECU2]

- Messages are successfully authenticated and verified - Decryption and tempering of message is unsuccessful

**Post-conditions** TCP connections between Security Tester and [ECU1] and [ECU2] is closed.

**Test Steps Pass Criteria**

- Software components on [ECU1] and [ECU2] are initialized

**Test Objective** Verification that only authorized source can decrypt a message and the message integrity is

[RS\_SEC\_04001], [RS\_SEC\_04002], [RS\_SEC\_04003], [RS\_SEC\_04004]

- Secure channels and cypher suites are peoperly configured in the manifest. - Secure channel configurations for the applications are provided by manifests.

- Messages are securely transferred from sender [ECU1] to the receiver [ECU2]

- Secure channel between [SECApp01] on [ECU1] and [SECApp02] on [ECU2] exists - [ATTACKER] is configured on Jenkins to listen to the same port as [SECApp02]

5

167 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive message and try to authenticate

Receive message and try to authenticate

**Pre-conditions** - Security Tester is connected to [ECU1] and [ECU2]

channel to [SECApp02]

[SECApp02]

maintained.

Security

**Summary** This test case aims to verify that

**Main Test Execution**

**Step 1** [SECApp01]

**Step 2** [SECApp02]

**Step 3** [ATTACKER]

**Step 4** [SECApp02]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

Message "Hello World" received by

Encrypted messaged received by

Message authentication successful, which means message received from

Message decrypted as "Hello World". Message integrity is proved.

"Hello World" received by [TESTER] and is stored for further comparison

Encrypted message received by

Decryption attempt unsuccessful. Message confidentiality is proven.

Message received by [TESTER] and is stored for further comparison

Both messages are exactly same. Message integrity is proved.

Both messages are different. Message confidentiality is proved.

[TESTER]

[SECApp02]

[SECApp01]

[ATTACKER]

4

Create a payload "Hello World" and send plain text to

Authenticate the messaged received from [SECApp01]

Send the same payload using secure channel to

Decrypt message from [SECApp01]

Send decrypted message to [TESTER]

Try to decrypt message sniffed earlier

[SECApp01] to [SECApp02]

message from [SECApp02]

decrypted message from [ATTACKER]

Sniff the message sent over secure channel from

If the decryption was successful (by guessing the key or if encryption was weak), then send decrypted message to [TESTER], else send sniffed (encrypted) message to

Compare plain text from [SECApp01] and decrypted

Compare plain text from [SECApp01] and encrypted/

168 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 1** [SECApp01]

**Step 2** [SECApp01]

**Step 3** [SECApp02]

**Step 4** [SECApp02]

**Step 5** [SECApp02]

**Step 6** [ATTACKER]

**Step 7** [ATTACKER]

**Step 8** [ATTACKER]

**Step 9** [TESTER]

**Step 10** [TESTER]

[TESTER]

[TESTER]

[SECApp02]

<span id="page-168-0"></span>**14 Test configuration and test steps for Network**

The Jenkins Server, running the job with the Network Management test [NM TESTER] is connected via Ethernet to [ECU1] hosting the NM Test Application [NMApp01], [ECU2] hosting the NM Test Application [NMApp02] and [ECU3] hosting the NM Test

The [NM Tester] is supposed to collect the results by checking multicast messages.

place over the Diagnostics functional cluster in form of diagnostic messages.

The communication between [NM Tester] and the applications on the ECU may take

169 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Management**

<span id="page-168-2"></span>**14.1.1 Test configurations NM**

**Configuration ID** STC\_NM\_00001

**Configuration ID** STC\_NM\_00002

Application [NMApp03].

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **ECU 3** Hardware, 192.168.100.3 **Jenkins** Jenkins Server, 192.168.100.10

**ECU 1** Hardware, 192.168.100.5 **ECU 2** Hardware, 192.168.100.2 **ECU 3** Hardware, 192.168.100.3 **Jenkins** Jenkins Server, 192.168.100.10

**Description** Scenario 1 - All ECUs are in the same NM Cluster

**Description** Scenario 2 - only ECU2 is in the NM cluster

<span id="page-168-1"></span>**14.1 Test System**

**Figure 14.1: Illustration of test setup for Network Management**

<span id="page-169-1"></span>**14.2.1 [STS\_NM\_00001] Basic Network Management functionality of ECUs in**

**Test Objective** To verify that the Basic Network Management functionality of ECUs in same NM Cluster works.

[ECU2] sends multicast NM messages periodically which is received by [ECU1] and [ECU3]

[ECU1] and [ECU3] does not receive NM messages for a time <t> and [ECU1] becomes inactive.

**Trace to RS Criteria** [RS\_Nm\_00044], [RS\_Nm\_00047], [RS\_Nm\_00048], [RS\_Nm\_00050], [RS\_Nm\_00054]

Network change its mode from Bus sleep mode to Network Mode. [ECU2] stops sending NM messages and becomes inactive.

5

170 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_NM\_00001 **State** Draft

STC\_NM\_00001 in [Test configurations NM](#page-168-2)

NM configuration parameters are configured

Machine state of [ECU2] is changed to Driving.

and due to this [ECU1] and [ECU3] become active.

Network transitions its modes as per configured timeouts.

<span id="page-169-0"></span>**14.2 Test cases Network Management**

**same NM Cluster.**

NM

**Summary** Initially all three ECUs are in inactive state.

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

Field Network-

set to false.

awake.

State).

State).

Field Network-

set to true.

of [ECU2]

sleep Mode.

Field Network-

set to false.

Mode.

awake.

State.NetworkCurrentState is

Machine State for ECU2 is changed to Driving.

Multicast messages are received with source node ID of [ECU2] with logical network information bit set to 1. [ECU1] and [ECU3] become

Network enters into Network Mode (Repeat Message

Network enters into Network Mode (Normal Operation

State.NetworkCurrentState is

Multicast messages are received with source node ID

[ECU1] and [ECU3] are

Multicast messages are not received with source node ID of [ECU2] and Network goes to Ready Sleep state

Network goes to Prepare Bus

Network goes to Bus sleep

State.NetworkCurrentState is

4

**Pre-conditions** - [NM Tester] is connected to all ECUs.

**Main Test Execution**

**Step 1** [NM TESTER]

**Step 2** [NM TESTER]

**Step 3** [NMApp02]

**Step 4** [NM TESTER]

**Step 5** [NM TESTER]

**Step 6** [NM TESTER]

**Step 7** [NM TESTER]

**Step 8** [NMApp02]

**Step 9** [NM TESTER]

**Step 10** [NM TESTER]

**Step 11** [NM TESTER]

**Step 12** [NM TESTER]

expired

message.

- All ECUs are in Machine State Parking.

**Post-conditions** TCP connections between [NM Tester] and all ECUs are closed.

Request NM to send multicast messages.

Check Network Current State.

Check NM multicast messages

Check Network Current State.

Check NM multicast messages.

Check Network Current State.

ECUs are still awake

- Applications are shut down according to Machine State.

**Test Steps Pass Criteria**

Request the change of Machine State to Driving for ECU2.

Check NM multicast messages after <Repeat Message timer>

Check NM multicast messages after <NM-timeout timer> if all

Indicate NM to release the network to stop sending multicast

Check NM multicast messages after NM Timout timer <t>

Check NM multicast messages after wait bus sleep timer <t>

171 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Field Network-

set to false.

inactive.

State).

State).

State.NetworkCurrentState is

Machine State for ECU2 is changed to Driving.

Multicast messages are received with source node ID of [ECU2] with logical network information bit set to 1. [ECU1] becomes awake and [ECU3] ignores it and remains

Network enters into Network Mode (Repeat Message

Network enters into Network Mode (Normal Operation

<span id="page-171-0"></span>**14.2.2 [STS\_NM\_00002] Basic Network Management functionality of ECUs not**

**Test Objective** To verify that the Basic Network Management functionality of ECUs not in same partial network

**Trace to RS Criteria** [RS\_Nm\_00044], [RS\_Nm\_00047], [RS\_Nm\_00048], [RS\_Nm\_02517], [RS\_Nm\_00050],

it and due to this [ECU1] becomes active while [ECU3] remains inactive. Network change its mode from Bus sleep mode to Network Mode. [ECU2] stops sending NM messages and becomes inactive.

Network transitions its modes as per configured timeouts.

- Applications are shut down according to Machine State.

**Test Steps Pass Criteria**

Request the change of Machine State to Driving for ECU2.

Check NM multicast messages after <Repeat Message timer>

5

172 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Check Network Current State for the Partial Network.

[ECU2] sends multicast NM messages periodically which is received by [ECU1] but [ECU3] ignores

[ECU1] and [ECU3] does not receive NM messages for a time <t1> and [ECU1] becomes inactive.

**ID** STS\_NM\_00002 **State** Draft

STC\_NM\_00002 in [Test configurations NM](#page-168-2)

NM configuration parameters are configured

[ECU1] and [ECU2] forms a partial network. Machine state of [ECU2] is changed to Driving.

- All ECUs are in Machine State Living.

**Post-conditions** TCP connections between [NM Tester] and both ECUs are closed.

Request NM to send multicast messages.

Check NM multicast messages

**in same partial network Cluster.**

Cluster works.

[RS\_Nm\_00054]

**Summary** Initially all three ECUs are in inactive state.

**Pre-conditions** - [NM Tester] is connected to all the ECUs.

NM

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [NM TESTER]

**Step 2** [NM TESTER]

**Step 3** [NMApp02]

**Step 4** [NM TESTER]

**Step 5** [NM TESTER]

expired

**Configuration Parameters**

**Cluster**

of [ECU2]

[ECU1]

remains inactive.

Field Network-

set to true.

sleep Mode.

Field Network-

set to false.

Mode.

4

Check NM multicast messages after <NM-timeout timer> if

Indicate NM to release the network to stop sending multicast

Check NM multicast messages after NM Timout timer <t1>

Check NM multicast messages after wait bus sleep timer <t2>

173 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Check Network Current State of Partial Network.

[ECU2] is awake and [ECU3] is in sleep.

Check NM multicast messages.

Check Network Current State of Partial Network.

**Step 6** [NM TESTER]

**Step 7** [NM TESTER]

**Step 8** [NMApp02]

**Step 9** [NM TESTER]

**Step 10** [NM TESTER]

**Step 11** [NM TESTER]

**Step 12** [NM TESTER]

message.

AUTOSAR AP R21-11

Multicast messages are received with source node ID

[ECU1] is awake while [ECU3]

NM message is received from

State.NetworkCurrentState is

Multicast messages are not received with source node ID of [ECU2] and Network goes to Ready Sleep state

Network goes to Prepare Bus

Network goes to Bus sleep

State.NetworkCurrentState is

<span id="page-173-0"></span>**15 Test configuration and test steps for Cryptography**

**Figure 15.1: Illustration of test setup for Cryptography.**

The Jenkins Server, running the job with the Cryptography test ([CRYPTO Tester]) is connected via Ethernet to [ECU1] hosting the CRYPTO Test Applications [CRYP-

The communication between [CRYPTO Tester] and the [CRYPTOApp01] may take

174 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

The [CRYPTO Tester] is supposed to check the pass criteria.

<span id="page-173-1"></span>**15.1 Test System**

TOApp01].

<span id="page-173-2"></span>**15.1.1 Test configurations**

**Configuration ID** STC\_CRYPTO\_00001

**ECU 1** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**Description** Standard Jenkins server for Cryptography test

<span id="page-174-1"></span>**15.2.1 [STS\_CRYPTO\_00001] Encrypting and decrypting data using an algo-**

**rithm for symmetric encryption/decryption primitives.**

**Test Objective** Verify that Crypto Stack correctly encrypts and decrypts data using symmetric key.

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

[CRYPTOApp01] side to obtain <Plaintext2'>.

- Provide key for symmetric encryption/decryption.

**Summary** [CRYPTO Tester] sends <Plaintext1> to [CRYPTOApp01] and is encrypted on the

[CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

- Symmetric key <SK1> can be accessed by [CRYPTOApp01].

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Send <Plaintext1> to [CRYPTOApp01].

Encrypt <Plaintext1> using symmetric key <SK1> to obtain <Ciphertext1'>.

Return <Plaintext1> encryption status to

Send <Ciphertext1> (i.e. <Plaintext1> encrypted in the same way on the [CRYPTO Tester] side) to

Compare <Ciphertext1'> with <Ciphertext1>.

5

175 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CRYPTO Tester].

[CRYPTOApp01].

Check encryption status.

**Trace to RS Criteria** [RS\_CRYPTO\_02001], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02201], [RS\_CRYPTO\_02302]

- Allow use of symmetric key for encryption and decryption by [CRYPTOApp01].

[CRYPTO Tester] sends <Ciphertext2> to [CRYPTOApp01] and is decrypted on the

- Whether to compare encryption/decryption result (<Ciphertext1'> and <Plaintext2'>) in

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

<Ciphertext1'> is compared with <Ciphertext1> which is generated in the same way on the

- Data encryption/decryption on the [CRYPTO Tester] side is performed either prior to running test

[CRYPTO Tester]

error.

Encryption status contains success and no

[CRYPTOApp01] side using symmetric key <SK1> to obtain <Ciphertext1'>.

<Plaintext2'> is compared with <Plaintext2> on the [CRYPTO Tester] side.

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key (<SK1>), algorithm, and domain

**ID** STS\_CRYPTO\_00001 **State** Draft

Cryptography

[CRYPTO Tester] side.

or during a test step.

parameter as applicable.

<span id="page-174-0"></span>**15.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Configuration Parameters**

**Cluster**

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

error.

Comparison result is "matched."

Decryption status contains success and no

4

Return comparison result (matched/unmatched)

Send <Ciphertext2> to [CRYPTOApp01].

Decrypt <Ciphertext2> using symmetric key

Return <Ciphertext2> dencryption status to

Send <Plaintext2> to [CRYPTOApp01].

Compare <Plaintext2'> with <Plaintext2>.

Return comparison result (matched/unmatched)

<span id="page-175-0"></span>**15.2.2 [STS\_CRYPTO\_00002] Encrypting and decrypting data using an algo-**

**rithm for asymmetric encryption/decryption primitives.**

**Test Objective** Verify that Crypto Stack correctly encrypts and decrypts data using public and private keys.

**Trace to RS Criteria** [RS\_CRYPTO\_02002], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02202], [RS\_CRYPTO\_02302]

5

176 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Provide public and private key pair for tested asymmetric encryption/decryption algorithm. - Allow use of public and private key pair for encryption and decryption by [CRYPTOApp01].

to [CRYPTO Tester].

Check comparison result.

<SK1> to obtain <Plaintext2'>.

[CRYPTO Tester].

Check decryption status.

to [CRYPTO Tester].

Check comparison result.

**ID** STS\_CRYPTO\_00002 **State** Draft

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

Cryptography

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

4 **Summary** [CRYPTO Tester] sends <Plaintext1> (up to maximum possible bit length for used algorithm) to

<Plaintext2'> is compared with <Plaintext2> on the [CRYPTO Tester] side.

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key (<APbK>), algorithm, and domain

[CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Send <Plaintext1> to [CRYPTOApp01].

Return <Plaintext1> encryption status to

Send <Ciphertext1> (<Plaintext1> encrypted using <APbK> on the [CRYPTO Tester] side) to

Compare <Ciphertext1'> with <Ciphertext1>.

Return comparison result (matched/unmatched)

Send <Ciphertext2> (<Plaintext2> encrypted using <APbK> on the [CRYPTO Tester] side) to

Decrypt <Ciphertext2> using [CRYPTOApp01]'s private key <APvK> to obtain <Plaintext2'>.

5

177 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CRYPTO Tester].

[CRYPTOApp01].

to [CRYPTO Tester].

[CRYPTOApp01].

Check comparison result.

Check encryption status.

Encrypt <Plaintext1> using [CRYPTOApp01]'s public key <APbK> to obtain <Ciphertext1'>.

key <APbK> to obtain <Ciphertext1'>.

[CRYPTO Tester] side.

or during a test step.

parameter as applicable.

<Plaintext2'>.

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

[CRYPTOApp01] and is encrypted on the [CRYPTOApp01] side using [CRYPTOApp01]'s public

<Ciphertext1'> is compared with <Ciphertext1> which is generated in the same way on the

[CRYPTO Tester] sends <Ciphertext2> (encrypted using <APbK>) to [CRYPTOApp01] and is decrypted on the [CRYPTOApp01] side using [CRYPTOApp01]'s private key <APvK> to obtain

- Whether to compare encryption/decryption result (<Ciphertext1'> and <Plaintext2'>) in

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up. - Public and private key pair <APbK> and <APvK> can be accessed by [CRYPTOApp01].

- Data encryption/decryption on the [CRYPTO Tester] side is performed either prior to running test

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

error.

Encryption status contains success and no

Decryption status contains success and no

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

error.

4

178 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Return <Ciphertext2> dencryption status to

Send <Plaintext2> to [CRYPTOApp01].

Compare <Plaintext2'> with <Plaintext2>.

Return comparison result (matched/unmatched)

[CRYPTO Tester].

Check decryption status.

to [CRYPTO Tester].

Check comparison result.

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Figure 15.2: Sequence diagram of STS\_CRYPTO\_00001/00002.**

<span id="page-178-0"></span>**15.2.3 [STS\_CRYPTO\_00003] Generation and verification of message authenti-**

5

179 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verify that Crypto Stack correctly generates and verifies message authentication code.

**ID** STS\_CRYPTO\_00003 **State** Draft

Cryptograpny

**cation code.**

**Affected Functional**

**Cluster**

4 **Trace to RS Criteria** [RS\_CRYPTO\_02001], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02203], [RS\_CRYPTO\_02302]

**Summary** [CRYPTO Tester] sends <Data1> to [CRYPTOApp01] and message authentication code <MAC1'>

side) to [CRYPTOApp01] and <MAC2> is compared by [CRYPTOApp01].

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

- Allow use of symmetric key <SK1> for generation of message authentication code by [CRYPTO

<MAC1'> is compared with <MAC1> which is generated in the same way on the [CRYPTO Tester]

[CRYPTO Tester] sends <Data2> and <MAC2> (generated from <Data2> on the [CRYPTO Tester]

- Generation of <MAC1> and <MAC2> on the [CRYPTO Tester] side is performed either prior to

- Whether to compare <MAC1'> in [CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

Message authentication code generation status contains success and no error.

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

is generated by [CRYPTOApp01] from <Data1>.

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Generate message authentication code <MAC1'> from <Data1> (via MessageAuthn-CodeCtx::Start()/Update()/Finish()).

Return message authentication code generation

Check message authentication code generation

Send <Data1> to [CRYPTOApp01].

status to [CRYPTO Tester].

retrieving <MAC1'> with

to [CRYPTO Tester].

Check comparison result.

Send <MAC1> to [CRYPTOApp01].

Compare <MAC1'> with <MAC1> (either by

Return comparison result (matched/unmatched)

180 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

MessageAuthnCodeCtx::GetDigest() and compare with <MAC1>, or by passing <MAC1> to MessageAuthnCodeCtx::Compare()).

Tester] and [CRYPTOApp01].

running test or during a test step.

side.

as applicable.

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

status.

**Configuration Parameters**

<span id="page-180-0"></span>**15.2.4 [STS\_CRYPTO\_00004] Generation and verification of digital signature.**

**Trace to RS Criteria** [RS\_CRYPTO\_02002], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02202], [RS\_CRYPTO\_02204],

**Summary** [CRYPTO Tester] sends <Data1> to [CRYPTOApp01] and digital signature <DS1'> is generated by [CRYPTOApp01] from <Data1> using [CRYPTOApp01]'s private key <APvK>.

by [CRYPTOApp01] using <DS2> and [CRYPTOApp01]'s public key <APbK>.

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

- Allow use of asymmetric key pair <APbK> and <APvK> for generation of digital signature by

<DS1'> is compared with <DS1> which is generated in the same way on the [CRYPTO Tester]

<Data2> and <DS2> are sent from [CRYPTO Tester] to [CRYPTOApp01] and <Data1> is verified

- Generation of <DS1> and <DS2> on the [CRYPTO Tester] side is performed either prior to

- Whether to compare <DS1'> in [CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

success and no error.

Digital signature generation status contains

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

**Test Objective** Verify that Crypto Stack correctly generates and verifies digital signature.

[RS\_CRYPTO\_02205], [RS\_CRYPTO\_02302]

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

[CRYPTO Tester] and [CRYPTOApp01].

running test or during a test step.

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Generate digital signature <DS1'> using <Data1> and [CRYPTOApp01]'s private key <APvK> (via HashFunctionCtx::Start()/Update()/Finish() and

Return digital signature generation status to

Check digital signature generation status.

Return comparison result (matched/unmatched)

Send <Data2> and <DS2> to [CRYPTOApp01].

5

181 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send <DS1> to [CRYPTOApp01].

Compare <DS1'> with <DS1>.

to [CRYPTO Tester].

Check comparison result.

**Test Steps Pass Criteria**

Send <Data1> to [CRYPTOApp01].

SignerPrivateCtx::Sign()).

[CRYPTO Tester].

**ID** STS\_CRYPTO\_00004 **State** Draft

Cryptography

side.

as applicable.

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Configuration Parameters**

**Cluster**

Verification status contains success and no

[CRYPTO Tester]

error.

4

**Figure 15.3: Sequence diagram of STS\_CRYPTO\_00004.**

182 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Verify <DS2> using [CRYPTOApp01]'s public key

HashFunctionCtx::Start()/Update()/Finish() and

Return <DS2> verification status to [CRYPTO

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

<APbK> (via

Tester].

VerifierPublicCtx::Verify()).

Check <DS2> verification status.

<span id="page-182-0"></span>**15.2.5 [STS\_CRYPTO\_00005] Generation of hash value.**

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Return hash value generation status to [CRYPTO

**Test Steps Pass Criteria**

Send <Data1> to [CRYPTOApp01].

Generate <Hash1'> from <Data1> (via HashFunctionCtx::Start()/Update()/Finish()).

Check hash value generation status.

Send <Hash1> to [CRYPTOApp01].

Compare <Hash1'> with <Hash1> (via HashFunctionCtx::Compare()).

Check comparison status.

Return comparison status to [CRYPTO Tester].

183 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Summary** [CRYPTO Tester] sends <Data1> to [CRYPTOApp01] and hash value <Hash1'> is generated by

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used algorithm and domain parameter as

<Hash1'> is compared with <Hash1> which is generated in the same way on the [CRYPTO Tester]

- Generation of <Hash1> on the [CRYPTO Tester] side is performed either prior to running test or

[CRYPTO Tester]

[CRYPTO Tester]

error.

success and no error.

Hash value generation status contains

Comparison status contains success and no

- Whether to compare <Hash1'> in [CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

**Test Objective** Verify that Crypto Stack correctly generates hash value. **ID** STS\_CRYPTO\_00005 **State** Draft

[CRYPTOApp01] from <Data1>.

Cryptography

**Trace to RS Criteria** [RS\_CRYPTO\_02302]

-

side.

during a test step.

applicable.

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

Tester].

**Configuration Parameters**

**Cluster**

<span id="page-183-0"></span>**15.2.6 [STS\_CRYPTO\_00006] Generation of random number.**

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used algorithm.

**Test Steps Pass Criteria**

Send <Input1> to [CRYPTOApp01] to trigger random number generation (send e.g. 0 for <Input1> if no input is needed for used

Generate random number (using <Input1> as

Send <RN1> (generated in [CRYPTO Tester]) to [CRYPTOApp01] to trigger random number

Compare random numbers <RN1'> with <RN1>.

Return comparison result (matched/unmatched)

184 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

needed) to obtain <RN1'>.

Return <RN1'> generation status (success/failure) to [CRYPTO Tester].

Check <RN1'> generation status.

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Summary** [CRYPTO Tester] sends <Input1> (optional) to [CRYPTOApp01] to trigger random number

[CRYPTOApp01] generates a random number <RN1'> and generation status is checked to have

[CRYPTO Tester] sends <RN1> (generated with same input and algorithm as in [CRYPTOApp01])

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

<RN1'> generation status contains no error.

[CRYPTOApp01] compares <RN1'> with <RN1> generation status and comparison result is

- <RN1> is generated in [CRYPTO Tester] either prior to running test or during a test step. - Whether to compare <RN1> and <RN1'> in [CRYPTOApp01] or [CRYPTO Tester] is up to

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

**Test Objective** Verify that Crypto Stack correctly generates random numbers. **ID** STS\_CRYPTO\_00006 **State** Draft

Cryptography

generation.

to [CRYPTOApp01].

checked to match.

implementer.

algorithm).

comparison.

to [CRYPTO Tester].

Check comparison result.

no error.

**Trace to RS Criteria** [RS\_CRYPTO\_02206]

-

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Configuration Parameters**

**Cluster**

**Figure 15.4: Sequence diagram of STS\_CRYPTO\_00003/00005/00006.**

<span id="page-184-0"></span>**15.2.7 [STS\_CRYPTO\_00007] Authenticated symmetric encryption and decryp-**

**Test Objective** Verify that Crypto Stack correctly performs authenticated encryption and decryption.

**Trace to RS Criteria** [RS\_CRYPTO\_02001], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02201], [RS\_CRYPTO\_02207],

**Summary** [CRYPTO Tester] sends plaintext <Plaintext1> and optionally associated data <ASData1> to [CRYPTOApp01] to test generation of authenticated ciphertext (AC).

> optionally <ASData1>, and message authentication code (MAC). <AC1'> is compared with <AC1> generated by [CRYPTO Tester].

> > 5

185 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Configure [CRYPTOApp01] to allow use of symmetric key for authenticated symmetric

[CRYPTOApp01] generates authenticated ciphertext <AC1'> consists of encrypted <Plaintext1>,

[CRYPTOApp01] decrypts <AC2> to obtain <Plaintext2'>, <MAC2'>, and optionally <ASData2'>,

5

[CRYPTO Tester] generates <AC2> from <Plaintext2> and optionally <ASData2> and sends

**ID** STS\_CRYPTO\_00007 **State** Draft

encryption/decryption algorithm.

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

<AC2> to [CRYPTOApp01] for decryption.

which are checked for correctness.

Cryptography

[RS\_CRYPTO\_02302]

**tion.**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

4

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

during test steps.

implementer.

as applicable.

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

decryption.

Tester].

decryption of <AC1> and <AC2>.

trigger <AC1'> generation.

optionally <ASData1>.

Tester].

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Send <Plaintext1> and optionally <ASData1> to

**Test Steps Pass Criteria**

Generate <AC1'> from <Plaintext1> and

Check <AC1'> generation status.

Compare <AC1'> with <AC1>.

Return <AC1> comparison result

Check <AC1> comparison result.

and optionally <ASData2'>.

Check <AC2> decryption status.

[CRYPTOApp01] for comparison.

(matched/unmatched) to [CRYPTO Tester].

Send <AC2> to [CRYPTOApp01] to trigger

Decrypt <AC2> to obtain <Plaintext2'>, <MAC2'>

Return <AC2> decryption status to [CRYPTO

Send <Plaintext2> and optionally <ASData2> to

5

186 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Return <AC1'> generation status to [CRYPTO

Send <AC1> to [CRYPTOApp01] for comparison.

4 - <AC1> and <AC2> are generated on the [CRYPTO Tester] side either prior to running test or

- Whether to compare <AC1> and <Plaintext2> in [CRYPTOApp01] or [CRYPTO Tester] is up to

- A symmetric key is shared between [CRYPTO Tester] and [CRYPTOApp01] for encryption and

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

Decryption status contains no error.

<AC1'> generation status contains no error.

[CRYPTO Tester]

[CRYPTO Tester]

Verification result is "matched."

Comparison result is "matched."

4

187 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Compare <Plaintext2'> with <Plaintext2> and

Return comparison result (matched/unmatched)

<ASData2'> with <ASData2>.

to [CRYPTO Tester].

[CRYPTOApp01].

Check comparison result.

Verify <MAC2'> of <AC2>.

Return <MAC2'> verification result (matched/unmatched) to [CRYPTO Tester].

Check <MAC2'> verification result.

Send trigger of <MAC2'> verification to

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Step 17** [CRYPTO Tester]

**Step 18** [CRYPTOApp01]

**Step 19** [CRYPTOApp01]

**Step 20** [CRYPTO Tester]

**Figure 15.5: Sequence diagram of STS\_CRYPTO\_00007.**

<span id="page-187-0"></span>**15.2.8 [STS\_CRYPTO\_00008] Key wrapping/unwrapping and key encapsula-**

**Test Objective** Verify that Crypto Stack correctly performs key encapsulation/decapsulation, together with key

5

188 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**tion/decapsulation.**

**Affected Functional**

**Cluster**

wrapping/unwrapping.

Cryptography

**ID** STS\_CRYPTO\_00008 **State** Draft

4 **Trace to RS Criteria** [RS\_CRYPTO\_02001], [RS\_CRYPTO\_02002], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02104],

private key <TPvK>, and [CRYPTOApp01]'s public key <APbK> for key

private key <APvK>, and [CRYPTO Tester]'s public key <TPbK> for key

**Summary** [CRYPTO Tester] sends an encapsulated key to [CRYPTOApp01] to trigger decapsulation of the

[CRYPTO Tester] triggers to [CRYPTOApp01] for key encapsulation.

**Pre-conditions** - [CRYPTO Tester] has an encapsulated symmetric key <ESK1\_APbK> (symmetric key <SK1>,

The above is performed also for key wrapping/unwrapping.

encapsulated with [CRYPTOApp01]'s public key <APbK>).

done either prior to running test or during test steps

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

trigger key decapsulation.

<APvK> to obtain <SK1>.

Check key decapsulation status.

Send <Plaintext1> to [CRYPTOApp01].

5

189 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send <ESK1\_APbK> to [CRYPTOApp01] to

Decapsulate <ESK1\_APbK> using its private key

Return key decapsulation status to [CRYPTO

- Configure [CRYPTO Tester] to have symmetric keys <SK1> and <SK2> for key

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

wrapping/unwrapping algorithm.

encapsulation/decapsulation algorithm.

encapsulation/decapsulation algorithm.

key.

for checking.

<SK1>).

as applicable.

works correctly.

[CRYPTO Tester] for checking.

same way on the [CRYPTO Tester] side.

[CRYPTO Tester] is up to implementer.

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

Tester].

**Configuration Parameters**

[RS\_CRYPTO\_02201], [RS\_CRYPTO\_02202], [RS\_CRYPTO\_02208], [RS\_CRYPTO\_02209]

- Configure [CRYPTO Tester] to allow use of its asymmetric key pair: public key <TPbK> and

- Configure [CRYPTOApp01] to allow use of its asymmetric key pair: public key <APbK> and

[CRYPTOApp01] decapsulates the key and returns the decapsulation status to [CRYPTO Tester]

[CRYPTO Tester] sends a plaintext data to test whether decapsulated key on the [CRYPTOApp01]

Encapsulated key on the [CRYPTOApp01] side is checked by comparing with one created in the

- Key encapsulation/decapsulation and wrapping/unwrapping on the [CRYPTO Tester] side are

- Whether to compare result data (e.g. <Ciphertext1> and <Ciphertext1'>) in [CRYPTOApp01] or

- [CRYPTO Tester] has a wrapped symmetric key <WSK2> (symmetric key <SK2> wrapped by

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

- Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

[CRYPTO Tester]

and no error.

Key decapsulation status contains success

[CRYPTO App01] encapsulates a symmetric key and returns the encapsulation status to

Encryption status contains success and no

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

and no error.

Comparison result is "matched."

Key encapsulation status contains success

error.

4

Encrypt <Plaintext1> using <SK1> (obtained in

Return encryption status to [CRYPTO Tester].

Send <Ciphertext1> (encrypted <Plaintext1> using <SK1>) to [CRYPTOApp01] for

Compare <Ciphertext1'> with <Ciphertext1>.

Return comparison result (matched/unmatched)

Step 2) to obtain <Ciphertext1'>.

Check encryption status.

comparison.

to [CRYPTO Tester].

[CRYPTOApp01].

<ESK1\_TPbK'>.

Tester].

comparison.

unwrapping.

to [CRYPTO Tester].

Check comparison result.

Check comparison result.

Trigger encapsulation of <SK1> to

Check key encapsulation status.

Encapsulate <SK1> using <TPbK> to obtain

Return <SK1> encapsulation status to [CRYPTO

Send <ESK1\_TPbK> (encapsulated <SK1> by public key <TPbK>) to [CRYPTOApp01] for

Compare <ESK1\_TPbK'> with <ESK1\_TPbK>.

Return comparison result (matched/unmatched)

Send <WSK2> to [CRYPTOApp01] to trigger key

Unwrap <WSK2> using <SK1> to obtain <SK2>.

5

190 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Step 17** [CRYPTO Tester]

**Step 18** [CRYPTOApp01]

**Step 19** [CRYPTOApp01]

**Step 20** [CRYPTO Tester]

**Step 21** [CRYPTO Tester]

**Step 22** [CRYPTOApp01]

Key unwrapping status contains success and

Encryption status contains success and no

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

error.

Comparison result is "matched."

Key wrapping status contains success and no

error.

no error.

4

Return key unwrapping status to [CRYPTO

Send <Plaintext2> to [CRYPTOApp01].

Return <Plaintext2> encryption status to

Send <Ciphertext2> (encrypted <Plaintext2> using <SK2>) to [CRYPTOApp01] for

Compare <Ciphertext2'> with <Ciphertext2>.

Return comparison result (matched/unmatched)

Trigger wrapping of <SK2> to [CRYPTOApp01].

Wrap <SK2> using <SK1> to obtain <WSK2'>.

Return <SK2> wrapping status to [CRYPTO

Send trigger to [CRYPTOApp01] for <WSK2>

Return comparison result (matched/unmatched)

191 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Compare <WSK2'> with <WSK2>.

Step 22) to obtain <Ciphertext2'>.

[CRYPTO Tester].

comparison.

to [CRYPTO Tester].

Check comparison result.

Check key wrapping status.

Check encryption status.

Encrypt <Plaintext2> using <SK2> (obtained in

Check key unwrapping status.

**Step 23** [CRYPTOApp01]

**Step 24** [CRYPTO Tester]

**Step 25** [CRYPTO Tester]

**Step 26** [CRYPTOApp01]

**Step 27** [CRYPTOApp01]

**Step 28** [CRYPTO Tester]

**Step 29** [CRYPTO Tester]

**Step 30** [CRYPTOApp01]

**Step 31** [CRYPTOApp01]

**Step 32** [CRYPTO Tester]

**Step 33** [CRYPTO Tester]

**Step 34** [CRYPTOApp01]

**Step 35** [CRYPTOApp01]

**Step 36** [CRYPTO Tester]

**Step 37** [CRYPTO Tester]

**Step 38** [CRYPTOApp01]

**Step 39** [CRYPTOApp01]

**Step 40** [CRYPTO Tester]

Tester].

comparison.

to [CRYPTO Tester].

Check comparison result.

Tester].

**Figure 15.6: Sequence diagram of STS\_CRYPTO\_00008 Steps 1-20.**

192 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Figure 15.7: Sequence diagram of STS\_CRYPTO\_00008 Steps 21-40.**

<span id="page-192-0"></span>**15.2.9 [STS\_CRYPTO\_00009] Restriction of the allowed usage scope for keys**

**Test Objective** Verify that Crypto Stack correctly restricts the allowed usage scope for a keys and secret seeds.

5

193 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_CRYPTO\_00009 **State** Draft

Cryptography

**and secret seeds.**

**Affected Functional**

**Cluster**

4

**Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] can retrieve allowed usage information of

and by triggering disallowed usage <Usage2> expecting failure.

<Usage2> are chosen so that the test can be performed.

**Pre-conditions** - [CRYPTO Tester] is initialized with configured (expected) allowed usage information

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Send trigger of allowed usage retrieval to

Retrieve <AllowedUsageFlags1'> of <Key1> or <Seed1> via CryptoAPI AllowedUsage().

Return <AllowedUsageFlags1'> to [CRYPTO

<AllowedUsageFlags1> (expected value from the

Compare <AllowedUsageFlags1'> with

Send trigger of executing an allowed usage <Usage1> of <Key1> or <Seed1> (e.g. encryption, key derivation, etc.) to

[CRYPTOApp01], with input data as needed.

Return <Usage1> execution status (success/failure) to [CRYPTO Tester].

Execute <Usage1> using <Key1> or <Seed1> to

5

194 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CRYPTOApp01].

Tester].

configuration).

obtain <Result1'>.

<AllowedUsageFlags1> of <Key1> or <Seed1> for [CRYPTOApp01].

<AllowedUsageFlags1'> retrieved by [CRYPTOApp01] via CryptoAPI.

- Configure [CRYPTO Tester] to have a key <Key1> or secret seed <Seed1> with allowed usage

- Configure [CRYPTOApp01] to have <Key1> or <Seed1> with allowed usage <Usage1> (same as

configured <Key1> or <Seed1>, by comparing expected <AllowedUsageFlags1> and

[CRYPTO Tester] checks whether <Key1> or <Seed1> can only be used for allowed usage <Usage1>, by triggering allowed usage <Usage1> and comparing the resulting data <Result1>,

- Used algorithms and values for <Key1>, <Seed1>, <AllowedUsageFlags1>, <Usage1>, and

[CRYPTO Tester] side is performed either prior to running test or during a test step.

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

- Execution of <Usage1> using <Key1> or <Seed1> (e.g. encryption, key derivation, etc.) on the

- Whether to compare <AllowedUsageFlags1> and <Result1> in [CRYPTOApp01] or [CRYPTO

- Crypto stack and [CRYPTOApp01] are initialized with <Key1> or <Seed1>, algorithm, and

[CRYPTO Tester]

Comparison result is "matched."

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

**Trace to RS Criteria** [RS\_CRYPTO\_02008]

<Usage1>.

CRYPTO Tester).

Tester] is up to implementer.

domain parameter as applicable.

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Configuration Parameters**

Execution status contains success and no

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

error.

Comparison result is "matched."

Execution status contains "kUsageViolation"

error.

4

Check <Usage1> execution status.

Compare <Result1'> with <Result1>.

to [CRYPTO Tester].

<Key1> or <Seed1>.

status to [CRYPTO Tester].

Check execution status.

Check comparison result.

Send resulting data <Result1> of <Usage1> (e.g. send <Ciphertext1> if <Usage1> was encryption)

Return comparison result (matched/unmatched)

Trigger a disallowed usage <Usage2> of <Key1> or <Seed1>, with input data as needed.

Execute disallowed usage <Usage2> using

Return disallowed usage <Usage2> execution

195 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Figure 15.8: Sequence diagram of STS\_CRYPTO\_00009.**

<span id="page-195-0"></span>**15.2.10 [STS\_CRYPTO\_00010] Exchange of symmetric keys by Diffie-**

5

196 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Hellman(DH)/Elliptic Curve DH(ECDH) key agreement.**

**Test Objective** Verify that Crypto Stack correctly exchanges symmetric key by DH/ECDH key agreement.

**ID** STS\_CRYPTO\_00010 **State** Draft

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

Cryptography

**Trace to RS Criteria** [RS\_CRYPTO\_02104]

**Affected Functional**

**Reference to Test Environment**

**Cluster**

4

**Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] correctly generates symmetric key <SK1> by

**Pre-conditions** - Exchange of public keys for DH/ECDH is already done between [CRYPTO Tester] and

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Call AgreeKey() API using <TDHPbK1> to obtain

Return key agreement status (success/failure) to

Trigger an allowed usage <Usage1> of <SK1> (e.g. encryption) to [CRYPTOApp01] (send input

Execute <Usage1> using <SK1> to obtain

Return execution status(success/failure) to

Send <Result1> (generated on the [CRYPTO Tester] side in the same way as <Result1'>) to

5

197 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CRYPTOApp01] for comparison.

Compare <Result1'> with <Result1>.

**Test Steps Pass Criteria**

Trigger DH/ECDH key agreement.

symmetric key <SK1>.

Check key agreement status.

[CRYPTO Tester].

data as needed).

[CRYPTOTester].

Check execution status.

<Result1'>.

received from [CRYPTOApp01]).

received from [CRYPTO Tester]).

calling AgreeKey() API.

<Result1>.

test step.

applicable.

[CRYPTOApp01].

- Configure [CRYPTO Tester] to have a public key for DH/ECDH <ADHPbK1> (as if already

- Configure [CRYPTOApp01] to have a public key for DH/ECDH <TDHPbK1> (as if already

Generated <SK1> is checked by executing an allowed usage <Usage1> of <SK1> (e.g.

encryption) in [CRYPTOApp01], checking execution status of <Usage1>, and comparing the result

- Key agreement on the [CRYPTO Tester] side is performed either prior to running test or during a

- Whether to compare <Result1> in [CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

- Crypto stack and [CRYPTOApp01] are initialized with key, algorithm, and domain parameter as

[CRYPTO Tester]

[CRYPTO Tester]

error.

Key agreement status contains no error.

Execution status contains success and no

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

[CRYPTO Tester]

Comparison result is "matched."

4

**Figure 15.9: Sequence diagram of STS\_CRYPTO\_00010.**

<span id="page-197-0"></span>**15.2.11 [STS\_CRYPTO\_00011] Import and export of keys and secret seeds.**

**Trace to RS Criteria** [RS\_CRYPTO\_02105], [RS\_CRYPTO\_02112], [RS\_CRYPTO\_02113], [RS\_CRYPTO\_02115],

5

198 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verify that Crypto Stack correctly imports and exports keys and secret seeds.

[RS\_CRYPTO\_02102], [RS\_CRYPTO\_02007]

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

**ID** STS\_CRYPTO\_00011 **State** Draft

Cryptography

**Affected Functional**

**Reference to Test Environment**

**Cluster**

Return comparison result (matched/unmatched)

to [CRYPTO Tester].

Check comparison result.

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

4

least one of the following meta information: – Unique identifier ("origin source" and "version") – Assigned cryptographic algorithm specification

– Allowed usage restrictions

using <SK2>.

**Summary** When testing <SecureKM1>:

<SK1>.

exportable).

its meta information.

importing/exporting <SecureKM1>.

as exported format of <UnsecureKey1>.

<SecureKM1NotExportable>. When testing <UnsecureKey1>:

- Configure [CRYPTO Tester] to have a tested key material – either <SecureKM1> as symmetric key/asymmetric private key/secret seed, or <UnsecureKey1> as asymmetric public key – with at

- Configure [CRYPTO Tester] and [CRYPTOApp01] to share two symmetric keys <SK1> and <SK2>, both with allowed usage flags "kAllowExporting" and "kAllowImporting" enabled for

- When testing <SecureKM1>, configure [CRYPTO Tester] to have <SecureKM1Exported1> as exported <SecureKM1> using <SK1>, and <SecureKM1Exported2> as exported <SecureKM1>

- When testing <UnsecureKey1>, configure [CRYPTO Tester] to have <UnsecureKey1Exported>

[CRYPTO Tester] tests whether [CRYPTOApp01] can import <SecureKM1Exported1> using

"isExportable" with value "false" to obtain <SecureKM1NotExportable>.

- Whether to compare exported key material (<SecureKM1Exportable2> or

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with key and algorithm.

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Trigger import of key material by sending either

<UnsecureKey1Exported> to [CRYPTOApp01].

Import <SecureKM1Exported1> using <SK1> in

**Test Steps Pass Criteria**

<SecureKM1Exported1> or

When testing <SecureKM1>:

1. passing argument "isExportable" of ImportSecuredObject API with value "true" to

Import <UnsecureKey1Exported> to obtain

5

199 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

obtain <SecureKM1Exportable>. 2. passing argument "isExportable" of ImportSecuredObject API with value "false" to obtain <SecureKM1NotExportable>. When testing <UnsecureKey1>:

<UnsecureKey1Exportable>.

two ways by:

[CRYPTOApp01] imports <SecureKM1Exported> twice, by passing argument "isExportable" of ImportSecureObject API with value "true" to obtain <SecureKM1Exportable>, and by passing

[CRYPTO Tester] tests whether [CRYPTOApp01] can export <SecureKM1Exportable> using <SK2> including its meta information, and whether [CRYPTOApp01] cannot export

[CRYPTO Tester] tests whether [CRYPTOApp01] can import <UnsecureKey1Exported>. [CRYPTOApp01] imports <UnsecureKey1Exported> to obtain <UnsecureKey1Exportable> (isExportable is not handled in this case because public key material is supposed to be always

<UnsecureKey1Exported>) in [CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

[CRYPTO Tester] tests whether [CRYPTOApp01] can export <UnsecureKey1Exportable> including

**Configuration Parameters**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

Status contains success and no error.

Status contains success and no error.

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Status contains failure or error.

Comparison result is "matched."

4

Return status (success/failure) of importing key

Check status of importing key material.

<SecureKM1Exportable> (using <SK2>), or <UnsecureKey1Exportable> to [CRYPTOApp01].

Either export <SecureKM1Exportable> using <SK2> to obtain <SecureKM1Exported2'>, or export <UnsecureKey1Exportable> to obtain

Return status (success/failure) of exporting key

Check status of exporting key material.

Send either <SecureKM1Exported2>, or <UnsecureKey1Exported> to [CRYPTOApp01] for comparison (including meta information).

Compare either <SecureKM1Exported2'> with

Return result (matched/unmatched) of key material comparison to [CRYPTO Tester].

<SecureKM1NotExportable> (using <SK2>) to

NOTE: This test step and on only applies to

Export <SecureKM1NotExportable> using

Return status (success/failure) of exporting <SecureKM1NotExportable> to [CRYPTO

200 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

material to [CRYPTO Tester].

Send trigger of exporting either

<UnsecureKey1Exported'>.

material to [CRYPTO Tester].

<SecureKM1Exported2>, or <UnsecureKey1Exported'> with <UnsecureKey1Exported>.

Check comparison result.

Send trigger of exporting

Check status of exporting <SecureKM1NotExportable>.

[CRYPTOApp01].

<SecureKM1>.

<SK2>.

Tester].

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Figure 15.10: Sequence diagram of STS\_CRYPTO\_00011.**

201 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-201-0"></span>**15.2.12 [STS\_CRYPTO\_00012] Generation/derivation of cryptographic keys and**

**Trace to RS Criteria** [RS\_CRYPTO\_02101], [RS\_CRYPTO\_02102], [RS\_CRYPTO\_02103], [RS\_CRYPTO\_02003],

– whether generating/deriving a session key/secret seed <IsSession1>

usage flag "kAllowExporting" enabled for exporting <KM1Exportable>.

**Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] correctly generates/derivates an exportable

– source key material <SrcKM1> (when testing derivation of key/secret seed)

– number of iterations <Iteration1> (when testing derivation of key/secret seed)

[RS\_CRYPTO\_02007], [RS\_CRYPTO\_02107], [RS\_CRYPTO\_02111], [RS\_CRYPTO\_02113],

- Configure [CRYPTO Tester] to have information necessary to generate or derive a key material

– whether generating/deriving an exportable key/secret seed <IsExportable1> (see note below)

- Configure [CRYPTO Tester] and [CRYPTOApp01] to share a symmetric key <SK1> with allowed

key material <KM1Exportable> (i.e. key or secret seed), and checks whether generated/derivated <KM1Exportable> can be used correctly by exporting <KM1Exportable> from [CRYPTOApp01] to [CRYPTO Tester], executing allowed usage <Usage1> of <KM1Exportable> on both sides, and

- Whether to compare <Result1> in [CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

NOTE: <IsExportable1> must be configured "true" to pass all test steps in this test case. Configuring <IsExportable1> to "false" can test whether Crypto Stack generates nonexportable keys/secret seeds, in which case Step 8 must fail and Step 9 and all further test steps would be

**Test Objective** Verify that Crypto Stack correctly generates cryptographic keys and secret seeds.

[RS\_CRYPTO\_02115], [RS\_CRYPTO\_02309]

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

<KM1Exportable> (i.e. key or secret seed):

– allowed usage <Usage1> (e.g. "kAllowDataEncryption")

– salt <Salt1> (when testing derivation of key/secret seed)

comparing the results <Result1> and <Result1'>.

**Test Steps Pass Criteria**

Generate/derive <KM1Exportable> using <AlgId1>, <Usage1>, <IsSession1>, <IsExportable1>, <SrcKM1>, <Salt1>, and

GenerateSymmetricKey/GeneratePrivatekey/DeriveKey/GenerateSeed/DeriveSeed.

NOTE: Exportable key/secret seed is generated by passing the argument "isExportable" with

5

202 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Trigger generation/derivation of <KM1Exportable> by sending <AlgId1>, <Usage1>, <IsSession1>, <IsExportable1>, <SrcKM1>, <Salt1>, and <Iteration1> to

[CRYPTOApp01].

<Iteration1>.

value "true" to Crypto API

**Pre-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up. **Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**ID** STS\_CRYPTO\_00012 **State** Draft

– used algorithm <AlgId1>

Cryptography

invalid.

**secret seeds.**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Configuration Parameters**

**Cluster**

Status contains success and no error.

Status contains success and no error.

Status contains success and no error.

Execution status contains success and no

<KM1Exported> is imported with success

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

error.

and no error.

4

Return <KM1Exportable> generation/derivation status (success/failure) to [CRYPTO Tester].

Check <KM1Exportable> generation/derivation

Send trigger of exporting <KM1Exportable> to

Export <KM1Exportable> (using <SK1>) to obtain <KM1Exported> (i.e. <KM1Exportable> in

Return <KM1Exportable> export status (success/failure) and <KM1Exported> to

Check <KM1Exportable> export status.

Trigger [CRYPTOApp01] to execute <Usage1> of

Execute <Usage1> using <KM1Exportable> to

Return execution status to [CRYPTO Tester].

Execute <Usage1> using <KM1Imported> in the same way as [CRYPTOApp01] to obtain

Return comparison result (matched/unmatched)

203 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send <Result1> to [CRYPTOApp01] for

Compare <Result1'> with <Result1>.

Import <KM1Exported> to obtain

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTO Tester]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTOApp01]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTO Tester]

**Step 15** [CRYPTO Tester]

**Step 16** [CRYPTOApp01]

**Step 17** [CRYPTOApp01]

**Step 18** [CRYPTO Tester]

status.

[CRYPTOApp01].

an exported format).

[CRYPTO Tester].

<KM1Imported>.

<KM1Exportable>.

obtain <Result1'>.

Check execution status.

<Result1>.

comparison.

to [CRYPTO Tester].

Check comparison result.

**Figure 15.11: Sequence diagram of STS\_CRYPTO\_00012.**

<span id="page-203-0"></span>**15.2.13 [STS\_CRYPTO\_00013] PKI/X.509 - handling of certificate signing re-**

5

204 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verify that Crypto Stack correctly handles certificate signing request (CSR) and certificates.

**quest (CSR) and certificates.**

Cryptography

**Trace to RS Criteria** [RS\_CRYPTO\_02306], [RS\_CRYPTO\_02115]

STC\_CRYPTO\_00001

**Affected Functional**

**Reference to Test Environment**

**Cluster**

**ID** STS\_CRYPTO\_00013 **State** Draft

4

- Configure [CRYPTO Tester] to have an intermediate certificate <IMCERT1>.

<TPvK1>, for creation of an end-entity certificate <EECERT1>.

- Configure [CRYPTOApp01] to have "CA Connector" permissions.

1. creates and exports certificate signing request <CSR1>. 2. verifies <RCERT1>-<IMCERT1>-<EECERT1> certificate chain.

failure, and then with valid <IMCERT1> expecting success. **Pre-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up. **Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

3. imports, exports, and removes <EECERT1>.

**Test Steps Pass Criteria**

Trigger creating certificate signing request

Return status (success/failure) of creating

Return export status (success/failure) and exported <CSR1'> to [CRYPTO Tester].

Check <CSR1'> by comparing <CSR1'> with

Trigger setting "Pending" status to <CSR1'>.

5

205 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Check status of exporting <CSR1'>.

Set "Pending" status to <CSR1'>.

<CSR1'> to [CRYPTO Tester].

Trigger exporting <CSR1'>.

Export <CSR1'>.

<CSR1>.

Check status of creating <CSR1'>.

Create <CSR1'> using <DN1>, <APbK1>, and

compared with <CSR1'> created by [CRYPTOApp01].

accessible as a "root of trust".

**Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] correctly:

- Configure [CRYPTO Tester] to have an asymmetric key pair: public key <TPbK1> and private key

- Configure [CRYPTO Tester] to have an expected certificate signing request <CSR1> to be

- Configure [CRYPTOApp01] to have a root certificate <RCERT1> installed in certificate-slot and

- Configure [CRYPTOApp01] to have an asymmetric key pair: a public key <APbK1> and a private key <APvK1>, and distinguished name <DN1> for creation of certificate signing request <CSR1'>.

Verification of certificate chain is first done with missing <IMCERT1> in [CRYPTOApp01] expecting

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Status has success and no error.

<CSR1'> matches <CSR1>.

Status contains success and no error.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTO Tester]

**Step 11** [CRYPTOApp01]

<CSR1'>.

<APvK1>.

Status contains success and no error.

Status contains success and no error.

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester] Verification status of

[CRYPTO Tester]

Status contains success and no error.

<RCERT1>-<EECERT1> chain is "kNoTrust", statuses of <RCERT1> and <EECERT1> are "kValid" and "kNoTrust", respectively. NOTE: The API VerifyCertChain updates status of <EECERT1> to "kNoTrust" because <IMCERT1> referenced by <EECERT1> is missing on the [CRYPTOApp01] side.

4

Return status (success/failure) of setting "Pending" status to [CRYPTOTester].

Check status of setting "Pending" status.

Trigger parsing <EECERT1> by sending <EECERT1> to [CRYPTOApp01].

Return status (success/failure) of parsing <EECERT1> to [CRYPTO Tester].

Check status of parsing <EECERT1>.

<RCERT1>-<EECERT1> chain to

Retrieve statuses of <RCERT1> and <EECERT1> using Certificate::GetStatus API.

Return verification status of

Check verification status of

<RCERT1> and <EECERT1>.

Verify <RCERT1>-<EECERT1> certificate chain.

<RCERT1>-<EECERT1> chain and statuses of <RCERT1> and <EECERT1> to [CRYPTO

<RCERT1>-<EECERT1> chain and statuses of

Trigger importing <EECERT1> to (non-)volatile

Import <EECERT1> to (non-)volatile storage.

Return status (success/failure) of importing <EECERT1> to [CRYPTO Tester].

Check status of importing <EECERT1>.

5

206 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Parse <EECERT1>.

Send trigger of verifying

[CRYPTOApp01].

**Step 12** [CRYPTOApp01]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTO Tester]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTOApp01]

**Step 17** [CRYPTO Tester]

**Step 18** [CRYPTO Tester]

**Step 19** [CRYPTOApp01]

**Step 20** [CRYPTOApp01]

**Step 21** [CRYPTOApp01]

**Step 22** [CRYPTO Tester]

**Step 23** [CRYPTO Tester]

**Step 24** [CRYPTOApp01]

**Step 25** [CRYPTOApp01]

**Step 26** [CRYPTO Tester]

Tester].

storage.

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester] <EECERT1> is valid.

[CRYPTO Tester]

Status contains success and no error.

"kValid."

Status contains success and no error.

Verification status of certificate chain is

4

Trigger parsing <IMCERT1> by sending <IMCERT1> to [CRYPTOApp01].

Return status (success/failure) of parsing <IMCERT1> to [CRYPTO Tester].

Check status of parsing <IMCERT1>.

<RCERT1>-<IMCERT1>-<EECERT1> certificate

Verify <RCERT1>-<IMCERT1>-<EECERT1>

<RCERT1>-<IMCERT1>-<EECERT1> certificate

Check verification status of certificate chain.

Trigger loading and exporting <EECERT1> from

Load and export <EECERT1> from (non-)volatile

Return <EECERT1> to [CRYPTO Tester].

Send trigger of removing <EECERT1> to

Remove <EECERT1> from (non-)volatile

Return status (success/failure) of removing <EECERT1> to [CRYPTO Tester].

Check status of removing <EECERT1>.

Trigger loading <EECERT1> from (non-)volatile

5

207 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Verify <EECERT1> using <TPbK1> retrieved

Parse <IMCERT1>.

Send trigger of verifying

certificate chain.

chain to [CRYPTOApp01].

Return verification status of

chain to [CRYPTO Tester].

(non-)volatile storage.

from <EECERT1>.

[CRYPTOApp01].

storage.

storage .

storage.

**Step 27** [CRYPTO Tester]

**Step 28** [CRYPTOApp01]

**Step 29** [CRYPTOApp01]

**Step 30** [CRYPTO Tester]

**Step 31** [CRYPTO Tester]

**Step 32** [CRYPTOApp01]

**Step 33** [CRYPTOApp01]

**Step 34** [CRYPTO Tester]

**Step 35** [CRYPTO Tester]

**Step 36** [CRYPTOApp01]

**Step 37** [CRYPTOApp01]

**Step 38** [CRYPTO Tester]

**Step 39** [CRYPTO Tester]

**Step 40** [CRYPTOApp01]

**Step 41** [CRYPTOApp01]

**Step 42** [CRYPTO Tester]

**Step 43** [CRYPTO Tester]

Pointer value of <EECERT1> is nullptr.

[CRYPTO Tester]

4

208 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Load <EECERT1> from (non-)volatile storage.

Return pointer value of <EECERT1> to

Check pointer value of <EECERT1>.

[CRYPTO Tester].

**Step 44** [CRYPTOApp01]

**Step 45** [CRYPTOApp01]

**Step 46** [CRYPTO Tester]

**Figure 15.12: Sequence diagram of STS\_CRYPTO\_00013.**

209 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-209-0"></span>**15.2.14 [STS\_CRYPTO\_00014] PKI/X.509 - verification of certificates with cer-**

**Test Objective** Verify that Crypto Stack correctly verifies and updates state of certificates according to certificate revocation list (CRL) and online certificate status protocol (OCSP).

- Configure [CRYPTO Tester] to have three asymmetric key pairs:

with <OCSPReq1'> and <OCSPReq2'> created by [CRYPTOApp01].

certificate <EECERT1> installed in certificate-slot and accessible. - Configure [CRYPTOApp01] to have "Trust Master" permission.

**ID** STS\_CRYPTO\_00014 **State** Draft

<OCSPResp1> and <OCSPResp2>.

Cryptography

key pair.

<RCERT1>.

accessible as "root of trust".

<EECERT1> by OCSP.

and private key <TPvK2>.

Import <CRL1>.

<TPbK3>, and private key <TPvK3>.

**Test Steps Pass Criteria**

Send <CRL1>, containing revocation of <RCERT1>, to [CRYPTOApp01].

Return status (success/failure) of importing

<CRL1> to [CRYPTO Tester].

**Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] correctly:

1. imports certificate revocation list <CRL1>.

4. imports a valid end-entity certificate <EECERT2>."

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Trace to RS Criteria** [RS\_CRYPTO\_02306], [RS\_CRYPTO\_02115]

STC\_CRYPTO\_00001

**(OCSP).**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Configuration Parameters**

**Cluster**

**tificate revocation list (CRL) and by online certificate status protocol**

1. public key <TPbK1> and private key <TPvK1> for creation of signed OCSP responses

contain same information as <RCERT1> below but with different asymmetric key pair. 3. public key <TPbK3> and private key <TPvK3> for creation of an end-entity certificate

2. public key <TPbK2> and private key <TPvK2> for creation of a root certificate <RCERT2> which

<EECERT2> which contain same information as <EECERT1> below but with different asymmetric

- Configure [CRYPTO Tester] to have certificate revocation list <CRL1> containing revocation of

- Configure [CRYPTO Tester] to have expected <OCSPReq1> and <OCSPReq2> to be compared

- Configure [CRYPTOApp01] to have a root certificate <RCERT1> installed in certificate-slot and

- Configure [CRYPTOApp01] to have an intermediate certificate <IMCERT1> and an end-entity

2. detects invalid certificate chain with revoked <RCERT1> by <CRL1> and with revoked

[CRYPTO Tester] has <EECERT2> created using distinguished name <DN2>, public key

Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

5. verifies <RCERT2>-<IMCERT1>-<EECERT2> certificate chain with <CRL1> and by OCSP.

3. imports a valid root certificate <RCERT2> and applies "set as root of trust."

**Pre-conditions** [CRYPTO Tester] has <RCERT2> created using distinguished name <DN1>, public key <TPbK2>,

5

210 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Status contains success and no error.

[CRYPTO Tester]

[CRYPTO Tester] Verification status of

respectively.

[CRYPTO Tester]

[CRYPTO Tester]

<RCERT1>-<IMCERT1>-<EECERT1> certificate chain is "kInvalid", statuses of <RCERT1>, <IMCERT1>, and <EECERT1> are "kInvalid", "kNoTrust", and "kNoTrust",

Status contains success and no error.

<OCSPReq1'> matches <OCSPReq1>.

4

Check status of importing <CRL1>.

<RCERT1>-<IMCERT1>-<EECERT1> certificate

Verify <RCERT1>-<IMCERT1>-<EECERT1>

Retrieve statuses of <RCERT1>, <IMCERT1>,

<RCERT1>-<IMCERT1>-<EECERT1> certificate chain and statuses of <RCERT1>, <IMCERT1>, and <EECERT1> to [CRYPTO Tester].

<RCERT1>-<IMCERT1>-<EECERT1> certificate chain and statuses of <RCERT1>, <IMCERT1>,

Trigger verifying

certificate chain.

and <EECERT1>.

Return verification status of

Check verification status of

Trigger creating <OCSPReq1'>.

Create <OCSPReq1'> using <RCERT1>, <IMCERT1>, and <EECERT1>.

Return status of creating <OCSPReq1'> to

Check status of creating <OCSPReq1'>.

Return <OCSPReq1'> to [CRYPTO Tester].

Check <OCSPReq1'> by comparing <OCSPReq1'> with <OCSPReq1>.

Trigger retrieving statuses of <RCERT1>, <IMCERT1>, and <EECERT1> by sending <OCSPResp1>, containing revocation of <RCERT1> and <EECERT1>, to

5

211 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Trigger exporting <OCSPReq1'>.

Export <OCSPReq1'>.

[CRYPTOApp01].

and <EECERT1>.

[CRYPTO Tester].

chain.

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTOApp01]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTO Tester]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTOApp01]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTO Tester]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTOApp01]

**Step 17** [CRYPTO Tester]

**Step 18** [CRYPTO Tester]

Statuses of <RCERT1>, <IMCERT1>, and <EECERT1> are "kInvalid", "kNoTrust", and

Status contains success and no error.

Status contains success and no error.

Status contains success and no error.

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

"kInvalid", respectively.

4

Retrieve verification statuses of <RCERT1>, <IMCERT1>, and <EECERT1> from

Return statuses of <RCERT1>, <IMCERT1>, and <EECERT1> to [CRYPTO Tester].

Check statuses of <RCERT1>, <IMCERT1>, and

Trigger importing <RCERT2> by sending <RCERT2> to [CRYPTOApp01].

Import <RCERT2> to non-volatile storage.

Return status (success/failure) of importing

Check status of importing <RCERT2>.

Trigger applying "set as root of trust" to

Apply "set as root of trust" to <RCERT2>.

as root of trust" to [CRYPTO Tester].

Return status (success/failure) of applying "set

Check status of applying "set as root of trust".

Trigger importing <EECERT2> by sending <EECERT2> to [CRYPTOApp01].

Import <EECERT2> to (non-)volatile storage.

Return status (success/failure) of importing <EECERT2> to [CRYPTO Tester].

Check status of importing <EECERT2>.

<RCERT2>-<IMCERT1>-<EECERT2> certificate

Verify <RCERT2>-<IMCERT1>-<EECERT2>

5

212 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<RCERT2> to [CRYPTO Tester].

**Step 19** [CRYPTOApp01]

**Step 20** [CRYPTOApp01]

**Step 21** [CRYPTO Tester]

**Step 22** [CRYPTO Tester]

**Step 23** [CRYPTOApp01]

**Step 24** [CRYPTOApp01]

**Step 25** [CRYPTO Tester]

**Step 26** [CRYPTO Tester]

**Step 27** [CRYPTOApp01]

**Step 28** [CRYPTOApp01]

**Step 29** [CRYPTO Tester]

**Step 30** [CRYPTO Tester]

**Step 31** [CRYPTOApp01]

**Step 32** [CRYPTOApp01]

**Step 33** [CRYPTO Tester]

**Step 34** [CRYPTO Tester]

**Step 35** [CRYPTOApp01]

Trigger verifying

certificate chain.

chain.

<OCSPResp1>.

<EECERT1>.

<RCERT2>.

[CRYPTO Tester] Verification status of

respectively.

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

"kNoTrust", respectively.

<RCERT2>-<IMCERT1>-<EECERT2> certificate chain is "kValid", statuses of <RCERT2>, <IMCERT1>, and <EECERT2> are "kValid", "kValid", and "kValid",

Status contains success and no error.

<OCSPReq2'> matches <OCSPReq2>.

Statuses of <RCERT2>, <IMCERT1>, and <EECERT2> are "kValid", "kInvalid", and

4

Retrieve statuses of <RCERT2>, <IMCERT1>,

<RCERT2>-<IMCERT1>-<EECERT2> certificate chain and statuses of <RCERT2>, <IMCERT1>, and <EECERT2> to [CRYPTO Tester].

<RCERT2>-<IMCERT1>-<EECERT2> chain and statuses of <RCERT2>, <IMCERT1>, and

and <EECERT2>.

Return verification status of

Check verification status of

Trigger creating <OCSPReq2'>.

Create <OCSPReq2'> using <RCERT2>, <IMCERT1>, and <EECERT2>.

Return status of creating <OCSPReq2'> to

Check status of creating <OCSPReq2'>.

Return <OCSPReq2'> to [CRYPTO Tester].

Check <OCSPReq2'> by comparing <OCSPReq2'> with <OCSPReq2>.

Trigger retrieving statuses of <RCERT2>, <IMCERT1>, and <EECERT2> by sending <OCSPResp2>, containing revocation of <IMCERT1>, to [CRYPTOApp01].

Retrieve verification statuses of <RCERT2>, <IMCERT1>, and <EECERT2> from

Return statuses of <RCERT2>, <IMCERT1>, and <EECERT2> to [CRYPTO Tester].

Check statuses of <RCERT2>, <IMCERT1>, and

213 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Trigger exporting <OCSPReq2'>.

Export <OCSPReq2'>.

<OCSPResp2>.

<EECERT2>.

<EECERT2>.

[CRYPTO Tester].

**Step 36** [CRYPTOApp01]

**Step 37** [CRYPTOApp01]

**Step 38** [CRYPTO Tester]

**Step 39** [CRYPTO Tester]

**Step 40** [CRYPTOApp01]

**Step 41** [CRYPTOApp01]

**Step 42** [CRYPTO Tester]

**Step 43** [CRYPTO Tester]

**Step 44** [CRYPTOApp01]

**Step 45** [CRYPTOApp01]

**Step 46** [CRYPTO Tester]

**Step 47** [CRYPTO Tester]

**Step 48** [CRYPTOApp01]

**Step 49** [CRYPTOApp01]

**Step 50** [CRYPTO Tester]

**Figure 15.13: Sequence diagram of STS\_CRYPTO\_00014.**

214 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-214-0"></span>**15.2.15 [STS\_CRYPTO\_00015] Encryption and decryption of randomly ac-**

**Test Objective** Verify that Crypto Stack correctly encrypts and decrypts randomly accessed data using "counter

**Trace to RS Criteria** [RS\_CRYPTO\_02304], [RS\_CRYPTO\_02001], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02115],

**Summary** [CRYPTO Tester] sends <Plaintext1> and <Offset1> to [CRYPTOApp01], and [CRYPTOApp01]

Decryption is tested in similar way as above described encryption.

size, and chosen within range of <Plaintext1>/<Ciphertext1>.

[CRYPTOApp01] or [CRYPTO Tester] is up to implementer.

- Symmetric key <SK1> can be accessed by [CRYPTOApp01].

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Trigger encryption of <Plaintext1> by sending <Plaintext1> and <Offset1> to [CRYPTOApp01].

Encrypt one encryption block in <Plaintext1> starting from <Offset1> using <SK1>.

Return encryption status (success/failure) to

[CRYPTO Tester].

Check encryption status.

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key (<SK1>), algorithm, and domain

5

215 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Configure [CRYPTO Tester] and [CRYPTOApp01] to have a common symmetric key <SK1> for

- Configure [CRYPTO Tester] to have plaintext data <Plaintext1> and <Plaintext2> which are larger

- Configure [CRYPTO Tester] to have ciphertext data <Ciphertext1> and <Ciphertext2> which are

encrypts one encryption block in <Plaintext1> starting from <Offset1> using symmetric key <SK1>.

[CRYPTO Tester] triggers the rest of the encryption, and [CRYPTOApp01] continues encryption up

[CRYPTO Tester] sends <Offset2> to [CRYPTOApp01], and [CRYPTOApp01] advances encryption postion in <Plaintext1> and state of stream cipher context by <Offset2>.

<Ciphertext1'> is compared with <Ciphertext1> which is generated in the same way on the

- Value of <Offset1> and <Offset2> are signed integers, multiple of encryption/decryption block

- Whether to compare encryption/decryption result (<Ciphertext1> and <Plaintext2>) in

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

- Data encryption/decryption on the [CRYPTO Tester] side is performed either prior to running test

[CRYPTO Tester]

error.

Encryption status contains success and no

**cessed data using "counter mode" stream cipher.**

[RS\_CRYPTO\_02201], [RS\_CRYPTO\_02302]

symmetric "counter mode" encryption/decryption.

to the end of <Plaintext1> to obtain <Ciphertext1'>.

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

mode" stream cipher.

Cryptography

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Configuration Parameters**

**Cluster**

**ID** STS\_CRYPTO\_00015 **State** Draft

than two encryption blocks.

[CRYPTO Tester] side.

or during a test step.

parameter as applicable.

larger than two decryption blocks.

Seek status contains success and no error.

Encryption status contains success and no

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

error.

Decryption status contains success and no

Comparison result is "matched."

error.

4

Trigger "seeking" encryption position of <Plaintext1> by sending <Offset2> to

Seek encryption position of <Plaintext1> and state of stream cipher context by <Offset2>.

Return seek status (success/failure) to [CRYPTO

Trigger remaining encryption of <Plaintext1>.

Return encryption status (success/failure) to

Send <Ciphertext1> (created in the same way as <Ciphertext1'> on the [CRYPTO Tester] side) to

Compare <Ciphertext1'> with <Ciphertext1>.

Return comparison result (matched/unmatched)

Trigger decryption of <Ciphertext2> by sending

Decrypt one decryption block in <Ciphertext2> starting from <Offset1> using <SK1>.

Return decryption status (success/failure) to

5

216 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Resume and complete encryption of <Plaintext1> to obtain <Ciphertext1'>.

[CRYPTOApp01].

Check seek status.

[CRYPTO Tester].

Check encryption status.

to [CRYPTO Tester].

[CRYPTOApp01].

[CRYPTO Tester].

Check decryption status.

Check comparison result.

<Ciphertext2> and <Offset1> to

[CRYPTOApp01] for comparison.

Tester].

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Step 17** [CRYPTO Tester]

**Step 18** [CRYPTOApp01]

**Step 19** [CRYPTOApp01]

**Step 20** [CRYPTO Tester]

Seek status contains success and no error.

Decryption status contains success and no

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

error.

4

Trigger "seeking" decryption position of <Ciphertext2> by sending <Offset2> to

Seek decryption position of <Ciphertext2> and state of stream cipher context by <Offset2>.

Return seek status (success/failure) to [CRYPTO

Trigger remaining decryption of <Ciphertext2>.

Return decryption status (success/failure) to

Send <Plaintext2> (created in the same way as <Plaintext2'> on the [CRYPTO Tester] side) to

Return comparison result (matched/unmatched)

217 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Compare <Plaintext2'> with <Plaintext2>.

Resume and complete decryption of <Ciphertext2> to obtain <Plaintext2'>.

[CRYPTOApp01].

Check seek status.

[CRYPTO Tester].

Check decryption status.

to [CRYPTO Tester].

Check comparison result.

[CRYPTOApp01] for comparison.

Tester].

**Step 21** [CRYPTO Tester]

**Step 22** [CRYPTOApp01]

**Step 23** [CRYPTOApp01]

**Step 24** [CRYPTO Tester]

**Step 25** [CRYPTO Tester]

**Step 26** [CRYPTOApp01]

**Step 27** [CRYPTOApp01]

**Step 28** [CRYPTO Tester]

**Step 29** [CRYPTO Tester]

**Step 30** [CRYPTOApp01]

**Step 31** [CRYPTOApp01]

**Step 32** [CRYPTO Tester]

**Figure 15.14: Sequence diagram of STS\_CRYPTO\_00015.**

218 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-218-0"></span>**15.2.16 [STS\_CRYPTO\_00016] Identification and version control of crypto-**

**Test Objective** Verify that Crypto Stack correctly handles UUIDs and versions of cryptographic objects and key

**Trace to RS Criteria** [RS\_CRYPTO\_02005], [RS\_CRYPTO\_02006], [RS\_CRYPTO\_02116], [RS\_CRYPTO\_02110],

– a common generator UUID for <SK1>, <SK2>, and <SK3>.

– version stamp later than <SK1Ver> and earlier than <SK3Ver>.

- loads key slot <KeySlot1> by its instance specifier <KeySlot1IS>. - retrieves prototyped properties <KeySlot1PProp> of <KeySlot1>.

- Configure [CRYPTO Tester] to have common symmetric keys <SK1>, <SK2> and <SK3> with: – COUIDs <SK1UID>, <SK2UID>, and <SK3UID>, respectively (each containing a generator

– <SK1>'s version stamp <SK1Ver> earlier than <SK2>'s version stamp <SK2Ver>, and <SK2Ver>

- Configure [CRYPTOApp01] to have a key slot <KeySlot1> with <SK2> already saved, and with

- Configure [CRYPTO Tester] to have instance specifier <KeySlot1IS> of <KeySlot1>.

- Configure [CRYPTOApp01] as the owner of <SK1>, <SK2>, <SK3>, and <KeySlot1>.

- compares versions between two cryptographic objects <SK1>, <SK2>, and <SK3>.

- Symmetric keys <SK1>, <SK2>, and <SK3> can be accessed by [CRYPTOApp01].

[CRYPTO Tester]

Status contains success and no error.

**graphic objects and key slots.**

**ID** STS\_CRYPTO\_00016 **State** Draft

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

ealier than <SK3>'s version stamp <SK3Ver>.

following prototyped properties (<KeySlot1PProp>):

– enough slot capacity to save <SK1>/<SK2>/<SK3>.

- loads cryptographic object <SK2> from <KeySlot1>. - retrieves COUID from cryptographic object <SK2>.

**Pre-conditions** - Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Trigger loading key slot <KeySlot1> by sending <KeySlot1>'s instance specifier <KeySlot1IS> to

Load <KeySlot1> by passing <KeySlot1IS> to KeyStorageProvider::LoadKeySlot API.

Return status of loading <KeySlot1> to [CRYPTO

5

219 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Check status of loading <KeySlot1>.

Trigger retrieving prototyped properties <KeySlot1PProp'> of key slot <KeySlot1>.

**Test Steps Pass Criteria**

[CRYPTOApp01].

Tester].

(origin) UUID and a version stamp).

– max number of allowed updates = 1.

**Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] correctly:

slots.

Cryptography

[RS\_CRYPTO\_02405]

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Configuration Parameters**

**Cluster**

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Comparison result is "matched."

Status contains success and no error.

Status contains success and no error.

Status contains success and no error.

4

Retrieve prototyped properties of <KeySlot1> to

Return status (success/failure) of retrieving <KeySlot1PProp'> to [CRYPTO Tester].

Check status of retrieving <KeySlot1PProp'>.

Compare <KeySlotPProp1'> with

Send <KeySlot1PProp1> to [CRYPTOApp01] for

Return comparison result (matched/unmatched)

Return status (success/failure) of loading <SK2>

Send trigger of retrieving COUID of loaded

Retrieve <SK2UID'> from loaded <SK2>.

Return status of retrieving <SK2UID'> to

Check status of retrieving <SK2UID'>.

Send <SK2UID> to [CRYPTOApp01] for

Compare <SK2UID'> with <SK2UID>.

Return comparison result (match/unmatch) to

5

220 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

obtain <KeySlot1PProp'>.

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTOApp01]

**Step 16** [CRYPTO Tester]

**Step 17** [CRYPTO Tester]

**Step 18** [CRYPTOApp01]

**Step 19** [CRYPTOApp01]

**Step 20** [CRYPTO Tester]

**Step 21** [CRYPTO Tester]

**Step 22** [CRYPTOApp01]

**Step 23** [CRYPTOApp01]

comparison.

<KeySlotPProp1>.

to [CRYPTO Tester].

[CRYPTOApp01].

to [CRYPTO Tester].

Check comparison result.

Send trigger of loading <SK2> to

Load <SK2> from <KeySlot1>.

Check status of loading <SK2>.

<SK2> to [CRYPTOApp01].

[CRYPTO Tester].

comparison.

[CRYPTO Tester].

[CRYPTO Tester]

[CRYPTO Tester]

<SK1EarlierThanSK2> matches "true", <SK1LaterThanSK2> matches "false", <SK2EarlierThanSK3> matches "true", and <SK2LaterThanSK3> matches "false".

Comparison result is "matched."

4

221 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 24** [CRYPTO Tester]

**Step 25** [CRYPTO Tester]

**Step 26** [CRYPTOApp01]

**Step 27** [CRYPTOApp01]

**Step 28** [CRYPTO Tester]

Check comparison result.

"HasEarlierVersionThan" and "HasLaterVersionThan".

Return <SK1EarlierThanSK2>,

and <SK2LaterThanSK3>.

Trigger comparing <SK1>'s version stamp with <SK2>'s, and <SK2>'s version stamp with <SK3>'s by sending <SK1> and <SK3> (in exported format) to [CRYPTOApp01].

Retrieve bool values <SK1EarlierThanSK2>, <SK1LaterThanSK2>, <SK2EarlierThanSK3>, and <SK2LaterThanSK3> by calling APIs

<SK1LaterThanSK2>, <SK2EarlierThanSK3>, and <SK2LaterThanSK3> to [CRYPTO Tester].

Check values of <SK1EarlierThanSK2>, <SK1LaterThanSK2>, <SK2EarlierThanSK3>,

**Figure 15.15: Sequence diagram of STS\_CRYPTO\_00016.**

<span id="page-221-0"></span>**15.2.17 [STS\_CRYPTO\_00017] Run-time properties of PrivateKey, SignerPriva-**

**Test Objective** Verify that Crypto Stack supports querying run-time properties of PrivateKey, SignerPrivateCtx,

5

222 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**teCtx, and KeyDecapsulatorPrivateCtx.**

and KeyDecapsulatorPrivateCtx. **ID** STS\_CRYPTO\_00017 **State** Draft

4

- [CRYPTOApp01] to have an asymmetric private key <APvK1> for algorithm <Alg1> (e.g. "SIG/ECDSA-256,SHA2-256") stored in a key slot accessible by an instance specifier

– and a key bit length <APvK1Len> (e.g. 256) support flag <SigPvCtx1KeyLenSupport>.

[CRYPTO Tester]

Status contains success and no error.

- [CRYPTO Tester] to have a hash algorithm <Alg2> (e.g. "SHA2-256") supported by tested Crypto

Algorithms <Alg1>, <Alg2>, and their associated/expected values are mentioned as examples (in

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Configuration Parameters**

Cryptography

<KeySlot1IS>.

implementation.

parenthesis with "e.g." notation). **Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] correctly:

– payload size <APvK1Payload> and

– signature size <SigPvCtx1SigSize>, – initialization status flag <SigPvCtx1Init>, – actual key bit length <SigPvCtx1ActKeyLen>, – actual key COUID <SigPvCtx1KeyUID>, – key available flag <SigPvCtx1KeyAvailable>, – minimum key bit length <SigPvCtx1MinKeyLen>, – maximum key bit length <SigPvCtx1MaxKeyLen>,

– primitive ID of used algorithm <APvK1AlgId>.

– required hash size <SigPvCtx1ReqHashSize>, – required hash algorithm ID <SigPvCtx1ReqHashAlgId>,

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Trigger loading asymmetric private key <APvK1> by sending <KeySlot1IS> to [CRYPTOApp01].

**Test Steps Pass Criteria**

Load <APvK1> using <APvK1IS>.

<APvK1> to [CRYPTO Tester].

<APvK1AlgId>.

Check status of loading <APvK1>.

Return status (success/failure) of loading

Trigger retrieving <APvK1>'s payload size <APvK1Payload> and primitive ID

Retrieve and return values of <APvK1Payload> and <APvK1AlgId> to [CRYPTO Tester].

5

223 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

1. retrieves <APvK1>'s:

2. retrieves <SigPvCtx1>'s:

3. retrieves <HFCtx1>'s:

– digest size <HFCtx1DigestSize>, – processing started flag <HFCtx1Started>, – and processing finished flag <HFCtx1Finished>. **Pre-conditions** - Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

**Trace to RS Criteria** [RS\_CRYPTO\_02309], [RS\_CRYPTO\_02005]

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

**Cluster**

<APvK1Payload> matches expected size by

<APvKAlgId> matches expected algorithm (e.g. "SIG/ECDSA-256,SHA-256").

Status contains success and no error.

<SigPvCtx1ReqHashSize> matches 32. <SigPvCtx1ReqHashAlgId> matches expected hash algorithm (e.g. "SHA-256"). <SigPvCtx1SigSize> matches 32.

[CRYPTO Tester]

implementation.

[CRYPTO Tester]

[CRYPTO Tester]

4

Check values of <APvK1Payload> and

Send trigger of creating SignerPrivateCtx <SigPvCtx1> to [CRYPTOApp01].

Create <SigPvCtx1> using <APvK1AlgId>.

Return status (success/failure) of creating <SigPvCtx1> to [CRYPTO Tester].

Check status of creating <SigPvCtx1>.

Retrieve and return values of <SigPvCtx1ReqHashSize>, <SigPvCtx1ReqHashAlgId>, and <SigPvCtx1SigSize> to [CRYPTO Tester].

<SigPvCtx1ReqHashAlgId>, and

<SigPvCtx1Init>, actual key bit length <SigPvCtx1ActKeyLen>, actual key COUID <SigPvCtx1KeyUID>, key available flag <SigPvCtx1KeyAvailable>, minimum key bit length <SigPvCtx1MinKeyLen>, maximum key bit length <SigPvCtx1MaxKeyLen>, and key bit length <APvK1Len> (e.g. 256) support flag

<SigPvCtx1KeyLenSupport>.

<SigPvCtx1KeyAvailable>, <SigPvCtx1MinKeyLen>, <SigPvCtx1MaxKeyLen>, and

Tester].

<SigPvCtx1SigSize>.

Trigger retrieving <SigPvCtx1>'s required hash size <SigPvCtx1ReqHashSize>, required hash alogrithm ID <SigPvCtx1ReqHashAlgId>, and signature size <SigPvCtx1SigSize>.

Check values of <SigPvCtx1ReqHashSize>,

Trigger retrieving <SigPvCtx1>'s initialization flag

Retrieve and return values of <SigPvCtx1Init>, <SigPvCtx1ActKeyLen>, <SigPvCtx1KeyUID>,

<SigPvCtx1KeyLenSupport> to [CRYPTO

5

224 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<APvK1AlgId>.

**Step 7** [CRYPTO Tester]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTOApp01]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTO Tester]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTOApp01]

**Step 14** [CRYPTO Tester]

**Step 15** [CRYPTO Tester]

**Step 16** [CRYPTOApp01]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

Status contains success and no error.

<SigPvCtx1Init> matches true. <SigPvCtx1ActKeyLen> matches <APvK1Len> (e.g. 256).

<SigPvCtx1KeyUID> matches <APvK1UID>. <SigPvCtx1KeyAvailable> matches true.

<SigPvCtx1Init> matches false. <SigPvCtx1ActKeyLen> matches 0. <SigPvCtx1KeyUID> matches Nil. <SigPvCtx1KeyAvailable> matches false.

<SigPvCtx1MinKeyLen> and

values by implementation.

<SigPvCtx1MinKeyLen> match expected

Status contains success and no error.

<SigPvCtx1KeyLenSupport> matches true.

4

Check values of <SigPvCtx1Init>,

<SigPvCtx1KeyAvailable>, <SigPvCtx1MinKeyLen>, <SigPvCtx1MaxKeyLen>, and <SigPvCtx1KeyLenSupport>.

<SigPvCtx1ActKeyLen>, <SigPvCtx1KeyUID>,

Trigger setting <APvK1> to <SigPvCtx1>.

Return status (success/failure) of setting <APvK1> to [CRYPTO Tester].

Trigger retrieving <SigPvCtx1>'s initialization flag

Retrieve and return values of <SigPvCtx1Init>, <SigPvCtx1ActKeyLen>, <SigPvCtx1KeyUID>, and <SigPvCtx1KeyAvailable> to [CRYPTO

<SigPvCtx1ActKeyLen>, <SigPvCtx1KeyUID>,

Trigger creating <HFCtx1> by sending <Alg2> to

Set <APvK1> to <SigPvCtx1>.

Check status of setting <APvK1>.

<SigPvCtx1Init>, actual key bit length <SigPvCtx1ActKeyLen>, actual key COUID <SigPvCtx1KeyUID>, and key available flag

<SigPvCtx1KeyAvailable>.

Check values of <SigPvCtx1Init>,

and <SigPvCtx1KeyAvailable>.

Create <HFCtx1> using <Alg2>.

<HFCtx1> to [CRYPTO Tester].

Check status of creating <HFCtx1>.

Trigger retrieving <HFCtx1>'s digest size <HFCtx1DigestSize>, started flag <HFCtx1Started>, and finished flag

5

225 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Return status (success/failure) of creating

[CRYPTOApp01].

<HFCtx1Finished>.

**Step 17** [CRYPTO Tester]

**Step 18** [CRYPTO Tester]

**Step 19** [CRYPTOApp01]

**Step 20** [CRYPTOApp01]

**Step 21** [CRYPTO Tester]

**Step 22** [CRYPTO Tester]

**Step 23** [CRYPTOApp01]

**Step 24** [CRYPTO Tester]

**Step 25** [CRYPTO Tester]

**Step 26** [CRYPTOApp01]

**Step 27** [CRYPTOApp01]

**Step 28** [CRYPTO Tester]

**Step 29** [CRYPTO Tester]

Tester].

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

<HFCtx1Started> matches false. <HFCtx1Finished> matches true.

Statuses contain success and no error.

<HFCtx1Started> matches true. <HFCtx1Finished> matches false.

<HFCtx1DigestSize> matches 32. <HFCtx1Started> matches false. <HFCtx1Finished> matches false.

Status contains success and no error.

4

**Step 30** [CRYPTOApp01]

**Step 31** [CRYPTO Tester]

**Step 32** [CRYPTO Tester]

**Step 33** [CRYPTOApp01]

**Step 34** [CRYPTOApp01]

**Step 35** [CRYPTO Tester]

**Step 36** [CRYPTO Tester]

**Step 37** [CRYPTOApp01]

**Step 38** [CRYPTO Tester]

**Step 39** [CRYPTO Tester]

**Step 40** [CRYPTOApp01]

**Step 41** [CRYPTOApp01]

**Step 42** [CRYPTO Tester]

**Step 43** [CRYPTO Tester]

**Step 44** [CRYPTOApp01]

**Step 45** [CRYPTO Tester]

methods.

<HFCtx1Finished>.

<HFCtx1Finished>.

Retrieve and return values of

<HFCtx1DigestSize>, <HFCtx1Started>, and <HFCtx1Finished> to [CRYPTO Tester].

Check values of <HFCtx1DigestSize>, <HFCtx1Started>, and <HFCtx1Finished>.

Send trigger of calling Start method to

Return call status (success/failure) of Start

Trigger retrieving <HFCtx1>'s started flag <HFCtx1Started> and finished flag

Check values of <HFCtx1Started>, and

Send trigger of calling Update and Finish

Call Update method of <HFCtx1> with arbitrary data, and then call Finish method of <HFCtx1>.

Return call status (success/failure) of Update and Finish methods to [CRYPTO Tester].

Check call statuses of Update and Finish

Trigger retrieving <HFCtx1>'s started flag <HFCtx1Started> and finished flag

Check values of <HFCtx1Started>, and

Retrieve and return values of <HFCtx1Started>, and <HFCtx1Finished> to [CRYPTO Tester].

226 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

methods to [CRYPTOApp01].

Retrieve and return values of <HFCtx1Started>, and <HFCtx1Finished> to [CRYPTO Tester].

Call Start method of <HFCtx1>.

method to [CRYPTO Tester].

<HFCtx1Finished>.

<HFCtx1Finished>.

Check call status of Start method.

[CRYPTOApp01].

**Figure 15.16: Sequence diagram of STS\_CRYPTO\_00017.**

227 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-227-0"></span>**15.2.18 [STS\_CRYPTO\_00018] Run-time properties of cryptographic primitives**

SymmetricBlockCipherCtx, AuthCipherCtx, and KeyDecapsulatorPrivateCtx.

stored in a key slot accessible by an instance specifier <KeySlot1IS>.

1. retrieves SymmetricBlockCipherCtx <SymBCCtx1>'s:

– maximum associated data size <AuthCCtxMaxDataSize>,

– validity flag <AuthCCtx1ValidIVSize> of an IV size <Alg1IvSize> (e.g. 16),

[CRYPTO Tester]

Status contains success and no error.

– kind of transformation <SymBCCtx1Transform>, – max input only flag <SymBCCtx1MaxIOnly>, – max output only flag <SymBCCtx1MaxOOnly>, – maximum input size <SymBCCtx1MaxISize>, – and maximum output size <SymBCCtx1MaxOSize>.

2. retrieves AuthCipherCtx <AuthCCtx1>'s:

– KEK entropy <KeyDecPvCtx1KekEnt>,

**Test Steps Pass Criteria**

Load <SK1> using <KeySlot1IS>.

Check status of loading <SK1>.

– and actual IV bit length <AuthCCtx1ActIvLen>. 3. retrieves StreamCipherCtx <StrCCtx1>'s: – kind of transformation <StrCCtx1Transform>, – byte-wise mode flag <StrCCtx1ByteMode>, – and seekable mode flag <StrCCtx1SeekableMode>. 4. retrieves KeyDecapsulatorPrivateCtx <KeyDecPvCtx1>'s:

– and encapsulated size <KeyDecPvCtx1EncSize>. **Pre-conditions** - Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Trigger loading symmetric key <SK1> by sending

Return status (success/failure) of loading <SK1>

5

228 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [CRYPTO Tester] to have <SK1>'s associated algorithm information <Alg1> (e.g.

**Test Objective** Verify that Crypto Stack supports querying run-time properties of cryptographic primitives

**ID** STS\_CRYPTO\_00018 **State** Draft

parenthesis with "e.g." notation). **Summary** [CRYPTO Tester] checks whether [CRYPTOApp01] correctly:

– block size <SymBCCtx1BlkSize>,

– IV size <AuthCCtx1IVSize>, – block size <AuthCCtx1BlkSize>,

STC\_CRYPTO\_00001 in [Test configurations](#page-173-2)

Cryptography

**Trace to RS Criteria** [RS\_CRYPTO\_02309], [RS\_CRYPTO\_02205]

"GCM/AES-128").

**vateCtx.**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTO Tester]

<KeySlot1IS>.

to [CRYPTO Tester].

**Configuration Parameters**

**Cluster**

**- SymmetricBlockCipherCtx, AuthCipherCtx, and KeyDecapsulatorPri-**

- [CRYPTOApp01] to have a symmetric key <SK1> for algorithm <Alg1> (e.g. "GCM/AES-128")

- [CRYPTO Tester] to have <Alg2> (e.g. "KEM/RSA-2048") for KeyDecapsulatorPrivateCtx. Algorithms <Alg1>, <Alg2>, and their associated/expected values are mentioned as examples (in

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

<SymBCCtx1BlkSize> matches value expected by <Alg1> (e.g. 16). <SymBCCtx1Transform> matches CryptoTransform::kEncrypt. <SymBCCtx1MaxIOnly> and <SymBCCtx1MaxOOnly> match value (true/false) expected by <Alg1>. <SymBCCtx1MaxISize> and <SymBCCtx1MaxOSize> match value expected by <Alg1> (e.g. 16).

Status contains success and no error.

Status contains success and no error.

4

Trigger creating SymmetricBlockCipherCtx

Create <SymBCCtx1> using <Alg1> retrieved

Return status (success/failure) of creating <SymBCCtx1> to [CRYPTO Tester].

Check status of creating <SymBCCtx1>.

Trigger setting <SK1> to <SymBCCtx1>.

Set <SK1> to <SymBCCtx1> with encryption

Return status (success/failure) of setting <SK1>

Trigger retrieving <SymBCCtx1>'s block size <SymBCCtx1BlkSize>, kind of transformation <SymBCCtx1Transform>, max input only flag <SymBCCtx1MaxIOnly>, max output only flag <SymBCCtx1MaxOOnly>, maximum input size <SymBCCtx1MaxISize>, and maximum output

<SymBCCtx1MaxOSize> to [CRYPTO Tester].

Trigger creating AuthCipherCtx <AuthCCtx1> by

5

229 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

sending <Alg1> to [CRYPTOApp01].

Create <AuthCCtx1> using <Alg1>.

Check values of <SymBCCtx1BlkSize>,

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTOApp01]

**Step 7** [CRYPTOApp01]

**Step 8** [CRYPTO Tester]

**Step 9** [CRYPTO Tester]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTOApp01]

**Step 12** [CRYPTO Tester]

**Step 13** [CRYPTO Tester]

**Step 14** [CRYPTOApp01]

**Step 15** [CRYPTO Tester]

**Step 16** [CRYPTO Tester]

**Step 17** [CRYPTOApp01]

mode.

to [CRYPTO Tester].

Check status of setting <SK1>.

size <SymBCCtx1MaxOSize>.

Retrieve and return values of <SymBCCtx1BlkSize>, <SymBCCtx1Transform>, <SymBCCtx1MaxIOnly>, <SymBCCtx1MaxOOnly>, <SymBCCtx1MaxISize>, and

<SymBCCtx1Transform>, <SymBCCtx1MaxIOnly>, <SymBCCtx1MaxOOnly>, <SymBCCtx1MaxISize>, and <SymBCCtx1MaxOSize>.

<SymBCCtx1>.

from <SK1>.

Status contains success and no error.

[CRYPTO Tester]

[CRYPTO Tester]

by <Alg1> (e.g. 16).

[CRYPTO Tester]

[CRYPTO Tester]

<Alg1>.

<AuthCCtx1MaxDataSize>, <AuthCCtx1IVSize>, and

<AuthCCTx1BlkSize> match values expected

<AuthCCtx1ValidIVSize> matches value (true/false) expected by <Alg1IvSize> and

<AuthCCtx1ActIvLen> matches value expected by <Alg1> (e.g. 96).

Status contains success and no error.

Status contains success and no error.

4

Return status (success/failure) of creating <AuthCCtx1> to [CRYPTO Tester].

Check status of creating <AuthCCtx1>.

Trigger retrieving <ACCtx1>'s maximum associated data size <AuthCCtx1MaxDataSize>,

IV size <AuthCCtx1IVSize>, block size <AuthCCTx1BlkSize>, validity flag <AuthCCtx1ValidIVSize> of an IV size <Alg1IvSize> (e.g. 16), and actual IV bit length

<AuthCCtx1MaxDataSize>, <AuthCCtx1IVSize>, <AuthCCTx1BlkSize>, <AuthCCtx1ValidIVSize>, and <AuthCCtx1ActIvLen> to [CRYPTO Tester].

Check values of <AuthCCtx1MaxDataSize>, <AuthCCtx1IVSize>, <AuthCCTx1BlkSize>,

Trigger creating StreamCipherCtx <StrCCtx1>.

Create <StrCCtx1> using <Alg1> retrieved from

Return status (success/failure) of creating <StrCCtx1> to [CRYPTO Tester].

Check status of creating <StrCCtx1>.

Trigger setting <SK1> to <StrCCtx1>.

to [CRYPTO Tester].

Check status of setting <SK1>.

Trigger retrieving <StrCCtx1>'s kind of transformation <StrCCtx1Transform>, byte-wise mode flag <StrCCtx1ByteMode>, and seekable mode flag <StrCCtx1SeekableMode>.

Set <SK1> to <StrCCtx1> with decryption mode.

Return status (success/failure) of setting <SK1>

5

230 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<AuthCCtx1ActIvLen>.

Retrieve and return values of

<AuthCCtx1ValidIVSize>, and <AuthCCtx1ActIvLen>.

**Step 18** [CRYPTOApp01]

**Step 19** [CRYPTO Tester]

**Step 20** [CRYPTO Tester]

**Step 21** [CRYPTOApp01]

**Step 22** [CRYPTOApp01]

**Step 23** [CRYPTO Tester]

**Step 24** [CRYPTOApp01]

**Step 25** [CRYPTOApp01]

**Step 26** [CRYPTO Tester]

**Step 27** [CRYPTO Tester]

**Step 28** [CRYPTOApp01]

**Step 29** [CRYPTOApp01]

**Step 30** [CRYPTO Tester]

**Step 31** [CRYPTO Tester]

<SK1>.

[CRYPTO Tester]

[CRYPTO Tester]

[CRYPTO Tester]

expected by <Alg2>.

<StrCCtx1Transform> matches CryptoTransform::kDecrypt. <StrCCtx1ByteMode> matches value expected by <Alg1> (e.g. false).

expected by <Alg1> (e.g. true).

<StrCCtx1SeekableMode> matches value

Status contains success and no error.

<KeyDecPvCtx1KekEnt> matches value

<KeyDecPvCtx1EncSize> matches value expected by <Alg2> and implementation.

4

**Step 32** [CRYPTOApp01]

**Step 33** [CRYPTO Tester]

**Step 34** [CRYPTO Tester]

**Step 35** [CRYPTOApp01]

**Step 36** [CRYPTOApp01]

**Step 37** [CRYPTO Tester]

**Step 38** [CRYPTO Tester]

**Step 39** [CRYPTOApp01]

**Step 40** [CRYPTO Tester]

Tester].

Retrieve and return values of

<StrCCtx1ByteMode>, and <StrCCtx1SeekableMode>.

[CRYPTOApp01].

<StrCCtx1Transform>, <StrCCtx1ByteMode>, and <StrCCtx1SeekableMode> to [CRYPTO

Check values of <StrCCtx1Transform>,

Trigger creating KeyDecapsulatorPrivateCtx <KeyDecPvCtx1> by sending <Alg2> to

Create <KeyDecPvCtx1> using <Alg2>.

Return status (success/failure) of creating <KeyDecPvCtx1> to [CRYPTO Tester]

Check status of creating <KeyDecPvCtx1>.

Trigger retrieving <KeyDecPvCtx1>'s KEK entropy <KeyDecPvCtx1KekEnt> and encapsulated size <KeyDecPvCtx1EncSize>.

<KeyDecPvCtx1EncSize> to [CRYPTO Tester].

Check values of <KeyDecPvCtx1KekEnt> and

231 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Retrieve and return values of <KeyDecPvCtx1KekEnt> and

<KeyDecPvCtx1EncSize>.

**Figure 15.17: Sequence diagram of STS\_CRYPTO\_00018.**

232 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-232-0"></span>**16 Test configuration and test steps for Platform**

**Figure 16.1: Illustration of test setup for STC-PHM-00001.**

The Jenkins Server, running the job with the PHM Management test (PHM Tester) isconnected via Ethernet to ECU1 hosting the System Test Applications [PHMApp01],

233 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Each application runs the corresponding supervised entities 1, 2 and 3.

**Health Management**

<span id="page-232-2"></span>**16.1.1 Test configurations of Health Monitoring**

**Description** Standard Jenkins server for PHM Management test

<span id="page-232-1"></span>**16.1 Test System**

**Configuration ID** STC\_PHM\_00001

**ECU 2** Hardware, 192.168.100.5 **Jenkins** Jenkins Server, 192.168.100.10

[PHMApp02], [PHMApp03], [PHMAppCheck].

The PHM Tester is supposed to check the pass criteria.

-Health status of the 3 supervised entities is

The communication between PHM Tester and the applications on the ECU may take place over the SE functional cluster in form of Application and Services messages.

**Test Objective** Verification that the PHM management functional cluster can perform Alive Supervision and do the

- Configuring (per application), for PHMApp01, PHMApp02, PHMApp03: -AliveReferenceCycle1, AliveReferenceCycle2, AliveRefere nceCycl3

-ExpectedAliveIndications1, ExpectedAliveIndications2, E xpectedAliveIndications3

-ExpiredSupervisionCyclesTolerance1, ExpiredSupervisionC yclesTolerance2,

- Machine state shall be Driving, in which all System Test Applications shall start.

was for a short time, that the supervised entity went to failed state bu t not expired.

- ECU is in Machine State Startup and - Operating system on ECU has booted.

5

234 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

-Then after enough time, application [PHMApp02] shall miss some checkpoints reporting, yet it

kOK

-Then after another enough time, the application [PHMApp 03] shall miss some checkpoints reporting, to the extent that the supervised entity went to expired, leading to process reset.

**Summary** -Health Monitoring shall examine the alive supervision of 3 cyclic supervised entities. They shall report their checkpoints at the proper timing, within the configured margins.

STC\_PHM\_00001 in [Test configurations of Health Monitoring](#page-232-2)

<span id="page-233-1"></span>**16.2.1 [STS\_HM\_00001] HM Performing Alive Supervision**

-MaxMargin1, MaxMargin2, MaxMargin3 -MinMargin1, MinMargin2, MinMargin3

ExpiredSupervisionCyclesTolerance3

**Pre-conditions** - PHM Tester is connected to ECU via TCP.

**Step 1** [PHMApp01], [PHMApp02], [PHMApp03]

**Step 2** [PHMAppCheck]

-ApplicationRecoveryAction is <Reset the Process> - Configured Manifest with Platform Health management

- Software components on ECU are initialized.

**Post-conditions** TCP connection between PHM Tester and ECU is closed.

**Test Steps Pass Criteria**

All applications are reporting their checkpoints with the correct timing. i.e. reporting <ExpectedAliveIndications> within time corresponding to their <AliveReferenceCycle>.

After time corresponding to 100 x the longest <AliveReferenceCycle>, check the status of the 3 supervised entities using their Health channels.

configured recovery actions **ID** STS\_HM\_00001 **State** Draft

PHM

**Trace to RS Criteria** [RS\_HM\_09125]

<span id="page-233-0"></span>**16.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

**Cluster**

-Health status of the 3 supervised entities is

-Health status of the supervised entities 1

-Health status of the supervised entity 2 is

-Health status of the supervised entity 1 is

-Health status of the supervised entity 2 is

-Health status of the supervised entity 3 is

-Process of [PHMApp03] resets

kOK

and 3 is kOK

kFailed

kOK

kFailed

kExpired

4

Supervised entity 2 is missing some of its checkpoints, yet within its configured margins

After time corresponding to 100 x the longest <AliveReferenceCycle>, check the status of the 3 supervised entities using their Health channels.

Supervised entity 2 is missing some of its checkpoints, and surpassing its configured margins <MaxMargin2> and < MinMargin2>, yet for time less than <ExpiredSupervisionC

After time corresponding to 100 x the longest <AliveRefe renceCycle>, check the status of the 3 supervised entities using their Health channels.

Supervised entity 3 is missing some of its checkpoints, and surpassing its configured margins <MaxMargin3> and < MinMargin3>, and for time more than <ExpiredSupervisionC

<ExpiredSupervisionCyclesTolerance3>, check the status of the 3 supervised entities using their

qualification of SE expiry and the recovery

**Test Objective** Verification that the PHM management functional cluster can perform Deadline Supervision and

STC\_PHM\_00001 in [Test configurations of Health Monitoring](#page-232-2)

5

235 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

yclesTolerance2>

yclesTolerance3>.

Health channels.

action>

PHM

**Trace to RS Criteria** [RS\_HM\_09235]

**Step 9** Waiting for the configured time <Time between

After time corresponding to

<span id="page-234-0"></span>**16.2.2 [STS\_HM\_00002] HM for Deadline Supervision**

do the configured recovery actions **ID** STS\_HM\_00002 **State** Draft

<MaxMargin2> and <MinMargin2>

**Step 3** [PHMApp02]

**Step 4** [PHMAppCheck]

**Step 5** [PHMApp02]

**Step 6** [PHMAppCheck]

**Step 7** [PHMApp03].

**Step 8** [PHMAppCheck].

**Affected Functional**

**Reference to Test Environment**

**Cluster**

-Health status of the 3 supervised entities is

-Health status of the supervised entity 1 is

-Health status of the supervised entities 2 is

4

Deadline Supervision Parameters Source to Target checkpoints

-Supervised entity1 of MinDeadline1, MaxDeadline1 -Supervised entity2 of MinDeadline2, MaxDeadline2 -Supervised entity3 of MinDeadline3, MaxDeadline3

- Configured Manifest with Platform Health management

- Software components on ECU are initialized.

**Post-conditions** TCP connection between PHM Tester and ECU is closed.

**Test Steps Pass Criteria**

After some enough time to Check the checkpoints status(S ource to Target) of 3 supervised entities using their Health channels.

All applications are reporting their Transition (Source to Target) checkpoints with the correct timing more than <MinDeadline> and less than

Supervised Entity2 missing some of its Source to Target checkpoints, yet with in its configured Deadline time <MinDeadline1>, <MaxDeadline1>

After time corresponding Check the checkpoints status(Source to Target) of 1 supervised entity

Supervised Entity 2 is reporting its Target checkpoints with exceeding configured time <MaxDeadline2>, yet for t he time below than

<ExpiredTolerance2> Check the checkpoints status (Target) of 2 supervised entity using their

5

236 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

using their Health channels.

After some time, corresponding

<ExpiredTolerance2>

Health channels.

**Summary** -Health Monitoring shall examine the Deadline supervision of 3 supervised entities. They shall report their checkpoints at the proper timing, within the configured margins.

-MinMargin1, MinMargin2, MinMargin3

the Process>

**Pre-conditions** - PHM Tester is connected to ECU via TCP.

**Step 1** [PHMApp01], [PHMApp02], [PHMApp03]

<MaxDeadline>.

**Step 2** [PHMAppCheck]

**Step 3** [PHMApp02]

**Step 4** [PHMAppCheck]

**Step 5** [PHMApp02]

**Step 6** [PHMAppCheck]

- Configuring (per application), for PHMApp01, PHMApp02, PHMApp03:Configured time of

-ExpiredTolerance1, ExpiredTolerance2, ExpiredTolerance3 -ApplicationRecoveryAction is <Reset

-Then after enough time, application [PHMApp02] shall miss some checkpoints reporting, yet it

kOK

kOK

kFailed.

-Then after another enough time, the application [PHMApp 03] shall miss some checkpoints reporting, to the extent that the supervised entity went to expired, leading to p rocess reset.

- Machine state shall be Driving, in which all System Test Applications shall start.

was for a short time, that the supervised entity went to failed state but not expired.

- ECU is in Machine State Startup and Operating system on ECU has booted.

**Configuration Parameters**

**Main Test Execution**

-Health status of the supervised entity 1 is

-Health status of the supervised entity 2 is

-Health status of the supervised entity 3 is

-Process of [PHMApp03] resets

kOK

kFailed

kExpired

4

**Test Objective** Verification that the PHM management functional cluster can perform Logical Supervision and do

-Configured Graph of Checkpoints(CP) (initial and Final) Connected by transitions.

-Supervised entity1 of correct sequence CheckPoint(CP) t ask (from A to B then C) -Supervised entity2 of incorrect sequence CheckPoint(CP) task (from A to C then B)

- Machine state shall be Driving, in which all System Test Applications shall start.

was for a short time, that the supervised entity went to failed state but not expired.

- ECU is in Machine State Startup and Operating system on ECU has booted.

5

237 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

their logical checkpoints execute with configured correct sequence and incorrect sequence. -[PHMApp01] are reporting their correct sequence of Logical CP Transition (Source to Target)

-Then after enough time, application [PHMApp02] shall miss some checkpoints reporting, yet it

-Then after another enough time, the application [PHMApp 02] shall miss some checkpoints reporting, to the extent that the supervised entity went to expired, leading to process reset.

**Summary** -Health Monitoring shall examine the Logical supervision of supervised entities. They shall report

checkpoints and fin ally health status of Supervised1 is executed.

-Configuring (per application), for PHMApp01, PHMApp02: configured Graph of 1 to 1 Sequential process of Logical Supervision CheckPoint(CP) task (A, B, C), Here A, B, C is program task of CP

STC\_PHM\_00001 in [Test configurations of Health Monitoring](#page-232-2)

Supervised Entity 3 is reporting its Target checkpoints with time less than <MinDeadline3>, and for time more than <ExpiredTolerance3>.

<ExpiredTolerance3> to Check the checkpoints status (Source to Target) of 3 supervised entity

qualification of SE expiry and the recovery

After some time, corresponding

using their Health channels

<span id="page-236-0"></span>**16.2.3 [STS\_HM\_00003] HM for Logical Supervision**

the configured recovery actions **ID** STS\_HM\_00003 **State** Draft

-ExpiredTolerance1, ExpiredTolerance2

**Pre-conditions** - PHM Tester is connected to ECU via TCP.

-ApplicationRecoveryAction is <Reset the Process> - Configured Manifest with Platform Health management

- Software components on ECU are initialized.

**Post-conditions** TCP connection between PHM Tester and ECU is closed.

**Test Steps Pass Criteria**

**Step 9** Waiting for the configured time <Time between

action>

PHM

**Trace to RS Criteria** [RS\_HM\_09222]

**Step 7** [PHMApp03].

**Step 8** [PHMAppCheck].

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

**Cluster**

-Health status of the 2 supervised entities is

-Health status of the supervised entity 1 is

-Health status of the supervised entities 2 is

-Health status of the supervised entity 2 is

-Process of [PHMApp03] resets

kOK

kOK

kFailed.

kExpired

4

All applications are reporting their correct sequence of Logical CP Transition (Source to Target) checkpoints within the Graph (initial and

After some enough time to Check the logical checkpoints status(Source to Target) of 2 supervised entities using their Health channels.

Supervised Entity1 of Logical checkpoints execute correct sequence as per configured CP

After time corresponding Check the Logical checkpoints status(Source to Target) of 1 supervised entity using their Health channels.

Supervised Entity 2 of Logical checkpoints execute incorrect sequence as per configured CP task (from A to C then B), yet for time less

After some time, to Check the Logical checkpoints status of 2 supervised entity using

After some time, corresponding to <ExpiredTolerance2> Check the Logical checkpoints status of 2 supervised entity using

qualification of SE expiry and the recovery

**ID** STS\_PHM\_00001 **State** Draft

<span id="page-237-0"></span>**16.2.4 [STS\_PHM\_00004]Determination of Local Supervision Status from Su-**

**Test Objective** Verification, that the PHM management functional cluster can perform a Local Supervision Status of

5

238 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Supervised Entity 2 is missing some Logical checkpoints execute correct sequence as per configured CP task (from A to B then C), and for time more than <ExpiredTolerance 2>.

task (from A to B then C)

than <ExpiredTolerance2>

their Health channels.

their Health channels.

**Step 9** Waiting for the configured time <Time between

Platform Health Monitoring

[RS\_PHM\_00111],

action>

**Step 1** [PHMApp01], [PHMApp02]

**Step 2** [PHMAppCheck]

**Step 3** [PHMApp01]

**Step 4** [PHMAppCheck]

**Step 5** [PHMApp02]

**Step 6** [PHMAppCheck]

**Step 7** [PHMApp02].

**Step 8** [PHMAppCheck].

**pervised Entity.**

**Affected Functional Cluster**

**Trace to RS Criteria**

PHM App

Final).

4

- Configuring (per application), for PHMApp01, PHMApp02, PHMApp03.

-FailedSupervisionCyclesTolerance1, FailedSupervisionCyclesTolerance2,

-ExpiredSupervisionCyclesTolerance1, ExpiredSupervisionCyclesTolerance2,

**Summary** - Health Monitoring Initial Supervision Mode (Initial Mode) (i.e. each Supervised Entity that is activated

-Machine State Driving, in which all System Test Applications [App01] shall start is defined.

in the initial mode). then to verify all possible state of local Supervision status of Supervised Entity.

STC\_PHM\_00001 in [Test configurations of Health Monitoring](#page-232-2)

- SupervisionCycle1, SupervisionCycle2, SupervisionCycle3.

-ApplicationRecoveryAction is <Reset the Process>.

FailedSupervisionCyclesTolerance3.

ExpiredSupervisionCyclesTolerance3.

**Pre-conditions** - PHM Tester is connected to ECU via TCP.

**Step 1** [PHMApp01], [PHMApp02], [PHMApp03]

and for time more than

[PHMApp01].

[PHMApp01].

-Health Monitoring Contribution to Machine.

- Software components on ECU are initialized.

**Test Steps Pass Criteria**

All applications are reporting their Local Supervision Status of a Supervised Entity result of Alive Supervision, result of Deadline Supervision, result of Logical Supervision is

Report incorrect result of Alive Supervision with configured

FailedSupervisionCyclesTolerance1=0>, and incorrect result of Deadline or Logical supervision of Supervised Entity.

SupervisionCycle1 >, Get the Local Supervision status of

SupervisionCycle1 >, Get the Local Supervision status of

5

239 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Report incorrect Alive Supervision with configured < FailedSupervisionCyclesTolerance1 =1 >, and correct Deadline, Logical supervision of Supervised Entity.

After time corresponding to 100 x the longest <

Report correct Alive Supervision with configured < FailedSupervisionCyclesTolerance1 >1 >, and correct Deadline, Logical supervision of Supervised Entity.

- ECU is in Machine State Startup. -Operating system on ECU has booted. **Post-conditions** - TCP connection between PHM Tester and [ECU] is closed.

executed within <SupervisionCycle>.

Get the Local Supervision status of [PHMApp01], [PHMApp02], [PHMApp03] of Supervised Entity.

<ExpiredSupervisionCyclesTolerance1> <

After time corresponding to 100 x the longest <

**Reference to Test Environment**

**Main Test Execution**

**Step 2** [PHMAppCheck]

**Step 3** [PHMApp01]

**Step 4** [PHMAppCheck]

**Step 5** [PHMApp01]

**Step 6** [PHMAppCheck]

**Step 7** [PHMApp01]

**Configuration Parameters**

AUTOSAR AP R21-11

-Supervised Entity of LOCAL STATUS

-Supervised Entity of LOCAL STATUS

-State change to LOCAL STATUS

OK

EXPIRED

FAILED

-State change to LOCAL STATUS

-State change to LOCAL STATUS OK

FAILED

4

After time corresponding to 100 x the longest <

Report correct Alive Supervision with configured FailedSupervisionCyclesTolerance1 =1, and correct Deadline, Logical supervision of Supervised Entity.

After time corresponding to 100 x the longest <

**ID** STS\_PHM\_00005 **State** Draft

STC\_PHM\_00001 in [Test configurations of Health Monitoring](#page-232-2)

- SupervisionCycle1, SupervisionCycle2, SupervisionCycle3.

-ApplicationRecoveryAction is <Reset the Process>.

- Configuring (per application), for PHMApp01, PHMApp02, PHMApp03.

-FailedSupervisionCyclesTolerance1, FailedSupervisionCyclesTolerance2,

-ExpiredSupervisionCyclesTolerance1, ExpiredSupervisionCyclesTolerance2,

**Summary** - Health Monitoring Initial Supervision Mode (Initial Mode) (i.e. each Supervised Entity that is activated

5

240 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

-Machine State Driving, in which all System Test Applications [App01] shall start is defined.

in the initial mode). then to verify all possible state of Global Supervision status of Supervised Entity.

SupervisionCycle1 >, Get the Local Supervision status of

SupervisionCycle1 >, Get the Local Supervision status of

**Step 11** Health monitoring is switch to the mode and Change status LOCAL STATUS DEACTIVATED.

<span id="page-239-0"></span>**16.2.5 [STS\_PHM\_00005] Determination of Global Supervision Status from Su-**

**Test Objective** Verification, that the PHM management functional cluster can perform a global Supervision Status of

**Step 8** [PHMAppCheck]

**Step 9** [PHMApp01]

**Step 10** [PHMAppCheck]

**pervised Entity.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Configuration Parameters**

PHM App.

Platform Health Monitoring

FailedSupervisionCyclesTolerance3.

ExpiredSupervisionCyclesTolerance3.

-Health Monitoring Contribution to Machine.

- Software components on ECU are initialized.

**Test Steps Pass Criteria**

- ECU is in Machine State Startup. -Operating system on ECU has booted. **Post-conditions** -TCP connection between PHM Tester and [ECU] is closed.

[RS\_PHM\_00111]

**Pre-conditions** - PHM Tester is connected to ECU via TCP.

[PHMApp01].

[PHMApp01].

4

All applications are reporting their Local Supervision Status of a Supervised Entity result of Alive Supervision, result of Deadline Supervision, result of Logical Supervision is

Report incorrect result of Alive Supervision with configured

FailedSupervisionCyclesTolerance1=0>, and incorrect result of Deadline or Logical supervision of Supervised Entity.

SupervisionCycle1 >, Get the Local Supervision status of

SupervisionCycle1 >, Get the Local Supervision status of

SupervisionCycle1 >, Get the Local Supervision status of

SupervisionCycle1 >, Get the Local Supervision status of

[PHMApp01], [PHMApp02] applications are reporting their Local Supervision Status of a Supervised Entity result.

[PHMApp01] Report the Supervised Entity Instance is

5

241 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

LOCAL STATUS OK, no Failed instance.

Report incorrect Alive Supervision with configured < FailedSupervisionCyclesTolerance1 =1 >, and correct Deadline, Logical supervision of Supervised Entity.

After time corresponding to 100 x the longest <

Report correct Alive Supervision with configured < FailedSupervisionCyclesTolerance1 >1 >, and correct Deadline, Logical supervision of Supervised Entity.

After time corresponding to 100 x the longest <

Report correct Alive Supervision with configured FailedSupervisionCyclesTolerance1 =1, and correct Deadline, Logical supervision of Supervised Entity.

After time corresponding to 100 x the longest <

**Step 1** [PHMApp01], [PHMApp02], [PHMApp03]

and for time more than

[PHMApp01].

[PHMApp01].

[PHMApp01].

[PHMApp01].

**Step 2** [PHMAppCheck]

**Step 3** [PHMApp01]

**Step 4** [PHMAppCheck]

**Step 5** [PHMApp01]

**Step 6** [PHMAppCheck]

**Step 7** [PHMApp01]

**Step 8** [PHMAppCheck]

**Step 9** [PHMApp01]

**Step 10** [PHMAppCheck]

**Step 11** [PHMAppCheck]

**Step 12** [PHMAppCheck]

executed within <SupervisionCycle>.

Get the Local Supervision status of [PHMApp01], [PHMApp02], [PHMApp03] of Supervised Entity.

<ExpiredSupervisionCyclesTolerance1> <

After time corresponding to 100 x the longest <

AUTOSAR AP R21-11

-Supervised Entity of LOCAL STATUS

-Supervised Entity of LOCAL STATUS

-State change to LOCAL STATUS

-State change to LOCAL STATUS

State change to LOCAL STATUS OK

[PHMApp01] GLOBAL SUPERVISON

OK

EXPIRED

FAILED

FAILED

STATUS OK

-Supervision status of [PHMApp02],GLOBAL STATUS

-Supervision status of [PHMApp03],GLOBAL STATUS

-[PHMApp03],Supervision status of GLOBAL STATUS STOPPED.

FAILED.

EXPIRED

4

242 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

After time corresponding to 100 x the longest <

After time corresponding to 100 x the longest <

expired <ExpiredSupervisionCyclesTolerance3>is

After time corresponding to 100 x the longest <

configured to a value larger than zero.

is configured to zero.

SupervisionCycle2 >, Get the Local Supervision status of [PHMApp02], Supervised Entity Instance is LOCAL STATUS FAILED and no Supervised Entity Instance is in Local Supervision Status LOCAL STATUS EXPIRED.

SupervisionCycle3 >, Get the Local Supervision status of [PHMApp03], Instance is LOCAL STATUS EXPIRED and the

SupervisionCycle3 >, Get the Local Supervision status of [PHMApp03], Supervised Entity Instance is LOCAL STATUS EXPIRED and the ExpiredSupervisionCyclesTolerance3=0

**Step 13** [PHMAppCheck]

**Step 14** [PHMAppCheck]

**Step 15** [PHMAppCheck]

<span id="page-242-0"></span>**17 Test configuration and test steps for State**

**Figure 17.1: Illustration of test setup for State Management.**

The Jenkins Server, running the job with the State Management test (SM Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [SMApp02],

The communication between Exec Tester and the applications on the ECU may take

243 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Management**

<span id="page-242-1"></span>**17.1 Test System**

<span id="page-242-2"></span>**17.1.1 Test configurations**

**Configuration ID** STC\_SM\_00001

**ECU 2** Hardware, 192.168.100.2 **Jenkins** Jenkins Server, 192.168.100.10

**Description** Standard Jenkins server for State Management test

[SMApp03], [SMApp04], [SMApp05] and [SMApp06].

The Exec Tester is supposed to check the pass criteria.

<span id="page-242-3"></span>**17.1.1.1 STC\_SM\_00001**

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

*Off State1 State2*

*State3*

Modelled Process ModeDependentStartupConfig machineMode *StartUp*

Modelled Process ModeDependentStartupConfig functionGroup *StartUp*

Modelled Process1 ModeDependentStartupConfig machineMode *StartUp* Modelled Process2 ModeDependentStartupConfig functionGroup *State1*

Modelled Process ModeDependentStartupConfig functionGroup *State2*

Modelled Process ModeDependentStartupConfig functionGroup *State3*

**ID** STS\_SM\_00001 **State** Draft

**trol multiple sets of Applications.**

State Management

[RS\_SM\_00001]

<span id="page-243-1"></span>**17.2.1 [STS\_SM\_00001] Evaluate State Management shall coordinate and con-**

5

244 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that the State Management shall coordinate and control multiple sets of Applications.

**17.1.1.1.1 Machine Manifest**

**17.1.1.1.2 Application Manifest**

**Application Name SMApp02**

**Application Name SMApp03**

**Application Name SMApp04**

**Application Name SMApp05**

**Application Name SMApp06**

<span id="page-243-0"></span>**17.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Machine States**

**Function Groups**

**FG1**

4

- SMApp02 Modelled Process, SMApp03 Modelled Process and SMApp04 Modelled Process1 are

- SMApp04 Modelled Process2 is configured to be started in Function Group FG1 state *State1* - SMApp05 Modelled Process is configured to be started in Function Group FG1 state *State2* - SMApp06 Modelled Process is configured to be started in Function Group FG1 state *State3*

- SMApp02 Modelled Process is configured with Trigger Field *TriggerIn\_StateGroup1* - SMApp03 Modelled Process is configured with Trigger Field *TriggerIn\_StateGroup1* - SMApp04 Modelled Process1 is configured with Notifier Field *TriggerOut\_StateGroup1*

5

245 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Reference to Test Environment**

**Configuration Parameters**

[STC\\_SM\\_00001](#page-242-3)

- Service Interface - *TriggerIn\_StateGroup1*

- Service Interface - *TriggerOut\_StateGroup1* - Method - *SM\_StateChangeEvent\_Int1*

configured to be started in Machine State StartUp

- SMApp05 Application has LT Application ID *APPID5* - Context Id for SMApp05 Application is set to *CTX5*

- Method - *SM\_RequestState\_Int1*

- ECU ID for ECU2 is set to *ECU2*

4 **Summary** Internal states of a state machine *SM\_Int1* in State Management is associated to Function Group FG1

mentioned above to Execution Manager w.r.t Function Group FG1

Whenever State Management changes to above internal states it shall request the state changes as

State Management handling is project specific and following assumptions are made in the test for handling the states SM\_Int\_Off, SM\_Int\_State1, SM\_Int\_State2 and SM\_Int\_State3 states which is

Whenever a request is ongoing state Management shall queue the requests based on FIFO method The state machine *SM\_Int1* is currently in state *SM\_Int\_State1* and Function Group FG1 is in state

SMApp02 application Modelled Process requests for a state change to *SM\_Int\_State2* state via method call *SM\_RequestState\_Int1* using ara::com. The State Manager checks internally and decides to process

Before the Execution manager shall respond to the state change *State2*. SMApp03 application Modelled Process requests for a state change to *SM\_Int\_State3* state via *SM\_RequestState\_Int1* using ara::com.

Execution manager shall stop SMAPP04 application Modelled Process2 and then start the SMApp05 application Modelled Process and then returns void as a return for SetState API to indicate that the requested transition was successful. State Management changes its internal state to *SM\_Int\_State2* and shall trigger event *SM\_StateChangeEvent\_Int1* to notify SMApp04 Modelled Process1 application by

On receiving the new state, SMApp04 Modelled Process2 invokes an internal function SMApp04Func

State Manager shall then process the request from SMApp03 application Modelled Process and requests for a state change to *State3* to Execution Manager via API SetState(FunctionGroupState &state) Execution manager shall stop SMAPP05 application Modelled Process and then start the SMApp06 application Modelled Process and then returns void as a return for SetState API to indicate that the requested transition was successful. State Management changes its internal state to *SM\_Int\_State3* and shall trigger event *SM\_StateChangeEvent\_Int1* to notify SMApp04 Modelled Process1 application by

this request and requests for a state change to *State2* to Execution Manager via API

invoking ara::com api send(&state) to inform about the new state *State2*.

invoking ara::com api send(&state) to inform about the new state *State3*.

within which the DLT log message with MSG1 with new state *State2* is reported.

The State Manager shall queue the request from SMApp03 application Modelled Process.

SM\_Int\_Off : Off (FG1 state) SM\_Int\_State1 : State1 (FG1 state) SM\_Int\_State2 : State2 (FG1 state) SM\_Int\_State3 : State3 (FG1 state)

associated to Function Group FG1

SetState(FunctionGroupState state)

**Pre-conditions** - SM Tester is connected to ECU2 via TCP.

**Postconditions**

**Main Test Execution**

**Step 1** [SM Tester]

**Step 2** [SMApp02]

**Step 3** [SMApp03]

- Software components on ECU2 are initialized.

- ECU2 is in Function Group FG1 State *State1*. - Operating system on ECU2 has booted.

TCP connection between Exec Tester and ECU2 is closed.

Query execution status of [SMAPP04] Modelled Process2.

Manager via method call *SM\_RequestState\_Int1*

Manager via method call *SM\_RequestState\_Int1*

Request change of Internal State to *SM\_Int\_State2* from State

Request change of Internal State to *SM\_Int\_State3* from State

5

246 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

- ECU2 is in Machine State *Startup*.

*State1*

AUTOSAR AP R21-11

[SMAPP04] Modelled Process2

is executed

is not executed.

*State2* is received

the internal function

Modelled Process2

is not executed.

*State3* is received.

the internal function

Modelled Process2

executed .

executed.

4

Request for change of Function Group FG1 State to *State2* from

Query execution status of [SMAPP04] Modelled Process2.

Query execution status of [SMAPP05] Modelled Process.

Request for change of Function Group FG1 State to *State3* from

Query execution status of [SMAPP05] Modelled Process.

Query execution status of [SMAPP06] Modelled Process.

247 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Observe the log for [SMAPP04] Modelled Process2.

Observe the log for [SMAPP04] Modelled Process2.

Execution Manager by invoking SetState API.

Execution Manager by invoking SetState API.

**Step 4** [SM Tester]

**Step 5** [SM Tester]

**Step 6** [SM Tester]

**Step 7** [SM Tester]

**Step 8** [SM Tester]

**Step 9** [SM Tester]

**Step 10** [SM Tester]

**Step 11** [SM Tester]

AUTOSAR AP R21-11

[SMAPP04] Modelled Process2

[SMAPP05] Modelled Process is

Message with MSG1 new state

Message with context ID *CTX42* and application ID *APPID4* is received which is logged within

*SMApp04Func* of [SMAPP04]

[SMAPP04] Modelled Process2

[SMAPP06] Modelled Process is

Message with MSG2 new state

Message with context ID *CTX42* and application ID *APPID4* is received which is logged within

*SMApp04Func* of [SMAPP04]

<span id="page-247-0"></span>**18 References**

[1] Glossary AUTOSAR\_TR\_Glossary

248 of 248 Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests