• Changed format for Actors (App,

• Changed Document Status from

• Changed format for RS traceability

• Added new section and test cases

• Added RS traceability for test cases • Added ISO 9646 framework and

• Added more test cases for CM,

REST, EMO, and UCM

• Test case for Update and

• Test case for E2E is added

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Test case for RESTful communication is added • Test case for Security is added

mapping on system test architecture

Configuration Management is added

for Time Synchronization • Added more test cases for CM,

• Added new sections and test cases for Security Management, Network Management and Cryptography • Added more test cases for CM,

Events, Services etc.)

EMO, TS, and E2E

Final to published

EMO, and DIAG

items

**Document Title** System Tests of Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-31 18-03

1 of 144

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 890

Platform

**Document Change History**

• Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

2010-10-27 17-10

2 of 144

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 144

writing from the publisher.

[1 Acronyms and abbreviations](#page-8-0) 9

[2 Scope of Document](#page-9-0) 10

[3 Limitations](#page-11-0) 12

[4 Test configuration and test steps for Communication Management](#page-12-0) 13

[4.1 Test System](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1 Test configurations Communication Management](#page-12-2) . . . . . . 13 [4.1.2 Test configurations REST](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [4.2 Test cases](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.1 \[STS\\_CM\\_00001\] Local and remote service discovery.](#page-14-1) . . . 15 [4.2.2 \[STS\\_CM\\_00002\] Communication for Methods.](#page-15-0) . . . . . . . 16

[4.2.3 \[STS\\_CM\\_00003\] Communication for Events based on](#page-17-0)

[4.2.4 \[STS\\_CM\\_00004\] Communication for Events based on](#page-19-0)

[4.3.2 \[STS\\_REST\\_00002\] Client in vehicle and server in backend/](#page-30-0)

[4.3.3 \[STS\\_REST\\_00003\] Portability of RESTful adaptive applica-](#page-34-0)

[5 Test configuration and test steps for Execution Management](#page-39-0) 40

[5.1 Test System](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [5.1.1 Test configurations](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . 40 [5.1.1.1 STC\\_EMO\\_00001](#page-39-3) . . . . . . . . . . . . . . . . . . . 40 [5.1.1.2 STC\\_EMO\\_00002](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [5.1.1.3 STC\\_EMO\\_00003](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [5.1.1.4 STC\\_EMO\\_00004](#page-43-0) . . . . . . . . . . . . . . . . . . . 44

[5.2 Test cases](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [5.2.1 \[STS\\_EMO\\_00001\] Startup of applications with change of](#page-45-1)

[5.2.2 \[STS\\_EMO\\_00002\] Shutdown of applications with change of](#page-46-0)

[5.2.3 \[STS\\_EMO\\_00003\] Ordered Startup and Shutdown of Exe-](#page-47-0)

— AUTOSAR CONFIDENTIAL —

[4.3.4 \[STS\\_REST\\_00004\] Data Representation](#page-34-1) . . . . . . . . . . . 35 [4.3.5 \[STS\\_REST\\_00005\] Event communication with Web-sockets](#page-37-0) 38

[4.2.5 \[STS\\_CM\\_00005\] Communication for Fields.](#page-22-0) . . . . . . . . . 23 [4.2.6 \[STS\\_CM\\_00006\] Communication for Field Notification.](#page-23-0) . . . 24 [4.3 Test cases REST](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.3.1 \[STS\\_REST\\_00001\] Client in backend/ cloud and server in](#page-25-1)

[polling-based style.](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18

[event-based style.](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20

[vehicle communicates according to REST](#page-25-1) . . . . . . . . . . . 26

[cloud communicates according to REST](#page-30-0) . . . . . . . . . . . 31

[tions](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[machine state.](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[machine state to Shutdown](#page-46-0) . . . . . . . . . . . . . . . . . . . 47

[cutables based on the dependency with other processes](#page-47-0) . . 48

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[2.1 Overview on test architecture](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

4 of 144

[5.2.4 \[STS\\_EMO\\_00004\] Startup of applications with change of](#page-49-0)

[5.2.5 \[STS\\_EMO\\_00005\] Execution Management shall prevent](#page-50-0)

[5.2.6 \[STS\\_EMO\\_00006\] Execution Management shall create one](#page-52-0)

[5.2.7 \[STS\\_EMO\\_00007\] Execution Management shall support](#page-54-0)

[5.2.8 \[STS\\_EMO\\_00008\] Execution Management shall support](#page-56-0)

[5.2.9 \[STS\\_EMO\\_00009\] Execution Management shall support](#page-57-0)

[5.2.10 \[STS\\_EMO\\_00010\] Execution Management shall support](#page-59-0)

[5.2.11 \[STS\\_EMO\\_00011\] Execution Management shall support re-](#page-60-0)

[5.2.12 \[STS\\_EMO\\_00012\] Only Execution Management shall start](#page-62-0)

[6.1 Test System](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.1.1 Test configurations](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.2 Test cases](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [6.2.1 \[STS\\_DIAG\\_00001\] Utilization of Diagnostic service Read](#page-65-1)

[6.2.2 \[STS\\_DIAG\\_00002\] Utilization of Diagnostic service Routine](#page-66-0)

[6.2.3 \[STS\\_DIAG\\_00003\] Utilization of Diagnostic service Tester](#page-67-0)

[6.2.4 \[STS\\_DIAG\\_00004\] Utilization of Diagnostic service Write](#page-69-0)

[6.2.5 \[STS\\_DIAG\\_00005\] Utilization of Diagnostic service In-](#page-71-0)

— AUTOSAR CONFIDENTIAL —

5 of 144

[6 Test configuration and test steps for Diagnostics](#page-64-0) 65

[Function Group state](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50

[Processes from directly starting other Processes](#page-50-0) . . . . . . 51

[configured in the Execution Manifest](#page-52-0) . . . . . . . . . . . . . 53

[rameters from different Processes](#page-54-0) . . . . . . . . . . . . . . . 55

[self initiated graceful shutdown of Processes](#page-56-0) . . . . . . . . . 57

[set of cores](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[group of Processes](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60

[havior](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[Processes](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[POSIX process for each Executable instance and shall](#page-52-0) [launch the process with the scheduling policy and priority](#page-52-0)

[multiple instantiation of Executable with different startup pa-](#page-54-0)

[binding of processes and its associated threads to specified](#page-57-0)

[the configuration of OS resource budgets for Process and](#page-59-0)

[covery actions in case an Process deviates from normal be-](#page-60-0)

[DataByIdentifier \(0x22\) by external Tester via UDS messages](#page-65-1)

[Control \(0x31\) by external Tester via UDS messages over Do](#page-66-0)

[Present \(0x3E\) by External Tester via UDS messages over](#page-67-0)

[DataByIdentifier \(0x2E\) by External Tester via UDS mes-](#page-69-0)

[putOutputControlByIdentifier \(0x2F\) by External Tester via](#page-71-0)

[over DoIP.](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[IP.](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67

[DoIP.](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[sages over DoIP.](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . 70

[UDS messages over DoIP.](#page-71-0) . . . . . . . . . . . . . . . . . . . 72

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[6.2.6 \[STS\\_DIAG\\_00006\] Utilization of Diagnostic service](#page-72-0)

[6.2.7 \[STS\\_DIAG\\_00007\] Utilization of Diagnostic service Secu-](#page-74-0)

[7 Test configuration and test steps for Logging and Tracing](#page-76-0) 77

[7.1 Test System](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.1.1 Test configurations](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.2 Test cases](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.2.1 \[STS\\_LT\\_00001\] Receiving of log messages from LT module](#page-77-1)

[7.2.2 \[STS\\_LT\\_00002\] Receiving of log messages from LT mod-](#page-78-0)

[8.1 Test System](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.1.1 Test configurations](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.2 Test cases](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.2.1 \[STS\\_PER\\_00001\] Storing an integer in a key-value database.](#page-81-1) 82 [8.2.2 \[STS\\_PER\\_00002\] Storing a float in a key-value database.](#page-81-2) . 82 [8.2.3 \[STS\\_PER\\_00003\] Storing a string in a key-value database.](#page-82-0) 83 [8.2.4 \[STS\\_PER\\_00004\] Storing a string in a file.](#page-83-0) . . . . . . . . . . 84

[8.2.5 \[STS\\_PER\\_00005\] Storing an integer in a key-value](#page-83-1)

[8.2.6 \[STS\\_PER\\_00006\] Storing a string in a file and retrieving it](#page-84-0)

[8.2.7 \[STS\\_PER\\_00007\] Exceeding the maximum allowed limit for](#page-85-0)

[9.1 Test System](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.1 Test configurations](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.2 Test cases](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [9.2.1 \[STS\\_IAM\\_00001\] Rejecting local service usage by an unau-](#page-87-1)

[9.2.2 \[STS\\_IAM\\_00002\] Rejecting events sent by an unauthorized](#page-88-0)

[9.2.3 \[STS\\_IAM\\_00003\] Rejecting events if no application is au-](#page-89-0)

[10.1 Test System](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.1.1 Test configurations](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2 Test cases](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93

[10 Test configuration and test steps for Update and Configuration Management](#page-91-0) 92

— AUTOSAR CONFIDENTIAL —

6 of 144

[9 Test configuration and test steps for Identity and Access Management](#page-86-0) 87

[8 Test configuration and test steps for Persistency](#page-80-0) 81

[ClearDTC \(0x14\) by External Tester via UDS messages over](#page-72-0)

[rityAccess \(0x27\) by External Tester via UDS messages over](#page-74-0)

[by external Tester and remote control of application's default](#page-77-1)

[log level.](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[ules of several ECUs.](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79

[database and retrieving it after reboot.](#page-83-1) . . . . . . . . . . . . . 84

[after reboot.](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 85

[storage](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86

[thorized application](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . 88

[application](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89

[thorized to receive them](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[DoIP.](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73

[DoIP.](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[10.2.1 \[STS\\_UCM\\_00001\] Check, if an update of a SW package is](#page-92-1)

[10.2.4 \[STS\\_UCM\\_00004\] Uninstalling a SW package, on user re-](#page-95-0)

[10.2.5 \[STS\\_UCM\\_00005\] Rollback to previous version, after cor-](#page-96-0)

[10.2.6 \[STS\\_UCM\\_00006\] Read update history on an adaptive plat-](#page-97-0)

[10.2.7 \[STS\\_UCM\\_00007\]Data Transfer from Multiple](#page-98-0)

[10.2.8 \[STS\\_UCM\\_00008\]Install/Update/Removal of SW Package](#page-99-0)

[10.2.9 \[STS\\_UCM\\_00009\]Cancel Install/Update operation of SW](#page-101-0)

[10.2.10 \[STS\\_UCM\\_00010\] Update underlying Operating System,](#page-102-0)

[10.2.11 \[STS\\_UCM\\_00011\] Update Adaptive Platform's Functional](#page-103-0)

[10.2.12 \[STS\\_UCM\\_00012\] Validate SW manifest and report invalid](#page-105-0)

[11 Test configuration and test steps for E2E Protection](#page-108-0) 109

[12 Test configuration and test steps for Time Synchronization](#page-115-0) 116

[12.1 Test System](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [12.1.1 Test configurations](#page-115-2) . . . . . . . . . . . . . . . . . . . . . . . . 116 [12.2 Test cases](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [12.2.1 \[STS\\_TS\\_00001\] Check APIs of Offset Slave TimeBase \(TB\)](#page-116-1) 117

[12.2.2 \[STS\\_TS\\_00002\] TimeSynchronization of applications be-](#page-117-0)

[12.2.3 \[STS\\_TS\\_00003\] Check APIs of Offset Master TimeBase](#page-120-0)

[12.2.4 \[STS\\_TS\\_00004\] Check APIs of Offset Master TB which im-](#page-121-0)

[12.2.5 \[STS\\_TS\\_00005\] Check APIs of Offset Master TB which im-](#page-123-0)

[13.1 Test System](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128

[13 Test configuration and test steps for Security Management](#page-127-0) 128

— AUTOSAR CONFIDENTIAL —

7 of 144

[11.1 Test System](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [11.1.1 Test configurations E2E Protection](#page-108-2) . . . . . . . . . . . . . . . 109 [11.2 Test cases](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [11.2.1 \[STS\\_E2E\\_00001\] E2E Protection from AP to AP](#page-109-1) . . . . . . 110 [11.2.2 \[STS\\_E2E\\_00002\] Corrupting App Affecting Communication](#page-111-0) 112

[10.2.13 \[STS\\_UCM\\_00013\] Install/Update authenticated SW package.](#page-106-0) 107

[10.2.2 \[STS\\_UCM\\_00002\] Update a SW package, on user request.](#page-93-0) 94 [10.2.3 \[STS\\_UCM\\_00003\] Installing a SW package on user approval.](#page-94-0) 95

[available.](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93

[quest.](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[rupted SW package installation.](#page-96-0) . . . . . . . . . . . . . . . . 97

[form, on demand.](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . 98

[clients,Simultaneously.](#page-98-0) . . . . . . . . . . . . . . . . . . . . . 99

[from multiple clients,sequentially.](#page-99-0) . . . . . . . . . . . . . . . . 100

[Package .](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102

[on user request.](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . 103

[Clusters, on user request.](#page-103-0) . . . . . . . . . . . . . . . . . . . . 104

[SW manifest if found inconsistent.](#page-105-0) . . . . . . . . . . . . . . . 106

[tween ECUs.](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 118

[\(TB\) which do not impact other TB.](#page-120-0) . . . . . . . . . . . . . . 121

[pact Sync Master TB.](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . 122

[pact Offset Slave TB on the other ECU.](#page-123-0) . . . . . . . . . . . . 124

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[13.1.1 Test configurations](#page-127-2) . . . . . . . . . . . . . . . . . . . . . . . . 128 [13.2 Test cases for Secure Communication](#page-128-0) . . . . . . . . . . . . . . . . . . 129 [13.2.1 \[STS\\_SEC\\_00001\] Message authentication](#page-128-1) . . . . . . . . . . 129 [13.2.2 \[STS\\_SEC\\_00002\] Message confidentiality and integrity](#page-129-0) . . 130

[14 Test configuration and test steps for Network Management](#page-131-0) 132

[14.1 Test System](#page-131-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [14.1.1 Test configurations NM](#page-131-2) . . . . . . . . . . . . . . . . . . . . . 132 [14.2 Test cases Network Management](#page-132-0) . . . . . . . . . . . . . . . . . . . . . 133 [14.2.1 \[STS\\_NM\\_00001\] Basic Network Management functionality](#page-132-1)

[14.2.2 \[STS\\_NM\\_00002\] Basic Network Management functionality](#page-133-0)

[15.1 Test System](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [15.1.1 Test configurations](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . . 137 [15.2 Test cases](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [15.2.1 \[STS\\_CRYPTO\\_00001\] Encrypting and decrypting data us-](#page-137-1)

[15.2.2 \[STS\\_CRYPTO\\_00002\] Encrypting and decrypting data us-](#page-138-0)

[15.2.3 \[STS\\_CRYPTO\\_00003\] Generation and verification of mes-](#page-139-0)

[15.2.4 \[STS\\_CRYPTO\\_00004\] Generation and verification of digital](#page-140-0)

[16 References](#page-143-0) 144

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

8 of 144

[15.2.5 \[STS\\_CRYPTO\\_00005\] Generation of hash value.](#page-142-0) . . . . . . 143

[15 Test configuration and test steps for Cryptography](#page-136-0) 137

[of ECUs in same NM Cluster.](#page-132-1) . . . . . . . . . . . . . . . . . . 133

[of ECUs not in same partial network Cluster.](#page-133-0) . . . . . . . . . 134

[ing an algorithm for symmetric encryption/decryption primitives1](#page-137-1)38

[tives.](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139

[sage authentication code.](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140

[signature.](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141

[ing an algorithm for asymmetric encryption/decryption primi-](#page-138-0)

<span id="page-8-0"></span>**1 Acronyms and abbreviations**

**Description:**

**Abbreviation / Acronym:**

9 of 144

Rx Reception

Tx Transmission ST System Test SM State Manager

RS Requirement Specification NRC Negative Response Code

TCP Test Coordination Procedures PCO Point of Control and Observation

IUT Implementation Under Test

UTA UCM Test Application

SUT System Under Test UT Upper Tester

LT Lower Tester

The glossary below includes terms, acronyms and abbreviations relevant to

System Test Specification that are not included in the AUTOSAR Glossary [1].

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-9-0"></span>**2 Scope of Document**

<span id="page-9-1"></span>**2.1 Overview on test architecture**

sending message) to IUT.

ment.

10 of 144

The system test cases are used to validate RS items in order to confirm whether requirements of functional cluster are satisfied by the AUTOSAR Adaptive Platform Demonstrator. Each test case is applicable with the coupled specification release.

In this R19-11 release, Requirement Specifications of CM (someip, REST), EMO, DIA, LT, PER, IAM, UCM, E2E, TS, SEC, NM and CRYPTO are in the scope of this docu-

In this section, System Test architecture is described according to ISO 9646 test architecture manner. In System Test, FC tester is called as LT (Lower Tester) which stimulate and observe IUT (Implementation Under Test) behavior. AP instances is called as IUT (Implementation Under Test) which is the test target. Applications is called as UT (Upper Tester) which is stimulated by LT and take an action to request test step (e.g.

**Figure 2.1: System Test architecture**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

The following picture describing that mapping to System Test implementation. In ST demonstrator, TCP is realized by stimulating application via Diagnostics routine service. PCO is realized by requesting action via ARA::API, and receive/ transmit Ethernet message so that IUT could react. Application send message after certain step is

**Figure 2.2: Map to System Test implementation**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

11 of 144

passed so that test system could observe what happens on System under test.

<span id="page-11-0"></span>**3 Limitations**

tions

12 of 144

There are several limitations in this document.

and implement use case scenarios

test cases may not cover whole TB types.

used across different test cases

• DIAG traceability is obsolete as SRS is changed to RS

• Test cases may not cover whole RS as specified against test cases

• Test Setup and configurations are for reference purpose only and may cover

• Test cases may not be fully covered by corresponding system test implementa-

• System test cases are just examples, since there could be many ways to define

• LT does not have any RS traceability. Traceability will be added in next release

• Time Base (TB) of Time Synchronization has five TB types. (Synchronized Master TB, Offset Master TB, Synchronized Slave TB, Offset Slave TB, Pure Local TB.) RS\_TimeSynchronization describes multiple TB types as scope, but system

• In Cryptography test cases STS\_CRYPTO\_00002 and STS\_CRYPTO\_00004, public and private keys are used only by the test application to simplify the test

• Even if the behaviour is different, same application and/or service numbers are

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• In the E2E test case, the common parts of the E2E profiles are checked

case (i.e. not corresponding to practical use of asymmetric keys)

broader scope than represented by test cases in corresponding sections

<span id="page-12-0"></span>**4 Test configuration and test steps for**

<span id="page-12-2"></span>**4.1.1 Test configurations Communication Management**

**Description** Standard Jenkins server for Communication Management test

The Jenkins Server, running the job with the Communication Management test ([CM Tester]) is connected via Ethernet to [ECU1] hosting the System Test Application [CMApp01] (as well as [CMApp04] on the alternative configuration) and [ECU2] hosting the System Test Applications [CMApp02], [CMApp03], [CMApp04] and [CMApp05].

The communication between [CM Tester] and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Description** Scenario 2 Variant 2 - Reference Deployment **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

The [CM Tester] is supposed to collect the results.

**Jenkins** Jenkins Server, 192.168.100.10

**Jenkins** Jenkins Server, 192.168.100.10

**Communication Management**

<span id="page-12-1"></span>**4.1 Test System**

**Configuration ID** STC\_CM\_00001

**Configuration ID** STC\_CM\_00002

13 of 144

**Figure 4.1: Illustration of test setup for Communication Management**

The Jenkins Server, running the job with the RESTful Communication test [REST Tester] is connected via Ethernet to ECU and backend/ cloud hosting the System Test

The communication between [REST Tester] and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

[RESTApp01] behaves as Client and [RESTApp02] behaves as Server.

**Description** Client in backend/ cloud and server in vehicle communicates as per REST

**Description** Client in vehicle and server in backend/ cloud communicates as per REST

<span id="page-13-0"></span>**4.1.2 Test configurations REST**

**Configuration ID** STC\_REST\_00001

**Backend/ cloud** Server, 192.168.100.10

**Configuration ID** STC\_REST\_00002

**Backend/ cloud** Client, 192.168.100.10

Applications.

14 of 144

**ECU** Intel MinnowBoard Turbot, 192.168.100.5

**ECU** Intel MinnowBoard Turbot, 192.168.100.5

The [REST Tester] is supposed to collect the results.

<span id="page-14-0"></span>**4.2 Test cases**

**Affected**

**Trace to RS Criteria**

**Functional Cluster**

**Reference to Test Environment**

**Configuration Parameters**

<span id="page-14-1"></span>**4.2.1 [STS\_CM\_00001] Local and remote service discovery.**

**ID** STS\_CM\_00001 **State** Draft

Communication Management

STC\_CM\_00001

Events and Fields.

[CMService03].

Driving.

necessary. **Pre-conditions** - [CM Tester] is connected to both ECUs.

State.

[ECU2].

**Main Test Execution**

15 of 144

**Step 1** [CM Tester]

**Step 2** [CMApp02]

**Step 3** [CMApp02]

**Post-conditions** CM Tester is disconnected to both ECUs.

Offer service [CMService01].

Offer service [CMService02].

[ECU2] is changed to Driving.

[CMApp02] and [CMApp03].

works, establishing the correct communication paths.

**Test Objective** To verify that the applications are able to offer, request and stop services and that service discovery

- [CMService01]: Offered by [CMApp02], requested by [CMApp01]. - [CMService02]: Offered by [CMApp02], requested by [CMApp03]. - [CMService03]: Offered by [CMApp01], requested by [CMApp02].

**Summary** First, the [CMApp02] and [CMApp03] applications on [ECU2] are started when Machine State for

- [CMService04]: Not available, requested by [CMApp03].

[CMApp03] requests the service [CMService02].

[CMApp03] requests the service [CMService04].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request change of Machine State to Driving for

5

— AUTOSAR CONFIDENTIAL —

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

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

Request service [CMService02].

Offer service [CMService02].

Request service [CMService03].

Offer service [CMService03].

Request service [CMService03].

Request service [CMService01].

Request service [CMService04].

Request service [CMService03]

<span id="page-15-0"></span>**4.2.2 [STS\_CM\_00002] Communication for Methods.**

Communication Management

STC\_CM\_00002

**Test Objective** To verify that the applications are able to offer, request and receive services and that communication

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00211], [RS\_CM\_00212], [RS\_CM\_00213],

- The existing communication services comprise the following (service names are arbitrary):

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

work in a one-to-n communication topology for Methods.

[RS\_CM\_00214], [RS\_CM\_00215], [RS\_CM\_00225]

- [CMService05]: Offered by [CMApp04], requested by [CMApp05]. - [CMService06]: Offered by [CMApp02], requested by [CMApp04]. - [CMService07]: Offered by [CMApp03], requested by [CMApp04].

5

— AUTOSAR CONFIDENTIAL —

**ID** STS\_CM\_00002 **State** Draft

Stop offering service [CMService03].

Request change of Machine State to Driving for

[CMService02].

[ECU1].

Trigger Application [CMApp02] to Stop Offering service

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

**Configuration Parameters**

16 of 144

Service discovery callback with a handle for service [CMService05] is received by [CMApp05] [ECU2].

Service discovery callback with a handle for service [CMService05] is received by [CMApp05] [ECU1].

Service discovery callback with a handle for service [CMService06] is received by [CMApp04] [ECU1].

Data is received from [CMApp04] over

Data is received from [CMApp04] over

[CMApp05] [ECU2]

[CMApp05] [ECU1]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

service [CMService05].

service [CMService05].

4

- [CMService05] service receives requested services synchronously.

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

Receive vehicle data over service [CMService05] from

5

— AUTOSAR CONFIDENTIAL —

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

**Step 7** [CMApp05] [ECU1]

17 of 144

[CMApp04].

[CMApp04].

4

- [CMService06] service receives requested services asynchronously. One by querying applications

requested by one [CMApp05] instance on [ECU2] and another [CMApp05] instance on [ECU1]. The [CMApp02] application on [ECU2] offers the service [CMService06]. This service is requested by

The [CMApp05] on [ECU2] receives data over service [CMService05] from [CMApp04] as

The [CMApp05] on [ECU1] receives data over service [CMService05] from [CMApp04] as

The [CMApp04] receives data as asynchronous service call by querying application [CMApp02] over

The [CMApp03] application on [ECU2] offers service [CMService07]. This service is requested by

- [CMApp04], [CMApp05] on [ECU1] and [CMApp02], [CMApp03], [CMApp05] on [ECU2] are shut

Then [CMApp04] receives data over service [CMService06] from [CMApp02] as asynchronous

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

Data is received over service [CMService06] by querying application

Service discovery callback with a handle for service [CMService06] is received by [CMApp04] [ECU1].

Service discovery callback with a handle for service [CMService07] may or may not be received by [CMApp04]

is notified that the result is available and can be received from application

[CMApp04] over service [CMService06].

[CMApp04]

[CMApp02]

[ECU1].

[CMApp04]

4

<span id="page-17-0"></span>**4.2.3 [STS\_CM\_00003] Communication for Events based on polling-based**

**Test Objective** To verify that the applications are able to offer, subscribe, receive and stop subscribing services and

to receive events and access them in polling-based style.

[RS\_CM\_00201], [RS\_CM\_00202], [RS\_CM\_00206]

- Service [CMService08] is an attribute of Events.

- [CMService08]: Offered by [CMApp04], requested by [CMApp05].

**ID** STS\_CM\_00003 **State** Draft

Communication Management

STC\_CM\_00002

that communication work in a one-to-n communication topology for Events. The applications are able

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00104], [RS\_CM\_00105], [RS\_CM\_00106],

- The existing communication services comprise the following (service names are arbitrary):

[CM Tester] trigger application [CMApp04] [ECU2] to start offering service [CMService08] and then

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Reception of services from Server to Proxy is possible using pooling-based style.

**Summary** First [CM Tester] request applications on [ECU1] and [ECU2] to change Machine State to Driving. [CM Tester] Request extended diagnostic session on [ECU1] and [ECU2]

> application [CMApp04][ECU2]or[ECU1] start offering service [CMService08]. Service [CMService08] is subscribed by application [CMApp05] instance on [ECU1]. The application [CMApp05] [ECU1] Queue received events, <n> being the queue length. Service [CMService08] is subscribed by application [CMApp05] instance on [ECU2]. The application [CMApp05] [ECU2] Queue received events, <n> being the queue length.

> > 5

— AUTOSAR CONFIDENTIAL —

Receive vehicle data over service [CMService06].

Request service [CMService07] by fire & forget methods.

Receive vehicle data over service [CMService06].

Request service [CMService06].

Offer service [CMService07].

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

18 of 144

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

**Step 8** [CMApp05][ECU2]

19 of 144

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

Monitor state of subscription over service [CMService08].

5

— AUTOSAR CONFIDENTIAL —

4 The application [CMApp05] [ECU1] monitors state of subscription, which is offered by [CMApp04] of

The application [CMApp05] [ECU2] monitors state of subscription, which is offered by [CMApp04] of

The application [CMApp05] [ECU2] poll for receiving events from application [CMApp04] over service

The application [CMApp05] [ECU1] poll for receiving events from application [CMApp04] over service

[CM Tester] will trigger application [CMApp04] [ECU1] to start sending service [CMService08]. The application [CMApp04] [ECU2] will send service event over service [CMService08].

[CM Tester] trigger application [CMApp05] [ECU2] and application [CMApp05] [ECU1] to stop

The application [CMApp05] [ECU2] Monitor state of subscription from service [CMService08] of

The application [CMApp05] [ECU1] Monitor state of subscription from service [CMService08] of

- [CMApp04], [CMApp05] on [ECU2] and [CMApp05] on [ECU1] are shut down according to Machine

[CMApp05] [ECU1]

[CMApp05] [ECU2]

[CMApp04].

[CMApp04].

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

gets the current status of subscription and notification if it changes from service [CMService08] of application

gets the current status of subscription and notification if it changes from service [CMService08] of application

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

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

4

Trigger Application [CMApp04][ECU2] to Start sending

Poll for receiving events from application [CMApp04] over

Poll for receiving events from application [CMApp04] over

Trigger Application [CMApp05][ECU2] to Stop subscription

Trigger Application [CMApp05][ECU1] to Stop subscription

Monitor state of subscription from service [CMService08]

Monitor state of subscription from service [CMService08]

**ID** STS\_CM\_00004 **State** Draft

[RS\_CM\_00201], [RS\_CM\_00203], [RS\_CM\_00206]

Communication Management

STC\_CM\_00002

<span id="page-19-0"></span>**4.2.4 [STS\_CM\_00004] Communication for Events based on event-based style.**

applications are able to receive events and access them in event-based style.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

services and that communication work in a one-to-n communication topology for Events. The

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00104], [RS\_CM\_00105], [RS\_CM\_00106],

**Test Objective** To verify that the applications are able to offer, subscribe, monitor, receive and stop subscribing

send only 10 service event [CMService08]

service [CMService08].

service [CMService08].

service [CMService08].

of service [CMService08]

of service [CMService08]

of application [CMApp04].

of application [CMApp04].

**Step 9** [CM Tester]

**Step 10** [CMApp04] [ECU2]

**Step 11** [CMApp05] [ECU2]

**Step 12** [CMApp05] [ECU1]

**Step 13** [CM Tester]

**Step 14** [CM Tester]

**Step 15** [CMApp05] [ECU2]

**Step 16** [CMApp05] [ECU1]

**Affected Functional Cluster**

**Trace to RS Criteria**

20 of 144

**Reference to Test Environment**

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

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CMApp04]

[CMApp04]

[CMApp04].

[CMApp04].

State.

**Main Test Execution**

21 of 144

**Step 1** [CM Tester]

**Step 2** [CM Tester]

**Step 3** [CMApp05] [ECU1]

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

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

Queue received events, <n> being the queue length.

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

— AUTOSAR CONFIDENTIAL —

service [CMService05].

[CMService05].

of service [CMService05]

of service [CMService05]

of application [CMApp04].

of application [CMApp04].

send service event [CMService05].

Subscribe to service [CMService05].

**Step 4** [CMApp05] [ECU1]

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

22 of 144

**Step 9** [CM Tester]

<span id="page-22-0"></span>**4.2.5 [STS\_CM\_00005] Communication for Fields.**

communication work for Fields.

Communication Management

[RS\_CM\_00221]

STC\_CM\_00001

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

**Step 5** [CMApp05]

23 of 144

**Configuration Parameters**

**ID** STS\_CM\_00005 **State** Draft

**Test Objective** To verify that the applications are able to query (get) and modify (set) field value and that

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

— AUTOSAR CONFIDENTIAL —

Request change of Machine State to Driving.

service [CMService05] [CMApp04].

service [CMService05] [CMApp04].

Returns the current field value of service [CMService05][CMApp04] to [CM Tester].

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

[CM Tester]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

Request [CMApp05] to set the current field value of

Request [CMApp04] to set the field value of service

Provides a method to set the current field value of service

Request [CMApp05] to get the set field value of service

Request [CMApp04] to get the current field value of

<span id="page-23-0"></span>**4.2.6 [STS\_CM\_00006] Communication for Field Notification.**

[RS\_CM\_00221], [RS\_CM\_00226], [RS\_CM\_00227]

- [CMService05]: Offered by [CMApp04], requested by [CMApp05].

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_CM\_00006 **State** Draft

Communication Management

STC\_CM\_00001

**Test Objective** To verify that the applications are able to receive notifications and that communication work for Fields.

[RS\_CM\_00216], [RS\_CM\_00217], [RS\_CM\_00218], [RS\_CM\_00219], [RS\_CM\_00220],

- The existing communication services comprise the following (service names are arbitrary):

Provides a method to get the current field value of service

service [CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05][CMApp04].

[CMService05] [CMApp04].

service [CMService05] [CMApp04].

Returns the set field value of service [CMService05][CMApp04] to [CM Tester].

sends normal response to [CMApp05].

returns a normal return code to CM tester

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

24 of 144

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

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

— AUTOSAR CONFIDENTIAL —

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

25 of 144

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

<span id="page-25-1"></span>**4.3.1 [STS\_REST\_00001] Client in backend/ cloud and server in vehicle com-**

• First client is set up and request is created with URI and Methods

[Resource2]. Each resource has elements like - [Resource1/Element1],

[Resource2] using POST and later [Element3] is deleted using DELETE. • Response from server is processed and then client unsubscribe from the event.

• Server provide a RESTful service [RESTService01] which has resources [Resource1] and

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[Resource2/Element2]. Element1 have possible states <State1> and <State2> while Element2 have <State3> and <State4>. A new element [Element3] is created in resource

• Request is sent and response is received from server.

5

— AUTOSAR CONFIDENTIAL —

**Test Objective** To verify that server in vehicle responds client-defined request according to REST.

**ID** STS\_REST\_00001 **State** Draft

**Trace to RS Criteria** [RS\_CM\_00300], [RS\_CM\_00304], [RS\_CM\_00309], [RS\_CM\_00312]

Requests [CMApp04] to set value <x> to [FIELD1] of

Sends normal return code of setting [FIELD1] to

Sends event notification of changing [FIELD1] value.

Sends received event notification to [CM Tester].

After time <tx>, requests [CMApp05] to confirm receiving

Sends a normal return code to [CM Tester].

service [CMService05][CMApp04].

**Step 7** [CMApp05]

**Step 8** [CMApp04]

**Step 9** [CMApp05]

**Step 10** [CMApp04]

**Step 11** [CM Tester]

**Step 12** [CMApp05]

<span id="page-25-0"></span>**4.3 Test cases REST**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

26 of 144

[CMApp05].

event notification.

**municates according to REST**

STC\_REST\_00001

RESTful API is configured

**Summary** • Client is in backend/ cloud and server is in vehicle.

• Client is stopped.

(GET/PUT/ POST/DELETE/OPTIONS).

REST

4

**Pre-conditions** - [REST Tester] is connected to ECU (vehicle).

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

**Main Test Execution**

**Step 1** [RESTApp01]

**Step 2** [RESTApp02]

**Step 3** [RESTApp01]

**Step 4** [RESTApp02]

**Step 5** [RESTApp01]

27 of 144

- ECU is in Machine State Parking.

Server Response: HTTP/1.1 200 OK Content-Type: <application/json>

Server Response: HTTP/1.1 200 OK Content-Type: <application/xml>

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Test Steps Pass Criteria**

name>:<port>/RESTService01/Resource1/Element1/?Status

name>:<port>/RESTService01/Resource1/Element1/<Status>

name>:<port>/RESTService01/Resource1/Element1/?Status

name>:<port>/RESTService01/Resource1/Element1/<Status>

name>:<port>/RESTService01/Resource1/Element1/?Status

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Request to get status of Resource1/Element1

Send Request to get status of Resource1/Element1

Send Request to get status of Resource1/Element1

AUTOSAR AP R19-11

Positive response is received

Positive response is received

from Server.

from Server.

4

name>:<port>/RESTService01/Resource1/Element1/<Status>

name>:<port>/RESTService01/Resource1/Element1/Status2

name>:<port>/RESTService01/Resource1/Element1/<Status>

name>:<port>/RESTService01/Resource1/Element1/?Status

name>:<port>/RESTService01/Resource1/Element1/<Status>

URI: http://<host-name>:<port>/RESTService01/Resource2

name>:<port>/RESTService01/Resource2/Element2/<Status>

5

— AUTOSAR CONFIDENTIAL —

Send Request to get status of Resource1/Element1

Server Response: HTTP/1.1 200 OK

(change status 1 to status 2)

Send Request to update Resource1/Element1

Status: <Status1> URI : http://<host-

Method: PUT URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Status: <Status2> URI : http://<host-

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Server Response: HTTP/1.1 200 OK

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resource2

Server Response: HTTP/1.1 200 OK

**Step 6** [RESTApp02]

**Step 7** [RESTApp01]

**Step 8** [RESTApp02]

**Step 9** [RESTApp01]

**Step 10** [RESTApp02]

**Step 11** [RESTApp01]

**Step 12** [RESTApp02]

28 of 144

AUTOSAR AP R19-11

Positive response is received

Positive response is received

Positive response is received

Positive response is received

from Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

from Server.

4

http://<host-name>:<port>/RESTService01/Resource2/Element3

http://<host-name>:<port>/RESTService01/Resource2/Element3

URI: http://<host-name>:<port>/RESTService01/Resource2

name>:<port>/RESTService01/Resource2/Element2/<Status>

name>:<port>/RESTService01/Resource2/Element3/<Status>

http://<host-name>:<port>/RESTService01/Resource2/Element3

http://<host-name>:<port>/RESTService01/Resource2/Element3

5 5

— AUTOSAR CONFIDENTIAL —

Send Request to create Resorce2/Element3

Server Response: HTTP/1.1 201 Created

Send Request to get details of Resource2

Server Response: HTTP/1.1 200 OK

Send Request to delete [Element3]

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resource2

(Element 3 should be deleted)

**Step 13** [RESTApp01]

**Step 14** [RESTApp02]

**Step 15** [RESTApp01]

**Step 16** [RESTApp02]

**Step 17** [RESTApp01]

**Step 18** [RESTApp02]

**Step 19** [RESTApp01]

29 of 144

Method: POST

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI:

URI :

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

URI : http://<host-

Method: DELETE

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI:

URI :

Method: GET

AUTOSAR AP R19-11

Positive response is received

Positive response is received

Positive response is received

from Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

from Server.

4

4 URI: http://<host-name>:<port>/RESTService01/Resource2

name>:<port>/RESTService01/Resource2/Element2/<Status>

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method = GET,

Method = GET,

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1 Method = GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI:

URI:

Server replies with Status: 200 OK

Server replies with Status: 200 OK

Server Response: HTTP/1.1 200 OK

URI: http://<host-name>:<port>/RESTService05

URI: http://<host-name>:<port>/RESTService05

URI: http://<host-name>:<port>/RESTService01/Resource1

URI: http://<host-name>:<port>/RESTService01/Resource2

http://<hostname>:<port>/RESTService01/Resource1/<status>

http://<hostname>:<port>/RESTService01/Resource2/<status>

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send an invalid URI Request

Server replies with Status: 404

Send multiple requests from client.

**Step 20** [RESTApp02]

**Step 21** [RESTApp01]

**Step 22** [RESTApp02]

**Step 23** [RESTApp01]

**Step 24** [RESTApp02]

30 of 144

AUTOSAR AP R19-11

Positive response is received

Negative response is received

Positive response is received

from Server.

from Server.

<span id="page-30-0"></span>**4.3.2 [STS\_REST\_00002] Client in vehicle and server in backend/ cloud com-**

**Test Objective** To verify that server in backend responds client-defined request according to REST.

[RS\_CM\_00300], [RS\_CM\_00304], [RS\_CM\_00309], [RS\_CM\_00312]

- First client is set up and request is created with URI and Methods

- Server provide a RESTful service [RESTService02] which has resources [Resource5] and [Resource6]. Each resource has elements like - [Resource5/Element5], [Resource6/Element6]. Element5 have possible states <State5> and <State6> while Element6 have <State7> and <State8>. A new element [Element7] is created in resource [Resource6] using POST and later [Element7] is deleted

- Response from server is processed and then client unsubscribe from the event.

- Request is sent and response is received from server.

**ID** STS\_REST\_00002 **State** Draft

**municates according to REST**

STC\_REST\_00002

using DELETE.

Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

> Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Status: <Status5> URI : http://<host-

Server Response: HTTP/1.1 200 OK

RESTful API is configured

**Summary** - Client is in vehicle and server is in backend/ cloud.

(GET/PUT/ POST/DELETE/OPTIONS).

- ECU is in Machine State Parking.

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

Send Request to get status of Resource5/Element5

**Test Steps Pass Criteria**

name>:<port>/RESTService02/Resource5/Element5/?Status

name>:<port>/RESTService02/Resource5/Element5/<Status>

5

— AUTOSAR CONFIDENTIAL —

REST

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [RESTApp01]

**Step 2** [RESTApp02]

31 of 144

AUTOSAR AP R19-11

Positive response is received from

Server.

4

Send Request to update Resource5/Element5

name>:<port>/RESTService02/Resource5/Element5/Status6

name>:<port>/RESTService02/Resource5/Element5/<Status>

name>:<port>/RESTService02/Resource5/Element5/?Status

name>:<port>/RESTService02/Resource5/Element5/<Status>

URI: http://<host-name>:<port>/RESTService02/Resource6

name>:<port>/RESTService02/Resource6/Element6/<Status>

5

— AUTOSAR CONFIDENTIAL —

Send Request to get status of Resource5/Element5

(change status 5 to status 6)

Method: PUT URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Status: <Status6> URI : http://<host-

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Server Response: HTTP/1.1 200 OK

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resourc6

Server Response: HTTP/1.1 200 OK

**Step 3** [RESTApp01]

**Step 4** [RESTApp02]

**Step 5** [RESTApp01]

**Step 6** [RESTApp02]

**Step 7** [RESTApp01]

**Step 8** [RESTApp02]

32 of 144

AUTOSAR AP R19-11

Positive response is received from

Positive response is received from

Positive response is received from

Server.

Server.

Server.

4

Send Request to create Resorce6/Element7

Server Response: HTTP/1.1 201 Created

Send Request to get details of Resource6

Server Response: HTTP/1.1 200 OK

Send Request to delete [Element7]

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resource6

name>:<port>/RESTService02/Resource6/Element7

name>:<port>/RESTService02/Resource6/Element7

URI: http://<host-name>:<port>/RESTService02/Resource6

name>:<port>/RESTService02/Resource6/Element6/<Status>

name>:<port>/RESTService02/Resource6/Element7/<Status>

name>:<port>/RESTService02/Resource6/Element7

name>:<port>/RESTService02/Resource6/Element7

URI: http://<host-name>:<port>/RESTService02/Resource6 5

5

— AUTOSAR CONFIDENTIAL —

**Step 9** [RESTApp01]

**Step 10** [RESTApp02]

**Step 11** [RESTApp01]

**Step 12** [RESTApp02]

**Step 13** [RESTApp01]

**Step 14** [RESTApp02]

**Step 15** [RESTApp01]

33 of 144

Method: POST URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

URI : http://<host-

Method: DELETE URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: GET

AUTOSAR AP R19-11

Positive response is received from

Positive response is received from

Positive response is received from

Server.

Server.

Server.

4

4

name>:<port>/RESTService02/Resource6/Element6/<Status>

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method = GET,

Method = GET,

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1 Method = GET,

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Server replies with Status: 200 OK

Server replies with Status: 200 OK

Server Response: HTTP/1.1 200 OK

URI: http://<host-name>:<port>/RESTService05

URI: http://<host-name>:<port>/RESTService05

URI: http://<host-name>:<port>/RESTService01/Resource1

URI: http://<host-name>:<port>/RESTService01/Resource2

http://<hostname>:<port>/RESTService01/Resource1/<status>

http://<hostname>:<port>/RESTService01/Resource2/<status>

— AUTOSAR CONFIDENTIAL —

Send an invalid URI Request

Server replies with Status: 404

Send multiple requests from client.

**Step 16** [RESTApp02]

**Step 17** [RESTApp01]

**Step 18** [RESTApp02]

**Step 19** [RESTApp01]

**Step 20** [RESTApp02]

34 of 144

URI:

URI:

AUTOSAR AP R19-11

Positive response is received from

Negative response is received from

Positive response is received from

Server.

Server.

Server.

<span id="page-34-0"></span>**4.3.3 [STS\_REST\_00003] Portability of RESTful adaptive applications**

without changing any application code.

REST

(IPC).

**Pre-conditions** - [REST Tester] is connected to ECU.

- ECU is in Machine State Parking.

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Test Objective** To verify the Abstraction of the used payload format (e.g. JSON or XML). **ID** STS\_REST\_00004 **State** Draft

**Step 1** [RESTApp01] [RESTApp03] [ECU1] Send Request (using IPC)

**Step 3** [RESTApp01] [RESTApp03] [ECU2] Send Request (using HTTP) to get status of Resource1

<span id="page-34-1"></span>**4.3.4 [STS\_REST\_00004] Data Representation**

REST

[RS\_CM\_00313]

STC\_REST\_00002

to get status of Resource1

**Test Steps Pass Criteria**

[RS\_CM\_00301]

STC\_REST\_00002

RESTful API is configured

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

35 of 144

**ID** STS\_REST\_00003 **State** Draft

- Request is sent and response is received from server.

**Test Objective** To verify that the same RESTful adaptive application can be used with HTTP/1.1 or a IPC binding

**Summary** - Client Application [RESTApp03] has two instances one is in vehicle ECU [ECU1] and another is in backend [ECU2]. While Server Application [RESTApp04] is in vehicle ECU [ECU1] only.

- Response from server is processed and then client unsubscribe from the event.

while instance of [RESTApp03] in backend request [RESTService02] using HTTP.

**Step 2** [RESTApp02] [RESTApp04] [ECU1] Positive response is received from

**Step 4** [RESTApp02] [RESTApp04] [ECU1] Positive response is received from

[RS\_CM\_00301], [RS\_CM\_00305], [RS\_CM\_00306], [RS\_CM\_00308], [RS\_CM\_00307],

5

— AUTOSAR CONFIDENTIAL —

- Server application [RESTApp04] provides a service [RESTService02] with resource [Resource1] service [RESTService02] is requested by [RESTApp03] by HTTP and inter Process Communication

- Client is stopped. Note: In-vehicle ECU instance of [RESTApp03] uses IPC to request the service

Server.

Server

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

- Response from server is processed and then client unsubscribe from the event.

- Request is sent and response is received from server as Object Graph having payload format JSON

**Summary** - Client and Server Applications communicates as per RESTful communication.

- First client is set up and request is created with URI and Methods

**Configuration Parameters**

**Main Test Execution**

**Step 1** [RESTApp01]

**Step 2** [RESTApp02]

**Step 3** [RESTApp01]

**Step 4** [RESTApp02]

36 of 144

RESTful API is configured

or XML.

- Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

> Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI: http://<host-

(GET/PUT/ POST/DELETE/OPTIONS).

- ECU is in Machine State Parking.

Server Response: HTTP/1.1 200 OK Content-Type: <application/json>

Server Response: HTTP/1.1 200 OK Content-Type: <application/xml>

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

Send Request to get status of Resource1/Element1

**Test Steps Pass Criteria**

name>:<port>/RESTService01/Resource1/Element1/?Status

name>:<port>/RESTService01//Resource1/Element1/<Status>

name>:<port>/RESTService01/Resource1/Element1/?Status

name>:<port>/RESTService01/Resource1/Element1/<Status> 5

5

— AUTOSAR CONFIDENTIAL —

Send Request to get status of Resource1/Element1

AUTOSAR AP R19-11

Positive response is received from

Positive response is received from

Server.

Server.

Response is rejected due to mismatch in Content type.

Response is rejected due to mismatch in Content type.

4

4

Send Request to get status of Resource1/Element1

name>:<port>/RESTService01/Resource1/Element1/?Status

name>:<port>/RESTService01//Resource1/Element1/<Status>

name>:<port>/RESTService01/Resource1/Element1/?Status

name>:<port>/RESTService01/Resource1/Element1/<Status>

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Request to get status of Resource1/Element1

<resources>

<elements>

</elements> <elements>

</elements> </resources>

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI: http://<host-

Server Response: HTTP/1.1 Content-Type: <application/json>

Server Response: HTTP/1.1 Content-Type: <application/xml>

**Step 5** [RESTApp01]

**Step 6** [RESTApp02]

**Step 7** [RESTApp01]

**Step 8** [RESTApp02]

37 of 144

<resource>Resource1</resource>

<status>Status1</status>

<status>Status2</status>

<span id="page-37-0"></span>**4.3.5 [STS\_REST\_00005] Event communication with Web-sockets**

**Summary** - Client sends a handshake request to server to establish Websocket connection. - Server returns a Websocket handshake response.

> - Once the connection is established both client and server can listen for events. - Event subscription message is sent as JSON over Websocket channel. - Then Event cancellation message is sent as JSON over Websocket channel - Response from server is processed and then client unsubscribe from the event.

**Test Objective** To verify the event-based communication with the Websocket protocol. **ID** STS\_REST\_00005 **State** Draft

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

**Step 2** [RESTApp02]

38 of 144

REST

[RS\_CM\_00314]

STC\_REST\_00001

- Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

> Websocket connection. GET /<protocol> HTTP/1.1 Host: server.<URL> Upgrade: websocket Connection: Upgrade

Sec-WebSocket-Key: <key>==

Handshake from the server: HTTP/1.1 101 Switching Protocols

Sec-WebSocket-Accept: <key>o= Sec-WebSocket-Protocol: <protocol>

**Step 3** Websocket channel is opened during the first Event subscription

and subscription message is sent as JSON over Websocket

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Sec-WebSocket-Protocol: <protocol> Sec-WebSocket-Version: <version>

Origin: http://<URL>

Upgrade: websocket Connection: Upgrade

channel.

"type": "subscribe"

- ECU is in Machine State Parking.

**Step 1** [RESTApp01] Send handshake request to server to establish

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Test Steps Pass Criteria**

RESTful API is configured

AUTOSAR AP R19-11

Positive Handshake Response is

received from Server.

received from Server.

received from Server.

Server.

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Server Responses to subscription message

**Step 5** [RESTApp01] Event cancellation message is sent as JSON over

Server Responses to cancellation message

Server sends the Event error messages as JSON over the

**Step 7** [RESTApp01] Request Error message from server.

Websocket channel "type": "unsubscribe"

Websocket channel. "type": "error"

**Step 4** [RESTApp02]

**Step 6** [RESTApp02]

**Step 8** [RESTApp02]

39 of 144

AUTOSAR AP R19-11

Positive Subscription Response is

Positive cancellation Response is

Error message is received from

<span id="page-39-0"></span>**5 Test configuration and test steps for Execution**

**Figure 5.1: Illustration of test setup for Execution Management.**

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

The communication between Exec Tester and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Management**

<span id="page-39-2"></span>**5.1.1 Test configurations**

<span id="page-39-3"></span>**5.1.1.1 STC\_EMO\_00001**

40 of 144

**Configuration ID** STC\_EMO\_00001

**Description** Standard Jenkins server for Execution Management test

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

[EMOApp03], [EMOApp04] and [EMOApp05].

The Exec Tester is supposed to check the pass criteria.

<span id="page-39-1"></span>**5.1 Test System**

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

The communication between Exec Tester and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Description** Standard Jenkins server for Execution Management test

[EMOApp03], [EMOApp04], [EMOApp05] and [EMOApp06].

The Exec Tester is supposed to check the pass criteria.

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

**5.1.1.1.1 Machine Manifest**

**5.1.1.1.2 Application Manifest**

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

<span id="page-40-0"></span>**5.1.1.2 STC\_EMO\_00002**

41 of 144

**Configuration ID** STC\_EMO\_00002

**Machine States**

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

*Off Running Fallback*

*Diag Off On*

*Activate*

executionDependency [EMOApp02].*Running*

executionDependency [EMOApp03].*Running*

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig functionGroup [FG2].*Activate*

**Description** Standard Jenkins server for Execution Management test

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

[EMOApp03], [EMOApp04] and [EMOApp05].

The Exec Tester is supposed to check the pass criteria.

Process ModeDependentStartupConfig functionGroup [FG2].*On* and [FG2].*Activate*

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

— AUTOSAR CONFIDENTIAL —

**5.1.1.2.1 Machine Manifest**

**5.1.1.2.2 Application Manifest**

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

**Application Name EMOApp06**

<span id="page-41-0"></span>**5.1.1.3 STC\_EMO\_00003**

42 of 144

**Configuration ID** STC\_EMO\_00003

**Machine States**

**Function Groups**

**FG1**

**FG2**

enterTimeoutValue *EnterTimeValue1*

enterTimeoutValue *EnterTimeValue2*

Timeout exitTimeoutValue *ExitTimeValue1*

Timeout exitTimeoutValue *ExitTimeValue2*

The communication between Exec Tester and the applications on the ECU may take

place over the Diagnostics functional cluster in form of diagnostic messages.

state MachineState *Driving*

state MachineState *Parking*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Parking*

Process ModeDependentStartupConfig machineMode *Parking*

Process shallRunOn ProcessorCore CoreId 1 and 2

Process shallRunOn ProcessorCore CoreId 1 and 2

Process shallRunOn ProcessorCore CoreId 3 and 4

Process shallRunOn ProcessorCore CoreId 3 and 4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

timeout EnterExit

timeout EnterExit

**5.1.1.3.1 Machine Manifest**

**Machine States**

**PerStateTimeout**

PerStateTimeout1

PerStateTimeout2

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

**5.1.1.3.2 Application Manifest**

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

**Application Name EMOApp02**

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

43 of 144

**5.1.1.3.3 ProcessToMachineMapping**

<span id="page-43-0"></span>**5.1.1.4 STC\_EMO\_00004**

**Configuration ID** STC\_EMO\_00004

[EMOApp03] and [EMOApp04].

**5.1.1.4.1 Machine Manifest**

**Machine States**

**Function Groups**

**OsModuleInstantiation ResourceGroups**

**5.1.1.4.2 Application Manifest**

**Application Name EMOApp02**

**FG1**

44 of 144

**Description** Standard Jenkins server for Execution Management test

The Exec Tester is supposed to check the pass criteria.

**ResourceGroup1** cpuUsage *CPULIM1*

**ResourceGroup2** cpuUsage *CPULIM2*

Process ModeDependentStartupConfig machineMode *Driving*

5

— AUTOSAR CONFIDENTIAL —

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [EMOApp02],

The communication between Exec Tester and the applications on the ECU may take

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

*Activate*

memUsage *MEMLIM1*

memUsage *MEMLIM2*

schedulingPolicy *schedulingPolicyRoundRobin*

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

*Off On*

place over the Diagnostics functional cluster in form of diagnostic messages.

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

4

**Application Name EMOApp03**

**Application Name EMOApp04**

**Application Name EMOApp05**

Process ModeDependentStartupConfig

Process ModeDependentStartupConfig

Process1 ModeDependentStartupConfig

Process2 ModeDependentStartupConfig

**5.1.1.4.3 Process Configuration**

45 of 144

**Process Name Executable Reference** *EMOApp02Process EMOApp02Exec EMOApp03Process EMOApp03Exec EMOApp04Process EMOApp04Exec*

5

— AUTOSAR CONFIDENTIAL —

schedulingPriority 3

schedulingPriority 0

schedulingPriority 4

schedulingPriority 1

startupConfig

machineMode *Driving*

functionGroup [FG1].*On*

functionGroup [FG1].*On*

functionGroup [FG2].*On*

schedulingPriority 2

startupConfig

schedulingPolicy *schedulingPolicyFifo*

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

executionDependency [EMOApp02].*Running* schedulingPolicy *schedulingPolicyOther*

schedulingPolicy *schedulingPolicyFifo*

schedulingPolicy *schedulingPolicyRoundRobin*

environmentVariable Key : APP\_PATH Value : /home/user1

environmentVariable Key : APP\_PATH Value : /home/user2

optionArgument : inputfile\_2 CommandLineOptionKindEnum : commandLineLongForm optionName : filename

startupOption

optionArgument : inputfile\_1 CommandLineOptionKindEnum : commandLineLongForm optionName : filename

startupOption

4

<span id="page-45-1"></span>**5.2.1 [STS\_EMO\_00001] Startup of applications with change of machine state.**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State and that applications associated with the new Machine State are started.

• Machine State Driving, in which all System Test Applications [EMOApp02], [EMOApp03],

A change of Machine State from *Startup* to *Parking* is requested and it is verified that [EMOApp02],

A change of Machine State from *Parking* to *Driving* is requested and the startup of the applications [EMOApp02], [EMOApp03], [EMOApp04] and [EMOApp05] associated with this Machine State is verified.

**ID** STS\_EMO\_00001 **State** Draft

[EMOApp04] and [EMOApp05] shall start is defined.

[EMOApp03], [EMOApp04] and [EMOApp05] are not started.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Parking* for ECU2.

**Test Steps Pass Criteria**

Request for change of Machine State to *Parking* from Execution

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Software components on ECU2 are initialized.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Query execution status of [EMOApp02].

Query execution status of [EMOApp03].

Query execution status of [EMOApp04].

Query execution status of [EMOApp05].

*EMOApp05Process1 EMOApp05Exec EMOApp05Process2 EMOApp05Exec*

Execution Management

STC\_EMO\_00001

**Summary** When initialized the system state is *Startup*.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

[RS\_EM\_00100], [RS\_EM\_00101]

<span id="page-45-0"></span>**5.2 Test cases**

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

**Step 6** [Exec Tester]

46 of 144

Manager.

AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Parking*.

[EMOApp02] is not executed.

[EMOApp03] is not executed.

[EMOApp04] is not executed.

[EMOApp05] is not executed.

4

<span id="page-46-0"></span>**5.2.2 [STS\_EMO\_00002] Shutdown of applications with change of machine**

- Machine State Driving, in which all System Test Applications [EMOApp02], [EMOApp03], [EMOApp04]

**Summary** A change of Machine State from *Driving* to *Shutdown* is requested and the Shutdown of the applications

5

— AUTOSAR CONFIDENTIAL —

[EMOApp02], [EMOApp03], [EMOApp04] and [EMOApp05] is verified by logging the messages at the

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification, that the execution management functional cluster executes a well-defined shutdown sequence for all configured and running applications, When shut-down is initiated

**ID** STS\_EMO\_00002 **State** Draft

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02].

Query execution status of [EMOApp03].

Query execution status of [EMOApp04].

Query execution status of [EMOApp05].

Request for change of Machine State to *Driving* from Execution

**Step 7** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

47 of 144

Manager.

**state to Shutdown**

Execution Management

STC\_EMO\_00001

termination of application.

[RS\_EM\_00100], [RS\_EM\_00101]

and [EMOApp05] shall start is defined. - ECU ID for ECU2 is set to ECU2

- [EMOApp02] has LT Application ID APPID2. - Context ID for [EMOApp02] is set to CTX2 - [EMOApp03] has LT Application ID APPID3. - Context ID for [EMOApp03] is set to CTX3 - [EMOApp04] has LT Application ID APPID4. - Context ID for [EMOApp04] is set to CTX4 - [EMOApp05] has LT Application ID APPID5. - Context ID for [EMOApp05] is set to CTX5

**Step 8** [SM]

AUTOSAR AP R19-11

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

48 of 144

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

<span id="page-47-0"></span>**5.2.3 [STS\_EMO\_00003] Ordered Startup and Shutdown of Executables based**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

with other processes. Also to verify the ordered shutdown of the processes.

**ID** STS\_EMO\_00003 **State** Draft

[RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

and that applications associated with the new Machine State are started considering the dependency

- ECU2 is in Machine State Driving. - Operating system on ECU2 has booted.

default log level is set to Verbose.

[EMOApp04] and [EMOApp05]

**on the dependency with other processes**

Execution Management

AUTOSAR AP R19-11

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

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

49 of 144

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

Manager.

STC\_EMO\_00002

Application Manifest.

**Summary** When initialized the system state is *Startup*.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Observe the log for applications [EMOApp02]

Observe the log for applications [EMOApp03]

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- ECU2 is in Machine State *Startup*. - Function Group State for [FG2] is *Off*. - Operating system on ECU2 has booted.

processes.

- ECU ID for ECU2 is set to *ECU2*

- [EMOApp02] has LT Application ID *APPID2* - Context ID for [EMOApp02] is set to *CTX2* - [EMOApp03] has LT Application ID *APPID3* - Context ID for [EMOApp03] is set to *CTX3* - [EMOApp04] has LT Application ID *APPID4* - Context ID for [EMOApp04] is set to *CTX4* - [EMOApp05] has LT Application ID *APPID5* - Context ID for [EMOApp05] is set to *CTX5* - [EMOApp06] has LT Application ID *APPID6* - Context ID for [EMOApp06] is set to *CTX6*

AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Driving*.

Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [EMOApp02] application startup

Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [EMOApp03] application startup

4

<span id="page-49-0"></span>**5.2.4 [STS\_EMO\_00004] Startup of applications with change of Function Group**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Function Group State and that Applications associated with the new Function Group State are started.

- Function Group State *Activate* and Function Group State *On* of [FG2] in which System Test Application

- Function Group State *Activate* of [FG2] in which System Test Application [EMOApp06] shall start is

A change of Function Group State of [FG2] to *On* is requested and the startup of the application

5

— AUTOSAR CONFIDENTIAL —

A change of Function Group State of [FG2] to *Activate* is requested and the startup of [EMOApp06]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_EMO\_00004 **State** Draft

[EMOApp05] associated with this Function Group State is verified.

associated with this Function Group State is verified.

Execution Management

STC\_EMO\_00002

defined

[RS\_EM\_00100], [RS\_EM\_00101]

[EMOApp05] shall start is defined.

**Summary** When initialized the Function Group State of [FG2] is *Off*.

Observe the log for applications [EMOApp04]

Observe the log for applications [EMOApp04]

Observe the log for applications [EMOApp03]

Observe the log for applications [EMOApp02]

Request change of Machine State to *Shutdown* for ECU2.

Request for change of Machine State to *Parking* from Execution

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**state**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

50 of 144

Manager.

**Step 7** [SM]

AUTOSAR AP R19-11

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [EMOApp04] application startup

Machine State for ECU2 is changed to *Parking*.

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [EMOApp04] application

Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [EMOApp03] application

Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [EMOApp02] application

termination

termination

termination

4

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Execution Manager.

Execution Manager.

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 5** [SM]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

51 of 144

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 6** [Exec Tester]

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Function Group State [FG2] to *On*.

Query execution status of [EMOApp05].

Query execution status of [EMOApp06].

**directly starting other Processes**

Execution Management

[RS\_EM\_00009]

STC\_EMO\_00003

Executable invoked by a Process

defined.

Processes

**Test Steps Pass Criteria**

Request for change of Function Group State [FG2] to *On* from

Request change of Function Group State [FG2] to *Activate*.

Request for change of Function Group State [FG2] to *Activate* from

<span id="page-50-0"></span>**5.2.5 [STS\_EMO\_00005] Execution Management shall prevent Processes from**

- Machine State Driving, in which all System Test Applications [EMOApp02] and [EMOApp03] shall start is defined and Machine State Parking in which Applications [EMOApp04] and [EMOApp05] shall start is

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Each of the Applications [EMOApp02], [EMOApp03], [EMOApp04] and [EMOApp05] have one

5

— AUTOSAR CONFIDENTIAL —

**Test Objective** Verification that the execution management shall prevent Processes from directly starting other

**ID** STS\_EMO\_00005 **State** Draft

- Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted. AUTOSAR AP R19-11

Function Group State [FG2] for ECU2 is changed to *On*.

Function Group State [FG2] for ECU2 is changed to *Activate*.

[EMOApp06] is executed.

[EMOApp05] is executed.

4 **Summary** A change of Machine State from *Startup* to *Driving* is requested. Start of [EMOApp02] and [EMOApp03]

Create or fork a Process from [EMOApp02] Process and verify that no child Processes are created from

Execute [EMOApp05] Process from [EMOApp03] Process and verify that the [EMOApp05] Process is not

Processes from Execution Manager is checked.

- Software components on ECU2 are initialized.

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

— AUTOSAR CONFIDENTIAL —

Execute or Invoke [EMOApp05] Process from [EMOApp03] Process

[EMOApp02] Process.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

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

52 of 144

Manager.

invoked from [EMOApp03] Process.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted. AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Driving*.

Received the Process ID of Execution Manager.

Received the Process ID of [EMOApp02] Process

The Parent Process ID of [EMOApp02] Process is received as *EXMPID*(1)

No child Processes of [EMOApp02] Process shall be

[EMOApp05] Process is not

executed

*EXMPID*(1)

*APPID2*

received.

executed

executed

<span id="page-52-0"></span>**5.2.6 [STS\_EMO\_00006] Execution Management shall create one POSIX pro-**

**scheduling policy and priority configured in the Execution Manifest**

**Test Objective** Verification that the one POSIX process is created for each Executable instance configured and the

is defined with [EMOApp03].Process having dependency on [EMOApp02].Process

scheduling policy as schedulingPolicyFifo and scheduling priority 4.

**Summary** A change of Machine State from Startup to Driving is requested.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to Driving for ECU2.

Query execution status of [EMOApp02] Process

Get the Process ID of the Execution Manager

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

5

— AUTOSAR CONFIDENTIAL —

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

respectively for [EMOApp02].Process and schedulingPolicyOther and 0 respectively for

**ID** STS\_EMO\_00006 **State** Draft

Execution Management

[RS\_EM\_00002]

STC\_EMO\_00004

[EMOApp03].Process

[EMOApp02].Process

scheduling priority (4). **Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

53 of 144

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

Manager.

**cess for each Executable instance and shall launch the process with the**

scheduling policy and priority for the process is assigned as specified in the Execution Manifest.

- Machine State Driving, in which Processes [EMOApp02].Process and [EMOApp03].Process shall start

The scheduling policy and scheduling priority are configured as schedulingPolicyRoundRobin and 3

- Function Group State On of [FG2] in which Process [EMOApp04].Process shall start is defined with

Start of [EMOApp02].Process from the Execution Manager with the configured scheduling policy (schedulingPolicyRoundRobin) and priority (3) is checked. Start of [EMOApp03].Process from the Execution Manager with the configured scheduling policy (schedulingPolicyOther) and priority (0) is checked after the start of [EMOApp02].Process, since [EMOApp03].Process has dependency on

A change of Function Group State of [FG1] to On is requested and the startup of the Process [EMOApp04].Process is verified with the configured scheduling policy (schedulingPolicyFifo) and

AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

Received the Process ID of Execution Manager.

executed

*EXMPID*(1)

*APPID2*

*EXMPID*

as 3

*APPID3*

*EXMPID*

as 0

*APPID4*

*EXMPID*

as 4

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

SCHED\_FIFO

SCHED\_OTHER

SCHED\_RR

4

Get the Process ID of the [EMOApp02] Process

Get the scheduling policy of [EMOApp02] Process

Get the scheduling priority of [EMOApp02] Process

Get the Process ID of the [EMOApp03] Process

Get the scheduling policy of [EMOApp03] Process

Get the scheduling priority of [EMOApp02] Process

Request change of Function Group State [FG2] to *On*.

Get the Process ID of the [EMOApp04] Process

Get the scheduling policy of [EMOApp04] Process

Get the scheduling priority of [EMOApp04] Process

— AUTOSAR CONFIDENTIAL —

Get the Parent Process ID of [EMOApp04]

Request for change of Function Group State [FG2] to *On* from

Get the Parent Process ID of [EMOApp03]

Get the Parent Process ID of [EMOApp02]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

**Step 14** [Exec Tester]

**Step 15** [Exec Tester]

**Step 16** [Exec Tester]

**Step 17** [Exec Tester]

**Step 18** [Exec Tester]

54 of 144

Execution Manager.

**Step 13** [SM]

AUTOSAR AP R19-11

Received the Process ID of [EMOApp02] Process.

The Parent Process ID of [EMOApp02] is received as

Scheduling policy is received as

Scheduling priority is received

Received the Process ID of [EMOApp03] Process.

The Parent Process ID of [EMOApp03] is received as

Scheduling policy is received as

Scheduling priority is received

Function Group State [FG2] for ECU2 is changed to *On*.

Received the Process ID of [EMOApp04] Process.

The Parent Process ID of [EMOApp04] is received as

Scheduling policy is received as

Scheduling priority is received

<span id="page-54-0"></span>**5.2.7 [STS\_EMO\_00007] Execution Management shall support multiple instan-**

**Test Objective** Verification that Execution Management shall support multiple instantiation of Executable from different

POSIX processes with different startup parameters. **ID** STS\_EMO\_00007 **State** Draft

schedulingPolicy : schedulingPolicyRoundRobin

Environment Variable : APP\_PATH = /home/user1

Environment Variable : APP\_PATH = /home/user2

scheduling policy : schedulingPolicyRoundRobin

environment variable : APP\_PATH = /home/user1

environment variable : APP\_PATH = /home/user2

**Summary** A change of Function Group State of [FG1] to *On* is requested. startup of the Process

A change of Function Group State of [FG2] to *On* is requested. startup of the Process

It is verified that the same Executable *EMOApp05Exec* is invoked from both the Processes

[EMOApp05].Process1 and [EMOApp05].Process2 with different startup parameters as specified below:

Note: *EMOApp05Exec* shall invoke a main program with 3 arguments which specifies argument count,

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5

— AUTOSAR CONFIDENTIAL —

StartupOption : filename = inputfile\_1

schedulingPolicy : schedulingPolicyFifo

StartupOption : filename = inputfile\_2

[EMOApp05].Process1 is verified

[EMOApp05].Process2 is verified

argument : filename = inputfile\_1

argument : filename = inputfile\_2

argument list and environment list.

scheduling policy : schedulingPolicyFifo

[EMOApp05].Process1

scheduling priority : 1

[EMOApp05].Process2

scheduling priority : 2

Execution Management

[RS\_EM\_00010]

STC\_EMO\_00004

following StartupConfig

schedulingPriority : 1

following StartupConfig

schedulingPriority : 2

**cesses**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

55 of 144

**tiation of Executable with different startup parameters from different Pro-**

Function Group State *On* of [FG1] in which Process [EMOApp05].Process1 shall start is defined with

Function Group State *On* of [FG1] in which Process [EMOApp05].Process2 shall start is defined with

4

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Execution Manager

Read the arguments

Execution Manager

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 8** [Exec Tester]

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 13** [Exec Tester]

**Step 14** [Exec Tester]

**Step 15** [Exec Tester]

56 of 144

**Step 12** [SM]

**Step 7** [EMOApp05].Process1

**Step 9** [EMOApp05].Process1

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Function Group State [FG1] to *On*.

Query execution status of [EMOApp05].Process1

Get the Process ID of the [EMOApp05].Process1

Get the scheduling policy of [EMOApp05].Process1

Get the scheduling priority of [EMOApp05].Process1

Get the environment variables of [EMOApp05].Process1

Request change of Function Group State [FG2] to *On*.

Query execution status of [EMOApp05].Process2

Get the Process ID of the [EMOApp05].Process2

Get the scheduling policy of [EMOApp05].Process2

5

— AUTOSAR CONFIDENTIAL —

Request for change of Function Group State [FG2] to *On* from

Get the arguments of [EMOApp05].Process1

Read the environment variables

**Test Steps Pass Criteria**

Request for change of Function Group State [FG1] to *On* from

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

AUTOSAR AP R19-11

Function Group State [FG1] for ECU2 is changed to *On*.

[EMOApp05].Process1 is

Received the Process ID of [EMOApp05].Process1

Scheduling policy is received as

Scheduling priority is received

Check if only one argument is received and the argument

filename = inputfile\_1

Check if the environment variable APP\_PATH has

Function Group State [FG2] for ECU2 is changed to *On*.

[EMOApp05].Process2 is

Received the Process ID of [EMOApp05].Process2

Scheduling policy is received as

executed

*APPID5*

as 1

SCHED\_RR

received is

/home/user1

executed

*APPID5*

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

SCHED\_FIFO

as 2

received is

/home/user2

4

<span id="page-56-0"></span>**5.2.8 [STS\_EMO\_00008] Execution Management shall support self initiated**

Machine State Driving, in which all System Test Applications [EMOApp02] shall start is defined

Initiate self termination from [EMOApp02] Process and check that Execution Manager supports the self

**Test Objective** Verification that Execution Management shall support self initiated graceful shutdown of processes.

**Summary** A change of Machine State from Startup to Driving is requested. Start of [EMOApp02] Process is

Get the scheduling priority of [EMOApp05].Process2

Get the environment variables of [EMOApp05].Process2

**ID** STS\_EMO\_00008 **State** Draft

Get the arguments of [EMOApp05].Process2

Read the environment variables

**graceful shutdown of Processes**

Execution Management

[RS\_EM\_00011]

STC\_EMO\_00003

initiated shutdown of Process **Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

> - ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

**Test Steps Pass Criteria**

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

checked.

**Step 16** [Exec Tester]

**Step 18** [Exec Tester]

**Step 20** [Exec Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

57 of 144

**Main Test Execution**

**Step 1** [Exec Tester]

**Step 17** [EMOApp05].Process2

**Step 19** [EMOApp05].Process1

Read the arguments

AUTOSAR AP R19-11

Scheduling priority is received

Check if only one argument is received and the argument

filename = inputfile\_2

Check if the environment variable APP\_PATH has

4

<span id="page-57-0"></span>**5.2.9 [STS\_EMO\_00009] Execution Management shall support binding of pro-**

**Test Objective** Verification that the Execution Management shall support the binding of processes and its associated

- [EMOApp02].Process and [EMOApp03].Process are mapped to cores 1 and 2 - [EMOApp04].Process and [EMOApp05].Process are mapped to cores 3 and 4

- Machine State Driving, in which all System Test Applications [EMOApp02], [EMOApp03], [EMOApp04]

Start of [EMOApp02] Process is checked. Also it is checked that [EMOApp02] Process runs on core 1

Assign core 1 to thread created inside [EMOApp02] Process and it is checked that the thread runs in

Assign core 3 to thread created inside [EMOApp02] Process and it is checked that the thread does not

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5

— AUTOSAR CONFIDENTIAL —

Threads are created inside the [EMOApp02] Process and it is checked that threads are running on core 1

**cesses and its associated threads to specified set of cores**

threads to specific set of cores as specified in the Execution Manifest.

**ID** STS\_EMO\_00009 **State** Draft

Request for change of Machine State to *Driving* from Execution

ExecutionClient::ReportExecutionState to Execution Manager

Query execution status of [EMOApp02] Process

Get the Process ID of the [EMOApp02] Process1

Report kTerminating state using API

Get the list of currently running process

Exit from [EMOApp02] Process

Execution Management

[RS\_EM\_00008]

STC\_EMO\_00003

or 2.

core 1.

and [EMOApp05] shall start is defined

**Summary** A change of Machine State from Startup to Driving is requested.

and 2 as configured in the Execution Manifest.

run in core 3, since core 3 is not set for [EMOApp02] Process

**Step 2** [SM]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 7** [Exec Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

58 of 144

**Step 5** [EMOApp02] Process

**Step 6** [EMOApp02] Process

Manager.

AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

Received the Process ID of [EMOApp02] Process

Check if *APPID2* does not exist in the list of currently running

executed

*APPID2*

process

4

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 7** [Exec Tester]

**Step 9** [Exec Tester]

**Step 11** [Exec Tester]

**Step 13** [Exec Tester]

59 of 144

**Step 6** [EMOApp02] Process

**Step 8** [EMOApp02] Process

**Step 10** [EMOApp02] Process

**Step 12** [EMOApp02] Process

Manager.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

Get the Process ID of the [EMOApp02] Process1

Assign core 1 to the thread *APP2ProcThread1*

Assign core 3 to the thread *APP2ProcThread2*

Get the core in which [EMOApp02] Process is running

Create a thread *APP2ProcThread1* inside the [EMOApp02] Process

Get the core in which the thread *APP2ProcThread1* is running

Get the core in which the thread *APP2ProcThread1* is running

Get the core in which the thread *APP2ProcThread2* is running

Get the core in which the thread *APP2ProcThread2* is running

— AUTOSAR CONFIDENTIAL —

Create a thread *APP2ProcThread2* inside the [EMOApp02] Process

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted. AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

Received the Process ID of [EMOApp02] Process

Check if the [EMOApp02] Process is running in core 1 or 2

Check if the thread

Check if the thread

Check if the thread

Check if the thread

core 1 or 2

core 1 or 2

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

core 1 or 2

core 1

*APP2ProcThread1* is running in

*APP2ProcThread1* is running in

*APP2ProcThread2* is running in

*APP2ProcThread2* is running in

executed

*APPID2*

<span id="page-59-0"></span>**5.2.10 [STS\_EMO\_00010] Execution Management shall support the configuration of OS resource budgets for Process and group of Processes**

> processes based on the configuration in the Execution Manifest and also to verify that the CPU limit and memory limit assigned to ResourceGroup is based on the configuration in the Execution Manifest.

> - Machine State Driving, in which System Test Applications [EMOApp02] and [EMOApp03] shall start is

- [EMOApp02] and [EMOApp03] Process are mapped to *ResourceGroup1* and [EMOApp04] Process is

Hint: CPU limit is specified as percentage of the total CPU capacity on the machine and Memory limit is

A change of Function Group State of [FG1] to On is requested and startup of the [EMOApp04] Process is verified Get the Resource Group of [EMOApp04] Process and check if the Resource Group assigned is *ResourceGroup2*. Get the CPU and Memory limit of Resource Group *ResourceGroup2* and check if the

Start of [EMOApp02] Process is checked. Then start of [EMOApp03] Process is checked Get the Resource Group of [EMOApp02] and [EMOApp03] Process and check if the Resource Group assigned is *ResourceGroup1* Get the CPU and Memory limit of Resource Group *ResourceGroup1* and check if the

- Function Group State On of [FG1] in which [EMOApp04] Process1 shall start is defined

- *ResourceGroup1* is configured with CPU limit and Memory limit as *CPULIM1* and *MEMLIM1* respectively. *ResourceGroup2* is configured with CPU limit and Memory limit as *CPULIM2* and

- Two ResourceGroups *ResourceGroup1* and *ResourceGroup2* are configured

CPU limit and Memory limit are *CPULIM1* and *MEMLIM1* respectively.

CPU limit and Memory limit are *CPULIM2* and *MEMLIM2* respectively.

**Test Objective** Verification that the execution management shall assign the ResourceGroup to process or group of

**ID** STS\_EMO\_00010 **State** Draft

Execution Management

[RS\_EM\_00005]

STC\_EMO\_00004

*MEMLIM2* respectively

specified in bytes

mapped to *ResourceGroup2*

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Summary** A change of Machine State from *Startup* to *Driving* is requested.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

5

— AUTOSAR CONFIDENTIAL —

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG1] is *Off* - Operating system on ECU2 has booted.

defined

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

60 of 144

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

Manager.

AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

executed

*ResourceGroup1*

*CPULIM1*

*MEMLIM1*

executed

executed

*CPULIM2*

*MEMLIM2*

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

4

Get the ResourceGroup of [EMOApp02] Process

Get the ResourceGroup of [EMOApp03] Process

Query execution status of [EMOApp04] Process

Get the ResourceGroup of [EMOApp04] Process

terminated within the configured exit timeout value. **ID** STS\_EMO\_00011 **State** Draft

- Machine States *Driving* and *Parking* are configured

Execution Management

[RS\_EM\_00013]

STC\_EMO\_00003

defined

Get the CPU limit of *ResourceGroup2*

Get the Memory limit of *ResourceGroup2*

Request change of Function Group State [FG1] to *On*

Request for change of Function Group State [FG1] to On from

<span id="page-60-0"></span>**5.2.11 [STS\_EMO\_00011] Execution Management shall support recovery ac-**

- Machine State *Driving*, in which System Test Applications [EMOApp02] and [EMOApp03] shall start is

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**tions in case an Process deviates from normal behavior**

**Test Objective** Verification that the Execution Manager shall support recovery actions when the Process is not

- exitTimeoutValue is configured as *ExitTimeVal1* for Machine State Driving

5

— AUTOSAR CONFIDENTIAL —

Get the CPU limit of *ResourceGroup1*

Get the Memory limit of *ResourceGroup1*

Query execution status of [EMOApp03]

Execution Manager.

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

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

61 of 144

**Step 10** [SM]

AUTOSAR AP R19-11

ResourceGroup is received as

[PHM] is started

Machine State for ECU2 is changed to *Driving*.

[EMOApp02] Process is

[EMOApp03] Process is

Machine State for ECU2 is changed to *Parking*.

[EMOApp02] Process is not

Operation succeeded

be finished in time

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

State change request could not

executed

executed

terminated.

4

[EMOApp02] Process is not terminated within the configured exitTimeoutValue *ExitTimeVal1* Execution Manager notifies Platform Health Management that timeout is detected for [EMOApp02] Process. Platform Health Management shall trigger Recovery action to restart the Process.

**Summary** A change of Machine State from *Startup* to *Driving* is requested.

- Software components on ECU2 are initialized.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Query execution status of [PHM].

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Postconditions**

**Main Test Execution**

**Step 1** [Exec Tester]

**Step 2** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 8** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [EXM]

**Step 11** [PHM]

**Step 12** [EXM]

62 of 144

**Step 7** [SM]

Manager.

Manager.

timeout

fulfilled

Start *ExitTimeVal1* timer

[EMOApp02] Process

**Step 3** [SM]

Start of [EMOApp02] and [EMOApp03] Process is checked A change of Machine State from *Driving* to *Parking* is requested.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [EMOApp02] Process

Query execution status of [EMOApp03] Process

Request change of Machine State to *Parking* for ECU2.

Request for change of Machine State to *Parking* from Execution

After the *ExitTimeVal1* timer expires. Query execution status of

Execution Manager shall notify Platform Health Management about

Request to Execution Manager to Restart the [EMOApp02] Process

Report error to State Manager that the state transition request is not

— AUTOSAR CONFIDENTIAL —

Request for change of Machine State to *Driving* from Execution

**Test Steps Pass Criteria**

<span id="page-62-0"></span>**5.2.12 [STS\_EMO\_00012] Only Execution Management shall start Processes**

- Machine State Driving, in which System Test Applications [EMOApp02] and [EMOApp03] shall start is

- Machine State Parking, in which System Test Applications [EMOApp04] and [EMOApp05] shall start is

Get the parent Process ID of [EMOApp02] and [EMOApp03] Process and check if it is equal to the

Get the parent Process ID of [EMOApp04] and [EMOApp05] Process and check if it is equal to the

Get the parent Process Id of all the running Process other than the system specific processes directly started by the OS outside of AP and check if it is equal to the Process Id of Execution Manager

**Test Objective** Verification that all the processes are started by Execution Manager other than system specific

processes directly started by the OS outside of AP. **ID** STS\_EMO\_00012 **State** Draft

**Summary** A change of Machine State from *Startup* to *Driving* is requested.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Get the Process ID of the Execution Manager

Query execution status of [EMOApp02] Process

Query execution status of [EMOApp03] Process

Get the Process ID of [EMOApp02] Process

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

5

— AUTOSAR CONFIDENTIAL —

Process Id of Execution Manager

Process Id of Execution Manager

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Start of [EMOApp02] and [EMOApp03] Process is checked

A change of Machine State from Driving to Parking is requested. Start of [EMOApp04] and [EMOApp05] Process is checked

Execution Management

[RS\_EM\_00009]

STC\_EMO\_00003

defined

defined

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

**Step 6** [Exec Tester]

63 of 144

Manager.

AUTOSAR AP R19-11

Machine State for ECU2 is changed to *Driving*.

Received the Process ID of Execution Manager.

[EMOApp02] Process is

[EMOApp03] Process is

Received the Process ID of [EMOApp02] Process

*EXMPID*(1)

executed

executed

*APPID2*

The Parent Process ID of [EMOApp02] Process is received as *EXMPID*(1)

Received the Process ID of [EMOApp03] Process

The Parent Process ID of [EMOApp03] Process is received as *EXMPID*(1)

Machine State for ECU2 is changed to *Parking*.

[EMOApp04] Process is

[EMOApp05] Process is

Received the Process ID of [EMOApp04] Process

The Parent Process ID of [EMOApp04] Process is received as *EXMPID*(1)

Received the Process ID of [EMOApp05] Process

The Parent Process ID of [EMOApp05] Process is received as *EXMPID*(1)

The Parent Process ID for all the processes other than system specific processes is received as *EXMPID*(1)

*APPID3*

executed

executed

*APPID4*

*APPID5*

4

Get the Parent Process ID of [EMOApp02] Process

Get the Parent Process ID of [EMOApp03] Process

Query execution status of [EMOApp04] Process

Query execution status of [EMOApp05] Process

Get the Parent Process ID of [EMOApp04] Process

Get the Parent Process ID of [EMOApp05] Process

which are directly started by the OS outside of AP

Get all the running process other than the system specific process

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Get the Process ID of [EMOApp04] Process

Get the Process ID of [EMOApp05] Process

Request change of Machine State to *Parking* for ECU2.

Request for change of Machine State to *Parking* from Execution

Get the Process ID of [EMOApp03] Process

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

**Step 18** [Exec Tester]

64 of 144

Manager.

**Step 11** [SM]

<span id="page-64-0"></span>**6 Test configuration and test steps for Diagnostics**

The Jenkins Server running the job with the [Diagnostic Tester] is connected via Ethernet to [ECU1] hosting the System Test Application [DIAGApp01] respectively. The [Diagnostic Tester] will open TCP connections on port 13400 and send diagnostic data

**Figure 6.1: Illustration of test setup for Diagnostics.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-64-1"></span>**6.1 Test System**

<span id="page-64-2"></span>**6.1.1 Test configurations**

**Configuration ID** STC\_DIAG\_00001

as UDS requests in DoIP packets.

65 of 144

**Description** Standard Jenkins server for diagnostic test **ECU 1** Intel Minnowboard Turbot, 192.168.100.5

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-65-1"></span>**6.2.1 [STS\_DIAG\_00001] Utilization of Diagnostic service ReadDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service ReadDataByIdentifier (0x22) by external Tester

• Service instance with DID <0x0099> is NOT configured.

**Summary** This basic test tries to query the value of a variable contained by [DIAGApp01] on [ECU1] over the AP

• Service instance for service ReadDataByIdentifier with DID <0x0001> is configured.

Diagnostics Module. The UDS service ReadDataByIdentifier (0x22) is used. The AP Diagnostics Module has to call a service in the Application Layer to retrieve the requested information and send it back as UDS response. If an unknown identifier is queried, a negative response must be sent.

**(0x22) by external Tester via UDS messages over DoIP.**

via UDS messages over DoIP.

Diagnostic

STC\_DIAG\_00001

- Diagnostics module:

type : Default(0x00)

UDS-Payload: 0x22 ...

Send Routing Activation Response

UDS-Service: ReadDataByIdentifier

Send UDS Request to query value of <int1>:

Start mechanism to read the value of <int1>.

Send UDS Request to query value of <int1>:

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

**ID** STS\_DIAG\_00001 **State** Draft

RS traceability will be added in next release

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Receive UDS response and save value of <int1> in <var1>.

Start mechanism to change the value of <int1> by <delta>.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-65-0"></span>**6.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 6** [DIAGApp01]

66 of 144

**Step 5** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Configuration Parameters**

AUTOSAR AP R19-11

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

4

<span id="page-66-0"></span>**6.2.2 [STS\_DIAG\_00002] Utilization of Diagnostic service RoutineControl (0x31)**

**Test Objective** Verification of correct behavior of Diagnostic service RoutineControl (0x31) by external Tester via UDS

[DIAGService01] in [DIAGApp01] - In this [DIAGService01], two different contents are available

• Service instance for service RoutineControl with RID <0x0001> is configured and only

RoutineControl (0x31). In DefaultSession, execution is not allowed and a negative response is sent. After switching to ExtendedDiagnosticSession, the routine is started and a positive response is sent.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to read value of <int1> and return it as DID

Receive UDS response and save value of <int1> in <var2>.

Send UDS Request to query data with a non-implemented

**by external Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00002 **State** Draft

available in Extended Diagnostic Session. • Service Diagnostic Session Control is configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. - [DIAGApp01] sends <Content1> via [DIAGService01].

**Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

**Summary** This test tries to start a routine in [DIAGApp01] over the AP Diagnostics Module and the UDS service

5

— AUTOSAR CONFIDENTIAL —

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

messages over DoIP.

SRS\_Diag\_04224

STC\_DIAG\_00001

• <Content1> • <Content2> - Diagnostics module:

- The following service is configured

Diagnostic

**Step 8** [DIAGApp01]

**Step 9** [Diagnostic Tester]

**Step 10** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

67 of 144

**Configuration Parameters**

DID:

data.

AUTOSAR AP R19-11

Positive response received (0x62 ...). Payload of UDS response contains DID data. Compare values of <var1> and <var2>. <var2> should be greater

Tester receives negative response:

than <var1> by <delta> i.e. <var2>=<var1> + <delta>.

0x7F 0x22 0x31.

4

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS request to change content of [DIAGService01]:

Send UDS request to start an Extended Diagnostic Session:

Send UDS request to change content of [DIAGService01]

Start mechanism to change content of [DIAGService01]

<span id="page-67-0"></span>**6.2.3 [STS\_DIAG\_00003] Utilization of Diagnostic service TesterPresent (0x3E)**

**Test Objective** Verification of correct behavior of Diagnostic service TesterPresent (0x3E) by External Tester via UDS

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Return from Subfunction Start of Routine with RID

**by External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00003 **State** Draft

RS traceability will be added in next release

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [DIAGApp01]

**Step 7** [DIAGApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

68 of 144

**Reference to Test Environment**

**Step 8** [Diagnostic Tester]

<0x0001>.

**Step 2** [DIAGApp01]

type : Default(0x00)

Send Routing Activation Response

UDS-Service: DiagnosticSessionControl

UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

UDS-Payload: 0x10 0x03

from <Content1> to <Content2>: UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

from <Content1> to <Content2>

Receive UDS response.

messages over DoIP.

STC\_DIAG\_00001

Diagnostic

AUTOSAR AP R19-11

Negative response received: Service Not Supported in Active Session

Positive response received (0x50

Content of Service is changed to

Positive response received (0x71 ...).

(0x7F 0x31 0x7F).

0x03).

<Content2>

Positive response received

Positive response received

Positive response received

(0x50 0x03).

(0x7E 0x00).

(0x71 ...).

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

**Summary** TesterPresent request is sent to indicate that previously activated non-default (e.g. extended) session

available in Extended Diagnostic Session.

• TesterPresent is configured.

**Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

Send Routing Activation Response

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS request to start an Extended Diagnostic Session:

UDS-Service: DiagnosticSessionControl(SID 0x10)

Wait for time <t1> such that <t1> is less than Diagnostic

1) <t2> is greater than Diagnostic session timer timeout. 2) <t2> is less than sum of Extended session timer and

Send UDS request RoutineControl to confirm if Extended

Send UDS request Tester Present with suppressPosRspMsg

• Service instance for service RoutineControl with RID <0x0001> is configured and only

will still be active. The UDS service RoutineControl (0x31) is executed to check if Extended session is active (Any other service which is supported in extended session may be used). Positive response is received for the TesterPresent request if suppressPosRspMsgIndicationBit is set to FALSE. No response is expected (by Client) from Server if, suppressPosRspMsgIndicationBit is set to TRUE

• Service Diagnostic Session Control and Extended Diagnostic Session time out is configured.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

69 of 144

**Step 2** [DIAGApp01]

Diagnostics module:

type : Default(0x00)

UDS-Payload: 0x10 0x03

session timer timeout.

IndicationBit is set to FALSE.

Wait for time <t2> such that -

Diagnostic session timer timeout.

UDS-Payload: 0x31 0x01 ...

Diagnostic Session to time out

UDS-Service: RoutineControl (SID 0x31)

Stop sending TesterPresent and wait for Extended

5

— AUTOSAR CONFIDENTIAL —

UDS-Payload: 0x3E 0x00

Session is active.

UDS-Service: TesterPresent (SID 0x3E)

Positive response received

No response received for UDS request TesterPresent.

Positive response received

(0x71 ...).

(0x50 0x03).

4

Send UDS request RoutineControl to confirm if Extended

Send UDS request to start an Extended Diagnostic Session:

Wait for time <t1> such that <t1> is less than Diagnostic

Send UDS request TesterPresent with suppressPosRspMsg

1) <t2> is greater than Diagnostic session timer timeout. 2) <t2> is less than sum of Extended session timer and

Send UDS request RoutineControl to confirm if Extended

**(0x2E) by External Tester via UDS messages over DoIP.**

<span id="page-69-0"></span>**6.2.4 [STS\_DIAG\_00004] Utilization of Diagnostic service WriteDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service WriteDataByIdentifier (0x2E) by External Tester

5

— AUTOSAR CONFIDENTIAL —

Diagnostics module: - Service instances for service ReadDataByIdentifier and WriteDataByIdentifier

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 9** [Diagnostic Tester]

**Step 10** [Diagnostic Tester]

**Step 11** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Step 13** [Diagnostic Tester]

**Step 14** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

70 of 144

Session is active.

UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

UDS-Payload: 0x10 0x03

session timer timeout.

IndicationBit is set to TRUE. UDS-Service: TesterPresent UDS-Payload: 0x3E 0x80

Wait for time <t2> such that -

Diagnostic session timer timeout.

UDS-Service: RoutineControl UDS-Payload: 0x31 ...

via UDS messages over DoIP.

Diagnostic

STC\_DIAG\_00001

**ID** STS\_DIAG\_00004 **State** Draft

RS traceability will be added in next release

with DID <0x0001> are configured.

Session is active.

UDS-Service: DiagnosticSessionControl

AUTOSAR AP R19-11

Negative response received: Service Not Supported in Active Session (0x7F 0x31 0x7F (NRC)).

Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Positive response received (0x6E ...)

Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Both values should be equal.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

after successful write.

4 **Summary** This basic test tries to query the value of <int1> contained by [DIAGApp01] on [ECU1] over the AP

<int1> is read back using UDS service ReadDataByIdentifier (0x22).

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [DIAGApp01]

**Step 10** [Diagnostic Tester]

**Step 11** [Diagnostic Tester]

71 of 144

<var>.

type : Default(0x00)

UDS-Payload: 0x22 ...

Wait for invocation.

UDS-Service: WriteDataByIdentifier UDS-Payload: 0x2E ...

UDS-Service: ReadDataByIdentifier UDS-Payload: 0x22 ...

Wait for invocation.

Compare <var> and <int2> values.

Receive UDS response.

Send Routing Activation Response

UDS-Service: ReadDataByIdentifier

Send UDS Request to query value of <int1>:

Receive UDS response with value of <int1>.

Send UDS request to query value of <int1>

Send UDS Request to overwrite value of <int1> with <int2>

Receive UDS response with value of <int1> and store it in

— AUTOSAR CONFIDENTIAL —

Diagnostics Module. The UDS service ReadDataByIdentifier (0x22) is used and then the value of <int1> is overwritten by UDS service WriteDataByIdentifier (0x2E). Overwritten value of the variable

Implementation of method ShortTermAdjustment for DID <0x0001> is invoked.

DID data with desired shorttermadjustment.

Implementation of method FreezeCurrentState for DID <0x0001> is invoked.

DID data .

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Positive response received (0x6F ...). Payload of UDS response contains

Positive response received (0x6F ...). Payload of UDS response contains

<span id="page-71-0"></span>**6.2.5 [STS\_DIAG\_00005] Utilization of Diagnostic service InputOutputControl ByIdentifier (0x2F) by External Tester via UDS messages over DoIP.**

**Test Objective** Verification of correct behavior of Diagnostic service InputOutputControlByIdentifier (0x2F) by External

,ResettoDefault for InputOutputControlByIdentifier for DID <0x001>are available

values of the input for DID <0x0001> and verify the output as desired

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS Request for ShortTermAdjustment to value <x> for DID <0x0001> SID :0x2F ,InputOutputcontrolParameter = 0x03(ShortTermAdjustment) Payload : 0x2F 0x00 0x01 03 ...

Receive UDS response with desired ShortTermAdjustment

Send UDS Request to Freeze State of DID<0x001>

Receive UDS response with Current State Freezed.

5

— AUTOSAR CONFIDENTIAL —

SID :0x2F ,InputOutputcontrolParameter = 0x02(FreezeCurrentState) UDS-Payload: 0x2F ...

Diagnostics module: - Service instances for service InputOutputControlByIdentifier with DID <0x0001> are configured. - Methods ShortTermAdjustment , FreezeCurrentState ,ReturnControlToECU

ShortTermAdjustment/FreezeCurrentState/ResettoDefault/FreezeCurrentState for DID <0x001> contained by [DIAGApp01]on [ECU1] over the AP Diagnostics Module. This test tries to substitute

Tester via UDS messages over DoIP.

Diagnostic

SRS\_Diag\_04218

STC\_DIAG\_00001

**Summary** This basic test tries to send request for

type : Default(0x00)

Wait for invocation.

Wait for invocation.

Send Routing Activation Response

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

72 of 144

**Step 8** [Diagnostic Tester]

**Configuration Parameters**

**ID** STS\_DIAG\_00004 **State** Draft

Implementation of method

invoked.

ResetToDefault for DID <0x0001> is

Positive response received (0x6F ...). Payload of UDS response contains DID data reset to default .

4

<span id="page-72-0"></span>**6.2.6 [STS\_DIAG\_00006] Utilization of Diagnostic service ClearDTC (0x14) by**

**Test Objective** Verification of correct behavior of Diagnostic service ClearDTC (0x14) by External Tester via UDS

- Service instances for service Clear DTC(0x14) are configured.

**Step 9** [Diagnostic Tester]

**Step 10** [DIAGApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Configuration Parameters**

**Summary**

73 of 144

**Step 11** [Diagnostic Tester]

Send UDS request to ResetToDefault SID :0x2F ,InputOutputcontrolParameter =

**External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00006 **State** Draft

RS traceability will be added in next release

- GroupofDTC <gtc1> is configured.

Send Routing Activation Response

Payload : 0x14 0xFF 0xFF 0x33

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send Routing Activation Request (0x00005) with Activation

Send UDS request to clear GroupofDTC<gtc1> related to

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

0x01(ResetToDefault) UDS-Payload: 0x2F ...

Wait for invocation.

Receive UDS response

messages over DoIP.

STC\_DIAG\_00001

Diagnostics module:

type : Default(0x00)

event <e1> SID :0x14

Diagnostic

Check if requested

status of cleared DTC.

Check if DTC is available.

Positive response (0x59)with no available DTC is received

If length of requested UDS request is

Negative response received (0x7F

Group of DTC is not available,Send

Negative response received (0x7F

NRC-31 .

0x14 0x31...)

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

incorrect send NRC-13.

0x14 0x13...).

response.

4

Implementation of Service Clear DTC is invoked.

Send UDS request to read cleared GroupofDTC<gtc1>

Invoke implementation of Diagnostic Service Read DTC

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of service Clear DTC is invoked.Check

Prepare to start session change to extended session

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of service Clear DTC is invoked.Check if

— AUTOSAR CONFIDENTIAL —

Receive positive response for session change

**Step 4** [DIAGApp01]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [DIAGApp01]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

**Step 10** [DIAGApp01]

**Step 11** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Step 13** [DIAGApp01]

**Step 14** [DiagnosticTester]

**Step 15** [Diagnostic Tester]

**Step 16** [DIAGApp01]

74 of 144

**Step 17** [Diagnostic Tester]

Receive UDS response

related to event <e1>

Receive UDS response

Payload: 0x14 0xFF FF .

Length of requested request

Receive UDS response for Clear DTC.

Send UDS request for session change

SID :0x19 Payload : 0x19 ..

event <e1> SID :0x14

SID : 0x10

SID :0x10

event <e1> SID : 0x14

Payload: 0x10 0x03

Payload : 0x50 0x03

Payload: 0x14 0xFF 0xFF 0x35

requested DTC group is available.

Receive UDS response

AUTOSAR AP R19-11

GroupofDTC<gtc1> is present in the configured group of DTC. If yes, Send

Positive response received (0x54 ...). Payload of UDS response contains

Seed (2 bytes of random number)is generated successfully and response

Check if the received Key is equal to internally generated key ,if yes send

Positive response (0x67 ..) is received

positive response

is sent

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-74-0"></span>**6.2.7 [STS\_DIAG\_00007] Utilization of Diagnostic service SecurityAccess**

**Test Objective** Verification of correct behavior of Diagnostic service SecurityAccess (0x27) by External Tester via

**(0x27) by External Tester via UDS messages over DoIP.**

- Service instances for service Security access are configured

- Sub functions (SecurityAccessType) are configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS request to gain SecurityAccessType - 1

Implementation of method RequestSeed is invoked

5

— AUTOSAR CONFIDENTIAL —

Send Routing Activation Request (0x00005) with Activation

- Service instances for Service ReadDataByIdentifier with DID <0x0001> are configured.

access some secured parameters (DID <0x0001>)of an ECU. Tester first request for SEED, ECU responds with the SEED Value(random 2 byte number). Tester then generates the Key using the received SEED(Lower nibble of each byte masked with 0 ,Note that this could be OEM specific we are considering this as an example for demonstration) and send it to an ECU.ECU then verifies the key and grants access (Positive Response) .If Length of the request /sub function is not supported, then

**Summary** This basic test tries to get an access of an ECU using Diagnostic service Security Access and try to

**ID** STS\_DIAG\_00007 **State** Draft

UDS messages over DoIP.

Diagnostic

SRS\_Diag\_04005

STC\_DIAG\_00001

Diagnostics module:

ECU shall send NRC

type : Default(0x00)

Payload - 0x27 01 ..

Send Request to SendKey

Receive positive response.

Invoke method to verify received key

Payload : 0x27 0x02 ...

SID : 0x27

SID: 0x27

Send Routing Activation Response

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 2** [DIAGApp01]

**Step 4** [DIAGApp01]

**Step 6** [DIAGApp01]

75 of 144

**Step 7** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Configuration Parameters**

Provide value of <var1> as a

Positive response (0x62 0x00 0x01

Check the length of the UDS security request, if the length is not correct

Negative response received (0x7F

Check if the sub function

or not. If not send NRC-12

(SecurityAccessType -2) is supported

Negative response (0x7F 0x27 0x12)

response

send NRC-13

0x27 0x13 ...)

var1 )

4

Send Request to read a secured paramter <var1> using

**Step 8** [Diagnostic Tester]

**Step 9** [DIAGApp01]

**Step 10** [DiagnosticTester]

**Step 11** [Diagnostic Tester]

**Step 12** [DIAGApp01]

**Step 13** [Diagnostic Tester]

**Step 14** [Diagnostic Tester]

**Step 15** [DIAGApp01]

76 of 144

**Step 16** [Diagnostic Tester]

SID : 0x27

SID : 0x27

Payload - 0x27 01 ..

Receive UDS response

Payload - 0x27 02 ..

Receive UDS response

ReadDID Service SID : 0x22

Payload : 0x22 0x00 0x01

Invoke Service ReadDataByIdentifier

Send UDS request to gain SecurityAccessType -1

Implementation of Method - RequestSeed is invoked.

Send UDS request to gain SecurityAccessType - 2

Implementation of Method - RequestSeed is invoked.

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive UDS Service response

<span id="page-76-0"></span>**7 Test configuration and test steps for Logging and**

The Jenkins Server, running the job with the LT Tester, is connected via Ethernet to [ECU1] hosting the System Test Application [LTApp01] and [ECU2] hosting the System Test Application [LTApp02]. The LT Tester opens TCP connections on port 3490 and receives log messages from the LT module.

**Figure 7.1: Illustration of test setup for Logging and Tracing.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Tracing**

<span id="page-76-1"></span>**7.1 Test System**

77 of 144

<span id="page-76-2"></span>**7.1.1 Test configurations**

**Configuration ID** STC\_LT\_00001

**Description** Standard Jenkins server for LT test **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

Tester receives log messages every

The messages are received for all log levels in context with ID CTX1 and contain ECU ID ECU1, and Application ID APPID1.

Messages with log level Verbose are no longer received. Messages with lower log level are still coming in.

Messages with log level Debug are no longer received. Messages with lower

Messages with log level Info are no longer received. Messages with lower

Messages with log level Warn are no longer received. Messages with lower

Messages with log level Error are no longer received. Messages with lower

log level are still coming in.

log level are still coming in.

log level are still coming in.

log level are still coming in.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

0.5 seconds.

<span id="page-77-1"></span>**7.2.1 [STS\_LT\_00001] Receiving of log messages from LT module by external**

**Test Objective** Verification that all sent log messages from LT module are received by external Tester, that they carry

**Summary** The LT Tester has to connect to the LT module, which has to receive and forward the log messages

checked, whether the respective log messages disappear.

• Software components on [ECU1] are initialized. • Video Provider's default log level is set to Verbose.

**Test Steps Pass Criteria**

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

Send request to query change of [LTApp01] default log level

5

— AUTOSAR CONFIDENTIAL —

the correct attributes like Application ID and ECU ID, and that the remote control of the application's

from the Application Layer. First, log messages on all log levels with correct attributes are expected. Then the applications default log level is consecutively lowered to more restrictive values and it is

**Tester and remote control of application's default log level.**

default log level works.

Logging and Tracing

STC\_LT\_00001

**ID** STS\_LT\_00001 **State** Draft

RS traceability will be added in next release

- LT module in ECU1 is configured properly:

- [LTApp01] has LT Application ID APPID1. - Context ID for [LTApp01] is set to CTX1

**Pre-conditions** [LT Tester] is connected to [ECU1] via TCP socket on Port 3490.

**Post-conditions** TCP connection between [LT Tester] and [ECU1] is closed.

Receive log messages.

to Debug.

to Info.

to Warn.

to Error.

to Fatal.

- ECU ID for ECU1 is set to ECU1

<span id="page-77-0"></span>**7.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [LT Tester]

**Step 2** [LT Tester]

**Step 3** [LT Tester]

**Step 4** [LT Tester]

**Step 5** [LT Tester]

**Step 6** [LT Tester]

78 of 144

**Configuration Parameters**

No log messages are received.

Tester receives log messages every 0.5

The messages are received for all log levels in context with ID CTX1 and contain ECU ID ECU1, and Application ID

Messages from [ECU1] are still received

Tester additionally receives log messages

5

from ECU2 every 0.5 seconds.

seconds.

APPID1.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Client connected.

every 0.5 seconds.

4

<span id="page-78-0"></span>**7.2.2 [STS\_LT\_00002] Receiving of log messages from LT modules of several**

**Test Objective** Verification that all log messages from multiple ECUs are received and that they carry the correct

**Summary** The LT Tester has to connect to the LT modules on the different ECUs. These have to receive and

forward the log messages from the different applications in the Application Layers. First, log messages from [ECU1] on all log levels with correct attributes are expected. Then a connection to

[ECU2] is established and additional messages with correct attributes are expected.

Send request to query change of [LTApp01] default log level

attributes like Application ID and ECU ID. **ID** STS\_LT\_00002 **State** Draft

> - ECU ID for [ECU1] is set to ECU1 - [LTApp01] has LT Application ID APPID1. - Context ID for [LTApp01] is set to CTX1 - ECU ID for [ECU2] is set to ECU2 - [LTApp02] has LT Application ID APPID2. - Context ID for [LTApp02] is set to CTX2

**Pre-conditions** - LT Tester is connected to [ECU1] via TCP socket on Port 3490. - [LTApp01] default log level is set to Verbose. - [LTApp02] default log level is set to Verbose. **Post-conditions** TCP connections between Jenkins server and both ECUs are closed.

**Test Steps Pass Criteria**

Second LT Client connects to [ECU2] on Port 3490

5

— AUTOSAR CONFIDENTIAL —

Receive log messages.

Receive log messages

using TCP.

- LT modules in both ECUs are configured properly.

Logging and Tracing

**Trace to RS Criteria** RS traceability will be added in next release

STC\_LT\_00001

**Step 7** [LT Tester]

**ECUs.**

**Affected**

**Functional Cluster**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [LT Tester]

**Step 2** [LT Tester]

**Step 3** [LT Tester]

79 of 144

**Configuration Parameters**

to Off.

4 The additional messages are received for log level Verbose in context with ID CTX2 and contain ECU ID ECU2, and Application ID APPID2.

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

80 of 144

<span id="page-80-0"></span>**8 Test configuration and test steps for Persistency**

The Jenkins Server, running the job with the Persistency Tester is connected via Ethernet to ECU1 hosting the Persistency Test Application. The Persistency Tester is

The communication with the Persistency Test Application may take place over the Diagnostics functional cluster in form of diagnostic messages. The functionality of the Persistency Test Application described in the test steps may for example entirely be contained in routines that are implementation of subroutines of instances of the Diagnostic service RoutineControl. This service also provides a means to transport data

**Figure 8.1: Illustration of test setup for Persistency.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

from the Persistency Tester to the Persistency Test Application and vice versa.

<span id="page-80-1"></span>**8.1 Test System**

81 of 144

<span id="page-80-2"></span>**8.1.1 Test configurations**

**Configuration ID** STC\_PER\_00001

supposed to check the pass criteria.

**Description** Standard Jenkins server for Persistency test **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5

**Jenkins** Jenkins Server, 192.168.100.10

Originally written integer value is

And values of <intData> and <retInt

returned.

Data> are equal.

<span id="page-81-0"></span>**8.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

82 of 144

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Configuration Parameters**

<span id="page-81-1"></span>**8.2.1 [STS\_PER\_00001] Storing an integer in a key-value database.**

- File system contains an empty file for the key-value database.

**Summary** Integer data is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

**ID** STS\_PER\_00001 **State** Draft

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Retrieve integer from key-value database using the associated key and store it in variable <retIntData>.

<span id="page-81-2"></span>**8.2.2 [STS\_PER\_00002] Storing a float in a key-value database.**

- File system contains an empty file for the key-value database.

**Summary** Float data is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_PER\_00002 **State** Draft

[RS\_PER\_00003], [RS\_PER\_00010]

**Test Objective** Verification that float data can be stored in a key-value database and that it can be retrieved again,

**Post-conditions** TCP connection between Persistency Tester and ECU1 is closed.

[RS\_PER\_00003], [RS\_PER\_00010]

using the associated key.

Persistency

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

using the associated key.

Persistency

STC\_PER\_00001

**Test Objective** Verification, that integer data can be stored in a key-value database and that it can be retrieved again,

Originally written float value is

Originally written string value is

StringData> are equal.

And Values of <stringData> and <ret

returned.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

FloatData> are equal

And Values of <floatData> and <ret

returned.

4

- File for key-value database opened successfully and the file should be empty

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

using the associated key.

Persistency

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

83 of 144

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Configuration Parameters**

**Step 1** [PERApp01]

**Step 2** [PERApp01]

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store float <floatData> with associated key <floatKey> in

Retrieve float from key-value database using the associated

<span id="page-82-0"></span>**8.2.3 [STS\_PER\_00003] Storing a string in a key-value database.**

- File system contains an empty file for the key-value database.

**Summary** A string is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

— AUTOSAR CONFIDENTIAL —

**ID** STS\_PER\_00003 **State** Draft

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Retrieve string from key-value database using the associated key and store it in variable <retStringData>.

Store string <stringData> with associated key <stringKey> in

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

[RS\_PER\_00003], [RS\_PER\_00010]

**Test Objective** Verification that string data can be stored in a key-value database and that it can be retrieved again,

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

key and store it in variable <retFloatData>.

File opened successfully.

StringData> are equal.

retrieved.

Originally written string value is

And Values of <stringData> and <ret

<span id="page-83-0"></span>**8.2.4 [STS\_PER\_00004] Storing a string in a file.**

Persistency

STC\_PER\_00001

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

**ing it after reboot.**

Persistency

STC\_PER\_00001

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

84 of 144

<retStringData>.

again using the associated key.

[RS\_PER\_00001], [RS\_PER\_00002]

**ID** STS\_PER\_00005 **State** Draft

**Configuration Parameters**

**Test Objective** Verification that a string can be stored in a file and retrieved again, using a file stream.

**ID** STS\_PER\_00004 **State** Draft

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

Write string <stringData> to file via file stream.

**Test Steps Pass Criteria**

Retrieve string from file via file stream and store it in variable

<span id="page-83-1"></span>**8.2.5 [STS\_PER\_00005] Storing an integer in a key-value database and retriev-**

**Test Objective** Verification, that integer data can be stored in a key-value database and, after a reboot, retrieved

File system contains an empty file for the key-value database.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Summary** A string is stored in a file, using a file stream. It is then retrieved again from the file and the retrieved

- File stream successfully opened file and the file should be empty

[RS\_PER\_00004], [RS\_PER\_00010]

value is compared to the original one.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

Database file is opened.

returned.

Data> are equal.

Originally written integer value is

And Values of <intData> and <retInt

4 **Summary** Integer data is stored in a key-value database. A reboot is performed and the integer data is retrieved again from the database. The retrieved value is then compared to the original one.

- File for key-value database opened successfully and the file should be empty

<span id="page-84-0"></span>**8.2.6 [STS\_PER\_00006] Storing a string in a file and retrieving it after reboot.**

**Test Objective** Verification, that string data can be stored in a file and, after a reboot, retrieved again using a file

**Summary** String data is stored in a file using a file stream provided by the Persistency Functional Cluster. A

5

— AUTOSAR CONFIDENTIAL —

- File stream successfully opened file and the file should be empty

reboot is performed and the string data is retrieved again from the file. The retrieved value is then

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

Request reboot.

Open database.

stream.

Persistency

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

compared to the original one.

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

85 of 144

**Configuration Parameters**

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Wait until ECU1 has rebooted and PERApp01 is initialized.

Retrieve integer from key-value database using the associated key and store it in variable <retIntData>.

**ID** STS\_PER\_00006 **State** Draft

[RS\_PER\_00001], [RS\_PER\_00002], [RS\_PER\_00004]

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

File opened successfully.

StringData> are equal.

retrieved.

Originally written string value is

And Values of <stringData> and <ret

All storage requests are accepted

Storage request is denied.

with no errors.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

**Test Steps Pass Criteria**

Wait until ECU1 has rebooted and PERApp01 is initialized.

Retrieve string from file via file stream and store it in variable

<span id="page-85-0"></span>**8.2.7 [STS\_PER\_00007] Exceeding the maximum allowed limit for storage**

**Test Objective** Verification that application can't exceed the maximum limit assigned to it in persistent storage.

- File system contains an empty file for the key-value database. - A configured max storage limit (Persistency-Deployment.maximumAllowedSize) for the application of size <intMaxLimit>

copies shall exceed the maximum allowed limit of storage for the application. This last storage request

**Summary** Integer data is stored as multiple copies in a key-value database using a loop. At one step, the stored

**Pre-conditions** - Persistency tester is connected to ECU1. - Software components on ECU1 are initialized. - File for key-value database opened successfully and the file should be empty

— AUTOSAR CONFIDENTIAL —

**ID** STS\_PER\_00007 **State** Draft

shall be denied by Persistency cluster.

**Step 1** [PERApp01] Using a loop, store multiple copes of integer

**Step 2** [PERApp01] Try to store another integer in the same

**Post-conditions** TCP connection between Persistency Tester and ECU1 is closed.

**Test Steps Pass Criteria**

<intData> with associated key <intKey> in key-value database, till reaching the maximum allowed limit <int

Write string <stringData> to file via file stream.

**Step 1** [PERApp01]

**Step 2** [PERApp01]

**Step 5** [PERApp01]

**Step 6** [PERApp01]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

86 of 144

**Configuration Parameters**

**Step 3** [Persistency Tester]

**Step 4** [Persistency Tester]

Close file.

Open file.

<retStringData>.

Persistency

MaxLimit>

database.

[RS\_PER\_00011]

STC\_PER\_00001

Request reboot.

<span id="page-86-0"></span>**9 Test configuration and test steps for Identity and**

Identity and Access Management (IAM) requires each component to implement Policy Enforcement Point (PEP), which shall contact IAM to check access authorization of the

System Test specification targets to check the PEP for Communication Management

The Jenkins Server, running the job with the IAM Tester is connected via Ethernet to

The communication with the ITA may take place over the Diagnostics functional cluster

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Description** Standard Jenkins server for Identity and Access Management test

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

[ECU1] hosting the IAM Test Application (ITA).

The IAM Tester is supposed to check the pass criteria.

**Access Management**

<span id="page-86-1"></span>**9.1 Test System**

requesting application.

<span id="page-86-2"></span>**9.1.1 Test configurations**

**Configuration ID** STC\_IAM\_00001

in form of diagnostic messages.

(FT-CM).

87 of 144

**Figure 9.1: Illustration of test setup for Identity and Access Management.**

<span id="page-87-1"></span>**9.2.1 [STS\_IAM\_00001] Rejecting local service usage by an unauthorized appli-**

[RS\_IAM\_00001], [RS\_IAM\_00002], [RS\_IAM\_00007], [RS\_IAM\_00010], [RS\_IAM\_00012]

- [IAMApp01] offers and registers [IAMService01], [IAMService02], and [IAMService03] - [IAMApp02] is authorized to use [IAMService02] but not [IAMService01] and [IAMService03] - [IAMApp03] is authorized to use [IAMService03] but not [IAMService01] and [IAMService02]

- [IAMApp03] can successfully use [IAMService03] but fails to use [IAMService01] and [IAMService02]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Summary** - [IAMApp02] can successfully use [IAMService02] but fails to use [IAMService01] and [IAMService03]

5

— AUTOSAR CONFIDENTIAL —

**Test Objective** Verification that unauthorized applications are not allowed to use services offered by another

**ID** STS\_IAM\_00001 **State** Draft

Identity and Access Management

<span id="page-87-0"></span>**9.2 Test cases**

**cation**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

88 of 144

application.

STC\_IAM\_00001

Service discovery callback with a handle for [IAMService02] is received

Service discovery callback with a handle for [IAMService03] is received

by [IAMApp02].

by [IAMApp03].

Service is not available.

Service is not available.

Service is not available.

Service is not available.

4

<span id="page-88-0"></span>**9.2.2 [STS\_IAM\_00002] Rejecting events sent by an unauthorized application**

- [IAMApp01] offers and registers [IAMService01] and is authorized to send [Event11] and [Event12] - [IAMApp02] offers and registers [IAMService02] and is authorized to send [Event21] but not

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

- [ECU1] is in Machine State Parking. **Post-conditions** TCP connections between IAM Tester and [ECU1] is closed.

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

STC\_IAM\_00001

[Event22]

**Test Objective** Verification that unauthorized applications are not allowed to send events. **ID** STS\_IAM\_00002 **State** Draft

[RS\_IAM\_00002], [RS\_IAM\_00007], [RS\_IAM\_00012]

- [IAMApp03] is authorized to subscribe for [Event11] and [Event21]

5

— AUTOSAR CONFIDENTIAL —

**Pre-conditions** - IAM Tester is connected to [ECU1]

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

89 of 144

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

<span id="page-89-0"></span>**9.2.3 [STS\_IAM\_00003] Rejecting events if no application is authorized to re-**

5

— AUTOSAR CONFIDENTIAL —

- [IAMApp01] offers and registers [IAMService01] and is authorized to send [Event11] and [Event12] - [IAMApp02] offers and registers [IAMService02] and is authorized to send [Event21] but not

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that unauthorized applications are not allowed to receive events. **ID** STS\_IAM\_00003 **State** Draft

[RS\_IAM\_00002], [RS\_IAM\_00007], [RS\_IAM\_00012]

- [IAMApp03] is authorized to receive [Event11]

Identity and Access Management

- [IAMApp03] can successfully receive [Event11] from [IAMApp01] and [Event21] from [IAMApp02]

- [IAMApp03] fails to receive [Event12] from [IAMApp01] and [Event22] from [IAMApp02]

- [IAMApp02] can successfully send [Event21] but fails to send [Event22]

**Summary** - [IAMApp01] can successfully send [Event11] and [Event12]

**Post-conditions** TCP connections between IAM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving.

Offers service [IAMService02] with [Event21]

Subscribes for [Event11]

Subscribes for [Event21]

Sends [Event11]

Sends [Event22]

Sends [Event21]

Sends [Event12]

STC\_IAM\_00001

[Event22]

**Test Steps Pass Criteria**

Offers service [IAMService01] with [Event11] and [Event12]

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

90 of 144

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

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [IAMApp02] can successfully send [Event21] but fails to send [Event22] - [IAMApp03] can successfully receive [Event11] from [IAMApp01] - [IAMApp03] fails to subscribe for [Event12], [Event21] and [Event22]

**Summary** - [IAMApp01] can successfully send [Event11] and [Event12]

**Post-conditions** TCP connections between IAM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving.

Offers service [IAMService02] with [Event21]

Subscribes for [Event11]

Sends [Event11]

Sends [Event12]

Sends [Event21]

Sends [Event22]

**Test Steps Pass Criteria**

Offers service [IAMService01] with [Event11] and [Event12]

**Pre-conditions** - IAM Tester is connected to [ECU1]

**Main Test Execution**

**Step 1** [IAMApp01]

**Step 2** [IAMApp02]

**Step 3** [IAMApp03]

**Step 4** [IAMApp01]

**Step 5** [IAMApp01]

**Step 6** [IAMApp02]

**Step 7** [IAMApp02]

91 of 144

<span id="page-91-0"></span>**10 Test configuration and test steps for Update and**

The Update and Configuration Management (UCM) is responsible for update / installation / uninstallation of an Adaptive Application, an Adaptive platform itself and its underlying Operating System.There could be two use cases, Diagnostic use case and Over The Air (OTA)use case. The System Test Specification checks the functionalities

The Jenkins Server is running the job with the UCM Tester which is connected via

**Figure 10.1: Illustration of test setup for Update and Configuration Management.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Configuration Management**

provided by UCM irrespective of the use cases mentioned earlier.

**Description** Standard Jenkins server for Update and Configuration Management test

Ethernet to the [ECU1] which is hosting the UCM Test Application.

The UCM Tester is supposed to check the pass criteria.

<span id="page-91-1"></span>**10.1 Test System**

<span id="page-91-2"></span>**10.1.1 Test configurations**

92 of 144

**Configuration ID** STC\_UCM\_00001

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

Payload of response contains SW version and name from UCM.

Requested package is downloaded

successfully.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-92-1"></span>**10.2.1 [STS\_UCM\_00001] Check, if an update of a SW package is available.**

the SW package, if an update is available. **ID** STS\_UCM\_00001 **State** Draft

Update and Configuration Management

STC\_UCM\_00001

**Pre-conditions** - UCM Tester is connected to [ECU1].

and name from UCM

name from UCM

<UCM\_SWVersion>

and name from Backend system

<backend\_SWVersion\_List>

in the request.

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

— AUTOSAR CONFIDENTIAL —

Receive response from [UCMApp01] and store it in

Receive response from [UCMApp01] and store it in

**Test Objective** Verification to check that, an Update of a SW Package is available on backend system and download

[RS\_UCM\_00010], [RS\_UCM\_00002], [RS\_UCM\_00013], [RS\_UCM\_00014]

**Summary** - UCMApp01 queries UCM to check Current SW version/name, UCMApp01 then queries to the

backend system to check if any updated are available. If any updates are available, present the list of available SW packages to user. User then selects the required package and request UCMApp01 to

<span id="page-92-0"></span>**10.2 Test cases**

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

93 of 144

**Configuration Parameters**

Downloaded SW package list is populated successfully

If result == success

an update.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send an ACK message after successful initialization for performing

ACK from UCM after successful update of SW package

4

[RS\_UCM\_00011], [RS\_UCM\_00003], [RS\_UCM\_00023], [RS\_UCM\_00017], [RS\_UCM\_00030],

package. After successful update, UCMApp01 reads SW version/name to verify that SW package is

**Summary** - UCMApp01 has an Update available for a SW package. User selects to update the available SW

- SW Package is downloaded and available locally to be updated.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources.

Starts mechanism to initialize it for approval.

per Package manifest (SW Version and name)

Start mechanism to update a SW package.

Send request(Trigger from user) to update a SW package

Send request (user approval) to update a SW package as

Send a request to read progress status of an update.

5

— AUTOSAR CONFIDENTIAL —

updated succesfully.If update was not successful then present Failure to user.

Send a request to read list of downloaded SW Packages

Start mechanism to provide list of downloaded SW packages

<span id="page-93-0"></span>**10.2.2 [STS\_UCM\_00002] Update a SW package, on user request.**

**Test Objective** Verification that, a SW package is updated successfully on user request **ID** STS\_UCM\_00002 **State** Draft

- Software components on [ECU1] are initialized.

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Update and Configuration Management

[RS\_UCM\_00021]

STC\_UCM\_00001

**Pre-conditions** - UCM Tester is connected to [ECU1].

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

**Step 7** [UCMTester]:

94 of 144

transfer.

**Configuration Parameters**

4

Start mechanism to provide progress status of an update of

Receive response of successful update of the package.

Start mechanism to check SW Package dependencies.

Read value of Persistent data associated with the SW

Send request (user approval)to update a SW package as

per Package manifest (SW version and name)

Send request to read progress status of an Update.

Receive response of unsuccessful update of the SW

Read value of Persistent data associated with the SW

**Test Objective** Verification that, a SW package is installed successfully on user request. **ID** STS\_UCM\_00003 **State** Draft

Update and Configuration Management

<span id="page-94-0"></span>**10.2.3 [STS\_UCM\_00003] Installing a SW package on user approval.**

[RS\_UCM\_00011], [RS\_UCM\_00001], [RS\_UCM\_00013], [RS\_UCM\_00017]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to provide progress status of an update of

Start mechanism to update a SW package

Send request to Activate updated packages.

Receive response of successful Activation

**Step 8** [UCMApp01]:

**Step 9** [UCMTester]:

**Step 11** [UCMTester]:

**Step 12** [UCMApp01]:

**Step 13** [UCMTester]:

**Step 14** [UCMApp01]:

**Step 15** [UCMTester]:

**Step 16** [UCMApp01]:

**Step 17** [UCMTester]:

**Step 18** [UCMTester]:

**Step 19** [UCMTester]:

**Step 20** [UCMTester]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

95 of 144

package.

the SW package

package.

package.

STC\_UCM\_00001

- [UCMApp01] is configured. - [Diagnostic module] is configured.

SW package.

**Step 10** Repeat Steps 1 to 9, to update another SW package.

AUTOSAR AP R19-11

Current SW version/name should be equal to the SW version/name requested to be Updated

Persistent data is updated in kvs database by UCM as expected.

Persistent data is not updated in KVS

database by UCM

Result == success

ACK from UCM after successful installation of SW package

SW version/name received as response should be equal to the requested SW version to be installed.

Persistent data read is as expected .

4 **Summary** UCMApp01 has the SW package available which is to be installed. UCMTester sends user approval

package installation. **Pre-conditions** - UCM Tester is connected to [ECU1].

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMTester]:

**Step 7** [UCMApp01]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

96 of 144

transfer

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

**Test Objective** Verification that, a SW package is uninstalled successfully on user request. **ID** STS\_UCM\_00004 **State** Draft

[RS\_UCM\_00004], [RS\_UCM\_00005], [RS\_UCM\_00018]

**Summary** UCMApp01 has the information about the SW package to be uninstalled. UCMTester sends user

5

— AUTOSAR CONFIDENTIAL —

approval for uninstallation of a SW package to UCMApp01. UCMApp01 then queries UCM to perform

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Update and Configuration Management

STC\_UCM\_00001

- [UCMApp01] is configured. - [Diagnostic module] is configured.

SW package uninstallation.

<span id="page-95-0"></span>**10.2.4 [STS\_UCM\_00004] Uninstalling a SW package, on user request.**

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Package manifest (SW Version/name).

for installation of a SW package to UCMApp01. UCMApp01 then queries UCM to perform SW

ACK from UCM after successful uninstallation of SW package

NACK from UCM after unsuccessful installation of SW package

Persistent data should be deleted /

not available

4

- Software components on [ECU1] are initialized.

Start mechanism to uninstall a SW package.

Start mechanism to uninstall a SW package

installation on an adaptive Platform

Update and Configuration Management

**ID** STS\_UCM\_00005 **State** Draft

[RS\_UCM\_00008], [RS\_UCM\_00001], [RS\_UCM\_00023]

Response of unsuccessful installation of package

Read Persistent data associated with the uninstalled SW

<span id="page-96-0"></span>**10.2.5 [STS\_UCM\_00005] Rollback to previous version, after corrupted SW**

**Test Objective** Verification that, a SW package is rolled back to its previous version after corrupted SW package

**Summary** - UCMTester queries UCMApp01 to update a SW package .Update of SW package fails.UCM informs

5

— AUTOSAR CONFIDENTIAL —

UCMApp01 about the corruption. UCMApp01 then queries UCM to roll back to the previous working

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Response of successful uninstallation of package

**Test Steps Pass Criteria**

Send request (Trigger from user) to uninstall a SW package and Persistent data associated with the SW package as per

Send request (Trigger from user) to uninstall a SW package

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

**Pre-conditions** - UCM Tester is connected to [ECU1].

Package manifest.

as per package manifest

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

**Step 7** [UCMApp01]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

97 of 144

package

**package installation.**

STC\_UCM\_00001

SW version.

- [UCMApp01] is configured. - [Diagnostic module] is configured.

Installation status is received as

NACK for unsuccessful Rollback

ACK from UCM after successful

Failed

rollback.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to install a SW package as per Package

Send request to get SW package installation status.

Start mechanism to get Installation status of a requested

Send request to perform rollback to Previous SW version.

Send Request to rollback to previous SW package version.

<span id="page-97-0"></span>**10.2.6 [STS\_UCM\_00006] Read update history on an adaptive platform, on de-**

**Test Objective** Verification that, an update history of an adaptive platform is available and can be read, on demand.

5

— AUTOSAR CONFIDENTIAL —

Start mechanism to rollback to previous SW package

Start mechanism to rollback to Previous SW version

Receive response of unsuccessful Rollback

Receive response of successful Rollback

**ID** STS\_UCM\_00006 **State** Draft

Update and Configuration Management

STC\_UCM\_00001

[RS\_UCM\_00032]

Start mechanism to install a SW package.

Receive response of installation status.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

**Pre-conditions** - UCM Tester is connected to [ECU1].

manifest.

SW package.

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

**mand.**

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

98 of 144

ACK from UCM

NACK from UCM

available.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Response from [UCMApp01] regarding update history is received. Update history may contain

Response from [UCMApp01] regarding update history is not

information like-Update version ,Time stamp, Previous version ,AUTO updated ,User updated etc.

4

**Summary** - UCMApp01 queries UCM to read Update history, UCM checks if update history is available or not. If

available, it returns update information like last update time stamp, update on user approval/auto

- [UCMApp01] is configured. - [Diagnostic module] is configured.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Start mechanism to read Update history of the platform.

Send request to read update history of an adaptive platform.

Receive response from UCMApp01 with update history data.

Send request to read update history of an adaptive platform.

Start mechanism to read Update history of the platform.

Receive response from UCMApp01 with no history data.

**ID** STS\_UCM\_00007 **State** Draft

Update and Configuration Management

STC\_UCM\_00001

[RS\_UCM\_00019]

- [UCMApp01] is configured. - [UCMApp02] is configured. - [Diagnostic module] is configured. **Summary** - UCMApp01 starts data transfer of SW package 1.

<span id="page-98-0"></span>**10.2.7 [STS\_UCM\_00007]Data Transfer from Multiple clients,Simultaneously.**

**Test Objective** Verification to check that mutiple clients can perform data transfer of SW Packages ,simultaneously.

- UCMApp02 also starts data trasfer of SW Package 2, simultaneously.

- UCM allows UCMApp01 /UCMApp02 to perform data Trasnfer, simultaneously. 5

— AUTOSAR CONFIDENTIAL —

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

approved. **Pre-conditions** - UCM Tester is connected to [ECU1].

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

99 of 144

SWPackageList = SW Package 1

,SW Package 2

4

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to UCMApp01 to transfer SW Package 1

Start mechanism to prepare for accepting SW Package 1

Start mechanism to prepare for accepting SW Package 2

Send a request to get information about transferred SW

**ID** STS\_UCM\_00008 **State** Draft

[RS\_UCM\_00024], [RS\_UCM\_00026], [RS\_UCM\_00002]

Install/Update/Remove SW Package 2 ,simultaneously.

- Software components on [ECU1] are initialized.

- [ECU1] is in Machine State Parking.

UCMApp01 finishes Install/Update/Removal of SW package 1.

Update and Configuration Management

Receive response of list of SW Packages transferred to UCM

<span id="page-99-0"></span>**10.2.8 [STS\_UCM\_00008]Install/Update/Removal of SW Package from multiple**

**Summary** - UCMApp01 queries UCM to Install/Update/Remove SW Package 1, UCMApp02 also queries UCM to

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- UCM rejects Install/Update/Removal request from UCMApp02. UCMApp02 has to wait untill

**Test Objective** Verification to check that mutiple clients can perform Install/Update/Removal of SW packages,

Send request to UCMApp02 for data transfer of SW

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

**Pre-conditions** - UCM Tester is connected to [ECU1].

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp02]:

**Step 5** [UCMTester]:

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

100 of 144

Package 2

Package list

**Step 6** [UCMApp01/UCMApp02]:

**clients,sequentially.**

sequentially.

STC\_UCM\_00001

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [UCMApp01] is configured. - [UCMApp02] is configured. - [Diagnostic module] is configured.

Status = Reject

UCMState = Busy/READY

4

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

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

Package 2

SW Package 2

SW Package 2

Send a request to UCMApp02 to get current status of UCM

Receive response as UCM state .If State = Busy ,wait untill

Send request to UCMApp02 to Install/Update/Removal SW

Start mechanism to prepare for Install/Update/Removal of

Receive response as successful Install/Update/Removal of

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to provide current SW version

**Test Steps Pass Criteria**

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

**Step 15** [UCMTester]:

**Step 16** [UCMApp02]:

**Step 17** [UCMTester]:

101 of 144

<var1>.

UCMApp01.

UCMApp02

4

Start mechanism to send SW version of newly installed SW

Receive response as SW version of newly installed SW

**Test Objective** Verification to check that Install/Update operation from the client can be Cancelled.

[RS\_UCM\_00020], [RS\_UCM\_00002], [RS\_UCM\_00003]

**ID** STS\_UCM\_00009 **State** Draft

Update and Configuration Management

ongoing Install/Update of SW Package.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to read current version of the installed SW

Start mechanism to provide current version of SW Package.

Receive response of current SW version and store it in

Send a request to Install/Update SW Package 2

Start mechanism to Install/Update SW Package 2

Send a request to cancel ongoing Install/Update of SW

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

STC\_UCM\_00001

**Pre-conditions** - UCM Tester is connected to [ECU1].

Package.

<var1>.

Package 2

- [UCMApp01] is configured. - [Diagnostic module] is configured. **Summary** - UCMApp01 queries UCM to install/Update a SW Package 2.

<span id="page-101-0"></span>**10.2.9 [STS\_UCM\_00009]Cancel Install/Update operation of SW Package .**

- UCMApp01 later realises that there are some discrepancies, it issues Cancel request to cancel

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

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UCMApp01]:

**Step 6** [UCMTester]:

102 of 144

Package

Package

Send a request to read SW version

<var1> and <var2> are equal (New SW Package 2 Install/update is cancelled succesfully)

If result == success

an update.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send an ACK message after successful initialization for performing

4

<span id="page-102-0"></span>**10.2.10 [STS\_UCM\_00010] Update underlying Operating System, on user re-**

[RS\_UCM\_00011], [RS\_UCM\_00023], [RS\_UCM\_00030], [RS\_UCM\_00029]

**Summary** - UCMApp01 has an Update available for underlying Operating System. User selects to update the

available OS package. After successful update, UCMApp01 reads SW version/name to verify that OS

package is updated successfully. If update was not successful then present Failure to user.

**Test Objective** Verification that, underlying Operating System is updated successfully on user request

Prepare to cancel ongoing operation and send an ACK for

successful cancellation.

Send a request to read SW version.

Start mechanism to provide SW version.

Receive response of current SW version.

**ID** STS\_UCM\_00010 **State** Draft

- Software components on [ECU1] are initialized.

- OS Package is downloaded and available locally to be updated.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources.

Start mechanism to initialize it for approval.

Send request(Trigger from user) to update the OS package.

5

— AUTOSAR CONFIDENTIAL —

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Update and Configuration Management

STC\_UCM\_00001

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [UCMApp01] is configured. - [Diagnostic module] is configured.

**Step 7** [UCMApp01]:

**Step 8** [UCMTester]:

**Step 9** [UCMApp01]:

**Step 10** [UCMTester]:

**quest.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

103 of 144

**Step 1** [UCMTester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

transfer.

**Configuration Parameters**

4

Send request (user approval) to update the OS package as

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

**Test Objective** Verification that, Functional Cluster is updated successfully on user request **ID** STS\_UCM\_00011 **State** Draft

Update and Configuration Management

Start mechanism to check OS Package dependencies.

Send request (user approval) to update OS package as per

Start mechanism to provide progress status of an update of

<span id="page-103-0"></span>**10.2.11 [STS\_UCM\_00011] Update Adaptive Platform's Functional Clusters, on**

[RS\_UCM\_00011], [RS\_UCM\_00023], [RS\_UCM\_00030], [RS\_UCM\_00028]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

**Affected Functional Cluster**

**Trace to RS Criteria**

104 of 144

**Reference to Test Environment**

the OS package

STC\_UCM\_00001

package.

**user request.**

OS package.

AUTOSAR AP R19-11

Current SW version/name should be equal to the SW version/name requested to be Updated

ACK from UCM after successful update of OS package

If result == success

an update.

Send an ACK message after successful initialization for performing

Current SW version/name should be equal to the SW version/name requested to be Updated

ACK from UCM after successful update of SW package

4

package with Functional Cluster component. After successful update, UCMApp01 reads SW version/name to verify that SW package is updated successfully. If update was not successful then

**Summary** - UCMApp01 has an Update available for Functional Cluster. User selects to update the available

- SW Package is downloaded and available locally to be updated.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources.

Send request(Trigger from user) to update the SW package

Send request (user approval) to update the SW package as

- [UCMApp01] is configured. - [Diagnostic module] is configured.

present Failure to user.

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

Send request to Activate updated SW package.

Receive response of successful Activation

Package manifest (SW version and name)

Start mechanism to check SW Package dependencies.

Send request (user approval) to update SW package as per

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Pre-conditions** - UCM Tester is connected to [ECU1].

**Configuration Parameters**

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

**Step 10** [UCMTester]:

**Step 11** [UCMApp01]:

**Step 12** [UCMTester]:

**Step 13** [UCMTester]:

105 of 144

SW package.

transfer.

4

<span id="page-105-0"></span>**10.2.12 [STS\_UCM\_00012] Validate SW manifest and report invalid SW manifest**

**Test Objective** Verification that, SW manifest received during a SW update is consistent. If it is found to be inconsitent

**Summary** - Downloaded SW packages are available locally (with some discrepencies in the SW manifest). When

- SW Packages SW1 and SW2 is downloaded and available locally to be updated.

5

— AUTOSAR CONFIDENTIAL —

manifest. If there are discrepencies then it should report invalid manifest.

UCM receives a command to install the SW package, UCM first checks consistency of the SW

- SW1 is a SW package with consistent manifest, SW2 is a SW package with an inconsistent manifest.

If result == success

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to update the SW package

Send request to read progress status of an Update.

Receive response of unsuccessful update of the SW

Start mechanism to provide progress status of an update of

**Step 14** [UCMApp01]:

**Step 15** [UCMTester]:

**Step 16** [UCMTester]:

**Step 17** [UCMTester]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

106 of 144

**Step 1** [UCM Tester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

transfer.

**Configuration Parameters**

the SW package

package.

**if found inconsistent.**

[RS\_UCM\_00012]

STC\_UCM\_00001

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [UCMApp01] is configured. - [Diagnostic module] is configured.

then it should report manifest error.

Update and Configuration Management

**ID** STS\_UCM\_00012 **State** Draft

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to check availability of the resources for data

Send request(trigger from user) to update the SW package.

Start mechanism to check availability of resources.

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Send an ACK message after successful initialization for performing

Current SW version/name should be equal to the SW version/name requested to be updated.

Inconsistent manifest error is

reported by UCM.

an update.

4

Start mechanism to initialize it for approval.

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

<span id="page-106-0"></span>**10.2.13 [STS\_UCM\_00013] Install/Update authenticated SW package.**

**ID** STS\_UCM\_00013 **State** Draft

Update and Configuration Management

**Test Objective** Verification that, the SW package being installed/updated is from an authenticated source.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

107 of 144

SW2.

updated to UCM.

be discarded.

[RS\_UCM\_00006]

STC\_UCM\_00001

- [UCMApp01] is configured. - [Diagnostic module] is configured.

SW1.

updated to UCM.

the SW package SW1.

If result = = success.

ACK from UCM of successful authentication of the SW package.

ACK of successful update/install of

NACK for signature authentication

the SW package.

failure.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4 **Summary** - SW package to be updated/installed is available locally. If the signature of the SW package does not

- SW Package SW1 with valid signature, SW package SW2 with invalid signature are downloaded and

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

— AUTOSAR CONFIDENTIAL —

**Pre-conditions** - UCM Tester is connected to [ECU1].

data transfer.

installed/updated to UCM.

installed/updated to UCM.

**Main Test Execution**

**Step 1** [UCM Tester]:

**Step 2** [UCMApp01]:

**Step 3** [UCMTester]:

**Step 4** [UCMApp01]:

**Step 5** [UCMTester]:

**Step 6** [UCMApp01]:

**Step 7** [UCMTester]:

**Step 8** [UCMApp01]:

108 of 144

<span id="page-108-0"></span>**11 Test configuration and test steps for E2E**

**Figure 11.1: Illustration of test setup for STC-E2E-00001.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Description** Nominal AP Apps for E2E Protection + Corrupting App Intervention

**Protection**

**Configuration ID** STC\_E2E\_00001

**Configuration ID** STC\_E2E\_00002

109 of 144

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-108-2"></span>**11.1.1 Test configurations E2E Protection**

**Description** Nominal AP Apps for E2E Protection **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-108-1"></span>**11.1 Test System**

**Figure 11.2: Illustration of test setup for STC-E2E-00002.**

The Jenkins Server, running the job with the E2E protection test ([E2E Tester]) is con-

The communication between [E2E Tester] and the applications on ECU may take place

**Test Objective** To verify that the E2E protection is done properly between applications in adaptive platforms

- [E2EService01]: Offered by [E2EApp01], requested by [E2EApp02].

5

— AUTOSAR CONFIDENTIAL —

- <Data1> is protected by E2E, sent by [E2EApp01] and received by [E2EApp02].

- The existing communication services comprise the following (service & data names are arbitrary):

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

over the Diagnostics functional cluster in form of diagnostic messages.

<span id="page-109-1"></span>**11.2.1 [STS\_E2E\_00001] E2E Protection from AP to AP**

**ID** STS\_E2E\_00001 **State** Draft

**Trace to RS Criteria** [RS\_E2E\_08539], [RS\_E2E\_08541], [RS\_E2E\_08543]

- Event based communication.

STC\_E2E\_00001

nected via Ethernet to [ECU1] and [ECU2].

Safety

<span id="page-109-0"></span>**11.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

110 of 144

**Cluster**

The [E2E Tester] is supposed to collect the results.

[E2EApp02] reads ProfileCheckStatus = Ok

[E2EApp02] receives correct value of

ProfileCheckStatus is always = Ok <Data1> is always received with correct

<Data1>

values

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4 **Summary** [E2EService01] is offered by [E2EApp01] on ECU1 and is requested by [E2EApp02] on ECU2.

- [E2EApp01] and [E2EApp02] are shut down according to Machine State.

**Pre-conditions** - [E2E Tester] is connected to both ECUs.

**Post-conditions** E2E Tester is disconnected to both ECUs.

started up.

values.

**Step 7** Repeat setp4 to step6 for 10 times.

from Execution Manager.

Offer service [E2EService01].

Execute Update for <Data1>.

(Note that not all test steps are represented exactly.)

Request service [E2EService01].

Send E2E protected <Data1> with arbitrary

Call GetProfileCheckStatus() for <Data1>.

Every time length of <Data1> is changed. One of 10 times has 4 kbyte length of <Data1>.

The following sequence diagram shows the schematic operation of STS\_E2E\_00001.

— AUTOSAR CONFIDENTIAL —

**Main Test Execution**

**Step 1** [E2E Tester]

**Step 2** [E2EApp01]

**Step 3** [E2EApp02]

**Step 4** [E2EApp01]

**Step 5** [E2EApp02]

**Step 6** [E2EApp02]

111 of 144

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request for change of Machine State to Driving

Machine State for ECU1 and ECU2 are changed to Driving, and [E2EApp01] and [E2EApp02] are

[E2EApp01] sends <Data1> to [E2EApp02] and the communication has no E2E errors.

**Figure 11.3: Sequence diagram of STS\_E2E\_00001.**

<span id="page-111-0"></span>**11.2.2 [STS\_E2E\_00002] Corrupting App Affecting Communication**

**Trace to RS Criteria** [RS\_E2E\_08529], [RS\_E2E\_08534], [RS\_E2E\_08545], [RS\_E2E\_08548]

**ID** STS\_E2E\_00002 **State** Draft

Safety

STC\_E2E\_00002

**Affected Functional**

**Reference to Test Environment**

**Cluster**

112 of 144

**Test Objective** To verify that the Corrupting App to simulate a corrupted communication is detected by E2E

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

Send the same communication data as <Data1> sent by [E2EApp01], but it has corrupted data.

5

— AUTOSAR CONFIDENTIAL —

corrupted data.

**Pre-conditions** - [E2E Tester] is connected to both ECUs.

**Post-conditions** E2E Tester is disconnected to both ECUs.

started up.

values.

from Execution Manager.

Offer service [E2EService01].

<Data1> • Call GetSMState()

Request service [E2EService01].

- <Data1> is protected by E2E, sent by [E2EApp01] and received by [E2EApp02].

- The existing communication services comprise the following (service & data names are arbitrary):

- [E2EDataCorrupter01] to send <Data1>, with similar message format as sent by [E2EApp01]

[E2EDataCorrupter01] sends the same communication data sent by [E2EApp01], but it has

[E2EApp02]

[E2EApp02]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• reads ProfileCheckStatus = Ok

• reads ProfileCheckStatus = Error

• reads SMState = Valid

(CRC error) • reads SMState = Valid

- maxDeltaCounter is set to 5. - windowSize is set to 2. - minOkStateInit is set to 1. - maxErrorStateInit is set to 1. - minOkStateValid is set to 1. - maxErrorStateValid is set to 1. - minOkStateInvalid is set to 1. - maxErrorStateInvalid is set to 1. - Event based communication.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [E2E Tester]

**Step 2** [E2EApp01]

**Step 3** [E2EApp02]

**Step 4** [E2EApp01]

**Step 5** [E2EApp02]

113 of 144

**Step 6** [E2EDataCorrupter01]

• reads ProfileCheckStatus = Error

• reads ProfileCheckStatus = Ok

[E2EApp02]

[E2EApp02]

[E2EApp02]

(CRC error)

• reads SMState = Invalid

• reads SMState = Valid

• reads ProfileCheckStatus = WrongSequence • reads SMState = Valid

4

The following sequence diagram shows the schematic operation of STS\_E2E\_00002.

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send the same communication data as <Data1> sent by [E2EApp01], but it has corrupted data

Send E2E protected <Data1> with arbitrary

(The Counter value which added maxDeltaCounter or more should be set.)

(Note that not all test steps are represented exactly.)

Send the same communication data as <Data1> sent by [E2EApp01], but it has the corrupted Counter field and the recalculated CRC field for

**Step 7** [E2EDataCorrupter01]

**Step 9** [E2EDataCorrupter01]

**Step 8** [E2EApp01]

114 of 144

again.

values.

<Data1>.

**Figure 11.4: Sequence diagram of STS\_E2E\_00002.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

115 of 144

<span id="page-115-0"></span>**12 Test configuration and test steps for Time**

**Figure 12.1: Illustration of test setup for Time Synchronization.**

The Jenkins Server, running the job with the Time Synchronization test ([TS Tester]) is connected via Ethernet to [ECU1] hosting the System Test Application [TSApp01] and

The communication between [TS Tester] and the applications on ECU may take place

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

over the Diagnostics functional cluster in form of diagnostic messages.

[ECU2] hosting the System Test Application [TSApp02].

The [TS Tester] is supposed to collect the results.

116 of 144

**Description** Standard Jenkins server for Time Synchronization test

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

**Synchronization**

<span id="page-115-1"></span>**12.1 Test System**

<span id="page-115-2"></span>**12.1.1 Test configurations**

**Configuration ID** STC\_TS\_00001

The Offset Slave TB on [ECU1] is found

Rate deviation is got successfully.

Time Base Status is got successfully.

The getType is Offset Slave TB.

successfully.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-116-0"></span>**12.2 Test cases**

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

117 of 144

**Configuration Parameters**

**Cluster**

<span id="page-116-1"></span>**12.2.1 [STS\_TS\_00001] Check APIs of Offset Slave TimeBase (TB)**

**Trace to RS Criteria** [RS\_TS\_00001], [RS\_TS\_00005], [RS\_TS\_00012], [RS\_TS\_00013], [RS\_TS\_00017],

- [ECU1] has a Offset Slave TB and a Synchronized Slave TB. - [ECU2] has a Offset Master TB and a Synchronized Master TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Mater TB on [ECU2].

**Test Objective** Verification that whether APIs of a Offset Slave TB can be used correctly.

**ID** STS\_TS\_00001 **State** Draft

[RS\_TS\_00021], [RS\_TS\_00026]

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

— AUTOSAR CONFIDENTIAL —

Set Offset value of the Offset Slave TB on

Request for change of Machine State to Driving

Machine State for [ECU1] is changed to Driving,

- [TSApp01] is shut down according to Machine State.

Time Synchronization

STC\_TS\_00001

**Pre-conditions** - [TS Tester] is connected to [ECU1].

**Post-conditions** [TS Tester] is disconnected to [ECU1].

[ECU1].

[ECU1].

[ECU1].

Offset value is the value set in Step 7.

Current time is got successfully.

Current time is the specified time.

4

Get Offset value of the Offset Slave TB on

Get current time of the Offset Slave TB on

Start the timer of the Offset Slave TB on [ECU1] so that the timer will expire at the specified time.

When time-up is notified. Get current time of the

<span id="page-117-0"></span>**12.2.2 [STS\_TS\_00002] TimeSynchronization of applications between ECUs.**

**Test Objective** Verification that synchronization between the application on [ECU1] and [ECU2] can correctly be

- [ECU1] has a Offset Slave TimeBase(TB) and a Synchronized Slave TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The existing communication services comprise the following (service & data names are arbitrary):

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Mater TB on [ECU2].

• [TSService01]: Offered by [TSApp01], requested by [TSApp02]. • [TSService01]: [TSApp01] send a synchronization time to [TSApp02].

- [TSApp01] and [TSApp02] are shut down according to Machine State.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

Offset Slave TB on [ECU1].

**ID** STS\_TS\_00002 **State** Draft

- [ECU1] is synced by [ECU2]. - [ECU2] is Global Time Master.

- Event based communication.

**Summary** Verification that [TSApp01] and [TSApp02] can be synchronized.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Time Synchronization

STC\_TS\_00001

**Pre-conditions** - [TS Tester] is connected to both ECUs.

**Post-conditions** [TS Tester] is disconnected to both ECUs.

**Trace to RS Criteria** [RS\_TS\_00005], [RS\_TS\_00020], [RS\_TS\_00026]

**Step 8** [TSApp01]

**Step 9** [TSApp01]

**Step 10** [TSApp01]

**Step 11** [TSApp01]

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

118 of 144

**Configuration Parameters**

**Cluster**

[ECU1].

[ECU1].

done.

The Offset Slave TB on [ECU1] is found

The Offset Master TB on [ECU2] is found

Both current times are almost same.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

— AUTOSAR CONFIDENTIAL —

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

119 of 144

[ECU1].

sync then.

[TSApp01].

[ECU2].

time.

**Step 15** [TSApp01][TSApp02]

**Step 16** [TSApp01][TSApp02]

time.

**Figure 12.2: Sequence diagram of STS\_TS\_00002. [e.g] TSApp01 and TSApp02 sync at**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**7:05.**

120 of 144

The Offset Master TB on [ECU2] is found

The Synch Master TB on [ECU2] is found

The getType is Offset Master TB.

Offset value is the value set in Step 5.

Current time is approximately that Offset value got in Step 6 added time value got in

Current time is got successfully.

successfully.

successfully.

Step 7.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-120-0"></span>**12.2.3 [STS\_TS\_00003] Check APIs of Offset Master TimeBase (TB) which do**

**Test Objective** Verification that whether APIs of Offset Master TB can be used correctly.

**Trace to RS Criteria** [RS\_TS\_00001], [RS\_TS\_00005], [RS\_TS\_00012], [RS\_TS\_00013], [RS\_TS\_00017],

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

**Summary** Test case 3 calls APIs of Offset Master TB on [ECU2] and confirms whether it works properly.

- The Offset Master TB on [ECU2] depend on the Synchronized Master TB on [ECU2].

The test scope is APIs which impact only Offset Master TB on [ECU2], do not impact Sync Master

**ID** STS\_TS\_00003 **State** Draft

- [ECU2] is Global Time Master.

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

— AUTOSAR CONFIDENTIAL —

Request for change of Machine State to Driving

Machine State for [ECU2] is changed to Driving,

- [TSApp02] is shut down according to Machine State.

Time Synchronization

[RS\_TS\_00026]

STC\_TS\_00001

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

121 of 144

**Configuration Parameters**

**Cluster**

Current time is the specified time.

The Offset Master TB on [ECU2] is found

The Synch Master TB on [ECU2] is found

successfully.

successfully.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

<span id="page-121-0"></span>**12.2.4 [STS\_TS\_00004] Check APIs of Offset Master TB which impact Sync**

**Test Objective** Verification that APIs of Offset Master TB which impact Sync Master TB work properly and APIs of

Start the timer of the Offset Master TB on [ECU2], so that the timer will expire at the

When time-up is notified. Get current time of the

Time Base Status of Offset Master TB work properly.

**Trace to RS Criteria** [RS\_TS\_00010], [RS\_TS\_00014], [RS\_TS\_00015], [RS\_TS\_00018], [RS\_TS\_00021],

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

**Summary** Set rate correction of Offset Master TB and confirm it is reflected by the value of rate deviation of

Get Time Base Status by calling API and confirm that It is got successfully.

5

— AUTOSAR CONFIDENTIAL —

- The Offset Master TB on [ECU2] depend on the Synchronized Master TB on [ECU2].

Set Global time of Offset Master TB and confirm it is reflected by Offset Master TB and Sync

Set User data of Offset Master TB and confirm it is reflected by Offset Master TB and Sync Master

specified time.

Offset Master TB on [ECU2].

**ID** STS\_TS\_00004 **State** Draft

- [ECU2] is Global Time Master.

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

Time Synchronization

[RS\_TS\_00026]

STC\_TS\_00001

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

122 of 144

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

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

— AUTOSAR CONFIDENTIAL —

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

123 of 144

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

<span id="page-123-0"></span>**12.2.5 [STS\_TS\_00005] Check APIs of Offset Master TB which impact Offset**

- [ECU1] has a Offset Slave TimeBase(TB) and a Synchronized Slave TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The existing communication services comprise the following (service & data names are arbitrary):

Set Global time of Offset Master TB and confirm it is reflected by Offset Master TB on [ECU2] and

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Master TB on [ECU2].

• [TSService01]: Offered by [TSApp02], requested by [TSApp01].

**Summary** Set User data of Offset Master TB and confirm it is reflected by Offset Master TB on [ECU2] and

- [TSApp01] and [TSApp02] are shut down according to Machine State.

5

— AUTOSAR CONFIDENTIAL —

• [TSService01]: [TSApp02] send a global time and user data to [TSApp01].

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

Get Time Leap of the Time Base Status of the

Get Time Base Status of the Sync Master on

Get User Data of the Time Base Status of the

**Test Objective** Verification that APIs of setting Global Time and User data work properly.

**Trace to RS Criteria** [RS\_TS\_00007], [RS\_TS\_00010], [RS\_TS\_00011], [RS\_TS\_00015], [RS\_TS\_00021],

**ID** STS\_TS\_00005 **State** Draft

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

STC\_TS\_00001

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

124 of 144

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

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

5

— AUTOSAR CONFIDENTIAL —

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

125 of 144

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

Current time is approximately the value set in

Current time is approximately the value set in

Both current times are almost same.

step 16.

step 16.

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Set a Global time of the Offset Master TB by API

Get current time of the Offset Master TB on

The set Global time is sent to [TSApp01].

Get current time of the Offset Slave TB on

Receive a set global time from [TSApp02] and wait until Global Time on [ECU1] has been

of <UpdateTime>.

[ECU2].

updated.

[ECU1].

**Step 16** [TSApp02]

**Step 17** [TSApp02]

**Step 18** [TSApp02]

**Step 19** [TSApp01]

**Step 20** [TSApp01]

126 of 144

**Figure 12.3: Sequence diagram of STS\_TS\_00005.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

127 of 144

<span id="page-127-0"></span>**13 Test configuration and test steps for Security**

Security Management is responsible for aspects related to Secure Communication and

The purpose of Secure Communication is to ensure message confidentiality, integrity and authentication. These capabilities are offered as a library to facilitate reusability.

Protected Runtime Environment ensures inter-process separation (spatial, time and

System Tests target to check successful communication of messages using secure

Jenkins Server, running the job with Security Tester is connected via Ethernet to

[ECU1] sends the data to [ECU2]. Man-in-middle attack is performed through Jenkins

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

resource) and protection against memory corruption attacks.

channels, irrespective of underlying libraries and cypher suites.

[ECU1] hosting the Security Test Application (STA) and [ECU2].

The Security Tester is supposed to check pass criteria.

**Management**

Protected Runtime Environment.

<span id="page-127-2"></span>**13.1.1 Test configurations**

Server.

128 of 144

**Configuration ID** STC\_SEC\_00001

**Description** Standard Jenkins server for Security test **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-127-1"></span>**13.1 Test System**

**Figure 13.1: Illustration of test setup for Security Management.**

**Test Objective** Verification that the messages from only authentic source are considered and replay attacks are

[RS\_SEC\_04001], [RS\_SEC\_04002], [RS\_SEC\_04003], [RS\_SEC\_04004]

- Secure channels and cypher suites are peoperly configured in the manifest. - Secure channel configurations for the applications are provided by manifests.

- Messages are securely transferred from sender [ECU1] to the receiver [ECU2]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-128-0"></span>**13.2 Test cases for Secure Communication**

**ID** STS\_SEC\_00001 **State** Draft

- Messages are successfully authenticated and verified

- Any replay attacks are unsuccessful

<span id="page-128-1"></span>**13.2.1 [STS\_SEC\_00001] Message authentication**

prevented.

Security

**Summary** This test case aims to verify that

STC\_SEC\_00001

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

129 of 144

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

<span id="page-129-0"></span>**13.2.2 [STS\_SEC\_00002] Message confidentiality and integrity**

- Messages are successfully authenticated and verified - Decryption and tempering of message is unsuccessful

**Post-conditions** TCP connections between Security Tester and [ECU1] and [ECU2] is closed.

- Software components on [ECU1] and [ECU2] are initialized

**ID** STS\_SEC\_00002 **State** Draft

**Test Objective** Verification that only authorized source can decrypt a message and the message integrity is

[RS\_SEC\_04001], [RS\_SEC\_04002], [RS\_SEC\_04003], [RS\_SEC\_04004]

- Secure channels and cypher suites are peoperly configured in the manifest. - Secure channel configurations for the applications are provided by manifests.

- Messages are securely transferred from sender [ECU1] to the receiver [ECU2]

- Secure channel between [SECApp01] on [ECU1] and [SECApp02] on [ECU2] exists - [ATTACKER] is configured on Jenkins to listen to the same port as [SECApp02]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Receive message and try to authenticate

Receive message and try to authenticate

**Pre-conditions** - Security Tester is connected to [ECU1] and [ECU2]

channel to [SECApp02]

[SECApp02]

maintained.

STC\_SEC\_00001

**Pre-conditions** - Security Tester is connected to [ECU1] and [ECU2]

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

130 of 144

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

**Test Steps Pass Criteria**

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

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

131 of 144

[TESTER]

[TESTER]

[SECApp02]

<span id="page-131-0"></span>**14 Test configuration and test steps for Network**

The Jenkins Server, running the job with the Network Management test [NM TESTER] is connected via Ethernet to [ECU1] hosting the NM Test Application [NMApp01], [ECU2] hosting the NM Test Application [NMApp02] and [ECU3] hosting the NM Test

The [NM Tester] is supposed to collect the results by checking multicast messages.

place over the Diagnostics functional cluster in form of diagnostic messages.

The communication between [NM Tester] and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Management**

<span id="page-131-2"></span>**14.1.1 Test configurations NM**

**Configuration ID** STC\_NM\_00001

**Configuration ID** STC\_NM\_00002

Application [NMApp03].

132 of 144

**Description** Scenario 1 - All ECUs are in the same NM Cluster

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Description** Scenario 2 - only ECU2 is in the NM cluster **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**ECU 3** Raspberry Pi, 192.168.100.3 **Jenkins** Jenkins Server, 192.168.100.10

**ECU 3** Raspberry Pi, 192.168.100.3 **Jenkins** Jenkins Server, 192.168.100.10

<span id="page-131-1"></span>**14.1 Test System**

**Figure 14.1: Illustration of test setup for Network Management**

<span id="page-132-1"></span>**14.2.1 [STS\_NM\_00001] Basic Network Management functionality of ECUs in**

**Test Objective** To verify that the Basic Network Management functionality of ECUs in same NM Cluster works.

[ECU2] sends multicast NM messages periodically which is received by [ECU1] and [ECU3]

[ECU1] and [ECU3] does not receive NM messages for a time <t> and [ECU1] becomes inactive.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_NM\_00001 **State** Draft

NM configuration parameters are configured

Machine state of [ECU2] is changed to Driving.

and due to this [ECU1] and [ECU3] become active.

Network transitions its modes as per configured timeouts.

Network change its mode from Bus sleep mode to Network Mode. [ECU2] stops sending NM messages and becomes inactive.

5

— AUTOSAR CONFIDENTIAL —

<span id="page-132-0"></span>**14.2 Test cases Network Management**

**same NM Cluster.**

NM

**Trace to RS Criteria** [RS\_Nm\_00047], [RS\_Nm\_00048]

STC\_NM\_00001

**Summary** Initially all three ECUs are in inactive state.

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

133 of 144

**Cluster**

4

**Pre-conditions** - [NM Tester] is connected to all ECUs.

**Main Test Execution**

**Step 1** [NM TESTER]

**Step 2** [NMApp02]

**Step 3** [NM TESTER]

**Step 4** [NM TESTER]

**Step 5** [NM TESTER]

**Step 5** [NMApp02]

**Step 6** [NM TESTER]

**Step 7** [NM TESTER]

**Step 8** [NM TESTER]

**Affected Functional**

**Cluster**

134 of 144

expired

message.

ECUs are still awake

Check NM multicast messages.

**in same partial network Cluster.**

Cluster works.

NM

- All ECUs are in Machine State Parking.

**Post-conditions** TCP connections between [NM Tester] and all ECUs are closed.

Request NM to send multicast messages.

Check NM multicast messages

- Applications are shut down according to Machine State.

**Test Steps Pass Criteria**

Request the change of Machine State to Driving for ECU2.

Check NM multicast messages after <Repeat Message timer>

Check NM multicast messages after <NM-timeout timer> if all

Indicate NM to release the network to stop sending multicast

Check NM multicast messages after NM Timout timer <t>

Check NM multicast messages after wait bus sleep timer <t>

<span id="page-133-0"></span>**14.2.2 [STS\_NM\_00002] Basic Network Management functionality of ECUs not**

**Test Objective** To verify that the Basic Network Management functionality of ECUs not in same partial network

5

— AUTOSAR CONFIDENTIAL —

**ID** STS\_NM\_00002 **State** Draft

AUTOSAR AP R19-11

Machine State for ECU2 is changed to Driving.

Multicast messages are received with source node ID of [ECU2] with logical network information bit set to 1. [ECU1] and [ECU3] become

Network enters into Network Mode (Repeat Message

Network enters into Network Mode (Normal Operation

Multicast messages are received with source node ID

[ECU1] and [ECU3] are

Multicast messages are not received with source node ID of [ECU2] and Network goes to Ready Sleep state

Network goes to Prepare Bus

Network goes to Bus sleep

awake.

State).

State).

of [ECU2]

sleep Mode.

Mode.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

awake.

4

it and due to this [ECU1] becomes active while [ECU3] remains inactive. Network change its mode from Bus sleep mode to Network Mode. [ECU2] stops sending NM messages and becomes inactive.

Network transitions its modes as per configured timeouts.

- Applications are shut down according to Machine State.

**Test Steps Pass Criteria**

Request the change of Machine State to Driving for ECU2.

Check NM multicast messages after <Repeat Message timer>

Check NM multicast messages after <NM-timeout timer> if

Indicate NM to release the network to stop sending multicast

5

— AUTOSAR CONFIDENTIAL —

[ECU2] is awake and [ECU3] is in sleep.

[ECU2] sends multicast NM messages periodically which is received by [ECU1] but [ECU3] ignores

[ECU1] and [ECU3] does not receive NM messages for a time <t1> and [ECU1] becomes inactive.

**Trace to RS Criteria** [RS\_Nm\_00047], [RS\_Nm\_00048]

STC\_NM\_00002

**Summary** Initially all three ECUs are in inactive state.

**Pre-conditions** - [NM Tester] is connected to all the ECUs.

NM configuration parameters are configured

[ECU1] and [ECU2] forms a partial network. Machine state of [ECU2] is changed to Driving.

- All ECUs are in Machine State Living.

**Post-conditions** TCP connections between [NM Tester] and both ECUs are closed.

Request NM to send multicast messages.

Check NM multicast messages

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [NM TESTER]

**Step 2** [NMApp02]

**Step 3** [NM TESTER]

**Step 4** [NM TESTER]

**Step 5** [NM TESTER]

**Step 6** [NMApp02]

135 of 144

expired

message.

**Configuration Parameters**

AUTOSAR AP R19-11

Machine State for ECU2 is changed to Driving.

Multicast messages are received with source node ID of [ECU2] with logical network information bit set to 1. [ECU1] becomes awake and [ECU3] ignores it and remains

Network enters into Network Mode (Repeat Message

Network enters into Network Mode (Normal Operation

[ECU1] is awake while [ECU3]

NM message is received from

Multicast messages are received with source node ID

inactive.

State).

State).

of [ECU2]

[ECU1]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

remains inactive.

sleep Mode.

Mode.

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Check NM multicast messages after NM Timout timer <t1>

Check NM multicast messages after wait bus sleep timer <t2>

**Step 7** [NM TESTER]

**Step 8** [NM TESTER]

**Step 9** [NM TESTER]

136 of 144

Check NM multicast messages.

AUTOSAR AP R19-11

Multicast messages are not received with source node ID of [ECU2] and Network goes to Ready Sleep state

Network goes to Prepare Bus

Network goes to Bus sleep

<span id="page-136-0"></span>**15 Test configuration and test steps for Cryptography**

**Figure 15.1: Illustration of test setup for Cryptography.**

The Jenkins Server, running the job with the Cryptography test ([CRYPTO Tester]) is connected via Ethernet to [ECU2] hosting the CRYPTO Test Applications [CRYP-

The communication between [CRYPTO Tester] and the [CRYPTOApp01] may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

The [CRYPTO Tester] is supposed to check the pass criteria.

<span id="page-136-1"></span>**15.1 Test System**

TOApp01].

137 of 144

<span id="page-136-2"></span>**15.1.1 Test configurations**

**Configuration ID** STC\_CRYPTO\_00001

**Jenkins** Jenkins Server, 192.168.100.10

**Description** Standard Jenkins server for Cryptography test **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

<span id="page-137-1"></span>**15.2.1 [STS\_CRYPTO\_00001] Encrypting and decrypting data using an algo-**

**Trace to RS Criteria** [RS\_CRYPTO\_02001], [RS\_CRYPTO\_02005], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02108],

**Summary** <Plaintext1> with arbitrary value and size is sent from [CRYPTO Tester] to [CRYPTOApp01] and

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

- Allow use of symmetric key for encryption and decryption by [CRYPTOApp01].

<Plaintext1> is encrypted on the [CRYPTOApp01] side using a symmetric key to obtain <Ciphertext1>. <Ciphertext1> is sent back from [CRYPTOApp01] to [CRYPTO Tester] and

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

Conversely, <Ciphertext1> is sent from [CRYPTO Tester] to [CRYPTOApp01] and <Ciphertext1> is decrypted on the [CRYPTOApp01] side. The decrypted data is sent back from [CRYPTOApp01] to

[CRYPTOApp01]

[CRYPTO Tester]

Tester].

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Encryption is finished without an error.

<Ciphertext1> matches with one in [CRYPTO

**rithm for symmetric encryption/decryption primitives**

**Test Objective** Verify that Crypto Stack correctly encrypts and decrypts data using symmetric key.

[RS\_CRYPTO\_02201], [RS\_CRYPTO\_02302]

- Provide key for symmetric encryption/decryption.

[CRYPTO Tester] and checked by [CRYPTO Tester].

- A symmetric key can be accessed by [CRYPTOApp01].

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Send arbitrary <Plaintext1> to [CRYPTOApp01].

Encrypt <Plaintext1> using symmetric key to

Send <Ciphertext1> to [CRYPTO Tester].

Compare <Ciphertext1> with one in [CRYPTO

5

— AUTOSAR CONFIDENTIAL —

Send <Ciphertext1> to [CRYPTOApp01].

**Test Steps Pass Criteria**

**ID** STS\_CRYPTO\_00001 **State** Draft

Cryptography

as applicable.

Receive <Plaintext1>.

obtain <Ciphertext1>.

Receive <Ciphertext1>.

Receive <Ciphertext1>.

STC\_CRYPTO\_00001

checked by [CRYPTO Tester].

<span id="page-137-0"></span>**15.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTOApp01]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTO Tester]

**Step 7** [CRYPTO Tester]

**Step 8** [CRYPTOApp01]

138 of 144

Tester].

**Configuration Parameters**

**Cluster**

Decryption is finished without an error.

<Plaintext1> matches with one in [CRYPTO

[CRYPTOApp01]

[CRYPTO Tester]

Tester].

4

<span id="page-138-0"></span>**15.2.2 [STS\_CRYPTO\_00002] Encrypting and decrypting data using an algo-**

**rithm for asymmetric encryption/decryption primitives.**

**Test Objective** Verify that Crypto Stack correctly encrypts and decrypts data using public and private keys.

**Trace to RS Criteria** [RS\_CRYPTO\_02002], [RS\_CRYPTO\_02005], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02108],

**Summary** <Plaintext1> with arbitrary value and size (up to maximum possible bit length for used algorithm) is

**Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

5

— AUTOSAR CONFIDENTIAL —

- Public and private key pair can be accessed by [CRYPTOApp01].

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

Send arbitrary <Plaintext1> to [CRYPTOApp01].

Encrypt <Plaintext1> using [CRYPTOApp01]'s

public key to obtain <Ciphertext1>.

**Test Steps Pass Criteria**

- Provide public and private key pair for tested asymmetric encryption/decryption algorithm. - Allow use of public and private key pair for encryption and decryption by [CRYPTOApp01].

[CRYPTOApp01] side using [CRYPTOApp01]'s public key to obtain <Ciphertext1>. <Ciphertext1> is sent back from [CRYPTOApp01] to [CRYPTO Tester] and checked by [CRYPTO Tester].

Conversely, <Ciphertext1> is sent from [CRYPTO Tester] to [CRYPTOApp01] and <Ciphertext1> is decrypted on the [CRYPTOApp01] side using [CRYPTOApp01]'s private key. The decrypted data is sent back from [CRYPTOApp01] to [CRYPTO Tester] and checked by [CRYPTO Tester].

[CRYPTOApp01]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Encryption is finished without an error.

sent from [CRYPTO Tester] to [CRYPTOApp01] and <Plaintext1> is encrypted on the

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

Decrypt <Ciphertext1> using symmetric key to

Send <Plaintext1> to [CRYPTO Tester].

Compare <Plaintext1> with one in [CRYPTO

obtain <Plaintext1>.

Receive <Plaintext1>.

**ID** STS\_CRYPTO\_00002 **State** Draft

[RS\_CRYPTO\_02202], [RS\_CRYPTO\_02302]

Cryptography

as applicable.

Receive <Plaintext1>.

STC\_CRYPTO\_00001

Tester].

**Step 9** [CRYPTOApp01]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTO Tester]

**Step 12** [CRYPTO Tester]

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

139 of 144

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Configuration Parameters**

**Cluster**

<Ciphertext1> matches with one in [CRYPTO

Decryption is finished without an error.

<Plaintext1> matches with one in [CRYPTO

[CRYPTO Tester]

[CRYPTOApp01]

[CRYPTO Tester]

Tester].

Tester].

4

Send <Ciphertext1> to [CRYPTO Tester].

Compare <Ciphertext1> with one in [CRYPTO

Decrypt <Ciphertext1> using [CRYPTOApp01]'s

Send <Ciphertext1> to [CRYPTOApp01].

private key to obtain <Plaintext1>.

**ID** STS\_CRYPTO\_00003 **State** Draft

[RS\_CRYPTO\_02203], [RS\_CRYPTO\_02302]

- Provide symmetric key for used block cipher algorithm.

Cryptograpny

Tester].

[CRYPTOApp01].

STC\_CRYPTO\_00001

Send <Plaintext1> to [CRYPTO Tester].

Compare <Plaintext1> with one in [CRYPTO

<span id="page-139-0"></span>**15.2.3 [STS\_CRYPTO\_00003] Generation and verification of message authenti-**

**Test Objective** Verify that Crypto Stack correctly generates and verifies message authentication code.

**Trace to RS Criteria** [RS\_CRYPTO\_02001], [RS\_CRYPTO\_02005], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02108],

**Summary** <Data1> with arbitrary value and size is sent from [CRYPTO Tester] to [CRYPTOApp01] and

5

— AUTOSAR CONFIDENTIAL —

- Allow use of symmetric key for generation of message authentication code by [CRYPTOApp01].

message authentication code is generated by [CRYPTOApp01] from <Data1> to obtain <MAC1>. <MAC1> is sent back from [CRYPTOApp01] to [CRYPTO Tester] and checked by [CRYPTO

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<Data1> and <MAC1> are sent from [CRYPTO Tester] to [CRYPTOApp01] and verified by

Receive <Ciphertext1>.

Receive <Ciphertext1>.

Receive <Plaintext1>.

Tester].

**Step 4** [CRYPTOApp01]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTO Tester]

**Step 7** [CRYPTO Tester]

**Step 8** [CRYPTOApp01]

**Step 9** [CRYPTOApp01]

**Step 10** [CRYPTO Tester]

**Step 11** [CRYPTO Tester]

**Step 12** [CRYPTO Tester]

**cation code.**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

140 of 144

**Cluster**

Tester].

Generation of <MAC1> is finished without an

<MAC1> matches with one in [CRYPTO

Verification of <MAC1> is successful.

Verification result is successful.

4 **Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Send arbitrary <Data1> to [CRYPTOApp01].

Generate message authentication code from

Compare <MAC1> with one in [CRYPTO Tester].

Send <Data1> and <MAC1> to [CRYPTOApp01].

Send verification result to [CRYPTO Tester].

**Test Objective** Verify that Crypto Stack correctly generates and verifies digital signature.

**ID** STS\_CRYPTO\_00004 **State** Draft

Cryptography

<span id="page-140-0"></span>**15.2.4 [STS\_CRYPTO\_00004] Generation and verification of digital signature.**

**Trace to RS Criteria** [RS\_CRYPTO\_02002], [RS\_CRYPTO\_02005], [RS\_CRYPTO\_02008], [RS\_CRYPTO\_02108], [RS\_CRYPTO\_02202], [RS\_CRYPTO\_02204], [RS\_CRYPTO\_02302] 5

— AUTOSAR CONFIDENTIAL —

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

- Symmetric key can be accessed by [CRYPTOApp01], if symmetric cipher algorithm is used.

[CRYPTOApp01]

[CRYPTO Tester]

[CRYPTOApp01]

[CRYPTO Tester]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Tester].

error.

as applicable.

Receive <Data1>.

Receive <MAC1>.

Verify <MAC1>.

<Data1> to obtain <MAC1>.

Send <MAC1> to [CRYPTO Tester].

Receive <Data1> and <MAC1>.

Receive verification result.

Check verification result.

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTOApp01]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTO Tester]

**Step 7** [CRYPTO Tester]

**Step 8** [CRYPTOApp01]

**Step 9** [CRYPTOApp01]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTO Tester]

**Step 12** [CRYPTO Tester]

**Affected Functional**

**Cluster**

141 of 144

4

**Summary** <Data1> with arbitrary value and size is sent from [CRYPTO Tester] to [CRYPTOApp01] and digital

by [CRYPTOApp01] using <DS1> and [CRYPTOApp01]'s public key. **Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used key, algorithm, and domain parameter

- Asymmetric key pair can be accessed by [CRYPTOApp01].

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Send arbitrary <Data1> to [CRYPTOApp01].

Generate digital signature using <Data1> and [CRYPTOApp01]'s private key to obtain <DS1>.

Compare <DS1> with one in [CRYPTO Tester].

Send <Data1> and <DS1> to [CRYPTOApp01].

Send verification result to [CRYPTO Tester].

— AUTOSAR CONFIDENTIAL —

Send <DS1> to [CRYPTO Tester].

Receive <Data1> and <DS1>.

Verify <Data1> using <DS1> and [CRYPTOApp01]'s public key.

Receive verification result.

Check verification result.

- Allow use of asymmetric key pair for generation of digital signature by [CRYPTOApp01].

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

signature is generated by [CRYPTOApp01] from <Data1> using [CRYPTOApp01]'s private key to obtain <DS1>. <DS1> is sent back from [CRYPTOApp01] to [CRYPTO Tester] and checked by

<Data1> and <DS1> are sent from [CRYPTO Tester] to [CRYPTOApp01] and <Data1> is verified

[CRYPTOApp01]

[CRYPTO Tester]

[CRYPTOApp01]

[CRYPTO Tester]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Verification result is successful.

Tester].

error.

Generation of <DS1> is finished without an

<DS1> matches with one in [CRYPTO

Verification of <Data1> is successful.

STC\_CRYPTO\_00001

[CRYPTO Tester].

as applicable.

Receive <Data1>.

Receive <DS1>.

- Provide asymmetric key for used algorithm.

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTOApp01]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTO Tester]

**Step 7** [CRYPTO Tester]

**Step 8** [CRYPTOApp01]

**Step 9** [CRYPTOApp01]

**Step 10** [CRYPTOApp01]

**Step 11** [CRYPTO Tester]

**Step 12** [CRYPTO Tester]

142 of 144

**Configuration Parameters**

<span id="page-142-0"></span>**15.2.5 [STS\_CRYPTO\_00005] Generation of hash value.**

**Trace to RS Criteria** [RS\_CRYPTO\_02005], [RS\_CRYPTO\_02108], [RS\_CRYPTO\_02205], [RS\_CRYPTO\_02302]

**Summary** <Data1> with arbitrary value and size is sent from [CRYPTO Tester] to [CRYPTOApp01] and hash

**Post-conditions** Communication between [CRYPTO Tester] and [CRYPTOApp01] is closed.

**Test Steps Pass Criteria**

Send arbitrary <Data1> to [CRYPTOApp01].

Generate hash from <Data1> to obtain <Hash1>.

Compare <Hash1> with one in [CRYPTO Tester].

— AUTOSAR CONFIDENTIAL —

Send <Hash1> to [CRYPTO Tester].

from [CRYPTOApp01] to [CRYPTO Tester] and checked by [CRYPTO Tester]. **Pre-conditions** - Crypto stack and [CRYPTOApp01] are initialized with used algorithm and domain parameter as

- Communication between [CRYPTO Tester] and [CRYPTOApp01] has been set up.

value is generated by [CRYPTOApp01] from <Data1> to obtain <Hash1>. <Hash1> is sent back

[CRYPTOApp01]

[CRYPTO Tester]

Tester].

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

error.

Generation of <Hash1> is finished without an

<Hash1> matches with one in [CRYPTO

**Test Objective** Verify that Crypto Stack correctly generates hash value. **ID** STS\_CRYPTO\_00005 **State** Draft

Cryptography

applicable.

Receive <Data1>.

Receive <Hash1>.

-

STC\_CRYPTO\_00001

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

143 of 144

**Step 1** [CRYPTO Tester]

**Step 2** [CRYPTOApp01]

**Step 3** [CRYPTOApp01]

**Step 4** [CRYPTOApp01]

**Step 5** [CRYPTO Tester]

**Step 6** [CRYPTO Tester]

**Configuration Parameters**

**Cluster**

<span id="page-143-0"></span>**16 References**

144 of 144

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[1] Glossary AUTOSAR\_TR\_Glossary