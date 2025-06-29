• Added RS traceability for test cases • Added ISO 9646 framework and

• Added more test cases for CM,

REST, EMO, and UCM

• Test case for Update and

• Test case for E2E is added

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Initial release

• Test case for RESTful communication is added • Test case for Security is added

mapping on system test architecture

Configuration Management is added

**Document Title** System Tests of Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 890

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-31 18-03

2010-10-27 17-10

1 of 81

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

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

2 of 81

writing from the publisher.

[1 Acronyms and abbreviations](#page-5-0) 6

[2 Scope of Document](#page-6-0) 7

[3 Limitations](#page-8-0) 9

[4 Test configuration and test steps for Communication Management](#page-9-0) 10

[4.1 Test System](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 Test configurations Communication Management](#page-9-2) . . . . . . 10 [4.1.2 Test configurations REST](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [4.2 Test cases](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 \[STS\\_CM\\_00001\] Local and remote service discovery.](#page-11-1) . . . 12 [4.2.2 \[STS\\_CM\\_00002\] Communication for Methods.](#page-12-0) . . . . . . . 13

[4.2.3 \[STS\\_CM\\_00003\] Communication for Events based on](#page-14-0)

[4.2.4 \[STS\\_CM\\_00004\] Communication for Events based on](#page-16-0)

[4.3 Test cases REST](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.3.1 \[STS\\_REST\\_00001\] Client in backend/ cloud and server in](#page-18-1)

[4.3.2 \[STS\\_REST\\_00002\] Client in vehicle and server in backend/](#page-22-0)

[4.3.3 \[STS\\_REST\\_00003\] Portability of RESTful adaptive applica-](#page-25-0)

[5 Test configuration and test steps for Execution Management](#page-30-0) 31

[5.1 Test System](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [5.1.1 Test configurations](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [5.1.1.1 STC\\_EMO\\_00001](#page-30-3) . . . . . . . . . . . . . . . . . . . 31 [5.1.1.2 STC\\_EMO\\_00002](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [5.1.1.3 STC\\_EMO\\_00003](#page-32-0) . . . . . . . . . . . . . . . . . . . 33

[5.2 Test cases](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [5.2.1 \[STS\\_EMO\\_00001\] Startup of applications with change of](#page-33-1)

[5.2.2 \[STS\\_EMO\\_00002\] Shutdown of applications with change of](#page-35-0)

[5.2.3 \[STS\\_EMO\\_00003\] Ordered Startup and Shutdown of Exe-](#page-36-0)

[5.2.4 \[STS\\_EMO\\_00004\] Startup of applications with change of](#page-38-0)

— AUTOSAR CONFIDENTIAL —

[4.3.4 \[STS\\_REST\\_00004\] Data Representation](#page-26-0) . . . . . . . . . . . 27 [4.3.5 \[STS\\_REST\\_00005\] Event communication with Web-sockets](#page-28-0) 29

[polling-based style.](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15

[event-based style.](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17

[vehicle communicates according to REST](#page-18-1) . . . . . . . . . . . 19

[cloud communicates according to REST](#page-22-0) . . . . . . . . . . . 23

[tions](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[machine state.](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[machine state to Shutdown](#page-35-0) . . . . . . . . . . . . . . . . . . . 36

[cutables based on the dependency with other processes](#page-36-0) . . 37

[Function Group state](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[2.1 Overview on test architecture](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

3 of 81

[5.2.5 \[STS\\_EMO\\_00005\] Execution Management shall prevent](#page-39-0)

[6.1 Test System](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [6.1.1 Test configurations](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . 42 [6.2 Test cases](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [6.2.1 \[STS\\_DIAG\\_00001\] Utilization of Diagnostic service Read](#page-42-1)

[6.2.2 \[STS\\_DIAG\\_00002\] Utilization of Diagnostic service Routine](#page-43-0)

[6.2.3 \[STS\\_DIAG\\_00003\] Utilization of Diagnostic service Tester](#page-44-0)

[6.2.4 \[STS\\_DIAG\\_00004\] Utilization of Diagnostic service Write](#page-46-0)

[7 Test configuration and test steps for Logging and Tracing](#page-48-0) 49

[7.1 Test System](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.1.1 Test configurations](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.2 Test cases](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2.1 \[STS\\_LT\\_00001\] Receiving of log messages from LT module](#page-49-1)

[7.2.2 \[STS\\_LT\\_00002\] Receiving of log messages from LT mod-](#page-50-0)

[8.1 Test System](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.1.1 Test configurations](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2 Test cases](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.1 \[STS\\_PER\\_00001\] Storing an integer in a key-value database.](#page-53-1) 54 [8.2.2 \[STS\\_PER\\_00002\] Storing a float in a key-value database.](#page-53-2) . 54 [8.2.3 \[STS\\_PER\\_00003\] Storing a string in a key-value database.](#page-54-0) 55 [8.2.4 \[STS\\_PER\\_00004\] Storing a string in a file.](#page-55-0) . . . . . . . . . . 56

[8.2.5 \[STS\\_PER\\_00005\] Storing an integer in a key-value](#page-55-1)

[8.2.6 \[STS\\_PER\\_00006\] Storing a string in a file and retrieving it](#page-56-0)

[9.1 Test System](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.1 Test configurations](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.2 Test cases](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60

[9 Test configuration and test steps for Security](#page-58-0) 59

— AUTOSAR CONFIDENTIAL —

4 of 81

[8 Test configuration and test steps for Persistency](#page-52-0) 53

[6 Test configuration and test steps for Diagnostics](#page-41-0) 42

[Processes from directly starting other Processes](#page-39-0) . . . . . . 40

[DataByIdentifier \(0x22\) by external Tester via UDS messages](#page-42-1)

[Control \(0x31\) by external Tester via UDS messages over Do](#page-43-0)

[Present \(0x3E\) by External Tester via UDS messages over](#page-44-0)

[DataByIdentifier \(0x2E\) by External Tester via UDS mes-](#page-46-0)

[by external Tester and remote control of application's default](#page-49-1)

[log level.](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[ules of several ECUs.](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51

[database and retrieving it after reboot.](#page-55-1) . . . . . . . . . . . . . 56

[after reboot.](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[over DoIP.](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[IP.](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[DoIP.](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[sages over DoIP.](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47

[9.2.1 \[STS\\_SEC\\_00001\] Rejecting local service usage by an](#page-59-1)

[9.2.2 \[STS\\_SEC\\_00002\] Rejecting events sent by an unauthorized](#page-60-0)

[9.2.3 \[STS\\_SEC\\_00003\] Rejecting events if no application is au-](#page-61-0)

[10.1 Test System](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.1.1 Test configurations](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.2 Test cases](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.2.1 \[STS\\_UCM\\_00001\] Check, if an update of a SW package is](#page-64-1)

[10.2.2 \[STS\\_UCM\\_00002\] Update a SW package, on user request.](#page-65-0) 66 [10.2.3 \[STS\\_UCM\\_00003\] Installing a SW package on user approval.](#page-66-0) 67

[10.2.4 \[STS\\_UCM\\_00004\] Uninstalling a SW package, on user re-](#page-67-0)

[10.2.5 \[STS\\_UCM\\_00005\] Rollback to previous version, after cor-](#page-68-0)

[10.2.6 \[STS\\_UCM\\_00006\] Read update history on an adaptive plat-](#page-69-0)

[10.2.7 \[STS\\_UCM\\_00007\]Data Transfer from Multiple](#page-70-0)

[10.2.8 \[STS\\_UCM\\_00008\]Install/Update/Removal of SW Package](#page-71-0)

[10.2.9 \[STS\\_UCM\\_00009\]Cancel Install/Update operation of SW](#page-72-0)

[11.1 Test System](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [11.1.1 Test configurations E2E Protection](#page-74-2) . . . . . . . . . . . . . . . 75 [11.2 Test cases](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [11.2.1 \[STS\\_E2E\\_00001\] E2E Protection from AP to AP](#page-75-1) . . . . . . 76 [11.2.2 \[STS\\_E2E\\_00002\] Corrupting APP Affecting Communication](#page-77-0) 78

[11 Test configuration and test steps for E2E Protection](#page-74-0) 75

[12 References](#page-80-0) 81

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5 of 81

[10 Test configuration and test steps for Update and Configuration Management](#page-63-0) 64

[unauthorized application](#page-59-1) . . . . . . . . . . . . . . . . . . . . 60

[application](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[thorized to receive them](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62

[available.](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[quest.](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[rupted SW package installation.](#page-68-0) . . . . . . . . . . . . . . . . 69

[form, on demand.](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70

[clients,Simultaneously.](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71

[from multiple clients,sequentially.](#page-71-0) . . . . . . . . . . . . . . . . 72

[Package .](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73

<span id="page-5-0"></span>**1 Acronyms and abbreviations**

**Description:**

**Abbreviation / Acronym:**

6 of 81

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

<span id="page-6-0"></span>**2 Scope of Document**

<span id="page-6-1"></span>**2.1 Overview on test architecture**

sending message) to IUT.

7 of 81

The system test cases are used to validate RS items in order to confirm whether requirements of functional cluster are satisfied by the AUTOSAR Adaptive Platform Demonstrator. Each test case is applicable with the coupled specification release.

In this R18-10 release, Requirement Specification of CM (someip, REST), EMO, DIA,

In this section, System Test architecture is described according to ISO 9646 test architecture manner. In System Test, FC tester is called as LT (Lower Tester) which stimulate and observe IUT (Implementation Under Test) behavior. AP instances is called as IUT (Implementation Under Test) which is the test target. Applications is called as UT (Upper Tester) which is stimulated by LT and take an action to request test step (e.g.

**Figure 2.1: System Test architecture**

The following picture describing that mapping to System Test implementation. In ST demonstrator, TCP is realized by stimulating application via Diagnostics routine ser-

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

LT, PER, IAM, UCM and E2E is in the scope of this document.

vice. PCO is realized by requesting action via ARA::API, and receive/ transmit Ethernet message so that IUT could react. Application send message after certain step is

**Figure 2.2: Map to System Test implementation**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

8 of 81

passed so that test system could observe what happens on System under test.

<span id="page-8-0"></span>**3 Limitations**

tions

9 of 81

There are several limitations in this document.

and implement use case scenarios

• Test cases may not cover whole RS as specified against test cases

• Test cases may not be fully covered by corresponding system test implementa-

• System test cases are just examples, since there could be many ways to define

• DIAG does not have any RS traceability, as it is intended to reuse WP-T results

• LT does not have any RS traceability. Traceability will be added in next release

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Test setup figure may not exactly reflect the test configuration

<span id="page-9-0"></span>**4 Test configuration and test steps for**

<span id="page-9-2"></span>**4.1.1 Test configurations Communication Management**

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

<span id="page-9-1"></span>**4.1 Test System**

**Configuration ID** STC\_CM\_00001

**Configuration ID** STC\_CM\_00002

10 of 81

**Figure 4.1: Illustration of test setup for Communication Management**

The Jenkins Server, running the job with the RESTful Communication test [REST Tester] is connected via Ethernet to ECU and backend/ cloud hosting the System Test

The communication between [REST Tester] and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Description** Client in backend/ cloud and server in vehicle communicates as per REST

**Description** Client in vehicle and server in backend/ cloud communicates as per REST

<span id="page-10-0"></span>**4.1.2 Test configurations REST**

**Configuration ID** STC\_REST\_00001

**Backend/ cloud** Server, 192.168.100.10

**Configuration ID** STC\_REST\_00002

**Backend/ cloud** Client, 192.168.100.10

Applications.

11 of 81

**ECU** Intel MinnowBoard Turbot, 192.168.100.5

**ECU** Intel MinnowBoard Turbot, 192.168.100.5

The [REST Tester] is supposed to collect the results.

<span id="page-11-0"></span>**4.2 Test cases**

**Affected**

**Trace to RS Criteria**

**Functional Cluster**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [CM Tester]

**Step 2** [APP2]

**Step 3** [APP2]

12 of 81

**Configuration Parameters**

<span id="page-11-1"></span>**4.2.1 [STS\_CM\_00001] Local and remote service discovery.**

**ID** STS\_CM\_00001 **AUTOSAR Releases** R18-10

[APP3] requests the service [SERVICE2].

[APP3] requests the service [SERVICE4].

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Request change of Machine State to Driving for

Communication Management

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

works, establishing the correct communication paths.

- [SERVICE1]: Offered by [APP2], requested by [APP1]. - [SERVICE2]: Offered by [APP2], requested by [APP3]. - [SERVICE3]: Offered by [APP1], requested by [APP2]. - [SERVICE4]: Not available, requested by [APP3].

**Test Objective** To verify that the applications are able to offer, request and stop services and that service discovery

**Summary** First, the [APP2] and [APP3] applications on [ECU2] are started when Machine State for [ECU2] is

The [CM Tester] trigger application [APP2] to Stop Offering service [SERVICE2].

The [APP1] offers the service [SERVICE3] and requests the service [SERVICE1].

5

— AUTOSAR CONFIDENTIAL —

**State** Draft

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

RS\_CM\_00101, RS\_CM\_00102, RS\_CM\_00103, RS\_CM\_00105, RS\_CM\_00107, RS\_CM\_00211.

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

13 of 81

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

<span id="page-12-0"></span>**4.2.2 [STS\_CM\_00002] Communication for Methods.**

RS\_CM\_00215, RS\_CM\_00225

Communication Management

STC\_CM\_00002

**Test Objective** To verify that the applications are able to offer, request and receive services and that communication

**State** Draft

RS\_CM\_00101, RS\_CM\_00102, RS\_CM\_00211, RS\_CM\_00212, RS\_CM\_00213, RS\_CM\_00214,

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- The existing communication services comprise the following (service names are arbitrary):

5

— AUTOSAR CONFIDENTIAL —

work in a one-to-n communication topology for Methods.

- [SERVICE5]: Offered by [APP4], requested by [APP5]. - [SERVICE6]: Offered by [APP2], requested by [APP4]. - [SERVICE7]: Offered by [APP3], requested by [APP4].

**ID** STS\_CM\_00002 **AUTOSAR Releases** R18-10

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

14 of 81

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

<span id="page-14-0"></span>**4.2.3 [STS\_CM\_00003] Communication for Events based on polling-based**

**Test Objective** To verify that the applications are able to offer, subscribe, receive and stop subscribing services and

that communication work in a one-to-n communication topology for Events. The applications are able

**State** Draft

RS\_CM\_00101, RS\_CM\_00102, RS\_CM\_00103, RS\_CM\_00104,RS\_CM\_00105, RS\_CM\_00106,

- The existing communication services comprise the following (service names are arbitrary):

application [APP5] instance on [ECU2] and another application [APP5] instance on [ECU1]. The application [APP5] [ECU2] monitors state of subscription, which is offered by [APP4] of service

The application [APP5] [ECU2] polls for receiving events from application [APP4] of service

The application [APP5] [ECU1] polls for receiving events from application [APP4] of service

5

— AUTOSAR CONFIDENTIAL —

The application [APP4] sends event to subscribed applications [APP5] on [ECU2] and [APP5] on

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

The application [APP5] [ECU1] monitors state of subscription, which is offered by [APP4] of service

- Reception of services from Server to Proxy is possible using pooling-based style. **Summary** The application [APP4] on [ECU2] offers the service [SERVICE5]. This service is subscribed by one

Receive vehicle data over service [SERVICE6].

Request service [SERVICE7] by fire & forget methods.

to receive events and access them in polling-based style.

**ID** STS\_CM\_00003 **AUTOSAR Releases** R18-10

RS\_CM\_00201, RS\_CM\_00202, RS\_CM\_00206.

- Service [SERVICE5] is an attribute of Events.

- [SERVICE5]: Offered by [APP4], requested by [APP5].

Communication Management

STC\_CM\_00002

[SERVICE5].

[SERVICE5].

[SERVICE5].

[SERVICE5].

[ECU1] of service [SERVICE5].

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

15 of 81

4

The application [APP5] [ECU2] stops subscribing service [SERVICE5].

The application [APP5] [ECU1] stops subscribing service [SERVICE5].

the last n events, n being the queue length.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Monitor state of subscription over service [SERVICE5].

Monitor state of subscription over service [SERVICE5].

Poll for receiving events from application [APP4] over

Poll for receiving events from application [APP4] over

5

— AUTOSAR CONFIDENTIAL —

Send event i.e. vehicle data over [SERVICE5] to applications [APP5] [ECU2] and [APP5] [ECU1].

subscription.

subscription.

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

Offer service [SERVICE5].

service [SERVICE5].

service [SERVICE5].

Subscribe to service [SERVICE5].

Subscribe to service [SERVICE5].

**Main Test Execution**

**Step 1** [APP4]

**Step 2** [APP5] [ECU2]

**Step 3** [APP5] [ECU1]

**Step 4** [APP5][ECU2]

**Step 5** [APP5][ECU1]

**Step 6** [APP5] [ECU2]

**Step 7** [APP5] [ECU1]

**Step 8** [APP4]

16 of 81

4 The application [APP5] [ECU2] receives updated data over service [SERVICE5] from [APP4]. The application [APP5] [ECU1] receives updated data over service [SERVICE5] from [APP4]. The applications [APP5] on [ECU2] and [APP5] on [ECU1] queue received data to ensure it receives

The application [APP5] [ECU2] monitors state of subscription and gets the current state of

The application [APP5] [ECU1] monitors state of subscription and gets the current state of

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

- [APP4], [APP5] on [ECU2] and [APP5] on [ECU1] are shut down according to Machine State.

[APP5] [ECU2]

[APP5] [ECU1]

[APP5] [ECU2]

[APP5] [ECU1]

[APP4].

[APP4].

[APP4]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

gets the current status of subscription and notification if it changes from service [SERVICE5] of application

gets the current status of subscription and notification if it changes from service [SERVICE5] of application

Event is not received over service [SERVICE5] of application [APP4].

Event is not received over service [SERVICE5] of application [APP4].

Replicates vehicle data send over service [SERVICE5] to applications [APP5] [ECU2] and [APP5] [ECU1].

> Events received and read them at the same time from service [SERVICE5] of

> Events received and read them at the same time from service [SERVICE5] of

> Queue received events until it receives the last n events over service [SERVICE5] of application [APP4].

> Queue received events until it receives the last n events over service [SERVICE5] of application [APP4].

> gets the current status of subscription, i.e. [APP5] [ECU2] has stopped subscription from service [SERVICE5].

> gets the current status of subscription, i.e. [APP5] [ECU1] has stopped subscription from service [SERVICE5].

[APP5] [ECU1] no longer receives events of service [SERVICE5] from

[APP5] [ECU2] no longer receives events of service [SERVICE5] from

[APP5] [ECU2]

[APP5] [ECU1]

[APP5] [ECU2]

[APP5] [ECU1]

[APP4].

[APP4].

[APP5] [ECU1]

[APP5] [ECU2]

application [APP4].

application [APP4].

4

Poll for receiving event from application [APP4] over

Poll for receiving event from application [APP4] over

Queue received events, n being the queue length.

Queue received events, n being the queue length.

Monitor state of subscription from service [SERVICE5] of

Monitor state of subscription from service [SERVICE5] of

<span id="page-16-0"></span>**4.2.4 [STS\_CM\_00004] Communication for Events based on event-based style.**

applications are able to receive events and access them in event-based style.

services and that communication work in a one-to-n communication topology for Events. The

**State** Draft

RS\_CM\_00101, RS\_CM\_00102, RS\_CM\_00103, RS\_CM\_00104,RS\_CM\_00105, RS\_CM\_00106,

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- The existing communication services comprise the following (service names are arbitrary):

- Reception of services from Server to Client is possible using event-based style. 5

— AUTOSAR CONFIDENTIAL —

**Test Objective** To verify that the applications are able to offer, subscribe, monitor, receive and stop subscribing

Stop subscription of service [SERVICE5].

Stop subscription of service [SERVICE5].

**ID** STS\_CM\_00004 **AUTOSAR Releases** R18-10

RS\_CM\_00201, RS\_CM\_00203, RS\_CM\_00206.

- Service [SERVICE5] is an attribute of Events.

- [SERVICE5]: Offered by [APP4], requested by [APP5].

**Step 9** [APP5] [ECU2]

**Step 10** [APP5] [ECU1]

**Step 11** [APP5] [ECU2]

**Step 12** [APP5] [ECU1]

**Step 13** [APP5] [ECU2]

**Step 14** [APP5] [ECU2]

**Step 15** [APP5] [ECU1]

**Step 16** [APP5] [ECU1]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

17 of 81

service [SERVICE5].

service [SERVICE5].

application [APP4].

application [APP4].

Communication Management

STC\_CM\_00002

4 **Summary** The application [APP4] on [ECU2] offers the service [SERVICE5]. This service is subscribed by one

[SERVICE5].

[SERVICE5].

subscription.

subscription.

**Pre-conditions** - [CM Tester] is connected to both ECUs.

**Post-conditions** CM Tester is disconnected to both ECUs.

Offer service [SERVICE5].

Subscribe to service [SERVICE5].

Subscribe to service [SERVICE5].

**Main Test Execution**

**Step 1** [APP4]

**Step 2** [APP5] [ECU2]

**Step 3** [APP5] [ECU1]

**Step 4** [APP5][ECU2]

**Step 5** [APP5][ECU1]

**Step 7** [APP5] [ECU2]

**Step 6** [APP4]

18 of 81

[ECU1] of service [SERVICE5].

receives the last n events, n being the queue length.

- Both ECUs are in Machine State Parking.

**Test Steps Pass Criteria**

Monitor state of subscription over service [SERVICE5].

Monitor state of subscription over service [SERVICE5].

Send event i.e. vehicle data over [SERVICE5] to applications [APP5] [ECU2] and [APP5] [ECU1].

Get triggered when receiving event over service

5

— AUTOSAR CONFIDENTIAL —

[SERVICE5] of application [APP4].

The application [APP5] [ECU2] stops subscribing service [SERVICE5].

The application [APP5] [ECU1] stops subscribing service [SERVICE5].

application [APP5] instance on [ECU2] and another application [APP5] instance on [ECU1]. The application [APP5] [ECU2] monitors state of subscription, which is offered by [APP4] of service

The application [APP5] [ECU1] monitors state of subscription, which is offered by [APP4] of service

The application [APP4] sends event to subscribed applications [APP5] on [ECU2] and [APP5] on

The application [APP5] [ECU2] receives updated data over service [SERVICE5] from [APP4]. The application [APP5] [ECU1] receives updated data over service [SERVICE5] from [APP4]. The applications [APP5] on [ECU2] and [APP5] on [ECU1] queue received events to ensure it

The application [APP5] [ECU2] monitors state of subscription and gets the current state of

The application [APP5] [ECU1] monitors state of subscription and gets the current state of

Through successful service discovery, a one-to-n communication topology is established. Note: As for order of offering, no particular order of offering and requesting is necessary.

- [APP4], [APP5] on [ECU2] and [APP5] on [ECU1] are shut down according to Machine State.

[APP5] [ECU2]

[APP5] [ECU1]

[APP5] [ECU2]

[APP4].

[APP4].

[APP4]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

gets the current status of subscription and notification if it changes from service [SERVICE5] of application

gets the current status of subscription and notification if it changes from service [SERVICE5] of application

Replicates vehicle data to send over service [SERVICE5] to applications [APP5] [ECU2] and [APP5] [ECU1].

Events received and read them at the same time from service [SERVICE5].

> Events received and read them at the same time from service [SERVICE5] of

> Queue received events until it receives the last n events over service [SERVICE5] of application [APP4].

> Queue received events until it receives the last n events over service [SERVICE5] of application [APP4].

> gets the current status of subscription, i.e.[APP5] [ECU2] has stopped the subscription from service [SERVICE5].

> gets the current status of subscription, i.e. [APP5] [ECU1] has stopped the subscription from service [SERVICE5].

[APP5] [ECU1] no longer receives events of service [SERVICE5] from

[APP5] [ECU2] no longer receives events of service [SERVICE5] from

[APP5] [ECU1]

[APP5] [ECU2]

[APP5] [ECU1]

[APP5] [ECU2]

[APP5] [ECU1]

[APP4]

[APP4]

application [APP4].

4

Get triggered when receiving event over service

Queue received events, n being the queue length.

Queue received n events, n being the queue length.

Monitor state of subscription from service [SERVICE5] of

Monitor state of subscription from service [SERVICE5] of

**Test Objective** To verify that server in vehicle responds client-defined request according to REST. **ID** STS\_REST\_00001 **AUTOSAR Releases** R18-10

**Trace to RS Criteria** RS\_CM\_00300, RS\_CM\_00304, RS\_CM\_00309, RS\_CM\_00312

<span id="page-18-1"></span>**4.3.1 [STS\_REST\_00001] Client in backend/ cloud and server in vehicle com-**

REST **State** Draft

• First client is set up and request is created with URI and Methods

5

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

• Request is sent and response is received from server.

5

— AUTOSAR CONFIDENTIAL —

Stop subscription of service [SERVICE5].

Stop subscription of service [SERVICE5].

**Step 8** [APP5] [ECU1]

**Step 9** [APP5] [ECU2]

**Step 10** [APP5] [ECU1]

**Step 11** [APP5] [ECU2]

**Step 12** [APP5] [ECU2]

**Step 13** [APP5] [ECU1]

**Step 14** [APP5] [ECU1]

<span id="page-18-0"></span>**4.3 Test cases REST**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

19 of 81

[SERVICE5].

application [APP4].

application [APP4].

**municates according to REST**

STC\_REST\_00001

RESTful API is configured

**Summary** • Client is in backend/ cloud and server is in vehicle.

(GET/PUT/ POST/DELETE/OPTIONS).

Positive response is received

Positive response is received

from Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

Send Request to get status of Resource1/Element1

**Pre-conditions** - [REST Tester] is connected to ECU (vehicle).

**Step 1** [REST Client Application]

**Step 2** [REST Server Application]

**Step 3** [REST Client Application]

**Step 4** [REST Server Application]

20 of 81

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

**Main Test Execution**

4 • Server provide a RESTful service [SERVICE1] which has resources [Resource1] and

[Resource2/Element2]. Element1 have possible states <State1> and <State2> while Element2 have <State3> and <State4>. A new element [Element3] is created in resource

[Resource2]. Each resource has elements like - [Resource1/Element1],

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

URI: http://<host-name>:<port>/SERVICE1/Resource2

5

— AUTOSAR CONFIDENTIAL —

Send Request to update Resource1/Element1

**Step 5** [REST Client Application]

**Step 6** [REST Server Application]

**Step 7** [REST Client Application]

**Step 8** [REST Server Application]

**Step 9** [REST Client Application]

**Step 10** [REST Server Application]

**Step 11** [REST Client Application]

21 of 81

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

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Server Response: HTTP/1.1 200 OK

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resource2

Server Response: HTTP/1.1 200 OK

(change status 1 to status 2)

from Server.

Positive response is received

Positive response is received

Positive response is received

Positive response is received

from Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

from Server.

from Server.

4

name>:<port>/SERVICE1/Resource2/Element2/<Status>

URI: http://<host-name>:<port>/SERVICE1/Resource2/Element3

http://<host-name>:<port>/SERVICE1/Resource2/Element3

URI: http://<host-name>:<port>/SERVICE1/Resource2

name>:<port>/SERVICE1/Resource2/Element2/<Status>

name>:<port>/SERVICE1/Resource2/Element3/<Status>

URI: http://<host-name>:<port>/SERVICE1/Resource2/Element3

http://<host-name>:<port>/SERVICE1/Resource2/Element3

URI: http://<host-name>:<port>/SERVICE1/Resource2

5

— AUTOSAR CONFIDENTIAL —

**Step 12** [REST Server Application]

**Step 13** [REST Client Application]

**Step 14** [REST Server Application]

**Step 15** [REST Client Application]

**Step 16** [REST Server Application]

**Step 17** [REST Client Application]

**Step 18** [REST Server Application]

**Step 19** [REST Client Application]

22 of 81

URI :

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI :

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

URI : http://<host-

Method: DELETE

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: POST

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Server Response: HTTP/1.1 200 OK

Send Request to create Resorce2/Element3

Server Response: HTTP/1.1 201 Created

Send Request to get details of Resource2

Server Response: HTTP/1.1 200 OK

Send Request to delete [Element3]

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resource2

(Element 3 should be deleted)

from Server.

from Server.

Positive response is received

Negative response is received

4

<span id="page-22-0"></span>**4.3.2 [STS\_REST\_00002] Client in vehicle and server in backend/ cloud com-**

name>:<port>/SERVICE1/Resource2/Element2/<Status>

**Step 20** [REST Server Application]

**Step 21** [REST Client Application]

**Step 22** [REST Server Application]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

23 of 81

URI : http://<host-

Method = GET,

**municates according to REST**

STC\_REST\_00002

DELETE.

Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

RESTful API is configured

**Summary** - Client is in vehicle and server is in backend/ cloud.

(GET/PUT/ POST/DELETE/OPTIONS).

- ECU is in Machine State Parking.

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Test Steps Pass Criteria**

Server Response: HTTP/1.1 200 OK

URI: http://<host-name>:<port>/SERVICE5

URI: http://<host-name>:<port>/SERVICE5

**Test Objective** To verify that server in backend responds client-defined request according to REST.

RS\_CM\_00300, RS\_CM\_00304, RS\_CM\_00309, RS\_CM\_00312

- First client is set up and request is created with URI and Methods

- Response from server is processed and then client unsubscribe from the event.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- Server provide a RESTful service [SERVICE2] which has resources [Resource5] and [Resource6]. Each resource has elements like - [Resource5/Element5], [Resource6/Element6]. Element5 have possible states <State5> and <State6> while Element6 have <State7> and <State8>. A new element [Element7] is created in resource [Resource6] using POST and later [Element7] is deleted using

- Request is sent and response is received from server.

REST **State** Draft

**ID** STS\_REST\_00002 **AUTOSAR Releases** R18-10

Send an invalid URI Request

Server replies with Status: 404

Positive response is received from

Positive response is received from

Positive response is received from

Server.

Server.

Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

Send Request to get status of Resource5/Element5

name>:<port>/SERVICE2/Resource5/Element5/?Status

name>:<port>/SERVICE2/Resource5/Element5/<Status>

name>:<port>/SERVICE2/Resource5/Element5/Status6

name>:<port>/SERVICE2/Resource5/Element5/<Status>

Send Request to get status of Resource5/Element5

name>:<port>/SERVICE2/Resource5/Element5/?Status

name>:<port>/SERVICE2/Resource5/Element5/<Status>

URI: http://<host-name>:<port>/SERVICE2/Resource6

5

— AUTOSAR CONFIDENTIAL —

Send Request to update Resource5/Element5

**Step 1** [REST Client Application]

**Step 2** [REST Server Application]

**Step 3** [REST Client Application]

Method: GET URI: http://<host-

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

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

Server Response: HTTP/1.1 200 OK

Server Response: HTTP/1.1 200 OK

Send Request to get details of Resourc6

**Step 4** [REST Server Application]

**Step 5** [REST Client Application]

**Step 6** [REST Server Application]

**Step 7** [REST Client Application]

24 of 81

Server Response: HTTP/1.1 200 OK

(change status 5 to status 6)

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

**Step 8** [REST Server Application]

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

25 of 81

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

URI : http://<host-

Method: DELETE

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method: POST

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

Server Response: HTTP/1.1 200 OK

Send Request to create Resorce6/Element7

Server Response: HTTP/1.1 201 Created

Send Request to get details of Resource6

Server Response: HTTP/1.1 200 OK

Send Request to delete [Element7]

Server Response: HTTP/1.1 200 OK

name>:<port>/SERVICE2/Resource6/Element6/<Status>

http://<host-name>:<port>/SERVICE2/Resource6/Element7

http://<host-name>:<port>/SERVICE2/Resource6/Element7

URI: http://<host-name>:<port>/SERVICE2/Resource6

name>:<port>/SERVICE2/Resource6/Element6/<Status>

name>:<port>/SERVICE2/Resource6/Element7/<Status>

http://<host-name>:<port>/SERVICE2/Resource6/Element7

http://<host-name>:<port>/SERVICE2/Resource6/Element7

5

— AUTOSAR CONFIDENTIAL —

Positive response is received from

Negative response is received from

Server.

Server.

4

**Step 15** [REST Client Application]

**Step 16** [REST Server Application]

**Step 17** [REST Client Application]

**Step 18** [REST Server Application]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

26 of 81

Method: GET

Host: <host-name> ContentLength : <length> ContentType: <application/json>

Version: HTTP/1.1

URI : http://<host-

Method = GET,

RS\_CM\_00301

**Pre-conditions** - [REST Tester] is connected to ECU.

- ECU is in Machine State Parking.

STC\_REST\_00002

RESTful API is configured

Send Request to get details of Resource6

Server Response: HTTP/1.1 200 OK

URI: http://<host-name>:<port>/SERVICE5

URI: http://<host-name>:<port>/SERVICE5

without changing any application code.

**ID** STS\_REST\_00003 **AUTOSAR Releases** R18-10

- Request is sent and response is received from server.

instance of [APP1] in backend request [SERVICE2] using HTTP.

Send an invalid URI Request

Server replies with Status: 404

URI: http://<host-name>:<port>/SERVICE2/Resource6

name>:<port>/SERVICE2/Resource6/Element6/<Status>

<span id="page-25-0"></span>**4.3.3 [STS\_REST\_00003] Portability of RESTful adaptive applications**

**Test Objective** To verify that the same RESTful adaptive application can be used with HTTP/1.1 or a IPC binding

REST **State** Draft

**Summary** - Client Application [APP1] has two instances one is in vehicle ECU [ECU1] and another is in backend [ECU2]. While Server Application [APP2] is in vehicle ECU [ECU1] only.

5

— AUTOSAR CONFIDENTIAL —

- Server application [APP2] provides a service [SERVICE2] with resource [Resource1] service [SERVICE2] is requested by [APP1] by HTTP and inter Process Communication (IPC). - Response from server is processed and then client unsubscribe from the event.

- Client is stopped. Note: In-vehicle ECU instance of [APP1] uses IPC to request the service while

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Server.

Server

4

**Step 2** [REST Server Application] [APP2] [ECU1] Positive response is received from

**Step 4** [REST Server Application] [APP2] [ECU1] Positive response is received from

REST **State** Draft

RS\_CM\_00301, RS\_CM\_00305, RS\_CM\_00306, RS\_CM\_00308, RS\_CM\_00307, RS\_CM\_00313

- Request is sent and response is received from server as Object Graph having payload format JSON

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Step 1** [REST Client Application] [APP1] [ECU1] Send Request (using IPC) to get status of Resource1

**Step 3** [REST Client Application] [APP1] [ECU2] Send Request (using HTTP) to get status of Resource1

**Test Objective** To verify the Abstraction of the used payload format (e.g. JSON or XML). **ID** STS\_REST\_00004 **AUTOSAR Releases** R18-10

**Summary** - Client and Server Applications communicates as per RESTful communication.

- First client is set up and request is created with URI and Methods

- Response from server is processed and then client unsubscribe from the event.

<span id="page-26-0"></span>**4.3.4 [STS\_REST\_00004] Data Representation**

STC\_REST\_00002

or XML.

**Step 1** [REST Client Application]

Method: GET URI: http://<host-

Host: <host-name>

- Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

RESTful API is configured

(GET/PUT/ POST/DELETE/OPTIONS).

- ECU is in Machine State Parking.

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

5

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

**Test Steps Pass Criteria**

**Main Test Execution**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

27 of 81

Positive response is received from

Positive response is received from

Response is rejected due to mismatch in Content type.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Server.

Server.

4

4

name>:<port>/SERVICE1//Resource1/Element1/<Status>

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1//Resource1/Element1/<Status>

— AUTOSAR CONFIDENTIAL —

ContentLength: <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI: http://<host-

<resources>

<elements>

</elements> <elements>

</elements> </resources>

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/json> Version: HTTP/1.1

Status: <Status1> URI : http://<host-

<sup>5</sup> 28 of 81

Server Response: HTTP/1.1 Content-Type: <application/xml>

**Step 5** [REST Client Application]

**Step 6** [REST Server Application]

Server Response: HTTP/1.1 200 OK Content-Type: <application/json>

Server Response: HTTP/1.1 200 OK Content-Type: <application/xml>

<resource>Resource1</resource>

<status>Status1</status>

<status>Status2</status>

**Step 2** [REST Server Application]

**Step 3** [REST Client Application]

**Step 4** [REST Server Application]

> Response is rejected due to mismatch in Content type.

4

Send Request to get status of Resource1/Element1

name>:<port>/SERVICE1/Resource1/Element1/?Status

name>:<port>/SERVICE1/Resource1/Element1/<Status>

<span id="page-28-0"></span>**4.3.5 [STS\_REST\_00005] Event communication with Web-sockets**

**Summary** - Client sends a handshake request to server to establish Websocket connection. - Server returns a Websocket handshake response.

REST **State** Draft

- Once the connection is established both client and server can listen for events. - Event subscription message is sent as JSON over Websocket channel. - Then Event cancellation message is sent as JSON over Websocket channel - Response from server is processed and then client unsubscribe from the event.

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** To verify the event-based communication with the Websocket protocol. **ID** STS\_REST\_00005 **AUTOSAR Releases** R18-10

**Step 7** [REST Client Application]

**Step 8** [REST Server Application]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Main Test Execution**

29 of 81

Method: GET URI: http://<host-

Host: <host-name> ContentLength: <length> Accept: <application/xml> Version: HTTP/1.1

Status: <Status1> URI: http://<host-

RS\_CM\_00314

STC\_REST\_00001

- Client is stopped. **Pre-conditions** - [REST Tester] is connected to ECU.

- ECU is in Machine State Parking.

**Post-conditions** TCP connections between [REST Tester] and both ECUs are closed.

**Test Steps Pass Criteria**

RESTful API is configured

Server Response: HTTP/1.1 Content-Type: <application/json>

Positive Handshake Response is

Positive Subscription Response is

Positive cancellation Response is

Error message is received from

received from Server.

received from Server.

Server.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

received from Server.

4

**Step 1** [REST Client Application] Send handshake request to server to establish Websocket connection. GET /<protocol> HTTP/1.1 Host: server.<URL> Upgrade: websocket Connection: Upgrade

Sec-WebSocket-Key: <key>==

Handshake from the server: HTTP/1.1 101 Switching Protocols

Sec-WebSocket-Accept: <key>o= Sec-WebSocket-Protocol: <protocol>

**Step 3** Websocket channel is opened during the first Event subscription

Server Responses to subscription message

Server Responses to cancellation message

Server sends the Event error messages as JSON over the

— AUTOSAR CONFIDENTIAL —

**Step 7** [REST Client Application] Request Error message from server.

**Step 5** [REST Client Application] Event cancellation message is sent as JSON over Websocket channel

and subscription message is sent as JSON over Websocket

Sec-WebSocket-Protocol: <protocol> Sec-WebSocket-Version: <version>

Origin: http://<URL>

Upgrade: websocket Connection: Upgrade

**Step 2** [REST Server Application]

channel.

**Step 4** [REST Server Application]

**Step 6** [REST Server Application]

**Step 8** [REST Server Application]

30 of 81

"type": "subscribe"

"type": "unsubscribe"

Websocket channel. "type": "error"

<span id="page-30-0"></span>**5 Test configuration and test steps for Execution**

**Figure 5.1: Illustration of test setup for Execution Management.**

The Jenkins Server, running the job with the Execution Management test (Exec Tester) is connected via Ethernet to ECU2 hosting the System Test Applications [APP2],

The communication between Exec Tester and the applications on the ECU may take

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

place over the Diagnostics functional cluster in form of diagnostic messages.

**Management**

<span id="page-30-2"></span>**5.1.1 Test configurations**

<span id="page-30-3"></span>**5.1.1.1 STC\_EMO\_00001**

[APP3], [APP4] and [APP5].

31 of 81

**Configuration ID** STC\_EMO\_00001

**Description** Standard Jenkins server for Execution Management test

The Exec Tester is supposed to check the pass criteria.

**ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-30-1"></span>**5.1 Test System**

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

<span id="page-31-0"></span>**5.1.1.2 STC\_EMO\_00002**

**Configuration ID** STC\_EMO\_00002

[APP3], [APP4], [APP5] and [APP6].

32 of 81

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

<span id="page-32-0"></span>**5.1.1.3 STC\_EMO\_00003**

[APP3], [APP4] and [APP5].

33 of 81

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

<span id="page-33-0"></span>**5.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

34 of 81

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

**ID** STS\_EMO\_00001 **AUTOSAR Releases** R18-10

RS\_EM\_00100, RS\_EM\_00101

shall start is defined.

STC\_EMO\_00001

<span id="page-33-1"></span>**5.2.1 [STS\_EMO\_00001] Startup of applications with change of machine state.**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State and that applications associated with the new Machine State are started.

5

— AUTOSAR CONFIDENTIAL —

• Machine State Driving, in which all System Test Applications [APP2], [APP3], [APP4] and [APP5]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Execution Management **State** Draft

> Machine State for ECU2 is changed to *Parking*.

[APP2] is not executed.

[APP3] is not executed.

[APP4] is not executed.

[APP5] is not executed.

Machine State for ECU2 is changed to *Driving*.

[APP2] is executed.

[APP3] is executed.

[APP4] is executed.

[APP5] is executed.

4

[APP2], [APP3], [APP4] and [APP5] associated with this Machine State is verified.

A change of Machine State from *Startup* to *Parking* is requested and it is verified that [APP2], [APP3],

A change of Machine State from *Parking* to *Driving* is requested and the startup of the applications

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

**Step 7** [Exec Tester]

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

**Step 11** [Exec Tester]

**Step 12** [Exec Tester]

35 of 81

**Step 8** [SM]

Manager.

Manager.

[APP4] and [APP5] are not started.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Query execution status of [APP2].

Query execution status of [APP3].

Query execution status of [APP4].

Query execution status of [APP5].

Query execution status of [APP2].

Query execution status of [APP3].

Query execution status of [APP4].

Query execution status of [APP5].

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Parking* for ECU2.

Request change of Machine State to *Driving* for ECU2.

Request for change of Machine State to *Driving* from Execution

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Request for change of Machine State to *Parking* from Execution

> Machine State for ECU2 is changed to *Shutdown*.

Message with context ID CTX2 and application ID APPID2 is received which is logged at [APP2] application termination Message with context ID CTX3 and application ID APPID3 is received which is logged at [APP3] application termination 5

<span id="page-35-0"></span>**5.2.2 [STS\_EMO\_00002] Shutdown of applications with change of machine**

**Test Objective** Verification, that the execution management functional cluster executes a well-defined shutdown sequence for all configured and running applications, When shut-down is initiated

Execution Management **State** Draft

**Summary** A change of Machine State from *Driving* to *Shutdown* is requested and the Shutdown of the applications

- Machine State Driving, in which all System Test Applications [APP2], [APP3], [APP4] and [APP5] shall

[APP2], [APP3], [APP4] and [APP5] is verified by logging the messages at the termination of application.

- Applications [APP2], [APP3], [APP4] and [APP5] are registered for logging and default log level is set to

**ID** STS\_EMO\_00002 **AUTOSAR Releases** R18-10

RS\_EM\_00100, RS\_EM\_00101

- ECU ID for ECU2 is set to ECU2 - [APP2] has LT Application ID APPID2. - Context ID for [APP2] is set to CTX2 - [APP3] has LT Application ID APPID3. - Context ID for [APP3] is set to CTX3 - [APP4] has LT Application ID APPID4. - Context ID for [APP4] is set to CTX4 - [APP5] has LT Application ID APPID5. - Context ID for [APP5] is set to CTX5

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Verbose.

Manager.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Shutdown* for ECU2.

**Test Steps Pass Criteria**

Request for change of Machine State to *Shutdown* from Execution

Observe the log for applications [APP2], [APP3], [APP4] and [APP5]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- ECU2 is in Machine State Driving. - Operating system on ECU2 has booted.

STC\_EMO\_00001

start is defined.

**state to Shutdown**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

36 of 81

**Main Test Execution**

**Step 2** [SM]

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

> 4 Message with context ID CTX4 and application ID APPID4 is received which is logged at [APP4] application termination Message with context ID CTX5 and application ID APPID5 is received which is logged at [APP5] application termination

4

<span id="page-36-0"></span>**5.2.3 [STS\_EMO\_00003] Ordered Startup and Shutdown of Executables based**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Machine State

with other processes. Also to verify the ordered shutdown of the processes.

Execution Management **State** Draft

**ID** STS\_EMO\_00003 **AUTOSAR Releases** R18-10

RS\_EM\_00100, RS\_EM\_00101, RS\_EM\_00103

STC\_EMO\_00002

- ECU ID for ECU2 is set to *ECU2* - [APP2] has LT Application ID *APPID2* - Context ID for [APP2] is set to *CTX2* - [APP3] has LT Application ID *APPID3* - Context ID for [APP3] is set to *CTX3* - [APP4] has LT Application ID *APPID4* - Context ID for [APP4] is set to *CTX4* - [APP5] has LT Application ID *APPID5* - Context ID for [APP5] is set to *CTX5* - [APP6] has LT Application ID *APPID6* - Context ID for [APP6] is set to *CTX6*

**Summary** When initialized the system state is *Startup*.

Manifest.

and that applications associated with the new Machine State are started considering the dependency

- Machine State *Driving*, in which System Test Applications [APP2], [APP3] and [APP4] shall start is defined. Dependency with other process is configured as mentioned in section 5.2.1.2.2 Application

A change of Machine State from *Startup* to *Driving* is requested and the startup of the applications [APP2], [APP3] and [APP4] associated with this Machine State are verified in the order of [APP2], [APP3]

A change of Machine State from *Driving* to *Parking* is requested and the termination of the applications [APP2], [APP3] and [APP4] is verified in the order of [APP4], [APP3] and [APP2] by logging the

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

and [APP4] by logging the messages at the Start of application processes.

5

— AUTOSAR CONFIDENTIAL —

messages at the termination of application processes.

**on the dependency with other processes**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

37 of 81

> Machine State for ECU2 is changed to *Driving*.

Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [APP2] application startup

Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [APP3] application startup

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [APP4] application startup

Machine State for ECU2 is changed to *Parking*.

Message with context ID *CTX4* and application ID *APPID4* is received which is logged at [APP4] application termination

Message with context ID *CTX3* and application ID *APPID3* is received which is logged at [APP3] application termination

Message with context ID *CTX2* and application ID *APPID2* is received which is logged at [APP2] application termination

4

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

**Step 9** [Exec Tester]

**Step 10** [Exec Tester]

38 of 81

**Step 7** [SM]

Manager.

Manager.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to *Driving* for ECU2.

Observe the log for applications [APP2]

Observe the log for applications [APP3]

Observe the log for applications [APP4]

Observe the log for applications [APP4]

Observe the log for applications [APP3]

Observe the log for applications [APP2]

Request change of Machine State to *Shutdown* for ECU2.

Request for change of Machine State to *Parking* from Execution

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

- ECU2 is in Machine State *Startup*. - Function Group State for [FG2] is *Off*. - Operating system on ECU2 has booted.

> Function Group State [FG2] for ECU2 is changed to *On*.

> Function Group State [FG2] for ECU2 is changed to *Activate*.

[APP5] is executed.

[APP6] is executed.

<span id="page-38-0"></span>**5.2.4 [STS\_EMO\_00004] Startup of applications with change of Function Group**

**Test Objective** Verification, that the execution management functional cluster can perform a change of Function Group State and that Applications associated with the new Function Group State are started.

- Function Group State *Activate* and Function Group State *On* of [FG2] in which System Test Application

- Function Group State *Activate* of [FG2] in which System Test Application [APP6] shall start is defined

A change of Function Group State of [FG2] to *On* is requested and the startup of the application [APP5]

A change of Function Group State of [FG2] to *Activate* is requested and the startup of [APP6] associated

Execution Management **State** Draft

**ID** STS\_EMO\_00004 **AUTOSAR Releases** R18-10

RS\_EM\_00100, RS\_EM\_00101

[APP5] shall start is defined.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

Execution Manager.

Execution Manager.

Query execution status of [APP5].

Query execution status of [APP6].

**Summary** When initialized the Function Group State of [FG2] is *Off*.

with this Function Group State is verified.

- Function Group State [FG2] is *Off*. - Operating system on ECU2 has booted.

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Function Group State [FG2] to *On*.

**Test Steps Pass Criteria**

Request for change of Function Group State [FG2] to *On* from

Request change of Function Group State [FG2] to *Activate*.

Request for change of Function Group State [FG2] to *Activate* from

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

associated with this Function Group State is verified.

STC\_EMO\_00002

**state**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 5** [SM]

39 of 81

**Step 1** [Exec Tester]

**Step 3** [Exec Tester]

**Step 4** [Exec Tester]

**Step 6** [Exec Tester]

> Machine State for ECU2 is changed to *Driving*.

Received the Process ID of Execution Manager.

Received the Process ID of

The Parent Process ID of [APP2] Process is received as

No child Processes of [APP2] Process shall be received.

*EXMPID*(1)

*EXMPID*(1)

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[APP2] Process *APP2PID*

<span id="page-39-0"></span>**5.2.5 [STS\_EMO\_00005] Execution Management shall prevent Processes from**

**Test Objective** Verification that the execution management shall prevent Processes from directly starting other

Execution Management **State** Draft

- Machine State Driving, in which all System Test Applications [APP2] and [APP3] shall start is defined

Create or fork a Process from [APP2] Process and verify that no child Processes are created from

Execute [APP5] Process from [APP3] Process and verify that the [APP5] Process is not invoked from

- Each of the Applications [APP2], [APP3], [APP4] and [APP5] have one Executable invoked by a Process

and Machine State Parking in which Applications [APP4] and [APP5] shall start is defined.

**Summary** A change of Machine State from *Startup* to *Driving* is requested. Start of [APP2] and [APP3] Processes

**ID** STS\_EMO\_00005 **AUTOSAR Releases** R18-10

**directly starting other Processes**

Processes

RS\_EM\_00009

STC\_EMO\_00003

[APP2] Process.

[APP3] Process.

**Pre-conditions** - Exec Tester is connected to ECU2 via TCP.

from Execution Manager is checked.

- ECU2 is in Machine State *Startup*. - Operating system on ECU2 has booted.

Fork or create a Process from [APP2]

Get the Process ID of [APP2] Process

Get the Process ID of the Execution Manager

Get the Parent Process ID of [APP2] Process

Get the Child Processes of Process ID *APP2PID*

- Software components on ECU2 are initialized.

TCP connection between Exec Tester and ECU2 is closed.

Request change of Machine State to Driving for ECU2.

**Test Steps Pass Criteria**

Request for change of Machine State to *Driving* from Execution

**Step 3** Query execution status of [APP2] [APP2] Process is executed

**Step 9** Query execution status of [APP3] [APP3] Process is executed 5

— AUTOSAR CONFIDENTIAL —

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

**Postconditions**

**Main Test Execution**

**Step 2** [SM]

**Step 4** [APP2]

**Step 5** [Exec Tester]

**Step 6** [Exec Tester]

**Step 7** [Exec Tester]

**Step 8** [Exec Tester]

40 of 81

**Step 1** [Exec Tester]

Manager.

[APP5] Process is not executed

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Execute or Invoke [APP5] Process from [APP3] Process

**Step 10** [APP3]

41 of 81

<span id="page-41-0"></span>**6 Test configuration and test steps for Diagnostics**

The Jenkins Server running the job with the [Diagnostic Tester] is connected via Ethernet to [ECU1] hosting the System Test Application [APP1] respectively. The [Diagnostic Tester] will open TCP connections on port 13400 and send diagnostic data as UDS re-

**Figure 6.1: Illustration of test setup for Diagnostics.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-41-1"></span>**6.1 Test System**

quests in DoIP packets.

42 of 81

<span id="page-41-2"></span>**6.1.1 Test configurations**

**Configuration ID** STC\_DIAG\_00001

**Description** Standard Jenkins server for diagnostic test **ECU 1** Intel Minnowboard Turbot, 192.168.100.5

**Jenkins** Jenkins Server, 192.168.100.10

> Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

<span id="page-42-1"></span>**6.2.1 [STS\_DIAG\_00001] Utilization of Diagnostic service ReadDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service ReadDataByIdentifier (0x22) by external Tester

• Service instance for service ReadDataByIdentifier with DID <0x0001> is configured.

Diagnostics Module. The UDS service ReadDataByIdentifier (0x22) is used. The AP Diagnostics Module has to call a service in the Application Layer to retrieve the requested information and send it back as UDS response. If an unknown identifier is queried, a negative response must be sent.

Diagnostic **State** Draft

• Service instance with DID <0x0099> is NOT configured. **Summary** This basic test tries to query the value of a variable contained by [APP1] on [ECU1] over the AP

**(0x22) by external Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00001 **AUTOSAR Releases** R18-10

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

RS traceability will be added in next release

via UDS messages over DoIP.

STC\_DIAG\_00001

- Diagnostics module:

<span id="page-42-0"></span>**6.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 2** [APP1]

**Step 4** [APP1]

**Step 6** [APP1]

43 of 81

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

data.

**Configuration Parameters**

> than <var1> by <delta> i.e. <var2>=<var1> + <delta>.

0x7F 0x22 0x31.

Positive response received (0x62 ...). Payload of UDS response contains DID data. Compare values of <var1> and <var2>. <var2> should be greater

Tester receives negative response:

Negative response received: Service Not Supported in Active Session

(0x7F 0x31 0x7F).

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

<span id="page-43-0"></span>**6.2.2 [STS\_DIAG\_00002] Utilization of Diagnostic service RoutineControl (0x31)**

**Test Objective** Verification of correct behavior of Diagnostic service RoutineControl (0x31) by external Tester via UDS

[SERVICE1] in [APP1] - In this [SERVICE1], two different contents are available

• Service instance for service RoutineControl with RID <0x0001> is configured and only

RoutineControl (0x31). In DefaultSession, execution is not allowed and a negative response is sent. After switching to ExtendedDiagnosticSession, the routine is started and a positive response is sent.

Diagnostic **State** Draft

available in Extended Diagnostic Session. • Service Diagnostic Session Control is configured.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized. - [APP1] sends <Content1> via [SERVICE1]. **Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS request to change content of [SERVICE1]:

UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

**Summary** This test tries to start a routine in [APP1] over the AP Diagnostics Module and the UDS service

5

— AUTOSAR CONFIDENTIAL —

Receive UDS response and save value of <int1> in <var2>.

Send UDS Request to query data with a non-implemented

**by external Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00002 **AUTOSAR Releases** R18-10

RS traceability will be added in next release

- The following service is configured

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

messages over DoIP.

STC\_DIAG\_00001

• <Content1> • <Content2> - Diagnostics module:

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

44 of 81

**Step 1** [Diagnostic Tester]

**Configuration Parameters**

DID:

Positive response received (0x50

Content of Service is changed to

Positive response received (0x71 ...).

0x03).

<Content2>

4

<span id="page-44-0"></span>**6.2.3 [STS\_DIAG\_00003] Utilization of Diagnostic service TesterPresent (0x3E)**

**Test Objective** Verification of correct behavior of Diagnostic service TesterPresent (0x3E) by External Tester via UDS

**Summary** TesterPresent request is sent to indicate that previously activated non-default (e.g. extended) session

5

— AUTOSAR CONFIDENTIAL —

• Service instance for service RoutineControl with RID <0x0001> is configured and only

will still be active. The UDS service RoutineControl (0x31) is executed to check if Extended session is active (Any other service which is supported in extended session may be used). Positive response is received for the TesterPresent request if suppressPosRspMsgIndicationBit is set to FALSE. No response is expected (by Client) from Server if, suppressPosRspMsgIndicationBit is set to TRUE

• Service Diagnostic Session Control and Extended Diagnostic Session time out is configured.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Diagnostic **State** Draft

available in Extended Diagnostic Session.

Send UDS request to start an Extended Diagnostic Session:

Send UDS request to change content of [SERVICE1] from

Start mechanism to change content of [SERVICE1] from

Return from Subfunction Start of Routine with RID

**by External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00003 **AUTOSAR Releases** R18-10

RS traceability will be added in next release

• TesterPresent is configured.

**Post-conditions** TCP connection between Jenkins server and [ECU1] is closed.

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port. - Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

UDS-Service: DiagnosticSessionControl

UDS-Payload: 0x10 0x03

<Content1> to <Content2>: UDS-Service: RoutineControl UDS-Payload: 0x31 0x01 ...

<Content1> to <Content2>

Receive UDS response.

messages over DoIP.

STC\_DIAG\_00001

Diagnostics module:

<0x0001>.

**Step 2** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [APP1]

**Step 5** [APP1]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

45 of 81

**Configuration Parameters**

**Step 6** [Diagnostic Tester]

Positive response received

Positive response received

Positive response received

Negative response received: Service Not Supported in Active Session (0x7F 0x31 0x7F (NRC)).

Positive response received

No response received for UDS request TesterPresent.

(0x50 0x03).

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

(0x50 0x03).

(0x7E 0x00).

(0x71 ...).

4

Send UDS request to start an Extended Diagnostic Session:

UDS-Service: DiagnosticSessionControl(SID 0x10)

Wait for time <t1> such that <t1> is less than Diagnostic

1) <t2> is greater than Diagnostic session timer timeout. 2) <t2> is less than sum of Extended session timer and

Send UDS request RoutineControl to confirm if Extended

Send UDS request Tester Present with suppressPosRspMsg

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

IndicationBit is set to TRUE. UDS-Service: TesterPresent UDS-Payload: 0x3E 0x80

UDS-Service: DiagnosticSessionControl

UDS-Service: RoutineControl (SID 0x31)

Stop sending TesterPresent and wait for Extended

Send UDS request RoutineControl to confirm if Extended

Send UDS request to start an Extended Diagnostic Session:

Wait for time <t1> such that <t1> is less than Diagnostic

Send UDS request TesterPresent with suppressPosRspMsg

5

— AUTOSAR CONFIDENTIAL —

UDS-Payload: 0x3E 0x00

Session is active.

Session is active.

UDS-Service: TesterPresent (SID 0x3E)

**Step 1** [Diagnostic Tester]

**Step 2** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 7** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

**Step 10** [Diagnostic Tester]

46 of 81

Positive response received

Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

(0x71 ...).

4

<span id="page-46-0"></span>**6.2.4 [STS\_DIAG\_00004] Utilization of Diagnostic service WriteDataByIdentifier**

**Test Objective** Verification of correct behavior of Diagnostic service WriteDataByIdentifier (0x2E) by External Tester

Diagnostics module: - Service instances for service ReadDataByIdentifier and WriteDataByIdentifier

Diagnostics Module. The UDS service ReadDataByIdentifier (0x22) is used and then the value of <int1> is overwritten by UDS service WriteDataByIdentifier (0x2E). Overwritten value of the variable

Diagnostic **State** Draft

**Summary** This basic test tries to query the value of <int1> contained by [APP1] on [ECU1] over the AP

<int1> is read back using UDS service ReadDataByIdentifier (0x22).

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Pre-conditions** - [Diagnostic Tester] is connected to [ECU1] via TCP socket on DoIP-Port - Software components on [ECU1] are initialized. **Post-conditions** TCP connection between [Diagnostic Tester] and [ECU1] is closed.

**Test Steps Pass Criteria**

Send UDS Request to query value of <int1>:

Receive UDS response with value of <int1>.

UDS-Service: ReadDataByIdentifier

UDS-Payload: 0x22 ...

Wait for invocation.

1) <t2> is greater than Diagnostic session timer timeout. 2) <t2> is less than sum of Extended session timer and

Send UDS request RoutineControl to confirm if Extended

**(0x2E) by External Tester via UDS messages over DoIP.**

**ID** STS\_DIAG\_00004 **AUTOSAR Releases** R18-10

RS traceability will be added in next release

with DID <0x0001> are configured.

**Step 11** [Diagnostic Tester]

**Step 12** [Diagnostic Tester]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 2** [APP1]

47 of 81

**Step 1** [Diagnostic Tester]

**Step 3** [Diagnostic Tester]

**Configuration Parameters**

Wait for time <t2> such that -

Diagnostic session timer timeout.

UDS-Service: RoutineControl UDS-Payload: 0x31 ...

via UDS messages over DoIP.

STC\_DIAG\_00001

Session is active.

Positive response received (0x6E ...)

Implementation of method Read for DID <0x0001> is invoked.

Positive response received (0x62 ...). Payload of UDS response contains DID data with value of <int1>.

Both values should be equal.

after successful write.

4

Send UDS Request to overwrite value of <int1> with <int2>

Receive UDS response with value of <int1> and store it in

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Step 4** [Diagnostic Tester]

**Step 5** [Diagnostic Tester]

**Step 6** [Diagnostic Tester]

**Step 8** [Diagnostic Tester]

**Step 9** [Diagnostic Tester]

<var>.

**Step 7** [APP1]

48 of 81

UDS-Service: WriteDataByIdentifier UDS-Payload: 0x2E ...

UDS-Service: ReadDataByIdentifier UDS-Payload: 0x22 ...

Wait for invocation.

Compare <var> and <int2> values.

Receive UDS response.

Send UDS request to query value of <int1>

<span id="page-48-0"></span>**7 Test configuration and test steps for Logging and**

The Jenkins Server, running the job with the LT Tester, is connected via Ethernet to [ECU1] hosting the System Test Application [APP1] and [ECU2] hosting the System Test Application [APP2]. The LT Tester opens TCP connections on port 3490 and receives log messages from the LT module.

**Figure 7.1: Illustration of test setup for Logging and Tracing.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Tracing**

<span id="page-48-1"></span>**7.1 Test System**

49 of 81

<span id="page-48-2"></span>**7.1.1 Test configurations**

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

<span id="page-49-1"></span>**7.2.1 [STS\_LT\_00001] Receiving of log messages from LT module by external**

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

**State** Draft

**Tester and remote control of application's default log level.**

**ID** STS\_LT\_00001 **AUTOSAR Releases** R18-10

RS traceability will be added in next release

- LT module in ECU1 is configured properly:

**Pre-conditions** [LT Tester] is connected to [ECU1] via TCP socket on Port 3490.

**Post-conditions** TCP connection between [LT Tester] and [ECU1] is closed.

Receive log messages.

- ECU ID for ECU1 is set to ECU1 - [APP1] has LT Application ID APPID1. - Context ID for [APP1] is set to CTX1

default log level works.

Logging and Tracing

STC\_LT\_00001

<span id="page-49-0"></span>**7.2 Test cases**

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

50 of 81

Debug.

Info.

Warn.

Error.

Fatal.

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

<span id="page-50-0"></span>**7.2.2 [STS\_LT\_00002] Receiving of log messages from LT modules of several**

**Test Objective** Verification that all log messages from multiple ECUs are received and that they carry the correct

**Summary** The LT Tester has to connect to the LT modules on the different ECUs. These have to receive and

forward the log messages from the different applications in the Application Layers. First, log messages from [ECU1] on all log levels with correct attributes are expected. Then a connection to

[ECU2] is established and additional messages with correct attributes are expected.

Logging and Tracing **State** Draft

- LT modules in both ECUs are configured properly.

Send request to query change of [APP1] default log level to

attributes like Application ID and ECU ID. **ID** STS\_LT\_00002 **AUTOSAR Releases** R18-10

> - ECU ID for [ECU1] is set to ECU1 - [APP1] has LT Application ID APPID1. - Context ID for [APP1] is set to CTX1 - ECU ID for [ECU2] is set to ECU2 - [APP2] has LT Application ID APPID2. - Context ID for [APP2] is set to CTX2

**Pre-conditions** - LT Tester is connected to [ECU1] via TCP socket on Port 3490. - [APP1] default log level is set to Verbose. - [APP2] default log level is set to Verbose. **Post-conditions** TCP connections between Jenkins server and both ECUs are closed.

**Test Steps Pass Criteria**

Second LT Client connects to [ECU2] on Port 3490

5

— AUTOSAR CONFIDENTIAL —

Receive log messages.

Receive log messages

using TCP.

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

51 of 81

**Configuration Parameters**

Off.

> 4 The additional messages are received for log level Verbose in context with ID CTX2 and contain ECU ID ECU2, and Application ID APPID2.

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

52 of 81

<span id="page-52-0"></span>**8 Test configuration and test steps for Persistency**

The Jenkins Server, running the job with the Persistency Tester is connected via Ethernet to ECU1 hosting the Persistency Test Application (PTA). The Persistency Tester

The communication with the PTA may take place over the Diagnostics functional cluster in form of diagnostic messages. The functionality of the PTA described in the test steps may for example entirely be contained in routines that are implementation of subroutines of instances of the Diagnostic service RoutineControl. This service also provides a means to transport data from the Persistency Tester to the PTA and vice

**Figure 8.1: Illustration of test setup for Persistency.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-52-1"></span>**8.1 Test System**

versa.

53 of 81

<span id="page-52-2"></span>**8.1.1 Test configurations**

**Configuration ID** STC\_PER\_00001

**Description** Standard Jenkins server for Persistency test **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5

**Jenkins** Jenkins Server, 192.168.100.10

is supposed to check the pass criteria.

Originally written integer value is

And values of <intData> and <retInt

returned.

Data> are equal.

<span id="page-53-0"></span>**8.2 Test cases**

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

54 of 81

**Configuration Parameters**

<span id="page-53-1"></span>**8.2.1 [STS\_PER\_00001] Storing an integer in a key-value database.**

**ID** STS\_PER\_00001 **AUTOSAR Releases** R18-10

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Retrieve integer from key-value database using the associated key and store it in variable <retIntData>.

<span id="page-53-2"></span>**8.2.2 [STS\_PER\_00002] Storing a float in a key-value database.**

**ID** STS\_PER\_00002 **AUTOSAR Releases** R18-10

- Software components on ECU1 are initialized.

**Test Objective** Verification that float data can be stored in a key-value database and that it can be retrieved again,

Persistency **State** Draft

- File system contains an empty file for the key-value database.

**Summary** Float data is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

> - File for key-value database opened successfully and the file should be empty 5

> > — AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Post-conditions** TCP connection between Persistency Tester and ECU1 is closed.

using the associated key.

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

using the associated key.

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

RS\_PER\_00003, RS\_PER\_00010

RS\_PER\_00010, RS\_PER\_00003

**Test Objective** Verification, that integer data can be stored in a key-value database and that it can be retrieved again,

Persistency **State** Draft

- File system contains an empty file for the key-value database.

**Summary** Integer data is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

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

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

key and store it in variable <retFloatData>.

key-value database.

using the associated key.

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

RS\_PER\_00003, RS\_PER\_00010

**Test Steps Pass Criteria**

Store float <floatData> with associated key <floatKey> in

Retrieve float from key-value database using the associated

<span id="page-54-0"></span>**8.2.3 [STS\_PER\_00003] Storing a string in a key-value database.**

**ID** STS\_PER\_00003 **AUTOSAR Releases** R18-10

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Retrieve string from key-value database using the associated key and store it in variable <retStringData>.

Store string <stringData> with associated key <stringKey> in

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

**Test Objective** Verification that string data can be stored in a key-value database and that it can be retrieved again,

Persistency **State** Draft

- File system contains an empty file for the key-value database.

**Summary** A string is stored in a key-value database. It is then retrieved again from the database using the associated key and the retrieved value is compared to the original one.

- File for key-value database opened successfully and the file should be empty

— AUTOSAR CONFIDENTIAL —

**Main Test Execution**

**Step 1** [PTA]

**Step 2** [PTA]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PTA]

**Step 2** [PTA]

55 of 81

**Configuration Parameters**

File opened successfully.

StringData> are equal.

retrieved.

Originally written string value is

And Values of <stringData> and <ret

<span id="page-55-0"></span>**8.2.4 [STS\_PER\_00004] Storing a string in a file.**

RS\_PER\_00010, RS\_PER\_00004

value is compared to the original one.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

Close file.

Open file.

**ing it after reboot.**

<retStringData>.

again using the associated key.

RS\_PER\_00001, RS\_PER\_00002

STC\_PER\_00001

**ID** STS\_PER\_00005 **AUTOSAR Releases** R18-10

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

56 of 81

**Configuration Parameters**

**Test Objective** Verification that a string can be stored in a file and retrieved again, using a file stream.

Persistency **State** Draft

**Summary** A string is stored in a file, using a file stream. It is then retrieved again from the file and the retrieved

- File stream successfully opened file and the file should be empty

**ID** STS\_PER\_00004 **AUTOSAR Releases** R18-10

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

Write string <stringData> to file via file stream.

**Test Steps Pass Criteria**

Retrieve string from file via file stream and store it in variable

<span id="page-55-1"></span>**8.2.5 [STS\_PER\_00005] Storing an integer in a key-value database and retriev-**

**Test Objective** Verification, that integer data can be stored in a key-value database and, after a reboot, retrieved

Persistency **State** Draft

File system contains an empty file for the key-value database.

**Summary** Integer data is stored in a key-value database. A reboot is performed and the integer data is retrieved again from the database. The retrieved value is then compared to the original one. 5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Database file is opened.

returned.

Data> are equal.

Originally written integer value is

And Values of <intData> and <retInt

4

- File for key-value database opened successfully and the file should be empty

<span id="page-56-0"></span>**8.2.6 [STS\_PER\_00006] Storing a string in a file and retrieving it after reboot.**

**Test Objective** Verification, that string data can be stored in a file and, after a reboot, retrieved again using a file

**Summary** String data is stored in a file using a file stream provided by the Persistency Functional Cluster. A

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- File stream successfully opened file and the file should be empty

reboot is performed and the string data is retrieved again from the file. The retrieved value is then

Persistency **State** Draft

**Pre-conditions** - Persistency tester is connected to ECU1.

key-value database.

Request reboot.

Open database.

stream.

STC\_PER\_00001

**Pre-conditions** - Persistency tester is connected to ECU1.

Close file.

compared to the original one.

**Main Test Execution**

**Step 1** [PTA]

**Step 4** [PTA]

**Step 5** [PTA]

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [PTA]

**Step 2** [PTA]

57 of 81

**Configuration Parameters**

**Step 2** [Persistency Tester]

**Step 3** [Persistency Tester]

- Software components on ECU1 are initialized.

**Test Steps Pass Criteria**

Store integer <intData> with associated key <intKey> in

Wait until ECU1 has rebooted and PTA is initialized.

Retrieve integer from key-value database using the associated key and store it in variable <retIntData>.

**ID** STS\_PER\_00006 **AUTOSAR Releases** R18-10

RS\_PER\_00001, RS\_PER\_00002, RS\_PER\_00004

File system contains an empty file for the file stream.

- Software components on ECU1 are initialized.

Write string <stringData> to file via file stream.

**Test Steps Pass Criteria**

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

**Post-conditions** TCP connection between Jenkins server and ECU1 is closed.

File opened successfully.

StringData> are equal.

retrieved.

Originally written string value is

And Values of <stringData> and <ret

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Wait until ECU1 has rebooted and PTA is initialized.

Retrieve string from file via file stream and store it in variable

**Step 3** [Persistency Tester]

**Step 4** [Persistency Tester]

**Step 5** [PTA]

**Step 6** [PTA]

58 of 81

Request reboot.

<retStringData>.

Open file.

<span id="page-58-0"></span>**9 Test configuration and test steps for Security**

Identity and Access Management (IAM) requires each component to implement Policy Enforcement Point (PEP), which shall contact IAM to check access authorization of the

System Test specification targets to check the PEP for Communication Management

The Jenkins Server, running the job with the Security Tester is connected via Ethernet

The communication with the STA may take place over the Diagnostics functional cluster

POSIX libs (libc, ...) ARA::PER / ARA::COM Security Test Application (STA): [APP1], [APP2], [APP3] Security Tester ECU1 Linux with Real-time Patches Jenkins PC Jenk-

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

ins Linux with Real-time Patches Nonvolatile Memory Intel Minnowboard

<span id="page-58-1"></span>**9.1 Test System**

requesting application.

<span id="page-58-2"></span>**9.1.1 Test configurations**

**Configuration ID** STC\_SEC\_00001

in form of diagnostic messages.

**Description** Standard Jenkins server for Security test **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5

to [ECU1] hosting the Security Test Application (STA).

The Security Tester is supposed to check the pass criteria.

**Jenkins** Jenkins Server, 192.168.100.10

(FT-CM).

59 of 81

**Figure 9.1: Illustration of test setup for Security.**

<span id="page-59-1"></span>**9.2.1 [STS\_SEC\_00001] Rejecting local service usage by an unauthorized ap-**

RS\_IAM\_00001, RS\_IAM\_00002, RS\_IAM\_00005, RS\_IAM\_00006, RS\_IAM\_00007,

- [APP3] can successfully use [SERVICE3] but fails to use [SERVICE1] and [SERVICE2] 5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Test Objective** Verification that unauthorized applications are not allowed to use services offered by another

Security **State** Draft

- [APP1] offers and registers [SERVICE1], [SERVICE2], and [SERVICE3] - [APP2] is authorized to use [SERVICE2] but not [SERVICE1] and [SERVICE3] - [APP3] is authorized to use [SERVICE3] but not [SERVICE1] and [SERVICE2]

**Summary** - [APP2] can successfully use [SERVICE2] but fails to use [SERVICE1] and [SERVICE3]

**ID** STS\_SEC\_00001 **AUTOSAR Releases** R18-10

RS\_IAM\_00010, RS\_IAM\_00012

<span id="page-59-0"></span>**9.2 Test cases**

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

60 of 81

**plication**

application.

STC\_SEC\_00001

> Service discovery callback with a handle for [SERVICE2] is received by

> Service discovery callback with a handle for [SERVICE3] is received by

Service is not available.

Service is not available.

Service is not available.

Service is not available.

[APP2].

[APP3].

4

<span id="page-60-0"></span>**9.2.2 [STS\_SEC\_00002] Rejecting events sent by an unauthorized application**

- [APP1] offers and registers [SERVICE1] and is authorized to send [EVENT11] and [EVENT12] - [APP2] offers and registers [SERVICE2] and is authorized to send [EVENT21] but not [EVENT22]

Security **State** Draft

- [APP3] is authorized to subscribe for [EVENT11] and [EVENT21]

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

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

61 of 81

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

STC\_SEC\_00001

**Test Objective** Verification that unauthorized applications are not allowed to send events. **ID** STS\_SEC\_00002 **AUTOSAR Releases** R18-10

RS\_IAM\_00002, RS\_IAM\_00007, RS\_IAM\_00012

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

<span id="page-61-0"></span>**9.2.3 [STS\_SEC\_00003] Rejecting events if no application is authorized to re-**

- [APP1] offers and registers [SERVICE1] and is authorized to send [EVENT11] and [EVENT12] - [APP2] offers and registers [SERVICE2] and is authorized to send [EVENT21] but not [EVENT22]

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Security **State** Draft

- [APP2] can successfully send [EVENT21] but fails to send [EVENT22]

- [APP3] fails to subscribe for [EVENT12], [EVENT21] and [EVENT22]

5

— AUTOSAR CONFIDENTIAL —

- [APP3] can successfully receive [EVENT11] from [APP1]

**Test Objective** Verification that unauthorized applications are not allowed to receive events. **ID** STS\_SEC\_00003 **AUTOSAR Releases** R18-10

RS\_IAM\_00002, RS\_IAM\_00007, RS\_IAM\_00012

- [APP3] is authorized to receive [EVENT11] **Summary** - [APP1] can successfully send [EVENT11] and [EVENT12]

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

STC\_SEC\_00001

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

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Configuration Parameters**

62 of 81

Subscription is successful.

[EVENT11]

[EVENT12]

[EVENT21]

not notified.

[APP3] receives notification for

[EVENT12] is dropped and [APP3] does not receive notification for

[EVENT21] is dropped and [APP3] does not receive notification for

Event is dropped silently. [APP2] is

4

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Pre-conditions** - Security Tester is connected to [ECU1]

**Main Test Execution**

**Step 1** [APP1]

**Step 2** [APP2]

**Step 3** [APP3]

**Step 4** [APP1]

**Step 5** [APP1]

**Step 6** [APP2]

**Step 7** [APP2]

63 of 81

- Software components on [ECU1] are initialized. - [ECU1] is in Machine State Parking or Driving. **Post-conditions** TCP connections between Security Tester and [ECU1] is closed.

Offers service [SERVICE2] with [EVENT21]

Subscribes for [EVENT11]

Sends [EVENT11]

Sends [EVENT12]

Sends [EVENT21]

Sends [EVENT22]

**Test Steps Pass Criteria**

Offers service [SERVICE1] with [EVENT11] and [EVENT12]

<span id="page-63-0"></span>**10 Test configuration and test steps for Update and**

Update and Configuration Management (UCM) is responsible for Update / Installation / Uninstallation of an Adaptive Application, an Adaptive Platform itself and its underlying Operating System.There could be two use cases , Diagnostic Use case and Over The Air (OTA)Use case. System Test Specification targets to check the functionalities

The Jenkins Server, running the job with the UCM Tester connected via Ethernet to

**Figure 10.1: Illustration of test setup for Update and Configuration Management.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Configuration Management**

provided by UCM irrespective of the use cases mentioned earlier.

**Description** Standard Jenkins server for Update and Configuration Management test

<span id="page-63-1"></span>**10.1 Test System**

<span id="page-63-2"></span>**10.1.1 Test configurations**

64 of 81

**Configuration ID** STC\_UCM\_00001

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

[ECU1] hosting the UCM Test Application (UTA).

The UCM Tester is supposed to check the pass criteria.

**Jenkins** Jenkins Server, 192.168.100.10

> Payload of response contains SW version and name from UCM.

Requested package is downloaded

successfully.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

<span id="page-64-1"></span>**10.2.1 [STS\_UCM\_00001] Check, if an update of a SW package is available.**

the SW package, if an update is available. **ID** STS\_UCM\_00001 **AUTOSAR Releases** R18-10

RS\_UCM\_00010 ,RS\_UCM\_00002

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send a request to [UTA] to read current SW version and

Start the mechanism to query read current SW version /

Send a request to [UTA] to read available SW version and

Start mechanism to read all available SW Version/Name list

Send a request to download package <xyz> from available SW version/name list received from backend system.

Start mechanism to download SW package as per specified

5

— AUTOSAR CONFIDENTIAL —

Receive response from [UTA] and store it in

Receive response from [UTA] and store it in

Update and Configuration Management

package. **Pre-conditions** - UCM Tester is connected to [ECU1].

name from UCM

name from UCM

<UCM\_SWVersion>

name from Backend system

<backend\_SWVersion\_List>

in the request.

STC\_UCM\_00001

- [UTA] is configured.

**Test Objective** Verification to check that, an Update of a SW Package is available on backend system and download

**Summary** - UTA queries UCM to check Current SW version/name, UTA then queries to the backend system to

**State** Draft

check if any updated are available. If any updates are available, present the list of available SW packages to user. User then selects the required package and request UTA to download the requested

<span id="page-64-0"></span>**10.2 Test cases**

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

65 of 81

**Step 5** [UTA]:

**Step 2** [UTA]:

**Configuration Parameters**

> Downloaded SW package list is populated successfully

If result == success

an update.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Send an ACK message after successful initialization for performing

ACK from UCM after successful update of SW package

4

**State** Draft

After successful update, UTA reads SW version/name to verify that SW package is updated

Send a request to read list of downloaded SW Packages

Start mechanism to provide list of downloaded SW packages

<span id="page-65-0"></span>**10.2.2 [STS\_UCM\_00002] Update a SW package, on user request.**

RS\_UCM\_00011,RS\_UCM\_00003,RS\_UCM\_00023,RS\_UCM\_00017

**Summary** - UTA has an Update available for a SW package. User selects to update the available SW package.

succesfully.If update was not successful then present Failure to user.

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

**Test Objective** Verification that, a SW package is updated successfully on user request **ID** STS\_UCM\_00002 **AUTOSAR Releases** R18-10

**Step 9** [UCMTester]:

Update and Configuration Management

STC\_UCM\_00001

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking.

**Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

**Step 10** [UTA]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 5** [UCMTester]:

**Step 7** [UCMTester]:

**Step 2** [UTA]:

**Step 4** [UTA]:

**Step 6** [UTA]:

66 of 81

transfer.

**Configuration Parameters**

> Current SW version/name should be equal to the SW version/name requested to be Updated

Persistent data is updated in kvs database by UCM as expected.

Persistent data is not updated in KVS

database by UCM

4

Start mechanism to provide progress status of an update of

Receive response of succssful update of the package.

Read value of Persistent data associated with the SW

Send request (user approval)to update a SW package as

per Package manifest (SW version and name)

Send request to read progress status of an Update.

Receive response of unsuccessful update of the SW

Read value of Persistent data associated with the SW

**Test Objective** Verification that, a SW package is installed successfully on user request. **ID** STS\_UCM\_00003 **AUTOSAR Releases** R18-10

<span id="page-66-0"></span>**10.2.3 [STS\_UCM\_00003] Installing a SW package on user approval.**

RS\_UCM\_00011,RS\_UCM\_00001,RS\_UCM\_00013,RS\_UCM\_00017

**Summary** UTA has the SW package available which is to be installed. UCMTester sends user approval for

5

— AUTOSAR CONFIDENTIAL —

**State** Draft

installation of a SW package to UTA. UTA then queries UCM to perform SW package installation.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to provide progress status of an update of

Start mechanism to update a SW package

**Step 8** [UTA]:

**Step 10** [UTA]:

**Step 12** [UTA]:

**Step 9** [UCMTester]:

**Step 11** [UCMTester]:

**Step 13** [UCMTester]:

**Step 14** [UCMTester]:

**Step 15** [UCMTester]:

**Step 16** [UCMTester]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

67 of 81

**Configuration Parameters**

SW package.

package.

the SW package

package.

package.

Update and Configuration Management

STC\_UCM\_00001

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

- Software components on [ECU1] are initialized.

Result == success

ACK from UCM after successful installation of SW package

SW version/name received as response should be equal to the requested SW version to be installed.

Persistent data read is as expected .

4

**Test Steps Pass Criteria**

Send request to check availability of resources for data

Start mechanism to check availability of resources and return Result based on availability of resource.

Package manifest (SW Version/name).

Send request (user approval) to install a SW package as per

Start mechanism to install a SW package and write/Store Persistent data associated with the SW package.

Response of successful installation of package

Send request to read current SW version/name

package from KVS database

Update and Configuration Management

STC\_UCM\_00001

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

Package manifest.

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Read Persistent data associated with the installed SW

**Test Objective** Verification that, a SW package is uninstalled successfully on user request. **ID** STS\_UCM\_00004 **AUTOSAR Releases** R18-10

RS\_UCM\_00004 ,RS\_UCM\_00005,RS\_UCM\_00018

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request (Trigger from user) to uninstall a SW package and Persistent data associated with the SW package as per

<span id="page-67-0"></span>**10.2.4 [STS\_UCM\_00004] Uninstalling a SW package, on user request.**

**State** Draft

uninstallation of a SW package to UTA. UTA then queries UCM to perform SW package uninstallation.

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Summary** UTA has the information about the SW package to be uninstalled. UCMTester sends user approval for

5

— AUTOSAR CONFIDENTIAL —

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 5** [UCMTester]:

**Step 6** [UCMTester]:

**Step 7** [UTA]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

68 of 81

**Step 1** [UCMTester]:

**Configuration Parameters**

**Step 2** [UTA]:

**Step 4** [UTA]:

transfer

> ACK from UCM after successful uninstallation of SW package

NACK from UCM after unsuccessful installation of SW package

Persistent data should be deleted /

not available

4

<span id="page-68-0"></span>**10.2.5 [STS\_UCM\_00005] Rollback to previous version, after corrupted SW**

**State** Draft

about the corruption. UTA then queries UCM to roll back to the previous working SW version.

**Test Objective** Verification that, a SW package is rolled back to its previous version after corrupted SW package

**Summary** - UCMTester queries UTA to update a SW package .Update of SW package fails.UCM informs UTA

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to uninstall a SW package.

Start mechanism to uninstall a SW package

installation on an adaptive Platform

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

**ID** STS\_UCM\_00005 **AUTOSAR Releases** R18-10

RS\_UCM\_00008,RS\_UCM\_00001,RS\_UCM\_00023

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to install a SW package as per Package

Send request to get SW package installation status.

Start mechanism to install a SW package.

Response of unsuccessful installation of package

Read Persistent data associated with the uninstalled SW

as per package manifest

Response of successful uninstallation of package

Send request (Trigger from user) to uninstall a SW package

**Step 2** [UTA]:

**Step 5** [UTA]:

**Step 7** [UTA]:

**Affected Functional Cluster**

**Trace to RS Criteria**

**Reference to Test Environment**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 2** [UTA]:

69 of 81

**Configuration Parameters**

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 6** [UCMTester]:

package

**package installation.**

Update and Configuration Management

STC\_UCM\_00001

- [UTA] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

manifest.

Installation status is received as

ACK from UCM after successful

Failed

rollback.

ACK from UCM

,User updated etc.

NACK from UCM

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Response from [UTA] regarding update history is received. Update history may contain information like-Update version ,Time stamp, Previous version ,AUTO updated

4

<span id="page-69-0"></span>**10.2.6 [STS\_UCM\_00006] Read update history on an adaptive platform, on de-**

**Test Objective** Verification that, an update history of an adaptive platform is available and can be read, on demand.

**Summary** - UTA queries UCM to read Update history, UCM checks if update history is available or not. If

**State** Draft

available, it returns update information like last update time stamp, update on user approval/auto

Start mechanism to get Installation status of a requested

Start mechanism to rollback to latest available SW package

**ID** STS\_UCM\_00006 **AUTOSAR Releases** R18-10

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Start mechanism to read Update history of the platform.

Receive response from UTA with update history data.

Send request to read update history of an adaptive platform.

Send request to read update history of an adaptive platform.

5

— AUTOSAR CONFIDENTIAL —

Start mechanism to read Update history of the platform.

Receive response of installation status.

Send request to perform Rollback.

**Step 4** [UTA]:

**Step 5** [UCMTester]:

**Step 6** [UCMTester]:

**Step 7** [UTA]:

**mand.**

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 4** [UCMTester]:

**Step 5** [UTA]:

70 of 81

**Step 2** [UTA]:

SW package.

Update and Configuration Management

STC\_UCM\_00001

RS\_UCM\_00032

approved. **Pre-conditions** - UCM Tester is connected to [ECU1].

- [UTA] is configured.

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

> Response from [UTA] regarding update history is not available.

SWPackageList = SW Package 1

,SW Package 2

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

4

<span id="page-70-0"></span>**10.2.7 [STS\_UCM\_00007]Data Transfer from Multiple clients,Simultaneously.**

**Test Objective** Verification to check that mutiple clients can perform data transfer of SW Packages ,simultaneously.

- UTA1 also starts data trasfer of SW Package 2, simultaneously. - UCM allows UTA /UTA1 to perform data Trasnfer, simultaneously.

- Software components on [ECU1] are initialized.

Send request to UTA to transfer SW Package 1

**Test Steps Pass Criteria**

Start mechanism to prepare for accepting SW Package 1

Send request to UTA1 for data transfer of SW Package 2

Start mechanism to prepare for accepting SW Package 2

Send a request to get information about transferred SW

Receive response of list of SW Packages transferred to UCM

— AUTOSAR CONFIDENTIAL —

**State** Draft

Receive response from UTA with no history data.

**ID** STS\_UCM\_00007 **AUTOSAR Releases** R18-10

**Step 6** [UCMTester]:

Update and Configuration Management

STC\_UCM\_00001

RS\_UCM\_00019

- [UTA] is configured. - [UTA1] is configured.

**Summary** - UTA starts data transfer of SW package 1.

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [Diagnostic module] is configured.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

**Affected Functional Cluster**

**Reference to Test Environment**

**Trace to RS Criteria**

**Configuration Parameters**

**Main Test Execution**

**Step 1** [UCMTester]:

**Step 3** [UCMTester]:

**Step 5** [UCMTester]:

**Step 6** [UTA/UTA1]:

71 of 81

Package list

**Step 2** [UTA]:

**Step 4** [UTA1]:

<span id="page-71-0"></span>**10.2.8 [STS\_UCM\_00008]Install/Update/Removal of SW Package from multiple**

**State** Draft

- UCM rejects Install/Update/Removal request from UTA1. UTA1 has to wait untill UTA finishes

**Test Objective** Verification to check that mutiple clients can perform Install/Update/Removal of SW packages,

**ID** STS\_UCM\_00008 **AUTOSAR Releases** R18-10

RS\_UCM\_00024 , RS\_UCM\_00026,RS\_UCM\_00002

Install/Update/Remove SW Package 2 ,simultaneously.

**Test Steps Pass Criteria**

**Summary** - UTA queries UCM to Install/Update/Remove SW Package 1, UTA1 also queries UCM to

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

72 of 81

UTA1

**Step 5** [UTA]:

**Step 7** [UTA1]:

<var1>.

UTA.

**Step 2** [UTA]:

sequentially.

Update and Configuration Management

STC\_UCM\_00001

- [UTA] is configured. - [UTA1] is configured.

**Pre-conditions** - UCM Tester is connected to [ECU1].

- [Diagnostic module] is configured.

Install/Update/Removal of SW package 1.

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

Send request to read current SW version.

Start mechanism to provide current SW version.

Receive response of current SW version and store it in

Send a request to Install/Update/Remove SW Package 1 to

Start mechanism to Install/Update/Remove SW Package 1.

Send a request to read current SW version to UTA1

Receive response as a SW version and store it in <var2>

Send a request to Install/Update/Remove SW Package 2 to

Start mechanism to Install/Update/Remove SW package

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Start mechanism to provide current SW version

- Software components on [ECU1] are initialized.

UCMState = Busy/READY

Status = Reject

4

Receive response as status of Install/Update/Removal

Send a request to UTA1 to get current status of UCM

Receive response as UCM state .If State = Busy ,wait untill

Send request to UTA1 to Install/Update/Removal SW

Start mechanism to prepare for Install/Update/Removal of

Receive response as successful Install/Update/Removal of

Start mechanism to send SW version of newly installed SW

Receive response as SW version of newly installed SW

**Test Objective** Verification to check that Install/Update operation from the client can be Cancelled.

**ID** STS\_UCM\_00009 **AUTOSAR Releases** R18-10

RS\_UCM\_00020,RS\_UCM\_00002,RS\_UCM\_00003

<span id="page-72-0"></span>**10.2.9 [STS\_UCM\_00009]Cancel Install/Update operation of SW Package .**

**State** Draft

- UTA later realises that there are some discrepancies, it issues Cancel request to cancel ongoing

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

5

— AUTOSAR CONFIDENTIAL —

Start mechanism to provide UCM state

state changes to READY

Package 2

SW Package 2

SW Package 2

Package

Package

Update and Configuration Management

STC\_UCM\_00001

- [UTA] is configured.

- [Diagnostic module] is configured. **Summary** - UTA queries UCM to install/Update a SW Package 2.

Install/Update of SW Package.

Send a request to read SW version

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

73 of 81

**Step 16** [UTA1]:

**Step 13** [UTA1]:

> <var1> and <var2> are equal (New SW Package 2 Install/update is cancelled succesfully)

4

- Software components on [ECU1] are initialized.

**Test Steps Pass Criteria**

Send request to read current version of the installed SW

Start mechanism to provide current version of SW Package.

Receive response of current SW version and store it in

Send a request to Install/Update SW Package 2

Start mechanism to Install/Update SW Package 2

Send a request to cancel ongoing Install/Update of SW

Prepare to cancel ongoing operation and send an ACK for

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

- [ECU1] is in Machine State Parking. **Post-conditions** - TCP connection between UCM Tester and [ECU1] is closed.

**Pre-conditions** - UCM Tester is connected to [ECU1].

Package.

<var1>.

Package 2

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

74 of 81

**Step 2** [UTA]:

<span id="page-74-0"></span>**11 Test configuration and test steps for E2E**

**Figure 11.1: Illustration of test setup for STC-E2E-00001.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

**Description** Nominal AP Apps for E2E Protection + Corrupting APP Intervention

**Protection**

**Configuration ID** STC\_E2E\_00001

**Configuration ID** STC\_E2E\_00002

75 of 81

**ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-74-2"></span>**11.1.1 Test configurations E2E Protection**

**Description** Nominal AP Apps for E2E Protection **ECU 1** Intel MinnowBoard Turbot, 192.168.100.5 **ECU 2** Renesas R-Car H3 ULCB, 192.168.100.2

**Jenkins** Jenkins Server, 192.168.100.10

<span id="page-74-1"></span>**11.1 Test System**

**Figure 11.2: Illustration of test setup for STC-E2E-00002.**

The Jenkins Server, running the job with the E2E protection test ([E2E Tester]) is con-

The communication between [E2E Tester] and the applications on ECU may take place

**Test Objective** To verify that the E2E protection is done properly between applications in adaptive platforms

- The existing communication services comprise the following (service & data names are arbitrary):

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Safety **State** Draft

- [SERVICE1]: Offered by [APP1], requested by [APP2].

- <Data1> is E2E protected, sent by [APP1], received by [APP2]. 5

— AUTOSAR CONFIDENTIAL —

over the Diagnostics functional cluster in form of diagnostic messages.

<span id="page-75-1"></span>**11.2.1 [STS\_E2E\_00001] E2E Protection from AP to AP**

**ID** STS\_E2E\_00001 **AUTOSAR Releases** R18-10

- Event based communication.

nected via Ethernet to [ECU1] and [ECU2].

**Trace to RS Criteria** RS\_E2E\_08541, RS\_E2E\_08543

STC\_E2E\_00001

<span id="page-75-0"></span>**11.2 Test cases**

**Affected Functional**

**Reference to Test Environment**

**Configuration Parameters**

**Cluster**

76 of 81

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

— AUTOSAR CONFIDENTIAL —

Calls GetCheckStatus() for <Data1>

Executes Update for <Data1>

repeat steps (4->6) for 10 times

**Main Test Execution**

**Step 1** [SM]

**Step 2** [APP1]

**Step 3** [APP2]

**Step 4** [APP1]

**Step 5** [APP2]

**Step 6** [APP2]

77 of 81

**Figure 11.3: Sequence diagram of STC-E2E-00001.**

<span id="page-77-0"></span>**11.2.2 [STS\_E2E\_00002] Corrupting APP Affecting Communication**

**ID** STS\_E2E\_00002 **AUTOSAR Releases** R18-10

STC\_E2E\_00002

**Affected Functional**

**Reference to Test Environment**

**Trace to RS Criteria** RS\_E2E\_08534

**Cluster**

78 of 81

**Test Objective** To verify that the Corrupting APP to simulate a corrupted communication is detected by E2E

5

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

Safety **State** Draft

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

**Step 1** [SM]

**Step 2** [APP1]

**Step 3** [APP2]

**Step 4** [APP1]

**Step 5** [APP2]

**Step 6** [CorruptingApp]

**Step 7** [CorruptingApp]

79 of 81

**Figure 11.4: Sequence diagram of STC-E2E-00002.**

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

80 of 81

<span id="page-80-0"></span>**12 References**

81 of 81

— AUTOSAR CONFIDENTIAL —

Document ID 890: AUTOSAR\_TR\_AdaptivePlatformSystemTests

[1] Glossary AUTOSAR\_TR\_Glossary