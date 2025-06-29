• Changed format for RS traceability

• Added new section and test cases

• Added RS traceability for test cases • Added ISO 9646 framework and

• Added more test cases for CM,

REST, EMO, and UCM

• Test case for Update and

• Test case for E2E is added

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Initial release

— AUTOSAR CONFIDENTIAL —

• Test case for RESTful communication is added • Test case for Security is added

mapping on system test architecture

Configuration Management is added

for Time Synchronization • Added more test cases for CM,

EMO, and DIAG

**Document Title** System Tests of Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 890

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-31 18-03

2010-10-27 17-10

1 of 105

Platform

**Document Change History**

items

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

2 of 105

writing from the publisher.

[1 Acronyms and abbreviations](#page-6-0) 7

[2 Scope of Document](#page-7-0) 8

[3 Limitations](#page-9-0) 10

[4 Test configuration and test steps for Communication Management](#page-10-0) 11

[4.1 Test System](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Test configurations Communication Management](#page-10-2) . . . . . . 11 [4.1.2 Test configurations REST](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [4.2 Test cases](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1 \[STS\\_CM\\_00001\] Local and remote service discovery.](#page-12-1) . . . 13 [4.2.2 \[STS\\_CM\\_00002\] Communication for Methods.](#page-13-0) . . . . . . . 14

[4.2.3 \[STS\\_CM\\_00003\] Communication for Events based on](#page-15-0)

[4.2.4 \[STS\\_CM\\_00004\] Communication for Events based on](#page-17-0)

[4.3.2 \[STS\\_REST\\_00002\] Client in vehicle and server in backend/](#page-26-0)

[4.3.3 \[STS\\_REST\\_00003\] Portability of RESTful adaptive applica-](#page-29-0)

[5 Test configuration and test steps for Execution Management](#page-35-0) 36

[5.1 Test System](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [5.1.1 Test configurations](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . 36 [5.1.1.1 STC\\_EMO\\_00001](#page-35-3) . . . . . . . . . . . . . . . . . . . 36 [5.1.1.2 STC\\_EMO\\_00002](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [5.1.1.3 STC\\_EMO\\_00003](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [5.1.1.4 STC\\_EMO\\_00004](#page-39-0) . . . . . . . . . . . . . . . . . . . 40

[5.2 Test cases](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [5.2.1 \[STS\\_EMO\\_00001\] Startup of applications with change of](#page-41-1)

[5.2.2 \[STS\\_EMO\\_00002\] Shutdown of applications with change of](#page-42-0)

[5.2.3 \[STS\\_EMO\\_00003\] Ordered Startup and Shutdown of Exe-](#page-43-0)

— AUTOSAR CONFIDENTIAL —

[4.3.4 \[STS\\_REST\\_00004\] Data Representation](#page-30-0) . . . . . . . . . . . 31 [4.3.5 \[STS\\_REST\\_00005\] Event communication with Web-sockets](#page-33-0) 34

[4.2.5 \[STS\\_CM\\_00005\] Communication for Fields.](#page-19-0) . . . . . . . . . 20 [4.3 Test cases REST](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3.1 \[STS\\_REST\\_00001\] Client in backend/ cloud and server in](#page-21-1)

[polling-based style.](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16

[event-based style.](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18

[vehicle communicates according to REST](#page-21-1) . . . . . . . . . . . 22

[cloud communicates according to REST](#page-26-0) . . . . . . . . . . . 27

[tions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[machine state.](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[machine state to Shutdown](#page-42-0) . . . . . . . . . . . . . . . . . . . 43

[cutables based on the dependency with other processes](#page-43-0) . . 44

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[2.1 Overview on test architecture](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 105

[5.2.4 \[STS\\_EMO\\_00004\] Startup of applications with change of](#page-45-0)

[5.2.5 \[STS\\_EMO\\_00005\] Execution Management shall prevent](#page-46-0)

[5.2.6 \[STS\\_EMO\\_00006\] Execution Management shall create one](#page-47-0)

[5.2.7 \[STS\\_EMO\\_00007\] Execution Management shall support](#page-49-0)

[5.2.8 \[STS\\_EMO\\_00008\] Execution Management shall support](#page-51-0)

[5.2.9 \[STS\\_EMO\\_00009\] Execution Management shall support](#page-52-0)

[6 Test configuration and test steps for Diagnostics](#page-55-0) 56

[6.1 Test System](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.1.1 Test configurations](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.2 Test cases](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [6.2.1 \[STS\\_DIAG\\_00001\] Utilization of Diagnostic service Read](#page-56-1)

[6.2.2 \[STS\\_DIAG\\_00002\] Utilization of Diagnostic service Routine](#page-57-0)

[6.2.3 \[STS\\_DIAG\\_00003\] Utilization of Diagnostic service Tester](#page-58-0)

[6.2.4 \[STS\\_DIAG\\_00004\] Utilization of Diagnostic service Write](#page-60-0)

[6.2.5 \[STS\\_DIAG\\_00005\] Utilization of Diagnostic service In-](#page-61-0)

[6.2.6 \[STS\\_DIAG\\_00006\] Utilization of Diagnostic service](#page-62-0)

[6.2.7 \[STS\\_DIAG\\_00007\] Utilization of Diagnostic service Secu-](#page-64-0)

[7 Test configuration and test steps for Logging and Tracing](#page-66-0) 67

— AUTOSAR CONFIDENTIAL —

4 of 105

[7.1 Test System](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.1.1 Test configurations](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.2 Test cases](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[Function Group state](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46

[Processes from directly starting other Processes](#page-46-0) . . . . . . 47

[configured in the Execution Manifest](#page-47-0) . . . . . . . . . . . . . 48

[rameters from different Processes](#page-49-0) . . . . . . . . . . . . . . . 50

[self initiated graceful shutdown of Processes](#page-51-0) . . . . . . . . . 52

[set of cores](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[POSIX process for each Executable instance and shall](#page-47-0) [launch the process with the scheduling policy and priority](#page-47-0)

[multiple instantiation of Executable with different startup pa-](#page-49-0)

[binding of processes and its associated threads to specified](#page-52-0)

[DataByIdentifier \(0x22\) by external Tester via UDS messages](#page-56-1)

[Control \(0x31\) by external Tester via UDS messages over Do](#page-57-0)

[Present \(0x3E\) by External Tester via UDS messages over](#page-58-0)

[DataByIdentifier \(0x2E\) by External Tester via UDS mes-](#page-60-0)

[putOutputControlByIdentifier \(0x2F\) by External Tester via](#page-61-0)

[ClearDTC \(0x14\) by External Tester via UDS messages over](#page-62-0)

[rityAccess \(0x27\) by External Tester via UDS messages over](#page-64-0)

[over DoIP.](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[IP.](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[DoIP.](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[sages over DoIP.](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61

[UDS messages over DoIP.](#page-61-0) . . . . . . . . . . . . . . . . . . . 62

[DoIP.](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[DoIP.](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[7.2.1 \[STS\\_LT\\_00001\] Receiving of log messages from LT module](#page-67-1)

[7.2.2 \[STS\\_LT\\_00002\] Receiving of log messages from LT mod-](#page-68-0)

[8.1 Test System](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.1.1 Test configurations](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.2 Test cases](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.1 \[STS\\_PER\\_00001\] Storing an integer in a key-value database.](#page-71-1) 72 [8.2.2 \[STS\\_PER\\_00002\] Storing a float in a key-value database.](#page-71-2) . 72 [8.2.3 \[STS\\_PER\\_00003\] Storing a string in a key-value database.](#page-72-0) 73 [8.2.4 \[STS\\_PER\\_00004\] Storing a string in a file.](#page-73-0) . . . . . . . . . . 74

[8.2.5 \[STS\\_PER\\_00005\] Storing an integer in a key-value](#page-73-1)

[8.2.6 \[STS\\_PER\\_00006\] Storing a string in a file and retrieving it](#page-74-0)

[9.1 Test System](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [9.1.1 Test configurations](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . . 77 [9.2 Test cases](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.2.1 \[STS\\_SEC\\_00001\] Rejecting local service usage by an](#page-77-1)

[9.2.2 \[STS\\_SEC\\_00002\] Rejecting events sent by an unauthorized](#page-78-0)

[9.2.3 \[STS\\_SEC\\_00003\] Rejecting events if no application is au-](#page-79-0)

[10.1 Test System](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [10.1.1 Test configurations](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . 82 [10.2 Test cases](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.2.1 \[STS\\_UCM\\_00001\] Check, if an update of a SW package is](#page-82-1)

[10.2.2 \[STS\\_UCM\\_00002\] Update a SW package, on user request.](#page-83-0) 84 [10.2.3 \[STS\\_UCM\\_00003\] Installing a SW package on user approval.](#page-84-0) 85

[10.2.4 \[STS\\_UCM\\_00004\] Uninstalling a SW package, on user re-](#page-85-0)

[10.2.5 \[STS\\_UCM\\_00005\] Rollback to previous version, after cor-](#page-86-0)

[10.2.6 \[STS\\_UCM\\_00006\] Read update history on an adaptive plat-](#page-88-0)

[10.2.7 \[STS\\_UCM\\_00007\]Data Transfer from Multiple](#page-89-0)

— AUTOSAR CONFIDENTIAL —

5 of 105

[10 Test configuration and test steps for Update and Configuration Management](#page-81-0) 82

[9 Test configuration and test steps for Security](#page-76-0) 77

[8 Test configuration and test steps for Persistency](#page-70-0) 71

[by external Tester and remote control of application's default](#page-67-1)

[log level.](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[ules of several ECUs.](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . 69

[database and retrieving it after reboot.](#page-73-1) . . . . . . . . . . . . . 74

[after reboot.](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[unauthorized application](#page-77-1) . . . . . . . . . . . . . . . . . . . . 78

[application](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79

[thorized to receive them](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80

[available.](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83

[quest.](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86

[rupted SW package installation.](#page-86-0) . . . . . . . . . . . . . . . . 87

[form, on demand.](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89

[clients,Simultaneously.](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[10.2.8 \[STS\\_UCM\\_00008\]Install/Update/Removal of SW Package](#page-90-0)

[10.2.9 \[STS\\_UCM\\_00009\]Cancel Install/Update operation of SW](#page-91-0)

[11.1 Test System](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [11.1.1 Test configurations E2E Protection](#page-93-2) . . . . . . . . . . . . . . . 94 [11.2 Test cases](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [11.2.1 \[STS\\_E2E\\_00001\] E2E Protection from AP to AP](#page-94-1) . . . . . . 95 [11.2.2 \[STS\\_E2E\\_00002\] Corrupting APP Affecting Communication](#page-96-0) 97

[11 Test configuration and test steps for E2E Protection](#page-93-0) 94

[12 Test configuration and test steps for Time Synchronization](#page-99-0) 100

[12.1 Test System](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [12.1.1 Test configurations](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . 100 [12.2 Test cases](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [12.2.1 \[STS\\_TS\\_00001\] Checking APIs of a Offset Slave TimeBase](#page-100-1)

[12.2.2 \[STS\\_TS\\_00002\] TimeSynchronization of applications be-](#page-101-0)

[13 References](#page-104-0) 105

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

6 of 105

[from multiple clients,sequentially.](#page-90-0) . . . . . . . . . . . . . . . . 91

[Package .](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[\(TB\)](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101

[tween ECUs.](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 102

<span id="page-6-0"></span>**1 Acronyms and abbreviations**

**Description:**

**Abbreviation / Acronym:**

7 of 105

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

<span id="page-7-0"></span>**2 Scope of Document**

<span id="page-7-1"></span>**2.1 Overview on test architecture**

sending message) to IUT.

8 of 105

The system test cases are used to validate RS items in order to confirm whether requirements of functional cluster are satisfied by the AUTOSAR Adaptive Platform Demonstrator. Each test case is applicable with the coupled specification release.

In this R19-03 release, Requirement Specifications of CM (someip, REST), EMO, DIA,

In this section, System Test architecture is described according to ISO 9646 test architecture manner. In System Test, FC tester is called as LT (Lower Tester) which stimulate and observe IUT (Implementation Under Test) behavior. AP instances is called as IUT (Implementation Under Test) which is the test target. Applications is called as UT (Upper Tester) which is stimulated by LT and take an action to request test step (e.g.

**Figure 2.1: System Test architecture**

The following picture describing that mapping to System Test implementation. In ST demonstrator, TCP is realized by stimulating application via Diagnostics routine ser-

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

LT, PER, IAM, UCM, E2E and TS are in the scope of this document.

vice. PCO is realized by requesting action via ARA::API, and receive/ transmit Ethernet message so that IUT could react. Application send message after certain step is

**Figure 2.2: Map to System Test implementation**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

9 of 105

passed so that test system could observe what happens on System under test.

<span id="page-9-0"></span>**3 Limitations**

tions

10 of 105

There are several limitations in this document.

and implement use case scenarios

• Test cases may not cover whole RS as specified against test cases

• Test cases may not be fully covered by corresponding system test implementa-

• System test cases are just examples, since there could be many ways to define

• DIAG does not have any RS traceability, as it is intended to reuse WP-T results

• LT does not have any RS traceability. Traceability will be added in next release

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• In the E2E test case, the common parts of the E2E profiles are checked

• Test setup figure may not exactly reflect the test configuration

<span id="page-10-0"></span>**4 Test configuration and test steps for**

<span id="page-10-2"></span>**4.1.1 Test configurations Communication Management**

**Description** Standard Jenkins server for Communication Management test

System Test Applications [APP2], [APP3], [APP4] and [APP5].

The Jenkins Server, running the job with the Communication Management test ([CM Tester]) is connected via Ethernet to [ECU1] hosting the System Test Application [APP1] (as well as [APP4] on the alternative configuration) and [ECU2] hosting the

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

<span id="page-10-1"></span>**4.1 Test System**

**Configuration ID** STC\_CM\_00001

**Configuration ID** STC\_CM\_00002

11 of 105

**Figure 4.1: Illustration of test setup for Communication Management**

The Jenkins Server, running the job with the RESTful Communication test [REST Tester] is connected via Ethernet to ECU and backend/ cloud hosting the System Test

The communication between [REST Tester] and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Description** Client in backend/ cloud and server in vehicle communicates as per REST

**Description** Client in vehicle and server in backend/ cloud communicates as per REST

<span id="page-11-0"></span>**4.1.2 Test configurations REST**

**Configuration ID** STC\_REST\_00001

**Backend/ cloud** Server, 192.168.100.10

**Configuration ID** STC\_REST\_00002

**Backend/ cloud** Client, 192.168.100.10

Applications.

12 of 105

**ECU** Intel MinnowBoard Turbot, 192.168.100.5

**ECU** Intel MinnowBoard Turbot, 192.168.100.5

The [REST Tester] is supposed to collect the results.

<span id="page-12-0"></span>**4.2 Test cases**

**Affected**

**Trace to RS Criteria**

**Functional Cluster**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [APP2]

**Step 3** [APP2]

13 of 105

**Configuration Parameters**

<span id="page-12-1"></span>**4.2.1 [STS\_CM\_00001] Local and remote service discovery.**

**ID** STS\_CM\_00001 **State** Draft

Communication Management

[RS\_CM\_00211]

STC\_CM\_00001

Fields.

changed to Driving.

and [APP3].

Driving.

necessary. **Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

Offer service [SERVICE1].

Offer service [SERVICE2].

[ECU2].

[APP3] requests the service [SERVICE2].

[APP3] requests the service [SERVICE4].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request change of Machine State to Driving for

works, establishing the correct communication paths.

- [SERVICE1]: Offered by [APP2], requested by [APP1]. - [SERVICE2]: Offered by [APP2], requested by [APP3]. - [SERVICE3]: Offered by [APP1], requested by [APP2]. - [SERVICE4]: Not available, requested by [APP3].

**Test Objective** To verify that the applications are able to offer, request and stop services and that service discovery

**Summary** First, the [APP2] and [APP3] applications on [ECU2] are started when Machine State for [ECU2] is

The [CM Tester] trigger application [APP2] to Stop Offering service [SERVICE2].

The [APP1] offers the service [SERVICE3] and requests the service [SERVICE1].

5

— AUTOSAR CONFIDENTIAL —

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00103], [RS\_CM\_00105], [RS\_CM\_00107],

- The existing communication services comprise the following (service names are arbitrary):

- [SERVICE1], [SERVICE2], [SERVICE3] and [SERVICE4] are attributes of Methods, Events and

The [APP2] offers the services [SERVICE1] and [SERVICE2] and requests the service [SERVICE3].

Then [APP2] again offer service [SERVICE2] and initial reconnection is established between [APP2]

Then the [APP1] application on [ECU1] is started when Machine State for [ECU1] is changed to

The [APP1] stops offering service [SERVICE3]. All services are supposed to be found once available. If a service is not available, the requesting application is expected to have the possibility to assess the availability. Note: As for order of offering, no particular order of offering and requesting is

- [APP1] on [ECU1] and [APP2], [APP3] on [ECU2] are shut down according to Machine State.

Machine State for [ECU2] is changed to

Driving.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

> Service discovery callback with a handle for service [SERVICE2] is received by

> Service discovery callback with a handle for service [SERVICE2] is received by

Machine State for [ECU1] is changed to

Service discovery callback with a handle for service [SERVICE3] received by

Service discovery callback with a handle for service [SERVICE1] is received by

[APP3].

[APP3].

Driving.

[APP2].

[APP1].

Service is not available.

Service is not available.

Service is not available.

4

**Step 4** [APP3]

**Step 6** [APP2]

**Step 7** [APP2]

**Step 9** [APP1]

**Step 10** [APP2]

**Step 11** [APP1]

**Step 12** [APP3]

**Step 13** [APP1]

**Step 14** [APP2]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

14 of 105

**Step 8** [CM Tester]

**Step 5** [CM Tester]

Request service [SERVICE2].

Offer service [SERVICE2].

Request service [SERVICE3].

Offer service [SERVICE3].

Request service [SERVICE3].

Request service [SERVICE1].

Request service [SERVICE4].

Request service [SERVICE3]

Stop offering service [SERVICE3].

<span id="page-13-0"></span>**4.2.2 [STS\_CM\_00002] Communication for Methods.**

Communication Management

STC\_CM\_00002

**Test Objective** To verify that the applications are able to offer, request and receive services and that communication

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00211], [RS\_CM\_00212], [RS\_CM\_00213],

- The existing communication services comprise the following (service names are arbitrary):

5

— AUTOSAR CONFIDENTIAL —

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

work in a one-to-n communication topology for Methods.

[RS\_CM\_00214], [RS\_CM\_00215], [RS\_CM\_00225]

- [SERVICE5]: Offered by [APP4], requested by [APP5]. - [SERVICE6]: Offered by [APP2], requested by [APP4]. - [SERVICE7]: Offered by [APP3], requested by [APP4].

**ID** STS\_CM\_00002 **State** Draft

[SERVICE2].

[ECU1].

Trigger Application [APP2] to Stop Offering service

Request change of Machine State to Driving for

> Service discovery callback with a handle for service [SERVICE5] is received by [APP5] [ECU2].

> Service discovery callback with a handle for service [SERVICE5] is received by [APP5] [ECU1].

> Service discovery callback with a handle for service [SERVICE6] is received by [APP4] [ECU1].

Data is received from [APP4] over

Data is received from [APP4] over

[APP5] [ECU2]

[APP5] [ECU1]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

service [SERVICE5].

service [SERVICE5].

4

**Summary** Firstly the [APP4] application on [ECU1] offers the service [SERVICE5]. This service is requested by one [APP5] instance on [ECU2] and another [APP5] instance on [ECU1].

- [SERVICE5] service receives requested services synchronously.

- [SERVICE7] service is an attribute for fire & forget methods.

Then [APP4] again request service [SERVICE6].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Receive vehicle data over service [SERVICE5] from

Receive vehicle data over service [SERVICE5] from

5

— AUTOSAR CONFIDENTIAL —

[APP4] instance on [ECU1] as fire & forget service call.

another by triggering applications.

[APP4] instance on [ECU1].

call.

call.

[SERVICE6].

notification.

**Pre-conditions** - [CM Tester] is connected to both ECUs.

Machine State. **Post-conditions** CM Tester is disconnected to both ECUs.

Offer service [SERVICE5].

Request service [SERVICE5].

Request service [SERVICE5].

Offer service [SERVICE6].

Request service [SERVICE6].

**Main Test Execution**

**Step 1** [APP4]

**Step 4** [APP2]

**Step 5** [APP4]

**Step 2** [APP5] [ECU2]

**Step 3** [APP5] [ECU1]

**Step 6** [APP5] [ECU2]

**Step 7** [APP5] [ECU1]

15 of 105

[APP4].

[APP4].

4

- [SERVICE6] service receives requested services asynchronously. One by querying applications and

The [APP2] application on [ECU2] offers the service [SERVICE6]. This service is requested by one

The [APP5] on [ECU2] receives data over service [SERVICE5] from [APP4] as synchronous service

The [APP5] on [ECU1] receives data over service [SERVICE5] from [APP4] as synchronous service

The [APP4] receives data as asynchronous service call by querying application [APP2] over service

The [APP3] application on [ECU2] offers service [SERVICE7]. This service is requested by one

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

Then [APP4] receives data over service [SERVICE6] from [APP2] as asynchronous service call by

- [APP4], [APP5] on [ECU1] and [APP2], [APP3], [APP5] on [ECU2] are shut down according to

> Data is received over service [SERVICE6] by querying application

Service discovery callback with a handle for service [SERVICE6] is received by [APP4] [ECU1].

Service discovery callback with a handle for service [SERVICE7] may or may not be received by [APP4] [ECU1].

is notified that the result is available and can be received from application [APP4] over service [SERVICE6].

[APP4]

[APP2]

[APP4]

4

<span id="page-15-0"></span>**4.2.3 [STS\_CM\_00003] Communication for Events based on polling-based**

**Test Objective** To verify that the applications are able to offer, subscribe, receive and stop subscribing services and

[RS\_CM\_00106], [RS\_CM\_00201], [RS\_CM\_00202], [RS\_CM\_00206]

to receive events and access them in polling-based style.

- [SERVICE8]: Offered by [APP4], requested by [APP5].

- Service [SERVICE8] is an attribute of Events.

**ID** STS\_CM\_00003 **State** Draft

Communication Management

STC\_CM\_00002

that communication work in a one-to-n communication topology for Events. The applications are able

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00103], [RS\_CM\_00104], [RS\_CM\_00105],

- The existing communication services comprise the following (service names are arbitrary):

[CM Tester] trigger application [APP4] [ECU2] to start offering service [SERVICE8] and then

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Reception of services from Server to Proxy is possible using pooling-based style.

**Summary** First [CM Tester] request applications on [ECU1] and [ECU2] to change Machine State to Driving. [CM Tester] Request extended diagnostic session on [ECU1] and [ECU2]

> application [APP4][ECU2]or[ECU1] start offering service [SERVICE8]. Service [SERVICE8] is subscribed by application [APP5] instance on [ECU1]. The application [APP5] [ECU1] Queue received events, <n> being the queue length. Service [SERVICE8] is subscribed by application [APP5] instance on [ECU2]. The application [APP5] [ECU2] Queue received events, <n> being the queue length.

> > 5

— AUTOSAR CONFIDENTIAL —

Receive vehicle data over service [SERVICE6].

Request service [SERVICE7] by fire & forget methods.

Receive vehicle data over service [SERVICE6].

Request service [SERVICE6].

Offer service [SERVICE7].

**Step 8** [APP4]

**Step 9** [APP4]

**Step 10** [APP3]

**Step 11** [APP4]

**Step 12** [APP4]

**style.**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

16 of 105

4

[SERVICE8].

[SERVICE8].

[SERVICE8].

[SERVICE8].

[APP4].

[APP4].

**Main Test Execution**

**Step 2** [CM Tester]

**Step 3** [APP5][ECU1]

**Step 4** [APP5] [ECU1]

**Step 5** [APP5][ECU2]

**Step 6** [APP5] [ECU2]

**Step 7** [APP5][ECU1]

**Step 8** [APP5][ECU2]

17 of 105

service [SERVICE8].

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

[SERVICE8].

- Both ECUs are in Machine State Parking.

**Step 1** [CM Tester] Request change of Machine State to Driving for [ECU1] and [ECU2].

Subscribe to service [SERVICE8].

Subscribe to service [SERVICE8].

**Test Steps Pass Criteria**

Trigger Application [APP4][ECU2] to Start Offering service

Queue received events, <n> being the queue length

Queue received events, <n> being the queue length

Monitor state of subscription over service [SERVICE8].

Monitor state of subscription over service [SERVICE8].

5

— AUTOSAR CONFIDENTIAL —

4 The application [APP5] [ECU1] monitors state of subscription, which is offered by [APP4] of service

The application [APP5] [ECU2] monitors state of subscription, which is offered by [APP4] of service

[CM Tester] will trigger application [APP4] [ECU1] to start sending service [SERVICE8]. The application [APP4] [ECU2] will send service event over service [SERVICE8].

The application [APP5] [ECU2] poll for receiving events from application [APP4] over service

The application [APP5] [ECU1] poll for receiving events from application [APP4] over service

[CM Tester] trigger application [APP5] [ECU2] and application [APP5] [ECU1] to stop subscribing

The application [APP5] [ECU2] Monitor state of subscription from service [SERVICE8] of application

The application [APP5] [ECU1] Monitor state of subscription from service [SERVICE8] of application

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

- [APP4], [APP5] on [ECU2] and [APP5] on [ECU1] are shut down according to Machine State.

[APP5] [ECU1]

[APP5] [ECU2]

[APP4].

[APP4].

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

gets the current status of subscription and notification if it changes from service [SERVICE8] of application

gets the current status of subscription and notification if it changes from service [SERVICE8] of application

> Event is not received over service [SERVICE5] of application [APP4].

> Event is not received over service [SERVICE5] of application [APP4].

gets the current status of subscription, i.e. [APP5] [ECU2] has stopped subscription from service [SERVICE5].

gets the current status of subscription, i.e. [APP5] [ECU2] has stopped subscription from service [SERVICE5].

[APP5] [ECU2]

[APP5] [ECU1]

[APP5] [ECU2]

[APP5] [ECU1]

4

Trigger Application [APP4][ECU2] to Start sending service

Poll for receiving events from application [APP4] over

Poll for receiving events from application [APP4] over

Trigger Application [APP5][ECU2] to Stop subscription of

Trigger Application [APP5][ECU1] to Stop subscription of

Monitor state of subscription from service [SERVICE8] of

Monitor state of subscription from service [SERVICE8] of

**ID** STS\_CM\_00004 **State** Draft

Communication Management

STC\_CM\_00002

<span id="page-17-0"></span>**4.2.4 [STS\_CM\_00004] Communication for Events based on event-based style.**

applications are able to receive events and access them in event-based style.

services and that communication work in a one-to-n communication topology for Events. The

[RS\_CM\_00101], [RS\_CM\_00102], [RS\_CM\_00103], [RS\_CM\_00104], [RS\_CM\_00105],

- The existing communication services comprise the following (service names are arbitrary):

- Reception of services from Server to Client is possible using event-based style. 5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** To verify that the applications are able to offer, subscribe, monitor, receive and stop subscribing

[RS\_CM\_00106], [RS\_CM\_00201], [RS\_CM\_00203], [RS\_CM\_00206]

- [SERVICE5]: Offered by [APP4], requested by [APP5].

- Service [SERVICE5] is an attribute of Events.

send only 10 service event [SERVICE8]

**Step 9** [CM Tester]

**Step 10** [APP4] [ECU2]

**Step 11** [APP5] [ECU2]

**Step 12** [APP5] [ECU1]

**Step 13** [CM Tester]

**Step 14** [CM Tester]

**Step 15** [APP5] [ECU2]

**Step 16** [APP5] [ECU1]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

18 of 105

[SERVICE8].

service [SERVICE8].

service [SERVICE8].

service [SERVICE8]

service [SERVICE8]

application [APP4].

application [APP4].

4 **Summary** First [CM Tester] request applications on [ECU1] and [ECU2] to change Machine State to Driving. [CM Tester] Request extended diagnostic session [ECU1] and [ECU2].

> Service [SERVICE5] is subscribed by an application [APP5] instance on [ECU1]. The application [APP5] [ECU1] Queue received events, <n> being the queue length. Service [SERVICE5] is subscribed by another application [APP5] instance on [ECU2]. The application [APP5] [ECU2] Queue received events, <n> being the queue length.

application [APP4][ECU1] start offering service [SERVICE5].

[SERVICE5].

[SERVICE5].

service [SERVICE5].

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

and [ECU2].

[SERVICE5].

Subscribe to service [SERVICE5].

Subscribe to service [SERVICE5].

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [CM Tester]

**Step 3** [APP5] [ECU1]

**Step 4** [APP5] [ECU1]

**Step 5** [APP5] [ECU2]

**Step 6** [APP5] [ECU2]

19 of 105

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request change of Machine State to Driving for [ECU1]

Trigger Application [APP4][ECU1] to Start Offering service

Queue received events, <n> being the queue length.

Queue received events, <n> being the queue length.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CM Tester] trigger application [APP4] [ECU1] to start offering service [SERVICE5] and then

The application [APP5] [ECU2] monitors state of subscription, which is offered by [APP4] of service

The application [APP5] [ECU1] monitors state of subscription, which is offered by [APP4] of service

[APP5] [ECU2] Get triggered when receiving event over service [SERVICE5] of application [APP4] [APP5] [ECU1] Get triggered when receiving event over service [SERVICE5] of application [APP4] [CM Tester] trigger application [APP5] [ECU2] and application [APP5] [ECU1] to stop subscribing

[APP5] [ECU1] Monitor state of subscription from service [SERVICE5] of application [APP4]. [APP5] [ECU2] Monitor state of subscription from service [SERVICE5] of application [APP4]. Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

- [APP4], [APP5] on [ECU1] and [APP5] on [ECU2] are shut down according to Machine State.

[CM Tester] will trigger application [APP4] [ECU1] to start sending service [SERVICE5]. The application [APP4] [ECU1] will send service event over service [SERVICE5].

> gets the current status of subscription and notification if it changes from service [SERVICE5] of application

> gets the current status of subscription and notification if it changes from service [SERVICE5] of application

> Events received and read them at the same time from service [SERVICE5].

Events received and read them at the same time from service [SERVICE5] of

gets the current status of subscription, i.e.[APP5] [ECU1] has stopped the subscription from service [SERVICE5].

gets the current status of subscription, i.e.[APP5] [ECU2] has stopped the subscription from service [SERVICE5].

[APP5] [ECU1]

[APP5] [ECU2]

[APP5] [ECU2]

[APP5] [ECU1]

[APP5] [ECU1]

[APP5] [ECU2]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

application [APP4].

[APP4].

[APP4].

4

Monitor state of subscription over service [SERVICE5].

Monitor state of subscription over service [SERVICE5].

Trigger Application [APP4][ECU2] to Start sending service

Get triggered when receiving event over service

Get triggered when receiving event over service

Trigger Application [APP5][ECU2] to Stop subscription of

Trigger Application [APP5][ECU1] to Stop subscription of

Monitor state of subscription from service [SERVICE5] of

Monitor state of subscription from service [SERVICE5] of

field value and that communication work for Fields. **ID** STS\_CM\_00005 **State** Draft

**Test Objective** To verify that the applications are able to receive notifications as well as query (get) and modify (set)

5

— AUTOSAR CONFIDENTIAL —

**Step 7** [APP5][ECU1]

**Step 8** [APP5][ECU2]

**Step 9** [CM Tester]

**Step 10** [APP4] [ECU1]

**Step 11** [APP5] [ECU2]

**Step 12** [APP5] [ECU1]

**Step 13** [CM Tester]

**Step 14** [CM Tester]

**Step 15** [APP5] [ECU1]

**Step 16** [APP5] [ECU2]

**Affected Functional Cluster**

20 of 105

[SERVICE5].

[SERVICE5].

service [SERVICE5]

service [SERVICE5]

application [APP4].

application [APP4].

<span id="page-19-0"></span>**4.2.5 [STS\_CM\_00005] Communication for Fields.**

Communication Management

send service event [SERVICE5].

[SERVICE5] of application [APP4].

4

**Summary** Initially [CM Tester] requests applications on [ECU1] and [ECU2] to change Machine State to Driving.

- [SERVICE5]: Offered by [APP4], requested by [APP5].

[APP4] sends normal return code notification to [APP5]. [APP5] returns a normal return code to [CM Tester].

at least a getter, a setter, or a notifier.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request change of Machine State to Driving for [ECU1]

Request [APP5] to get the current field value of service

Request [APP4] to get the current field value of service

Provides a method to get the current field value of service

Request [APP5] to set the current field value of service

5

— AUTOSAR CONFIDENTIAL —

Request [APP4] to set the field value of service

Returns the current field value of service [SERVICE5][APP4] to [CM Tester].

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

and [ECU2].

[SERVICE5] [APP4].

[SERVICE5] [APP4].

[SERVICE5] [APP4].

[SERVICE5][APP4].

[SERVICE5][APP4].

Through successful service discovery, a communication is established.

[RS\_CM\_00216], [RS\_CM\_00217], [RS\_CM\_00218], [RS\_CM\_00219], [RS\_CM\_00220],

- The existing communication services comprise the following (service names are arbitrary):

[CM Tester] requests [APP5] to get the current field value of service [SERVICE5] [APP4]. In turn [APP5] requests [APP4] to get the current field value of service [SERVICE5] [APP4]. The [APP4] provides a method to get the current field value of service [SERVICE5] [APP4]. [CM Tester] requests [APP5] to set the current field value of service [SERVICE5] [APP4]. In turn [APP5] requests [APP4] to set the current field value of service [SERVICE5] [APP4]. The [APP4] provides a method to set the current field value of service [SERVICE5] [APP4].

A field without a setter and without a getter and without a notifier shall not exist. The field shall contain

[APP4]

[APP5].

[APP5]

[APP4].

[APP4]

[APP5].

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[CM Tester]

Receives the request from application

Receives response message from

Receives the default field value (e.g. zero) of [SERVICE5][APP4].

Receives the request from application

Note: As for order of offering, no particular order of offering and requesting is necessary.

- [APP4] on [ECU2] and [APP5] on [ECU1] are shut down according to Machine State.

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [CM Tester]

**Step 3** [APP5]

**Step 4** [APP4]

**Step 5** [APP5]

**Step 7** [APP5]

21 of 105

**Step 6** [CM Tester]

**Configuration Parameters**

[RS\_CM\_00221]

STC\_CM\_00001

Receives response message from

Receives termination notification

Receives termination notification

Receives the request from application

Receives response message from

Receives the set field value (set in the previous steps) of [SERVICE5][APP4].

[APP5]

[APP4].

[APP5]

from[APP4].

[CM Tester]

from[APP4].

[APP4]

[APP5].

[APP5]

[APP4].

[CM Tester]

4

Provides a method to set the current field value of service

sends normal return code notification to [APP5].

Request [APP5] to get the set field value of service

Request [APP4] to get the current field value of service

Provides a method to get the current field value of service

Returns the set field value of service [SERVICE5][APP4]

**Test Objective** To verify that server in vehicle responds client-defined request according to REST.

**ID** STS\_REST\_00001 **State** Draft

**Trace to RS Criteria** [RS\_CM\_00300], [RS\_CM\_00304], [RS\_CM\_00309], [RS\_CM\_00312]

<span id="page-21-1"></span>**4.3.1 [STS\_REST\_00001] Client in backend/ cloud and server in vehicle com-**

• First client is set up and request is created with URI and Methods

• Server provide a RESTful service [SERVICE1] which has resources [Resource1] and

[Resource2/Element2]. Element1 have possible states <State1> and <State2> while 5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[Resource2]. Each resource has elements like - [Resource1/Element1],

• Request is sent and response is received from server.

5

— AUTOSAR CONFIDENTIAL —

returns a normal return code to CM tester

[SERVICE5][APP4].

[SERVICE5][APP4].

[SERVICE5] [APP4].

[SERVICE5] [APP4].

to [CM Tester].

**municates according to REST**

STC\_REST\_00001

RESTful API is configured

**Summary** • Client is in backend/ cloud and server is in vehicle.

(GET/PUT/ POST/DELETE/OPTIONS).

REST

**Step 8** [APP4]

**Step 9** [APP4]

**Step 10** [APP5]

**Step 12** [APP5]

**Step 13** [APP4]

**Step 14** [APP5]

<span id="page-21-0"></span>**4.3 Test cases REST**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

22 of 105

**Step 11** [CM Tester]

Positive response is received

Positive response is received

from Server.

from Server.

4

• Client is stopped.

- ECU is in Machine State Parking.

Server Response: HTTP/1.1 200 OK Content-Type: <application/json>

Server Response: HTTP/1.1 200 OK Content-Type: <application/xml>

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Test Steps Pass Criteria**

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send Request to get status of Resource1/Element1

**Pre-conditions** - [REST Tester] is connected to ECU (vehicle).

**Step 1** [REST Client Application]

**Step 2** [REST Server Application]

**Step 3** [REST Client Application]

**Step 4** [REST Server Application]

23 of 105

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

**Main Test Execution**

4 Element2 have <State3> and <State4>. A new element [Element3] is created in resource

[Resource2] using POST and later [Element3] is deleted using DELETE. • Response from server is processed and then client unsubscribe from the event.

Positive response is received

Positive response is received

Positive response is received

from Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

from Server.

from Server.

4

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

name>:<port>/SERVICE1/Resource1/Element1/Status2

name>:<port>/SERVICE1/Resource1/Element1/<Status>

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

5

— AUTOSAR CONFIDENTIAL —

Send Request to update Resource1/Element1

**Step 5** [REST Client Application]

**Step 6** [REST Server Application]

**Step 7** [REST Client Application]

**Step 8** [REST Server Application]

**Step 9** [REST Client Application]

**Step 10** [REST Server Application]

24 of 105

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: PUT URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Status: <Status2> URI : http://<host-

Server Response: HTTP/1.1 200 OK

Server Response: HTTP/1.1 200 OK

Server Response: HTTP/1.1 200 OK

(change status 1 to status 2)

Positive response is received

Positive response is received

Positive response is received

from Server.

from Server.

from Server.

4

Send Request to get details of Resource2

Server Response: HTTP/1.1 200 OK

Send Request to create Resorce2/Element3

Server Response: HTTP/1.1 201 Created

Send Request to get details of Resource2

Server Response: HTTP/1.1 200 OK

Send Request to delete [Element3]

URI: http://<host-name>:<port>/SERVICE1/Resource2

name>:<port>/SERVICE1/Resource2/Element2/<Status>

URI: http://<host-name>:<port>/SERVICE1/Resource2/Element3

http://<host-name>:<port>/SERVICE1/Resource2/Element3

URI: http://<host-name>:<port>/SERVICE1/Resource2

name>:<port>/SERVICE1/Resource2/Element2/<Status>

name>:<port>/SERVICE1/Resource2/Element3/<Status>

URI: http://<host-name>:<port>/SERVICE1/Resource2/Element3

5 5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 11** [REST Client Application]

**Step 12** [REST Server Application]

**Step 13** [REST Client Application]

**Step 14** [REST Server Application]

**Step 15** [REST Client Application]

**Step 16** [REST Server Application]

**Step 17** [REST Client Application]

25 of 105

URI :

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

URI : http://<host-

Method: DELETE

Host: <host-name>

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: POST

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

from Server.

Positive response is received

Positive response is received

Negative response is received

from Server.

from Server.

4

4

http://<host-name>:<port>/SERVICE1/Resource2/Element3

URI: http://<host-name>:<port>/SERVICE1/Resource2

name>:<port>/SERVICE1/Resource2/Element2/<Status>

ContentLength : <length> ContentType: <application/json>

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resource2

Server Response: HTTP/1.1 200 OK

URI: http://<host-name>:<port>/SERVICE5

URI: http://<host-name>:<port>/SERVICE5

URI: http://<host-name>:<port>/SERVICE1/Resource1

URI: http://<host-name>:<port>/SERVICE1/Resource2

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send an invalid URI Request

Server replies with Status: 404

Send multiple requests from client.

(Element 3 should be deleted)

Version: HTTP/1.1

**Step 18** [REST Server Application]

**Step 19** [REST Client Application]

**Step 20** [REST Server Application]

**Step 21** [REST Client Application]

**Step 22** [REST Server Application]

**Step 23** [REST Client Application]

URI :

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method = GET,

Method = GET,

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1 Method = GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

26 of 105

from Server.

Positive response is received

4

<span id="page-26-0"></span>**4.3.2 [STS\_REST\_00002] Client in vehicle and server in backend/ cloud com-**

URI: http://<hostname>:<port>/SERVICE1/Resource1/<status>

URI: http://<hostname>:<port>/SERVICE1/Resource2/<status>

**Test Objective** To verify that server in backend responds client-defined request according to REST.

[RS\_CM\_00300], [RS\_CM\_00304], [RS\_CM\_00309], [RS\_CM\_00312]

- First client is set up and request is created with URI and Methods

- Response from server is processed and then client unsubscribe from the event.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Server provide a RESTful service [SERVICE2] which has resources [Resource5] and [Resource6]. Each resource has elements like - [Resource5/Element5], [Resource6/Element6]. Element5 have possible states <State5> and <State6> while Element6 have <State7> and <State8>. A new element [Element7] is created in resource [Resource6] using POST and later [Element7] is deleted using

- Request is sent and response is received from server.

**ID** STS\_REST\_00002 **State** Draft

**Step 24** [REST Server Application]

REST

DELETE.

**Step 1** [REST Client Application]

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

27 of 105

**municates according to REST**

STC\_REST\_00002

RESTful API is configured

**Summary** - Client is in vehicle and server is in backend/ cloud.

(GET/PUT/ POST/DELETE/OPTIONS).

- ECU is in Machine State Parking.

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

Send Request to get status of Resource5/Element5

name>:<port>/SERVICE2/Resource5/Element5/?Status

**Test Steps Pass Criteria**

Server replies with Status: 200 OK

Server replies with Status: 200 OK

Server.

Server.

Server.

Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Positive response is received from

Positive response is received from

Positive response is received from

Positive response is received from

4

**Step 2** [REST Server Application]

**Step 3** [REST Client Application]

Status: <Status5> URI : http://<host-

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

**Step 4** [REST Server Application]

**Step 5** [REST Client Application]

**Step 6** [REST Server Application]

**Step 7** [REST Client Application]

**Step 8** [REST Server Application]

28 of 105

Server Response: HTTP/1.1 200 OK

(change status 5 to status 6)

name>:<port>/SERVICE2/Resource5/Element5/<Status>

name>:<port>/SERVICE2/Resource5/Element5/Status6

name>:<port>/SERVICE2/Resource5/Element5/<Status>

Send Request to get status of Resource5/Element5

name>:<port>/SERVICE2/Resource5/Element5/?Status

name>:<port>/SERVICE2/Resource5/Element5/<Status>

URI: http://<host-name>:<port>/SERVICE2/Resource6

name>:<port>/SERVICE2/Resource6/Element6/<Status>

5

— AUTOSAR CONFIDENTIAL —

Send Request to update Resource5/Element5

Positive response is received from

Positive response is received from

Positive response is received from

Server.

Server.

Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

Send Request to create Resorce6/Element7

Server Response: HTTP/1.1 201 Created

Send Request to get details of Resource6

Server Response: HTTP/1.1 200 OK

Send Request to delete [Element7]

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resource6

http://<host-name>:<port>/SERVICE2/Resource6/Element7

http://<host-name>:<port>/SERVICE2/Resource6/Element7

URI: http://<host-name>:<port>/SERVICE2/Resource6

name>:<port>/SERVICE2/Resource6/Element6/<Status>

name>:<port>/SERVICE2/Resource6/Element7/<Status>

http://<host-name>:<port>/SERVICE2/Resource6/Element7

http://<host-name>:<port>/SERVICE2/Resource6/Element7

URI: http://<host-name>:<port>/SERVICE2/Resource6 5

5

— AUTOSAR CONFIDENTIAL —

**Step 9** [REST Client Application]

URI:

**Step 10** [REST Server Application]

URI :

**Step 11** [REST Client Application]

**Step 12** [REST Server Application]

**Step 13** [REST Client Application]

URI:

**Step 14** [REST Server Application]

URI :

**Step 15** [REST Client Application]

29 of 105

Method: GET

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

URI : http://<host-

Method: DELETE

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Method: POST

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Positive response is received from

Negative response is received from

Positive response is received from

Server.

Server.

Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

4

name>:<port>/SERVICE2/Resource6/Element6/<Status>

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

without changing any application code.

**ID** STS\_REST\_00003 **State** Draft

**Step 20** [REST Server Application]

30 of 105

Server Response: HTTP/1.1 200 OK

URI: http://<host-name>:<port>/SERVICE5

URI: http://<host-name>:<port>/SERVICE5

URI: http://<host-name>:<port>/SERVICE1/Resource1

URI: http://<host-name>:<port>/SERVICE1/Resource2

URI: http://<hostname>:<port>/SERVICE1/Resource1/<status>

URI: http://<hostname>:<port>/SERVICE1/Resource2/<status>

<span id="page-29-0"></span>**4.3.3 [STS\_REST\_00003] Portability of RESTful adaptive applications**

**Test Objective** To verify that the same RESTful adaptive application can be used with HTTP/1.1 or a IPC binding

5

— AUTOSAR CONFIDENTIAL —

Send an invalid URI Request

Server replies with Status: 404

Send multiple requests from client.

**Step 16** [REST Server Application]

**Step 17** [REST Client Application]

**Step 18** [REST Server Application]

**Step 19** [REST Client Application]

4

**Summary** - Client Application [APP1] has two instances one is in vehicle ECU [ECU1] and another is in backend [ECU2]. While Server Application [APP2] is in vehicle ECU [ECU1] only.

**Step 2** [REST Server Application] [APP2] [ECU1] Positive response is received from

**Step 4** [REST Server Application] [APP2] [ECU1] Positive response is received from

[RS\_CM\_00301], [RS\_CM\_00305], [RS\_CM\_00306], [RS\_CM\_00308], [RS\_CM\_00307],

5

— AUTOSAR CONFIDENTIAL —

- Server application [APP2] provides a service [SERVICE2] with resource [Resource1] service [SERVICE2] is requested by [APP1] by HTTP and inter Process Communication (IPC). - Response from server is processed and then client unsubscribe from the event.

- Client is stopped. Note: In-vehicle ECU instance of [APP1] uses IPC to request the service while

Server.

Server

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Request is sent and response is received from server.

instance of [APP1] in backend request [SERVICE2] using HTTP.

**Test Steps Pass Criteria**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

31 of 105

REST

[RS\_CM\_00301]

**Pre-conditions** - [REST Tester] is connected to ECU.

- ECU is in Machine State Parking.

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Step 1** [REST Client Application] [APP1] [ECU1] Send Request (using IPC) to get status of Resource1

**Step 3** [REST Client Application] [APP1] [ECU2] Send Request (using HTTP) to get status of Resource1

**Test Objective** To verify the Abstraction of the used payload format (e.g. JSON or XML). **ID** STS\_REST\_00004 **State** Draft

<span id="page-30-0"></span>**4.3.4 [STS\_REST\_00004] Data Representation**

REST

[RS\_CM\_00313]

STC\_REST\_00002

RESTful API is configured

STC\_REST\_00002

RESTful API is configured

Positive response is received from

Positive response is received from

Server.

Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

- Response from server is processed and then client unsubscribe from the event.

- Request is sent and response is received from server as Object Graph having payload format JSON

**Summary** - Client and Server Applications communicates as per RESTful communication.

(GET/PUT/ POST/DELETE/OPTIONS).

- ECU is in Machine State Parking.

Server Response: HTTP/1.1 200 OK Content-Type: <application/json>

Server Response: HTTP/1.1 200 OK Content-Type: <application/xml>

<resource>Resource1</resource>

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1//Resource1/Element1/<Status>

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

5

5

— AUTOSAR CONFIDENTIAL —

**Test Steps Pass Criteria**

or XML.

**Step 1** [REST Client Application]

**Step 2** [REST Server Application]

**Step 3** [REST Client Application]

**Step 4** [REST Server Application]

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI: http://<host-

<resources>

32 of 105

**Main Test Execution**

- Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

- First client is set up and request is created with URI and Methods

> Response is rejected due to mismatch in Content type.

> Response is rejected due to mismatch in Content type.

4

4

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1//Resource1/Element1/<Status>

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

**Step 5** [REST Client Application]

**Step 6** [REST Server Application]

**Step 7** [REST Client Application]

**Step 8** [REST Server Application]

33 of 105

<status>Status1</status>

<status>Status2</status>

Positive Handshake Response is

received from Server.

<span id="page-33-0"></span>**4.3.5 [STS\_REST\_00005] Event communication with Web-sockets**

**Summary** - Client sends a handshake request to server to establish Websocket connection. - Server returns a Websocket handshake response.

> - Once the connection is established both client and server can listen for events. - Event subscription message is sent as JSON over Websocket channel. - Then Event cancellation message is sent as JSON over Websocket channel - Response from server is processed and then client unsubscribe from the event.

**Test Objective** To verify the event-based communication with the Websocket protocol. **ID** STS\_REST\_00005 **State** Draft

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

REST

[RS\_CM\_00314]

STC\_REST\_00001

- Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

- ECU is in Machine State Parking.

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

**Step 2** [REST Server Application]

channel.

34 of 105

"type": "subscribe"

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Step 1** [REST Client Application] Send handshake request to server to establish Websocket connection. GET /<protocol> HTTP/1.1 Host: server.<URL> Upgrade: websocket Connection: Upgrade

**Test Steps Pass Criteria**

RESTful API is configured

received from Server.

received from Server.

Server.

Positive Subscription Response is

Positive cancellation Response is

Error message is received from

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 4** [REST Server Application]

**Step 6** [REST Server Application]

**Step 8** [REST Server Application]

35 of 105

Server Responses to subscription message

Server Responses to cancellation message

Server sends the Event error messages as JSON over the

**Step 7** [REST Client Application] Request Error message from server.

**Step 5** [REST Client Application] Event cancellation message is sent as JSON over Websocket channel

"type": "unsubscribe"

Websocket channel. "type": "error"

<span id="page-35-0"></span>**5 Test configuration and test steps for Execution**

**Figure 5.1: Illustration of test setup for Execution Management.**

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [APP2],

The communication between Exec Tester and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Management**

<span id="page-35-2"></span>**5.1.1 Test configurations**

<span id="page-35-3"></span>**5.1.1.1 STC\_EMO\_00001**

[APP3], [APP4] and [APP5].

36 of 105

**Configuration ID** STC\_EMO\_00001

**Description** Standard Jenkins server for Execution Management test

The Exec Tester is supposed to check the pass criteria.

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-35-1"></span>**5.1 Test System**

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [APP2],

The communication between Exec Tester and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Description** Standard Jenkins server for Execution Management test

The Exec Tester is supposed to check the pass criteria.

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

**5.1.1.1.1 Machine Manifest**

**5.1.1.1.2 Application Manifest**

**Application Name APP2**

**Application Name APP3**

**Application Name APP4**

**Application Name APP5**

<span id="page-36-0"></span>**5.1.1.2 STC\_EMO\_00002**

**Configuration ID** STC\_EMO\_00002

[APP3], [APP4], [APP5] and [APP6].

37 of 105

**Machine States**

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

*Off Running Fallback*

*Diag*

*Off On*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig machineMode *Driving*

Process ModeDependentStartupConfig functionGroup [FG2].*Activate*

**Description** Standard Jenkins server for Execution Management test

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

Process ModeDependentStartupConfig functionGroup [FG2].*On* and [FG2].*Activate*

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [APP2],

— AUTOSAR CONFIDENTIAL —

*Activate*

executionDependency [APP2].*Running*

executionDependency [APP3].*Running*

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**5.1.1.2.1 Machine Manifest**

**5.1.1.2.2 Application Manifest**

**Application Name APP2**

**Application Name APP3**

**Application Name APP4**

**Application Name APP5**

**Application Name APP6**

<span id="page-37-0"></span>**5.1.1.3 STC\_EMO\_00003**

[APP3], [APP4] and [APP5].

38 of 105

**Configuration ID** STC\_EMO\_00003

**Machine States**

**Function Groups**

**FG1**

**FG2**

The Exec Tester is supposed to check the pass criteria.

**5.1.1.3.1 Machine Manifest**

**5.1.1.3.2 Application Manifest**

**Application Name APP2**

**Application Name APP3**

**Application Name APP4**

**Application Name APP5**

**Application Name APP2**

**Application Name APP3**

**Application Name APP4**

**Application Name APP5**

39 of 105

**5.1.1.3.3 ProcessToMachineMapping**

**Machine States**

The communication between Exec Tester and the applications on the ECU may take

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

place over the Diagnostics functional cluster in form of diagnostic messages.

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

<span id="page-39-0"></span>**5.1.1.4 STC\_EMO\_00004**

[APP3] and [APP4].

**Machine States**

**Function Groups**

**FG1**

40 of 105

**5.1.1.4.1 Machine Manifest**

**5.1.1.4.2 Application Manifest**

Process ModeDependentStartupConfig

Process ModeDependentStartupConfig

**Application Name APP2**

**Application Name APP3**

**Configuration ID** STC\_EMO\_00004

**Description** Standard Jenkins server for Execution Management test

The Exec Tester is supposed to check the pass criteria.

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [APP2],

The communication between Exec Tester and the applications on the ECU may take

*Startup (Initial Mode)*

*Shutdown Restart Driving*

*Parking*

*Activate*

machineMode *Driving*

machineMode *Driving*

executionDependency [APP2].*Running* schedulingPolicy *schedulingPolicyOther*

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

schedulingPriority 3

schedulingPriority 0

schedulingPolicy *schedulingPolicyRoundRobin*

*Off On*

5

— AUTOSAR CONFIDENTIAL —

place over the Diagnostics functional cluster in form of diagnostic messages.

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

4

functionGroup [FG1].*On*

functionGroup [FG1].*On*

functionGroup [FG2].*On*

schedulingPriority 2

startupConfig

schedulingPolicy *schedulingPolicyFifo*

schedulingPriority 4

schedulingPriority 1

startupConfig

schedulingPolicy *schedulingPolicyFifo*

schedulingPolicy *schedulingPolicyRoundRobin*

environmentVariable Key : APP\_PATH Value : /home/user1

environmentVariable Key : APP\_PATH Value : /home/user2

optionArgument : inputfile\_2 CommandLineOptionKindEnum : commandLineLongForm optionName : filename

startupOption

optionArgument : inputfile\_1 CommandLineOptionKindEnum : commandLineLongForm optionName : filename

startupOption

**Application Name APP4**

**Application Name APP5**

Process ModeDependentStartupConfig

Process1 ModeDependentStartupConfig

Process2 ModeDependentStartupConfig

**5.1.1.4.3 Process Configuration**

41 of 105

**Process Name Executable Reference**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

*APP2Process APP2Exec APP3Process APP3Exec APP4Process APP4Exec APP5Process1 APP5Exec APP5Process2 APP5Exec*

> Machine State for ECU2 is changed to *Parking*.

[APP2] is not executed.

[APP3] is not executed.

[APP4] is not executed.

[APP5] is not executed.

Machine State for ECU2 is changed to *Driving*.

<span id="page-41-1"></span>**5.2.1 [STS\_EMO\_00001] Startup of applications with change of machine state.**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State and that applications associated with the new Machine State are started.

• Machine State Driving, in which all System Test Applications [APP2], [APP3], [APP4] and [APP5]

A change of Machine State from *Startup* to *Parking* is requested and it is verified that [APP2], [APP3],

A change of Machine State from *Parking* to *Driving* is requested and the startup of the applications

[APP2], [APP3], [APP4] and [APP5] associated with this Machine State is verified.

**ID** STS\_EMO\_00001 **State** Draft

Execution Management

STC\_EMO\_00001

**Summary** When initialized the system state is *Startup*.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

[RS\_EM\_00100], [RS\_EM\_00101]

shall start is defined.

[APP4] and [APP5] are not started.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Query execution status of [APP2].

Query execution status of [APP3].

Query execution status of [APP4].

Query execution status of [APP5].

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Parking* for ECU2.

Request change of Machine State to *Driving* for ECU2.

Request for change of Machine State to *Driving* from Execution

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Request for change of Machine State to *Parking* from Execution

<span id="page-41-0"></span>**5.2 Test cases**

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

**Step 7** [Exec Tester]

**Step 8** [SM]

42 of 105

Manager.

Manager.

[APP2] is executed.

[APP3] is executed.

[APP4] is executed.

[APP5] is executed.

4

<span id="page-42-0"></span>**5.2.2 [STS\_EMO\_00002] Shutdown of applications with change of machine**

- Machine State Driving, in which all System Test Applications [APP2], [APP3], [APP4] and [APP5] shall

[APP2], [APP3], [APP4] and [APP5] is verified by logging the messages at the termination of application.

- Applications [APP2], [APP3], [APP4] and [APP5] are registered for logging and default log level is set to

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Summary** A change of Machine State from *Driving* to *Shutdown* is requested and the Shutdown of the applications

5

— AUTOSAR CONFIDENTIAL —

**Test Objective** Verification, that the execution management functional cluster executes a well-defined shutdown sequence for all configured and running applications, When shut-down is initiated

**ID** STS\_EMO\_00002 **State** Draft

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

43 of 105

**state to Shutdown**

Execution Management

STC\_EMO\_00001

start is defined.

[RS\_EM\_00100], [RS\_EM\_00101]

- ECU ID for ECU2 is set to ECU2 - [APP2] has LT Application ID APPID2. - Context ID for [APP2] is set to CTX2 - [APP3] has LT Application ID APPID3. - Context ID for [APP3] is set to CTX3 - [APP4] has LT Application ID APPID4. - Context ID for [APP4] is set to CTX4 - [APP5] has LT Application ID APPID5. - Context ID for [APP5] is set to CTX5

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Verbose.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

- ECU2 is in Machine State Driving. - Operating system on ECU2 has booted.

Query execution status of [APP2].

Query execution status of [APP3].

Query execution status of [APP4].

Query execution status of [APP5].

> Machine State for ECU2 is changed to *Shutdown*.

Message with context ID CTX2 and application ID APPID2 is received which is logged at [APP2] application termination Message with context ID CTX3 and application ID APPID3 is received which is logged at [APP3] application termination Message with context ID CTX4 and application ID APPID4 is received which is logged at [APP4] application termination Message with context ID CTX5 and application ID APPID5 is received which is logged at [APP5] application termination

4

<span id="page-43-0"></span>**5.2.3 [STS\_EMO\_00003] Ordered Startup and Shutdown of Executables based**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State

with other processes. Also to verify the ordered shutdown of the processes.

**ID** STS\_EMO\_00003 **State** Draft

[RS\_EM\_00100], [RS\_EM\_00101], [RS\_EM\_00103]

and that applications associated with the new Machine State are started considering the dependency

- Machine State *Driving*, in which System Test Applications [APP2], [APP3] and [APP4] shall start is defined. Dependency with other process is configured as mentioned in section 5.2.1.2.2 Application

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5

— AUTOSAR CONFIDENTIAL —

**on the dependency with other processes**

Execution Management

STC\_EMO\_00002

- ECU ID for ECU2 is set to *ECU2* - [APP2] has LT Application ID *APPID2* - Context ID for [APP2] is set to *CTX2* - [APP3] has LT Application ID *APPID3*

Manifest.

**Test Steps Pass Criteria**

Request for change of Machine State to *Shutdown* from Execution

Observe the log for applications [APP2], [APP3], [APP4] and [APP5]

Request change of Machine State to *Shutdown* for ECU2.

**Main Test Execution**

**Step 2** [SM]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

44 of 105

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

Manager.

> Machine State for ECU2 is changed to *Driving*.

Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [APP2] application startup

Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [APP3] application startup

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [APP4] application startup

Machine State for ECU2 is changed to *Parking*.

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [APP4] application termination

4

- Context ID for [APP3] is set to *CTX3* - [APP4] has LT Application ID *APPID4* - Context ID for [APP4] is set to *CTX4* - [APP5] has LT Application ID *APPID5* - Context ID for [APP5] is set to *CTX5* - [APP6] has LT Application ID *APPID6* - Context ID for [APP6] is set to *CTX6*

**Summary** When initialized the system state is *Startup*.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 8** [Exec Tester]

**Step 7** [SM]

45 of 105

Manager.

Manager.

4

A change of Machine State from *Startup* to *Driving* is requested and the startup of the applications [APP2], [APP3] and [APP4] associated with this Machine State are verified in the order of [APP2], [APP3]

A change of Machine State from *Driving* to *Parking* is requested and the termination of the applications [APP2], [APP3] and [APP4] is verified in the order of [APP4], [APP3] and [APP2] by logging the

and [APP4] by logging the messages at the Start of application processes.

messages at the termination of application processes.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Observe the log for applications [APP2]

Observe the log for applications [APP3]

Observe the log for applications [APP4]

Observe the log for applications [APP4]

Request change of Machine State to *Shutdown* for ECU2.

Request for change of Machine State to *Parking* from Execution

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

- Software components on ECU2 are initialized.

- ECU2 is in Machine State *Startup*. - Function Group State for [FG2] is *Off*. - Operating system on ECU2 has booted.

> Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [APP3] application termination

> Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [APP2] application termination

> Function Group State [FG2] for ECU2 is changed to *On*.

[APP5] is executed.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

<span id="page-45-0"></span>**5.2.4 [STS\_EMO\_00004] Startup of applications with change of Function Group**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Function Group State and that Applications associated with the new Function Group State are started.

- Function Group State *Activate* and Function Group State *On* of [FG2] in which System Test Application

- Function Group State *Activate* of [FG2] in which System Test Application [APP6] shall start is defined

A change of Function Group State of [FG2] to *On* is requested and the startup of the application [APP5]

A change of Function Group State of [FG2] to *Activate* is requested and the startup of [APP6] associated

**ID** STS\_EMO\_00004 **State** Draft

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**state**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

46 of 105

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

Observe the log for applications [APP3]

Observe the log for applications [APP2]

Execution Management

STC\_EMO\_00002

[RS\_EM\_00100], [RS\_EM\_00101]

[APP5] shall start is defined.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Execution Manager.

Query execution status of [APP5].

**Summary** When initialized the Function Group State of [FG2] is *Off*.

with this Function Group State is verified.

- Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Function Group State [FG2] to *On*.

**Test Steps Pass Criteria**

Request for change of Function Group State [FG2] to *On* from

5

— AUTOSAR CONFIDENTIAL —

associated with this Function Group State is verified.

> Function Group State [FG2] for ECU2 is changed to *Activate*.

[APP6] is executed.

Machine State for ECU2 is changed to *Driving*.

4

<span id="page-46-0"></span>**5.2.5 [STS\_EMO\_00005] Execution Management shall prevent Processes from**

- Machine State Driving, in which all System Test Applications [APP2] and [APP3] shall start is defined

Create or fork a Process from [APP2] Process and verify that no child Processes are created from

Execute [APP5] Process from [APP3] Process and verify that the [APP5] Process is not invoked from

- Each of the Applications [APP2], [APP3], [APP4] and [APP5] have one Executable invoked by a Process

and Machine State Parking in which Applications [APP4] and [APP5] shall start is defined.

**Summary** A change of Machine State from *Startup* to *Driving* is requested. Start of [APP2] and [APP3] Processes

**Test Objective** Verification that the execution management shall prevent Processes from directly starting other

**ID** STS\_EMO\_00005 **State** Draft

Request change of Function Group State [FG2] to *Activate*.

Request for change of Function Group State [FG2] to *Activate* from

**Step 4** [Exec Tester]

**Step 6** [Exec Tester]

Execution Manager.

Query execution status of [APP6].

**directly starting other Processes**

Execution Management

[RS\_EM\_00009]

STC\_EMO\_00003

[APP2] Process.

[APP3] Process.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

from Execution Manager is checked.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to Driving for ECU2.

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Processes

**Step 5** [SM]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

47 of 105

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

Manager.

> Received the Process ID of Execution Manager.

> Received the Process ID of

The Parent Process ID of [APP2] Process is received as

No child Processes of [APP2] Process shall be received.

[APP5] Process is not executed

*EXMPID*(1)

*EXMPID*(1)

[APP2] Process *APP2PID*

4 **Step 3** Query execution status of [APP2] [APP2] Process is executed

**Step 9** Query execution status of [APP3] [APP3] Process is executed

<span id="page-47-0"></span>**5.2.6 [STS\_EMO\_00006] Execution Management shall create one POSIX pro-**

**scheduling policy and priority configured in the Execution Manifest**

**Test Objective** Verification that the one POSIX process is created for each Executable instance configured and the

**cess for each Executable instance and shall launch the process with the**

scheduling policy and priority for the process is assigned as specified in the Execution Manifest.

- Machine State Driving, in which Processes [APP2].Process and [APP3].Process shall start is defined

The scheduling policy and scheduling priority are configured as schedulingPolicyRoundRobin and 3 respectively for [APP2].Process and schedulingPolicyOther and 0 respectively for [APP3].Process - Function Group State On of [FG2] in which Process [APP4].Process shall start is defined with

**Step 4** [APP2]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 8** [Exec Tester]

**Step 10** [APP3]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

48 of 105

Fork or create a Process from [APP2]

Get the Process ID of [APP2] Process

Get the Process ID of the Execution Manager

Get the Parent Process ID of [APP2] Process

Get the Child Processes of Process ID *APP2PID*

Execute or Invoke [APP5] Process from [APP3] Process

**ID** STS\_EMO\_00006 **State** Draft

with [APP3].Process having dependency on [APP2].Process

scheduling policy as schedulingPolicyFifo and scheduling priority 4.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Execution Management

[RS\_EM\_00002]

STC\_EMO\_00004

> Machine State for ECU2 is changed to *Driving*.

[APP2] Process is executed

Received the Process ID of Execution Manager.

Received the Process ID of

The Parent Process ID of [APP2] is received as *EXMPID*

Scheduling policy is received as

Scheduling priority is received

Received the Process ID of

The Parent Process ID of [APP3] is received as *EXMPID*

Scheduling policy is received as

Scheduling priority is received

*EXMPID*(1)

SCHED\_RR

[APP3] Process. *APP3PID*

SCHED\_OTHER

as 3

as 0

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[APP2] Process. *APP2PID*

4

Start of [APP2].Process from the Execution Manager with the configured scheduling policy

the start of [APP2].Process, since [APP3].Process has dependency on [APP2].Process A change of Function Group State of [FG1] to On is requested and the startup of the Process [APP4].Process is verified with the configured scheduling policy (schedulingPolicyFifo) and scheduling

(schedulingPolicyRoundRobin) and priority (3) is checked. Start of [APP3].Process from the Execution Manager with the configured scheduling policy (schedulingPolicyOther) and priority (0) is checked after

**Summary** A change of Machine State from Startup to Driving is requested.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to Driving for ECU2.

Query execution status of [APP2] Process

Get the Process ID of the [APP2] Process

Get the scheduling policy of [APP2] Process

Get the scheduling priority of [APP2] Process

Get the Process ID of the [APP3] Process

Get the scheduling policy of [APP3] Process

Get the scheduling priority of [APP2] Process

Request change of Function Group State [FG2] to *On*.

5

— AUTOSAR CONFIDENTIAL —

Get the Parent Process ID of [APP3]

Get the Parent Process ID of [APP2]

Get the Process ID of the Execution Manager

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

priority (4).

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

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

**Step 13** [SM]

49 of 105

Manager.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

> Function Group State [FG2] for ECU2 is changed to *On*.

Received the Process ID of

The Parent Process ID of [APP4] is received as *EXMPID*

Scheduling policy is received as

Scheduling priority is received

[APP4] Process. *APP4PID*

SCHED\_FIFO

as 4

4

<span id="page-49-0"></span>**5.2.7 [STS\_EMO\_00007] Execution Management shall support multiple instan-**

**Test Objective** Verification that Execution Management shall support multiple instantiation of Executable from different

**tiation of Executable with different startup parameters from different Pro-**

Function Group State *On* of [FG1] in which Process [APP5].Process1 shall start is defined with following

Function Group State *On* of [FG1] in which Process [APP5].Process2 shall start is defined with following

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Request for change of Function Group State [FG2] to *On* from

Get the Process ID of the [APP4] Process

Get the scheduling policy of [APP4] Process

Get the scheduling priority of [APP4] Process

POSIX processes with different startup parameters. **ID** STS\_EMO\_00007 **State** Draft

schedulingPolicy : schedulingPolicyRoundRobin

Environment Variable : APP\_PATH = /home/user1

Environment Variable : APP\_PATH = /home/user2

StartupOption : filename = inputfile\_1

schedulingPolicy : schedulingPolicyFifo

StartupOption : filename = inputfile\_2

Execution Management

[RS\_EM\_00010]

STC\_EMO\_00004

StartupConfig

StartupConfig

schedulingPriority : 1

schedulingPriority : 2

Get the Parent Process ID of [APP4]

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

50 of 105

Execution Manager.

> Function Group State [FG1] for ECU2 is changed to *On*.

[APP5].Process1 is executed

Received the Process ID of

Scheduling policy is received as

Scheduling priority is received

[APP5].Process1 *APP5PID1*

SCHED\_RR

as 1

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4 **Summary** A change of Function Group State of [FG1] to *On* is requested. startup of the Process [APP5].Process1

and [APP5].Process2 with different startup parameters as specified below:

scheduling policy : schedulingPolicyRoundRobin

environment variable : APP\_PATH = /home/user1

environment variable : APP\_PATH = /home/user2

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Function Group State [FG1] to *On*.

Query execution status of [APP5].Process1

Get the Process ID of the [APP5].Process1

Get the scheduling policy of [APP5].Process1

Get the scheduling priority of [APP5].Process1

**Test Steps Pass Criteria**

Request for change of Function Group State [FG1] to *On* from

5

— AUTOSAR CONFIDENTIAL —

A change of Function Group State of [FG2] to *On* is requested. startup of the Process [APP5].Process2

It is verified that the same Executable *APP5Exec* is invoked from both the Processes [APP5].Process1

Note: *APP5Exec* shall invoke a main program with 3 arguments which specifies argument count,

is verified

is verified

[APP5].Process1

[APP5].Process2

scheduling priority : 2

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Execution Manager

Read the arguments

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

51 of 105

**Step 7** [APP5].Process1

scheduling priority : 1

argument : filename = inputfile\_1

argument : filename = inputfile\_2

argument list and environment list.

- ECU2 is in Machine State *Startup*. - ECU2 Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

scheduling policy : schedulingPolicyFifo

received is

/home/user1

Check if only one argument is received and the argument

filename = inputfile\_1

Check if the environment variable APP\_PATH has

Function Group State [FG2] for ECU2 is changed to *On*.

[APP5].Process2 is executed

Received the Process ID of

Scheduling policy is received as

Scheduling priority is received

Check if only one argument is received and the argument

filename = inputfile\_2

Check if the environment variable APP\_PATH has

[APP5].Process2 *APP5PID2*

SCHED\_FIFO

as 2

received is

/home/user2

4

**Step 8** [Exec Tester]

**Step 9** [APP5].Process1

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 13** [Exec Tester]

**Step 14** [Exec Tester]

**Step 15** [Exec Tester]

**Step 16** [Exec Tester]

**Step 18** [Exec Tester]

**Step 17** [APP5].Process2

**Step 19** [APP5].Process1

**Step 20** [Exec Tester]

**Affected Functional Cluster**

52 of 105

**Step 12** [SM]

Get the arguments of [APP5].Process1

Get the environment variables of [APP5].Process1

Query execution status of [APP5].Process2

Get the Process ID of the [APP5].Process2

Get the scheduling policy of [APP5].Process2

Get the scheduling priority of [APP5].Process2

Get the environment variables of [APP5].Process2

**ID** STS\_EMO\_00008 **State** Draft

<span id="page-51-0"></span>**5.2.8 [STS\_EMO\_00008] Execution Management shall support self initiated**

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that Execution Management shall support self initiated graceful shutdown of processes.

Get the arguments of [APP5].Process2

Read the environment variables

**graceful shutdown of Processes**

Execution Management

Request change of Function Group State [FG2] to *On*.

Request for change of Function Group State [FG2] to *On* from

Read the environment variables

Execution Manager

Read the arguments

> Machine State for ECU2 is changed to *Driving*.

[APP2] Process is executed

Received the Process ID of

Check if *APP2PID* does not exist in the list of currently running process

[APP2] Process *APP2PID*

4

Machine State Driving, in which all System Test Applications [APP2] shall start is defined

Initiate self termination from [APP2] Process and check that Execution Manager supports the self

**Summary** A change of Machine State from Startup to Driving is requested. Start of [APP2] Process is checked.

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 5** [APP2] Process

**Step 6** [APP2] Process

**Step 7** [Exec Tester]

53 of 105

Manager.

[RS\_EM\_00011]

STC\_EMO\_00003

initiated shutdown of Process **Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

> - ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [APP2] Process

Get the Process ID of the [APP2] Process1

Report kTerminating state using API

Get the list of currently running process

Exit from [APP2] Process

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

ExecutionClient::ReportExecutionState to Execution Manager

<span id="page-52-0"></span>**5.2.9 [STS\_EMO\_00009] Execution Management shall support binding of pro-**

**Test Objective** Verification that the Execution Management shall support the binding of processes and its associated

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**cesses and its associated threads to specified set of cores**

threads to specific set of cores as specified in the Execution Manifest.

**ID** STS\_EMO\_00009 **State** Draft

> Machine State for ECU2 is changed to *Driving*.

[APP2] Process is executed

Received the Process ID of

Check if the [APP2] Process is running in core 1 or 2

*APP2ProcThread1* is running in

*APP2ProcThread1* is running in

[APP2] Process *APP2PID*

Check if the thread

Check if the thread

core 1 or 2

core 1

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

- [APP2].Process and [APP3].Process are mapped to cores 1 and 2 - [APP4].Process and [APP5].Process are mapped to cores 3 and 4

**Summary** A change of Machine State from Startup to Driving is requested.

core 3, since core 3 is not set for [APP2] Process

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Query execution status of [APP2] Process

Get the Process ID of the [APP2] Process1

Get the core in which [APP2] Process is running

Assign core 1 to the thread *APP2ProcThread1*

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

Create a thread *APP2ProcThread1* inside the [APP2] Process

Get the core in which the thread *APP2ProcThread1* is running

Get the core in which the thread *APP2ProcThread1* is running

5

— AUTOSAR CONFIDENTIAL —

configured in the Execution Manifest.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

- Machine State Driving, in which all System Test Applications [APP2], [APP3], [APP4] and [APP5] shall

Start of [APP2] Process is checked. Also it is checked that [APP2] Process runs on core 1 and 2 as

Threads are created inside the [APP2] Process and it is checked that threads are running on core 1 or 2. Assign core 1 to thread created inside [APP2] Process and it is checked that the thread runs in core 1. Assign core 3 to thread created inside [APP2] Process and it is checked that the thread does not run in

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

**Step 6** [APP2] Process

**Step 7** [Exec Tester]

**Step 8** [APP2] Process

**Step 9** [Exec Tester]

54 of 105

Manager.

Execution Management

[RS\_EM\_00008]

STC\_EMO\_00003

start is defined

Check if the thread

Check if the thread

core 1 or 2

core 1 or 2

*APP2ProcThread2* is running in

*APP2ProcThread2* is running in

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Create a thread *APP2ProcThread2* inside the [APP2] Process

Get the core in which the thread *APP2ProcThread2* is running

Get the core in which the thread *APP2ProcThread2* is running

Assign core 3 to the thread *APP2ProcThread2*

**Step 10** [APP2] Process

**Step 11** [Exec Tester]

**Step 12** [APP2] Process

**Step 13** [Exec Tester]

55 of 105

<span id="page-55-0"></span>**6 Test configuration and test steps for Diagnostics**

The Jenkins Server running the job with the [Diagnostic Tester] is connected via Ethernet to [ECU1] hosting the System Test Application [APP1] respectively. The [Diagnostic Tester] will open TCP connections on port 13400 and send diagnostic data as UDS re-

**Figure 6.1: Illustration of test setup for Diagnostics.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-55-1"></span>**6.1 Test System**

quests in DoIP packets.

56 of 105

<span id="page-55-2"></span>**6.1.1 Test configurations**

**Configuration ID** STC\_DIAG\_00001

**Description** Standard Jenkins server for diagnostic test **ECU 1** Intel Minnowboard Turbot, 192.168.100.5

**Jenkins** Jenkins Server, 192.168.100.10

> Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

<span id="page-56-1"></span>**6.2.1 [STS\_DIAG\_00001] Utilization of Diagnostic service ReadDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service ReadDataByIdentifier (0x22) by external Tester

• Service instance with DID <0x0099> is NOT configured. **Summary** This basic test tries to query the value of a variable contained by [APP1] on [ECU1] over the AP

• Service instance for service ReadDataByIdentifier with DID <0x0001> is configured.

Diagnostics Module. The UDS service ReadDataByIdentifier (0x22) is used. The AP Diagnostics Module has to call a service in the Application Layer to retrieve the requested information and send it back as UDS response. If an unknown identifier is queried, a negative response must be sent.

**(0x22) by external Tester via UDS messages over DoIP.**

via UDS messages over DoIP.

Diagnostic

STC\_DIAG\_00001

- Diagnostics module:

**ID** STS\_DIAG\_00001 **State** Draft

RS traceability will be added in next release

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Receive UDS response and save value of <int1> in <var1>.

Start mechanism to change the value of <int1> by <delta>.

Start mechanism to read value of <int1> and return it as DID

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send UDS Request to query value of <int1>:

Start mechanism to read the value of <int1>.

Send UDS Request to query value of <int1>:

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

<span id="page-56-0"></span>**6.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 2** [APP1]

**Step 4** [APP1]

**Step 6** [APP1]

57 of 105

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

data.

**Configuration Parameters**

> than <var1> by <delta> i.e. <var2>=<var1> + <delta>.

0x7F 0x22 0x31.

Positive response received (0x62 ...). Payload of UDS response contains DID data. Compare values of <var1> and <var2>. <var2> should be greater

Tester receives negative response:

4

<span id="page-57-0"></span>**6.2.2 [STS\_DIAG\_00002] Utilization of Diagnostic service RoutineControl (0x31)**

**Test Objective** Verification of correct behavior of Diagnostic service RoutineControl (0x31) by external Tester via UDS

[SERVICE1] in [APP1] - In this [SERVICE1], two different contents are available

available in Extended Diagnostic Session. • Service Diagnostic Session Control is configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. - [APP1] sends <Content1> via [SERVICE1]. **Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

**Test Steps Pass Criteria**

**Summary** This test tries to start a routine in [APP1] over the AP Diagnostics Module and the UDS service

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Service instance for service RoutineControl with RID <0x0001> is configured and only

RoutineControl (0x31). In DefaultSession, execution is not allowed and a negative response is sent. After switching to ExtendedDiagnosticSession, the routine is started and a positive response is sent.

Receive UDS response and save value of <int1> in <var2>.

Send UDS Request to query data with a non-implemented

**by external Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00002 **State** Draft

RS traceability will be added in next release

- The following service is configured

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

messages over DoIP.

STC\_DIAG\_00001

• <Content1> • <Content2> - Diagnostics module:

Diagnostic

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

58 of 105

**Configuration Parameters**

DID:

(0x7F 0x31 0x7F).

0x03).

<Content2>

Negative response received: Service Not Supported in Active Session

Positive response received (0x50

Content of Service is changed to

Positive response received (0x71 ...).

4

Send UDS request to change content of [SERVICE1]:

Send UDS request to start an Extended Diagnostic Session:

Send UDS request to change content of [SERVICE1] from

Start mechanism to change content of [SERVICE1] from

<span id="page-58-0"></span>**6.2.3 [STS\_DIAG\_00003] Utilization of Diagnostic service TesterPresent (0x3E)**

**Test Objective** Verification of correct behavior of Diagnostic service TesterPresent (0x3E) by External Tester via UDS

5

— AUTOSAR CONFIDENTIAL —

• Service instance for service RoutineControl with RID <0x0001> is configured and only

• Service Diagnostic Session Control and Extended Diagnostic Session time out is configured.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Return from Subfunction Start of Routine with RID

**by External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00003 **State** Draft

RS traceability will be added in next release

• TesterPresent is configured.

available in Extended Diagnostic Session.

UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

UDS-Payload: 0x10 0x03

<Content1> to <Content2>: UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

<Content1> to <Content2>

Receive UDS response.

messages over DoIP.

STC\_DIAG\_00001

Diagnostics module:

Diagnostic

<0x0001>.

UDS-Service: DiagnosticSessionControl

**Step 1** [Diagnostic Tester]

**Step 2** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [APP1]

**Step 5** [APP1]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

59 of 105

**Step 6** [Diagnostic Tester]

Positive response received

Positive response received

Positive response received

Negative response received: Service Not Supported in Active Session (0x7F 0x31 0x7F (NRC)).

Positive response received

(0x50 0x03).

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

(0x50 0x03).

(0x7E 0x00).

(0x71 ...).

4 **Summary** TesterPresent request is sent to indicate that previously activated non-default (e.g. extended) session

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

UDS-Service: DiagnosticSessionControl(SID 0x10)

Wait for time <t1> such that <t1> is less than Diagnostic

1) <t2> is greater than Diagnostic session timer timeout. 2) <t2> is less than sum of Extended session timer and

Send UDS request RoutineControl to confirm if Extended

Send UDS request Tester Present with suppressPosRspMsg

Send UDS request to start an Extended Diagnostic Session:

**Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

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

— AUTOSAR CONFIDENTIAL —

UDS-Payload: 0x3E 0x00

Session is active.

Session is active.

UDS-Service: TesterPresent (SID 0x3E)

**Main Test Execution**

**Step 1** [Diagnostic Tester]

**Step 2** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

60 of 105

will still be active. The UDS service RoutineControl (0x31) is executed to check if Extended session is active (Any other service which is supported in extended session may be used). Positive response is received for the TesterPresent request if suppressPosRspMsgIndicationBit is set to FALSE. No response is expected (by Client) from Server if, suppressPosRspMsgIndicationBit is set to TRUE

> No response received for UDS request TesterPresent.

Positive response received

(0x71 ...).

4

<span id="page-60-0"></span>**6.2.4 [STS\_DIAG\_00004] Utilization of Diagnostic service WriteDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service WriteDataByIdentifier (0x2E) by External Tester

**Summary** This basic test tries to query the value of <int1> contained by [APP1] on [ECU1] over the AP

<int1> is read back using UDS service ReadDataByIdentifier (0x22).

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS Request to query value of <int1>:

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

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

Diagnostic

STC\_DIAG\_00001

**ID** STS\_DIAG\_00004 **State** Draft

RS traceability will be added in next release

with DID <0x0001> are configured.

Session is active.

**Step 10** [Diagnostic Tester]

**Step 11** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

61 of 105

**Step 1** [Diagnostic Tester]

**Configuration Parameters**

> Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Positive response received (0x6E ...)

Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Both values should be equal.

after successful write.

4

**Step 2** [APP1]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

<var>.

Diagnostic

STC\_DIAG\_00001

**Summary** This basic test tries to send request for

**Step 7** [APP1]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

62 of 105

Wait for invocation.

UDS-Service: WriteDataByIdentifier UDS-Payload: 0x2E ...

UDS-Service: ReadDataByIdentifier UDS-Payload: 0x22 ...

Wait for invocation.

Compare <var> and <int2> values.

Tester via UDS messages over DoIP.

**ID** STS\_DIAG\_00004 **State** Draft

RS traceability will be added in next release

Receive UDS response.

Receive UDS response with value of <int1>.

Send UDS request to query value of <int1>

Send UDS Request to overwrite value of <int1> with <int2>

Receive UDS response with value of <int1> and store it in

<span id="page-61-0"></span>**6.2.5 [STS\_DIAG\_00005] Utilization of Diagnostic service InputOutputControl ByIdentifier (0x2F) by External Tester via UDS messages over DoIP.**

**Test Objective** Verification of correct behavior of Diagnostic service InputOutputControlByIdentifier (0x2F) by External

,ResettoDefault for InputOutputControlByIdentifier for DID <0x001>are available

5

— AUTOSAR CONFIDENTIAL —

the input for DID <0x0001> and verify the output as desired

Diagnostics module: - Service instances for service InputOutputControlByIdentifier with DID <0x0001> are configured. - Methods ShortTermAdjustment , FreezeCurrentState ,ReturnControlToECU

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

ShortTermAdjustment/FreezeCurrentState/ResettoDefault/FreezeCurrentState for DID <0x001> contained by [APP1]on [ECU1] over the AP Diagnostics Module. This test tries to substitute values of

> Implementation of method ShortTermAdjustment for DID <0x0001> is invoked.

DID data with desired shorttermadjustment.

Implementation of method FreezeCurrentState for DID <0x0001> is invoked.

Implementation of method

ResetToDefault for DID <0x0001> is

Positive response received (0x6F ...). Payload of UDS response contains DID data reset to default .

DID data .

invoked.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Positive response received (0x6F ...). Payload of UDS response contains

Positive response received (0x6F ...). Payload of UDS response contains

4

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS Request for ShortTermAdjustment to value <x> for DID <0x0001> SID :0x2F ,InputOutputcontrolParameter = 0x03(ShortTermAdjustment) Payload : 0x2F 0x00 0x01 03 ...

Receive UDS response with desired ShortTermAdjustment

Send UDS Request to Freeze State of DID<0x001>

Receive UDS response with Current State Freezed.

<span id="page-62-0"></span>**6.2.6 [STS\_DIAG\_00006] Utilization of Diagnostic service ClearDTC (0x14) by**

**Test Objective** Verification of correct behavior of Diagnostic service ClearDTC (0x14) by External Tester via UDS

5

— AUTOSAR CONFIDENTIAL —

SID :0x2F ,InputOutputcontrolParameter = 0x02(FreezeCurrentState) UDS-Payload: 0x2F ...

Send UDS request to ResetToDefault SID :0x2F ,InputOutputcontrolParameter =

**External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00006 **State** Draft

**Main Test Execution**

**Step 2** [APP1]

**Step 5** [APP1]

**Step 8** [APP1]

**Affected Functional Cluster**

63 of 105

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

Wait for invocation.

Wait for invocation.

0x01(ResetToDefault) UDS-Payload: 0x2F ...

Wait for invocation.

Receive UDS response

messages over DoIP.

Diagnostic

Check if requested

status of cleared DTC.

Check if DTC is available.

Positive response (0x59)with no available DTC is received

If length of requested UDS request is

Negative response received (0x7F

incorrect send NRC-13.

0x14 0x13...).

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

response.

GroupofDTC<gtc1> is present in the configured group of DTC. If yes, Send

Positive response received (0x54 ...). Payload of UDS response contains

4

- Service instances for service Clear DTC(0x14) are configured.

RS traceability will be added in next release

- GroupofDTC <gtc1> is configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of Service Clear DTC is invoked.

Send UDS request to read cleared GroupofDTC<gtc1>

Invoke implementation of Diagnostic Service Read DTC

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of service Clear DTC is invoked.Check

5

— AUTOSAR CONFIDENTIAL —

STC\_DIAG\_00001

Diagnostics module:

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 2** [APP1]

**Step 5** [APP1]

**Step 8** [APP1]

64 of 105

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

event <e1> SID :0x14

Payload : 0x14 0xFF FF

Receive UDS response

related to event <e1>

Receive UDS response

Payload: 0x14 0xFF FF .

Length of requested request

Receive UDS response for Clear DTC.

SID :0x19 Payload : 0x19 ..

event <e1> SID :0x14

**Configuration Parameters**

**Summary**

Group of DTC is not available,Send

Negative response received (0x7F

NRC-31 .

0x14 0x31...)

4

<span id="page-64-0"></span>**6.2.7 [STS\_DIAG\_00007] Utilization of Diagnostic service SecurityAccess**

**Test Objective** Verification of correct behavior of Diagnostic service SecurityAccess (0x27) by External Tester via

Send UDS request to clear GroupofDTC<gtc1> related to

Implementation of service Clear DTC is invoked.Check if

**(0x27) by External Tester via UDS messages over DoIP.**

- Service instances for service Security access are configured

- Sub functions (SecurityAccessType) are configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS request to gain SecurityAccessType -1

- Service instances for Service ReadDataByIdentifier with DID <0x0001> are configured.

access some secured parameters (DID <0x0001>)of an ECU. Tester first request for SEED, ECU responds with the SEED Value(random 2 byte number). Tester then generates the Key using the received SEED(Lower nibble of each byte masked with 0 ,Note that this could be OEM specific we are considering this as an example for demonstration) and send it to an ECU.ECU then verifies the key and grants access (Positive Response) .If Length of the request /sub function is not supported, then

**Summary** This basic test tries to get an access of an ECU using Diagnostic service Security Access and try to

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**ID** STS\_DIAG\_00007 **State** Draft

RS traceability will be added in next release

**Step 10** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Step 11** [APP1]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

65 of 105

**Step 1** [Diagnostic Tester]

SID : 0x27

Payload - 0x27 01 ..

**Configuration Parameters**

event <e1> SID :0x14

Payload: 0x14 0xFF FF

Receive UDS response

UDS messages over DoIP.

Diagnostic

STC\_DIAG\_00001

Diagnostics module:

ECU shall send NRC

requested DTC group is available.

send NRC-13

0x27 0x13 ...)

Check the length of the UDS security request, if the length is not correct

Negative response received (0x7F

Check if the sub function

or not. If not send NRC-12

(SecurityAccessType -2) is supported

Negative response (0x7F 0x27 0x12)

Seed (2 bytes of random number)is generated successfully and response

Check if the received Key is equal to internally generated key ,if yes send

Positive response (0x67 ..) is received

Provide value of <var1> as a

Positive response (0x62 0x00 0x01

response

var1 )

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

positive response

is sent

4

Implementation of Method - RequestSeed is invoked.

Send UDS request to gain SecurityAccessType - 2

Implementation of Method - RequestSeed is invoked.

Send UDS request to gain SecurityAccessType - 1

Implementation of method RequestSeed is invoked

Send Request to read a secured paramter <var1> using

— AUTOSAR CONFIDENTIAL —

**Step 2** [APP1]

**Step 5** [APP1]

**Step 8** [APP1]

**Step 10** [APP1]

**Step 13** [APP1]

66 of 105

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

**Step 11** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Step 14** [DiagnosticTester]

Receive UDS response

Payload - 0x27 02 ..

Receive UDS response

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

SID : 0x27

SID: 0x27

<span id="page-66-0"></span>**7 Test configuration and test steps for Logging and**

The Jenkins Server, running the job with the LT Tester, is connected via Ethernet to [ECU1] hosting the System Test Application [APP1] and [ECU2] hosting the System Test Application [APP2]. The LT Tester opens TCP connections on port 3490 and receives log messages from the LT module.

**Figure 7.1: Illustration of test setup for Logging and Tracing.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Tracing**

<span id="page-66-1"></span>**7.1 Test System**

67 of 105

<span id="page-66-2"></span>**7.1.1 Test configurations**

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

<span id="page-67-1"></span>**7.2.1 [STS\_LT\_00001] Receiving of log messages from LT module by external**

**Test Objective** Verification that all sent log messages from LT module are received by external Tester, that they carry

**Summary** The LT Tester has to connect to the LT module, which has to receive and forward the log messages

checked, whether the respective log messages disappear.

• Software components on [ECU1] are initialized. • Video Provider's default log level is set to Verbose.

**Test Steps Pass Criteria**

Send request to query change of [APP1] default log level to

Send request to query change of [APP1] default log level to

Send request to query change of [APP1] default log level to

Send request to query change of [APP1] default log level to

Send request to query change of [APP1] default log level to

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

**Pre-conditions** [LT Tester] is connected to [ECU1] via TCP socket on Port 3490.

**Post-conditions** TCP connection between [LT Tester] and [ECU1] is closed.

Receive log messages.

- ECU ID for ECU1 is set to ECU1 - [APP1] has LT Application ID APPID1. - Context ID for [APP1] is set to CTX1

<span id="page-67-0"></span>**7.2 Test cases**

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

68 of 105

Debug.

Info.

Warn.

Error.

Fatal.

**Configuration Parameters**

No log messages are received.

Tester receives log messages every 0.5

The messages are received for all log levels in context with ID CTX1 and contain ECU ID ECU1, and Application ID

seconds.

APPID1.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Client connected.

4

<span id="page-68-0"></span>**7.2.2 [STS\_LT\_00002] Receiving of log messages from LT modules of several**

**Test Objective** Verification that all log messages from multiple ECUs are received and that they carry the correct

**Summary** The LT Tester has to connect to the LT modules on the different ECUs. These have to receive and

forward the log messages from the different applications in the Application Layers. First, log messages from [ECU1] on all log levels with correct attributes are expected. Then a connection to

[ECU2] is established and additional messages with correct attributes are expected.

Send request to query change of [APP1] default log level to

attributes like Application ID and ECU ID. **ID** STS\_LT\_00002 **State** Draft

> - ECU ID for [ECU1] is set to ECU1 - [APP1] has LT Application ID APPID1. - Context ID for [APP1] is set to CTX1 - ECU ID for [ECU2] is set to ECU2 - [APP2] has LT Application ID APPID2. - Context ID for [APP2] is set to CTX2

**Pre-conditions** - LT Tester is connected to [ECU1] via TCP socket on Port 3490. - [APP1] default log level is set to Verbose. - [APP2] default log level is set to Verbose. **Post-conditions** TCP connections between Jenkins server and both ECUs are closed.

**Test Steps Pass Criteria**

Second LT Client connects to [ECU2] on Port 3490

5

— AUTOSAR CONFIDENTIAL —

Receive log messages.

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

69 of 105

**Step 1** [LT Tester]

**Step 2** [LT Tester]

**Configuration Parameters**

Off.

Messages from [ECU1] are still received

Tester additionally receives log messages

The additional messages are received for log level Verbose in context with ID CTX2 and contain ECU ID ECU2, and Application ID APPID2.

from ECU2 every 0.5 seconds.

every 0.5 seconds.

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 3** [LT Tester]

70 of 105

Receive log messages

<span id="page-70-0"></span>**8 Test configuration and test steps for Persistency**

The Jenkins Server, running the job with the Persistency Tester is connected via Ethernet to ECU1 hosting the Persistency Test Application (PTA). The Persistency Tester

The communication with the PTA may take place over the Diagnostics functional cluster in form of diagnostic messages. The functionality of the PTA described in the test steps may for example entirely be contained in routines that are implementation of subroutines of instances of the Diagnostic service RoutineControl. This service also provides a means to transport data from the Persistency Tester to the PTA and vice

**Figure 8.1: Illustration of test setup for Persistency.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-70-1"></span>**8.1 Test System**

versa.

71 of 105

<span id="page-70-2"></span>**8.1.1 Test configurations**

**Configuration ID** STC\_PER\_00001

**Description** Standard Jenkins server for Persistency test **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5

**Jenkins** Jenkins Server, 192.168.100.10

is supposed to check the pass criteria.

Originally written integer value is

And values of <intData> and <retInt

returned.

Data> are equal.

<span id="page-71-0"></span>**8.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PTA]

**Step 2** [PTA]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

72 of 105

**Configuration Parameters**

<span id="page-71-1"></span>**8.2.1 [STS\_PER\_00001] Storing an integer in a key-value database.**

- File system contains an empty file for the key-value database.

**Summary** Integer data is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

**ID** STS\_PER\_00001 **State** Draft

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Retrieve integer from key-value database using the associated key and store it in variable <retIntData>.

<span id="page-71-2"></span>**8.2.2 [STS\_PER\_00002] Storing a float in a key-value database.**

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

**Step 1** [PTA]

**Step 2** [PTA]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PTA]

**Step 2** [PTA]

73 of 105

**Configuration Parameters**

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store float <floatData> with associated key <floatKey> in

Retrieve float from key-value database using the associated

<span id="page-72-0"></span>**8.2.3 [STS\_PER\_00003] Storing a string in a key-value database.**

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

<span id="page-73-0"></span>**8.2.4 [STS\_PER\_00004] Storing a string in a file.**

Persistency

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

Close file.

Open file.

**ing it after reboot.**

Persistency

STC\_PER\_00001

<retStringData>.

again using the associated key.

[RS\_PER\_00001], [RS\_PER\_00002]

**ID** STS\_PER\_00005 **State** Draft

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PTA]

**Step 2** [PTA]

**Step 3** [PTA]

**Step 4** [PTA]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

74 of 105

**Configuration Parameters**

**Test Objective** Verification that a string can be stored in a file and retrieved again, using a file stream.

**ID** STS\_PER\_00004 **State** Draft

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

Write string <stringData> to file via file stream.

**Test Steps Pass Criteria**

Retrieve string from file via file stream and store it in variable

<span id="page-73-1"></span>**8.2.5 [STS\_PER\_00005] Storing an integer in a key-value database and retriev-**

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

<span id="page-74-0"></span>**8.2.6 [STS\_PER\_00006] Storing a string in a file and retrieving it after reboot.**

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

**Step 1** [PTA]

**Step 4** [PTA]

**Step 5** [PTA]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

75 of 105

**Configuration Parameters**

**Step 2** [Persistency Tester]

**Step 3** [Persistency Tester]

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Wait until ECU1 has rebooted and PTA is initialized.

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

4

**Test Steps Pass Criteria**

Write string <stringData> to file via file stream.

Wait until ECU1 has rebooted and PTA is initialized.

Retrieve string from file via file stream and store it in variable

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 1** [PTA]

**Step 2** [PTA]

**Step 5** [PTA]

**Step 6** [PTA]

76 of 105

Close file.

Open file.

Request reboot.

<retStringData>.

**Step 3** [Persistency Tester]

**Step 4** [Persistency Tester]

<span id="page-76-0"></span>**9 Test configuration and test steps for Security**

Identity and Access Management (IAM) requires each component to implement Policy Enforcement Point (PEP), which shall contact IAM to check access authorization of the

System Test specification targets to check the PEP for Communication Management

The Jenkins Server, running the job with the Security Tester is connected via Ethernet

The communication with the STA may take place over the Diagnostics functional cluster

POSIX libs (libc, ...) ARA::PER / ARA::COM Security Test Application (STA): [APP1], [APP2], [APP3] Security Tester ECU1 Linux with Real-time Patches Jenkins PC Jenk-

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

ins Linux with Real-time Patches Nonvolatile Memory Intel Minnowboard

<span id="page-76-1"></span>**9.1 Test System**

requesting application.

<span id="page-76-2"></span>**9.1.1 Test configurations**

**Configuration ID** STC\_SEC\_00001

in form of diagnostic messages.

**Description** Standard Jenkins server for Security test **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5

to [ECU1] hosting the Security Test Application (STA).

The Security Tester is supposed to check the pass criteria.

**Jenkins** Jenkins Server, 192.168.100.10

(FT-CM).

77 of 105

**Figure 9.1: Illustration of test setup for Security.**

<span id="page-77-1"></span>**9.2.1 [STS\_SEC\_00001] Rejecting local service usage by an unauthorized ap-**

[RS\_IAM\_00001], [RS\_IAM\_00002], [RS\_IAM\_00005], [RS\_IAM\_00006], [RS\_IAM\_00007],

- [APP3] can successfully use [SERVICE3] but fails to use [SERVICE1] and [SERVICE2] 5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that unauthorized applications are not allowed to use services offered by another

- [APP1] offers and registers [SERVICE1], [SERVICE2], and [SERVICE3] - [APP2] is authorized to use [SERVICE2] but not [SERVICE1] and [SERVICE3] - [APP3] is authorized to use [SERVICE3] but not [SERVICE1] and [SERVICE2]

**Summary** - [APP2] can successfully use [SERVICE2] but fails to use [SERVICE1] and [SERVICE3]

**ID** STS\_SEC\_00001 **State** Draft

[RS\_IAM\_00010], [RS\_IAM\_00012]

<span id="page-77-0"></span>**9.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

78 of 105

**plication**

application.

STC\_SEC\_00001

Security

> Service discovery callback with a handle for [SERVICE2] is received by

> Service discovery callback with a handle for [SERVICE3] is received by

Service is not available.

Service is not available.

Service is not available.

Service is not available.

[APP2].

[APP3].

4

<span id="page-78-0"></span>**9.2.2 [STS\_SEC\_00002] Rejecting events sent by an unauthorized application**

- [APP1] offers and registers [SERVICE1] and is authorized to send [EVENT11] and [EVENT12] - [APP2] offers and registers [SERVICE2] and is authorized to send [EVENT21] but not [EVENT22]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that unauthorized applications are not allowed to send events. **ID** STS\_SEC\_00002 **State** Draft

[RS\_IAM\_00002], [RS\_IAM\_00007], [RS\_IAM\_00012]

- [APP3] is authorized to subscribe for [EVENT11] and [EVENT21]

5

— AUTOSAR CONFIDENTIAL —

**Pre-conditions** - Security Tester is connected to [ECU1]

**Main Test Execution**

**Step 1** [APP1]

**Step 2** [APP1]

**Step 3** [APP1]

**Step 4** [APP2]

**Step 5** [APP3]

**Step 6** [APP2]

**Step 7** [APP2]

**Step 8** [APP3]

**Step 9** [APP3]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

79 of 105

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

- [ECU1] is in Machine State Parking. **Post-conditions** TCP connections between Security Tester and [ECU1] is closed.

Offers service [SERVICE1]

Offers service [SERVICE2]

Offers service [SERVICE3]

Requests service [SERVICE2]

Requests service [SERVICE3]

Requests service [SERVICE1]

Requests service [SERVICE3]

Requests service [SERVICE1]

Requests service [SERVICE2]

Security

STC\_SEC\_00001

Subscription is successful.

Subscription is successful.

[EVENT11]

not notified.

[EVENT21]

for [EVENT12]

[APP3] receives notification for

[APP3] receives notification for

Event is dropped silently. [APP2] is

[APP3] does not receive notification

4

- [APP3] fails to receive [EVENT12] from [APP1] and [EVENT22] from [APP2]

<span id="page-79-0"></span>**9.2.3 [STS\_SEC\_00003] Rejecting events if no application is authorized to re-**

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that unauthorized applications are not allowed to receive events. **ID** STS\_SEC\_00003 **State** Draft

[RS\_IAM\_00002], [RS\_IAM\_00007], [RS\_IAM\_00012]

- [APP3] can successfully receive [EVENT11] from [APP1] and [EVENT21] from [APP2]

- [APP2] can successfully send [EVENT21] but fails to send [EVENT22]

**Summary** - [APP1] can successfully send [EVENT11] and [EVENT12]

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving. **Post-conditions** TCP connections between Security Tester and [ECU1] is closed.

Offers service [SERVICE2] with [EVENT21]

Subscribes for [EVENT11]

Subscribes for [EVENT21]

Sends [EVENT11]

Sends [EVENT22]

Sends [EVENT21]

Sends [EVENT12]

**Test Steps Pass Criteria**

Offers service [SERVICE1] with [EVENT11] and [EVENT12]

**Pre-conditions** - Security Tester is connected to [ECU1]

**Main Test Execution**

**Step 1** [APP1]

**Step 2** [APP2]

**Step 3** [APP3]

**Step 4** [APP3]

**Step 5** [APP1]

**Step 6** [APP2]

**Step 7** [APP2]

**Step 8** [APP1]

**ceive them**

Security

STC\_SEC\_00001

**Affected Functional Cluster**

**Trace to RS Criteria**

80 of 105

**Reference to Test Environment**

Subscription is successful.

[EVENT11]

[EVENT12]

[EVENT21]

not notified.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[APP3] receives notification for

[EVENT12] is dropped and [APP3] does not receive notification for

[EVENT21] is dropped and [APP3] does not receive notification for

Event is dropped silently. [APP2] is

4

- [APP2] can successfully send [EVENT21] but fails to send [EVENT22]

- [APP3] fails to subscribe for [EVENT12], [EVENT21] and [EVENT22]

- [APP3] can successfully receive [EVENT11] from [APP1]

- [APP3] is authorized to receive [EVENT11] **Summary** - [APP1] can successfully send [EVENT11] and [EVENT12]

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving. **Post-conditions** TCP connections between Security Tester and [ECU1] is closed.

Offers service [SERVICE2] with [EVENT21]

Subscribes for [EVENT11]

Sends [EVENT11]

Sends [EVENT12]

Sends [EVENT21]

Sends [EVENT22]

**Test Steps Pass Criteria**

Offers service [SERVICE1] with [EVENT11] and [EVENT12]

— AUTOSAR CONFIDENTIAL —

**Pre-conditions** - Security Tester is connected to [ECU1]

- [APP1] offers and registers [SERVICE1] and is authorized to send [EVENT11] and [EVENT12] - [APP2] offers and registers [SERVICE2] and is authorized to send [EVENT21] but not [EVENT22]

**Configuration Parameters**

**Main Test Execution**

**Step 1** [APP1]

**Step 2** [APP2]

**Step 3** [APP3]

**Step 4** [APP1]

**Step 5** [APP1]

**Step 6** [APP2]

**Step 7** [APP2]

81 of 105

<span id="page-81-0"></span>**10 Test configuration and test steps for Update and**

The Update and Configuration Management (UCM) is responsible for update / installation / uninstallation of an Adaptive Application, an Adaptive platform itself and its underlying Operating System.There could be two use cases, Diagnostic use case and Over The Air (OTA)use case. The System Test Specification checks the functionalities

The Jenkins Server is running the job with the UCM Tester which is connected via

**Figure 10.1: Illustration of test setup for Update and Configuration Management.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Configuration Management**

provided by UCM irrespective of the use cases mentioned earlier.

**Description** Standard Jenkins server for Update and Configuration Management test

Ethernet to the [ECU1] which is hosting the UCM Test Application (UTA).

<span id="page-81-1"></span>**10.1 Test System**

<span id="page-81-2"></span>**10.1.1 Test configurations**

82 of 105

**Configuration ID** STC\_UCM\_00001

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

The UCM Tester is supposed to check the pass criteria.

**Jenkins** Jenkins Server, 192.168.100.10

> Payload of response contains SW version and name from UCM.

Requested package is downloaded

successfully.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-82-1"></span>**10.2.1 [STS\_UCM\_00001] Check, if an update of a SW package is available.**

the SW package, if an update is available. **ID** STS\_UCM\_00001 **State** Draft

Update and Configuration Management

[RS\_UCM\_00010], [RS\_UCM\_00002]

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send a request to [UTA] to read current SW version and

Start the mechanism to query read current SW version /

Send a request to [UTA] to read available SW version and

Start mechanism to read all available SW version/name list.

Send a request to download package <xyz> from available SW version/name list received from backend system.

Start mechanism to download SW package as per specified

5

— AUTOSAR CONFIDENTIAL —

Receive response from [UTA] and store it in

Receive response from [UTA] and store it in

STC\_UCM\_00001

- [UTA] is configured.

requested package. **Pre-conditions** - UCM Tester is connected to [ECU1].

name from UCM.

name from UCM.

<UCM\_SWVersion>.

name from backend system.

<backend\_SWVersion\_List>.

in the request.

**Test Objective** Verification to check that, an update of a SW package is available on backend system and download

**Summary** - UTA queries UCM to check current SW version/name, UTA then queries to the backend system to

check if any updates are available. If any updates are available, present the list of available SW packages to the user. User then selects the required package and requests UTA to download the

<span id="page-82-0"></span>**10.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 6** [UCMTester]:

**Step 7** [UCMTester]:

**Step 8** [UTA]:

83 of 105

**Step 5** [UTA]:

**Step 2** [UTA]:

**Configuration Parameters**

> Downloaded SW package list is populated successfully.

If result == success.

an update.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send an ACK message after successful initialization for performing

4

[RS\_UCM\_00011], [RS\_UCM\_00003], [RS\_UCM\_00023], [RS\_UCM\_00017], [RS\_UCM\_00030]

After successful update, UTA reads SW version/name to verify that SW package is updated

**Summary** - UTA has an update available for a SW package. User selects to update the available SW package.

succesfully.If update was not successful then present Failure to user.

- SW package is downloaded and available locally to be updated.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources.

Starts mechanism to initialize it for approval.

per package manifest (SW version and name).

Start mechanism to update a SW package.

Send request(trigger from user) to update a SW package.

Send request (user approval) to update a SW package as

5

— AUTOSAR CONFIDENTIAL —

Send a request to read list of downloaded SW packages.

<span id="page-83-0"></span>**10.2.2 [STS\_UCM\_00002] Update a SW package, on user request.**

**Test Objective** Verification that, a SW package is updated successfully on user request. **ID** STS\_UCM\_00002 **State** Draft

Update and Configuration Management

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

STC\_UCM\_00001

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

Start mechanism to provide list of downloaded SW

**Step 9** [UCMTester]:

packages.

**Step 10** [UTA]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 5** [UCMTester]:

**Step 2** [UTA]:

**Step 4** [UTA]:

**Step 6** [UTA]:

84 of 105

transfer.

**Configuration Parameters**

> ACK from UCM after successful update of SW package.

Persistent data is updated in kvs database by UCM as expected.

Persistent data is not updated in kvs

database by UCM.

Current SW version/name should be equal to the SW version/name requested to be updated.

4

Send a request to read progress status of an update.

Receive response of succssful update of the package.

Start mechanism to check SW package dependencies.

Read value of persistent data associated with the SW

Send request (user approval)to update a SW package as

per package manifest (SW version and name).

Send request to read progress status of an update.

Receive response of unsuccessful update of the SW

Read value of persistent data associated with the SW

**Test Objective** Verification that, a SW package is installed successfully on user request. **ID** STS\_UCM\_00003 **State** Draft

Update and Configuration Management

<span id="page-84-0"></span>**10.2.3 [STS\_UCM\_00003] Installing a SW package on user approval.**

[RS\_UCM\_00011], [RS\_UCM\_00001], [RS\_UCM\_00013], [RS\_UCM\_00017]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to provide progress status of an update of

Start mechanism to update a SW package.

Send request to activate updated SW package.

Receive response of successful activation.

Start mechanism to provide progress status of an update of

**Step 7** [UCMTester]:

**Step 9** [UCMTester]:

**Step 10** [UCMTester]:

**Step 12** [UCMTester]:

**Step 14** [UCMTester]:

**Step 16** [UCMTester]:

**Step 17** [UCMTester]:

**Step 18** [UCMTester]:

**Step 19** [UCMTester]:

**Affected Functional Cluster**

**Trace to RS Criteria**

85 of 105

**Step 11** [UTA]:

**Step 13** [UTA]:

**Step 15** [UTA]:

SW package.

package.

the SW package.

package.

package.

**Step 8** [UTA]:

Result == success.

ACK from UCM after successful installation of SW package.

SW version/name received as response should be equal to the requested SW version to be installed.

Persistent data read is as expected.

4

**Summary** UTA has the SW package available which is to be installed. UCM Tester sends user approval for

installation of a SW package to UTA. UTA then queries UCM to perform SW package installation.

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 5** [UCMTester]:

**Step 6** [UCMTester]:

**Step 7** [UTA]:

**Affected Functional Cluster**

**Trace to RS Criteria**

86 of 105

**Reference to Test Environment**

**Step 2** [UTA]:

**Step 4** [UTA]:

**Configuration Parameters**

STC\_UCM\_00001

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

transfer.

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

package manifest (SW version/name).

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources and return result based on availability of resource.

Send request (user approval) to install a SW package as per

Start mechanism to install a SW package and write/store persistent data associated with the SW package.

Response of successful installation of package.

Send request to read current SW version/name.

package from kvs database.

Read persistent data associated with the installed SW

**Test Objective** Verification that, a SW package is uninstalled successfully on user request. **ID** STS\_UCM\_00004 **State** Draft

[RS\_UCM\_00004], [RS\_UCM\_00005], [RS\_UCM\_00018]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Update and Configuration Management

STC\_UCM\_00001

<span id="page-85-0"></span>**10.2.4 [STS\_UCM\_00004] Uninstalling a SW package, on user request.**

> ACK from UCM after successful uninstallation of SW package.

NACK from UCM after unsuccessful installation of SW package.

Persistent data should be deleted /

not available.

4

**Summary** UTA has the information about the SW package to be uninstalled. UCM Tester sends user approval for

uninstallation of a SW package to UTA. UTA then queries UCM to perform SW package uninstallation.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 6** [UCMTester]:

package.

**package installation.**

STC\_UCM\_00001

**Step 2** [UTA]:

**Step 5** [UTA]:

**Step 7** [UTA]:

**Affected Functional Cluster**

**Trace to RS Criteria**

87 of 105

**Reference to Test Environment**

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

package manifest.

as per package manifest.

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

Start mechanism to uninstall a SW package.

Start mechanism to uninstall a SW package.

Response of unsuccessful installation of package.

**ID** STS\_UCM\_00005 **State** Draft

Update and Configuration Management

Read persistent data associated with the uninstalled SW

<span id="page-86-0"></span>**10.2.5 [STS\_UCM\_00005] Rollback to previous version, after corrupted SW**

installation on an adaptive Platform. Verification that ,Rollback to arbitrary SW shall be prevented.

**Test Objective** Verification that, a SW package is rolled back to its previous version after corrupted SW package

[RS\_UCM\_00008], [RS\_UCM\_00001], [RS\_UCM\_00023], [RS\_UCM\_00031]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Response of successful uninstallation of package.

**Test Steps Pass Criteria**

Send request (trigger from user) to uninstall a SW package and persistent data associated with the SW package as per

Send request (trigger from user) to uninstall a SW package

Installation status is received as

NACK for unsuccessful Rollback.

ACK from UCM after successful

Failed.

Rollback.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

**Summary** - UCMTester queries UTA to update a SW package .update of SW package fails.UCM informs UTA

about the corruption. UTA then queries UCM to roll back to the previous working SW version.

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 5** [UCMTester]:

**Step 6** [UCMTester]:

**Step 8** [UCMTester]:

**Step 9** [UCMTester]:

**Step 11** [UCMTester]:

**Step 7** [UTA]:

**Step 10** [UTA]:

88 of 105

**Step 2** [UTA]:

**Step 4** [UTA]:

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

manifest.

package.

version.

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to install a SW package as per package

Send request to get SW package installation status.

Send request to perform Rollback to previous - x SW

Start mechanism to Rollback to previous - x SW version.

Send request to Rollback to previous SW package version.

Start mechanism to Rollback to latest available SW package.

— AUTOSAR CONFIDENTIAL —

Receive response of unsuccessful Rollback.

Receive response of successful Rollback.

Start mechanism to get installation status of a requested SW

Start mechanism to install a SW package.

Receive response of installation status.

ACK from UCM

,user updated etc.

NACK from UCM.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Response from [UTA] regarding update history is received. Update history may contain information like-update version ,time

Response from [UTA] regarding update history is not available.

stamp,previous version,auto updated

<span id="page-88-0"></span>**10.2.6 [STS\_UCM\_00006] Read update history on an adaptive platform, on de-**

**Test Objective** Verification that, an update history of an adaptive platform is available and can be read, on demand.

**Summary** - UTA queries UCM to read update history, UCM checks if update history is available or not. If

available, it returns update information like last update time stamp, update on user approval/auto

**ID** STS\_UCM\_00006 **State** Draft

Update and Configuration Management

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Start mechanism to read Update history of the platform.

Receive response from UTA with update history data.

Send request to read update history of an adaptive platform.

Send request to read update history of an adaptive platform.

— AUTOSAR CONFIDENTIAL —

Start mechanism to read update history of the platform.

Receive response from UTA with no history data.

STC\_UCM\_00001

[RS\_UCM\_00032]

approved. **Pre-conditions** - UCM Tester is connected to [ECU1].

- [UTA] is configured.

**mand.**

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 6** [UCMTester]:

**Step 5** [UTA]:

89 of 105

**Step 2** [UTA]:

SWPackageList = SW package 1 ,SW

package 2

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-89-0"></span>**10.2.7 [STS\_UCM\_00007]Data Transfer from Multiple clients,Simultaneously.**

**Test Objective** Verification to check that mutiple clients can perform data transfer of SW packages, simultaneously.

- UTA1 also starts data trasfer of SW package 2, simultaneously. - UCM allows UTA /UTA1 to perform data trasnfer, simultaneously.

- Software components on [ECU1] are initialized.

Send request to UTA to transfer SW package 1.

**Test Steps Pass Criteria**

Start mechanism to prepare for accepting SW package 1.

Send request to UTA1 for data transfer of SW package 2.

Start mechanism to prepare for accepting SW package 2.

Send a request to get information about transferred SW

Receive response of list of SW packages transferred to

— AUTOSAR CONFIDENTIAL —

**ID** STS\_UCM\_00007 **State** Draft

Update and Configuration Management

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

STC\_UCM\_00001

[RS\_UCM\_00019]

- [UTA] is configured. - [UTA1] is configured.

**Summary** - UTA starts data transfer of SW package 1.

**Pre-conditions** - UCM Tester is connected to [ECU1].

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 5** [UCMTester]:

**Step 6** [UTA/UTA1]:

90 of 105

package list.

UCM.

**Step 2** [UTA]:

**Step 4** [UTA1]:

<span id="page-90-0"></span>**10.2.8 [STS\_UCM\_00008]Install/Update/Removal of SW Package from multiple**

**Test Objective** Verification to check that mutiple clients can perform Install/Update/Removal of SW packages,

**ID** STS\_UCM\_00008 **State** Draft

[RS\_UCM\_00024], [RS\_UCM\_00026], [RS\_UCM\_00002]

**Summary** - UTA queries UCM to install/update/remove SW package 1, UTA1 also queries UCM to

- UCM rejects install/update/removal request from UTA1. UTA1 has to wait untill UTA finishes

install/update/remove SW package 2 ,simultaneously.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Update and Configuration Management

- [Diagnostic module] is configured.

install/update/removal of SW package 1.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Send request to read current SW version.

Start mechanism to provide current SW version.

Receive response of current SW version and store it in

Send a request to install/update/remove SW Package 1 to

Start mechanism to install/update/remove SW package 1.

Receive response as a SW version and store it in <var2>.

Send a request to install/update/remove SW package 2 to

Start mechanism to install/update/remove SW package.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send a request to read current SW version to UTA1.

Start mechanism to provide current SW version.

**clients,sequentially.**

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 6** [UCMTester]:

**Step 8** [UCMTester]:

**Step 9** [UCMTester]:

**Step 10** [UTA1]:

91 of 105

UTA1.

**Step 5** [UTA]:

**Step 7** [UTA1]:

<var1>.

UTA.

**Step 2** [UTA]:

sequentially.

STC\_UCM\_00001

- [UTA] is configured. - [UTA1] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

UCMState = Busy/READY.

Status = Reject.

4

Receive response as status of install/update/removal.

Send a request to UTA1 to get current status of UCM.

Receive response as UCM state .If state is Busy ,wait untill

Send request to UTA1 to install/update/removal SW package

Start mechanism to prepare for install/update/removal of SW

Receive response as successful install/update/removal of

Start mechanism to send SW version of newly installed SW

Receive response as SW version of newly installed SW

<span id="page-91-0"></span>**10.2.9 [STS\_UCM\_00009]Cancel Install/Update operation of SW Package .**

- UTA later realises that there are some discrepancies, it issues Cancel request to cancel ongoing

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5

— AUTOSAR CONFIDENTIAL —

**Test Objective** Verification to check that Install/Update operation from the client can be Cancelled.

[RS\_UCM\_00020], [RS\_UCM\_00002], [RS\_UCM\_00003]

**ID** STS\_UCM\_00009 **State** Draft

Update and Configuration Management

- [Diagnostic module] is configured. **Summary** - UTA queries UCM to install/Update a SW package 2.

Install/Update of SW package.

STC\_UCM\_00001

- [UTA] is configured.

Start mechanism to provide UCM state.

state changes to READY.

**Step 11** [UCMTester]:

**Step 12** [UCMTester]:

**Step 14** [UCMTester]:

**Step 15** [UCMTester]:

**Step 17** [UCMTester]:

**Step 18** [UCMTester]:

**Step 20** [UCMTester]:

**Step 19** [UTA1]:

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

92 of 105

**Step 16** [UTA1]:

2.

package 2.

SW package 2.

package.

package.

Send a request to read SW version.

**Step 13** [UTA1]:

> <var1> and <var2> are equal (New SW package 2 install/update is cancelled succesfully).

4

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to read current version of the installed SW

Start mechanism to provide current version of SW package.

Receive response of current SW version and store it in

Send a request to install/update SW package 2.

Start mechanism to install/update SW Package 2.

Send a request to cancel ongoing install/update of SW

Prepare to cancel ongoing operation and send an ACK for

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

**Pre-conditions** - UCM Tester is connected to [ECU1].

package.

<var1>.

package 2.

successful cancellation.

Send a request to read SW version.

Start mechanism to provide SW version.

Receive response of current SW version.

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 6** [UCMTester]:

**Step 8** [UCMTester]:

**Step 10** [UCMTester]:

**Step 5** [UTA]:

**Step 7** [UTA]:

**Step 9** [UTA]:

93 of 105

**Step 2** [UTA]:

<span id="page-93-0"></span>**11 Test configuration and test steps for E2E**

**Figure 11.1: Illustration of test setup for STC-E2E-00001.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Description** Nominal AP Apps for E2E Protection + Corrupting APP Intervention

**Protection**

**Configuration ID** STC\_E2E\_00001

**Configuration ID** STC\_E2E\_00002

94 of 105

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-93-2"></span>**11.1.1 Test configurations E2E Protection**

**Description** Nominal AP Apps for E2E Protection **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-93-1"></span>**11.1 Test System**

**Figure 11.2: Illustration of test setup for STC-E2E-00002.**

The Jenkins Server, running the job with the E2E protection test ([E2E Tester]) is con-

The communication between [E2E Tester] and the applications on ECU may take place

**Test Objective** To verify that the E2E protection is done properly between applications in adaptive platforms

- [SERVICE1]: Offered by [APP1], requested by [APP2].

- <Data1> is E2E protected, sent by [APP1], received by [APP2]. 5

— AUTOSAR CONFIDENTIAL —

- The existing communication services comprise the following (service & data names are arbitrary):

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

over the Diagnostics functional cluster in form of diagnostic messages.

<span id="page-94-1"></span>**11.2.1 [STS\_E2E\_00001] E2E Protection from AP to AP**

**ID** STS\_E2E\_00001 **State** Draft

**Trace to RS Criteria** [RS\_E2E\_08539], [RS\_E2E\_08541], [RS\_E2E\_08543]

- Event based communication.

STC\_E2E\_00001

nected via Ethernet to [ECU1] and [ECU2].

Safety

<span id="page-94-0"></span>**11.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

95 of 105

The [E2E Tester] is supposed to collect the results.

[APP2] reads CheckStatus = Ok

CheckStatus is always = Ok

values

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[APP2] receives correct value of <Data1>

<Data1> is always received with correct

4 **Summary** [SERVICE1] & <Data1> are offered/sent by [APP1] on ECU1, and they are used/received by

[APP2] on ECU2, with no problems in communication.

- [APP1] and [APP2] are shut down according to Machine State.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request for change of Machine State to Driving

Machine State for ECU1 and ECU2 are changed to Driving, and [APP 1] and [APP 2] are started

**Pre-conditions** - [E2E Tester] is connected to both ECUs.

**Post-conditions** E2E Tester is disconnected to both ECUs.

up.

values

**Step 7** Change <Data 1> to an arbitrary value of

from Execution Manager.

Offer service [SERVICE1].

Request service [SERVICE1].

Send E2E protected <Data1> with arbitrary

different data length (multiple of 1 byte) and

Include 4 kbyte length data for the above.

— AUTOSAR CONFIDENTIAL —

Calls GetCheckStatus() for <Data1>

Executes Update for <Data1>

repeat steps (4->6) for 10 times

**Main Test Execution**

**Step 1** [E2E Tester]

**Step 2** [APP1]

**Step 3** [APP2]

**Step 4** [APP1]

**Step 5** [APP2]

**Step 6** [APP2]

96 of 105

**Figure 11.3: Sequence diagram of STC-E2E-00001.**

<span id="page-96-0"></span>**11.2.2 [STS\_E2E\_00002] Corrupting APP Affecting Communication**

**ID** STS\_E2E\_00002 **State** Draft

Safety

STC\_E2E\_00002

**Trace to RS Criteria** [RS\_E2E\_08534]

**Affected Functional**

**Reference to Test Environment**

**Cluster**

97 of 105

**Test Objective** To verify that the Corrupting APP to simulate a corrupted communication is detected by E2E

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

- [SERVICE1]: Offered by [APP1], requested by [APP2].

data, other apps detect this thanks to the E2E protection.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request for change of Machine State to Driving

Machine State for ECU1 and ECU2 are changed to Driving, and [APP 1] and [APP 2] are started

- <Data1> is E2E protected, sent by [APP1], received by [APP2].

**Summary** [SERVICE1] & <Data1> are offered/sent by [APP1] on ECU1, and they are used/received by

- [APP1] and [APP2] are shut down according to Machine State.

- The existing communication services comprise the following (service & data names are arbitrary):

When [Corrupting APP] sends the same communication sent by [APP1], but with some corrupted

[APP2]

WrongSequence)

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• reads CheckStatus = Ok

[APP2] is notified of CRC error while receiving <Data1> (CheckStatus = Error)

[APP2] is notified of Counter error while receiving <Data1> (CheckStatus =

• receives correct value of <Data1>

- [Corrupting APP] to send <Data1>, with similar message format as sent by [APP1]

- Event based communication.

[APP2] on ECU2.

**Pre-conditions** - [E2E Tester] is connected to both ECUs.

**Post-conditions** E2E Tester is disconnected to both ECUs.

up.

values

Executes:

Update for <Data1>

values to over DeltaCounter)

from Execution Manager.

Offer service [SERVICE1].

Request service [SERVICE1].

Send E2E protected <Data1> with arbitrary

• GetCheckStatus() for <Data1>

Sends the same Ethernet frame that was sent by [APP1], but with different value of <Data1>

Sends the same Ethernet frame that was sent by [APP1], but with different data, corrupting the Counter field (The Counter should accumulate

— AUTOSAR CONFIDENTIAL —

**Configuration Parameters**

**Main Test Execution**

**Step 1** [E2E Tester]

**Step 2** [APP1]

**Step 3** [APP2]

**Step 4** [APP1]

**Step 5** [APP2]

**Step 6** [CorruptingApp]

**Step 7** [CorruptingApp]

98 of 105

**Figure 11.4: Sequence diagram of STC-E2E-00002.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

99 of 105

<span id="page-99-0"></span>**12 Test configuration and test steps for Time**

**Figure 12.1: Illustration of test setup for Time Synchronization.**

The Jenkins Server, running the job with the Time Synchronization test ([TS Tester]) is connected via Ethernet to [ECU1] hosting the System Test Application [APP1] and

The communication between [TS Tester] and the applications on ECU may take place

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

over the Diagnostics functional cluster in form of diagnostic messages.

**Description** Standard Jenkins server for Time Synchronization test

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

[ECU2] hosting the System Test Application [APP2].

The [TS Tester] is supposed to collect the results.

100 of 105

**Jenkins** Jenkins Server, 192.168.100.10

**Synchronization**

<span id="page-99-1"></span>**12.1 Test System**

<span id="page-99-2"></span>**12.1.1 Test configurations**

**Configuration ID** STC\_TS\_00001

The Offset Slave TB on [ECU1] is found

Rate deviation is got successfully.

TimeBaseStatus is got successfully.

The getType is Offset Slave TB.

successfully.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-100-0"></span>**12.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [TS Tester]

**Step 2** [APP1]

**Step 3** [APP1]

**Step 4** [APP1]

**Step 5** [APP1]

**Step 6** [APP1]

**Step 7** [APP1]

101 of 105

**Configuration Parameters**

**Cluster**

<span id="page-100-1"></span>**12.2.1 [STS\_TS\_00001] Checking APIs of a Offset Slave TimeBase (TB)**

**Trace to RS Criteria** [RS\_TS\_00001], [RS\_TS\_00005], [RS\_TS\_00012], [RS\_TS\_00013], [RS\_TS\_00017],

- [ECU1] has a Offset Slave TB and a Synchronized Slave TB. - [ECU2] has a Offset Master TB and a Synchronized Master TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Mater TB on [ECU2].

**Test Objective** Verification that whether APIs of a Offset Slave TB can be used correctly.

**ID** STS\_TS\_00001 **State** Draft

[RS\_TS\_00021], [RS\_TS\_00026]

- [ECU1] is synced by [ECU2]. - [ECU2] is Global Time Master.

**Summary** Verification that [APP1] can use APIs of Offset Slave TB.

from Execution Manager.

and [APP 1] is started up.

Find the Offset Slave TB on [ECU1].

Configure the Offset Slave TB on [ECU1].

Get rate deviation of the Offset Slave TB on

Get TimeBaseStatus of the Offset Slave TB on

Get a getType of the Offset Slave TB on [ECU1].

5

— AUTOSAR CONFIDENTIAL —

Set Offset value of the Offset Slave TB on

- [ECU1] is in Machine State Parking.

**Test Steps Pass Criteria**

Request for change of Machine State to Driving

Machine State for [ECU1] is changed to Driving,

- [APP1] is shut down according to Machine State.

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

<span id="page-101-0"></span>**12.2.2 [STS\_TS\_00002] TimeSynchronization of applications between ECUs.**

**Test Objective** Verification that synchronization between the application on [ECU1] and [ECU2] can correctly be

- [ECU1] has a Offset Slave TimeBase(TB) and a Synchronized Slave TB.

- The Synchronized Slave TB on [ECU1] is synced by the Synchronized Master TB on [ECU2].

- The existing communication services comprise the following (service & data names are arbitrary):

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- The Offset Slave TB on [ECU1] depend on the Synchronized Slave TB on [ECU1], - The Offset Master TB on [ECU2] depend on the Synchronized Mater TB on [ECU2].

- [ECU2] has a Offset Master TB and a Synchronized Master TB.

• [SERVICE1]: Offered by [APP1], requested by [APP2]. • [SERVICE1]: [APP1] send a synchronization time to [APP2].

- [APP1] and [APP2] are shut down according to Machine State.

5

— AUTOSAR CONFIDENTIAL —

Offset Slave TB on [ECU1].

**ID** STS\_TS\_00002 **State** Draft

- [ECU1] is synced by [ECU2]. - [ECU2] is Global Time Master.

- Event based communication.

**Summary** Verification that [APP1] and [APP2] can be synchronized.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

**Pre-conditions** - [TS Tester] is connected to both ECUs.

**Post-conditions** [TS Tester] is disconnected to both ECUs.

Time Synchronization

STC\_TS\_00001

**Trace to RS Criteria** [RS\_TS\_00005], [RS\_TS\_00020], [RS\_TS\_00026]

**Step 8** [APP1]

**Step 9** [APP1]

**Step 10** [APP1]

**Step 11** [APP1]

**Affected Functional**

**Reference to Test Environment**

**Main Test Execution**

102 of 105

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

Machine State for [ECU1] and [ECU2] are changed to Driving, and [APP 1] and [APP 2] are

from Execution Manager.

Offer service [SERVICE1].

Request service [SERVICE1].

Find the Offset Slave TB on [ECU1].

Configure the Offset Slave TB on [ECU1].

Configure the Offset Master TB on [ECU2].

Get current time of the Offset Slave TB on

Decide a future synchronization time based on the current time so that [APP1] and [APP2] will be notified simultaneously and sync then.

Start the timer of the Offset Slave TB on [ECU1] so that the timer will expire at the synchronization

Send the synchronization time to [APP2].

Receive the synchronization time from [APP1].

Get current time of the Offset Master TB on

Receive notify from the timer at the

synchronization time.

Start the timer of the Offset Master TB on [ECU2] so that the timer will expire at the synchronization

Get the current time and store the current time.

— AUTOSAR CONFIDENTIAL —

Find the Offset Master TB on [ECU2].

started up.

[ECU1].

time.

[ECU2].

time.

**Step 1** [TS Tester]

**Step 2** [APP1]

**Step 3** [APP2]

**Step 4** [APP1]

**Step 5** [APP1]

**Step 6** [APP2]

**Step 7** [APP2]

**Step 8** [APP1]

**Step 9** [APP1]

**Step 10** [APP1]

**Step 11** [APP1]

**Step 12** [APP2]

**Step 13** [APP2]

**Step 14** [APP2]

**Step 15** [APP1][APP2]

**Step 16** [APP1][APP2]

103 of 105

**Figure 12.2: Sequence diagram of STC\_TS\_00002. [e.g] APP1 and APP2 sync at 7:05.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

104 of 105

<span id="page-104-0"></span>**13 References**

105 of 105

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[1] Glossary AUTOSAR\_TR\_Glossary