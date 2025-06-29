**Document Title** E2E Protocol Specification

**Document Change History**

profiles.

to them

profile

• clarification on choosing suitable maximum data lengths for E2E

• Migrated all functional specifications from Classic Platform's SWS E2ELibrary into Foundation's E2E

• Moved all figures and tables out of specifications and added references

• Fixed duplicate/missing figures in

• Added protocol examples for each

11 (Read DataIDNibble).

• No content changes

• No content changes

• Initial Release

— AUTOSAR CONFIDENTIAL —

profiles 2 (Calculate DeltaCounter), 5 (Read CRC), 6 (Read Counter) and

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Protocol Specification

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 849

**Document Status** Final

**Part of Standard Release** 1.5.1

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 140

writing from the publisher.

**Table of Contents**

3 of 140

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-8-1) 9

[4 Constraints and assumptions](#page-9-0) 10

[3.1 Input documents & related standards and norms](#page-8-2) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Background information concerning functional safety](#page-9-3) . . . . . . . . . . 10 [4.3.1 Functional safety and communication](#page-9-4) . . . . . . . . . . . . . 10 [4.3.2 Sources of faults in E2E communication](#page-10-0) . . . . . . . . . . . . 11 [4.3.2.1 Software faults](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11 [4.3.2.2 Random hardware faults](#page-10-2) . . . . . . . . . . . . . . . . 11 [4.3.2.3 External influences, environmental stress](#page-11-0) . . . . . . 12 [4.3.3 Communication faults](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12 [4.3.3.1 Repetition of information](#page-11-2) . . . . . . . . . . . . . . . . 12 [4.3.3.2 Loss of information](#page-11-3) . . . . . . . . . . . . . . . . . . . 12 [4.3.3.3 Delay of information](#page-11-4) . . . . . . . . . . . . . . . . . . 12 [4.3.3.4 Insertion of information](#page-11-5) . . . . . . . . . . . . . . . . . 12 [4.3.3.5 Masquerading](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . 12 [4.3.3.6 Incorrect addressing](#page-11-7) . . . . . . . . . . . . . . . . . . 12 [4.3.3.7 Incorrect sequence of information](#page-12-0) . . . . . . . . . . . 13 [4.3.3.8 Corruption of information](#page-12-1) . . . . . . . . . . . . . . . 13

[4.3.3.9 Asymmetric information sent from a sender to multi-](#page-12-2)

[4.3.3.10 Information from a sender received by only a subset](#page-12-3)

[5 Requirements Tracing](#page-13-0) 14

[6 Functional specification](#page-18-0) 19

— AUTOSAR CONFIDENTIAL —

[6.1 Overview of communication protection](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [6.2 Overview of E2E Profiles](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.2.1 Error detection](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [6.3 Specification of E2E Profile 1 \(Only for CP\)](#page-20-0) . . . . . . . . . . . . . . . 21 [6.3.1 Data Layout](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [6.3.2 Counter](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [6.3.3 Data ID](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.3.4 CRC calculation](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.3.5 Timeout detection](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25

[4.3.3.11 Blocking access to a communication channel](#page-12-4) . . . . 13

[ple receivers](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . 13

[of the receivers](#page-12-3) . . . . . . . . . . . . . . . . . . . . . 13

[6.3.6 E2E Profile 1 variants](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [6.3.7 E2E\\_P01Protect](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.3.8 Calculate CRC](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.3.9 E2E\\_P01Check](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.3.10 E2E Profile 1 Protocol Examples](#page-30-0) . . . . . . . . . . . . . . . . 31 [6.3.10.1 DataIDMode set to E2E\\_P01\\_DATAID\\_ALT](#page-30-1) . . . . . 31 [6.3.10.2 DataIDMode set to E2E\\_P01DATAID\\_LOW](#page-31-0) . . . . . 32 [6.3.10.3 DataIDMode set to E2E\\_P01DATAID\\_NIBBLE](#page-31-1) . . . . 32

[6.4 Specification of E2E Profile 2 \(only for CP\)](#page-32-0) . . . . . . . . . . . . . . . . 33 [6.4.1 E2E\\_P02Protect](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.4.2 E2E\\_P02Check](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [6.4.3 E2E Profile 2 Protocol Examples](#page-42-0) . . . . . . . . . . . . . . . . 43 [6.5 Specification of E2E Profile 4](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [6.5.1 Data Layout](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [6.5.1.1 User data layout](#page-44-1) . . . . . . . . . . . . . . . . . . . . 45 [6.5.1.2 Header layout](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . 45 [6.5.2 Counter](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [6.5.3 Data ID](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [6.5.4 Length](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [6.5.5 CRC](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [6.5.6 Timeout detection](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47 [6.5.7 E2E Profile 4 variants](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . 47 [6.5.8 E2E\\_P04Protect](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [6.5.9 E2E\\_P04Check](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.5.10 E2E Profile 4 Protocol Examples](#page-55-0) . . . . . . . . . . . . . . . . 56 [6.6 Specification of E2E Profile 5](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [6.6.1 Data Layout](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [6.6.1.1 User data layout](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [6.6.1.2 Header layout](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . 58 [6.6.2 Counter](#page-57-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [6.6.3 Data ID](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [6.6.4 Length](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [6.6.5 CRC](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [6.6.6 Timeout detection](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [6.6.7 E2E\\_P05Protect](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [6.6.8 E2E\\_P05Check](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [6.6.9 E2E Profile 5 Protocol Examples](#page-65-0) . . . . . . . . . . . . . . . . 66 [6.7 Specification of E2E Profile 6](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [6.7.1 Data Layout](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [6.7.1.1 User data layout](#page-67-1) . . . . . . . . . . . . . . . . . . . . 68 [6.7.1.2 Header layout](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . 68 [6.7.2 Counter](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [6.7.3 Data ID](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [6.7.4 Length](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [6.7.5 CRC](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [6.7.6 Timeout detection](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . 70

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[6.7.7 E2E\\_P06Protect](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [6.7.8 E2E\\_P06Check](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [6.7.9 E2E Profile 6 Protocol Examples](#page-77-0) . . . . . . . . . . . . . . . . 78 [6.8 Specification of E2E Profile 7](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . 79 [6.8.1 Data Layout](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.8.1.1 User data layout](#page-79-1) . . . . . . . . . . . . . . . . . . . . 80 [6.8.1.2 Header layout](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . 80 [6.8.2 Counter](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [6.8.3 Data ID](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [6.8.4 Length](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [6.8.5 CRC](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [6.8.6 Timeout detection](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . 82 [6.8.7 E2E Profile 7 variants](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . 83 [6.8.8 E2E\\_P07Protect](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [6.8.9 E2E\\_P07Check](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [6.8.10 E2E Profile 7 Protocol Examples](#page-89-0) . . . . . . . . . . . . . . . . 90 [6.9 Specification of E2E Profile 11](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [6.9.1 Data Layout](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [6.9.1.1 User data layout](#page-91-1) . . . . . . . . . . . . . . . . . . . . 92 [6.9.1.2 Header layout](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . 93 [6.9.2 Counter](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [6.9.3 Data ID](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.9.4 Length](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.9.5 CRC](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.9.6 Timeout detection](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96 [6.9.7 E2E\\_P11Protect](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . 96 [6.9.8 E2E\\_P11Check](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . 100 [6.9.9 E2E Profile 11 Protocol Examples](#page-102-0) . . . . . . . . . . . . . . . 103 [6.9.9.1 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE](#page-103-0) . . . . 104

[6.9.9.2 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE, Off-](#page-104-0)

[6.10 Specification of E2E Profile 22](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . 105 [6.10.1 Data Layout](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [6.10.1.1 User data layout](#page-105-1) . . . . . . . . . . . . . . . . . . . . 106 [6.10.1.2 Header layout](#page-105-2) . . . . . . . . . . . . . . . . . . . . . . 106 [6.10.2 Counter](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [6.10.3 Data ID](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [6.10.4 Length](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.10.5 CRC](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.10.6 Timeout detection](#page-107-2) . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.10.7 E2E\\_P22Protect](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . 109 [6.10.8 E2E\\_P22Check](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . 111 [6.10.9 E2E Profile 22 Protocol Examples](#page-113-0) . . . . . . . . . . . . . . . 114 [6.10.9.1 Offset set to 64](#page-114-0) . . . . . . . . . . . . . . . . . . . . . 115

[6.11 Specification of E2E state machine](#page-115-0) . . . . . . . . . . . . . . . . . . . . 116 [6.11.1 Overview of the state machine](#page-115-1) . . . . . . . . . . . . . . . . . 116

— AUTOSAR CONFIDENTIAL —

5 of 140

[set set to 64](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . 105

[6.11.2 State machine specification](#page-116-0) . . . . . . . . . . . . . . . . . . . 117 [6.12 Basic Concepts of CRC Codes](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . 121 [6.12.1 Mathematical Description](#page-120-1) . . . . . . . . . . . . . . . . . . . . 121 [6.12.2 Euclidian Algorithm for Binary Polynomials and Bit-Sequences](#page-123-0) 124 [6.12.3 CRC calculation, Variations and Parameter](#page-124-0) . . . . . . . . . . 125 [6.13 CRC Standard Parameters](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.13.1 8-bit CRC calculation](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . 127 [6.13.1.1 8-bit SAE J1850 CRC Calculation](#page-126-1) . . . . . . . . . . . 127 [6.13.1.2 8-bit 0x2F polynomial CRC Calculation](#page-126-2) . . . . . . . . 127 [6.13.2 16-bit CRC calculation](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . 128 [6.13.2.1 16-bit CCITT-FALSE CRC16](#page-127-1) . . . . . . . . . . . . . . 128 [6.13.3 32-bit CRC calculation](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129 [6.13.3.1 32-bit Ethernet CRC Calculation](#page-128-1) . . . . . . . . . . . 129 [6.13.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation](#page-129-0) . . 130 [6.13.4 64-bit CRC calculation](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . 131 [6.13.4.1 64-bit ECMA polynomial CRC calculation](#page-130-1) . . . . . . 131

[7 E2E API specification](#page-132-0) 133

[8 Configuration Parameters](#page-134-0) 135

[9 Protocol usage and guidelines](#page-136-0) 137

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

6 of 140

[9.1 E2E and SOME/IP](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [9.2 Periodic use of E2E check](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . . . 137 [9.3 Error handling](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [9.4 Maximal lengths of Data, communication buses](#page-137-1) . . . . . . . . . . . . . 138

[7.1 API of middleware to applications](#page-132-1) . . . . . . . . . . . . . . . . . . . . . 133 [7.2 API of E2E](#page-132-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133

Receiver

upper Communication Layers

E2E Communication Protection

**Lower Communication Layers**

**MCU Hardware**

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-6-0"></span>**1 Introduction and functional overview**

communication lines or other communication infrastructure.

munication layers (e.g. RTE, IOC, COM and network stacks).

ECU 1 ECU 2 Sender

> E2E Communication Protection

upper Communication Layers

**Lower Communication Layers**

**MCU Hardware**

munication having requirements up to ASIL D.

tines.

7 of 140

The concept of E2E communication protection assumes that safety-related data exchange shal lbe protected at runtime against the effects of faults on the communication link (see [Figure](#page-6-1) [1.1\)](#page-6-1). Faults detected between a sender and a receiver using E2E communication protection include systematic software faults, such as fauls that are introduced on the lower communication layers of sender or receiver, and random hardware faults introduced by the MCU hardware, communication peripherals, transceivers,

Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), and systematic faults of the lower com-

> **Communication Infrastructure**

<span id="page-6-1"></span>**Figure 1.1: Overview of E2E communication protection between a sender and a receiver**

By using E2E communication protection mechanisms, faults in lower software and hardware layers can be detected and handled at runtime. The E2E Supervision provides mechanisms for E2E communication protection, adequate for safety-related com-

The algorithms of protection mechanisms are implemented in the E2E Supervision. The callers of the E2E Supervision are responsible for the correct usage of the E2E Supervision, in particular for providing correct parameters the E2E Supervision rou-

— AUTOSAR CONFIDENTIAL —

The E2E communication protection allows the following:

header layout and status evaluation on the receiver side.

The following routines for CRC calculation are specified:

• CRC32P4: CRC32 0x1F4ACFB13 polynomial

• CRC8H2F: CRC8 0x2F polynomial

or intra-ECU bus stacks.

• CRC8: SAEJ1850

• CRC64: CRC-64-ECMA

lowing calculation methods are possible:

• CRC16

• CRC32

8 of 140

routines.

1. It protects the safety-related data to be sent by adding control data,

2. It verifies the safety-related data received using this control data, and

3. It provides the check result to the receiver, which then has to handle it sufficiently.

To provide the appropriate solution addressing flexibility and standardization, AUTOSAR specifies a set of flexible E2E profiles that implement an appropriate combination of E2E communication protection mechanisms. Each specified E2E profile has a fixed set of mechanisms, as well as configuration options to configure the protocol

The E2E Supervision can be invoked from communication middleware e.g. from Adaptive Platform's ARA, Classic Platform's RTE. It can be also invoked in a nonstandardized way from other software, e.g. non-volatile memory managers, local IPCs,

Appropriate usage of the E2E Supervision to fulfill the specific safety requirements for communication depends on several aspects. The specified profiles are capable, to a high probability, of detecting a large variety of communication faults. However, the use of a specific E2E profile requires the user to demonstrate that the selected profile provides sufficient error detection capabilities for the considered use case (taking into account various contributing factors, such as hardware failure rates, bit error rates, number of nodes in the network, repetition rate of messages, the usage of a gateway, potential software faults on the communication channel), as well as appropriate reaction on detected faults (e.g. by revoking repeated messages, determining timed-out

communication or reacting on corrupt messages by initiating a safety reaction).

This specification specifies also the functionality, API and the configuration of the CRC

For all routines (CRC8, CRC8H2F, CRC16, CRC32, CRC32P4 and CRC64), the fol-

• Table based calculation: Fast execution, but larger code size (ROM table)

• Runtime calculation: Slower execution, but small code size (no ROM table)

— AUTOSAR CONFIDENTIAL —

• Hardware supported CRC calculation (device specific): Fast execution, less CPU

All routines are re-entrant and can be used by multiple applications at the same time. Hardware supported CRC calculation may be supported by some devices in the future.

The glossary below includes acronyms and abbreviations relevant to the Communica-

ITU-T Recommendation X.25 (1096) (Previously "CCITT Recommendation") SERIES X: DATA NETWORKS AND OPEN SYSTEM COMMUNICATION

Interface between Data Terminal Equipment (DTE) and Data Circuit-terminating Equipment (DCE) for terminals operating in the packet mode and connected to

Section 2.2.7.4 "Frame Check Sequence (FCS) field" and Appendix I "Examples

[http://www.itu.int/rec/dologin\\_pub.asp?lang=e&id=T-REC-X.](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

4. "32-Bit Cyclic Redundancy Codes for Internet Applications" [Koopman 2002]

lon University <https://users.ece.cmu.edu/~koopman/crc/>

5. Collection and evaluation of CRC polynomials by Philip Koopman, Carnegie Mel-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

of data link layer transmitted bit patterns by the DCE and the DTE"

tion Management that are not included in the [\[1,](#page-8-4) AUTOSAR glossary].

<span id="page-8-2"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

<span id="page-8-1"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-8-3"></span>**3.2 Related specification**

2. CCITT-FALSE 16-bit CRC. Refer to:

Public data networks - Interfaces

public data networks by dedicated circuit

[25-199610-I!!PDF-E&type=items](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

3. IEEE 802.3 Ethernet 32-bit CRC

1. SAE-J1850 8-bit CRC

time

<span id="page-8-4"></span>[1] Glossary

<span id="page-9-0"></span>**4 Constraints and assumptions**

E2E communication protection is limited to periodic or semi-periodic data communication paradigm, where the receiver (subscriber) has an expectancy on the regular reception of data and in case of communication loss/timeout or error, it performs an

Data communication is called sender/receiver in Classic Platform, and it is called event communication in Adaptive Platform. Note that the word event is a bit confusing as a

This means, a protection of client-server (methods) as well as non-periodic data communication (e.g. transmission only on occurence of a specific event) are not supported

The E2E supervision is applicable for the realization of safety-related automotive systems implemented by various SW-Cs distributed across different ECUs in a vehicle, interacting via communication links. The Supervision may also be used for intra-ECU communication (e.g. between memory partitions, processes, OSes/VMs in the same

This chapter provides some safety background information considered during the design of the E2E supervision, including the fault model for communication and definition

With respect to the exchange of information in safety-related systems, the mechanisms for the in-time detection of causes for faults, or effects of faults as listed below, can be used to design suitable safety concepts, e.g. to achieve freedom from interference between system elements sharing a common communication infrastructure (see ISO

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-9-3"></span>**4.3 Background information concerning functional safety**

<span id="page-9-1"></span>**4.1 Limitations**

periodic communication is required.

by E2E communication protection.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

micorcontroller, between CPU cores or microcontrollers).

<span id="page-9-4"></span>**4.3.1 Functional safety and communication**

error handling.

of sources of faults.

26262-6:2011, annex D.2.4):

• loss of information;

• delay of information;

10 of 140

• repetition of information;

• insertion of information;

• corruption of information;

communication faults arising from:

2. (random) hardware faults,

<span id="page-10-1"></span>**4.3.2.1 Software faults**

of a systematic nature.

1. (systematic) software faults,

E2E supervision) have to be considered.

<span id="page-10-2"></span>**4.3.2.2 Random hardware faults**

11 of 140

• incorrect sequence of information;

• masquerade or incorrect addressing of information;

• blocking access to a communication channel.

<span id="page-10-0"></span>**4.3.2 Sources of faults in E2E communication**

3. transient faults due to external influences.

These three sources are described in the sections below.

• asymmetric information sent from a sender to multiple receivers;

• information from a sender received by only a subset of the receivers;

E2E communication protection aims to detect and mitigate the causes for or effects of

Software like, communication stack modules and RTE, may contain faults, which are

Systematic faults may occur in any stage of the system's life cycle including specification, design, manufacturing, operation, and maintenance, and they will always appear when the circumstances (e.g. trigger conditions for the root-cause) are the same. The consequences of software faults can be failures of the communication, like interruption of sending of data, overrun of the receiver (e.g. buffer overflow), or underrun of the sender (e.g. buffer empty). To prevent (or to handle) resulting failures the appropriate technical measures to detect and handle such faults (e.g. program flow monitoring or

A random hardware fault is typically the result of electrical overload, degradation, aging or exposure to external influences (e.g. environmental stress) of hardware parts. A random hardware fault cannot be avoided completely, but its probability can be evaluated

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

and appropriate technical measures can be implemented (e.g. diagnostics).

<span id="page-11-0"></span>**4.3.2.3 External influences, environmental stress**

stress (e.g. vibration).

<span id="page-11-1"></span>**4.3.3 Communication faults**

<span id="page-11-2"></span>**4.3.3.1 Repetition of information**

from a stream of transmitted information.

<span id="page-11-3"></span>**4.3.3.2 Loss of information**

<span id="page-11-4"></span>**4.3.3.3 Delay of information**

<span id="page-11-5"></span>**4.3.3.4 Insertion of information**

transmitted information.

<span id="page-11-6"></span>**4.3.3.5 Masquerading**

information by a receiver.

or by an incorrect receiver.

12 of 140

<span id="page-11-7"></span>**4.3.3.6 Incorrect addressing**

This includes influences like EMI, ESD, humidity, corrosion, temperature or mechanical

Relevant faults related to the exchange of information are listed in this section.

A type of communication fault, were information is received more than once.

A type of communication fault, were information or parts of information are removed

A type of communication fault, were information is received later than expected.

A type of communication fault, were additional information is inserted into a stream of

A type of communication fault, were non-authentic information is accepted as authentic

A type of communication fault, were information is accepted from an incorrect sender

— AUTOSAR CONFIDENTIAL —

<span id="page-12-0"></span>**4.3.3.7 Incorrect sequence of information**

A type of communication fault, which changes information.

<span id="page-12-4"></span>**4.3.3.11 Blocking access to a communication channel**

stream of transmitted information.

<span id="page-12-1"></span>**4.3.3.8 Corruption of information**

same sender.

13 of 140

A type of communication fault, which modifies the sequence of the information in a

<span id="page-12-2"></span>**4.3.3.9 Asymmetric information sent from a sender to multiple receivers**

A type of communication fault, were receivers do receive different information from the

<span id="page-12-3"></span>**4.3.3.10 Information from a sender received by only a subset of the receivers**

A type of communication fault, were some receivers do not receive the information.

A type of communication fault, were the access to a communication channel is blocked.

— AUTOSAR CONFIDENTIAL —

[\[PRS\\_E2E\\_00012\]](#page-19-1) [\[PRS\\_E2E\\_00075\]](#page-21-2) [\[PRS\\_E2E\\_00076\]](#page-21-3) [\[PRS\\_E2E\\_00085\]](#page-22-1) [\[PRS\\_E2E\\_00117\]](#page-33-0) [\[PRS\\_E2E\\_00118\]](#page-33-1) [\[PRS\\_E2E\\_00119\]](#page-33-2) [\[PRS\\_E2E\\_00120\]](#page-33-3) [\[PRS\\_E2E\\_00121\]](#page-34-1) [\[PRS\\_E2E\\_00122\]](#page-34-2) [\[PRS\\_E2E\\_00123\]](#page-34-3) [\[PRS\\_E2E\\_00124\]](#page-34-4) [\[PRS\\_E2E\\_00125\]](#page-34-5) [\[PRS\\_E2E\\_00126\]](#page-34-6) [\[PRS\\_E2E\\_00127\]](#page-35-0) [\[PRS\\_E2E\\_00128\]](#page-35-1) [\[PRS\\_E2E\\_00129\]](#page-35-2) [\[PRS\\_E2E\\_00130\]](#page-35-3) [\[PRS\\_E2E\\_00132\]](#page-36-1) [\[PRS\\_E2E\\_00133\]](#page-36-2) [\[PRS\\_E2E\\_00134\]](#page-36-3) [\[PRS\\_E2E\\_00135\]](#page-39-0) [\[PRS\\_E2E\\_00136\]](#page-39-1) [\[PRS\\_E2E\\_00137\]](#page-39-2) [\[PRS\\_E2E\\_00138\]](#page-39-3) [\[PRS\\_E2E\\_00139\]](#page-39-4) [\[PRS\\_E2E\\_00140\]](#page-39-5) [\[PRS\\_E2E\\_00141\]](#page-39-6) [\[PRS\\_E2E\\_00142\]](#page-39-7) [\[PRS\\_E2E\\_00143\]](#page-39-8) [\[PRS\\_E2E\\_00145\]](#page-39-9) [\[PRS\\_E2E\\_00146\]](#page-40-0) [\[PRS\\_E2E\\_00147\]](#page-40-1) [\[PRS\\_E2E\\_00148\]](#page-41-0) [\[PRS\\_E2E\\_00149\]](#page-41-1) [\[PRS\\_E2E\\_00150\]](#page-41-2) [\[PRS\\_E2E\\_00151\]](#page-41-3) [\[PRS\\_E2E\\_00163\]](#page-22-2) [\[PRS\\_E2E\\_00169\]](#page-23-1) [\[PRS\\_E2E\\_00190\]](#page-23-2) [\[PRS\\_E2E\\_00195\]](#page-25-2) [\[PRS\\_E2E\\_00196\]](#page-28-1) [\[PRS\\_E2E\\_00217\]](#page-19-2) [\[PRS\\_E2E\\_00221\]](#page-18-3) [\[PRS\\_E2E\\_00227\]](#page-25-3) [\[PRS\\_E2E\\_00228\]](#page-25-4) [\[PRS\\_E2E\\_00298\]](#page-40-2) [\[PRS\\_E2E\\_00299\]](#page-40-3)

<span id="page-13-0"></span>**5 Requirements Tracing**

14 of 140

<span id="page-13-1"></span>**[RS\_E2E\_08528]** E2E protocol shall provide

**Requirement Description Satisfied by**

different E2E profiles

— AUTOSAR CONFIDENTIAL —

[\[PRS\\_E2E\\_00300\]](#page-41-4) [\[PRS\\_E2E\\_00301\]](#page-42-1) [\[PRS\\_E2E\\_00306\]](#page-23-3) [\[PRS\\_E2E\\_00307\]](#page-25-5) [\[PRS\\_E2E\\_00329\]](#page-46-4) [\[PRS\\_E2E\\_00400\]](#page-58-3) [\[PRS\\_E2E\\_00420\]](#page-69-3) [\[PRS\\_E2E\\_00484\]](#page-81-3) [\[PRS\\_E2E\\_00508\]](#page-94-3) [\[PRS\\_E2E\\_00526\]](#page-107-3) [\[PRS\\_E2E\\_00540\]](#page-92-1) [\[PRS\\_E2E\\_00541\]](#page-92-2) [\[PRS\\_E2E\\_UC\\_00051\]](#page-137-2) [\[PRS\\_E2E\\_UC\\_00061\]](#page-138-0) [\[PRS\\_E2E\\_UC\\_00237\]](#page-138-1) [\[PRS\\_E2E\\_UC\\_00316\]](#page-138-2) [\[PRS\\_E2E\\_UC\\_00351\]](#page-138-3) [\[PRS\\_E2E\\_UC\\_00466\]](#page-137-3) [\[PRS\\_E2E\\_USE\\_00235\]](#page-137-4) [\[PRS\\_E2E\\_USE\\_00325\]](#page-136-3)

[\[PRS\\_E2E\\_00070\]](#page-21-4) [\[PRS\\_E2E\\_00083\]](#page-23-4) [\[PRS\\_E2E\\_00218\]](#page-20-1) [\[PRS\\_E2E\\_00219\]](#page-32-1) [\[PRS\\_E2E\\_00372\]](#page-43-1) [\[PRS\\_E2E\\_00394\]](#page-56-1) [\[PRS\\_E2E\\_00479\]](#page-66-1) [\[PRS\\_E2E\\_00480\]](#page-78-1) [\[PRS\\_E2E\\_00503\]](#page-90-1) [\[PRS\\_E2E\\_00522\]](#page-104-2)

[\[PRS\\_E2E\\_00196\]](#page-28-1) [\[PRS\\_E2E\\_00218\]](#page-20-1) [\[PRS\\_E2E\\_00219\]](#page-32-1) [\[PRS\\_E2E\\_00372\]](#page-43-1) [\[PRS\\_E2E\\_00394\]](#page-56-1) [\[PRS\\_E2E\\_00479\]](#page-66-1) [\[PRS\\_E2E\\_00480\]](#page-78-1) [\[PRS\\_E2E\\_00503\]](#page-90-1) [\[PRS\\_E2E\\_00522\]](#page-104-2)

[\[PRS\\_E2E\\_00070\]](#page-21-4) [\[PRS\\_E2E\\_00083\]](#page-23-4) [\[PRS\\_E2E\\_00218\]](#page-20-1) [\[PRS\\_E2E\\_00219\]](#page-32-1) [\[PRS\\_E2E\\_00372\]](#page-43-1) [\[PRS\\_E2E\\_00394\]](#page-56-1) [\[PRS\\_E2E\\_00479\]](#page-66-1) [\[PRS\\_E2E\\_00480\]](#page-78-1) [\[PRS\\_E2E\\_00503\]](#page-90-1) [\[PRS\\_E2E\\_00522\]](#page-104-2)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Requirement Description Satisfied by**

<span id="page-14-0"></span>**[RS\_E2E\_08529]** Each E2E profile shall use an

<span id="page-14-1"></span>**[RS\_E2E\_08530]** Each E2E profile shall have a

<span id="page-14-2"></span>**[RS\_E2E\_08533]** CRC used in a E2E profile shall

15 of 140

appropriate subset of specific protection mechanisms

unique Profile ID, define precisely a set of mechanisms

be different than the CRC used by the underlying physical communication protocol

— AUTOSAR CONFIDENTIAL —

and its behavior in a semi-formal way

[\[PRS\\_E2E\\_00318\]](#page-133-0) [\[PRS\\_E2E\\_00319\]](#page-133-1) [\[PRS\\_E2E\\_00320\]](#page-133-2) [\[PRS\\_E2E\\_00322\]](#page-132-3) [\[PRS\\_E2E\\_00323\]](#page-132-4) [\[PRS\\_E2E\\_00324\]](#page-134-1) [\[PRS\\_E2E\\_USE\\_00321\]](#page-132-5)

[\[PRS\\_E2E\\_00126\]](#page-34-6) [\[PRS\\_E2E\\_00134\]](#page-36-3) [\[PRS\\_E2E\\_00330\]](#page-46-5) [\[PRS\\_E2E\\_00401\]](#page-59-2) [\[PRS\\_E2E\\_00421\]](#page-69-4) [\[PRS\\_E2E\\_00485\]](#page-81-4) [\[PRS\\_E2E\\_00527\]](#page-107-4)

[\[PRS\\_E2E\\_00326\]](#page-45-2) [\[PRS\\_E2E\\_00329\]](#page-46-4) [\[PRS\\_E2E\\_00345\]](#page-116-1) [\[PRS\\_E2E\\_00354\]](#page-116-2) [\[PRS\\_E2E\\_00355\]](#page-51-1) [\[PRS\\_E2E\\_00356\]](#page-52-0) [\[PRS\\_E2E\\_00357\]](#page-52-1) [\[PRS\\_E2E\\_00358\]](#page-52-2) [\[PRS\\_E2E\\_00359\]](#page-53-0) [\[PRS\\_E2E\\_00360\]](#page-53-1) [\[PRS\\_E2E\\_00361\]](#page-54-0) [\[PRS\\_E2E\\_00362\]](#page-47-1) [\[PRS\\_E2E\\_00363\]](#page-47-2) [\[PRS\\_E2E\\_00364\]](#page-48-0) [\[PRS\\_E2E\\_00365\]](#page-48-1) [\[PRS\\_E2E\\_00366\]](#page-49-0) [\[PRS\\_E2E\\_00367\]](#page-49-1) [\[PRS\\_E2E\\_00368\]](#page-50-0) [\[PRS\\_E2E\\_00369\]](#page-50-1) [\[PRS\\_E2E\\_00375\]](#page-118-0) [\[PRS\\_E2E\\_00376\]](#page-48-2) [\[PRS\\_E2E\\_00397\]](#page-57-4) [\[PRS\\_E2E\\_00399\]](#page-58-4) [\[PRS\\_E2E\\_00400\]](#page-58-3)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**[RS\_E2E\_08536]** No description [\[PRS\\_E2E\\_00082\]](#page-24-1)

Check status to the application

for inter-ECU communication of short to large data shall be

— AUTOSAR CONFIDENTIAL —

<span id="page-15-2"></span>**[RS\_E2E\_08534]** E2E Protocol shall provide E2E

<span id="page-15-1"></span>**[RS\_E2E\_08539]** An E2E protection mechanism

16 of 140

provided

[\[PRS\\_E2E\\_00401\]](#page-59-2) [\[PRS\\_E2E\\_00403\]](#page-59-3) [\[PRS\\_E2E\\_00404\]](#page-60-0) [\[PRS\\_E2E\\_00405\]](#page-61-0) [\[PRS\\_E2E\\_00406\]](#page-61-1) [\[PRS\\_E2E\\_00407\]](#page-62-0) [\[PRS\\_E2E\\_00409\]](#page-62-1) [\[PRS\\_E2E\\_00411\]](#page-63-1) [\[PRS\\_E2E\\_00412\]](#page-63-2) [\[PRS\\_E2E\\_00413\]](#page-64-0) [\[PRS\\_E2E\\_00414\]](#page-64-1) [\[PRS\\_E2E\\_00416\]](#page-65-1) [\[PRS\\_E2E\\_00417\]](#page-68-2) [\[PRS\\_E2E\\_00419\]](#page-68-3) [\[PRS\\_E2E\\_00420\]](#page-69-3) [\[PRS\\_E2E\\_00421\]](#page-69-4) [\[PRS\\_E2E\\_00423\]](#page-70-1) [\[PRS\\_E2E\\_00424\]](#page-70-2) [\[PRS\\_E2E\\_00425\]](#page-71-0) [\[PRS\\_E2E\\_00426\]](#page-71-1) [\[PRS\\_E2E\\_00427\]](#page-72-0) [\[PRS\\_E2E\\_00428\]](#page-72-1) [\[PRS\\_E2E\\_00429\]](#page-73-1) [\[PRS\\_E2E\\_00430\]](#page-73-2) [\[PRS\\_E2E\\_00431\]](#page-74-0) [\[PRS\\_E2E\\_00432\]](#page-75-0) [\[PRS\\_E2E\\_00433\]](#page-75-1) [\[PRS\\_E2E\\_00434\]](#page-76-0) [\[PRS\\_E2E\\_00436\]](#page-76-1) [\[PRS\\_E2E\\_00466\]](#page-117-0) [\[PRS\\_E2E\\_00467\]](#page-119-0) [\[PRS\\_E2E\\_00469\]](#page-60-1) [\[PRS\\_E2E\\_00470\]](#page-71-2) [\[PRS\\_E2E\\_00478\]](#page-45-3) [\[PRS\\_E2E\\_00481\]](#page-80-2) [\[PRS\\_E2E\\_00482\]](#page-80-3) [\[PRS\\_E2E\\_00483\]](#page-81-5) [\[PRS\\_E2E\\_00484\]](#page-81-3) [\[PRS\\_E2E\\_00486\]](#page-82-2) [\[PRS\\_E2E\\_00487\]](#page-82-3) [\[PRS\\_E2E\\_00489\]](#page-83-0) [\[PRS\\_E2E\\_00490\]](#page-83-1) [\[PRS\\_E2E\\_00491\]](#page-84-0) [\[PRS\\_E2E\\_00492\]](#page-84-1) [\[PRS\\_E2E\\_00493\]](#page-85-0) [\[PRS\\_E2E\\_00494\]](#page-85-1) [\[PRS\\_E2E\\_00495\]](#page-86-1) [\[PRS\\_E2E\\_00496\]](#page-87-0)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[\[PRS\\_E2E\\_00497\]](#page-87-1) [\[PRS\\_E2E\\_00498\]](#page-87-2) [\[PRS\\_E2E\\_00499\]](#page-88-0) [\[PRS\\_E2E\\_00500\]](#page-88-1) [\[PRS\\_E2E\\_00501\]](#page-88-2) [\[PRS\\_E2E\\_00504\]](#page-93-1) [\[PRS\\_E2E\\_00505\]](#page-95-2) [\[PRS\\_E2E\\_00506\]](#page-95-3) [\[PRS\\_E2E\\_00508\]](#page-94-3) [\[PRS\\_E2E\\_00509\]](#page-95-4) [\[PRS\\_E2E\\_00510\]](#page-96-0) [\[PRS\\_E2E\\_00511\]](#page-96-1) [\[PRS\\_E2E\\_00512\]](#page-97-0) [\[PRS\\_E2E\\_00513\]](#page-97-1) [\[PRS\\_E2E\\_00514\]](#page-98-0) [\[PRS\\_E2E\\_00515\]](#page-98-1) [\[PRS\\_E2E\\_00516\]](#page-99-1) [\[PRS\\_E2E\\_00517\]](#page-99-2) [\[PRS\\_E2E\\_00518\]](#page-100-0) [\[PRS\\_E2E\\_00519\]](#page-101-0) [\[PRS\\_E2E\\_00521\]](#page-101-1) [\[PRS\\_E2E\\_00523\]](#page-106-2) [\[PRS\\_E2E\\_00524\]](#page-106-3) [\[PRS\\_E2E\\_00525\]](#page-106-4) [\[PRS\\_E2E\\_00526\]](#page-107-3) [\[PRS\\_E2E\\_00527\]](#page-107-4) [\[PRS\\_E2E\\_00528\]](#page-108-1) [\[PRS\\_E2E\\_00529\]](#page-108-2) [\[PRS\\_E2E\\_00530\]](#page-108-3) [\[PRS\\_E2E\\_00531\]](#page-109-0) [\[PRS\\_E2E\\_00532\]](#page-109-1) [\[PRS\\_E2E\\_00533\]](#page-110-1) [\[PRS\\_E2E\\_00534\]](#page-110-2) [\[PRS\\_E2E\\_00535\]](#page-111-0) [\[PRS\\_E2E\\_00536\]](#page-112-0) [\[PRS\\_E2E\\_00537\]](#page-112-1) [\[PRS\\_E2E\\_00539\]](#page-113-1) [\[PRS\\_E2E\\_00582\]](#page-100-1) [\[PRS\\_E2E\\_0507\]](#page-94-4) [\[PRS\\_E2E\\_UC\\_00236\]](#page-138-4) [\[PRS\\_E2E\\_UC\\_00327\]](#page-45-4) [\[PRS\\_E2E\\_UC\\_00463\]](#page-58-5) [\[PRS\\_E2E\\_UC\\_00464\]](#page-69-5)

[\[PRS\\_E2E\\_USE\\_00236\]](#page-136-4) [\[PRS\\_E2E\\_USE\\_00237\]](#page-136-5)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Requirement Description Satisfied by**

<span id="page-17-0"></span>**[RS\_E2E\_08540]** E2E protocol shall support

18 of 140

protected periodic/mixed periodic communication

— AUTOSAR CONFIDENTIAL —

<span id="page-18-0"></span>**6 Functional specification**

configuration parameters.

<span id="page-18-1"></span>**6.1 Overview of communication protection**

requires that CRC starts at bit 0 and counter starts at bit 8.

lated control fields with an expected/received content.

E2E communication protection works as follows:

<span id="page-18-2"></span>**6.2 Overview of E2E Profiles**

19 of 140

This chapter contains the specification of the internal functional behavior of the E2E

An important aspect of a communication protection mechanism is its standardization and its flexibility for different purposes. This is resolved by having a set of E2E Profiles, that define a combination of protection mechanismsm, a message format, and a set of

Moreover, some E2E Profiles have standard E2E variants. An E2E variant is simply a set of configuration options to be used with a given E2E Profile. For example, in E2E Profile 1, the positions of CRC and counter are configurable. The E2E variant 1A

• Sender: addition of control fields like CRC or counter to the transmitted data;

**Figure 6.1: Safety protocol concept (with exemplary location of the E2E header)**

Each E2E Profile has a specific set of control fields with a specific functional behavior

The E2E Profiles provide a consistent set of data protection mechanisms, designed to

<span id="page-18-3"></span>Each E2E Profile provides an alternative way to protect the communication, by means of different algorithms. However, E2E Profile have similar interfaces and behavior.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

and with specific properties for the detection of communication faults.

protecting against the faults considered in the fault model.

• Receiver: evaluation of the control fields from the received data, calculation of control fields (e.g. CRC calculation on the received data), comparison of calcu-

supervision. For general introduction of the E2E supervision, see first [chapter](#page-6-0) [1.](#page-6-0)

**[PRS\_E2E\_00221]** d Each E2E Profile shall use a subset of the following data protec-

2. A Sequence Counter incremented at every transmission request, the value is

3. An Alive Counter incremented at every transmission request, the value checked at the receiver side if it changes at all, but correct incrementation is not checked;

4. A specific ID for every port data element sent over a port or a specific ID for every I-PDU group (global to system, where the system may contain potentially several

Depending on the used communication and network stack, appropriate subsets of

Some of the above mechanisms are implemented in RTE, COM, and/or communication stacks. However, to reduce or avoid an allocation of safety requirements to these modules, they are not considered: E2E Supervision provides all mechanisms internally

The E2E Profiles can be used for both inter and intra ECU communication. The E2E Profiles were specified for specific communication infrastructure, such as CAN, CAN

Depending on the system, the user selects which E2E Profile is to be used, from the

<span id="page-19-2"></span>**[PRS\_E2E\_00217]** d The implementation of the E2E Supervision shall provide at least

<span id="page-19-1"></span>**[PRS\_E2E\_00012]** dThe internal Supervision mechanisms error detection and reporting shall be implemented according to the pre-defined E2E Profiles specified in the

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

tion mechanisms:

ECUs);

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

5. Timeout detection:

1. A CRC, provided by CRC Supervision;

(a) Receiver communication timeout.

(b) Sender acknowledgement timeout.

(only with usage of CRC Supervision).

E2E Profiles provided by E2E Supervision.

following sections. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

FD, FlexRay, LIN, Ethernet.

one of the E2E Profiles.

<span id="page-19-0"></span>**6.2.1 Error detection**

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

20 of 140

these mechanisms are defined as E2E communication profiles.

checked at receiver side for correct incrementation;

<span id="page-20-0"></span>**6.3 Specification of E2E Profile 1 (Only for CP)**

**Mechanism Description**

*[RS\\_E2E\\_08533\)](#page-14-2)*

21 of 140

<span id="page-20-1"></span>**[PRS\_E2E\_00218]** d Profile 1 shall provide the following mechanisms: Counter, Timeout monitoring, Data ID, CRC (see [Table](#page-20-2) [6.2\)](#page-20-2). c*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1)*

Counter 4bit (explicitly sent) representing numbers from 0 to 14 in-

Timeout monitoring Timeout is determined by E2E Supervision by means

CRC CRC-8-SAE J1850 - 0x1D (x8 + x4 + x3 + x2 + 1), but with

value and XOR value.

**Table 6.1: E2E Profile 1 mechanisms**

Counter Repetition, Loss, insertion, incorrect sequence, blocking

— AUTOSAR CONFIDENTIAL —

<span id="page-20-2"></span>The E2E mechanisms can detect the following faults or effects of faults:

**E2E Mechanism Detected communication faults**

value are 0x00).

E2E\_P01CheckStatusType. Data ID 16 bit, unique number, included in the CRC calculation.

mission). For dataIdMode equal to 3:

computing the CRC over Data.

file 1, evaluating the same 4 bits.

cremented on every send request. Both Alive Counter and Sequence Counter mechanisms are provided by E2E Pro-

of evaluation of the Counter, by a nonblocking read at the receiver. Timeout is reported by E2E Supervision to the caller by means of the status flags in

For dataIdMode equal to 0, 1 or 2, the Data ID is not transmitted, but included in the CRC computation (implicit trans-

is 0x0), as the DataID is limited to 12 bits,

• the high nibble of high byte of DataID is not used (it

• the low nibble of high byte of DataID is transmitted explicitly and covered by CRC calculation when

• the low byte is not transmitted, but it is included in the CRC computation as start value (implicit transmission, like for dataIDMode equal to 0, 1 or 2) .

different start and XOR values (both start value and XOR

This CRC is provided by CRC Supervision. Starting with AUTOSAR R4.0, the SAE8 CRC function of the CRC Supervision uses 0xFF as start value and XOR value. To compensate a different behavior of the CRC Supervision, the E2E Supervision applies additional XOR 0xFF operations starting with R4.0, to come up with 0x00 as start

Note: This CRC polynomial is different from the CRC-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

polynomials used by FlexRay, CAN and LIN.

Transmission on a regular basis and timeout monitoring using

c*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08533\)](#page-14-2)*

the basic limitations of signal alignment are followed:

they should not span over two bytes.

Supervision in [section](#page-124-1) [6.13.](#page-124-1)

<span id="page-21-0"></span>**6.3.1 Data Layout**

I-PDU.

<span id="page-21-1"></span>**6.3.2 Counter**

<span id="page-21-3"></span>c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-21-6"></span>for a set of data protected by same CRC

<span id="page-21-2"></span>profile.

1

2

22 of 140

Loss, delay, blocking

**Table 6.2: Detectable communication faults using Profile 1**

E2E Profile 1 shall use the polynomial of CRC-8-SAE J1850, i.e. the polynomial 0x1D

For details of CRC calculation, the usage of start values and XOR values see CRC

In the E2E Profile 1, the layout is in general free to be defined by the user, as long as

• signals that have length < 8 bits should be allocated to one byte of an I-PDU, i.e.

• signals that have length >= 8 bits should start or finish at the byte limit of an

In E2E Profile 1, the counter is initialized, incremented, reset and checked by E2E

**[PRS\_E2E\_00075]** dIn E2E Profile 1, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request (from sender SW-C). When the counter reaches the value 14 (0xE), then it shall restart with 0 for the next send request (i.e. value 0xF shall be skipped). All these actions shall be executed by E2E Supervision.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-21-5"></span>Implementation by sender and receiver, which are using E2E-Supervision

However, the E2E Profile 1 variants constrain the layout, see [subsection](#page-25-0) [6.3.6.](#page-25-0)

Data ID + CRC Masquerade and incorrect addressing, insertion

(x8 + x4 + x3 + x2 + 1), but with start value and XOR value equal to 0x00.

CRC Corruption, Asymmetric information [2](#page-21-6)

E2E-Supervision [1](#page-21-5)

<span id="page-21-4"></span>**[PRS\_E2E\_00070]** d

**[PRS\_E2E\_00076]** dIn E2E Profile 1, on the receiver side, by evaluating the counter of received data against the counter of previously received data, the following shall be detected by the E2E Supervision: (1) no new data has arrived since last invocation of E2E Supervision check function, (2) no new data has arrived since receiver start, (3) the data is repeated (4) counter is incremented by one (i.e. no data lost), (5) counter is incremented more than by one, but still within allowed limits (i.e. some data lost), (6)

Case 3 corresponds to the failed alive counter check, and case 6 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

**[PRS\_E2E\_00163]** dThere shall be following four inclusion modes for the two-byte

1. E2E\_P01\_DATAID\_BOTH: both two bytes (double ID configuration) are included in the CRC, first low byte and then high byte (see variant 1A -

2. E2E\_P01\_DATAID\_ALT: depending on parity of the counter (alternating ID configuration) the high and the low byte is included (see variant 1B - PRS\_E2EProtocol\_00228). For even counter values the low byte is included and

3. E2E\_P01\_DATAID\_LOW: only the low byte is included and high byte is never used. This equals to the situation if the Data IDs (in a given application) are only

• the high nibble of high byte of DataID is not used (it is 0x0), as the DataID is

• the low nibble of high byte of DataID is transmitted explicitly and covered by

• the low byte is not transmitted, but it is included in the CRC computation as start value (implicit transmission, like for the inclusion modes \_BOTH, \_ALT

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

— AUTOSAR CONFIDENTIAL —

CRC calculation when computing the CRC over Data.

counter is incremented more than allowed (i.e. too many data lost).

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-22-0"></span>**6.3.3 Data ID**

8 bits.

<span id="page-22-1"></span>c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

23 of 140

<span id="page-22-2"></span>element.

sequence counter check.

following document sections.

Data ID into the calculation of the one-byte CRC:

for odd counter values the high byte is included.

PRS\_E2EProtocol\_00227) or

4. E2E\_P01\_DATAID\_NIBBLE:

limited to 12 bits,

and \_LOW)

**[PRS\_E2E\_00085]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_BOTH or E2E\_P01\_DATAID\_ALT the length of the Data ID shall

<span id="page-23-1"></span>**[PRS\_E2E\_00169]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_LOW, the high byte of Data ID shall be set to 0x00. c

The above requirement means that when high byte of Data ID is unused, it is set to

**[PRS\_E2E\_00306]** d In E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_NIBBLE, the high nibble of the high byte shall be 0x0. c

The above requirement means that the address space with

In case of usage of E2E Supervision for protecting data elements, due to multiplicity of communication (1:1 or 1:N), a receiver of a data element receives it only from one sender. In case of usage of E2E Supervision for protecting I-PDUs, because each I-PDU has a unique Data ID, the receiver COM of an I-PDU receives it from only from one sender COM. As a result (regardless if the protection is at data element level or at I-PDUs), the receiver expects data with only one Data ID. The receiver uses the expected Data ID to calculate the CRC. If CRC matches, it means that the Data ID

E2E Profile 1 uses CRC-8-SAE J1850, but using different start and XOR values. This checksum is already provided by AUTOSAR CRC Supervision, which typically is quite

**[PRS\_E2E\_00083]** dE2E Profile 1 shall use CRC-8-SAE J1850 for CRC calculation. It shall use 0x00 as the start value and XOR value. c*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08533\)](#page-14-2)*

<span id="page-23-2"></span>**[PRS\_E2E\_00190]** dE2E Profile 1 shall use the Crc\_CalculateCRC8 () function of the

Note: The CRC used by E2E Profile 1 is different than the CRCs used by FlexRay and CAN and is provided by different software modules (FlexRay and CAN CRCs are provided by hardware support in Communication Controllers, not by CRC Supervision).

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

SWS CRC Supervision for calculating CRC checksums. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

The CRC calculation is illustrated by the following two examples.

used by the sender and expected Data ID used by the receiver are the same.

be 16 bits (i.e. 2 byte). c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

E2E\_P01\_DATAID\_NIBBLE is limited to 12 bits.

*[\(RS\\_E2E\\_08528\)](#page-13-1)*

*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-23-0"></span>**6.3.4 CRC calculation**

For standard variant 1A:

24 of 140

<span id="page-23-4"></span>efficient and may use hardware support.

<span id="page-23-3"></span>0x00.

**Figure 6.2: E2E Profile 1 variant 1A CRC calculation example**

**Figure 6.3: E2E Profile 1 variant 1C CRC calculation example**

1. First over the one or two bytes of the Data ID (depending on Data ID configura-

2. then over all transmitted bytes of a safety-related complex data element/signal

The previously mentioned mechanisms (CRC, counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively signal groups, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the receiver can

The attribute State->Status = E2E\_P01STATUS\_REPEATED means that there is a repetition (caused either by communication loss, delay or duplication of the previous message). The receiver uses State->Status for detecting communication timeouts.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-24-1"></span>The Data ID can be encoded in CRC in different ways, see [\[PRS\\_E2E\\_00163\]](#page-22-2).

**[PRS\_E2E\_00082]** dIn E2E Profile 1, the CRC is calculated over:

For standard variant 1C:

tion), and

c*[\(RS\\_E2E\\_08536\)](#page-15-0)*

25 of 140

<span id="page-24-0"></span>**6.3.5 Timeout detection**

group (except the CRC byte).

detect loss of communication and timeouts.

<span id="page-25-0"></span>**6.3.6 E2E Profile 1 variants**

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

offset 12)

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

26 of 140

<span id="page-25-1"></span>**6.3.7 E2E\_P01Protect**

**I-PDU)**

<span id="page-25-3"></span>The E2E Profile 1 has variants. The variants are specific configurations of E2E Profile.

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

**Figure 6.4: E2E Profile 1 example layout (two signal groups protected by E2E in one**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00227]** d The E2E Profile variant 1A is defined as follows:

<span id="page-25-4"></span>**[PRS\_E2E\_00228]** d The E2E Profile variant 1B is defined as follows:

<span id="page-25-5"></span>**[PRS\_E2E\_00307]** d The E2E Profile variant 1C is defined as follows:

4. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_NIBBLE

<span id="page-25-2"></span>**[PRS\_E2E\_00195]** d The function E2E\_P01Protect() shall:

5. SignalIPdu.unusedBitPattern = 0xFF.

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

3. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH

3. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_ALT

4. SignalIPdu.unusedBitPattern = 0xFF.

4. SignalIPdu.unusedBitPattern = 0xFF.

Below is an example compliant to 1A/1B:

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

1. write the Counter in Data,

4. write CRC in Data

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

-

-

27 of 140

 -

 -

 

-

 -

 -

)\*)+,'#+--"+"../) 

 

 

  " ( -

- 

 -

-

 - - 

-

[TRUE]

3. compute the CRC over DataID and Data

2. write DataID nibble in Data (E2E\_P01\_DATAID\_NIBBLE) in Data

E2E\_P01Protect()),as specified by [Figure](#page-26-0) [6.5](#page-26-0) and [Figure](#page-27-1) [6.6](#page-27-1)

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0xF0) | (State- >Counter & 0x0F)

 

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0xF0) | ((Config->DataID>>8) & 0x0F)

[TRUE]

5. increment the Counter (which will be used in the next invocation of

Data)

\*(Data+(Config->CRCOffset/8)) = CRC

CRC = Calculate CRC over Data

[TRUE]

( State->Counter ++ ) % 15 "-

! -

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0x0F) | ((Config->DataID>>4) & 0xF0)

[FALSE]

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0x0F) | ((State- >Counter<<4) & 0xF0)

[FALSE]

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

Config->DataIDNibbleOffset % 8 == 0

 -

 -#& '

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 #\$

 

%

 

-

[FALSE]

<span id="page-26-0"></span>return

**Figure 6.5: E2E\_P01Protect()**

— AUTOSAR CONFIDENTIAL —

E2E\_P01Protect(Config, State,

Config->CounterOffset % 8 == 0

<span id="page-27-0"></span>**6.3.8 Calculate CRC**

of CRC:

The diagram of the function E2E\_P01Protect() (see above chapter) and E2E\_P01Check() (see below chapter) have a sub-diagram specifying the calculation

<span id="page-27-1"></span>**Figure 6.6: Subdiagram "Calculate CRC over Data ID and Data", used by**

It is important to note that the function Crc\_CalculateCRC8 of CRC Supervision / CRC routines have changed is functionality since R4.0, i.e. it is different in R3.2 and >=R4.0:

2. The function has different start value and different XOR values (changed from

To have the same results of the functions E2E\_P01Protect() and E2E\_P02Check() in >=R4.0 and R3.2, while using differently functioning CRC Supervision, E2E «"compensates" different behavior of the CRC Supervision. This results with different invocation of the CRC Supervision by E2E Supervision [Figure](#page-27-1) [6.6](#page-27-1) in >=R4.0 and R3.2. This

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P01Protect() and E2E\_P01Check()**

0x00 to OxFF).

28 of 140

1. There is an additional parameter Crc\_IsFirstCall

means [Figure](#page-27-1) [6.6](#page-27-1) is different in >=R4.0 and R3.2.

This results with a different value of computed CRC of a given buffer.

<span id="page-28-0"></span>**6.3.9 E2E\_P01Check**

1. Check the CRC

3. Check the Counter,

29 of 140

c*[\(RS\\_E2E\\_08528,](#page-13-1) [RS\\_E2E\\_08530\)](#page-14-1)*

<span id="page-28-1"></span>**[PRS\_E2E\_00196]** dThe function E2E\_P01Check shall

value (for E2E\_P01\_DATAID\_NIBBLE configuration only)

4. determine the check Status,as specified by [Figure](#page-29-0) [6.7](#page-29-0) and [Figure](#page-27-1) [6.6.](#page-27-1)

2. Check the Data ID nibble, i.e. compare the expected value with the received

— AUTOSAR CONFIDENTIAL —

<span id="page-29-0"></span>**Figure 6.7: E2E\_P01Check()**

The diagram of the function E2E\_P01Check() has a sub-diagram specifying the calcu-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

lation of CRC, which is shown by [Figure](#page-27-1) [6.6.](#page-27-1)

<span id="page-30-0"></span>**6.3.10 E2E Profile 1 Protocol Examples**

to be different:

1:

31 of 140

The default configuration assumed for the following examples, if not otherwise stated

DataIDMode E2E\_P01DATAID\_BOTH

**Table 6.3: E2E Profile 1 protocol example configuration**

**Table 6.4: E2E Profile 1 example state initialization**

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.5: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_BOTH, counter 0**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.6: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_BOTH, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-30-1"></span>**6.3.10.1 DataIDMode set to E2E\_P01\_DATAID\_ALT**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

**E2E\_P01ConfigType field Value** CounterOffset 8 CRCOffset 0

DataID 0x01234

DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0

**E2E\_P01ProtectStateType field Value** Counter 0

**Byte 0 1 2 3 4 5 6 7** 0x5f 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.7: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_ALT, counter 0**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x93 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.8: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_ALT, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

**Byte 0 1 2 3 4 5 6 7** 0x5f 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.9: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_LOW, counter 0**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x02 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.10: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_LOW, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-31-0"></span>**6.3.10.2 DataIDMode set to E2E\_P01DATAID\_LOW**

<span id="page-31-1"></span>**6.3.10.3 DataIDMode set to E2E\_P01DATAID\_NIBBLE**

1:

1:

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.11: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_NIBBLE, counter**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.12: E2E Profile 1 protect result DataIDMode = E2E\_P01DATAID\_NIBBLE, counter**

<span id="page-32-1"></span>**[PRS\_E2E\_00219]** dProfile 2 shall provide the following mechanisms: Sequence Number (Counter), Message Key used for CRC calculation (Data ID), Data ID + CRC, Safety Code (CRC) (see [Table](#page-33-4) [6.14\)](#page-33-4). c*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1) [RS\\_E2E\\_08533\)](#page-14-2)*

Sequence Number (Counter) 4bit (explicitly sent) representing numbers from 0 to 15 in-

sion request of the SW-C

Data ID + CRC Masquerade and incorrect addressing, insertion

Safety Code(CRC) 8 bit explicitly sent (Data[0]) Polynomial: 0x2F (x8 + x5 +

**Table 6.13: E2E Profile 2 mechanisms**

— AUTOSAR CONFIDENTIAL —

cremented by 1 on every send request (Bit 0:3 of Data

1

) at sender side. The counter is incremented on every call of the E2E\_P02Protect() function, i.e. on every transmis-

8 bit (not explicitly sent) The specific Data ID used to calculate the CRC depends on the value of the Counter and is an element of an pre-defined set of Data IDs (value of the counter as index to select the particular Data ID used for the protection). For every Data element, the List of Data IDs depending on each value of the counter is unique.

x3 + x2 + x + 1) Start value: 0xFF Final XOR-value: 0xFF Note: This CRC polynomial is different from the CRC-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

polynomials used by FlexRay and CAN.

<span id="page-32-0"></span>**6.4 Specification of E2E Profile 2 (only for CP)**

**Mechanism Description**

Message Key used for CRC cal-

culation (Data ID)

33 of 140

**0**

1:

**1**

The mechanisms provided by Profile 2 enable the detection of the relevant failure

Since this profile is implemented in a Supervision, the Supervision's E2E\_P02Check() function itself cannot ensure to be called in a periodic manner. Thus, a required protection mechanism against undetected message delay (e.g. Timeout) must be imple-

Counter Repetition, Loss, insertion, incorrect sequence, blocking

Loss, delay, blocking

**Table 6.14: Detectable communication faults using Profile 2**

<span id="page-33-0"></span>**[PRS\_E2E\_00117]** dE2E Profile 2 shall use the Crc\_CalculateCRC8H2F() function of

**[PRS\_E2E\_00118]** dE2E Profile 2 shall use 0xFF as the start value CRC\_StartValue8

<span id="page-33-2"></span>**[PRS\_E2E\_00119]** dIn E2E Profile 2, the specific Data ID used to calculate a specific

<span id="page-33-3"></span>**[PRS\_E2E\_00120]** dIn E2E Profile 2, the specific Data ID used for CRC calculation shall be selected from a pre-defined DataIDList[16] using the value of the Counter as

Each data, which is protected by a CRC owns a dedicated DataIDList which is de-

The pre-defined DataIDList[16] is generated offline. In general, there are several fac-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

3. number of cycles within a masquerading fault has to be detected

<span id="page-33-1"></span>the SWS CRC Supervision for calculating CRC checksums. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

Data ID + CRC Masquerade and incorrect addressing, insertion

modes except message delay (for details see the table in [Table](#page-33-4) [6.14\)](#page-33-4):

<span id="page-33-4"></span>The E2E mechanisms can detect the following faults or effects of faults:

**E2E Mechanism Detected communication faults**

CRC Corruption, Asymmetric information [4](#page-33-6)

mented in the caller.

E2E-Library [3](#page-33-5)

Transmission on a regular bases and timeout monitoring using

for CRC calculation. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

an index. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

CRC shall be of length 8 bit. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

posited on the sender site and all the receiver sites.

tors influencing the contents of DataIDList, e.g:

2. number of protected data elements

4. number of senders and receivers

Implementation by sender and receiver

for a set of data protected by same CRC

5. characteristics of the CRC polynomial.

1. length of the protected data

<span id="page-33-5"></span>3

<span id="page-33-6"></span>4

Due to the limited length of the 8bit polynomial, a masquerading fault cannot be detected in a specific cycle when evaluating a received CRC value. Due to the adequate Data IDs in the DataIDList, a masquerading fault can be detected in one of the succes-

Due to the underlying rules for the DataIDList, the system design of the application has to take into account that a masquerading fault is detected not until evaluating a certain

**[PRS\_E2E\_00121]** d In E2E Profile 2, the layout of the data buffer (Data) shall be as depicted in [Figure](#page-34-7) [6.8,](#page-34-7) with a maximum length of 256 bytes (i.e. N=255) c

<span id="page-34-7"></span>**Figure 6.8: E2E Profile 2 data buffer layout**

<span id="page-34-2"></span>**[PRS\_E2E\_00122]** d In E2E Profile 2, the CRC shall be Data[0]. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-34-3"></span>**[PRS\_E2E\_00123]** d In E2E Profile 2, the Counter shall be the low nibble (Bit 0...Bit 3)

**[PRS\_E2E\_00124]** d In E2E Profile 2, the E2E\_P02Protect() function shall not modify any bit of Data except the bits representing the CRC and the Counter. c

**[PRS\_E2E\_00125]** d In E2E Profile 2, the E2E\_P02Check() function shall not modify

The E2E\_P02Protect() function of E2E Profile 2 is called by a SW-C in order to protect its application data against the failure modes as shown in table in [Table](#page-33-4) [6.14.](#page-33-4) E2E\_P02Protect() therefore calculates the Counter and the CRC and puts it into the data buffer (Data). A flow chart with the visual description of the function

<span id="page-34-6"></span>**[PRS\_E2E\_00126]** d In E2E Profile 2, the E2E\_P02Protect() function shall perform the activities as specified in [Figure](#page-35-4) [6.9](#page-35-4) and [Figure](#page-35-5) [6.10.](#page-35-5) c*[\(RS\\_E2E\\_08528,](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02Protect() is depicted in [Figure](#page-35-4) [6.9](#page-35-4) and [Figure](#page-35-5) [6.10.](#page-35-5)

sive communication cycles.

*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-34-5"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

*[RS\\_E2E\\_08536\)](#page-15-0)*

35 of 140

<span id="page-34-0"></span>**6.4.1 E2E\_P02Protect**

<span id="page-34-1"></span>number of communication cycles.

<span id="page-34-4"></span>of Data[1]. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

any bit in Data. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

- 

 -

State->Counter < 15 ?

[FALSE]

 -

-

" -

#\$%

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 - 

 - !

E2E\_P02Protect(Config, State, Data)

Increment State->Counter

\*(Data+1) = (\*(Data+1) & 0xF0) | (State->Counter & 0x0F)

> DataID = Config->DataIDList[State- >Counter]

CRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config- >DataLength/8-1], DataID

Data[0] = CRC

<span id="page-35-4"></span>return

**Figure 6.9: E2E\_P02Protect()**

State->Counter ++ State-> Counter = 0

<span id="page-35-5"></span>**Figure 6.10: Increment Counter**

<span id="page-35-0"></span>**[PRS\_E2E\_00127]** d In E2E Profile 2, the E2E\_P02Protect() function shall increment the Counter of the state (E2E\_P02ProtectStateType) by 1 on every transmission request from the sending SW-C, i.e. on every call of E2E\_P02Protect(). c

**[PRS\_E2E\_00128]** d In E2E Profile 2, the range of the value of the Counter shall be

<span id="page-35-2"></span>**[PRS\_E2E\_00129]** d When the Counter has reached its upper bound of 15 (0xF), it shall restart at 0 for the next call of the E2E\_P02Protect() from the sending SW-C. c

— AUTOSAR CONFIDENTIAL —

<span id="page-35-1"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-35-3"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

36 of 140

[0...15]. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

[TRUE]

Increment State- >Counter

**[PRS\_E2E\_00130]** d In E2E Profile 2, the E2E\_P02Protect() function shall update the Counter (i.e. low nibble (Bit 0...Bit 3) of Data byte 1) in the data buffer (Data) after

The specific Data ID used for this send request is then determined from a DataIDList[] depending on the value of the Counter (Counter is used as an index to select the Data

<span id="page-36-1"></span>**[PRS\_E2E\_00132]** d In E2E Profile 2, after determining the specific Data ID, the E2E\_P02Protect() function shall calculate the CRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data buffer (Data) extended with the Data ID. c

**[PRS\_E2E\_00133]** d In E2E Profile 2, the E2E\_P02Protect() function shall update the CRC (i.e. Data[0]) in the data buffer (Data) after computing the CRC. c

The specific Data ID itself is not transmitted on the bus. It is just a virtual message key

The E2E\_P02Check() function is used as an error detection mechanism by a caller in order to check if the received data is correct with respect to the failure modes men-

A flow chart with the visual description of the function E2E\_P02Check() is depicted in

**[PRS\_E2E\_00134]** d In E2E Profile 2, the E2E\_P02Check() function shall perform the activities as specified in [Figure](#page-37-0) [6.11,](#page-37-0) [Figure](#page-37-1) [6.12](#page-37-1) and [Figure](#page-38-0) [6.13.](#page-38-0) c*[\(RS\\_E2E\\_08528,](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ID from DataIDList[]). The DataIDList[] is defined in E2E\_P02ConfigType.

incrementing the Counter. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-36-2"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

*[\(RS\\_E2E\\_08528\)](#page-13-1)*

used for the CRC calculation.

tioned in the profile summary.

<span id="page-36-3"></span>[Figure](#page-37-0) [6.11,](#page-37-0) [Figure](#page-37-1) [6.12](#page-37-1) and [Figure](#page-38-0) [6.13.](#page-38-0)

<span id="page-36-0"></span>**6.4.2 E2E\_P02Check**

*[RS\\_E2E\\_08536\)](#page-15-0)*

**Figure 6.11: E2E\_P02Check**

<span id="page-37-0"></span>Checksum OK

CalcualtedCRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config->DataLength/8-1], DataID

<span id="page-37-1"></span>[0]

return TRUE return FALSE

**Figure 6.12: Checksum OK**

— AUTOSAR CONFIDENTIAL —

38 of 140

[TRUE] [FALSE]

CalculatedCRC == Data

Calculate DeltaCounter

DeltaCounter = ReceivedCounter - State- >LastValidCounter

[TRUE]

<span id="page-38-0"></span>return

**Figure 6.13: Calculate Delta Counter**

First, the E2E\_P02Check() function increments the value MaxDeltaCounter. MaxDelta-Counter specifies the maximum allowed difference between two Counter values of two consecutively received valid messages. Note: MaxDeltaCounter is used in order to perform a plausibility check for the failure mode re-sequencing. If the flag NewDataAvailable is set, the E2E\_P02Check() function continues with the evaluation of the CRC. Otherwise, it returns with Status set to E2E\_P02STATUS\_NONEWDATA. To evaluate

• The specific Data ID is determined using the value of the Counter as provided in

• Then the CRC is calculated over Data payload extended with the Data ID as last Byte: CalculatedCRC = Crc\_CalculateCRC8H2F() calculated over Data[1],

• Finally, the check for correctness of the received Data is performed by comparing

In case CRC in Data and CalculatedCRC do not match, the E2E\_P02Check() function returns with Status E2E\_P02STATUS\_WRONGCRC, otherwise it continues with

The flag WaitForFirstData specifies if the SW-C expects the first message after startup or after a timeout error. This flag should be set by the SW-C if the SW-C expects the first message e.g. after startup or after reinitialization due to error handling. This flag is allowed to be reset by the E2E\_P02Check() function only. The reception of the first message is a special event because no plausibility checks against previously received

If the flag WaitForFirstData is set by the SW-C, E2E\_P02Check() does not evaluate the Counter of Data and returns with Status E2E\_P02STATUS\_INITIAL. However, if the flag WaitForFirstData is reset (the SW-C does not expect the first message) the

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02Check() function evaluates the value of the Counter in Data.

DeltaCounter = DeltaCounter + 16

the correctness of the CRC, the following actions are performed:

Data[2], ... Data[Config->DataLength/8-1], Data ID

CalculatedCRC with the value of CRC stored in Data.

Data.

further evaluation steps.

messages is performed.

39 of 140

0 ?

[FALSE]

(sint8) DeltaCounter <

For messages with a received Counter value within a valid range, the E2E\_P02Check() function returns either with E2E\_P02STATUS\_OK or E2E\_P02STATUS\_OKSOMELOST. In LostData, the number of missing messages

For messages with a received Counter value outside of a valid range, E2E\_P02Check() returns with one of the following states: E2E\_P02STATUS\_WRONGSEQUENCE or

**[PRS\_E2E\_00135]** d In E2E Profile 2, the local variable DeltaCounter shall be calculated by subtracting LastValidCounter from Counter in Data, considering an overflow

**[PRS\_E2E\_00136]** dIn E2E Profile 2, MaxDeltaCounter shall specify the maximum allowed difference between two Counter values of two consecutively received valid

**[PRS\_E2E\_00137]** d In E2E Profile 2, MaxDeltaCounter shall be incremented by 1 every time the E2E\_P02Check() function is called, up to the maximum value of 15

<span id="page-39-3"></span>**[PRS\_E2E\_00138]** d In E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_NONEWDATA if the attribute NewDataAvailable is FALSE. c

<span id="page-39-4"></span>**[PRS\_E2E\_00139]** d In E2E Profile 2, the E2E\_P02Check() function shall determine the specific Data ID from DataIDList using the Counter of the received Data as index.

**[PRS\_E2E\_00140]** d In E2E Profile 2, the E2E\_P02Check() function shall calculate CalculatedCRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data

<span id="page-39-6"></span>**[PRS\_E2E\_00141]** d In E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_WRONGCRC if the calculated CalculatedCRC value differs from

**[PRS\_E2E\_00142]** d In E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_INITIAL if the flag WaitForFirstData is TRUE. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-39-8"></span>**[PRS\_E2E\_00143]** d In E2E Profile 2, the E2E\_P02Check() function shall clear the flag WaitForFirstData if it returns with Status E2E\_P02STATUS\_INITIAL. c

For the first message after start up no plausibility check of the Counter is possible. Thus, at least a minimum number of messages need to be received in order to perform a check of the Counter values and in order to guarantee that at least one correct

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

buffer (Data) extended with the determined Data ID. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

since the most recently received valid message is provided to the SW-C.

<span id="page-39-1"></span>Details on the calculation of DeltaCounter are depicted in Figure 7-12.

<span id="page-39-0"></span>E2E\_P02STATUS\_REPEATED.

<span id="page-39-2"></span>messages. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

(0xF). c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-39-5"></span>c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-39-7"></span>c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

*[\(RS\\_E2E\\_08528\)](#page-13-1)*

40 of 140

<span id="page-39-9"></span>message was received.

the value of the CRC in Data.

due to the range of values [0...15]. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

**[PRS\_E2E\_00145]** d The E2E\_P02Check() function shall

• re-initialize SyncCounter with SyncCounterInit

E2E\_P02STATUS\_OK if the following conditions are true:

Config –> MaxNoNewOrRepeatedData); and

<span id="page-40-2"></span>**[PRS\_E2E\_00298]** d The E2E\_P02Check() function shall

• re-initialize SyncCounter with SyncCounterInit; and

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

<span id="page-40-3"></span>**[PRS\_E2E\_00299]** d The E2E\_P02Check() function shall

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

Config MaxNoNewOrRepeatedData); and

• decrement SyncCounter by 1; and

• the SyncCounter exceeds 0.

• the calculated DeltaCounter equals 1; and

• the SyncCounter equals 0.

<span id="page-40-0"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-40-1"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

RepeatedData)

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

41 of 140

• set Status to E2E\_P02STATUS\_WRONGSEQUENCE; and

if the calculated value of DeltaCounter exceeds the value of MaxDeltaCounter. c

**[PRS\_E2E\_00146]** d The E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_REPEATED if the calculated DeltaCounter equals 0. c

**[PRS\_E2E\_00147]** d The E2E\_P02Check() function shall set Status to

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State –> NoNewOrRepeatedDataCounter <=

• set Status to E2E\_P02STATUS\_SYNC; if the following conditions are true:

• set Status to E2E\_P02STATUS\_SYNC if the following conditions are true:

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State NoNewOrRepeatedDataCounter =/<

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

• the value of the NoNewOrRepeatedDataCounter exceeds MaxNoNewOrRepeatedData. (i.e. State NoNewOrRepeatedDataCounter > Config MaxNoNewOr-

<span id="page-41-0"></span>**[PRS\_E2E\_00148]** d The E2E\_P02Check() function shall set Status to

• the calculated DeltaCounter is greater-than 1 but less-than or equal to MaxDelta-

• the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOr-RepeatedData (i.e. State NoNewOrRepeatedDataCounter =/< Config

<span id="page-41-1"></span>**[PRS\_E2E\_00149]** d The E2E\_P02Check() function shall set the value LostData to (DeltaCounter - 1) if the calculated DeltaCounter is greater-than 1 but less-than or

<span id="page-41-2"></span>**[PRS\_E2E\_00150]** d The E2E\_P02Check() function shall r-initialize MaxDeltaCounter

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

<span id="page-41-3"></span>**[PRS\_E2E\_00151]** d The E2E\_P02Check() function shall set LastValidCounter to

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

<span id="page-41-4"></span>**[PRS\_E2E\_00300]** d The E2E\_P02Check() function shall reset the NoNewOrRe-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02STATUS\_OKSOMELOST if the following conditions are true:

Counter (i.e. 1 < DeltaCounter =/< MaxDeltaCounter); and

with MaxDeltaCounterInit if it returns one of the following Status:

MaxNoNewOrRepeatedData); and

equal to MaxDeltaCounter. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

• E2E\_P02STATUS\_OKSOMELOST; or

Counter of Data if it returns one of the following Status:

peatedDataCounter to 0 if it returns one of the following status:

• E2E\_P02STATUS\_OKSOMELOST; or

• the SyncCounter equals 0.

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_INITIAL; or

• E2E\_P02STATUS\_SYNC; or

0 (i.e. SyncCounter > 0).

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_INITIAL; or

• E2E\_P02STATUS\_SYNC; or

0 (i.e. SyncCounter > 0).

• E2E\_P02STATUS\_OK; or

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

> 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

• E2E\_P02STATUS\_OKSOMELOST; or

• E2E\_P02STATUS\_WRONGSEQUENCE

<span id="page-42-1"></span>**[PRS\_E2E\_00301]** d The E2E\_P02Check() function shall increment NoNewOrRepeatedDataCounter by 1 if it returns the Status E2E\_P02STATUS\_NONEWDATA or E2E\_P02STATUS\_REPEATED up to the maximum value of Counter (i.e. 15 or 0xF). c

DataIDList 0x01, 0x02, 0x03, 0x04,

**Table 6.15: E2E Profile 2 protocol example configuration**

**Table 6.16: E2E Profile 2 example state initialization**

Result data of E2E\_P02Protect() with data equals all zeros (0x00), counter starting with 1 (note: first used counter is 1, although counter field is initialized with 0, as counter is

 0x02 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x03 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x04 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x05 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 5

— AUTOSAR CONFIDENTIAL —

**0 1 2 3 4 5 6 7**

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P02ConfigType field Value** DataLength 64

MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P02ProtectStateType field Value** Counter 0

**Counter DataID Byte**

• E2E\_P02STATUS\_SYNC; or

<span id="page-42-0"></span>**6.4.3 E2E Profile 2 Protocol Examples**

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

*[\(RS\\_E2E\\_08528\)](#page-13-1)*

incremented before usage):

4

 0x06 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x07 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x08 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 0x09 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x0a 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x0c 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 0x0e 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x0f 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x10 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 0x01 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.17: E2E Profile 2 example protect result**

<span id="page-43-1"></span>**[PRS\_E2E\_00372]** d Profile 4 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Ta-](#page-43-2)

CRC 32 bits, polynomial in normal form 0x1F4ACFB13, provided by CRC library.

**Table 6.18: E2E Profile 4 mechanisms**

— AUTOSAR CONFIDENTIAL —

**0 1 2 3 4 5 6 7**

*Data*

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCPIP.

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Counter DataID Byte**

*CRC 4 bit*

<span id="page-43-0"></span>**6.5 Specification of E2E Profile 4**

<span id="page-43-2"></span>**Control field Description**

Counter 16-bits.

*Data + 4 bit Counter*

[ble](#page-43-2) [6.18\)](#page-43-2). c*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1) [RS\\_E2E\\_08533\)](#page-14-2)*

Data ID 32-bits, unique system-wide.

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

44 of 140

Length 16 bits, to support dynamic-size data.

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

Masquerading Data ID, CRC

Blocking access to a communication channel Counter (loss or timeout)

The header of the E2E Profile 4 has one fixed layout, as follows:

1. Big Endian (most significant byte fist) - imposed by profile

E2E header fields (e.g. E2E Counter) are encoded as:

the offset of the entire E2E header.

45 of 140

**Table 6.19: Detectable communication faults using Profile 4**

For details of CRC computation, the usage of start values and XOR values see CRC

In the E2E Profile 4, the user data layout (of the data to be protected) is not constrained by E2E Profile 4 - there is only a requirement that the length of data to be protected is

**Figure 6.14: E2E Profile 4 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

For example, the 16 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 7 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

The header can be placed at a specific location in the protected data, by configuring

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

2. LSB Fist (least significant bit within byte first) - imposed by TCPIP bus

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

Supervision [7]

<span id="page-44-0"></span>**6.5.1 Data Layout**

multiple of 1 byte.

<span id="page-44-2"></span>**6.5.1.2 Header layout**

<span id="page-44-1"></span>**6.5.1.1 User data layout**

subset of the receivers

In E2E Profile 4, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-45-3"></span>**[PRS\_E2E\_00478]** dIn E2E Profile 4, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF'FF), then it shall restart with 0 for the next send request. c

Note: This specification was previously falsely identified as PRS\_E2EProtocol\_00324.

Note that the counter value 0xFF'FF is not reseved as a special invalid value, but it is

In E2E Profile 4, on the receiver side, by evaluating the counter of received data against

a. no new data has arrived since last invocation of E2E Supervision check func-

2. OK: a. counter is incremented by one (i.e. no data lost), b. counter is incremented

3. Wrong sequence: a. counter is incremented more than allowed (i.e. too many

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

**[PRS\_E2E\_00326]** d In the E2E Profile 4, the Data ID shall be explicitly transmitted,

<span id="page-45-4"></span>**[PRS\_E2E\_UC\_00327]** d In the E2E profile 4, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

i.e. it shall be the part of the transmitted E2E header. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

more than by one, but still within allowed limits (i.e. some data lost),

the counter of previously received data, the following is detected:

<span id="page-45-0"></span>**6.5.2 Counter**

*[\(RS\\_E2E\\_08539\)](#page-15-1)*

1. Repetition:

data lost).

<span id="page-45-1"></span>**6.5.3 Data ID**

<span id="page-45-2"></span>element.

46 of 140

sequence counter check.

following document sections.

different data). c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

used as a normal counter value.

tion, b. the data is repeated

expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting I-PDUs (i.e. invocation from COM), the receiver COM expects at a reception only a specific I-PDU, which is checked by

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

E2E Profile 4 uses a 32-bit CRC, to ensure a high detection rate and high Hamming

**[PRS\_E2E\_00329]** dE2E Profile 4 shall use the Crc\_CalculateCRC32P4 () function of the SWS CRC Supervision for calculating the CRC. c*[\(RS\\_E2E\\_08528,](#page-13-1)*

Note: The CRC used by E2E Profile 4 is different from the CRCs used by FlexRay, CAN and TCP/IP. It is also provided by different software modules (FlexRay, CAN and TCP/IP stack CRCs/checksums are provided by hardware support in Communication

**[PRS\_E2E\_00330]** d In E2E Profile 4, the CRC shall be calculated over the entire E2E

The previously mentioned mechanisms (CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively I-PDUs, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-46-5"></span>Controllers or by communication stack software, but not by CRC Supervision).

header (excluding the CRC bytes) and over the user data. c*[\(RS\\_E2E\\_08536\)](#page-15-0)*

receiver can detect loss of communication and timeouts.

The E2E Profile 4 variants are specified in TPS System Specification.

includes user data + E2E Header (CRC + Counter + Length + DataID).

ID.

<span id="page-46-0"></span>**6.5.4 Length**

<span id="page-46-1"></span>**6.5.5 CRC**

<span id="page-46-4"></span>Distance.

*[RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-46-2"></span>**6.5.6 Timeout detection**

<span id="page-46-3"></span>**6.5.7 E2E Profile 4 variants**

47 of 140

E2E Supervision using Data ID.

<span id="page-47-0"></span>**6.5.8 E2E\_P04Protect**

<span id="page-47-1"></span>diagrams in this section.

return

48 of 140

E2E\_E\_INPUTERR\_NULL

as shown in [Figure](#page-47-3) [6.15.](#page-47-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

The function E2E\_P04Protect() performs the steps as specified by the following eight

**[PRS\_E2E\_00362]** d The function E2E\_P04Protect() shall have the overall behavior

Write DataID

Compute CRC

Write CRC

Increment Counter

E2E\_P04Protect() shall behave as shown in [Figure](#page-48-3) [6.16.](#page-48-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-47-3"></span>return E2E\_E\_OK

**Figure 6.15: E2E Profile 4 Protect**

<span id="page-47-2"></span>**[PRS\_E2E\_00363]** d The step "Verify inputs of the protect function" in

— AUTOSAR CONFIDENTIAL —

return E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Write Counter

Write Length

Compute offset

Verify inputs of the protect function

[input ok]

E2E\_P04Protect(Config, State, Data, Length)

[wrong input]

wrong input

[FALSE]

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

E2E\_P04Protect()

[FALSE]

<span id="page-48-3"></span>null input

<span id="page-48-1"></span>49 of 140

(Config != NULL) && (State != NULL) && (Data != NULL)

E2E\_P04Protect()

E2E\_P04Check()

E2E\_P04Protect()

input ok

**Figure 6.16: E2E Profile 4 Protect step "Verify inputs of the protect function"**

<span id="page-48-2"></span>**[PRS\_E2E\_00376]** dThe step "Compute offset" in E2E\_P04Protect() and E2E\_P04Check() shall behave as shown in [Figure](#page-48-4) [6.17.](#page-48-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-48-4"></span>**Figure 6.17: E2E Profile 4 Protect step "Compute offset"**

<span id="page-48-0"></span>**[PRS\_E2E\_00364]** d The step "Write Length" in E2E\_P04Protect() shall behave as shown in [Figure](#page-48-5) [6.18.](#page-48-5) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-48-5"></span>Copy 2-byte Length on bytes Data[Offset...Offset+1] in Big Endian order

**Figure 6.18: E2E Profile 4 Protect step "Write Length"**

— AUTOSAR CONFIDENTIAL —

Offset = Config->Offset / 8

-

 - 

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[TRUE]

[TRUE]

**[PRS\_E2E\_00365]** d The step "Write Counter" in E2E\_P04Protect() shall behave as shown in [Figure](#page-49-2) [6.19.](#page-49-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-49-2"></span>**Figure 6.19: E2E Profile 4 Protect step "Write Counter"**

<span id="page-49-0"></span>**[PRS\_E2E\_00366]** d The step "Write DataID" in E2E\_P04Protect() shall behave as shown in [Figure](#page-49-3) [6.20.](#page-49-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-49-3"></span><span id="page-49-1"></span>**Figure 6.20: E2E Profile 4 Protect step "Write DataID"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P04Protect()

E2E\_P04Protect()

50 of 140

Copy 2-byte State->Counter on bytes Data[Offset+2...Offset+3] in Big Endian order

> Copy 4-byte Config->DataID to bytes Data[Offset+4...Offset+7] in Big Endian order

**[PRS\_E2E\_00367]** d The step "Compute CRC" in E2E\_P04Protect() and in E2E\_P04Check() shall behave as shown in [Figure](#page-50-2) [6.21.](#page-50-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Offset + 12 < Length

-

--

  -

 ' '

Copy 4-byte local variable CRC on bytes Data[Offset+8...Offset +11] using big Endian order

 !"-

 

<span id="page-50-2"></span>**Figure 6.21: E2E Profile 4 Protect and Check step "Compute CRC"**

<span id="page-50-0"></span>**[PRS\_E2E\_00368]** d The step "Write CRC"in E2E\_P04Protect() shall behave as shown in [Figure](#page-50-3) [6.22.](#page-50-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-50-3"></span><span id="page-50-1"></span>**Figure 6.22: E2E Profile 4 Protect step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

• -

 -

 

 

# \$ % \$ &#

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

•  -

 -

 

 -

 -

-

  -

-

 -

 -

 

 

 

 

 

 

 \$ '

ComputedCRC = Crc\_CalculateCRC32P4(Crc\_DataPtr: &Data [offset+12], Crc\_Length: Length-Offset-12, Crc\_StartValue32: ComputedCRC, Crc\_IsFirstCall: FALSE)

[true] [false]

E2E\_P04Protect()

uint32 ComputedCRC = Crc\_CalculateCRC32P4(Crc\_DataPtr: &Data[0], Crc\_Length: Offset+8, Crc\_StartValue32: 0xFF'FF'FF'FF, Crc\_IsFirstCall: TRUE)

E2E\_P04Protect()

E2E\_P04Check()

-

-

 

 

 

**[PRS\_E2E\_00369]** d The step "Increment Counter" in E2E\_P04Protect() shall behave as shown in [Figure](#page-51-2) [6.23.](#page-51-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

State->Counter++

<span id="page-51-2"></span>**Figure 6.23: E2E Profile 4 Protect step "Increment Counter"**

The function E2E\_P04Check performs the actions as as specified by the following seven diagrams in this section and according to diagram PRS\_E2EProtocol\_00367.

<span id="page-51-1"></span>**[PRS\_E2E\_00355]** dThe function E2E\_P04Check() shall have the overall behavior as shown in [Figure](#page-51-3) [6.24.](#page-51-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

NewDataAvailable == TRUE

Read DataID

Read CRC

Compute CRC

Do checks

return E2E\_E\_INPUTERR\_NULL

52 of 140

<span id="page-51-3"></span>return E2E\_E\_OK

**Figure 6.24: E2E Profile Check**

— AUTOSAR CONFIDENTIAL —

return E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Read Length

Compute offset

[TRUE]

Verify inputs of the check function

Read Counter

E2E\_P04Check(Config, State, Data, Length)

[input ok] [wrong input]

E2E\_P04Protect()

<span id="page-51-0"></span>**6.5.9 E2E\_P04Check**

[null input]

[FALSE]

[FALSE]

[FALSE]

input ok wrong input

-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

 

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

 

 

<span id="page-52-0"></span>**[PRS\_E2E\_00356]** d The step "Verify inputs of the check function" in E2E\_P04Check() shall behave as shown in [Figure](#page-52-3) [6.25.](#page-52-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Data != NULL

NewDataAvailable = FALSE

NewDataAvailable = TRUE

<span id="page-52-3"></span>**Figure 6.25: E2E Profile Check step 'Verify inputs of the check function"**

<span id="page-52-1"></span>**[PRS\_E2E\_00357]** d The step "Read Length" in E2E\_P04Check() shall behave as shown in [Figure](#page-52-4) [6.26.](#page-52-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Copy bytes Data[Offset...Offset+1] in Big Endian order to uint16 local variable ReceivedLength

<span id="page-52-4"></span>**Figure 6.26: E2E Profile Check step "Read Length"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

[TRUE]

- -

-

 

(Config != NULL) && (State != NULL)

 -

E2E\_P04Check()

[FALSE]

null input

<span id="page-52-2"></span>53 of 140

 

- -

-- 

[FALSE]

 

 -

 \$%

 

 

- -

-

E2E\_P04Check()

 -

 

 

 

!

 

"# 

 

 

 

[TRUE]

[TRUE]

**[PRS\_E2E\_00358]** d The step "Read Counter" in E2E\_P04Check() shall behave as shown in [Figure](#page-53-2) [6.27.](#page-53-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-53-2"></span>**Figure 6.27: E2E Profile Check step "Read Counter"**

<span id="page-53-0"></span>**[PRS\_E2E\_00359]** d The step "Read DataID" in E2E\_P04Check() shall behave as shown in [Figure](#page-53-3) [6.28.](#page-53-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-53-3"></span><span id="page-53-1"></span>**Figure 6.28: E2E Profile Check step "Read DataID"**

— AUTOSAR CONFIDENTIAL —

E2E\_P04Check()

E2E\_P04Check()

54 of 140

Copy bytes Data[Offset+2...Offset+3] in Big Endian order on uint16 local variable ReceivedCounter

> Copy bytes Data[Offset+4...Offset+7] in Big Endian order on uint32 local variable ReceivedDataID

**[PRS\_E2E\_00360]** d The step "Read CRC" in E2E\_P04Check() shall behave as shown in [Figure](#page-54-1) [6.29.](#page-54-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-54-1"></span>**Figure 6.29: E2E Profile Check step "Read CRC"**

<span id="page-54-0"></span>**[PRS\_E2E\_00361]** d The step "Do Checks" in E2E\_P04Check() shall behave as shown in [Figure](#page-54-2) [6.30.](#page-54-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-54-2"></span>**Figure 6.30: E2E Profile 4 Check step "Do Checks"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P04Check()

55 of 140

Copy bytes Data[Offset+8...Offset+11] using big Endian order on 4-byte local variable ReceivedCRC

<span id="page-55-0"></span>**6.5.10 E2E Profile 4 Protocol Examples**

actual data bytes), offset = 0, counter = 0:

to be different:

56 of 140

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.20: E2E Profile 4 protocol example configuration**

**Table 6.21: E2E Profile 4 example state initialization**

Result data of E2E\_P04Protect() with short data length (length 16 bytes, means 4

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x10 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x34 0xea 0x4b 0xff 0x00 0x00 0x00 0x00

**Table 6.22: E2E Profile 4 example short**

Result data of E2E\_P04Protect() with minimum data length (4 data bytes), offset = 64

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x18 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0xe2 0x4d 0x10 0xfa 0x00 0x00 0x00 0x00 5

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P04ConfigType field Value**

**E2E\_P04ProtectStateType field Value** Counter 0

**Field** *Length Counter DataID*

**Field** *CRC Data*

**Field** *Length Counter DataID*

(as with SOME/IP header use case), datalength = 24, counter = 0:

**Field** *Data (upper header)*

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 96 MaxDataLength 32768 MaxDeltaCounter 1

4

**Table 6.23: E2E Profile 4 example short with SOME/IP use case**

<span id="page-56-1"></span>**[PRS\_E2E\_00394]** d Profile 5 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Table](#page-56-2) [6.24\)](#page-56-2). c

CRC 16 bits, polynomial in normal form 0x1021 (Autosar notation), provided by CRC library. (explicitly sent)

**Table 6.24: E2E Profile 5 mechanisms**

CRC (to detect corruption at any of receivers)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter (loss on specific receivers)

Data ID 16 bits, unique system-wide. (implicitly sent)E2E

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

**Table 6.25: Detectable communication faults using Profile 5**

For details of CRC computation, the usage of start values and XOR values see CRC

— AUTOSAR CONFIDENTIAL —

**Field** *CRC Data*

<span id="page-56-0"></span>**6.6 Specification of E2E Profile 5**

**Control field Description**

<span id="page-56-2"></span>*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1) [RS\\_E2E\\_08533\)](#page-14-2)*

Counter 8 bits. (explicitly sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Masquerading Data ID, CRC

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

Supervision [7].

57 of 140

subset of the receivers

<span id="page-57-0"></span>**6.6.1 Data Layout**

multiple of 1 byte.

<span id="page-57-3"></span>**6.6.2 Counter**

used as a normal counter value.

b. the data is repeated

1. Repetition:

tion,

2. OK:

58 of 140

<span id="page-57-2"></span>**6.6.1.2 Header layout**

<span id="page-57-1"></span>**6.6.1.1 User data layout**

In the E2E Profile 5, the user data layout (of the data to be protected) is not constrained by E2E Profile 5 - there is only a requirement, that the length of data to be protected is

**Figure 6.31: E2E Profile 5 header**

The bit numbering shown above represents the order in which bits are transmitted. The

1. Little Endian (least significant byte fist) applicable for both implicit and explicit

2. MSB Fist (most significant bit within byte first) - imposed by FlexrayCAN bus.

In E2E Profile 5, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-57-4"></span>**[PRS\_E2E\_00397]** d In E2E Profile 5, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then it shall restart with 0 for the next send request. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Note that the counter value 0xFF is not reserved as a special invalid value, but it is

In E2E Profile 5, on the receiver side, by evaluating the counter of received data against

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

a. no new data has arrived since last invocation of E2E Supervision check func-

the counter of previously received data, the following is detected:

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

The header of the E2E Profile 5 has one fixed layout, as follows:

header fields - imposed by profile

a. counter is incremented by one (i.e. no data lost),

some data lost),

sequence counter check.

<span id="page-58-0"></span>**6.6.3 Data ID**

<span id="page-58-4"></span>element.

ID.

<span id="page-58-1"></span>**6.6.4 Length**

<span id="page-58-2"></span>**6.6.5 CRC**

59 of 140

<span id="page-58-3"></span>Hamming Distance.

following document sections.

different data). c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E Supervision using Data ID.

In Profile 5 there is no explicit transmission of the length.

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

**[PRS\_E2E\_00399]** d In the E2E Profile 5, the Data ID shall be implicitly transmitted, by adding the Data ID after the user data in the CRC calculation. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

**[PRS\_E2E\_UC\_00463]** d In the E2E profile 5, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting I-PDUs (i.e. invocation from COM), the receiver COM expects at a reception only a specific I-PDU, which is checked by

E2E Profile 5 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-58-5"></span>The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 6).

**[PRS\_E2E\_00400]** d E2E Profile 5 shall use the Crc\_CalculateCRC16() function of the SWS CRC Supervision for calculating the CRC (Polynomial: 0x1021; Autosar nota-

<span id="page-59-2"></span>**[PRS\_E2E\_00401]** d In E2E Profile 5, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended at the end with

The previously mentioned mechanisms (for Profile 5: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively I-PDUs, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == FALSE means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P05STATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions repre-

The function E2E\_P05Protect() performs the steps as specified by the following six

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

sent an unavailability of valid data that was updated since the previous cycle.

tion). c*[\(RS\\_E2E\\_08528,](#page-13-1) [RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-59-0"></span>**6.6.6 Timeout detection**

<span id="page-59-1"></span>**6.6.7 E2E\_P05Protect**

<span id="page-59-3"></span>diagrams in this section.

60 of 140

the Data ID. c*[\(RS\\_E2E\\_08539,](#page-15-1) [RS\\_E2E\\_08536\)](#page-15-0)*

receiver can detect loss of communication and timeouts.

**[PRS\_E2E\_00403]** d The function E2E\_P05Protect() shall have the overall behavior as shown in [Figure](#page-60-2) [6.32.](#page-60-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Write Counter

Compute offset

Verify inputs of the protect function

[input ok]

Compute CRC

Write CRC

Increment Counter

E2E\_E\_INPUTERR\_NULL

E2E\_P05Protect()

<span id="page-60-3"></span>no input

61 of 140

[FALSE]

<span id="page-60-2"></span>return E2E\_E\_OK

return return E2E\_E\_INPUTERR\_WRONG

**Figure 6.32: E2E Profile 5 Protect**

<span id="page-60-0"></span>**[PRS\_E2E\_00404]** dThe step "Verify inputs of the protect function" in E2E\_P05Protect() shall behave as shown in [Figure](#page-60-3) [6.33.](#page-60-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Length == Config->DataLength/8

<span id="page-60-1"></span>**Figure 6.33: E2E Profile 5 Protect step "Verify inputs of the protect function"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

(Config != NULL) && (State != NULL) && (Data != NULL)

input ok wrong input

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[FALSE] [TRUE]

E2E\_P05Protect(Config, State, Data, Length)

[wrong input]

**[PRS\_E2E\_00469]** d The step "Compute offset" in E2E\_P05Protect() and E2E\_P05Check() shall behave as shown in [Figure](#page-61-2) [6.34.](#page-61-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-61-2"></span>**Figure 6.34: E2E Profile 5 Protect step "Compute offset"**

<span id="page-61-0"></span>**[PRS\_E2E\_00405]** d The step "Write Counter" in E2E\_P05Protect() shall behave as shown in [Figure](#page-61-3) [6.35.](#page-61-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Copy 1-byte State->Counter on byte Data[Offset+2] in Little Endian order

<span id="page-61-3"></span><span id="page-61-1"></span>**Figure 6.35: E2E Profile 5 Protect step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Offset = Config->Offset / 8

-

 - 

 

E2E\_P05Protect()

E2E\_P05Check()

62 of 140

E2E\_P05Protect()

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

**[PRS\_E2E\_00406]** d The step "Compute CRC" in E2E\_P05Protect() and in E2E\_P05Check shall behave as shown in [Figure](#page-62-2) [6.36.](#page-62-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Config->Offset > 0

[TRUE] [FALSE]

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-62-2"></span>ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.36: E2E Profile 5 Protect and Check step "Compute CRC"**

<span id="page-62-0"></span>**[PRS\_E2E\_00407]** d The step "Write CRC" in E2E\_P05Protect() shall behave as shown in [Figure](#page-62-3) [6.37.](#page-62-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E\_P05Protect()

Copy 2-byte local variable CRC on bytes Data[Offset+0...Offset+1] using Little Endian order

<span id="page-62-3"></span>**Figure 6.37: E2E Profile 5 Protect step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P05Check()

<span id="page-62-1"></span>63 of 140

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P05Protect()

**[PRS\_E2E\_00409]** d The step "Increment Counter" in E2E\_P05Protect() shall behave as shown in [Figure](#page-63-3) [6.38.](#page-63-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

**Figure 6.38: E2E Profile 5 Protect step "Increment Counter"**

The function E2E\_P05Check performs the actions as specified by the following six

**[PRS\_E2E\_00411]** d The function E2E\_P05Check() shall have the overall behavior as shown in [Figure](#page-63-4) [6.39.](#page-63-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> Verify inputs of the check function

> > [input ok]

[null input] [wrong input]

NewDataAvailable == TRUE

Read Counter

Compute offset

[TRUE]

Read CRC

Compute CRC

Do checks

**Figure 6.39: E2E Profile 5 Check**

— AUTOSAR CONFIDENTIAL —

<span id="page-63-4"></span>return E2E\_E\_OK

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

-

E2E\_P05Check(Config, State, Data, Length)

-

 

 

 

<span id="page-63-3"></span>State->Counter++

E2E\_P05Protect()

<span id="page-63-0"></span>**6.6.8 E2E\_P05Check**

<span id="page-63-1"></span>diagrams in this section.

return

<span id="page-63-2"></span>64 of 140

E2E\_E\_INPUTERR\_NULL

[FALSE]

wrong input

[FALSE]

[FALSE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00412]** d The step "Verify inputs of the check function" in E2E\_P05Check() shall behave as shown in [Figure](#page-64-2) [6.40.](#page-64-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> NewDataAvailable = FALSE

> > [TRUE]

[TRUE]

<span id="page-64-2"></span>input ok

**Figure 6.40**

<span id="page-64-0"></span>**[PRS\_E2E\_00413]** d The step "Read Counter" in E2E\_P05Check() shall behave as shown in [Figure](#page-64-3) [6.41.](#page-64-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> Copy byte Data[Offset+2] in Little Endian order on uint8 local variable ReceivedCounter

<span id="page-64-3"></span>**Figure 6.41: E2E Profile 5 Check step "Read Counter"**

— AUTOSAR CONFIDENTIAL —

NewDataAvailable = TRUE

[TRUE]

[TRUE]

(Config != NULL) && (State != NULL)

Length == Config->DataLength/8

Data != NULL

  -

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

E2E\_P05Check()

- - - 

[FALSE]

null input

<span id="page-64-1"></span>65 of 140

 

E2E\_P05Check()

[FALSE]

 

**[PRS\_E2E\_00414]** d The step "Read CRC" in E2E\_P05Check() shall behave as shown in [Figure](#page-65-2) [6.42.](#page-65-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E\_P05Check()

Copy bytes Data[Offset+0...Offset+1] using Little Endian order on 2-byte local variable ReceivedCRC

<span id="page-65-2"></span>**Figure 6.42: E2E Profile 5 Check step "Read CRC"**

<span id="page-65-1"></span>**[PRS\_E2E\_00416]** d The step "Do Checks' in E2E\_P05Check() shall behave as shown in [Figure](#page-65-3) [6.43.](#page-65-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-65-3"></span>**Figure 6.43: E2E Profile 5 Check step "Do Checks"**

The default configuration assumed for the following examples, if not otherwise stated

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-65-0"></span>**6.6.9 E2E Profile 5 Protocol Examples**

to be different:

**E2E\_P05ConfigType field Value** DataID 0x1234 Offset 0x0000 DataLength 24 MaxDeltaCounter 1

**E2E\_P05ProtectStateType field Value** Counter 0

**Field** *CRC Counter Data*

**Field** *CRC Counter Data*

[ble](#page-66-2) [6.30\)](#page-66-2). c*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1) [RS\\_E2E\\_08533\)](#page-14-2)*

**Field** *Data (upper header)*

<span id="page-66-0"></span>**6.7 Specification of E2E Profile 6**

<span id="page-66-2"></span>**Control field Description**

67 of 140

Counter 8-bits. (explicitly sent)

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

data bytes), offset = 0, counter = 0:

**Table 6.26: E2E Profile 5 protocol example configuration**

**Table 6.27: E2E Profile 5 example state initialization**

Result data of E2E\_P05Protect() with short data length (length 8 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x01c 0xca 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.28: E2E Profile 5 example short**

Result data of E2E\_P05Protect() with short data length (length 16 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x28 0x91 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.29: E2E Profile 5 example short with SOME/IP use case**

<span id="page-66-1"></span>**[PRS\_E2E\_00479]** d Profile 6 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Ta-](#page-66-2)

Length 16 bits, to support dynamic-size data. (explicitly sent)

— AUTOSAR CONFIDENTIAL —

CRC 16-bits, polynomial in normal form 0x1021 (Autosar nota-

**Table 6.30: E2E Profile 6 mechanisms**

Data ID 16-bits, unique system-wide. (implicitly sent)

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

The header of the E2E Profile 6 has one fixed layout, as follows:

**Table 6.31: Detectable communication faults using Profile 6**

For details of CRC computation, the usage of start values and XOR values see CRC

In the E2E Profile 6, the user data layout (of the data to be protected) is not constrained by E2E Profile 6 - there is only a requirement that the length of data to be protected is

**Figure 6.44: E2E Profile 6 header**

— AUTOSAR CONFIDENTIAL —

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

Supervision [7].

<span id="page-67-0"></span>**6.7.1 Data Layout**

multiple of 1 byte.

68 of 140

<span id="page-67-2"></span>**6.7.1.2 Header layout**

<span id="page-67-1"></span>**6.7.1.1 User data layout**

subset of the receivers

Masquerading Data ID, CRC

tion), provided by CRC library. (explicitly sent)

CRC (to detect corruption at any of receivers)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter (loss on specific receivers)

The bit numbering shown above represents the order in which bits are transmitted. The

1. Big Endian (most significant byte fist), applicable for both implicit and explicit

In E2E Profile 6, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-68-2"></span>**[PRS\_E2E\_00417]** d In E2E Profile 6, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then it shall restart with 0 for the next send request. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Note that the counter value 0xFF is not reserved as a special invalid value, but it is

In E2E Profile 6, on the receiver side, by evaluating the counter of received data against

a. no new data has arrived since last invocation of E2E Supervision check func-

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

the counter of previously received data, the following is detected:

a. counter is incremented by one (i.e. no data lost),

2. LSB Fist (least significant bit within byte first) - imposed by TCP/IP bus

E2E header fields (e.g. E2E Counter) are encoded as:

header fields - imposed by profile

<span id="page-68-0"></span>**6.7.2 Counter**

used as a normal counter value.

b. the data is repeated

some data lost),

sequence counter check.

<span id="page-68-1"></span>**6.7.3 Data ID**

<span id="page-68-3"></span>element.

69 of 140

following document sections.

1. Repetition:

tion,

2. OK:

**[PRS\_E2E\_00419]** dIn the E2E Profile 6, the Data ID shall be implicitly transmitted, by adding the Data ID after the user data in the CRC calculation. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

**[PRS\_E2E\_UC\_00464]** d In the E2E profile 6, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting I-PDUs (i.e. invocation from COM), the receiver COM expects at a reception only a specific I-PDU, which is checked by

In Profile 6 the length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. In Profile 6 there is a explicit transmission of the length. The Length includes user data +

E2E Profile 6 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

**[PRS\_E2E\_00420]** d E2E Profile 6 shall use the Crc\_CalculateCRC16() function of the SWS CRC Supervision for calculating the CRC (Polynomial: 0x1021; Autosar nota-

<span id="page-69-4"></span>**[PRS\_E2E\_00421]** d In E2E Profile 6, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended with the Data ID.

The previously mentioned mechanisms (for Profile 6: CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively I-PDUs, but instead if the receiver reads the currently

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-69-5"></span>The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 5).

different data). c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E Supervision using Data ID.

E2E Header (CRC + Counter + Length).

tion). c*[\(RS\\_E2E\\_08528,](#page-13-1) [RS\\_E2E\\_08539\)](#page-15-1)*

c*[\(RS\\_E2E\\_08539,](#page-15-1) [RS\\_E2E\\_08536\)](#page-15-0)*

<span id="page-69-2"></span>**6.7.6 Timeout detection**

ID.

<span id="page-69-0"></span>**6.7.4 Length**

<span id="page-69-1"></span>**6.7.5 CRC**

70 of 140

<span id="page-69-3"></span>Hamming Distance.

available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == FALSE means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P06STATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions repre-

The function E2E\_P06Protect() performs the steps as specified by the following seven

<span id="page-70-1"></span>**[PRS\_E2E\_00423]** d The function E2E\_P06Protect() shall have the overall behavior as shown in [Figure](#page-70-3) [6.45.](#page-70-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Data, Length)

Write Counter

Write Length

Compute offset

Verify inputs of the protect function

[input ok]

Compute CRC

Increment Counter

Write CRC

<span id="page-70-3"></span>return E2E\_E\_OK

**Figure 6.45: E2E Profile 6 Protect**

— AUTOSAR CONFIDENTIAL —

return E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P06Protect(Config, State,

[wrong input]

sent an unavailability of valid data that was updated since the previous cycle.

receiver can detect loss of communication and timeouts.

<span id="page-70-0"></span>**6.7.7 E2E\_P06Protect**

diagrams in this section.

return

71 of 140

<span id="page-70-2"></span>E2E\_E\_INPUTERR\_NULL

[FALSE]

**[PRS\_E2E\_00424]** d The step "Verify inputs of the protect function" in E2E\_P06Protect() shall behave as shown in [Figure](#page-71-3) [6.46.](#page-71-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E\_P06Protect()

<span id="page-71-3"></span>no input

<span id="page-71-1"></span>72 of 140

[FALSE]

(Config != NULL) && (State != NULL) && (Data != NULL)

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

**Figure 6.46: E2E Profile 6 Protect step "Verify inputs of the protect function"**

<span id="page-71-2"></span>**[PRS\_E2E\_00470]** d The step "Compute offset" in E2E\_P06Protect() and E2E\_P06Check() shall behave as shown in [Figure](#page-71-4) [6.47.](#page-71-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-71-4"></span>**Figure 6.47: E2E Profile 6 Protect step "Compute offset"**

<span id="page-71-0"></span>**[PRS\_E2E\_00425]** d The step "Write Length" in E2E\_P06Protect() shall behave as shown in [Figure](#page-71-5) [6.48.](#page-71-5) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-71-5"></span>Copy 2-byte Length on bytes Data[Offset+2...Offset+3] in Big Endian order

**Figure 6.48: E2E Profile 6 Protect step "Write Length"**

— AUTOSAR CONFIDENTIAL —

Offset = Config->Offset / 8

[TRUE]

E2E\_P06Protect()

E2E\_P06Check()

E2E\_P06Protect()

[TRUE]

input ok wrong input

-

 - 

 

**[PRS\_E2E\_00426]** d The step "Write Counter" in E2E\_P06Protect() shall behave as shown in [Figure](#page-72-2) [6.49.](#page-72-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E\_P06Protect()

E2E\_P06Protect()

73 of 140

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

E2E\_P06Check()

Copy 1-byte State->Counter on byte Data[Offset+4] in Big Endian order

<span id="page-72-2"></span>**Figure 6.49: E2E Profile 6 Protect step "Write Counter"**

<span id="page-72-0"></span>**[PRS\_E2E\_00427]** d The step "Compute CRC" in E2E\_P06Protect() and E2E\_P06Check() shall behave as shown in [Figure](#page-72-3) [6.50.](#page-72-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Config->Offset > 0

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-72-3"></span>ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-72-1"></span>**Figure 6.50: E2E Profile 6 Protect and Check step "Compute CRC"**

— AUTOSAR CONFIDENTIAL —

**[PRS\_E2E\_00428]** d The step "Write CRC" in E2E\_P06Protect() shall behave as shown in [Figure](#page-73-3) [6.51.](#page-73-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E\_P06Protect()

Copy 2-byte local variable CRC on bytes Data[Offset+0...Offset +1] using big Endian order

<span id="page-73-3"></span>**Figure 6.51: E2E Profile 6 Protect step "Write CRC"**

<span id="page-73-1"></span>**[PRS\_E2E\_00429]** d The step "Increment Counter" in E2E\_P06Protect() shall behave as shown in [Figure](#page-73-4) [6.52.](#page-73-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

**Figure 6.52: E2E Profile 6 Protect step "Increment Counter"**

The function E2E\_P06Check performs the actions as specified by the following seven

— AUTOSAR CONFIDENTIAL —

-

-

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

<span id="page-73-4"></span>State->Counter++

E2E\_P06Protect()

<span id="page-73-0"></span>**6.7.8 E2E\_P06Check**

<span id="page-73-2"></span>diagrams in this section.

return E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00430]** d The function E2E\_P06Check() shall have the overall behavior as shown in [Figure](#page-74-1) [6.53.](#page-74-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Length)

NewDataAvailable == TRUE

Verify inputs of the check function

[input ok]

Read Length

Compute offset

[TRUE]

Read Counter

Read CRC

Compute CRC

Do checks

return

75 of 140

<span id="page-74-0"></span>E2E\_E\_INPUTERR\_NULL

[FALSE]

<span id="page-74-1"></span>return E2E\_E\_OK

**Figure 6.53: E2E Profile 6 Check**

— AUTOSAR CONFIDENTIAL —

E2E\_P06Check(Config, State, Data,

[wrong input]

[FALSE]

[FALSE]

**[PRS\_E2E\_00431]** d The step "Verify Inputs" in E2E\_P06Check() shall behave as shown in [Figure](#page-75-2) [6.54.](#page-75-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> NewDataAvailable = FALSE

> NewDataAvailable = TRUE

<span id="page-75-2"></span>**Figure 6.54: E2E Profile 6 Check step "Verify Inputs"**

<span id="page-75-0"></span>**[PRS\_E2E\_00432]** d The step "Read Length" in E2E\_P06Check() shall behave as shown in [Figure](#page-75-3) [6.55.](#page-75-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Copy bytes Data[Offset+2...Offset+3] in Big Endian order to uint16 local variable ReceivedLength

<span id="page-75-3"></span>**Figure 6.55: E2E Profile 6 Check step "Read Length"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

[TRUE]

[TRUE]

[TRUE]

- - - 

-

no input

<span id="page-75-1"></span>76 of 140

[FALSE]

   -

"-#\$ %-

-

-

 

  -

 -

  -

E2E\_P06Check()

-

E2E\_P06Check()

[FALSE]

 

(Config != NULL) && (State != NULL)

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

Data != NULL

input ok wrong input

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

((Data != NULL) && (Length != 0)) || ((Data == NULL) && (Length == 0))

  -

!

**[PRS\_E2E\_00433]** d The step "Read Counter" in E2E\_P06Check() shall behave as shown in [Figure](#page-76-2) [6.56.](#page-76-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E\_P06Check()

E2E\_P06Check()

77 of 140

Copy byte Data[Offset+4] in Big Endian order on uint8 local variable ReceivedCounter

<span id="page-76-2"></span>**Figure 6.56: E2E Profile 6 Check step "Read Counter"**

<span id="page-76-0"></span>**[PRS\_E2E\_00434]** d The step "Read CRC" in E2E\_P06Check() shall behave as shown in [Figure](#page-76-3) [6.57.](#page-76-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-76-3"></span><span id="page-76-1"></span>**Figure 6.57: E2E Profile 6 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Copy bytes Data[Offset+0...Offset+1] using big Endian order on 2-byte local variable ReceivedCRC

**[PRS\_E2E\_00436]** d The step "Do Checks" in E2E\_P06Check() shall behave as shown in [Figure](#page-77-1) [6.58.](#page-77-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-77-1"></span>**Figure 6.58: E2E Profile 6 Check step "Do Checks"**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.32: E2E Profile 6 protocol example configuration**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P06ConfigType field Value** DataID 0x1234 Offset 0x0000 MinDataLength 40 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P06ProtectStateType field Value**

<span id="page-77-0"></span>**6.7.9 E2E Profile 6 Protocol Examples**

to be different:

Counter 0

data bytes), offset = 0, counter = 0:

**Table 6.33: E2E Profile 6 example state initialization**

Result data of E2E\_P06Protect() with short data length (length 8 bytes, with 3 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0xb1 0x55 0x00 0x08 0x00 0x00 0x00 0x00

**Table 6.34: E2E Profile 6 example short**

Result data of E2E\_P06Protect() with short data length (length 16 bytes, with 3 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x4e 0xb7 0x00 0x10 0x00 0x00 0x00 0x00

**Table 6.35: E2E Profile 6 example short with SOME/IP use case**

<span id="page-78-1"></span>**[PRS\_E2E\_00480]** d Profile 7 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Ta-](#page-78-2)

CRC 64 bits, polynomial in normal form 0x42F0E1EBA9EA3693, pro-

**Table 6.36: E2E Profile 7 mechanisms**

— AUTOSAR CONFIDENTIAL —

Note: This CRC polynomial is also known as "CRC-64 (ECMA)".

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

vided by CRC library.

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

**Field** *CRC Length Counter Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

**Field** *CRC Length Counter Data*

**Field** *Data (upper header)*

[ble](#page-78-2) [6.36\)](#page-78-2). c*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1) [RS\\_E2E\\_08533\)](#page-14-2)*

Length 32 bits, to support dynamic-size data.

Data ID 32 bits, unique system-wide.

<span id="page-78-0"></span>**6.8 Specification of E2E Profile 7**

<span id="page-78-2"></span>**Control field Description**

Counter 32 bits.

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID, CRC Masquerading Data ID, CRC

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Blocking access to a communication channel Counter (loss or timeout)

The header of the E2E Profile 7 has one fixed layout, as follows:

E2E header fields (e.g. E2E Counter) are encoded as:

1. Big Endian (most significant byte fist) - imposed by profile

**Table 6.37: Detectable communication faults using Profile 7**

For details of CRC computation, the usage of start values and XOR values see CRC

In the E2E Profile 7, the user data layout (of the data to be protected) is not constrained by E2E Profile 7 - there is only a requirement that the length of data to be protected is

**Figure 6.59: Profile 7 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

2. LSB Fist (least significant bit within byte first) - imposed by TCPIP bus

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

Supervision [7]

<span id="page-79-0"></span>**6.8.1 Data Layout**

multiple of 1 byte.

80 of 140

<span id="page-79-2"></span>**6.8.1.2 Header layout**

<span id="page-79-1"></span>**6.8.1.1 User data layout**

subset of the receivers

For example, the 32 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 24 25 26 27 28 29 30 31 16 17 18 19 20

The header can be placed at a specific location in the protected data, by configuring

In E2E Profile 7, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-80-2"></span>**[PRS\_E2E\_00481]** dIn E2E Profile 7, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF'FF'FF'FF), then it shall restart with 0 for the next send request. c

Note that the counter value 0xFF'FF'FF'FF is not reseved as a special invalid value,

In E2E Profile 7, on the receiver side, by evaluating the counter of received data against

a. no new data has arrived since last invocation of E2E Supervision check func-

2. OK: a. counter is incremented by one (i.e. no data lost), b. counter is incremented

3. Wrong sequence: a. counter is incremented more than allowed (i.e. too many

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

**[PRS\_E2E\_00482]** d In the E2E Profile 7, the Data ID shall be explicitly transmitted,

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

i.e. it shall be the part of the transmitted E2E header c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

more than by one, but still within allowed limits (i.e. some data lost),

the counter of previously received data, the following is detected:

21 22 23 7 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

the offset of the entire E2E header.

but it is used as a normal counter value.

tion, b. the data is repeated

<span id="page-80-0"></span>**6.8.2 Counter**

*[\(RS\\_E2E\\_08539\)](#page-15-1)*

1. Repetition:

data lost).

<span id="page-80-1"></span>**6.8.3 Data ID**

<span id="page-80-3"></span>element.

81 of 140

sequence counter check.

following document sections.

There are currently no limitations on the values of Data ID - any values within the

**[PRS\_E2E\_00483]** d In the E2E profile 7, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending different

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting I-PDUs (i.e. invocation from COM), the receiver COM expects at a reception only a specific I-PDU, which is checked by

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

E2E Profile 7 uses a 64-bit CRC, to ensure a high detection rate and high Hamming

**[PRS\_E2E\_00484]** dE2E Profile 7 shall use the Crc\_CalculateCRC64 4 () function of the SWS CRC Supervision for calculating the CRC. c*[\(RS\\_E2E\\_08528,](#page-13-1)*

**[PRS\_E2E\_00485]** d In E2E Profile 7, the CRC shall be calculated over the entire E2E

The previously mentioned mechanisms (CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively I-PDUs, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

header (excluding the CRC bytes) and over the user data. c*[\(RS\\_E2E\\_08536\)](#page-15-0)*

receiver can detect loss of communication and timeouts.

includes user data + E2E Header (CRC + Counter + Length + DataID).

<span id="page-81-5"></span>addres space of 32 bits are allowed.

data). c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E Supervision using Data ID.

ID.

<span id="page-81-0"></span>**6.8.4 Length**

<span id="page-81-1"></span>**6.8.5 CRC**

<span id="page-81-3"></span>Distance.

82 of 140

<span id="page-81-4"></span>*[RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-81-2"></span>**6.8.6 Timeout detection**

<span id="page-82-0"></span>**6.8.7 E2E Profile 7 variants**

<span id="page-82-1"></span>**6.8.8 E2E\_P07Protect**

<span id="page-82-2"></span>diagrams in this section.

return

83 of 140

<span id="page-82-3"></span>E2E\_E\_INPUTERR\_NULL

The E2E Profile 7 variants are specified in TPS System Specification.

The function E2E\_P07Protect() performs the steps as specified by the following eight

**[PRS\_E2E\_00486]** d The function E2E\_P07Protect() shall have the overall behavior as shown in [Figure](#page-82-4) [6.60.](#page-82-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Write DataID

Compute CRC

Write CRC

Increment Counter

<span id="page-82-4"></span>return E2E\_E\_OK

**Figure 6.60: E2E Profile 7 Protect**

— AUTOSAR CONFIDENTIAL —

return E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Write Counter

Write Length

Compute offset

Verify inputs of the protect function

[input ok]

E2E\_P07Protect(Config, State, Data, Length)

[wrong input]

wrong input

[FALSE]

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

**[PRS\_E2E\_00487]** d The step "Verify inputs of the protect function" in E2E\_P07Protect() shall behave as shown in [Figure](#page-83-2) [6.61.](#page-83-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

[TRUE]

[TRUE]

input ok

**Figure 6.61: E2E Profile 7 Protect step "Verify inputs of the protect function"**

**[PRS\_E2E\_00488]** dThe step "Compute offset" in E2E\_P07Protect() and E2E\_P07Check() shall behave as shown in [Figure](#page-83-3) [6.62.](#page-83-3) c*()*

<span id="page-83-3"></span>**Figure 6.62: E2E Profile 7 Protect step "Compute offset"**

<span id="page-83-0"></span>**[PRS\_E2E\_00489]** d The step "Write Length" in E2E\_P07Protect() shall behave as shown in [Figure](#page-83-4) [6.63.](#page-83-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-83-4"></span>Copy 4-byte Length on bytes Data[Offset+8...Offset+11] in Big Endian order

**Figure 6.63: E2E Profile 7 Protect step "Write Length"**

— AUTOSAR CONFIDENTIAL —

Offset = Config->Offset / 8

-

 - 

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P07Protect()

[FALSE]

<span id="page-83-2"></span>null input

<span id="page-83-1"></span>84 of 140

(Config != NULL) && (State != NULL) && (Data != NULL)

E2E\_P07Protect()

E2E\_P07Check()

E2E\_P07Protect()

**[PRS\_E2E\_00490]** d The step "Write Counter" in E2E\_P07Protect() shall behave as shown in [Figure](#page-84-2) [6.64.](#page-84-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-84-2"></span>**Figure 6.64: E2E Profile 7 Protect step "Write Counter"**

<span id="page-84-0"></span>**[PRS\_E2E\_00491]** d The step "Write DataID"in E2E\_P07Protect() shall behave as shown in [Figure](#page-84-3) [6.65.](#page-84-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-84-3"></span><span id="page-84-1"></span>**Figure 6.65: E2E Profile 7 Protect step "Write Data ID"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P07Protect()

E2E\_P07Protect()

85 of 140

Copy 4-byte State->Counter on bytes Data[Offset+12...Offset+15] in Big Endian order

Copy 4-byte Config->DataID to bytes Data[Offset+16...Offset+19] in Big Endian order

**[PRS\_E2E\_00492]** d The step "Compute CRC" in E2E\_P07Protect() and in E2E\_P07Check() shall behave as shown in [Figure](#page-85-2) [6.66.](#page-85-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

-

--

  -

 % %

 -

 -

Copy 8-byte local variable CRC on bytes Data[Offset...Offset+7] using big Endian order

 

<span id="page-85-2"></span>**Figure 6.66: E2E Profile 7 Protect and Check step "ComputeCRC"**

<span id="page-85-0"></span>**[PRS\_E2E\_00493]** d The step "Write CRC"in E2E\_P07Protect() shall behave as shown in [Figure](#page-85-3) [6.67.](#page-85-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-85-3"></span><span id="page-85-1"></span>**Figure 6.67: E2E Profile 7 Protect step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

-

 -

-

-

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 -

! " # " \$!

  -

 

 -

 -

 

 

 

 

 

ComputedCRC = Crc\_CalculateCRC64(Crc\_DataPtr: &Data [offset+8], Crc\_Length: Length-Offset-8, Crc\_StartValue64: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint64 ComputedCRC = Crc\_CalculateCRC64(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue64: 0xFF'FF'FF'FF'FF'FF'FF'FF, Crc\_IsFirstCall: TRUE)

[true]

uint64 ComputedCRC = 0xFF'FF'FF'FF'FF'FF'FF'FF

WriteVariable

[false]

E2E\_P07Protect()

86 of 140

Offset > 0

E2E\_P07Protect()

E2E\_P07Check()

-

 

 

-

 

**[PRS\_E2E\_00494]** d The step "Increment Counter" in E2E\_P07Protect() shall behave as shown in [Figure](#page-86-2) [6.68.](#page-86-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

State->Counter++

<span id="page-86-2"></span>**Figure 6.68: E2E Profile 7 Protect step "Increment Counter"**

The function E2E\_P07Check performs the actions as as specified by the following seven diagrams in this section and according to diagram PRS\_E2EProtocol\_00492.

<span id="page-86-1"></span>**[PRS\_E2E\_00495]** dThe function E2E\_P07Check() shall have the overall behavior as shown in [Figure](#page-86-3) [6.69.](#page-86-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

NewDataAvailable == TRUE

Read DataID

Read CRC

Compute CRC

Do checks

return E2E\_E\_INPUTERR\_NULL

87 of 140

<span id="page-86-3"></span>return E2E\_E\_OK

**Figure 6.69: E2E Profile 7 Check**

— AUTOSAR CONFIDENTIAL —

return E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Read Length

Compute offset

[TRUE]

Verify inputs of the check function

[null input] [input ok]

[FALSE]

Read Counter

E2E\_P07Check(Config, State, Data, Length)

[wrong input]

E2E\_P07Protect()

<span id="page-86-0"></span>**6.8.9 E2E\_P07Check**

[FALSE]

[FALSE]

input ok wrong input

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

 

 

<span id="page-87-0"></span>**[PRS\_E2E\_00496]** d The step "Verify inputs of the check function" in E2E\_P07Check() shall behave as shown in [Figure](#page-87-3) [6.70.](#page-87-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Data != NULL

NewDataAvailable = FALSE

[TRUE]

[TRUE]

NewDataAvailable = TRUE

<span id="page-87-3"></span>**Figure 6.70: E2E Profile 7 Check step "Verify inputs of the check function"**

<span id="page-87-1"></span>**[PRS\_E2E\_00497]** d The step "Read Length" in E2E\_P07Check() shall behave as shown in [Figure](#page-87-4) [6.71.](#page-87-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

**Figure 6.71: E2E Profile 7 Check step "Read Length"**

— AUTOSAR CONFIDENTIAL —

<span id="page-87-4"></span>Copy bytes Data[Offset+8...Offset+11] in Big Endian order to uint32 local variable ReceivedLength

[TRUE]

[TRUE]

- -

-

 

(Config != NULL) && (State != NULL)

 -

E2E\_P07Check()

[FALSE]

null input

<span id="page-87-2"></span>88 of 140

 

- -

-- 

[FALSE]

 

 -

 \$%

 

 

E2E\_P07Check()

- -

-

 -

 

 

 

!

 

"# 

 

 

 

**[PRS\_E2E\_00498]** d The step "Read Counter" in E2E\_P07Check() shall behave as shown in [Figure](#page-88-3) [6.72.](#page-88-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-88-3"></span>**Figure 6.72: E2E Profile 7 Check step "Read Counter"**

<span id="page-88-0"></span>**[PRS\_E2E\_00499]** d The step "Read DataID" in E2E\_P07Check() shall behave as shown in [Figure](#page-88-4) [6.73.](#page-88-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-88-4"></span>**Figure 6.73: E2E Profile 7 Check step "Read DataID"**

<span id="page-88-1"></span>**[PRS\_E2E\_00500]** d The step "Read CRC" in E2E\_P07Check() shall behave as shown in [Figure](#page-88-5) [6.74.](#page-88-5) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-88-5"></span><span id="page-88-2"></span>**Figure 6.74: E2E Profile 7 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

E2E\_P07Check()

E2E\_P07Check()

E2E\_P07Check()

89 of 140

Copy bytes Data[Offset+12...Offset+15] in Big Endian order on uint32 local variable ReceivedCounter

> Copy bytes Data[Offset+16...Offset+19] in Big Endian order on uint32 local variable ReceivedDataID

Copy bytes Data[Offset...Offset+7] using big Endian order on 8 byte local variable ReceivedCRC

**[PRS\_E2E\_00501]** d The step "Do Checks" in E2E\_P07Check() shall behave as shown in [Figure](#page-89-1) [6.75.](#page-89-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-89-1"></span>**Figure 6.75: E2E Profile 7 Check step "Do Checks"**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.38: E2E Profile 7 protocol example configuration**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P07ConfigType field Value**

**E2E\_P07ProtectStateType field Value**

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 160 MaxDataLength 32768 MaxDeltaCounter 1

<span id="page-89-0"></span>**6.8.10 E2E Profile 7 Protocol Examples**

to be different:

Counter 0

actual data bytes), offset = 0, counter = 0:

**Field** *CRC*

**Table 6.39: E2E Profile 7 example state initialization**

Result data of E2E\_P07Protect() with short data length (length 24 bytes, means 4

**Byte 0 1 2 3 4 5 6 7 Data** 0x1f 0xb2 0xe7 0x37 0xfc 0xed 0xbc 0xd9

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x18 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.40: E2E Profile 7 example short**

Result data of E2E\_P07Protect() with short data length (length 32, means 4 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x17 0xf7 0xc8 0x17 0x32 0x38 0x65 0xa8

**Byte 16 17 18 19 20 21 22 23 Data** 0x00 0x00 0x00 0x20 0x00 0x00 0x00 0x00

**Byte 24 25 26 27 28 29 30 31 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.41: E2E Profile 7 example short with SOME/IP use case**

Profile 11 is bus-compatible to profile 1, but provides "new" profile behavior similar to profiles 4 to 7 on receiver side. Moreover, some legacy DataIDModes that are by now

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *Length Counter*

**Field** *DataID Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

**Field** *Length Counter*

**Field** *DataID Data*

**Field** *Data (upper header)*

**Field** *CRC*

<span id="page-90-0"></span>**6.9 Specification of E2E Profile 11**

<span id="page-90-1"></span>obsolete are omitted.

**[PRS\_E2E\_00503]** d Profile 11 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Table](#page-91-2) [6.42\)](#page-91-2). c

CRC 8 bits, CRC-8-SAE J1850, provided by CRC library. (explicitly

Data ID 16 bits or 12 bit, unique system-wide. (either implicitly sent (16

**Table 6.42: E2E Profile 11 mechanisms**

bits) or partly explicitly sent (12 bits; 4 bits explicitly and 8 bits

CRC (to detect corruption at any of receivers)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter (loss on specific receivers)

<span id="page-91-2"></span>*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1) [RS\\_E2E\\_08533\)](#page-14-2)*

Counter 4 bits. (explicitly sent)

sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

subset of receivers and the receivers

multiple receivers

Supervision [7].

92 of 140

<span id="page-91-0"></span>**6.9.1 Data Layout**

<span id="page-91-1"></span>**6.9.1.1 User data layout**

protected is multiple of 1 byte.

Masquerading Data ID, CRC

implicitly sent))

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

**Table 6.43: Detectable communication faults using Profile 11**

For details of CRC computation, the usage of start values and XOR values see CRC

In the E2E Profile 11, the user data layout (of the data to be protected) is not constrained by E2E Profile 11 - there is only a requirement, that the length of data to be

— AUTOSAR CONFIDENTIAL —

**Control field Description**

<span id="page-92-0"></span>**6.9.1.2 Header layout**

1. CRCOffset = 0

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

offset 12)

93 of 140

<span id="page-92-1"></span>there.

3. DataIDNibbleOffset = 12

Namely, profile 1 variant 1A and variant 1C.

2. CounterOffset = 8 by FlexrayCAN bus.

4. SignalIPdu.unusedBitPattern = 0xFF.

Below is an example compliant to 11A:

Profile 11 is backward compatible to the bus-layout of profile 1. This means that while all the header fields are configurable, the profile variants of profile 1 are also applicable.

**Figure 6.76: E2E Profile 11 header**

The figure above shows Profile 11 variant 11C where the configuration is given as: The

For Profile 11 Variant 11A, DataIDNibble is not used. Instead, user data can be placed

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

**Figure 6.77: E2E Profile 11 Variant A**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-92-2"></span>**[PRS\_E2E\_00541]** dThe E2E Profile variant 11C is defined as follows:

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

**[PRS\_E2E\_00540]** d The E2E Profile variant 11A is defined as follows:

3. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

4. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_NIBBLE

11C in system template (system template is more specific).

fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

E2E Profile variant 11C relates to Configuration of E2E Profile 11 configuration setting

The transmission order shown above represents the order in which bits are transmitted. For comparability to the figures of profile 1, also the bit order is given. The E2E header

1. Little Endian (least significant byte fist) applicable for both implicit and explicit

2. MSB Fist (most significant bit within byte first) - imposed by Flexray/CAN bus.

In E2E Profile 11, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-93-1"></span>**[PRS\_E2E\_00504]** d In E2E Profile 11, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x0E), then it shall restart with 0 for the next send request. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Note that the counter value 0x0F is reserved as a special invalid value, and must never

In E2E Profile 11, on the receiver side, by evaluating the counter of received data

a. no new data has arrived since last invocation of E2E Supervision check func-

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

against the counter of previously received data, the following is detected:

a. counter is incremented by one (i.e. no data lost),

5. SignalIPdu.unusedBitPattern = 0xFF

header fields - imposed by profile

c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-93-0"></span>**6.9.2 Counter**

be used by the E2E profile 11.

b. the data is repeated

some data lost),

sequence counter check.

1. Repetition:

tion,

2. OK:

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

1. E2E\_P11\_DATAID\_BOTH: both bytes of the 16 bit Data ID are used in the CRC

the high nibble of high byte of DataID is not used (it is 0x0), as the DataID is

the low nibble of high byte of DataID is transmitted explicitly and covered by CRC

the low byte is not transmitted, but it is included in the CRC computation as start

<span id="page-94-4"></span>**[PRS\_E2E\_0507]** d In the E2E profile 11, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending different

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting I-PDUs (i.e. invocation from COM), the receiver COM expects at a reception only a specific I-PDU, which is checked by

E2E Profile 11 uses a 8-bit CRC, to ensure a sufficient detection rate and sufficient

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

There are two supported modes how the Data ID is used:

calculation: first the low byte and then the high byte.

calculation when computing the CRC over Data.

In Profile 11 there is no explicit transmission of the length.

following document sections.

2. E2E\_P11\_DATAID\_NIBBLE:

limited to 12 bits,

value.

<span id="page-94-1"></span>**6.9.4 Length**

<span id="page-94-2"></span>**6.9.5 CRC**

95 of 140

<span id="page-94-3"></span>Hamming Distance.

ID.

data). c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E Supervision using Data ID.

<span id="page-94-0"></span>**6.9.3 Data ID**

element.

**[PRS\_E2E\_00508]** d E2E Profile 11 shall use the Crc\_CalculateCRC8 function of the SWS CRC Supervision for calculating the CRC (CRC-8-SAE J1850). c

**[PRS\_E2E\_00505]** d In the E2E Profile 11 with DataIDMode set to E2E\_P11\_DATAID\_BOTH, the Data ID shall be implicitly transmitted, by adding first the Data ID low byte, then the Data ID high byte before the user data in the CRC

**[PRS\_E2E\_00506]** dIn E2E Profile 11 with DataIDMode set to E2E\_P01\_DATAID\_NIBBLE, the lower nibble of the high byte of the DataID shall be placed in the transmitted data at bit position DataIDNibbleOffset, and the CRC calculation shall be done by first calculating over the low byte of the Data ID, then a

The previously mentioned mechanisms (for Profile 11: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively I-PDUs, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == E2E\_P11STATUS\_NONEWDATA means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P11STATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions represent an unavailability of valid data that

The function E2E\_P11Protect() performs the steps as specified by the following six

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note: the byte containing the CRC is always omitted from the CRC calculation.

<span id="page-95-2"></span>*[\(RS\\_E2E\\_08528,](#page-13-1) [RS\\_E2E\\_08539\)](#page-15-1)*

0-byte, and then the user data. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

receiver can detect loss of communication and timeouts.

was updated since the previous cycle.

<span id="page-95-1"></span>**6.9.7 E2E\_P11Protect**

<span id="page-95-4"></span>diagrams in this section.

96 of 140

<span id="page-95-3"></span>calculation c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-95-0"></span>**6.9.6 Timeout detection**

**[PRS\_E2E\_00509]** d The function E2E\_P11Protect() shall have the overall behavior as shown in [Figure](#page-96-2) [6.78.](#page-96-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> Verify inputs of the protect function

> > [input ok]

Write Counter

Write DataIDNibble

Compute CRC

Write CRC

Increment Counter

<span id="page-96-2"></span>return E2E\_E\_OK

return E2E\_E\_INPUTERR\_NULL return E2E\_E\_INPUTERR\_WRONG

**Figure 6.78: E2E Profile 11 Protect**

<span id="page-96-0"></span>**[PRS\_E2E\_00510]** dThe step "Verify inputs of the protect function" in E2E\_P11Protect() shall behave as shown in [Figure](#page-96-3) [6.79.](#page-96-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Length == Config->DataLength/8

<span id="page-96-1"></span>**Figure 6.79: E2E Profile 11 Protect step "Verify inputs of the protect function"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

[TRUE]

E2E\_P11Protect()

<span id="page-96-3"></span>no input

97 of 140

[FALSE]

(Config != NULL) && (State != NULL) && (Data != NULL)

input ok wrong input

[FALSE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P11Protect(Config, State, Data, Length)

[wrong input]

> -

 -

! "#)%

 (

 -

 -

" #\$(&

**[PRS\_E2E\_00511]** d The step "Write DataIDNibble" in E2E\_P11Protect() shall behave as shown in [Figure](#page-97-2) [6.80.](#page-97-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-97-2"></span>**Figure 6.80: E2E Profile 11 Protect step "Write DataIDNibble"**

<span id="page-97-0"></span>**[PRS\_E2E\_00512]** d The step "Write Counter" in E2E\_P11Protect() shall behave as shown in [Figure](#page-97-3) [6.81.](#page-97-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-97-3"></span><span id="page-97-1"></span>**Figure 6.81: E2E Profile 11 Protect step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

-

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

 

-

 

!

 

 

 

  

- 

 - 

" #\$%& ''

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

  

- 

 - 

  ! "#"\$""% &% ''

 

Copy lower 4 bits of second byte of State->DataID to data array at position Config->DataIDNibblerOffset, using littleendian byte-order.

[FALSE]

Copy lower 4 bits of State->Counter to data array at position Config- >CounterOffset, using little-endian byte-order.

[TRUE]

E2E\_P11Protect()

E2E\_P11Protect()

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[1], Crc\_Length: Length-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(Config->DataID, Crc\_Length: 1, Crc\_StartValue8: 0xff, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(0, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

[FALSE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00513]** d The step "Compute CRC" in E2E\_P11Protect() and in E2E\_P11Check shall behave as shown in [Figure](#page-98-2) [6.82.](#page-98-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Offset = Config->CRCOffset / 8

Offset > 0

[FALSE]

<span id="page-98-2"></span>**Figure 6.82: E2E Profile 11 Protect and Check step "Compute CRC'**

<span id="page-98-0"></span>**[PRS\_E2E\_00514]** d The step "Write CRC" in E2E\_P11Protect() shall behave as shown in [Figure](#page-98-3) [6.83.](#page-98-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-98-3"></span>Copy 1-byte local variable ComputedCRC on bytes Data[Config->CRCOffset/8]

**Figure 6.83: E2E Profile 11 Protect step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

switch Config->DataIDMode

[case E2E\_P11\_DATAID\_NIBBLE]

E2E\_P11Check()

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[0], Crc\_Length: Offset, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

Length > Offset + 1

E2E\_P11Protect()

ComputedCRC= Crc\_CalculateCRC8(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(Config->DataID, Crc\_Length: 1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: FALSE)

[case E2E\_P11\_DATAID\_BOTH]

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[Offset +1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-98-1"></span>99 of 140

[TRUE]

[TRUE]

E2E\_P11Protect()

 

 -

 

E2E\_P11Check(Config, State, Data, Length)

[wrong input] [input ok]

**[PRS\_E2E\_00515]** d The step "Increment Counter" in E2E\_P11Protect() shall behave as shown in [Figure](#page-99-3) [6.84.](#page-99-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-99-3"></span>State->Counter++ -

**Figure 6.84: E2E Profile 11 Protect step "Increment Counter"**

The function E2E\_P11Check performs the actions as specified by the following six

**[PRS\_E2E\_00516]** d The function E2E\_P11Check() shall have the overall behavior as shown in [Figure](#page-99-4) [6.85.](#page-99-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> Verify inputs of the check function

> > NewDataAvailable == TRUE

Read Counter

Read DataIDNibble

Read CRC

Compute CRC

<span id="page-99-4"></span>return E2E\_E\_OK

<span id="page-99-2"></span>return E2E\_E\_INPUTERR\_NULL return E2E\_E\_INPUTERR\_WRONG

**Figure 6.85: E2E Profile 11 Check**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Do checks

E2E\_P11Protect()

[null input]

[FALSE]

<span id="page-99-0"></span>**6.9.8 E2E\_P11Check**

<span id="page-99-1"></span>diagrams in this section.

wrong input

 -

 # \$%&'' # \$%(

 

 -

[FALSE]

[FALSE]

**[PRS\_E2E\_00517]** d The step "Verify inputs of the check function" in E2E\_P11Check() shall behave as shown in [Figure](#page-100-2) [6.86.](#page-100-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> NewDataAvailable = FALSE

> > [TRUE]

[TRUE]

[TRUE]

input ok

**Figure 6.86: E2E Profile 11 Check step "Verify inputs of the check function"**

<span id="page-100-1"></span>**[PRS\_E2E\_00582]** d The step "Read DataIDNibble" in E2E\_P11Check() shall behave as shown in [Figure](#page-100-3) [6.87.](#page-100-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

<span id="page-100-3"></span>**Figure 6.87: E2E Profile 11 Check step "Read DataIDNibble"**

— AUTOSAR CONFIDENTIAL —

NewDataAvailable = TRUE

[TRUE]

(Config != NULL) && (State != NULL)

Length == Config->DataLength/8

-

-

 

 

 

  

- 

 - 

"" !

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

!-

Data != NULL

  -

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

E2E\_P11Check()

- - - 

[FALSE]

<span id="page-100-2"></span>null input

E2E\_P11Check()

[FALSE]

<span id="page-100-0"></span>101 of 140

 

[FALSE]

Copy DataIDNibble from bit-position Config->NibbleOffset in Data in Little Endian order to uint8 local variable ReceivedNibble

[TRUE]

 

> -

# \$%&'' # \$%(

 -

**[PRS\_E2E\_00518]** d The step "Read Counter" in E2E\_P11Check() shall behave as shown in [Figure](#page-101-2) [6.88.](#page-101-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-101-2"></span>**Figure 6.88: E2E Profile 11 Check step "Read Counter"**

<span id="page-101-0"></span>**[PRS\_E2E\_00519]** d The step "Read CRC" in E2E\_P11Check() shall behave as shown in [Figure](#page-101-3) [6.89.](#page-101-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-101-1"></span>**Figure 6.89: E2E Profile 11 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-101-3"></span>Copy byte Data[Config->CRCOffset/8] to local variable ReceivedCRC

-

-

 

 

 

  

- 

 - 

 "" ! 

!-

Copy nibble from bit-position Config->CounterOffset in Data in Little Endian order to uint8 local variable ReceivedCounter

E2E\_P11Check()

E2E\_P11Check()

**[PRS\_E2E\_00521]** d The step "Do Checks' in E2E\_P11Check() shall behave as shown in [Figure](#page-102-1) [6.90.](#page-102-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-102-1"></span>**Figure 6.90: E2E Profile 11 Check step "Do Checks"**

The default configuration assumed for the following examples, if not otherwise stated

DataIDMode E2E\_P01DATAID\_BOTH

**Table 6.44: E2E Profile 11 protocol example configuration**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P11ConfigType field Value** CounterOffset 8 CRCOffset 0

DataID 0x01234

DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0

<span id="page-102-0"></span>**6.9.9 E2E Profile 11 Protocol Examples**

to be different:

**E2E\_P11ProtectStateType field Value** Counter 0

<span id="page-103-0"></span>**6.9.9.1 DataIDMode set to E2E\_P11DATAID\_NIBBLE**

**0**

1:

**1**

**0**

1:

**1**

104 of 140

**Table 6.45: E2E Profile 11 example state initialization**

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.46: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.47: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.48: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.49: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

— AUTOSAR CONFIDENTIAL —

<span id="page-104-0"></span>**6.9.9.2 DataIDMode set to E2E\_P11DATAID\_NIBBLE, Offset set to 64**

E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

**Field** *Data (upper header)*

*Nibble |Counter*

<span id="page-104-1"></span>**6.10 Specification of E2E Profile 22**

**Control field Description**

Transmission on a regular bases and timeout monitoring using E2E-Library [5](#page-104-4)

<span id="page-104-4"></span>Implementation by sender and receiver

<span id="page-104-5"></span>for a set of data protected by same CRC

5

6

105 of 140

<span id="page-104-3"></span>*[\(RS\\_E2E\\_08529,](#page-14-0) [RS\\_E2E\\_08530,](#page-14-1) [RS\\_E2E\\_08533\)](#page-14-2)*

Counter 4 bits. (explicitly sent)

**Field** *CRC DataID-*

This is a typical use-case for using P11 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. "Offset 64" means CRCOffset set to 64, CounterOffset set to 72, DataIDNibbleOffset set to 76. Result data of

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x7d 0x10 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.50: E2E Profile 11 example protect result with short data and SOME/IP**

<span id="page-104-2"></span>**[PRS\_E2E\_00522]** d Profile 22 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Table](#page-104-3) [6.51\)](#page-104-3). c

CRC 8 bits, polynomial in normal form 0x2F (Autosar notation), provided by CRC library. (explicitly sent) Data ID List 16 8 bits values, linked to Counter value. Effectively 16 different

**Table 6.51: E2E Profile 22 mechanisms**

— AUTOSAR CONFIDENTIAL —

unique system-wide.

The E2E mechanisms can detect the following faults or effects of faults:

Loss, delay, blocking

Data ID + CRC Masquerade and icorrect addressing, insertion

Counter Repetition, loss, insertion, incorrect sequence, blocking

**E2E Mechanism Detected communication faults**

CRC Corruption, asymmetric information [6](#page-104-5)

*Data*

values, one for each counter value. The Data ID List must be

**Table 6.52: Detectable communication faults using Profile 22**

For details of CRC computation, the usage of start values and XOR values see CRC

In the E2E Profile 22, the user data layout (of the data to be protected) is not constrained by E2E Profile 22. The total length of transmitted data must be a multiple of 8 bit (full bytes). Also, as the header only used 12 bit, there are 4 bit unused and

Profile 22 is backward compatible to the bus-layout of profile 2. In addition, the configuration field offset can be used to offset the header fields, then breaking with backward-

**Figure 6.91: E2E Profile22 header with offset 0.**

The figure above shows Profile 22 with offset configured with 0. Offset is always given

The transmission order shown above represents the order in which bits are transmitted. For comparability to the figures of profile 2, also the bit order is given. The E2E header

1. Little Endian (least significant byte fist) applicable for both implicit and explicit

2. MSB Fist (most significant bit within byte first) - imposed by Flexray/CAN bus.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

available for user data in the byte where the 4 bit of the counter are placed.

Supervision [7].

<span id="page-105-0"></span>**6.10.1 Data Layout**

<span id="page-105-1"></span>**6.10.1.1 User data layout**

<span id="page-105-2"></span>**6.10.1.2 Header layout**

compatibility to profile 2 bus-layout.

in bit and a multiple of 8 (full bytes).

106 of 140

header fields - imposed by profile

fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

In E2E Profile 22, the counter is initialized, incremented, reset and checked by E2E profile check and protect functions. The counter is not manipulated or used by the

<span id="page-106-2"></span>**[PRS\_E2E\_00523]** d In E2E Profile 22, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x0F), then it shall restart with 0 for the next send request. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

In E2E Profile 22, on the receiver side, by evaluating the counter of received data

a. no new data has arrived since last invocation of E2E Supervision check func-

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data ID List is used to verify the identity of each transmitted safety-related

**[PRS\_E2E\_00524]** d In the E2E Profile 22, the Data ID shall be implicitly transmitted, by adding the Data ID after the user data in the CRC calculation. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-106-4"></span>**[PRS\_E2E\_00525]** d In the E2E profiles 2 and 22, the Data ID Lists shall be globally unique within the network of communicating system (made of several ECUs each

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note that the counter value 0x0F is not reserved as a special invalid value.

against the counter of previously received data, the following is detected:

a. counter is incremented by one (i.e. no data lost),

<span id="page-106-0"></span>**6.10.2 Counter**

1. Repetition:

tion,

2. OK:

caller of the E2E Supervision. .

b. the data is repeated

some data lost),

sequence counter check.

<span id="page-106-1"></span>**6.10.3 Data ID**

<span id="page-106-3"></span>data element.

107 of 140

following document sections.

sending different data.) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting I-PDUs (i.e. invocation from COM), the receiver COM expects at a reception only a specific I-PDU, which is checked by

E2E Profile 22 uses an 8-bit CRC, to ensure a sufficient detection rate and sufficient

**[PRS\_E2E\_00526]** d E2E Profile 22 shall use the Crc\_CalculateCRC8H2F() function of the SWS CRC Supervision for calculating the CRC (Polynomial 0x2F, see also

<span id="page-107-4"></span>**[PRS\_E2E\_00527]** d In E2E Profile 22, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended at the end with the coresponding Data ID from the Data ID List. c*[\(RS\\_E2E\\_08539,](#page-15-1) [RS\\_E2E\\_08536\)](#page-15-0)*

The previously mentioned mechanisms (for Profile 22: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively I-PDUs, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->Status = E2E\_P22STATUS\_NONEWDATA means that the transmission medium (e.g RTE) reported that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P22STATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions represent an unavailability of valid data that was updated since the previous

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-107-3"></span>Hamming Distance. The CRC polynomial is the same as used in profile 2.

ID.

E2E Supervision using Data ID.

<span id="page-107-2"></span>**6.10.6 Timeout detection**

In Profile 22 there is no explicit transmission of the length.

SWS\_E2E\_00117) c*[\(RS\\_E2E\\_08528,](#page-13-1) [RS\\_E2E\\_08539\)](#page-15-1)*

receiver can detect loss of communication and timeouts.

<span id="page-107-0"></span>**6.10.4 Length**

<span id="page-107-1"></span>**6.10.5 CRC**

cycle.

<span id="page-108-0"></span>**6.10.7 E2E\_P22Protect**

<span id="page-108-1"></span>grams in this section.

The function E2E\_P22Protect() performs the steps as specified by the following dia-

**[PRS\_E2E\_00528]** d The function E2E\_P22Protect() shall have the overall behavior as shown in [Figure](#page-108-4) [6.92.](#page-108-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Write Counter

Verify inputs of the protect function

Compute CRC

Write CRC

Increment Counter

<span id="page-108-4"></span>return E2E\_E\_OK

return E2E\_E\_INPUTERR\_NULL return E2E\_E\_INPUTERR\_WRONG

**Figure 6.92: E2E Profile 22 Protect**

<span id="page-108-2"></span>**[PRS\_E2E\_00529]** dThe step "Verify inputs of the protect function" in E2E\_P22Protect() shall behave as shown in [Figure](#page-108-5) [6.93.](#page-108-5) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Length == Config->DataLength/8

<span id="page-108-3"></span>**Figure 6.93: E2E Profile 22 Protect step "Verify inputs of the protect function"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

[TRUE]

E2E\_P22Protect()

<span id="page-108-5"></span>no input

109 of 140

[FALSE]

(Config != NULL) && (State != NULL) && (Data != NULL)

input ok wrong input

[FALSE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P22Protect(Config, State, Data, Length)

[wrong input]

> -

**[PRS\_E2E\_00530]** dThe step "Write Counter" in E2E\_P22Protect() shall behave as shown in [Figure](#page-109-2) [6.94.](#page-109-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Counter = State->Counter !"# #

<span id="page-109-2"></span>**Figure 6.94: E2E Profile 22 Protect step "Write Counter"**

<span id="page-109-0"></span>**[PRS\_E2E\_00531]** d The step "Compute CRC" in E2E\_P22Protect() and in E2E\_P22Check shall behave as shown in [Figure](#page-109-3) [6.95.](#page-109-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

Offset = Config->Offset / 8

<span id="page-109-3"></span>ComputedCRC= Crc\_CalculateCRC8H2F(Config->DataIDList [Counter], Crc\_Length: 1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-109-1"></span>**Figure 6.95: E2E Profile 22 Protect and Check step "Compute CRC"**

— AUTOSAR CONFIDENTIAL —

[FALSE]

-

Config->CRCOffset > 0

 

 

"# " 

  

- 

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[1], Crc\_Length: Length-1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE)

[FALSE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

!
 " " # 

 

 ""

\$

Copy lower 4 bits of State->Counter to data array at bit position Config->Offset +8

E2E\_P22Protect()

E2E\_P22Check()

110 of 140

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE

[TRUE]

Length > Offset + 1

ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr:&Data [Offset+1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

[TRUE]

E2E\_P22Protect()

**[PRS\_E2E\_00532]** d The step "Write CRC" in E2E\_P22Protect() shall behave as shown in [Figure](#page-110-3) [6.96.](#page-110-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

E2E\_P22Protect()

E2E\_P22Protect()

<span id="page-110-0"></span>**6.10.8 E2E\_P22Check**

<span id="page-110-2"></span>diagrams in this section.

111 of 140

<span id="page-110-3"></span>Copy 1-byte local variable ComputedCRC on bytes Data[Config->Offset/8]

**Figure 6.96: E2E Profile 22 Protect step "Write CRC"**

<span id="page-110-1"></span>**[PRS\_E2E\_00533]** d The step "Increment Counter" in E2E\_P22Protect() shall behave as shown in [Figure](#page-110-4) [6.97.](#page-110-4) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-110-4"></span>State->Counter++ -

**Figure 6.97: E2E Profile 22 Protect step "Increment Counter"**

The function E2E\_P22Check performs the actions as specified by the following six

— AUTOSAR CONFIDENTIAL —

 

 -

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00534]** d The function E2E\_P22Check() shall have the overall behavior as shown in [Figure](#page-111-1) [6.98.](#page-111-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> Verify inputs of the check function

[null input]

112 of 140

[FALSE]

NewDataAvailable == TRUE

[input ok]

Read Counter

Read CRC

Compute CRC

<span id="page-111-1"></span>return E2E\_E\_OK

<span id="page-111-0"></span>return E2E\_E\_INPUTERR\_NULL return E2E\_E\_INPUTERR\_WRONG

**Figure 6.98: E2E Profile 22 Check**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Do checks

E2E\_P22Check(Config, State, Data, Length)

[wrong input]

wrong input

 

 ! "

[FALSE]

[FALSE]

**[PRS\_E2E\_00535]** d The step "Verify inputs of the check function" in E2E\_P22Check() shall behave as shown in [Figure](#page-112-2) [6.99.](#page-112-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

> NewDataAvailable = FALSE

> > input ok

**Figure 6.99: E2E Profile 22 Check step "Verify inputs of the check function"**

<span id="page-112-0"></span>**[PRS\_E2E\_00536]** d The step "Read Counter" in E2E\_P22Check() shall behave as shown in [Figure](#page-112-3) [6.100.](#page-112-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-112-3"></span>**Figure 6.100: E2E Profile 22 Check step "Read Counter"**

— AUTOSAR CONFIDENTIAL —

NewDataAvailable = TRUE

[TRUE]

[TRUE]

[TRUE]

[TRUE]

(Config != NULL) && (State != NULL)

Length == Config->DataLength/8

-

-

 

-

  - 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Data != NULL

  -

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

E2E\_P22Check()

- - - 

[FALSE]

<span id="page-112-2"></span>null input

E2E\_P22Check()

<span id="page-112-1"></span>113 of 140

 

Copy 4 bit counter value from bit-position Config->Offset+8 in Data in Little Endian order to uint8 local variable Counter

[FALSE]

 

> 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00537]** d The step "Read CRC" in E2E\_P22Check() shall behave as shown in [Figure](#page-113-2) [6.101.](#page-113-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

**Figure 6.101: E2E Profile 22 Check step "Read CRC"**

<span id="page-113-1"></span>**[PRS\_E2E\_00539]** d The step "Do Checks' in E2E\_P22Check() shall behave as shown in [Figure](#page-113-3) [6.102.](#page-113-3) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-113-3"></span>**Figure 6.102: E2E Profile 22 Check step "Do Checks"**

DataIDList 0x01, 0x02, 0x03, 0x04,

— AUTOSAR CONFIDENTIAL —

**E2E\_P22ConfigType field Value** DataLength 64

<span id="page-113-0"></span>**6.10.9 E2E Profile 22 Protocol Examples**

114 of 140

E2E\_P22Check()

<span id="page-113-2"></span>Copy byte Data[Config->Offset/8] to local variable ReceivedCRC

MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P22ProtectStateType field Value** Counter 0

incremented before usage):

**Counter Byte**

*CRC 4 bit Data*

<span id="page-114-0"></span>**6.10.9.1 Offset set to 64**

115 of 140

equals all zeros (0x00), counter = 1:

*+ 4 bit Counter*

**Table 6.53: E2E Profile 22 protocol example configuration**

**Table 6.54: E2E Profile 22 example state initialization**

Result data of E2E\_P22Protect() with data equals all zeros (0x00), counter starting with 1 (note: first used counter is 1, although counter field is initialized with 0, as counter is

 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.55: E2E Profile 22 example protect result**

This is a typical use-case for using P22 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. Result data of E2E\_P22Protect() with data

— AUTOSAR CONFIDENTIAL —

**0 1 2 3 4 5 6 7**

*Data*

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x14 0x01 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.56: E2E Profile 2 example protect result with short data and SOME/IP**

The E2E Profile check()-functions verifies data in one cycle. This function only determines if data in that cycle are correct or not. In contrary, the state machine builds up a state out of several results of check() function within a reception window, which is then

The state machine is applicable for all E2E profiles. Profiles P01 and P02 can be configured to work together with the state machine. However, the behavior of P01/P02 alone, regardless how it is configured, is different to the behavior of P01/P02 + state

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

*Data*

**Field** *Data (upper header)*

*|Counter*

<span id="page-115-0"></span>**6.11 Specification of E2E state machine**

provided to the consumer (RTE/SWC/COM).

<span id="page-115-1"></span>**6.11.1 Overview of the state machine**

The diagram below summarizes the state machine.

**Field** *CRC DataID*

machine.

E2E\_SM\_VALID - communication within limits - ok to USE data

E2E\_SM\_INVALID - communication not within limits - do NOT use data

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[too many ERRORs or too few OKs]

[NOT (too many ERROR or too few OK)]

**Figure 6.103: E2E state machine overview**

<span id="page-116-2"></span>**[PRS\_E2E\_00354]** d The E2E state machine shall be implemented by the functions

**[PRS\_E2E\_00345]** d The E2E State machine shall have the behavior with respect to

2. At every invocation of E2E\_SMCheck, the ProfileStatus is processed (as shown

3. After that, there is an examination of two counters: State->ErrorCount and State- >OKCount. Depending on their values, there is a transition to a new state, stored

— AUTOSAR CONFIDENTIAL —

1. The current state (e.g. E2E\_SM\_VALID) is stored in State->SMState

<span id="page-116-1"></span>E2E\_SMCheck() and E2E\_SMCheckInit() c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

the function E2E\_SMCheck() as shown in [Figure](#page-117-1) [6.104.](#page-117-1)

by logical step E2E\_SMAddStatus()

[too many ERRORs] [NOT (too many ERROR or too few OK)]

E2E\_SM\_DEINIT

E2E\_SM\_INIT - COMMUNICATION INITIALIZATION - do NOT use data

<span id="page-116-0"></span>**6.11.2 State machine specification**

This shall be understood as follows:

in State->SMState.

c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

117 of 140

1st Data with no ERROR

E2E\_SM\_NODATA - wait for 1st reception - do NOT use data

init

<span id="page-117-1"></span><span id="page-117-0"></span>**Figure 6.104: E2E state machine check**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00466]** d The step E2E\_SMAddStatus(ProfileStatus, State) in E2E\_SMCheck() shall behave as shown in [Figure](#page-118-1) [6.105.](#page-118-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

State->ProfileStatusWindow[State->WindowTopIndex] = ProfileStatus

State->OKCount = number of elements in State->ProfileStatusWindow[] with values E2E\_P\_OK

State->ErrorCount = number of elements in State->ProfileStatusWindow[] with values E2E\_P\_ERROR

<span id="page-118-1"></span>If (State->WindowTopIndex == Config->WindowSize -1) then State->WindowTopIndex=0, else State- >WindowTopIndex++

**Figure 6.105: E2E state machine step E2E\_SMAddStatus**

E2E\_SMAddStatus is just a logical step in the algorithm, it may (but it does not have to

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-118-0"></span>be) implemented a a separate function. It is not a module API function.

119 of 140

E2E\_SMAddStatus(ProfileStatus, State)

**[PRS\_E2E\_00375]** d The E2E State machine shall have the behavior with respect to the function E2E\_SMCheckInit() as shown in [Figure](#page-119-1) [6.106.](#page-119-1) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

<span id="page-119-1"></span>**Figure 6.106: E2E state machine step E2E\_SMCheckInit**

<span id="page-119-0"></span>**[PRS\_E2E\_00467]** d The step E2E\_SMClearStatus(ProfileStatus, State) in E2E\_SMCheck() shall behave as shown in [Figure](#page-120-2) [6.107.](#page-120-2) c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_SMClearStatus(ProfileStatus, State)

State->ProfileStatusWindow[] = E2E\_P\_NOTAVAILABLE

-

 - 

<span id="page-120-0"></span>**6.12 Basic Concepts of CRC Codes**

<span id="page-120-1"></span>**6.12.1 Mathematical Description**

as a multiple of 16 resp. 32 ).

able in the ALU of any CPU.

bit as

121 of 140

 
-

 

 

State->OKCount = 0

State->ErrorCount = 0

State->WindowTopIndex = 0

<span id="page-120-2"></span>**Figure 6.107: E2E state machine step E2E\_SMCheck**

D = (dn−1, dn−2, dn−3, ..., d1, d0),

with d0, d1, ... = 0b, 1b. The corresponding Redundant Code C is represented by n + k

C = (D, R) = (dn−1, dn−2, dn−3, ..., d2, d1, d0, rk−1, ..., r2, r1, r0)

with r0, r1, ... = 0b,1b and R = (rk−1, ..., r2, r1, r<sup>0</sup> ) The code is simply a concatenation of the data and the redundant part. (For our application, we will chose k = 16, 32 and n

CRC-Algorithms are related to polynomials with coefficients in the finite field of two

The ⊕ operation is identified as the binary operation exclusive-or, that is usually avail-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

element, using arithmetic operations ⊕ and ∗ according to [Table](#page-121-0) [6.57.](#page-121-0)

Let D be a bitwise representation of data with a total number of n bit, i.e.

<sup>3</sup> + X

<sup>1</sup> + 1b

<sup>2</sup> + X

k + n − 2) + ...

(

(n − 2) + ...

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

k − 1) + r(k − 2)Xk<sup>−</sup>2 + ...r1X + r<sup>0</sup>

k − 2) + ...r1X + r<sup>0</sup>

(

k − 1) + r−k2X

<span id="page-121-0"></span>⊕ 0b 1b ∗ 0b 1b 0b 0b 1b 0b 0b 0b 1b 1b 0b 1b 0b 1b

**Table 6.57: Definition of arithmetic operations**

We introduce some examples for polynomials with coefficients in the field of two el-

Any code word, represented by n+k bit can be mapped to a polynomial of order n+k−1 with coefficients in the field of two elements. We use the intuitive mapping of the bits

k + n − 1) + d<sup>n</sup> −<sup>2</sup> X

(

(n − 1) + d(n − 2)X

<sup>k</sup>D(X) ⊕ R(X)

<sup>k</sup> + r<sup>k</sup> −<sup>1</sup> X

(

A certain space CRCG of Cyclic Redundant Code Polynomials is defined to be a multiple of a given Generator Polynomial G(X) = X<sup>k</sup> + g<sup>k</sup> − 1X(k − 1) + g(k − 2)X(k − 2) + ... + g2X<sup>2</sup> + g1X + g0. By definition, for any code polynomial C(X) in CRCG there is a

C(X) = G(X)M(X)

For a fixed irreducible (i.e. prime-) polynomial G(X), the mapping M(X) –> C(X) is oneto-one. Now, how are data of a given codeword verified? This is basically a division of

— AUTOSAR CONFIDENTIAL —

(ex.1)p1(X) = 1bX<sup>3</sup> + 0bX<sup>2</sup> + 1bX<sup>1</sup> + 0bX<sup>0</sup> = X

(ex.2)p2(X) = 1bX<sup>2</sup> + 1bX<sup>1</sup> + 1bX<sup>0</sup> = X

(

(d<sup>n</sup> −<sup>1</sup> X

C(X) = X

<sup>1</sup> + d0) + r(k − 1)X

k + 1) + d0X

k

For simplicity, we will write ab instead of a ∗ b

ements and give the simplified notation of it.

C(X) = d<sup>n</sup> −<sup>1</sup> X

(

C(X) = X

k + 2) + d1X

<sup>2</sup> + d1X

+d2X

This mapping is one-to-one.

polyno-mial M(X) with

.

122 of 140

i.e.

+d2X (

polynomials, using the Euclidian Algorithm. In practice, we are not interested in M(X), but in the remainder of the division, C(X) mod G(X). For a correct code word C, this remainder has to be zero, C(X) mod G(X) = 0. If this is not the case - there is an error in the codeword. Given G(X) has some additional algebraic prop-erties, one can

Calculating the code word from the data can also be done with the Euclidian Algo-rithm. For a given data polynomial D(x) = d(n−1)X(n−1) +d(n−2)X(n−2) +...+d1X<sup>1</sup> +d<sup>0</sup>

C(X) = XkD(X) ⊕ R(X) = M(X)G(X)

We denote that the order of the Polynomial R(X) is less than the order of G(X), so the

R(X)modG(X) = R(X)

For polynomial R(X) with coefficients in the finite field with two elements we have the remarkable property R(X) + R(X) = 0. If we add R(X) on both sides of equation (\*) we

R(X) = XkD(X)modG(X)

The important implication is that the redundant part of the requested code can be determined by using the Euclidian Algorithm for polynomials. At present, any CRC calculation method is a more or less sophisticated variation of this basic algorithm.

1. The construction principle of CRC Codes is based on polynomials with coefficients in the finite field of two elements. The ⊕ operation of this field is iden-tical

3. Both calculation and verification of the CRC code polynomial is based on di-vision

4. This generator polynomial has to have certain algebraic properties in order to

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

— AUTOSAR CONFIDENTIAL —

2. There is a natural mapping of bit-sequences into this space of polynomials.

Up to this point, the propositions on CRC Codes are summarized as follows:

to the binary operation " xor "(exclusive or)

achieve error-detection and eventually error-correction.

modulo a given generator polynomial.

<sup>k</sup>D(X)]modG(X) ⊕ R(X)modG(X)

determine the error-location and correct the codeword.

and the corresponding code polynomial C(X) we have

0 = C(X)modG(X) = [X

modulo division gives zero with remainder R(X):

(\*)

.

.

obtain

123 of 140

Performing the operation " mod G(X)" on both sides, one obtains

<span id="page-123-0"></span>**6.12.2 Euclidian Algorithm for Binary Polynomials and Bit-Sequences**

(Termination of recursion) If n < k, then choose Rn(X) = Pn(X)andM<sup>n</sup> = 0.

(Recursion n+1 –> n) Let P<sup>n</sup> + 1(X) be of maximum order n + 1.

With P(n + 1)(X) − Pn(X) = p(n + 1)Q(X)X(n − k + 1) we obtain

corresponding so that

**Euclidian Algorithm - Recursive**

is of maximum order n. Then

M(n + 1)(X)Q(X) = P(n + 1)(X).

mod Q(X) = R1(X) = P1(X) = X.

**Proof of recursion**

**Example**

124 of 140

.

.

Given a Polynomial Pn(X) = pnX<sup>n</sup> + p(n − 1)X(n − 1) + ... + p2X<sup>2</sup> + p1X + p<sup>0</sup> with coefficients in the finite field of two elements. Let Q(X) = X<sup>k</sup> + q(k − 1)X(k − 1) + q(k − 2)X(k − 2) + ... + q2X<sup>2</sup> + q1X + q<sup>0</sup> be another polynomial of exact order k>0. Let Rn(X) be the remainder of the polynomial division of maximum order k − 1 and Mn(X)

Rn(X) ⊕ Mn(X)Q(X) = P n(X)

If n+1 >= kcalculate Pn(X) = P(n+1)(X)−p(n+1)Q(X)X(n−k+1). This polynomial

P(n + 1)(X)modQ(X) = Pn(X)modQ(X)

Choose R(n + 1)(X) = P(n + 1)(X) mod Q(X)andM(n + 1)(X) so that R(n + 1)(X) ⊕

Then R(n + 1)(X) − Rn(X) = P(n + 1)(X) − M(n + 1)(X)Q(X) − Pn(X) ⊕ Mn(X)Q(X).

R(n + 1)(X) − Rn(X) = p(n + 1)Q(X)X(n − k + 1) + Mn(X)Q(X) − M(n + 1)(X)Q(X)

On the left side, there is a polynomial of maximum order k-1. On the right side Q(X) is of exact order k. This implies that both sides are trivial and equal to zero. One obtains

P(X) = P4(X) = X<sup>4</sup> + X<sup>2</sup> + X + 1b; Q(X) = X<sup>2</sup> + X + 1b; n = 4;k = 2 P3(X) = X<sup>4</sup> + X<sup>2</sup> + X + 1b − 1b(X<sup>2</sup> + X + 1b)X<sup>2</sup> = X<sup>3</sup> + X + 1b. P2(X) = X<sup>3</sup> + X + 1b − 1bX(X<sup>2</sup> + X + 1b) = X2 + 1b. P1(X) = X<sup>2</sup> + 1 − 1b(X<sup>2</sup> + X + 1) = X R(X) = P(X)

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

R(n + 1)(X) − Rn(X) = Q(X)[p(n + 1)X(n − k + 1) + Mn(X) − M(n + 1)(X)]

R(n + 1)(X) = Rn(X) (1) M(n + 1)(X) = Mn(X) + p(n + 1)X(n − k + 1) (2)

<span id="page-124-0"></span>**6.12.3 CRC calculation, Variations and Parameter**

CRC-Calculation methods are characterized as follows:

3. Start value and corresponding Polynomial S(X)

The calculation itself is organized in the following steps

implementing ALUs.

2. Generator polynomial G(X)

reflected data)

• Map Data to D(X)

rithm.

for a CRC32.

125 of 140

• Map D(X), R(X) to codeword

<span id="page-124-1"></span>**6.13 CRC Standard Parameters**

used for 8-bit, 16-bit and 32-bit CRC calculation.

Based on the Euclidian Algorithm, some variations have been developed in order to improve the calculation performance. All these variations do not improve the capability to detect or correct errors the so-called Hamming Distance of the resulting code is determined only by the generator polynomial. Variations simply optimize for different

1. Rule for Mapping of Data to a bit sequence (d(n − 1), d(n − 2), d(n − 3), ..., d1, d0) and the corresponding data polynomial D(X) (standard or reflected data).

5. Rule for mapping the resulting CRC-remainder R(X) to codeword. (Standard or

• Perform Euclidian Algorithm on X<sup>k</sup>D(X)+X(n−k−1)S(X)+A(X)and determine

This section gives a rough overview on the standard parameters that are commonly

• Polynomial: Defines the generator polynomial which is used for the CRC algo-

• Input data reflected: Defines whether the bits of each input byte are reflected

• Result data reflected: Similar to "Input data reflected " this parameter de-fines whether the bits of the CRC result are reflect-ed (see definition below). The result is reflected over 8-bit for a CRC8, over 16-bit for a CRC16 and over 32-bit

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

• CRC result width: Defines the result data width of the CRC calculation.

• Initial value: Defines the start condition for the CRC algorithm.

before being processed (see definition be-low).

4. Appendix A(X), also called XOR-value for modifying the final result.

R(X) = [X<sup>k</sup>D(X) + X(n − k − 1)S(X) + A(X)] mod G(X)

• XOR value: This Value is XORed to the final register value before the value is

• Check: This field is a check value that can be used as a weak validator of implementations of the algorithm. The field contains the checksum obtained when the ASCII values '1' '2' '3' '4' '5' '6' '7' '8' '9' corresponding to values 31h 32h 33h 34h

• Magic check: The CRC checking process calculates the CRC over the entire data block, including the CRC re-sult. An error-free data block will always result in the unique constant polynomial (magic check) -representing the CRC-result XORed

Example of magic check: calculation of SAE-J1850 CRC8 (see detailed parameters in

**–** Magic check = CRC-result XORed with 'XOR value': C4h = 3Bh xor FFh

Data reflection: It is a reflection on a bit basis where data bits are written in the reverse

nX−1 i=0

where x is the data and n the number of data bits. E.g. The reflection<sup>8</sup> of 2D16(n =8)

The reflection<sup>16</sup> of 12345678<sup>16</sup> (n =16) (000100100011010001010110011110002) is

The reflection<sup>32</sup> of 123456789ABCDEF0 (n=32) (00010010001101000101011001111000 100110101011110011011110111100002) is 0F7B3D591E6A2C48<sup>16</sup>

The reflection<sup>8</sup> of 123456789ABCDEF0 (n =8) (0001001000110100010101100111 1000100110101011110011011110111100002) is 84C2A6E195D3B7F0<sup>16</sup>

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

xi2

n−i−1

35h 36h 37h 38h 39h is fed through the specified algorithm.

with 'XOR value'-regardless of the data block content

PRS\_E2EProtocol\_CRC\_00030) over data bytes 00h 00h 00h 00h:

• CRC generation: CRC over 00h 00h 00h 00h, start value FFh:

• CRC check: CRC over 00h 00h 00h 00h 59h, start value FFh:

reflectn(X)

(000011110111101100111101010110010001111001101010001011000100100022).

(10000100110000101010011011100001100101011101001110110111111100002).

E.g. The reflection8of 2D<sup>16</sup> (n =8) 001011012is B416(101101002)

1E6A2C48<sup>16</sup> (00111100110101000101100010010002).

returned as the official check-sum.

**–** CRC-result = 59h

**–** CRC-result = 3Bh

order. The formula is:

<span id="page-126-0"></span>**6.13.1 8-bit CRC calculation**

<span id="page-126-3"></span>[Table](#page-126-3) [6.58\)](#page-126-3). c*()*

<span id="page-126-5"></span>[Table](#page-126-5) [6.60\)](#page-126-5). c*()*

127 of 140

<span id="page-126-1"></span>**6.13.1.1 8-bit SAE J1850 CRC Calculation**

<span id="page-126-4"></span>shall provide results as listed in [Table](#page-126-4) [6.59.](#page-126-4) c*()*

<span id="page-126-2"></span>**6.13.1.2 8-bit 0x2F polynomial CRC Calculation**

**[PRS\_E2E\_CRC\_00030]** d The Crc\_CalculateCRC8() function of the CRC module shall implement the CRC8 routine based on the SAE-J1850 CRC8 Standard (see

> CRC result width: 8 bits Polynomial: 1Dh Initial value: FFh Input data reflected: No Result data reflected: No XOR value: FFh Check: 4Bh Magic check: C4h

**Table 6.58: CRC Polynomial parameters for Crc\_CalculateCRC8**

**[PRS\_E2E\_CRC\_00052]** d The Crc\_CalculateCRC8() function of the CRC module

00 00 00 00 59 F2 01 83 37 0F AA 00 55 79 00 FF 55 11 B8 33 22 55 AA BB CC DD EE FF CB 92 6B 55 8C FF FF FF FF 74

**Table 6.59: CRC results for Crc\_CalculateCRC8**

**[PRS\_E2E\_CRC\_00042]** d The Crc\_CalculateCRC8H2F() function of the CRC module shall implement the CRC8 routine based on the generator polynomial 0x2F (see

> CRC result width: 8 bits Polynomial: 2Fh Initial value: FFh Input data reflected: No Result data reflected: No

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Data bytes (hexadecimal) CRC

XOR value: FFh Check: DFh Magic check: 42h

**Table 6.60: CRC Polynomial parameters for Crc\_CalculateCRC8H2F**

**[PRS\_E2E\_CRC\_00053]** d The Crc\_CalculateCRC8H2F() function of the CRC module

00 00 00 00 12 F2 01 83 C2 0F AA 00 55 C6 00 FF 55 11 77 33 22 55 AA BB CC DD EE FF 11 92 6B 55 33 FF FF FF FF 6C

**Table 6.61: CRC results for Crc\_CalculateCRC8H2F**

**[PRS\_E2E\_CRC\_00002]** d The CRC module shall implement the CRC16 routine

Note concerning the standard document: The computed FCS is equal to CRC16 XOR FFFFh when the frame is built (first complement of the CCITT-FALSE CRC16). For the verification, the CRC16 (CCITT-FALSE) is computed on the same data + FCS, and the resulting value is always 1D0Fh. Note that, if during the verification, the check would have been done on data + CRC16 (i.e. FCS XOR FFFFh) the resulting value would

CRC result width: 16

Polynomial: 1021h Initial value: FFFFh Input data reflected: No Result data reflected: No XOR value: 0000h Check: 29B1h Magic check: 0000h

**Table 6.62: CRC Polynomial parameters for Crc\_CalculateCRC16**

— AUTOSAR CONFIDENTIAL —

bits

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

based on the CCITT-FALSE CRC16 Standard (see [Table](#page-127-3) [6.62\)](#page-127-3). c*()*

<span id="page-127-3"></span>have been 0000h that is the CCITT-FALSE magic check.

Data bytes (hexadecimal) CRC

<span id="page-127-2"></span>shall provide results as listed in [Table](#page-127-2) [6.61.](#page-127-2) c*()*

<span id="page-127-0"></span>**6.13.2 16-bit CRC calculation**

128 of 140

<span id="page-127-1"></span>**6.13.2.1 16-bit CCITT-FALSE CRC16**

**[PRS\_E2E\_CRC\_00054]** d The Crc\_CalculateCRC16() function of the CRC module

00 00 00 00 84C0 F2 01 83 D374 0F AA 00 55 2023 00 FF 55 11 B8F9 33 22 55 AA BB CC DD EE FF F53F 92 6B 55 0745 FF FF FF FF 1D0F

**Table 6.63: CRC results for Crc\_CalculateCRC16**

**[PRS\_E2E\_CRC\_00003]** d The CRC module shall implement the CRC32 routine

<span id="page-128-3"></span>based on the IEEE-802.3 CRC32 Ethernet Standard (see [Table](#page-128-3) [6.64\)](#page-128-3). c*()*

Input data reflected: Yes Result data reflected: Yes

XOR value: FFFFFFFFh Check: CBF43926h Magic check\*: DEBB20E3h

**Table 6.64: CRC Polynomial parameters for Crc\_CalculateCRC32**

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the input

**[PRS\_E2E\_CRC\_00055]** d The Crc\_CalculateCRC32() function of the CRC module

00 00 00 00 2144DF1C F2 01 83 24AB9D77 0F AA 00 55 B6C9B287 00 FF 55 11 32A06212

— AUTOSAR CONFIDENTIAL —

Data bytes (hexadecimal) CRC

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

CRC result width: 32 bits Polynomial: 04C11DB7h Initial value: FFFFFFFFh

Data bytes (hexadecimal) CRC

<span id="page-128-2"></span>shall provide results as listed in [Table](#page-128-2) [6.63.](#page-128-2) c*()*

<span id="page-128-0"></span>**6.13.3 32-bit CRC calculation**

and the result

129 of 140

<span id="page-128-1"></span>**6.13.3.1 32-bit Ethernet CRC Calculation**

<span id="page-128-4"></span>shall provide results as listed in [Table](#page-128-4) [6.65.](#page-128-4) c*()*

33 22 55 AA BB CC DD EE FF B0AE863D 92 6B 55 9CDEA29B FF FF FF FF FFFFFFFF

**Table 6.65: CRC results for Crc\_CalculateCRC32**

This 32-bit CRC function is described in [14]. It has an advantage with respect to the Ethernet CRC - it has a Hamming Distance of 6 up to 4kB. **[PRS\_E2E\_CRC\_00056]** d The CRC module shall implement the CRC32 routine using the 0x1'F4'AC'FB'13

CRC result width: 32 bits

Input data reflected: Yes Result data reflected: Yes

Polynomial: F4'AC'FB'13h IInitial value: FFFFFFFFh

XOR value: FFFFFFFFh Check: 16'97'D0'6Ah Magic check\*: 90'4C'DD'BFh Hamming distance: 6, up to 4096 bytes

**Table 6.66: CRC Polynomial parameters for Crc\_CalculateCRC32P4**

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the input

There are three notations for encoding the polynomial, so to clarify, all three notations

1 Polynomial as binary 0001'0100'0010'1111'

3 Normal representation 42'F0'E1'EB'A9'EA'36'93h

— AUTOSAR CONFIDENTIAL —

2 Normal representation with high

4 Reversed reciprocal representa-

tion (=Koopman representation)

bit

(including CRC)

0000'1110'0001'1110' 1011'1010'1001'1110' 1010'0011'0110'1001'

01'42'F0'E1'EB'A9 EA'36'93h

A1'78'70'F5'D4'F5'1B'49h

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

0011

<span id="page-129-0"></span>**6.13.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation**

<span id="page-129-1"></span>(0xF4'AC'FB'13) polynomial (see [Table](#page-129-1) [6.66\)](#page-129-1). c*()*

and the result.

are shown:

1. Normal representation with high bit = hex representation of polynomial as bi-nary

**[PRS\_E2E\_CRC\_00057]** d The Crc\_CalculateCRC32P4() function of the CRC module

00 00 00 00 6FB32240h F2 01 83 4F721A25h 0F AA 00 55 20662DF8h 00 FF 55 11 9BD7996Eh 33 22 55 AA BB CC DD EE FF A65A343Dh 92 6B 55 EE688A78h FF FF FF FF FFFFFFFFh

**Table 6.67: CRC results for Crc\_CalculateCRC32P4**

This 62-bit CRC function is described in [15]. It has a good hamming distance of 4, for

**[PRS\_E2E\_CRC\_00062]** d The CRC module shall implement the CRC64 routine using the polynomial: 0x1'42'F0'E1'EB'A9'EA'36'93 (0x42'F0'E1'EB'A9'EA'36'93) (see

> Polynomial: 42'F0'E1'EB'A9'EA'36'93h Initial value: FFFFFFFFFFFFFFFFh

> XOR value: FFFFFFFFFFFFFFFFh Check: 99'5D'C9'BB'DF'19'39'FAh Magic check\*: 49'95'8C'9A'BD'7D'35'3Fh

Hamming distance: 4, up to almost 8 GB

**Table 6.68: CRC Polynomial parameters for Crc\_CalculateCRC64**

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the input

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Data bytes (hexadecimal) CRC

2. Normal representation with high bit = Koopman representation \* 2 + 1

<span id="page-130-2"></span>shall provide results as listed in [Table](#page-130-2) [6.67.](#page-130-2) c*()*

<span id="page-130-0"></span>**6.13.4 64-bit CRC calculation**

long data (see below).

<span id="page-130-3"></span>[Table](#page-130-3) [6.68\)](#page-130-3). c*()*

and the result.

131 of 140

<span id="page-130-1"></span>**6.13.4.1 64-bit ECMA polynomial CRC calculation**

CRC result width: 64 bits

Input data reflected: Yes Result data reflected: Yes

Notes:

There are three notations for encoding the polynomial, so to clarify, all three notations

0000'1110'0001'1110' 1011'1010'1001'1110' 1010'0011'0110'1001'

01'42'F0'E1'EB'A9'EA'36'93h

A1'78'70'F5'D4'F5'1B'49h

0011

1 Polynomial as binary 0001'0100'0010'1111'

3 Normal representation 42'F0'E1'EB'A9'EA'36'93h

**Table 6.69: CRC polynomial notations**

1. Normal representation with high bit = hex representation of polynomial as bi-nary

**[PRS\_E2E\_CRC\_00063]** d The Crc\_CalculateCRC64() function of the CRC module

<span id="page-131-0"></span>Data bytes (hexadecimal) CRC 00 00 00 00 F4A586351E1B9F4Bh F2 01 83 319C27668164F1C6h 0F AA 00 55 54C5D0F7667C1575h 00 FF 55 11 A63822BE7E0704E6h 33 22 55 AA BB CC DD EE FF 701ECEB219A8E5D5h 92 6B 55 5FAA96A9B59F3E4Eh FF FF FF FF FFFFFFFF00000000h

**Table 6.70: CRC results for Crc\_CalculateCRC64**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

2. Normal representation with high bit = Koopman representation \* 2 + 1

2 Normal representation with high

4 Reversed reciprocal representa-

tion (=Koopman representation)

bit

shall provide results as listed in [Table](#page-131-0) [6.70.](#page-131-0) c*()*

are shown:

Notes:

<span id="page-132-0"></span>**7 E2E API specification**

<span id="page-132-1"></span>**7.1 API of middleware to applications**

<span id="page-132-5"></span>provides an additional output object providing E2E check results.

• middleware\_receive(out dataRecord, out e2eResult)

values are: VALID, DEINIT, NODATA, INIT, INVALID.

<span id="page-132-3"></span>**[PRS\_E2E\_00322]** d The e2eResult shall contain pieces of information:

chapter is split into two parts.

dataRecord, a set of functions:

ABLE, NONEWDATA.

c*[\(RS\\_E2E\\_08534\)](#page-15-2)*

c*[\(RS\\_E2E\\_08534\)](#page-15-2)*

<span id="page-132-2"></span>**7.2 API of E2E**

where:

133 of 140

requesting to protect its data.

• middleware\_send(in dataRecord)

This chapter defines an abstract API of E2E supervision. E2E is supposed to be invoked by middleware, but the results of checks are visible to the application, so this

The API to the applications is imposed by the middleware (e.g. RTE or ARA). E2E

**[PRS\_E2E\_USE\_00321]** d The middleware shall provide, for each exchanged

• e2eStatus: Profile-independent status of the reception on one single Data in one cycle. Possible values are: OK, REPEATED, WRONGSEQUENCE, NOTAVAIL-

• e2eState: Status of the communication channel exchanging the data. Possible

The E2E interface is independent from any middleware. It is designed with SOME/IP in mind, but it could work for any other middleware or software services, e.g. a database

The interface between the middleware and E2E operates on the serialized data, where:

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-132-4"></span>E2E adds E2E header (sender side) and E2E check E2E header (receiver side).

**[PRS\_E2E\_00323]** d E2E protocol shall provide the following interface:

• E2E\_protect(in dataID, inout serializedData): e2eResult

• E2E\_check(in dataID, inout serializedData)

• dataID is a unique identifier of the exchanged data/information. In case of multiple instantiation, each single instance gets typically a separate dataID, even if the

• serializedData - vector/array of serialized data, where E2E header is located, next

• e2eResult - result of E2E checks, see previous section for the definition.

<span id="page-133-0"></span>The middleware is responsible to provide an adaptation to E2E functional interface.

**[PRS\_E2E\_00318]** d The middleware shall determine the DataID of the currently ex-

For example, in case of vsomeip, it needs to determine DataID based on servicei-

**[PRS\_E2E\_00319]** d The middleware invoke E2E functions providing them the DataID

**[PRS\_E2E\_00320]** d On the receiver side, the middleware shall provide the e2eResult

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

same type of information is transmitted

changed information. c*[\(RS\\_E2E\\_08534\)](#page-15-2)*

<span id="page-133-2"></span>together with the data. c*[\(RS\\_E2E\\_08534\)](#page-15-2)*

determined by E2E to the receiver. c*[\(RS\\_E2E\\_08534\)](#page-15-2)*

to serialized data

<span id="page-133-1"></span>d/eventid/instanceid tuple.

134 of 140

c*[\(RS\\_E2E\\_08534\)](#page-15-2)*

<span id="page-134-0"></span>**8 Configuration Parameters**

<span id="page-134-1"></span>ration options.

in [Table](#page-134-2) [8.1](#page-134-2) c*[\(RS\\_E2E\\_08534\)](#page-15-2)*

dataID 1, 4, 5,

dataLength 1, 2, 5,

offset 2, 4, 5,

maxDeltaCounter 4, 5, 6,

**Parameters of legacy profiles**

**Parameters of E2E State Machine**

maxNoNewOrRepeated-

Data

135 of 140

<span id="page-134-2"></span>**Parameters Profile Description**

6, 7, 11

11, 22

6, 7, 22

7, 11, 12

E2E supervision has the following configuration options for each protected data. Note that it is platform-specific how middleware associates a middleware communication

For each DataID, which uniquely represents data exchanged, there is a set of configu-

**[PRS\_E2E\_00324]** d The options for a E2E-protected data shall be available as defined

appear only once in the configuration. profileName all This represents the identification of the concrete E2E profile. Possible profiles: 1 (only CP), 2 (only CP), 4, 5, 6, 7, 11, 22.

For fixed size data: length of data in bits.

dataIdList 2, 22 List of 16 dataID values, where a a different value is transmitted depending on

dataIdMode 1, 11 This attribute describes the inclusion mode that is used to include the two-byte Data ID in E2E communication protection.

and the previous valid message.

maxDeltaCounterInit 1, 2 Initial maximum allowed gap between two counter values of two consecutively

syncCounterInit 1, 2 The number of messages required for validating the consistency of the counter

profileBehavior 1, 2 Mapping of specific profile status values to unified profileStatus. False: legacy

5

— AUTOSAR CONFIDENTIAL —

AUTOSAR Classic Platform Release 4.2.

Offset of the E2E header in the Data[] array in bits.

This represents a unique numerical identifier. Note: ID is used for protection against masquerading. The details concerning the maximum number of values (this information is specific for each E2E profile) applicable for this attribute are controlled by a semantic constraint that depends on the category of the EndToEnd-

dataId is used as a unique identifier of a configuration object. One dataId can

Maximum allowed difference between the counter value of the current message

received valid Data. The maxDeltaCounter is increased on each reception try but only reset when receiving a valid message. This is to compensate for and tolerate

behavior, as before AUTOSAR Classic Platform Release 4.2,True: mapping according to new profiles (profile 4 and newer) interpretation of status, introduced in

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

1, 2 The maximum amount of missing or repeated Data which the receiver does not

expect to exceed under normal communication conditions.

after exceeding the maxNoNewOrRepeatedData threshold.

channel (e.g. I-PDU or event) with E2E communication protection.

Protection.

minDataLength 4, 6, 7 For variable size data: minimum length of data in bits. maxDataLength 4, 6, 7 For variable size data: maximum length of data in bits.

counter value.

counterOffset 1, 11 Offset of the counter in the Data[] array in bits. crcOffset 1, 11 Offset of the CRC in the Data[] array in bits.

dataIdNibbleOffset 1, 11 Offset of the dataID nibble in the Data[] array in bits.

lost messages.

4

maxErrorStateInit Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSize checks, for the state E2E\_SM\_INIT. maxErrorStateInvalid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSize checks, for the state E2E\_SM\_INVALID. maxErrorStateValid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSize checks, for the state E2E\_SM\_VALID. minOkStateInit Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined, within the last WindowSize checks, for the state E2E\_SM\_INIT. minOkStateInvalid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

within the last WindowSize checks, for the state E2E\_SM\_INVALID.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

minOkStateValid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined, within the last WindowSize checks, for the state E2E\_SM\_VALID. **Table 8.1: E2E configuration parameters**

136 of 140

windowSize Size of the monitoring window (ProfileStatus circular buffer) for the state machine.

<span id="page-136-0"></span>**9 Protocol usage and guidelines**

[chapter](#page-18-0) [6](#page-18-0) also provides several requirements on usage.

<span id="page-136-1"></span>**9.1 E2E and SOME/IP**

limited to fixed length messages.

of the serialized SOME/IP message.

2. Protocol Version [8 bit]

3. Interface Version [8 bit]

4. Message Type [8 bit]

5. Return Code [8 bit]

c*[\(RS\\_E2E\\_08540\)](#page-17-0)*

137 of 140

6. Payload [variable size]

<span id="page-136-2"></span>**9.2 Periodic use of E2E check**

checks are derived). c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

1. Request ID (Client ID / Session ID) [32 bit]

header exactly after the Return Code. c*[\(RS\\_E2E\\_08540\)](#page-17-0)*

This chapter contains requirements on usage of E2E Supervision when designing and implementing safety-related systems, which are depending on E2E communication protection and which are not directly related to some specific functionality. Note that

For the combination of E2E communication protection with SOME/IP, there needs to be a common definition of the on-wire protocol. Depending on architecture properties,

In general, all available E2E profiles can be used in combination with SOME/IP. However, they may have limitations, as for the maximum usable length of data, or being

**[PRS\_E2E\_USE\_00236]** d The E2E CRC shall be calculated over the following parts

<span id="page-136-5"></span>**[PRS\_E2E\_USE\_00237]** d The E2E header shall be placed after the Return Code depending on the chosen Offset value. The default Offset is 64 bit, which puts the E2E

<span id="page-136-3"></span>**[PRS\_E2E\_USE\_00325]** d The E2E check function shall be invoked at least once within FTTI (FTTI is for the safety goals from which the requirements for this E2E

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

the implementing components need to be configured and used accordingly.

<span id="page-136-4"></span>The size of the E2E Header is dependent on the selected E2E profile.

<span id="page-137-0"></span>**9.3 Error handling**

Supervision. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

E2E Profile 1 and 11 32B E2E Profile 2 and 22 32B E2E Profile 4 4 kB E2E Profile 5 4 kB E2E Profile 6 4 kB E2E Profile 7 4 MB

by the user.

138 of 140

<span id="page-137-2"></span>bit CRC, the burst error detection is up to 8 bits.

The E2E Supervision itself does not handle detected communication errors. It only detects such errors for single received data elements and returns this information to the callers (e.g. SW-Cs), which have to react appropriately. A general standardization

<span id="page-137-4"></span>**[PRS\_E2E\_USE\_00235]** d The user (caller) of E2E Supervision, in particular the receiver, shall provide the error handling mechanisms for the faults detected by the E2E

The length of the message and the achieved hamming distance for a given CRC are related. To ensure the required diagnostic coverage the maximum length of data elements protected by a CRC needs to be selected appropriately. The E2E profiles are

All length values stated in this section are based on assumptions on suitable hamming distances for specific scenarios, without explicitly listing those assumptions. As such,

<span id="page-137-5"></span>**E2E Profile Suggested maximum applicable length including control**

**Table 9.1: E2E maximum data length**

In E2E Profiles 1 and 2, the Hamming Distance is 2, up to the given lengths. Due to 8

**[PRS\_E2E\_UC\_00051]** d In case of inter-ECU communication over FlexRay, the length of the complete Data (including application data, CRC and counter) protected by E2E

This requirement only contains a reasonable maximum length evaluated during the design of the E2E profiles. The responsibility to ensure the adequacy of the implemented E2E communication protection using E2E Supervision for a particular system remains

<span id="page-137-3"></span>**[PRS\_E2E\_UC\_00466]** d In case of inter-ECU communication over FlexRay, CAN, CAN FD, Ethernet suggested max. data length can be adopted (extended or reduced)

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Profile 1 or E2E Profile 2 should not exceed 32 bytes. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

**fields for inter-ECU communication**

intended to protect inter-ECU communication with lengths as listed in [Table](#page-137-5) [9.1](#page-137-5)

of the error handing of an application is usually not possible.

<span id="page-137-1"></span>**9.4 Maximal lengths of Data, communication buses**

actual suitable values may differ based on the use case scenarios.

if it can by justified by an analysis of a particular use case or network architecture. c

**[PRS\_E2E\_UC\_00061]** d In case of CAN or LIN the length of the complete data element (including application data, CRC and counter) protected by E2E Profile 1 should

<span id="page-138-3"></span>**[PRS\_E2E\_UC\_00351]** d The length of the complete Data (including application data and E2E header) protected by E2E Profile 4, 5 or 6 shall not exceed 4kB. c

**[PRS\_E2E\_UC\_00316]** d The length of the complete Data (including application data and E2E header) protected by E2E Profile 7 shall not exceed 4MB. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-138-4"></span>**[PRS\_E2E\_UC\_00236]** d When using E2E Supervision, the designer of the functional or technical safety concept of a particular system using E2E Supervision shall evaluate the maximum permitted length of the protected Data in that system, to ensure an

Thus, the specific maximum lengths for a particular system may be shorter (or maybe in some rare cases even longer) than the recommended maximum applicable lengths

If the protected data length exceeds the network bus frame limit (or payload limit), the data can be segmented on the sender side after the E2E communication protection, and be assembled on the receiver side before the E2E evaluation. The possible faults happening during segmentation/desegmentation can be considered as "corruption of

**[PRS\_E2E\_UC\_00170]** d When designing the functional or technical safety concept of a particular system any user of E2E shall ensure that the transmission of one undetected erroneous data element in a sequence of data elements between sender and receiver, protected with profile 1, 11, 2, 22, will not directly lead to the violation of a

In other words, SW-C shall be able to tolerate the reception of one erroneous data element, which error was not detected by the E2E Supervision. What is not required is that an SW-C tolerates two consecutive undetected erroneous data elements, because it is enough unlikely that two consecutive Data are wrong AND that for both Data the

When using LIN as the underlying communication network the residual error rate on protocol level is several orders of magnitude higher (compared to FlexRay and CAN) for the same bit error rate on the bus. The LIN checksum compared to the protocol CRC of FlexRay (CRC-24) and CAN (CRC-15) has different properties (e.g. hamming distance) resulting in a higher number of undetected errors coming from the bus (e.g. due to EMV). In order to achieve a maximum allowed residual error rate on application level, different error detection capabilities of the application CRC may be necessary,

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-138-1"></span>depending on the strength of the protection on the bus protocol level.

<span id="page-138-0"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

<span id="page-138-2"></span>*[\(RS\\_E2E\\_08528\)](#page-13-1)*

defined for the E2E Profiles.

safety goal of this system. c*()*

error remains undetected by the E2E Supervision.

information".

139 of 140

not exceed 8 bytes. c*[\(RS\\_E2E\\_08528\)](#page-13-1)*

appropriate error detection capability. c*[\(RS\\_E2E\\_08539\)](#page-15-1)*

**[PRS\_E2E\_UC\_00237]** d Any user of E2E Supervision shall ensure, that within one implementation of a communication network every safety-related Data, protected by E2E Supervision, has a unique Data ID (E2E Profiles 1, 4, 5, 6, 7, 11) or a unique

E2E Profile 1 with E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH and E2E Profile 11 with E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH uses an implicit 2-byte Data ID, over which CRC8 is calculated. As a CRC over two different 2-byte numbers may result with the same CRC, some precautions must be taken by the user. See

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

PRS\_E2EProtocol\_USE\_00072 and PRS\_E2EProtocol\_USE\_00073.

DataIDList[] (E2E Profiles 2, 22). c*[\(RS\\_E2E\\_08528\)](#page-13-1)*