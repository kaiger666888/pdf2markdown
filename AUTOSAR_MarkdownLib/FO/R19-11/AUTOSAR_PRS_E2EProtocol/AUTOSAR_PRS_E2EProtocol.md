**Document Title** E2E Protocol Specification

**Document Change History**

• Introduction of Constraints for Client-Server Communication.

• Incorporated new configuration

P01 and P11, P02 and P22. • Changed Document Status from

• clarification on choosing suitable maximum data lengths for E2E

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

functionality to provide a mechanism for replicating received E2E Errors.

options for switching between valid

• Fixed interoperability issues between

• Added E2E\_PXXForward

and invalid state of E2E-Statemachine.

Final to published.

profiles.

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 1.5.1

1 of 185

**Document Identification No** 849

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

to them

profile

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2 of 185

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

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

3 of 185

writing from the publisher.

**Table of Contents**

4 of 185

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-10-3) 11

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Background information concerning functional safety](#page-11-1) . . . . . . . . . . 12 [4.3.1 Functional safety and communication](#page-11-2) . . . . . . . . . . . . . 12 [4.3.2 Sources of faults in E2E communication](#page-12-0) . . . . . . . . . . . . 13 [4.3.2.1 Software faults](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13 [4.3.2.2 Random hardware faults](#page-12-2) . . . . . . . . . . . . . . . . 13 [4.3.2.3 External influences, environmental stress](#page-12-3) . . . . . . 13 [4.3.3 Communication faults](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.3.1 Repetition of information](#page-13-1) . . . . . . . . . . . . . . . . 14 [4.3.3.2 Loss of information](#page-13-2) . . . . . . . . . . . . . . . . . . . 14 [4.3.3.3 Delay of information](#page-13-3) . . . . . . . . . . . . . . . . . . 14 [4.3.3.4 Insertion of information](#page-13-4) . . . . . . . . . . . . . . . . . 14 [4.3.3.5 Masquerading](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.3.6 Incorrect addressing](#page-13-6) . . . . . . . . . . . . . . . . . . 14 [4.3.3.7 Incorrect sequence of information](#page-13-7) . . . . . . . . . . . 14 [4.3.3.8 Corruption of information](#page-14-0) . . . . . . . . . . . . . . . 15

[4.3.3.9 Asymmetric information sent from a sender to multi-](#page-14-1)

[4.3.3.10 Information from a sender received by only a subset](#page-14-2)

[5 Requirements Tracing](#page-15-0) 16

[6 Functional specification](#page-21-0) 22

— AUTOSAR CONFIDENTIAL —

[6.1 Overview of communication protection](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [6.2 Overview of E2E Profiles](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [6.2.1 Error detection](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.3 Specification of E2E Profile 1 \(Only for CP\)](#page-23-0) . . . . . . . . . . . . . . . 24 [6.3.1 Data Layout](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.3.2 Counter](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.3.3 Data ID](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.3.4 CRC calculation](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.3.5 Timeout detection](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28

[4.3.3.11 Blocking access to a communication channel](#page-14-3) . . . . 15

[ple receivers](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . 15

[of the receivers](#page-14-2) . . . . . . . . . . . . . . . . . . . . . 15

[6.3.6 E2E Profile 1 variants](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [6.3.7 E2E\\_P01Protect](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.3.8 Calculate CRC](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.3.9 E2E\\_P01Forward](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.3.10 E2E\\_P01Check](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.10.1 Profile 1 Check Status Enumeration](#page-41-0) . . . . . . . . . 42 [6.3.11 E2E Profile 1 Protocol Examples](#page-42-0) . . . . . . . . . . . . . . . . 43 [6.3.11.1 DataIDMode set to E2E\\_P01\\_DATAID\\_ALT](#page-43-0) . . . . . 44 [6.3.11.2 DataIDMode set to E2E\\_P01\\_DATAID\\_LOW](#page-43-1) . . . . . 44 [6.3.11.3 DataIDMode set to E2E\\_P01\\_DATAID\\_NIBBLE](#page-44-0) . . . 45

[6.4 Specification of E2E Profile 2 \(only for CP\)](#page-44-1) . . . . . . . . . . . . . . . . 45 [6.4.1 E2E\\_P02Protect](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [6.4.2 E2E\\_P02Forward](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [6.4.3 E2E\\_P02Check](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.4.3.1 Profile 2 Check Status Enumeration](#page-59-0) . . . . . . . . . 60 [6.4.4 E2E Profile 2 Protocol Examples](#page-61-0) . . . . . . . . . . . . . . . . 62 [6.5 Specification of E2E Profile 4](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [6.5.1 Data Layout](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [6.5.1.1 User data layout](#page-63-1) . . . . . . . . . . . . . . . . . . . . 64 [6.5.1.2 Header layout](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . 64 [6.5.2 Counter](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.5.3 Data ID](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.5.4 Length](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [6.5.5 CRC](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [6.5.6 Timeout detection](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . 66 [6.5.7 E2E Profile 4 variants](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [6.5.8 E2E\\_P04Protect](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . 67 [6.5.9 E2E\\_P04Forward](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.5.10 E2E\\_P04Check](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [6.5.10.1 Profile 4 Check Status Enumeration](#page-79-0) . . . . . . . . . 80 [6.5.11 E2E Profile 4 Protocol Examples](#page-79-1) . . . . . . . . . . . . . . . . 80 [6.6 Specification of E2E Profile 5](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [6.6.1 Data Layout](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [6.6.1.1 User data layout](#page-81-1) . . . . . . . . . . . . . . . . . . . . 82 [6.6.1.2 Header layout](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . 82 [6.6.2 Counter](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [6.6.3 Data ID](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [6.6.4 Length](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [6.6.5 CRC](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [6.6.6 Timeout detection](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . 84 [6.6.7 E2E\\_P05Protect](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.6.8 E2E\\_P05Forward](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . 88 [6.6.9 E2E\\_P05Check](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.6.9.1 Profile 5 Check Status Enumeration](#page-93-0) . . . . . . . . . 94 [6.6.10 E2E Profile 5 Protocol Examples](#page-94-0) . . . . . . . . . . . . . . . . 95 [6.7 Specification of E2E Profile 6](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . 96

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[6.7.1 Data Layout](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [6.7.1.1 User data layout](#page-96-1) . . . . . . . . . . . . . . . . . . . . 97 [6.7.1.2 Header layout](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . 97 [6.7.2 Counter](#page-96-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [6.7.3 Data ID](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [6.7.4 Length](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [6.7.5 CRC](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [6.7.6 Timeout detection](#page-98-2) . . . . . . . . . . . . . . . . . . . . . . . . 99 [6.7.7 E2E\\_P06Protect](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . 100 [6.7.8 E2E\\_P06Forward](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [6.7.9 E2E\\_P06Check](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . 106 [6.7.9.1 Profile 6 Check Status Enumeration](#page-110-0) . . . . . . . . . 111 [6.7.10 E2E Profile 6 Protocol Examples](#page-110-1) . . . . . . . . . . . . . . . . 111 [6.8 Specification of E2E Profile 7](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . 112 [6.8.1 Data Layout](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [6.8.1.1 User data layout](#page-112-1) . . . . . . . . . . . . . . . . . . . . 113 [6.8.1.2 Header layout](#page-112-2) . . . . . . . . . . . . . . . . . . . . . . 113 [6.8.2 Counter](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [6.8.3 Data ID](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [6.8.4 Length](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [6.8.5 CRC](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [6.8.6 Timeout detection](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . 115 [6.8.7 E2E Profile 7 variants](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . 116 [6.8.8 E2E\\_P07Protect](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [6.8.9 E2E\\_P07Forward](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . 121 [6.8.10 E2E\\_P07Check](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . 124 [6.8.10.1 Profile 7 Check Status Enumeration](#page-128-0) . . . . . . . . . 129 [6.8.11 E2E Profile 7 Protocol Examples](#page-128-1) . . . . . . . . . . . . . . . . 129 [6.9 Specification of E2E Profile 11](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . 130 [6.9.1 Data Layout](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [6.9.1.1 User data layout](#page-130-1) . . . . . . . . . . . . . . . . . . . . 131 [6.9.1.2 Header layout](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . 132 [6.9.2 Counter](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [6.9.3 Data ID](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [6.9.4 Length](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [6.9.5 CRC](#page-133-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [6.9.6 Timeout detection](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . 135 [6.9.7 E2E\\_P11Protect](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . . . . 135 [6.9.8 E2E\\_P11Forward](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . 139 [6.9.9 E2E\\_P11Check](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . 142 [6.9.9.1 Profile 11 Check Status Enumeration](#page-146-0) . . . . . . . . . 147 [6.9.10 E2E Profile 11 Protocol Examples](#page-146-1) . . . . . . . . . . . . . . . 147 [6.9.10.1 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE](#page-147-0) . . . . 148

[6.9.10.2 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE, Off-](#page-148-0)

[6.10 Specification of E2E Profile 22](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . 149

— AUTOSAR CONFIDENTIAL —

6 of 185

[set set to 64](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . 149

[6.10.1 Data Layout](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [6.10.1.1 User data layout](#page-149-1) . . . . . . . . . . . . . . . . . . . . 150 [6.10.1.2 Header layout](#page-149-2) . . . . . . . . . . . . . . . . . . . . . . 150 [6.10.2 Counter](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [6.10.3 Data ID](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [6.10.4 Length](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [6.10.5 CRC](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [6.10.6 Timeout detection](#page-151-2) . . . . . . . . . . . . . . . . . . . . . . . . 152 [6.10.7 E2E\\_P22Protect](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . . . 153 [6.10.8 E2E\\_P22Forward](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . 156 [6.10.9 E2E\\_P22Check](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . 159 [6.10.9.1 Profile 22 Check Status Enumeration](#page-163-0) . . . . . . . . . 164 [6.10.10 E2E Profile 22 Protocol Examples](#page-164-0) . . . . . . . . . . . . . . . 165 [6.10.10.1 Offset set to 64](#page-165-0) . . . . . . . . . . . . . . . . . . . . . 166

[6.11 Specification of E2E state machine](#page-165-1) . . . . . . . . . . . . . . . . . . . . 166 [6.11.1 Overview of the state machine](#page-165-2) . . . . . . . . . . . . . . . . . 166 [6.11.2 State machine specification](#page-166-0) . . . . . . . . . . . . . . . . . . . 167 [6.11.2.1 E2E State Machine Status Enumeration](#page-171-0) . . . . . . . 172

[6.11.2.2 Profile specific Check Status to State Machine Check](#page-171-1)

[7 E2E API specification](#page-175-0) 176

[8 Configuration Parameters](#page-177-0) 178

[9 Protocol usage and guidelines](#page-180-0) 181

[A Constraint History](#page-183-0) 184

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

7 of 185

[A.1 Constraint History R19-11](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . 184 [A.1.1 Added Constraints](#page-183-2) . . . . . . . . . . . . . . . . . . . . . . . . 184 [A.1.2 Changed Constraints](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . 185 [A.1.3 Deleted Constraints](#page-184-1) . . . . . . . . . . . . . . . . . . . . . . . 185 [A.1.4 Added Specification Items](#page-184-2) . . . . . . . . . . . . . . . . . . . 185 [A.1.5 Changed Specification Items](#page-184-3) . . . . . . . . . . . . . . . . . . 185 [A.1.6 Deleted Specification Items](#page-184-4) . . . . . . . . . . . . . . . . . . . 185

[7.1 API of middleware to applications](#page-175-1) . . . . . . . . . . . . . . . . . . . . . 176 [7.2 API of E2E](#page-175-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176

[8.1 General Constraints](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [8.1.1 E2E-Statemachine Settings](#page-178-1) . . . . . . . . . . . . . . . . . . . 179

[9.1 E2E and SOME/IP](#page-180-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [9.2 Client-Server Communication](#page-180-2) . . . . . . . . . . . . . . . . . . . . . . . 181 [9.3 Periodic use of E2E check](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . 182 [9.4 Error handling](#page-181-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [9.5 Maximal lengths of Data, communication buses](#page-181-2) . . . . . . . . . . . . . 182

[Status mappings](#page-171-1) . . . . . . . . . . . . . . . . . . . . 172

Receiver

upper Communication Layers

E2E Communication Protection

**Lower Communication Layers**

**MCU Hardware**

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-7-0"></span>**1 Introduction and functional overview**

communication lines or other communication infrastructure.

munication layers (e.g. RTE, IOC, COM and network stacks).

ECU 1 ECU 2 Sender

> E2E Communication Protection

upper Communication Layers

**Lower Communication Layers**

**MCU Hardware**

munication having requirements up to ASIL D.

tines.

8 of 185

The concept of E2E communication protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults on the communication link (see [Figure](#page-7-1) [1.1\)](#page-7-1). Faults detected between a sender and a receiver using E2E communication protection include systematic software faults, such as faults that are introduced on the lower communication layers of sender or receiver, and random hardware faults introduced by the MCU hardware, communication peripherals, transceivers,

Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), and systematic faults of the lower com-

> **Communication Infrastructure**

<span id="page-7-1"></span>**Figure 1.1: Overview of E2E communication protection between a sender and a receiver**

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

9 of 185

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

Data ID An identifier that uniquely identifies the message / data element /

tion Management that are not included in the [\[1,](#page-10-5) AUTOSAR glossary].

data.

Loss A message was not received

Repetition The same message was received more than once

Insertion Unexpected information or an extra message was inserted

Masquerade non-authentic information is accepted as authentic information

Incorrect addressing information is accepted from an incorrect sender or by an incor-

Asymmetric information Receivers do receive different information from the same sender

Subset Information from a sender received by only a subset of the re-

**Table 2.1: table:acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Delay A message was received later than expected

by a receiver.

rect receiver.

Corruption A communication fault, which changes information

ceivers

Blocking Blocking access to a communication channel

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

time

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-10-6"></span>[2] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

AUTOSAR\_SWS\_E2ELibrary

2. CCITT-FALSE 16-bit CRC. Refer to:

Public data networks - Interfaces

public data networks by dedicated circuit

[25-199610-I!!PDF-E&type=items](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

<span id="page-10-3"></span>**4 Constraints and assumptions**

3. IEEE 802.3 Ethernet 32-bit CRC

<span id="page-10-4"></span>**4.1 Limitations**

error handling.

11 of 185

<span id="page-10-2"></span>**3.2 Related specification**

1. SAE-J1850 8-bit CRC

<span id="page-10-5"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-7"></span>[3] Specification of SW-C End-to-End Communication Protection Library

ITU-T Recommendation X.25 (1096) (Previously "CCITT Recommendation") SERIES X: DATA NETWORKS AND OPEN SYSTEM COMMUNICATION

Interface between Data Terminal Equipment (DTE) and Data Circuit-terminating Equipment (DCE) for terminals operating in the packet mode and connected to

Section 2.2.7.4 "Frame Check Sequence (FCS) field" and Appendix I "Examples

[http://www.itu.int/rec/dologin\\_pub.asp?lang=e&id=T-REC-X.](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

4. "32-Bit Cyclic Redundancy Codes for Internet Applications" [Koopman 2002]

lon University <https://users.ece.cmu.edu/~koopman/crc/>

5. Collection and evaluation of CRC polynomials by Philip Koopman, Carnegie Mel-

E2E communication protection is limited to periodic or semi-periodic data communication paradigm, where the receiver (subscriber) has an expectancy on the regular reception of data and in case of communication loss/timeout or error, it performs an

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

of data link layer transmitted bit patterns by the DCE and the DTE"

Data communication is called sender/receiver in Classic Platform, and it is called event communication in Adaptive Platform. Note that the word event is a bit confusing as a

This means, not all protection methods are supported for client-server (methods) as

The E2E supervision is applicable for the realization of safety-related automotive systems implemented by various SW-Cs distributed across different ECUs in a vehicle, interacting via communication links. The Supervision may also be used for intra-ECU communication (e.g. between memory partitions, processes, OSes/VMs in the same

This chapter provides some safety background information considered during the design of the E2E supervision, including the fault model for communication and definition

With respect to the exchange of information in safety-related systems, the mechanisms for the in-time detection of causes for faults, or effects of faults as listed below, can be used to design suitable safety concepts, e.g. to achieve freedom from interference between system elements sharing a common communication infrastructure (see ISO

<span id="page-11-1"></span>**4.3 Background information concerning functional safety**

periodic communication is required.

of sources of faults.

26262-6:2011, annex D.2.4):

• loss of information;

• delay of information;

• insertion of information;

• corruption of information;

12 of 185

• incorrect sequence of information;

• repetition of information;

well as non-periodic data communication.

<span id="page-11-0"></span>**4.2 Applicability to car domains**

micorcontroller, between CPU cores or microcontrollers).

<span id="page-11-2"></span>**4.3.1 Functional safety and communication**

• masquerade or incorrect addressing of information;

• asymmetric information sent from a sender to multiple receivers;

• information from a sender received by only a subset of the receivers;

— AUTOSAR CONFIDENTIAL —

• blocking access to a communication channel.

E2E communication protection aims to detect and mitigate the causes for or effects of

Software like, communication stack modules and RTE, may contain faults, which are

Systematic faults may occur in any stage of the system's life cycle including specification, design, manufacturing, operation, and maintenance, and they will always appear when the circumstances (e.g. trigger conditions for the root-cause) are the same. The consequences of software faults can be failures of the communication, like interruption of sending of data, overrun of the receiver (e.g. buffer overflow), or underrun of the sender (e.g. buffer empty). To prevent (or to handle) resulting failures the appropriate technical measures to detect and handle such faults (e.g. program flow monitoring or

A random hardware fault is typically the result of electrical overload, degradation, aging or exposure to external influences (e.g. environmental stress) of hardware parts. A random hardware fault cannot be avoided completely, but its probability can be evaluated

This includes influences like EMI, ESD, humidity, corrosion, temperature or mechanical

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

and appropriate technical measures can be implemented (e.g. diagnostics).

<span id="page-12-3"></span>**4.3.2.3 External influences, environmental stress**

<span id="page-12-0"></span>**4.3.2 Sources of faults in E2E communication**

3. transient faults due to external influences.

These three sources are described in the sections below.

communication faults arising from:

2. (random) hardware faults,

<span id="page-12-1"></span>**4.3.2.1 Software faults**

of a systematic nature.

1. (systematic) software faults,

E2E supervision) have to be considered.

<span id="page-12-2"></span>**4.3.2.2 Random hardware faults**

stress (e.g. vibration).

<span id="page-13-0"></span>**4.3.3 Communication faults**

<span id="page-13-1"></span>**4.3.3.1 Repetition of information**

from a stream of transmitted information.

<span id="page-13-2"></span>**4.3.3.2 Loss of information**

<span id="page-13-3"></span>**4.3.3.3 Delay of information**

<span id="page-13-4"></span>**4.3.3.4 Insertion of information**

transmitted information.

<span id="page-13-5"></span>**4.3.3.5 Masquerading**

tic information by a receiver.

<span id="page-13-6"></span>**4.3.3.6 Incorrect addressing**

stream of transmitted information.

<span id="page-13-7"></span>**4.3.3.7 Incorrect sequence of information**

or by an incorrect receiver.

14 of 185

Relevant faults related to the exchange of information are listed in this section.

A type of communication fault, where information is received more than once.

A type of communication fault, where information or parts of information are removed

A type of communication fault, where information is received later than expected.

A type of communication fault, where additional information is inserted into a stream of

A type of communication fault, where non-authentic information is accepted as authen-

A type of communication fault, where information is accepted from an incorrect sender

A type of communication fault, which modifies the sequence of the information in a

— AUTOSAR CONFIDENTIAL —

<span id="page-14-0"></span>**4.3.3.8 Corruption of information**

the same sender.

blocked.

15 of 185

A type of communication fault, which changes information.

<span id="page-14-3"></span>**4.3.3.11 Blocking access to a communication channel**

<span id="page-14-1"></span>**4.3.3.9 Asymmetric information sent from a sender to multiple receivers**

A type of communication fault, where receivers do receive different information from

<span id="page-14-2"></span>**4.3.3.10 Information from a sender received by only a subset of the receivers**

A type of communication fault, where some receivers do not receive the information.

A type of communication fault, where the access to a communication channel is

— AUTOSAR CONFIDENTIAL —

[\[PRS\\_E2E\\_00012\]](#page-22-1) [\[PRS\\_E2E\\_00075\]](#page-24-2) [\[PRS\\_E2E\\_00076\]](#page-24-3) [\[PRS\\_E2E\\_00085\]](#page-25-1) [\[PRS\\_E2E\\_00117\]](#page-45-0) [\[PRS\\_E2E\\_00118\]](#page-45-1) [\[PRS\\_E2E\\_00119\]](#page-46-0) [\[PRS\\_E2E\\_00120\]](#page-46-1) [\[PRS\\_E2E\\_00121\]](#page-46-2) [\[PRS\\_E2E\\_00122\]](#page-46-3) [\[PRS\\_E2E\\_00123\]](#page-46-4) [\[PRS\\_E2E\\_00124\]](#page-46-5) [\[PRS\\_E2E\\_00125\]](#page-46-6) [\[PRS\\_E2E\\_00126\]](#page-47-1) [\[PRS\\_E2E\\_00127\]](#page-48-0) [\[PRS\\_E2E\\_00128\]](#page-48-1) [\[PRS\\_E2E\\_00129\]](#page-48-2) [\[PRS\\_E2E\\_00130\]](#page-48-3) [\[PRS\\_E2E\\_00132\]](#page-48-4) [\[PRS\\_E2E\\_00133\]](#page-48-5) [\[PRS\\_E2E\\_00134\]](#page-50-1) [\[PRS\\_E2E\\_00135\]](#page-56-0) [\[PRS\\_E2E\\_00136\]](#page-56-1) [\[PRS\\_E2E\\_00137\]](#page-56-2) [\[PRS\\_E2E\\_00138\]](#page-56-3) [\[PRS\\_E2E\\_00139\]](#page-56-4) [\[PRS\\_E2E\\_00140\]](#page-57-0) [\[PRS\\_E2E\\_00141\]](#page-57-1) [\[PRS\\_E2E\\_00142\]](#page-57-2) [\[PRS\\_E2E\\_00143\]](#page-57-3) [\[PRS\\_E2E\\_00145\]](#page-57-4) [\[PRS\\_E2E\\_00146\]](#page-57-5) [\[PRS\\_E2E\\_00147\]](#page-57-6) [\[PRS\\_E2E\\_00148\]](#page-58-0) [\[PRS\\_E2E\\_00149\]](#page-58-1) [\[PRS\\_E2E\\_00150\]](#page-58-2) [\[PRS\\_E2E\\_00151\]](#page-59-1) [\[PRS\\_E2E\\_00163\]](#page-25-2) [\[PRS\\_E2E\\_00169\]](#page-26-1) [\[PRS\\_E2E\\_00190\]](#page-26-2) [\[PRS\\_E2E\\_00195\]](#page-29-1) [\[PRS\\_E2E\\_00196\]](#page-35-1) [\[PRS\\_E2E\\_00217\]](#page-22-2) [\[PRS\\_E2E\\_00221\]](#page-21-3) [\[PRS\\_E2E\\_00227\]](#page-28-1) [\[PRS\\_E2E\\_00228\]](#page-28-2) [\[PRS\\_E2E\\_00298\]](#page-57-7) [\[PRS\\_E2E\\_00299\]](#page-58-3)

<span id="page-15-0"></span>**5 Requirements Tracing**

16 of 185

<span id="page-15-1"></span>**[RS\_E2E\_08528]** E2E protocol shall provide

**Requirement Description Satisfied by**

different E2E profiles

— AUTOSAR CONFIDENTIAL —

[\[PRS\\_E2E\\_00300\]](#page-59-2) [\[PRS\\_E2E\\_00301\]](#page-59-3) [\[PRS\\_E2E\\_00306\]](#page-26-3) [\[PRS\\_E2E\\_00307\]](#page-28-3) [\[PRS\\_E2E\\_00329\]](#page-65-3) [\[PRS\\_E2E\\_00400\]](#page-83-3) [\[PRS\\_E2E\\_00420\]](#page-98-3) [\[PRS\\_E2E\\_00484\]](#page-114-3) [\[PRS\\_E2E\\_00508\]](#page-133-3) [\[PRS\\_E2E\\_00526\]](#page-151-3) [\[PRS\\_E2E\\_00540\]](#page-131-1) [\[PRS\\_E2E\\_00541\]](#page-131-2) [\[PRS\\_E2E\\_00584\]](#page-66-2) [\[PRS\\_E2E\\_00585\]](#page-66-3) [\[PRS\\_E2E\\_00586\]](#page-115-2) [\[PRS\\_E2E\\_00587\]](#page-115-3) [\[PRS\\_E2E\\_00588\]](#page-41-1) [\[PRS\\_E2E\\_00589\]](#page-59-4) [\[PRS\\_E2E\\_00590\]](#page-79-2) [\[PRS\\_E2E\\_00591\]](#page-93-1) [\[PRS\\_E2E\\_00592\]](#page-110-2) [\[PRS\\_E2E\\_00593\]](#page-128-2) [\[PRS\\_E2E\\_00594\]](#page-146-2) [\[PRS\\_E2E\\_00595\]](#page-163-1) [\[PRS\\_E2E\\_00596\]](#page-171-2) [\[PRS\\_E2E\\_00597\]](#page-171-3) [\[PRS\\_E2E\\_00598\]](#page-171-4) [\[PRS\\_E2E\\_00599\]](#page-172-0) [\[PRS\\_E2E\\_00600\]](#page-172-1) [\[PRS\\_E2E\\_00601\]](#page-172-2) [\[PRS\\_E2E\\_00602\]](#page-173-0) [\[PRS\\_E2E\\_00603\]](#page-173-1) [\[PRS\\_E2E\\_00604\]](#page-173-2) [\[PRS\\_E2E\\_00605\]](#page-173-3) [\[PRS\\_E2E\\_00608\]](#page-32-1) [\[PRS\\_E2E\\_00609\]](#page-32-2) [\[PRS\\_E2E\\_00610\]](#page-32-3) [\[PRS\\_E2E\\_00611\]](#page-32-4) [\[PRS\\_E2E\\_00612\]](#page-33-0) [\[PRS\\_E2E\\_00613\]](#page-49-1) [\[PRS\\_E2E\\_00614\]](#page-49-2) [\[PRS\\_E2E\\_UC\\_00051\]](#page-182-0) [\[PRS\\_E2E\\_UC\\_00061\]](#page-182-1) [\[PRS\\_E2E\\_UC\\_00237\]](#page-183-3) [\[PRS\\_E2E\\_UC\\_00316\]](#page-182-2) [\[PRS\\_E2E\\_UC\\_00351\]](#page-182-3) [\[PRS\\_E2E\\_UC\\_00466\]](#page-182-4) [\[PRS\\_E2E\\_USE\\_00235\]](#page-181-3) [\[PRS\\_E2E\\_USE\\_00325\]](#page-181-4)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[\[PRS\\_E2E\\_00070\]](#page-24-4) [\[PRS\\_E2E\\_00218\]](#page-23-1) [\[PRS\\_E2E\\_00219\]](#page-44-2) [\[PRS\\_E2E\\_00372\]](#page-62-1) [\[PRS\\_E2E\\_00394\]](#page-80-1) [\[PRS\\_E2E\\_00479\]](#page-95-1) [\[PRS\\_E2E\\_00480\]](#page-111-1) [\[PRS\\_E2E\\_00503\]](#page-129-1) [\[PRS\\_E2E\\_00522\]](#page-148-2)

[\[PRS\\_E2E\\_00196\]](#page-35-1) [\[PRS\\_E2E\\_00218\]](#page-23-1) [\[PRS\\_E2E\\_00219\]](#page-44-2) [\[PRS\\_E2E\\_00372\]](#page-62-1) [\[PRS\\_E2E\\_00394\]](#page-80-1) [\[PRS\\_E2E\\_00479\]](#page-95-1) [\[PRS\\_E2E\\_00480\]](#page-111-1) [\[PRS\\_E2E\\_00503\]](#page-129-1) [\[PRS\\_E2E\\_00522\]](#page-148-2)

[\[PRS\\_E2E\\_00070\]](#page-24-4) [\[PRS\\_E2E\\_00218\]](#page-23-1) [\[PRS\\_E2E\\_00219\]](#page-44-2) [\[PRS\\_E2E\\_00372\]](#page-62-1) [\[PRS\\_E2E\\_00394\]](#page-80-1) [\[PRS\\_E2E\\_00479\]](#page-95-1) [\[PRS\\_E2E\\_00480\]](#page-111-1) [\[PRS\\_E2E\\_00503\]](#page-129-1) [\[PRS\\_E2E\\_00522\]](#page-148-2)

[\[PRS\\_E2E\\_00318\]](#page-176-0) [\[PRS\\_E2E\\_00319\]](#page-176-1) [\[PRS\\_E2E\\_00320\]](#page-176-2) [\[PRS\\_E2E\\_00322\]](#page-175-3) [\[PRS\\_E2E\\_00323\]](#page-175-4) [\[PRS\\_E2E\\_00324\]](#page-177-1) [\[PRS\\_E2E\\_USE\\_00321\]](#page-175-5)

[\[PRS\\_E2E\\_00082\]](#page-27-1) [\[PRS\\_E2E\\_00126\]](#page-47-1) [\[PRS\\_E2E\\_00134\]](#page-50-1) [\[PRS\\_E2E\\_00330\]](#page-65-4) [\[PRS\\_E2E\\_00401\]](#page-83-4) [\[PRS\\_E2E\\_00421\]](#page-98-4) [\[PRS\\_E2E\\_00485\]](#page-114-4) [\[PRS\\_E2E\\_00527\]](#page-151-4) [\[PRS\\_E2E\\_00613\]](#page-49-1)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Requirement Description Satisfied by**

appropriate subset of specific protection mechanisms

unique Profile ID, define precisely a set of mechanisms

be different than the CRC used by the underlying physical communication protocol

Check status to the application

shall compute the intermediate CRC over application data

— AUTOSAR CONFIDENTIAL —

and its behavior in a semi-formal way

<span id="page-17-0"></span>**[RS\_E2E\_08529]** Each E2E profile shall use an

<span id="page-17-1"></span>**[RS\_E2E\_08530]** Each E2E profile shall have a

<span id="page-17-2"></span>**[RS\_E2E\_08533]** CRC used in a E2E profile shall

<span id="page-17-4"></span>**[RS\_E2E\_08534]** E2E Protocol shall provide E2E

<span id="page-17-3"></span>**[RS\_E2E\_08536]** Either SW-C or E2E Library

18 of 185

element

[\[PRS\\_E2E\\_00326\]](#page-64-2) [\[PRS\\_E2E\\_00329\]](#page-65-3) [\[PRS\\_E2E\\_00345\]](#page-166-1) [\[PRS\\_E2E\\_00354\]](#page-166-2) [\[PRS\\_E2E\\_00355\]](#page-74-1) [\[PRS\\_E2E\\_00356\]](#page-75-0) [\[PRS\\_E2E\\_00357\]](#page-76-0) [\[PRS\\_E2E\\_00358\]](#page-76-1) [\[PRS\\_E2E\\_00359\]](#page-77-0) [\[PRS\\_E2E\\_00360\]](#page-77-1) [\[PRS\\_E2E\\_00361\]](#page-78-0) [\[PRS\\_E2E\\_00362\]](#page-66-4) [\[PRS\\_E2E\\_00363\]](#page-67-0) [\[PRS\\_E2E\\_00364\]](#page-68-0) [\[PRS\\_E2E\\_00365\]](#page-69-0) [\[PRS\\_E2E\\_00366\]](#page-69-1) [\[PRS\\_E2E\\_00367\]](#page-69-2) [\[PRS\\_E2E\\_00368\]](#page-70-0) [\[PRS\\_E2E\\_00369\]](#page-70-1) [\[PRS\\_E2E\\_00375\]](#page-168-0) [\[PRS\\_E2E\\_00376\]](#page-68-1) [\[PRS\\_E2E\\_00397\]](#page-82-2) [\[PRS\\_E2E\\_00399\]](#page-82-3) [\[PRS\\_E2E\\_00400\]](#page-83-3) [\[PRS\\_E2E\\_00401\]](#page-83-4) [\[PRS\\_E2E\\_00403\]](#page-84-1) [\[PRS\\_E2E\\_00404\]](#page-84-2) [\[PRS\\_E2E\\_00405\]](#page-85-0) [\[PRS\\_E2E\\_00406\]](#page-85-1) [\[PRS\\_E2E\\_00407\]](#page-86-0) [\[PRS\\_E2E\\_00409\]](#page-86-1) [\[PRS\\_E2E\\_00411\]](#page-89-1) [\[PRS\\_E2E\\_00412\]](#page-90-0) [\[PRS\\_E2E\\_00413\]](#page-91-0) [\[PRS\\_E2E\\_00414\]](#page-91-1) [\[PRS\\_E2E\\_00416\]](#page-92-0) [\[PRS\\_E2E\\_00417\]](#page-96-4) [\[PRS\\_E2E\\_00419\]](#page-97-1) [\[PRS\\_E2E\\_00420\]](#page-98-3) [\[PRS\\_E2E\\_00421\]](#page-98-4) [\[PRS\\_E2E\\_00423\]](#page-99-1) [\[PRS\\_E2E\\_00424\]](#page-99-2) [\[PRS\\_E2E\\_00425\]](#page-100-0) [\[PRS\\_E2E\\_00426\]](#page-100-1) [\[PRS\\_E2E\\_00427\]](#page-101-0) [\[PRS\\_E2E\\_00428\]](#page-101-1) [\[PRS\\_E2E\\_00429\]](#page-102-1) [\[PRS\\_E2E\\_00430\]](#page-105-1)

**Requirement Description Satisfied by**

provided

for inter-ECU communication of short to large data shall be

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-18-0"></span>**[RS\_E2E\_08539]** An E2E protection mechanism

[\[PRS\\_E2E\\_00431\]](#page-106-0) [\[PRS\\_E2E\\_00432\]](#page-107-0) [\[PRS\\_E2E\\_00433\]](#page-107-1) [\[PRS\\_E2E\\_00434\]](#page-108-0) [\[PRS\\_E2E\\_00436\]](#page-108-1) [\[PRS\\_E2E\\_00466\]](#page-167-0) [\[PRS\\_E2E\\_00467\]](#page-169-0) [\[PRS\\_E2E\\_00469\]](#page-85-2) [\[PRS\\_E2E\\_00470\]](#page-100-2) [\[PRS\\_E2E\\_00478\]](#page-64-3) [\[PRS\\_E2E\\_00481\]](#page-113-2) [\[PRS\\_E2E\\_00482\]](#page-113-3) [\[PRS\\_E2E\\_00483\]](#page-114-5) [\[PRS\\_E2E\\_00484\]](#page-114-3) [\[PRS\\_E2E\\_00486\]](#page-115-4) [\[PRS\\_E2E\\_00487\]](#page-116-0) [\[PRS\\_E2E\\_00489\]](#page-117-0) [\[PRS\\_E2E\\_00490\]](#page-118-0) [\[PRS\\_E2E\\_00491\]](#page-118-1) [\[PRS\\_E2E\\_00492\]](#page-118-2) [\[PRS\\_E2E\\_00493\]](#page-119-0) [\[PRS\\_E2E\\_00494\]](#page-119-1) [\[PRS\\_E2E\\_00495\]](#page-123-1) [\[PRS\\_E2E\\_00496\]](#page-124-0) [\[PRS\\_E2E\\_00497\]](#page-125-0) [\[PRS\\_E2E\\_00498\]](#page-125-1) [\[PRS\\_E2E\\_00499\]](#page-126-0) [\[PRS\\_E2E\\_00500\]](#page-126-1) [\[PRS\\_E2E\\_00501\]](#page-126-2) [\[PRS\\_E2E\\_00504\]](#page-132-1) [\[PRS\\_E2E\\_00505\]](#page-134-2) [\[PRS\\_E2E\\_00506\]](#page-134-3) [\[PRS\\_E2E\\_00508\]](#page-133-3) [\[PRS\\_E2E\\_00509\]](#page-134-4) [\[PRS\\_E2E\\_00510\]](#page-135-0) [\[PRS\\_E2E\\_00511\]](#page-135-1) [\[PRS\\_E2E\\_00512\]](#page-136-0) [\[PRS\\_E2E\\_00513\]](#page-136-1) [\[PRS\\_E2E\\_00514\]](#page-137-0) [\[PRS\\_E2E\\_00515\]](#page-137-1) [\[PRS\\_E2E\\_00516\]](#page-141-1) [\[PRS\\_E2E\\_00517\]](#page-142-0) [\[PRS\\_E2E\\_00518\]](#page-143-0) [\[PRS\\_E2E\\_00519\]](#page-144-0) [\[PRS\\_E2E\\_00521\]](#page-144-1) [\[PRS\\_E2E\\_00523\]](#page-150-2) [\[PRS\\_E2E\\_00524\]](#page-150-3) [\[PRS\\_E2E\\_00525\]](#page-150-4)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[\[PRS\\_E2E\\_00526\]](#page-151-3) [\[PRS\\_E2E\\_00527\]](#page-151-4) [\[PRS\\_E2E\\_00528\]](#page-152-1) [\[PRS\\_E2E\\_00529\]](#page-152-2) [\[PRS\\_E2E\\_00530\]](#page-153-0) [\[PRS\\_E2E\\_00531\]](#page-153-1) [\[PRS\\_E2E\\_00532\]](#page-154-0) [\[PRS\\_E2E\\_00533\]](#page-154-1) [\[PRS\\_E2E\\_00534\]](#page-158-1) [\[PRS\\_E2E\\_00535\]](#page-159-0) [\[PRS\\_E2E\\_00536\]](#page-160-0) [\[PRS\\_E2E\\_00537\]](#page-160-1) [\[PRS\\_E2E\\_00539\]](#page-161-0) [\[PRS\\_E2E\\_00582\]](#page-143-1) [\[PRS\\_E2E\\_00583\]](#page-133-4) [\[PRS\\_E2E\\_00607\]](#page-170-0) [\[PRS\\_E2E\\_00615\]](#page-71-1) [\[PRS\\_E2E\\_00616\]](#page-72-0) [\[PRS\\_E2E\\_00617\]](#page-73-0) [\[PRS\\_E2E\\_00618\]](#page-73-1) [\[PRS\\_E2E\\_00619\]](#page-88-0) [\[PRS\\_E2E\\_00620\]](#page-88-1) [\[PRS\\_E2E\\_00621\]](#page-88-2) [\[PRS\\_E2E\\_00632\]](#page-139-0) [\[PRS\\_E2E\\_00639\]](#page-87-1) [\[PRS\\_E2E\\_0507\]](#page-133-5) [\[PRS\\_E2E\\_UC\\_00236\]](#page-182-5) [\[PRS\\_E2E\\_UC\\_00327\]](#page-64-4) [\[PRS\\_E2E\\_UC\\_00463\]](#page-83-5) [\[PRS\\_E2E\\_UC\\_00464\]](#page-97-2)

[\[PRS\\_E2E\\_USE\\_00236\]](#page-180-3) [\[PRS\\_E2E\\_USE\\_00237\]](#page-180-4)

[\[PRS\\_E2E\\_USE\\_00606\]](#page-180-5)

[\[PRS\\_E2E\\_00623\]](#page-103-0) [\[PRS\\_E2E\\_00624\]](#page-104-0) [\[PRS\\_E2E\\_00625\]](#page-104-1)

[\[PRS\\_E2E\\_00627\]](#page-121-0) [\[PRS\\_E2E\\_00628\]](#page-122-0) [\[PRS\\_E2E\\_00629\]](#page-122-1) [\[PRS\\_E2E\\_00630\]](#page-138-1) [\[PRS\\_E2E\\_00631\]](#page-139-1) [\[PRS\\_E2E\\_00633\]](#page-140-0) [\[PRS\\_E2E\\_00634\]](#page-140-1) [\[PRS\\_E2E\\_00635\]](#page-155-1) [\[PRS\\_E2E\\_00636\]](#page-156-0) [\[PRS\\_E2E\\_00637\]](#page-156-1) [\[PRS\\_E2E\\_00638\]](#page-157-0)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Requirement Description Satisfied by**

<span id="page-20-2"></span>**[RS\_E2E\_08540]** E2E protocol shall support

<span id="page-20-3"></span>**[RS\_E2E\_08541]** E2E protocol shall support

21 of 185

protected periodic/mixed periodic communication

protected non-periodic

<span id="page-20-0"></span>**[RS\_E2E\_08639]** No description [\[PRS\\_E2E\\_00622\]](#page-102-2)

<span id="page-20-1"></span>**[RS\_E2E\_08739]** No description [\[PRS\\_E2E\\_00626\]](#page-120-1)

— AUTOSAR CONFIDENTIAL —

communication

<span id="page-21-0"></span>**6 Functional specification**

configuration parameters.

<span id="page-21-1"></span>**6.1 Overview of communication protection**

requires that CRC starts at bit 0 and counter starts at bit 8.

lated control fields with an expected/received content.

E2E communication protection works as follows:

<span id="page-21-2"></span>**6.2 Overview of E2E Profiles**

22 of 185

This chapter contains the specification of the internal functional behavior of the E2E

An important aspect of a communication protection mechanism is its standardization and its flexibility for different purposes. This is resolved by having a set of E2E Profiles, that define a combination of protection mechanisms, a message format, and a set of

Moreover, some E2E Profiles have standard E2E variants. An E2E variant is simply a set of configuration options to be used with a given E2E Profile. For example, in E2E Profile 1, the positions of CRC and counter are configurable. The E2E variant 1A

• Sender: addition of control fields like CRC or counter to the transmitted data;

**Figure 6.1: Safety protocol concept (with exemplary location of the E2E header)**

Each E2E Profile has a specific set of control fields with a specific functional behavior

The E2E Profiles provide a consistent set of data protection mechanisms, designed to

<span id="page-21-3"></span>Each E2E Profile provides an alternative way to protect the communication, by means of different algorithms. However, E2E Profile have similar interfaces and behavior.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

and with specific properties for the detection of communication faults.

protecting against the faults considered in the fault model.

• Receiver: evaluation of the control fields from the received data, calculation of control fields (e.g. CRC calculation on the received data), comparison of calcu-

supervision. For general introduction of the E2E supervision, see first [chapter](#page-7-0) [1.](#page-7-0)

**[PRS\_E2E\_00221]** dEach E2E Profile shall use a subset of the following data protec-

2. A Sequence Counter incremented at every transmission request, the value is

3. An Alive Counter incremented at every transmission request, the value checked at the receiver side if it changes at all, but correct incrementation is not checked;

4. A specific ID for every port data element sent over a port or a specific ID for every message-group (global to system, where the system may contain potentially

Depending on the used communication and network stack, appropriate subsets of

Some of the above mechanisms are implemented in RTE, COM, and/or communication stacks. However, to reduce or avoid an allocation of safety requirements to these modules, they are not considered: E2E Supervision provides all mechanisms internally

The E2E Profiles can be used for both inter and intra ECU communication. The E2E Profiles were specified for specific communication infrastructure, such as CAN, CAN

Depending on the system, the user selects which E2E Profile is to be used, from the

<span id="page-22-2"></span>**[PRS\_E2E\_00217]** dThe implementation of the E2E Supervision shall provide at least

<span id="page-22-1"></span>**[PRS\_E2E\_00012]** dThe internal Supervision mechanisms error detection and reporting shall be implemented according to the pre-defined E2E Profiles specified in this

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

tion mechanisms:

several ECUs);

5. Timeout detection:

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

1. A CRC, provided by CRC Supervision;

(a) Receiver communication timeout.

(b) Sender acknowledgement timeout.

(only with usage of CRC Supervision).

E2E Profiles provided by E2E Supervision.

FD, FlexRay, LIN, Ethernet.

one of the E2E Profiles.

<span id="page-22-0"></span>**6.2.1 Error detection**

document.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

23 of 185

these mechanisms are defined as E2E communication profiles.

checked at receiver side for correct incrementation;

<span id="page-23-0"></span>**6.3 Specification of E2E Profile 1 (Only for CP)**

**Mechanism Description**

<span id="page-23-2"></span>*[RS\\_E2E\\_08533\)](#page-17-2)*

24 of 185

<span id="page-23-1"></span>**[PRS\_E2E\_00218]** dProfile 1 shall provide the following mechanisms: Counter, Timeout monitoring, Data ID, CRC (see [Table](#page-23-2) [6.1\)](#page-23-2).c*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1)*

Counter 4bit (explicitly sent) representing numbers from 0 to 14 in-

Timeout monitoring Timeout is determined by E2E Supervision by means

CRC CRC-8-SAE J1850 - 0x1D (x8 + x4 + x3 + x2 + 1), but with

value and XOR value.

**Table 6.1: E2E Profile 1 mechanisms**

Counter Repetition, Loss, insertion, incorrect sequence, blocking

— AUTOSAR CONFIDENTIAL —

The E2E mechanisms can detect the following faults or effects of faults:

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

c*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08533\)](#page-17-2)*

the basic limitations of signal alignment are followed:

they should not span over two bytes.

protocol data fields, see [subsection](#page-28-0) [6.3.6.](#page-28-0)

<span id="page-24-6"></span>for a set of data protected by same CRC

Loss, delay, blocking

**Table 6.2: Detectable communication faults using Profile 1**

E2E Profile 1 shall use the polynomial of CRC-8-SAE J1850, i.e. the polynomial 0x1D

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 1, the layout is in general free to be defined by the user, as long as

• signals that have length < 8 bits should be allocated to one byte of an I-PDU, i.e.

• signals that have length >= 8 bits should start or finish at the byte limit of an

However, predefined E2E Profile 1 variants define specific data layouts regarding the

In E2E Profile 1, the counter is initialized, incremented, reset and checked by E2E

**[PRS\_E2E\_00075]** dIn E2E Profile 1, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request (from sender SW-C). When the counter reaches the value 14 (0xE), then it shall restart with 0 for the next send request (i.e. value 0xF shall be skipped). All these actions shall be executed by E2E Supervision.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-24-5"></span>Implementation by sender and receiver, which are using E2E-Supervision

Data ID + CRC Masquerade and incorrect addressing, insertion

(x8 + x4 + x3 + x2 + 1), but with start value and XOR value equal to 0x00.

CRC Corruption, Asymmetric information [2](#page-24-6)

E2E-Supervision [1](#page-24-5)

<span id="page-24-4"></span>**[PRS\_E2E\_00070]** d

SWS\_CRCLibrary[\[2\]](#page-10-6).

<span id="page-24-0"></span>**6.3.1 Data Layout**

message.

<span id="page-24-1"></span>**6.3.2 Counter**

<span id="page-24-3"></span>c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-24-2"></span>profile.

1

2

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

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-25-0"></span>**6.3.3 Data ID**

8 bits.

<span id="page-25-1"></span>c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

26 of 185

<span id="page-25-2"></span>element.

sequence counter check.

following document sections.

Data ID into the calculation of the one-byte CRC:

for odd counter values the high byte is included.

PRS\_E2EProtocol\_00227) or

4. E2E\_P01\_DATAID\_NIBBLE:

limited to 12 bits,

and \_LOW)

**[PRS\_E2E\_00085]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_BOTH or E2E\_P01\_DATAID\_ALT the length of the Data ID shall

<span id="page-26-1"></span>**[PRS\_E2E\_00169]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_LOW, the high byte of Data ID shall be set to 0x00.c*[\(RS\\_E2E\\_-](#page-15-1)*

The above requirement means that when high byte of Data ID is unused, it is set to

**[PRS\_E2E\_00306]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_NIBBLE, the high nibble of the high byte shall be 0x0.c*[\(RS\\_E2E\\_-](#page-15-1)*

The above requirement means that the address space with

In case of usage of E2E Supervision for protecting data elements, due to multiplicity of communication (1:1 or 1:N), a receiver of a data element receives it only from one sender. In case of usage of E2E Supervision for protecting messages, because each message has a unique Data ID, the receiver COM of a message receives it only from one sender COM. As a result (regardless if the protection is at data element level or at messages), the receiver expects data with only one Data ID. The receiver uses the expected Data ID to calculate the CRC. If CRC matches, it means that the Data ID

E2E Profile 1 uses CRC-8-SAE J1850, but using different start and XOR values. This checksum is already provided by AUTOSAR CRC Supervision, which typically is quite

**[PRS\_E2E\_00190]** dE2E Profile 1 shall use the Crc\_CalculateCRC8 () function of the

Note: The CRC used by E2E Profile 1 is different than the CRCs used by FlexRay and CAN and is provided by different software modules (FlexRay and CAN CRCs are provided by hardware support in Communication Controllers, not by CRC Supervision).

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

SWS CRC Supervision for calculating CRC checksums.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

The CRC calculation is illustrated by the following two examples.

used by the sender and expected Data ID used by the receiver are the same.

be 16 bits (i.e. 2 byte).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P01\_DATAID\_NIBBLE is limited to 12 bits.

*[08528\)](#page-15-1)*

<span id="page-26-3"></span>0x00.

*[08528\)](#page-15-1)*

<span id="page-26-0"></span>**6.3.4 CRC calculation**

For standard variant 1A:

27 of 185

<span id="page-26-2"></span>efficient and may use hardware support.

**Figure 6.2: E2E Profile 1 variant 1A CRC calculation example**

**Figure 6.3: E2E Profile 1 variant 1C CRC calculation example**

1. First over the one or two bytes of the Data ID (depending on Data ID configura-

2. then over all transmitted bytes of a safety-related complex data element/signal

The previously mentioned mechanisms (CRC, counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively signal groups, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the receiver can

The attribute State->Status = E2E\_P01STATUS\_REPEATED means that there is a repetition (caused either by communication loss, delay or duplication of the previous message). The receiver uses State->Status for detecting communication timeouts.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-27-1"></span>The Data ID can be encoded in CRC in different ways, see [\[PRS\\_E2E\\_00163\]](#page-25-2).

**[PRS\_E2E\_00082]** dIn E2E Profile 1, the CRC is calculated over:

For standard variant 1C:

tion), and

c*[\(RS\\_E2E\\_08536\)](#page-17-3)*

28 of 185

<span id="page-27-0"></span>**6.3.5 Timeout detection**

group (except the CRC byte).

detect loss of communication and timeouts.

<span id="page-28-0"></span>**6.3.6 E2E Profile 1 variants**

<span id="page-28-1"></span>of E2E Profile.

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

offset 12)

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

29 of 185

**message)**

The E2E Profile 1 has recommended variants. The variants are specific configurations

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

**Figure 6.4: E2E Profile 1 example layout (two signal groups protected by E2E in one**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00227]** dThe E2E Profile variant 1A is defined as follows:

<span id="page-28-2"></span>**[PRS\_E2E\_00228]** dThe E2E Profile variant 1B is defined as follows:

<span id="page-28-3"></span>**[PRS\_E2E\_00307]** dThe E2E Profile variant 1C is defined as follows:

4. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_NIBBLE

5. SignalIPdu.unusedBitPattern = 0xFF.

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

3. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH

3. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_ALT

4. SignalIPdu.unusedBitPattern = 0xFF.

4. SignalIPdu.unusedBitPattern = 0xFF.

Below is an example compliant to 1A/1B:

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

<span id="page-29-0"></span>**6.3.7 E2E\_P01Protect**

4. write CRC in Data

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

-

-

30 of 185

 - 

 -

 -

 -

 

-

 -

 -

 

 

  " (

)\*)+,'#+--"+"../)

 -

-

 - - 

-

1. write the Counter in Data,

<span id="page-29-1"></span>**[PRS\_E2E\_00195]** dThe function E2E\_P01Protect() shall:

3. compute the CRC over DataID and Data

2. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

5. increment the Counter (which will be used in the next invocation of

Data)

[TRUE]

E2E\_P01Protect(Config, State,

== 0

Config->CounterOffset % 8

[FALSE]

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

[FALSE]

Config->DataIDNibbleOffset %

8 == 0

[TRUE] [FALSE]

[TRUE]

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0x0F) | ((State- >Counter<<4) & 0xF0)

\*(Data+(Config->CRCOffset/8)) = CRC

CRC = Calculate CRC over Data

! -

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0x0F) | ((Config->DataID>>4) & 0xF0)

> -

> > -#& '

"-

%

 

-

 #\$

<span id="page-29-2"></span>return

**Figure 6.5: E2E\_P01Protect()**

— AUTOSAR CONFIDENTIAL —

( State->Counter ++ ) % 15

E2E\_P01Protect()),as specified by [Figure](#page-29-2) [6.5](#page-29-2) and [Figure](#page-30-1) [6.6](#page-30-1)

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0xF0) | (State- >Counter & 0x0F)

 

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0xF0) | ((Config->DataID>>8) & 0x0F)

<span id="page-30-0"></span>**6.3.8 Calculate CRC**

specifying the calculation of CRC:

The diagram of the function E2E\_P01Protect() (see above chapter), E2E\_P01Forward() and E2E\_P01Check() (see below chapters) have a sub-diagram

<span id="page-30-1"></span>**Figure 6.6: Subdiagram "Calculate CRC over Data ID and Data", used by**

The diagram of the function "Calculate CRC over Data ID and Data" has a sub-diagram

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

specifying the calculation of DataID CRC, which is shown by [Figure](#page-31-0) [6.7.](#page-31-0)

**E2E\_P01Protect(), E2E\_P01Forward() and E2E\_P01Check()**

> CRC = Crc\_CalculateCRC8 (DataID>>8, 1, 0xFF, FALSE)

State->Counter % 2 == 0

[FALSE]

CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

[case E2E\_P01\_DATAID\_NIBBLE]

> CRC = Crc\_CalculateCRC8 (0, 1, CRC, FALSE)

E2E\_P01\_getDataIDCRC(DataID, DataIDMode)

 -

CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

switch DataIDMode

 

[TRUE]

[case E2E\_P01\_DATAID\_ALT]

ActivityFinal

**Figure 6.7: Subdiagram "getDataIDCRC", used by E2E\_P01Protect() and**

It is important to note that the function Crc\_CalculateCRC8 of CRC Supervision / CRC routines have changed is functionality since R4.0, i.e. it is different in R3.2 and >=R4.0:

2. The function has different start value and different XOR values (changed from

To have the same results of the functions E2E\_P01Protect() and E2E\_P02Check() in >=R4.0 and R3.2, while using differently functioning CRC Supervision, E2E "compensates" different behavior of the CRC Supervision. This results with different invocation of the CRC Supervision by E2E Supervision [Figure](#page-30-1) [6.6](#page-30-1) in >=R4.0 and R3.2. This

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

 ()

 %&''

This results with a different value of computed CRC of a given buffer.

-

 %&''

%&%%

CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

!-

 --

%&''\$ %&'' -

[case E2E\_P01\_DATAID\_BOTH]

> CRC = Crc\_CalculateCRC8 (DataID>>8, 1, CRC, FALSE)

-

() # \*-

**E2E\_P01Check()**

  -

0x00 to OxFF).

-&-  () -

--

%&'' 
+

  -

32 of 185

 

 

 

-

-

 -

"#\$ () -

-

"#\$ -

-

 --#\*-

 \*-

[case E2E\_P01\_DATAID\_LOW]

 -

, -
-  ()  %&'' .

 () -&- () -
- / <sup>0</sup> %&'' <sup>0</sup> %&'' <sup>1</sup>

1. There is an additional parameter Crc\_IsFirstCall

means [Figure](#page-30-1) [6.6](#page-30-1) is different in >=R4.0 and R3.2.

<span id="page-31-0"></span>() %&%%\$

-

<span id="page-32-0"></span>**6.3.9 E2E\_P01Forward**

E2E\_P01Forward() shall:

4. write CRC in Data

E2E\_P01Forward() shall :

1. decrement the Counter

2. write Counter in Data

5. write CRC in Data

2. write the Counter in Data

5. write CRC in Data

33 of 185

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

1. write the Counter in Data

3. compute the CRC over DataID and Data

4. compute the CRC over DataID and Data

4. compute the CRC over DataID and Data

*[E2E\\_08528\)](#page-15-1)*

<span id="page-32-1"></span>**[PRS\_E2E\_00608] Draft** dThe function E2E\_P01Forward() shall calculate the e2e header data based on the current value of the IN parameter ForwardStatus.c*[\(RS\\_-](#page-15-1)*

The E2E\_P01Forward() has additional requirements to the E2E\_P01Protect() since it

<span id="page-32-2"></span>**[PRS\_E2E\_00609] Draft** dIf ForwardStatus equals to E2E\_P\_OK the function

2. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

5. increment the Counter (which will be used in the next invocation of

<span id="page-32-3"></span>**[PRS\_E2E\_00610] Draft** dIf ForwardStatus equals to E2E\_P\_REPEATED the function

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

<span id="page-32-4"></span>**[PRS\_E2E\_00611] Draft** dIf ForwardStatus equals to E2E\_P\_WRONGSEQUENCE

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P01Forward()), as specified by [Figure](#page-34-0) [6.8](#page-34-0) and [Figure](#page-30-1) [6.6](#page-30-1)

E2E\_P01Forward()), as specified by [Figure](#page-34-0) [6.8](#page-34-0) and [Figure](#page-30-1) [6.6](#page-30-1)

the function E2E\_P01Forward() shall use counter + MaxDeltaCounterInit :

1. calculate Counter = Counter + MaxDeltaCounterInit

shall be used to reconstruct an E2E-State on an outgoing message.

6. increment the Counter (which will be used in the next invocation of

<span id="page-33-0"></span>**[PRS\_E2E\_00612] Draft** dIf ForwardStatus equals to E2E\_P\_ERROR the function

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P01Forward()), as specified by [Figure](#page-34-0) [6.8](#page-34-0) and [Figure](#page-30-1) [6.6](#page-30-1)

E2E\_P01Forward()), as specified by [Figure](#page-34-0) [6.8](#page-34-0) and [Figure](#page-30-1) [6.6](#page-30-1)

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

1. DataID = DataID+1

5. write CRC in Data

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

34 of 185

2. write the Counter in Data

E2E\_P01Forward() shall use DataID + 1:

4. compute the CRC over DataID and Data

E2E\_P01Forward(Config, State, Data,

DataID = Config->DataID

[TRUE]

[TRUE]

[FALSE]

\*(Data+(Config->CRCOffset/8)) = CRC

CRC = Calculate CRC over Data

( State->Counter ++ ) % 15 "-

Config->CounterOffset % 8

0 -

[FALSE]

 -- -%

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

8 == 0

[TRUE]

Config->DataIDNibbleOffset %

== 0

! -

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0x0F) | ((DataID>>4) & 0xF0)

[FALSE]

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0x0F) | ((State- >Counter<<4) & 0xF0)

[FALSE]

State->Counter = (State- >Counter + Config- >MaxDeltaCounterInit) % 15

[TRUE]

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

 #& #\$

 -

 -#& '

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 #\$

 

%

 

-

[FALSE]

[FALSE]

<span id="page-34-0"></span>return

**Figure 6.8: E2E\_P01Forward()**

— AUTOSAR CONFIDENTIAL —

ForwardStatus)

State->Counter - - State->Counter = 14

if State->Counter == 0

if ForwardStatus == E2E\_P\_Repeated

if ForwardStatus == E2E\_P\_ERROR

 

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0xF0) | (State- >Counter & 0x0F)

 

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0xF0) | ((DataID>>8) & 0x0F)

[TRUE]

-

-

35 of 185

 -

 -

 

-

 -

 -

)\*)+,'#+--"+"../) 

 

 

DataID = Config->DataID+1

[True]

-

 %
-

!



" -

[FALSE]

  " ( -

- 

 -

-

 - - 

-

[TRUE]

<span id="page-35-0"></span>**6.3.10 E2E\_P01Check**

1. Check the CRC

3. Check the Counter,

36 of 185

c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_E2E\\_08530\)](#page-17-1)*

<span id="page-35-1"></span>**[PRS\_E2E\_00196]** dThe function E2E\_P01Check shall

value (for E2E\_P01\_DATAID\_NIBBLE configuration only)

4. determine the check Status,as specified by [Figure](#page-36-0) [6.9](#page-36-0) and [Figure](#page-30-1) [6.6.](#page-30-1)

2. Check the Data ID nibble, i.e. compare the expected value with the received

— AUTOSAR CONFIDENTIAL —

E2E\_P01Check(Config, State,

State->MaxDeltaCounter = min (State->MaxDeltaCounter++, 14)

[TRUE]

State->WaitForFirstData= FALSE

[TRUE]

[TRUE] [FALSE]

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

State->LastValidCounter = ReceivedCounter

State->Status= E2E\_P01STATUS\_INTIAL

<span id="page-36-0"></span>return

**Figure 6.9: E2E\_P01Check()**

The diagram of the function E2E\_P01Check() has a sub-diagram E2E\_P01\_CRCAndDataIDNibble specifying the calculation of CRC and comparing it with the received CRC, which is shown by [Figure](#page-30-1) [6.6.](#page-30-1) The subroutines of [Figure](#page-37-0)

— AUTOSAR CONFIDENTIAL —

State->Status= E2E\_P01STATUS\_WRONGCRC

[6.10](#page-37-0) are described in [Figure](#page-30-1) [6.6](#page-30-1) and [Figure](#page-31-0) [6.7](#page-31-0)

State->Status = E2E\_P01STATUS\_NONEWDATA

37 of 185

E2E\_P01\_process\_NoNewOrRepeatedDataCounter

-

 -

-

 - 

 -

 - -

 - - 

 

 - -

> -

ReceivedCounter = \*(Data+(Config->CounterOffset/8)) & 0x0F

dataValid == TRUE

" 

 

 --

[TRUE] [FALSE]

dataValid = E2E\_P01\_CRCAndDataIDNibble

[FALSE]

TRUE

== 0

State->NewDataAvailable ==

Config->CounterOffset % 8

[FALSE]

ReceivedCounter <15

State->WaitForFirstData == TRUE

ReceivedCounter = (\*(Data+(Config->CounterOffset/8)) >> 4) & 0x0F

return

&   --

!-

 -

-

 - -

 -

E2E\_P01\_process\_counter

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 - --

E2E\_E\_INPUTERR\_WRONG

-

" -

(
(--

! -

# \$% & '

 -

"

Data)

 - - -

[TRUE]

[FALSE]

ReceivedCRC = \*(Data+(Config- >CRCOffset/8))

-

-

-

-

-

38 of 185

 - --

> ---

  - - 

 

 -

 - -

> -

 

 

 -

 

CalculatedCRC = E2E\_P01\_Calculate CRC over DataId and Data

ReceivedDataIDNibble = (\*(Data+(Config->DataIDNibbleOffset/8))) & 0x0F ReceivedDataIDNibble = (\*(Data+(Config->DataIDNibbleOffset/8)) >> 4) &

[TRUE]

[TRUE]

<span id="page-37-0"></span>return TRUE return FALSE

[TRUE] [FALSE]

DataIDNibble

return

**Figure 6.10: E2E Profile Check step "E2E\_P01\_CRCAndDataIDNibble"**

The diagram of the function E2E\_P01Check() has a sub-diagram E2E\_P01\_process\_NoNewOrRepeatedDataCounter specifying the evaluation of

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

the different counter states, which is shown in [Figure](#page-38-0) [6.11.](#page-38-0)

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

[FALSE]

[FALSE]

Config->DataIDNibbleOffset % 8 == 0

0x0F

ReceivedCRC == CalculatedRCR && ReceivedDataIDNibble ==

> DeltaCounter = 15 + ReceivedCounter - State- >LastValidCounter

E2E\_P01\_handle\_ok\_and\_okSomeLost

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ReceivedCounter >= State- >LastValidCounter

DeltaCounter > State- >MaxDeltaCounter

[FALSE]

E2E\_P01STATUS\_WRONGSEQUENCE

return returnvalue

<span id="page-38-0"></span>**Figure 6.11: E2E Profile Check step "E2E\_P01\_process\_counter"**

The diagram of the function E2E\_P01Check() and "E2E\_P01\_process\_counter" have a sub-diagram E2E\_P01\_process\_NoNewOrRepeatedDataCounter specifying the handling of receiving a repeated message and receiving no message, which is shown in

— AUTOSAR CONFIDENTIAL —

E2E\_P01\_handle\_wrongSequence returnvalue =

DeltaCounter = ReceivedCounter - State- >LastValidCounter

 

E2E\_P01\_process\_NoNewOrRepeatedDataCounter

 

 

 - 

-

-

[Figure](#page-39-0) [6.12.](#page-39-0)

39 of 185

DeltaCounter == 0

[FALSE]

-

--

 

 - - 

returnvalue = E2E\_P01STATUS\_REPEATED returnvalue =

[TRUE] [TRUE]

<span id="page-39-0"></span>**Figure 6.12: E2E Profile Check step "E2E\_P01\_process\_NoNewOrRepeatedDataCounter"**

The diagram of the step "E2E\_P01\_process\_counter" has a sub-diagram "E2E\_P01\_handle\_wrongSequence" specifying the handling of receiving a message where the counter exceeded the maximum between two messages, which is shown in

State->NoNewOrRepeatedDataCounter = 0

State->SyncCounter = Config->SyncCounterInit

State->MaxDeltaCounter = Config- >MaxDeltaCounterInit

[TRUE]

State->LastValidCounter = ReceivedCounter

<span id="page-39-1"></span>**Figure 6.13: E2E Profile Check step "E2E\_P01\_handle\_wrongSequence"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->SyncCounter > 0

[FALSE]

[Figure](#page-39-1) [6.13.](#page-39-1)

> State->SyncCounter > 0

deltacounter == 1

State->NoNewOrRepeatedDataCounter = 0

[FALSE]

[TRUE]

[TRUE]

E2E\_P01STATUS\_OKSOMELOST

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[FALSE]

The diagram of the step "E2E\_P01\_process\_counter" has a sub-diagram "E2E\_P01\_handle\_ok\_and\_okSomeLost" specifying the handling of receiving a message of valid messages where the no fault was detected, some messages where lost but this particular is valid or the the profile is synchronizing the counter, which is shown

> State->MaxDeltaCounter = Config- >MaxDeltaCounterInit

> > State->LastValidCounter = ReceivedCounter

State->LostData = deltacounter - 1

[TRUE] [FALSE]

returnvalue = E2E\_P01STATUS\_SYNC returnvalue = E2E\_P01STATUS\_OK returnvalue =

return returnvalue

<span id="page-40-0"></span>**Figure 6.14: E2E Profile Check step "E2E\_P01\_handle\_ok\_and\_okSomeLost"**

— AUTOSAR CONFIDENTIAL —

State-

Config-

>NoNewOrRepeatedDataCounter >

>MaxNoNewOrRepeatedData

in [Figure](#page-40-0) [6.14.](#page-40-0)

41 of 185

State->SyncCounter = Config- >SyncCounterInit

= 0

State->SyncCounter-- State-> NoNewOrRepeatedDataCounter

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently

ing to communication medium, but 1. the CRC is incorrect (applicable for all E2E Profile 1 configurations) or 2. the low nibble of the high byte of Data ID is incorrect (applicable only for E2E Profile 1 with E2E\_P01DataIDMode = E2E\_P01\_DATAID\_NIBBLE). The two above errors can be a result of corruption, incorrect addressing or masquerade.

The new data has been received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

ing to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

counter is not finalized yet.

<span id="page-41-0"></span>**6.3.10.1 Profile 1 Check Status Enumeration**

<span id="page-41-2"></span>**Name State**

E2E\_P01STATUS\_SYNC Not

42 of 185

following enumeration values (see [Table](#page-41-2) [6.3\)](#page-41-2).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-41-1"></span>**[PRS\_E2E\_00588]** dThe E2E\_P01Check function shall set State->Status to one of the

**Type**

E2E\_P01STATUS\_OK OK The new data has been received accord-

E2E\_P01STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P01STATUS\_WRONGCRC Error The data has been received accord-

Valid

E2E\_P01STATUS\_INITIAL Initial The new data has been received accord-

E2E\_P01STATUS\_REPEATED Error The new data has been received accord-

— AUTOSAR CONFIDENTIAL —

**Description**

tion.

executed

ing to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

configured tolerance range.

E2E\_P01STATUS\_OKSOMELOST OK The new data has been received accord-

E2E\_P01STATUS\_WRONGSEQUENCE Error The new data has been received ac-

**Table 6.3: E2E Profile 1 Check Status Enumeration**

The default configuration assumed for the following examples, if not otherwise stated

DataIDMode E2E\_P01\_DATAID\_BOTH

**Table 6.4: E2E Profile 1 protocol example configuration**

**Table 6.5: E2E Profile 1 example state initialization**

— AUTOSAR CONFIDENTIAL —

**E2E\_P01ConfigType field Value** CounterOffset 8 CRCOffset 0 DataID 0x123 DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0

**E2E\_P01ProtectStateType field Value** Counter 0

<span id="page-42-0"></span>**6.3.11 E2E Profile 1 Protocol Examples**

to be different:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.6: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_BOTH, counter 0**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.7: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_BOTH, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

**Byte 0 1 2 3 4 5 6 7** 0x5f 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.8: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_ALT, counter 0**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x93 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.9: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_ALT, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-43-0"></span>**6.3.11.1 DataIDMode set to E2E\_P01\_DATAID\_ALT**

<span id="page-43-1"></span>**6.3.11.2 DataIDMode set to E2E\_P01\_DATAID\_LOW**

1:

1:

**Byte 0 1 2 3 4 5 6 7** 0x5f 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.10: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_LOW, counter 0**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x02 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.11: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_LOW, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.12: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_NIBBLE, counter**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.13: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_NIBBLE, counter**

<span id="page-44-2"></span>**[PRS\_E2E\_00219]** dProfile 2 shall provide the following mechanisms: Sequence Number (Counter), Message Key used for CRC calculation (Data ID), Data ID + CRC, Safety Code (CRC) (see [Table](#page-44-3) [6.14\)](#page-44-3).c*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1) [RS\\_E2E\\_08533\)](#page-17-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-44-0"></span>**6.3.11.3 DataIDMode set to E2E\_P01\_DATAID\_NIBBLE**

<span id="page-44-1"></span>**6.4 Specification of E2E Profile 2 (only for CP)**

<span id="page-44-3"></span>**Mechanism Description**

1:

**0**

1:

**1**

Sequence Number (Counter) 4bit (explicitly sent) representing numbers from 0 to 15 in-

sion request of the SW-C

Data ID + CRC Masquerade and incorrect addressing, insertion

Safety Code(CRC) 8 bit explicitly sent (Data[0]) Polynomial: 0x2F (x8 + x5 +

**Table 6.14: E2E Profile 2 mechanisms**

The mechanisms provided by Profile 2 enable the detection of the relevant failure

Since this profile is implemented in a Supervision, the Supervision's E2E\_P02Check() function itself cannot ensure to be called in a periodic manner. Thus, a required protection mechanism against undetected message delay (e.g. Timeout) must be imple-

Counter Repetition, Loss, insertion, incorrect sequence, blocking

Loss, delay, blocking

**Table 6.15: Detectable communication faults using Profile 2**

<span id="page-45-0"></span>**[PRS\_E2E\_00117]** dE2E Profile 2 shall use the Crc\_CalculateCRC8H2F() function of

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Data ID + CRC Masquerade and incorrect addressing, insertion

<span id="page-45-1"></span>the SWS CRC Supervision for calculating CRC checksums.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

modes except message delay (for details see the table in [Table](#page-44-3) [6.14\)](#page-44-3):

The E2E mechanisms can detect the following faults or effects of faults:

**E2E Mechanism Detected communication faults**

CRC Corruption, Asymmetric information [4](#page-45-3)

Message Key used for CRC cal-

culation (Data ID)

mented in the caller.

E2E-Library [3](#page-45-2)

<span id="page-45-2"></span>3

4

46 of 185

Transmission on a regular bases and timeout monitoring using

Implementation by sender and receiver

<span id="page-45-3"></span>for a set of data protected by same CRC

cremented by 1 on every send request (Bit 0:3 of Data

1

) at sender side. The counter is incremented on every call of the E2E\_P02Protect() function, i.e. on every transmis-

8 bit (not explicitly sent) The specific Data ID used to calculate the CRC depends on the value of the Counter and is an element of an pre-defined set of Data IDs (value of the counter as index to select the particular Data ID used for the protection). For every Data element, the List of Data IDs depending on each value of the counter is unique.

x3 + x2 + x + 1) Start value: 0xFF Final XOR-value: 0xFF Note: This CRC polynomial is different from the CRC-

polynomials used by FlexRay and CAN.

**[PRS\_E2E\_00118]** dE2E Profile 2 shall use 0xFF as the start value CRC\_StartValue8

<span id="page-46-0"></span>**[PRS\_E2E\_00119]** dIn E2E Profile 2, the specific Data ID used to calculate a specific

<span id="page-46-1"></span>**[PRS\_E2E\_00120]** dIn E2E Profile 2, the specific Data ID used for CRC calculation shall be selected from a pre-defined DataIDList[16] using the value of the Counter as

Each data, which is protected by a CRC owns a dedicated DataIDList which is de-

The pre-defined DataIDList[16] is generated offline. In general, there are several fac-

Due to the limited length of the 8bit polynomial, a masquerading fault cannot be detected in a specific cycle when evaluating a received CRC value. Due to the adequate Data IDs in the DataIDList, a masquerading fault can be detected in one of the succes-

Due to the underlying rules for the DataIDList, the system design of the application has to take into account that a masquerading fault is detected not until evaluating a certain

**[PRS\_E2E\_00121]** dIn E2E Profile 2, the layout of the data buffer (Data) shall be as depicted in [Figure](#page-46-7) [6.15,](#page-46-7) with a maximum length of 256 bytes (i.e. N=255)c*[\(RS\\_E2E\\_-](#page-15-1)*

<span id="page-46-7"></span>**Figure 6.15: E2E Profile 2 data buffer layout**

**[PRS\_E2E\_00123]** dIn E2E Profile 2, the Counter shall be the low nibble (Bit 0...Bit 3)

<span id="page-46-5"></span>**[PRS\_E2E\_00124]** dIn E2E Profile 2, both the E2E\_P02Protect() and the E2E\_P02Forward() function shall not modify any bit of Data except the bits represent-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-46-4"></span><span id="page-46-3"></span>**[PRS\_E2E\_00122]** dIn E2E Profile 2, the CRC shall be Data[0].c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

3. number of cycles within a masquerading fault has to be detected

for CRC calculation.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

an index.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

sive communication cycles.

*[08528\)](#page-15-1)*

47 of 185

<span id="page-46-2"></span>number of communication cycles.

of Data[1].c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-46-6"></span>ing the CRC and the Counter.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

CRC shall be of length 8 bit.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

posited on the sender site and all the receiver sites.

tors influencing the contents of DataIDList, e.g:

2. number of protected data elements

4. number of senders and receivers

5. characteristics of the CRC polynomial.

1. length of the protected data

**[PRS\_E2E\_00125]** dIn E2E Profile 2, the E2E\_P02Check() function shall not modify

The E2E\_P02Protect() function of E2E Profile 2 is called by a SW-C in order to protect its application data against the failure modes as shown in table in [Table](#page-44-3) [6.14.](#page-44-3) E2E\_P02Protect() therefore calculates the Counter and the CRC and puts it into the data buffer (Data). A flow chart with the visual description of the function

**[PRS\_E2E\_00126]** dIn E2E Profile 2, the E2E\_P02Protect() function shall perform the activities as specified in [Figure](#page-47-2) [6.16](#page-47-2) and [Figure](#page-48-6) [6.17.](#page-48-6)c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_E2E\\_-](#page-17-3)*

> -

 -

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

<span id="page-47-2"></span>return

**Figure 6.16: E2E\_P02Protect()**

— AUTOSAR CONFIDENTIAL —

<span id="page-47-1"></span>E2E\_P02Protect() is depicted in [Figure](#page-47-2) [6.16](#page-47-2) and [Figure](#page-48-6) [6.17.](#page-48-6)

any bit in Data.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-47-0"></span>**6.4.1 E2E\_P02Protect**

*[08536\)](#page-17-3)*

Increment State- >Counter

State->Counter ++ State-> Counter = 0

<span id="page-48-6"></span>**Figure 6.17: Increment Counter**

<span id="page-48-0"></span>**[PRS\_E2E\_00127]** dIn E2E Profile 2, the E2E\_P02Protect() function shall increment the Counter of the state (E2E\_P02ProtectStateType) by 1 on every transmission request from the sending SW-C, i.e. on every call of E2E\_P02Protect().c*[\(RS\\_E2E\\_-](#page-15-1)*

**[PRS\_E2E\_00128]** dIn E2E Profile 2, the range of the value of the Counter shall be

**[PRS\_E2E\_00129]** dWhen the Counter has reached its upper bound of 15 (0xF), it shall restart at 0 for the next call of the E2E\_P02Protect() from the sending SW-C.c

**[PRS\_E2E\_00130]** dIn E2E Profile 2, the E2E\_P02Protect() function shall update the Counter (i.e. low nibble (Bit 0...Bit 3) of Data byte 1) in the data buffer (Data) after

The specific Data ID used for this send request is then determined from a DataIDList[] depending on the value of the Counter (Counter is used as an index to select the Data

**[PRS\_E2E\_00132]** dIn E2E Profile 2, after determining the specific Data ID, the E2E\_P02Protect() and E2E\_P02Forward() functions shall calculate the CRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data buffer (Data) extended

<span id="page-48-5"></span>**[PRS\_E2E\_00133]** dIn E2E Profile 2, the E2E\_P02Protect() and E2E\_P02Forward() functions shall update the CRC (i.e. Data[0]) in the data buffer (Data) after computing

The specific Data ID itself is not transmitted on the bus. It is just a virtual message key

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-48-4"></span>ID from DataIDList[]). The DataIDList[] is defined in E2E\_P02ConfigType.

<span id="page-48-1"></span>*[08528\)](#page-15-1)*

<span id="page-48-2"></span>[0...15].c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

incrementing the Counter.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

with the Data ID.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

the CRC.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

used for the CRC calculation.

49 of 185

<span id="page-48-3"></span>*[\(RS\\_E2E\\_08528\)](#page-15-1)*

[TRUE]

State->Counter < 15 ?

[FALSE]

<span id="page-49-0"></span>**6.4.2 E2E\_P02Forward**

<span id="page-49-1"></span>[Figure](#page-49-3) [6.18](#page-49-3) and [Figure](#page-50-2) [6.19.](#page-50-2)

*[E2E\\_08536\)](#page-17-3)*

50 of 185

The E2E\_P02Forward() function of E2E Profile 2 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P02Protect(). A flow chart with the visual description of the function E2E\_P02Forward() is depicted in

**[PRS\_E2E\_00613] Draft** dIn E2E Profile 2, the E2E\_P02Forward() function shall perform the activities as specified in [Figure](#page-49-3) [6.18](#page-49-3) and [Figure](#page-48-6) [6.17.](#page-48-6)c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_-](#page-17-3)*

E2E\_P02Forward(Config, State, Data,

Increment State->Counter

\*(Data+1) = (\*(Data+1) & 0xF0) | (State->Counter & 0x0F)

[FALSE] [TRUE]

- 

 -

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

DataID = Config->DataIDList[State- >Counter]

-

 - 

CRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config- >DataLength/8-1], DataID

Data[0] = CRC

<span id="page-49-3"></span>return

crement the Counter according to [Figure](#page-50-2) [6.19.](#page-50-2)c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

**Figure 6.18: E2E\_P02Forward()**

<span id="page-49-2"></span>**[PRS\_E2E\_00614] Draft** dIn E2E Profile 2, the E2E\_P02Forward() function shall in-

— AUTOSAR CONFIDENTIAL —

ForwardStatus)

DataID = Config->DataIDList[State->Counter] + 1

if ForwardStatus == E2E\_P\_ERROR

Increment State- >Counter

<span id="page-50-2"></span>**Figure 6.19: Increment Counter**

The E2E\_P02Check() function is used as an error detection mechanism by a caller in order to check if the received data is correct with respect to the failure modes men-

A flow chart with the visual description of the function E2E\_P02Check() is depicted in

<span id="page-50-1"></span>**[PRS\_E2E\_00134]** dIn E2E Profile 2, the E2E\_P02Check() function shall perform the activities as specified in [Figure](#page-51-0) [6.20,](#page-51-0) [Figure](#page-52-0) [6.21](#page-52-0) and [Figure](#page-52-1) [6.22.](#page-52-1)c*[\(RS\\_E2E\\_08528,](#page-15-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

[FALSE] [FALSE]

State-> Counter += Config- >MaxDeltaCounterInit + 1

[TRUE]

if ForwardStatus == E2E\_P\_REPEATED

<span id="page-50-0"></span>**6.4.3 E2E\_P02Check**

*[RS\\_E2E\\_08536\)](#page-17-3)*

51 of 185

tioned in the profile summary.

[Figure](#page-51-0) [6.20,](#page-51-0) [Figure](#page-52-0) [6.21](#page-52-0) and [Figure](#page-52-1) [6.22.](#page-52-1)

[TRUE]

State->Counter >= 15 ?

[TRUE]

State-> Counter = 0 State->Counter ++

[FALSE]

**Figure 6.20: E2E\_P02Check**

— AUTOSAR CONFIDENTIAL —

<span id="page-51-0"></span>Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Checksum OK

CalcualtedCRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config->DataLength/8-1], DataID

[TRUE] [FALSE]

**Figure 6.21: Checksum OK**

<span id="page-52-0"></span>Calculate DeltaCounter

[TRUE]

DeltaCounter = ReceivedCounter - State- >LastValidCounter

<span id="page-52-1"></span>return

**Figure 6.22: Calculate Delta Counter**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

0 ?

[FALSE]

return TRUE

DeltaCounter = DeltaCounter + 16

53 of 185

CalculatedCRC == Data[0]

> return FALSE

(sint8) DeltaCounter <

E2E\_P02\_handle\_ok\_and\_okSomeLost

return returnvalue

**Figure 6.23: E2E Profile Check step "E2E\_P02\_process\_counter"**

Calculate DeltaCounter

DeltaCounter = ReceivedCounter - State->LastValidCounter

[FALSE]

[TRUE]

return DeltaCounter

**Figure 6.24: E2E Profile Check step "E2E\_P02\_process\_counter"**

— AUTOSAR CONFIDENTIAL —

(sint8) DeltaCounter < 0 ?

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02STATUS\_WRONGSEQUENCE

DeltaCounter = E2E\_P02\_calculateDeltaCounter

> DeltaCounter > State>MaxDeltaCounter

E2E\_P02\_process\_NoNewOrRepeatedDataCounter E2E\_P02\_handle\_wrongSequence returnvalue =

[FALSE] [FALSE]

DeltaCounter = DeltaCounter + 16

[TRUE] [TRUE]

DeltaCounter == 0

54 of 185

returnvalue = E2E\_P02STATUS\_REPEATED returnvalue =

State-

15

State->NoNewOrRepeatedDataCounter += 1

[TRUE]

>NoNewOrRepeatedDataCounter <

**Figure 6.25: E2E Profile Check step "E2E\_P02\_process\_NoNewOrRepeatedDataCounter"**

State->NoNewOrRepeatedDataCounter = 0

State->SyncCounter = Config->SyncCounterInit

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

[TRUE]

State-> LastValidCounter = ReceivedCounter

**Figure 6.26: E2E Profile Check step "E2E\_P02\_handle\_wrongSequence"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

55 of 185

State->SyncCounter > 0

[FALSE]

[FALSE]

> State->SyncCounter > 0

DeltaCounter == 1

E2E\_P02STATUS\_OKSOMELOST

[FALSE]

[TRUE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[TRUE]

[FALSE]

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

State->LastValidCounter = State->ReceivedCounter

State->LostData = DeltaCounter - 1

[FALSE]

State->SyncCounter -= 1

State->SyncCounter = Config->SyncCounterInit

returnvalue = E2E\_P02STATUS\_OK

returnvalue = E2E\_P02STATUS\_SYNC returnvalue =

State->NoNewOrRepeatedDataCounter = 0

return returnvalue

**Figure 6.27: E2E Profile Check step "E2E\_P02\_handle\_ok\_and\_okSomeLost"**

First, the E2E\_P02Check() function increments the value MaxDeltaCounter. MaxDelta-Counter specifies the maximum allowed difference between two Counter values of two consecutively received valid messages. Note: MaxDeltaCounter is used in order to perform a plausibility check for the failure mode re-sequencing. If the flag NewDataAvailable is set, the E2E\_P02Check() function continues with the evaluation of the CRC. Otherwise, it returns with Status set to E2E\_P02STATUS\_NONEWDATA. To evaluate

• The specific Data ID is determined using the value of the Counter as provided in

— AUTOSAR CONFIDENTIAL —

the correctness of the CRC, the following actions are performed:

Data.

56 of 185

State-

[TRUE]

>NoNewOrRepeatedDataCounter <= Config->MaxNoNewOrRepeatedData

• Then the CRC is calculated over Data payload extended with the Data ID as last Byte: CalculatedCRC = Crc\_CalculateCRC8H2F() calculated over Data[1],

• Finally, the check for correctness of the received Data is performed by comparing

In case CRC in Data and CalculatedCRC do not match, the E2E\_P02Check() function returns with Status E2E\_P02STATUS\_WRONGCRC, otherwise it continues with

The flag WaitForFirstData specifies if the SW-C expects the first message after startup or after a timeout error. This flag should be set by the SW-C if the SW-C expects the first message e.g. after startup or after reinitialization due to error handling. This flag is allowed to be reset by the E2E\_P02Check() function only. The reception of the first message is a special event because no plausibility checks against previously received

If the flag WaitForFirstData is set by the SW-C, E2E\_P02Check() does not evaluate the Counter of Data and returns with Status E2E\_P02STATUS\_INITIAL. However, if the flag WaitForFirstData is reset (the SW-C does not expect the first message) the

For messages with a received Counter value within a valid range, the E2E\_P02Check() function returns either with E2E\_P02STATUS\_OK or E2E\_P02STATUS\_OKSOMELOST. In LostData, the number of missing messages

For messages with a received Counter value outside of a valid range, E2E\_P02Check() returns with one of the following states: E2E\_P02STATUS\_WRONGSEQUENCE or

**[PRS\_E2E\_00135]** dIn E2E Profile 2, the local variable DeltaCounter shall be calculated by subtracting LastValidCounter from Counter in Data, considering an overflow

<span id="page-56-1"></span>**[PRS\_E2E\_00136]** dIn E2E Profile 2, MaxDeltaCounter shall specify the maximum allowed difference between two Counter values of two consecutively received valid

**[PRS\_E2E\_00137]** dIn E2E Profile 2, MaxDeltaCounter shall be incremented by 1 every time the E2E\_P02Check() function is called, up to the maximum value of 15 (0xF).c

**[PRS\_E2E\_00138]** dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_NONEWDATA if the attribute NewDataAvailable is FALSE.c*[\(RS\\_-](#page-15-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02Check() function evaluates the value of the Counter in Data.

since the most recently received valid message is provided to the SW-C.

Details on the calculation of DeltaCounter are depicted in Figure 7-12.

Data[2], ... Data[Config->DataLength/8-1], Data ID

further evaluation steps.

messages is performed.

<span id="page-56-0"></span>E2E\_P02STATUS\_REPEATED.

<span id="page-56-2"></span>messages.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-56-3"></span>*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-56-4"></span>*[E2E\\_08528\)](#page-15-1)*

57 of 185

due to the range of values [0...15].c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

CalculatedCRC with the value of CRC stored in Data.

**[PRS\_E2E\_00139]** dIn E2E Profile 2, the E2E\_P02Check() function shall determine the specific Data ID from DataIDList using the Counter of the received Data as index.c

**[PRS\_E2E\_00140]** dIn E2E Profile 2, the E2E\_P02Check() function shall calculate CalculatedCRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data

<span id="page-57-1"></span>**[PRS\_E2E\_00141]** dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_WRONGCRC if the calculated CalculatedCRC value differs from

<span id="page-57-2"></span>**[PRS\_E2E\_00142]** dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_INITIAL if the flag WaitForFirstData is TRUE.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-57-3"></span>**[PRS\_E2E\_00143]** dIn E2E Profile 2, the E2E\_P02Check() function shall clear the flag WaitForFirstData if it returns with Status E2E\_P02STATUS\_INITIAL.c*[\(RS\\_E2E\\_-](#page-15-1)*

For the first message after start up no plausibility check of the Counter is possible. Thus, at least a minimum number of messages need to be received in order to perform a check of the Counter values and in order to guarantee that at least one correct

if the calculated value of DeltaCounter exceeds the value of MaxDeltaCounter.c*[\(RS\\_-](#page-15-1)*

**[PRS\_E2E\_00146]** dThe E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_REPEATED if the calculated DeltaCounter equals 0.c*[\(RS\\_-](#page-15-1)*

<span id="page-57-6"></span>**[PRS\_E2E\_00147]** dThe E2E\_P02Check() function shall set Status to

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State –> NoNewOrRepeatedDataCounter <=

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

buffer (Data) extended with the determined Data ID.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

**[PRS\_E2E\_00145]** dThe E2E\_P02Check() function shall

• re-initialize SyncCounter with SyncCounterInit

E2E\_P02STATUS\_OK if the following conditions are true:

Config –> MaxNoNewOrRepeatedData); and

**[PRS\_E2E\_00298]** dThe E2E\_P02Check() function shall

• the calculated DeltaCounter equals 1; and

• the SyncCounter equals 0.

• set Status to E2E\_P02STATUS\_WRONGSEQUENCE; and

<span id="page-57-0"></span>*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-57-4"></span>message was received.

*[08528\)](#page-15-1)*

<span id="page-57-5"></span>*[E2E\\_08528\)](#page-15-1)*

*[E2E\\_08528\)](#page-15-1)*

<span id="page-57-7"></span>c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

58 of 185

the value of the CRC in Data.

• re-initialize SyncCounter with SyncCounterInit; and

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

<span id="page-58-3"></span>**[PRS\_E2E\_00299]** dThe E2E\_P02Check() function shall

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

Config MaxNoNewOrRepeatedData); and

• decrement SyncCounter by 1; and

• the SyncCounter exceeds 0.

MaxNoNewOrRepeatedData); and

equal to MaxDeltaCounter.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

• E2E\_P02STATUS\_OKSOMELOST; or

• the SyncCounter equals 0.

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_INITIAL; or

RepeatedData)

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

59 of 185

• set Status to E2E\_P02STATUS\_SYNC; if the following conditions are true:

• set Status to E2E\_P02STATUS\_SYNC if the following conditions are true:

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State NoNewOrRepeatedDataCounter =/<

<span id="page-58-0"></span>**[PRS\_E2E\_00148]** dThe E2E\_P02Check() function shall set Status to

• the calculated DeltaCounter is greater-than 1 but less-than or equal to MaxDelta-

• the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOr-RepeatedData (i.e. State NoNewOrRepeatedDataCounter =/< Config

<span id="page-58-1"></span>**[PRS\_E2E\_00149]** dThe E2E\_P02Check() function shall set the value LostData to (DeltaCounter - 1) if the calculated DeltaCounter is greater-than 1 but less-than or

<span id="page-58-2"></span>**[PRS\_E2E\_00150]** dThe E2E\_P02Check() function shall r-initialize MaxDeltaCounter

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02STATUS\_OKSOMELOST if the following conditions are true:

Counter (i.e. 1 < DeltaCounter =/< MaxDeltaCounter); and

with MaxDeltaCounterInit if it returns one of the following Status:

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

• the value of the NoNewOrRepeatedDataCounter exceeds MaxNoNewOrRepeatedData. (i.e. State NoNewOrRepeatedDataCounter > Config MaxNoNewOr-

• E2E\_P02STATUS\_SYNC; or

0 (i.e. SyncCounter > 0).

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_INITIAL; or

• E2E\_P02STATUS\_SYNC; or

0 (i.e. SyncCounter > 0).

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_SYNC; or

Counter of Data if it returns one of the following Status:

peatedDataCounter to 0 if it returns one of the following status:

• E2E\_P02STATUS\_OKSOMELOST; or

• E2E\_P02STATUS\_OKSOMELOST; or

• E2E\_P02STATUS\_WRONGSEQUENCE

<span id="page-59-0"></span>**6.4.3.1 Profile 2 Check Status Enumeration**

<span id="page-59-5"></span>**Name State**

following enumeration values (see [Table](#page-59-5) [6.16\)](#page-59-5).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

*[\(RS\\_E2E\\_08528\)](#page-15-1)*

60 of 185

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

<span id="page-59-1"></span>**[PRS\_E2E\_00151]** dThe E2E\_P02Check() function shall set LastValidCounter to

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

<span id="page-59-2"></span>**[PRS\_E2E\_00300]** dThe E2E\_P02Check() function shall reset the NoNewOrRe-

<span id="page-59-3"></span>**[PRS\_E2E\_00301]** dThe E2E\_P02Check() function shall increment NoNewOrRepeatedDataCounter by 1 if it returns the Status E2E\_P02STATUS\_NONEWDATA or E2E\_P02STATUS\_REPEATED up to the maximum value of Counter (i.e. 15 or 0xF).c

<span id="page-59-4"></span>**[PRS\_E2E\_00589]** dThe E2E\_P02Check function shall set State->Status to one of the

**Type**

— AUTOSAR CONFIDENTIAL —

**Description**

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently

communication medium, but the CRC is

The new data has been received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

ing to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

cording to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta-Counter =MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

counter is not finalized yet.

E2E\_P02STATUS\_OK OK The new data has been received accord-

E2E\_P02STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P02STATUS\_WRONGCRC Error The data has been received according to

Valid

E2E\_P02STATUS\_INITIAL Initial The new data has been received accord-

E2E\_P02STATUS\_REPEATED Error The new data has been received accord-

E2E\_P02STATUS\_OKSOMELOST OK The new data has been received ac-

— AUTOSAR CONFIDENTIAL —

E2E\_P02STATUS\_SYNC Not

61 of 185

tion.

executed.

incorrect.

0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

E2E\_P02STATUS\_WRONGSEQUENCE Error The new data has been received ac-

**Table 6.16: E2E Profile 2 Check Status Enumeration**

DataIDList 0x01, 0x02, 0x03, 0x04,

**Table 6.17: E2E Profile 2 protocol example configuration**

**Table 6.18: E2E Profile 2 example state initialization**

— AUTOSAR CONFIDENTIAL —

**E2E\_P02ConfigType field Value** DataLength 64

MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P02ProtectStateType field Value** Counter 0

<span id="page-61-0"></span>**6.4.4 E2E Profile 2 Protocol Examples**

Result data of E2E\_P02Protect() with data equals all zeros (0x00), counter starting with 1 (note: first used counter is 1, although counter field is initialized with 0, as counter is

 0x02 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x03 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x04 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x05 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 0x06 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x07 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x08 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 0x09 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x0a 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x0c 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 0x0e 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x0f 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x10 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 0x01 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.19: E2E Profile 2 example protect result**

<span id="page-62-1"></span>**[PRS\_E2E\_00372]** dProfile 4 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Table](#page-62-2)

CRC 32 bits, polynomial in normal form 0x1F4ACFB13, provided by CRC library.

**Table 6.20: E2E Profile 4 mechanisms**

— AUTOSAR CONFIDENTIAL —

**0 1 2 3 4 5 6 7**

*Data*

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCPIP.

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

incremented before usage):

**Counter DataID Byte**

*CRC 4 bit*

<span id="page-62-0"></span>**6.5 Specification of E2E Profile 4**

**Control field Description**

Counter 16-bits.

63 of 185

*Data + 4 bit Counter*

<span id="page-62-2"></span>[6.20\)](#page-62-2).c*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1) [RS\\_E2E\\_08533\)](#page-17-2)*

Data ID 32-bits, unique system-wide.

Length 16 bits, to support dynamic-size data.

The E2E mechanisms can detect the following faults or effects of faults:

CRC (to detect corruption at any of receivers)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter (loss on specific receivers)

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

The header of the E2E Profile 4 has one fixed layout, as follows:

1. Big Endian (most significant byte fist) - imposed by profile

E2E header fields (e.g. E2E Counter) are encoded as:

**Table 6.21: Detectable communication faults using Profile 4**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 4, the user data layout (of the data to be protected) is not constrained by E2E Profile 4 - there is only a requirement that the length of data to be protected is

**Figure 6.28: E2E Profile 4 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

— AUTOSAR CONFIDENTIAL —

2. LSB Fist (least significant bit within byte first) - imposed by TCPIP bus

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[2\]](#page-10-6).

<span id="page-63-0"></span>**6.5.1 Data Layout**

multiple of 1 byte.

64 of 185

<span id="page-63-2"></span>**6.5.1.2 Header layout**

<span id="page-63-1"></span>**6.5.1.1 User data layout**

subset of the receivers

Masquerading Data ID, CRC

For example, the 16 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 7 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

The header can be placed at a specific location in the protected data, by configuring

In E2E Profile 4, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-64-3"></span>**[PRS\_E2E\_00478]** dIn E2E Profile 4, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF'FF), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Note: This specification was previously falsely identified as PRS\_E2EProtocol\_00324.

Note that the counter value 0xFF'FF is not reseved as a special invalid value, but it is

In E2E Profile 4, on the receiver side, by evaluating the counter of received data against

a. no new data has arrived since last invocation of E2E Supervision check func-

2. OK: a. counter is incremented by one (i.e. no data lost), b. counter is incremented

3. Wrong sequence: a. counter is incremented more than allowed (i.e. too many

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

**[PRS\_E2E\_00326]** dIn the E2E Profile 4, the Data ID shall be explicitly transmitted, i.e.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-64-4"></span>it shall be the part of the transmitted E2E header.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

more than by one, but still within allowed limits (i.e. some data lost),

the counter of previously received data, the following is detected:

the offset of the entire E2E header.

used as a normal counter value.

tion, b. the data is repeated

1. Repetition:

data lost).

<span id="page-64-1"></span>**6.5.3 Data ID**

<span id="page-64-2"></span>element.

65 of 185

sequence counter check.

following document sections.

<span id="page-64-0"></span>**6.5.2 Counter**

**[PRS\_E2E\_UC\_00327]** dIn the E2E profile 4, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

E2E Profile 4 uses a 32-bit CRC, to ensure a high detection rate and high Hamming

**[PRS\_E2E\_00329]** dE2E Profile 4 shall use the Crc\_CalculateCRC32P4 () function of the SWS CRC Supervision for calculating the CRC.c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_E2E\\_-](#page-18-0)*

Note: The CRC used by E2E Profile 4 is different from the CRCs used by FlexRay, CAN and TCP/IP. It is also provided by different software modules (FlexRay, CAN and TCP/IP stack CRCs/checksums are provided by hardware support in Communication

**[PRS\_E2E\_00330]** dIn E2E Profile 4, the CRC shall be calculated over the entire E2E

The previously mentioned mechanisms (CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-65-4"></span>Controllers or by communication stack software, but not by CRC Supervision).

header (excluding the CRC bytes) and over the user data.c*[\(RS\\_E2E\\_08536\)](#page-17-3)*

receiver can detect loss of communication and timeouts.

includes user data + E2E Header (CRC + Counter + Length + DataID).

different data).c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

checked by E2E Supervision using Data ID.

ID.

<span id="page-65-0"></span>**6.5.4 Length**

<span id="page-65-1"></span>**6.5.5 CRC**

<span id="page-65-3"></span>Distance.

*[08539\)](#page-18-0)*

66 of 185

<span id="page-65-2"></span>**6.5.6 Timeout detection**

<span id="page-66-0"></span>**6.5.7 E2E Profile 4 variants**

2. The max Delta Counter is 1

2. The max Delta Counter is 2

shown in [Figure](#page-67-1) [6.29.](#page-67-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-66-3"></span>c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-66-1"></span>**6.5.8 E2E\_P04Protect**

<span id="page-66-4"></span>diagrams in this section.

67 of 185

<span id="page-66-2"></span>**[PRS\_E2E\_00584]** dThe E2E Profile variant 4A is defined as follows:

**[PRS\_E2E\_00585]** dThe E2E Profile variant 4B is defined as follows:

The function E2E\_P04Protect() performs the steps as specified by the following eight

**[PRS\_E2E\_00362]** dThe function E2E\_P04Protect() shall have the overall behavior as

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

1. The CRC is the 64th bit in the signal group

1. The CRC is the 64th bit in the signal group

E2E\_P04Protect(Config, State, Data,

[wrong input]

Length)

Verify inputs of the protect function

> [input ok]

Compute offset

Write DataID

Compute CRC

Write CRC

Increment Counter

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-67-1"></span>return E2E\_E\_OK

**Figure 6.29: E2E Profile 4 Protect**

<span id="page-67-0"></span>**[PRS\_E2E\_00363]** dThe step "Verify inputs of the protect function" in

— AUTOSAR CONFIDENTIAL —

E2E\_P04Protect() shall behave as shown in [Figure](#page-68-2) [6.30.](#page-68-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

return

68 of 185

E2E\_E\_INPUTERR\_NULL

[null input]

Write Counter

Write Length

wrong input

[FALSE]

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

E2E\_P04Protect()

[FALSE]

<span id="page-68-2"></span>null input

E2E\_P04Protect()

E2E\_P04Check()

E2E\_P04Forward()

E2E\_P04Protect()

E2E\_P04Forward()

69 of 185

(Config != NULL) && (State != NULL) && (Data != NULL)

input ok

**Figure 6.30: E2E Profile 4 Protect step "Verify inputs of the protect function"**

<span id="page-68-1"></span>**[PRS\_E2E\_00376]** dThe step "Compute offset" in E2E\_P04Protect(), E2E\_P04Forward() and E2E\_P04Check() shall behave as shown in [Figure](#page-68-3) [6.31.](#page-68-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-68-3"></span>**Figure 6.31: E2E Profile 4 Protect step "Compute offset"**

<span id="page-68-0"></span>**[PRS\_E2E\_00364]** dThe step "Write Length" in E2E\_P04Protect() and E2E\_P04Forward() shall behave as shown in [Figure](#page-68-4) [6.32.](#page-68-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

**Figure 6.32: E2E Profile 4 Protect step "Write Length"**

— AUTOSAR CONFIDENTIAL —

<span id="page-68-4"></span>Copy 2-byte Length on bytes Data[Offset...Offset+1] in Big Endian order

Offset = Config->Offset / 8

-

 - 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

[TRUE]

[TRUE]

<span id="page-69-0"></span>**[PRS\_E2E\_00365]** dThe step "Write Counter" in E2E\_P04Protect() shall behave as shown in [Figure](#page-69-3) [6.33.](#page-69-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-69-3"></span>**Figure 6.33: E2E Profile 4 Protect step "Write Counter"**

<span id="page-69-1"></span>**[PRS\_E2E\_00366]** dThe step "Write DataID" in E2E\_P04Protect() shall behave as shown in [Figure](#page-69-4) [6.34.](#page-69-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-69-4"></span>**Figure 6.34: E2E Profile 4 Protect step "Write DataID"**

<span id="page-69-2"></span>**[PRS\_E2E\_00367]** dThe step "Compute CRC" in E2E\_P04Protect(), E2E\_P04Forward() and in E2E\_P04Check()

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P04Protect()

E2E\_P04Protect()

70 of 185

Copy 2-byte State->Counter on bytes Data[Offset+2...Offset+3] in Big Endian order

Copy 4-byte Config->DataID to bytes Data[Offset+4...Offset+7] in Big Endian order

  -

-

 -

 -

 -

 

 

 

 

 

 

 \$ '

shall behave as shown in [Figure](#page-70-2) [6.35.](#page-70-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Offset + 12 < Length

-

--

  -

 ' '

Copy 4-byte local variable CRC on bytes Data[Offset+8...Offset +11] using big Endian order

 !"-

 

<span id="page-70-2"></span>**Figure 6.35: E2E Profile 4 Protect and Check step "Compute CRC"**

<span id="page-70-0"></span>**[PRS\_E2E\_00368]** dThe step "Write CRC"in E2E\_P04Protect() and E2E\_P04Forward() shall behave as shown in [Figure](#page-70-3) [6.36.](#page-70-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-70-3"></span><span id="page-70-1"></span>**Figure 6.36: E2E Profile 4 Protect step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

• -

 -

 -

•  -

 

 

# \$ % \$ &#

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

-

 -

ComputedCRC = Crc\_CalculateCRC32P4(Crc\_DataPtr: &Data [offset+12], Crc\_Length: Length-Offset-12, Crc\_StartValue32: ComputedCRC, Crc\_IsFirstCall: FALSE)

[false] [true]

E2E\_P04Protect()

E2E\_P04Forward()

uint32 ComputedCRC = Crc\_CalculateCRC32P4(Crc\_DataPtr: &Data[0], Crc\_Length: Offset+8, Crc\_StartValue32: 0xFF'FF'FF'FF, Crc\_IsFirstCall: TRUE)

E2E\_P04Protect()

E2E\_P04Check()

E2E\_P04Forward()

-

-

 

 

 

**[PRS\_E2E\_00369]** dThe step "Increment Counter" in E2E\_P04Protect() and E2E\_P04Forward() shall behave as shown in [Figure](#page-71-2) [6.37.](#page-71-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

State->Counter++

<span id="page-71-2"></span>**Figure 6.37: E2E Profile 4 Protect step "Increment Counter"**

The E2E\_P04Forward() function of E2E Profile 4 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P04Protect(). The function E2E\_P04Forward() performs the steps as specified by the following four dia-

**[PRS\_E2E\_00615] Draft** dThe function E2E\_P04Forward() shall have the overall be-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P04Protect()

E2E\_P04Forward()

<span id="page-71-0"></span>**6.5.9 E2E\_P04Forward**

<span id="page-71-1"></span>grams in this section.

72 of 185

havior as shown in [Figure](#page-72-1) [6.38.](#page-72-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Write DataID

Write Length

Write Counter

Protect\_Compute CRC

Increment Counter

Protect\_Write CRC

Verify inputs of the protect function

input] [wrong

E2E\_P04Forward(Config, State, Data, Length,

CheckStatus)

[null

Compute offset

-

 - 

input]

 

<span id="page-72-1"></span>return E2E\_E\_OK

**Figure 6.38: E2E Profile 4 Forward**

<span id="page-72-0"></span>**[PRS\_E2E\_00616] Draft** dThe step "Verify inputs of the forward function" in

— AUTOSAR CONFIDENTIAL —

E2E\_P04Forward() shall behave as shown in [Figure](#page-73-2) [6.39.](#page-73-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

return

73 of 185

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.5.8](#page-66-1)

• "Compute Offset" see [\[PRS\\_E2E\\_00376\]](#page-68-1)

• "Write Length" see [\[PRS\\_E2E\\_00364\]](#page-68-0)

• "Write CRC" see [\[PRS\\_E2E\\_00368\]](#page-70-0)

• "Compute CRC" see [\[PRS\\_E2E\\_00367\]](#page-69-2)

• "Increment Counter" see [\[PRS\\_E2E\\_00369\]](#page-70-1)

return

E2E\_E\_INPUTERR\_WRONG

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

[FALSE]

E2E\_P04Forward()

have as shown in [Figure](#page-73-3) [6.40.](#page-73-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

E2E\_P04Forward()

if ForwardStatus == E2E\_P\_REPEATED

 

-

74 of 185

-

 

State->Counter - -

 

null input

[TRUE] [TRUE] [FALSE]

<span id="page-73-2"></span>**Figure 6.39: E2E Profile 4 Forward step "Verify inputs of the forward function"**

<span id="page-73-0"></span>**[PRS\_E2E\_00617] Draft** dThe step "Write Counter" in E2E\_P04Forward() shall be-

input ok

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

<span id="page-73-3"></span>Copy 2-byte State->Counter on bytes Data[Offset+2...Offset+3] in Big Endian order

<span id="page-73-1"></span>**Figure 6.40: E2E Profile 4 Forward step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

State->Counter = State- >Counter + Config->MaxDeltaCounter

[TRUE]

[TRUE]

wrong input

else

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[FALSE]

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8) && ForwardStatus != E2E\_P\_NONEWDATA

**[PRS\_E2E\_00618] Draft** dThe step "Write DataID" in E2E\_P04Forward() shall behave as shown in [Figure](#page-74-2) [6.41.](#page-74-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

[TRUE] [FALSE]

<span id="page-74-2"></span>**Figure 6.41: E2E Profile 4 Forward step "Write DataID"**

<span id="page-74-1"></span>The function E2E\_P04Check performs the actions as as specified by the following seven diagrams in this section and according to diagram PRS\_E2EProtocol\_00367.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

if ForwardStatus == E2E\_P\_ERROR

E2E\_P04Forward()

<span id="page-74-0"></span>**6.5.10 E2E\_P04Check**

75 of 185

Copy 4-byte Config->DataID+1 to bytes Data[Offset+4...Offset+7] in Big Endian order

Copy 4-byte Config->DataID to bytes Data[Offset+4...Offset+7] in Big Endian order

**[PRS\_E2E\_00355]** dThe function E2E\_P04Check() shall have the overall behavior as shown in [Figure](#page-75-1) [6.42.](#page-75-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Verify inputs of the check function

> > [input ok]

[FALSE]

Read DataID

Read CRC

Compute CRC

Do checks

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-75-1"></span>return E2E\_E\_OK

**Figure 6.42: E2E Profile Check**

— AUTOSAR CONFIDENTIAL —

return

76 of 185

<span id="page-75-0"></span>E2E\_E\_INPUTERR\_NULL

[null input]

Read Length

Compute offset

[TRUE]

Read Counter

Length)

TRUE

NewDataAvailable ==

E2E\_P04Check(Config, State, Data,

[wrong input]

> wrong input

-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

 

**[PRS\_E2E\_00356]** dThe step "Verify inputs of the check function" in E2E\_P04Check() shall behave as shown in [Figure](#page-76-2) [6.43.](#page-76-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> NewDataAvailable = FALSE

> > Length == 0)

[FALSE]

NULL)

Data != NULL

>MaxDataLength/8)

[FALSE]

(Data != NULL && Length != 0) || (Data == NULL &&

(Length >= Config->MinDataLength/8) && (Length <= Config-

 -

 

 

- -

-

(Config != NULL) && (State !=

 

E2E\_P04Check()

[FALSE]

null input

<span id="page-76-1"></span>77 of 185

 

- -

-- 

[FALSE]

 

 !

 

  -

 "#  \$%

 

- -

 -

 

E2E\_P04Check()

 -

 

 

 

 

[TRUE]

[TRUE]

[TRUE]

input ok

<span id="page-76-2"></span>**Figure 6.43: E2E Profile Check step 'Verify inputs of the check function"**

<span id="page-76-0"></span>**[PRS\_E2E\_00357]** dThe step "Read Length" in E2E\_P04Check() shall behave as shown in [Figure](#page-76-3) [6.44.](#page-76-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Copy bytes Data[Offset...Offset+1] in Big Endian order to uint16 local variable ReceivedLength

<span id="page-76-3"></span>**Figure 6.44: E2E Profile Check step "Read Length"**

— AUTOSAR CONFIDENTIAL —

NewDataAvailable = TRUE

[TRUE]

**[PRS\_E2E\_00358]** dThe step "Read Counter" in E2E\_P04Check() shall behave as shown in [Figure](#page-77-2) [6.45.](#page-77-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-77-2"></span>**Figure 6.45: E2E Profile Check step "Read Counter"**

<span id="page-77-0"></span>**[PRS\_E2E\_00359]** dThe step "Read DataID" in E2E\_P04Check() shall behave as shown in [Figure](#page-77-3) [6.46.](#page-77-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-77-3"></span><span id="page-77-1"></span>**Figure 6.46: E2E Profile Check step "Read DataID"**

— AUTOSAR CONFIDENTIAL —

E2E\_P04Check()

E2E\_P04Check()

78 of 185

Copy bytes Data[Offset+2...Offset+3] in Big Endian order on uint16 local variable ReceivedCounter

> Copy bytes Data[Offset+4...Offset+7] in Big Endian order on uint32 local variable ReceivedDataID

**[PRS\_E2E\_00360]** dThe step "Read CRC" in E2E\_P04Check() shall behave as shown in [Figure](#page-78-1) [6.47.](#page-78-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-78-1"></span>**Figure 6.47: E2E Profile Check step "Read CRC"**

<span id="page-78-0"></span>**[PRS\_E2E\_00361]** dThe step "Do Checks" in E2E\_P04Check() shall behave as shown in [Figure](#page-78-2) [6.48.](#page-78-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-78-2"></span>**Figure 6.48: E2E Profile 4 Check step "Do Checks"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P04Check()

79 of 185

Copy bytes Data[Offset+8...Offset+11] using big Endian order on 4-byte local variable ReceivedCRC

were successful (including counter check,

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

which was incremented by 1).

to E2E\_P04STATUS\_REPEATED.

<span id="page-79-0"></span>**6.5.10.1 Profile 4 Check Status Enumeration**

<span id="page-79-3"></span>**Name State**

<span id="page-79-1"></span>**6.5.11 E2E Profile 4 Protocol Examples**

to be different:

80 of 185

<span id="page-79-2"></span>**[PRS\_E2E\_00590]** dThe step "Do Checks" in E2E\_P04Check shall set State->Status

**Type**

E2E\_P04STATUS\_OK OK The checks of the Data in this cycle

E2E\_P04STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P04STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P04STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P04STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P04STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.22: E2E Profile 4 Check Status Enumeration**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.23: E2E Profile 4 protocol example configuration**

— AUTOSAR CONFIDENTIAL —

**E2E\_P04ConfigType field Value**

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 96 MaxDataLength 32768 MaxDeltaCounter 1

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

to one of the following enumeration values (see [Table](#page-79-3) [6.22\)](#page-79-3).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

**E2E\_P04ProtectStateType field Value** Counter 0

**Field** *Length Counter DataID*

**Field** *CRC Data*

**Field** *Length Counter DataID*

**Field** *CRC Data*

(as with SOME/IP header use case), datalength = 24, counter = 0:

**Field** *Data (upper header)*

<span id="page-80-0"></span>**6.6 Specification of E2E Profile 5**

**Control field Description**

81 of 185

<span id="page-80-2"></span>*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1) [RS\\_E2E\\_08533\)](#page-17-2)*

Counter 8 bits. (explicitly sent)

actual data bytes), offset = 0, counter = 0:

**Table 6.24: E2E Profile 4 example state initialization**

Result data of E2E\_P04Protect() with short data length (length 16 bytes, means 4

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x10 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x34 0xea 0x4b 0xff 0x00 0x00 0x00 0x00

**Table 6.25: E2E Profile 4 example short**

Result data of E2E\_P04Protect() with minimum data length (4 data bytes), offset = 64

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x18 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0xe2 0x4d 0x10 0xfa 0x00 0x00 0x00 0x00

**Table 6.26: E2E Profile 4 example short with SOME/IP use case**

<span id="page-80-1"></span>**[PRS\_E2E\_00394]** dProfile 5 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Table](#page-80-2) [6.27\)](#page-80-2).c

CRC 16 bits, polynomial in normal form 0x1021 (Autosar notation), provided by CRC library. (explicitly sent)

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Data ID 16 bits, unique system-wide. (implicitly sent)E2E

CRC (to detect corruption at any of receivers)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter (loss on specific receivers)

**Table 6.27: E2E Profile 5 mechanisms**

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

The header of the E2E Profile 5 has one fixed layout, as follows:

**Table 6.28: Detectable communication faults using Profile 5**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 5, the user data layout (of the data to be protected) is not constrained by E2E Profile 5 - there is only a requirement, that the length of data to be protected is

**Figure 6.49: E2E Profile 5 header**

The bit numbering shown above represents the order in which bits are transmitted. The

— AUTOSAR CONFIDENTIAL —

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

Repetition of information Counter Loss of information Counter Delay of information Counter Masquerading Data ID, CRC

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[2\]](#page-10-6).

<span id="page-81-0"></span>**6.6.1 Data Layout**

multiple of 1 byte.

82 of 185

<span id="page-81-2"></span>**6.6.1.2 Header layout**

<span id="page-81-1"></span>**6.6.1.1 User data layout**

subset of the receivers

1. Little Endian (least significant byte fist) applicable for both implicit and explicit

2. MSB Fist (most significant bit within byte first) - imposed by FlexrayCAN bus.

In E2E Profile 5, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-82-2"></span>**[PRS\_E2E\_00397]** dIn E2E Profile 5, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Note that the counter value 0xFF is not reserved as a special invalid value, but it is

In E2E Profile 5, on the receiver side, by evaluating the counter of received data against

a. no new data has arrived since last invocation of E2E Supervision check func-

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

**[PRS\_E2E\_00399]** dIn the E2E Profile 5, the Data ID shall be implicitly transmitted, by

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

adding the Data ID after the user data in the CRC calculation.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

the counter of previously received data, the following is detected:

a. counter is incremented by one (i.e. no data lost),

header fields - imposed by profile

<span id="page-82-0"></span>**6.6.2 Counter**

used as a normal counter value.

b. the data is repeated

some data lost),

sequence counter check.

<span id="page-82-1"></span>**6.6.3 Data ID**

<span id="page-82-3"></span>element.

83 of 185

following document sections.

1. Repetition:

tion,

2. OK:

<span id="page-83-5"></span>The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 6).

different data).c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

checked by E2E Supervision using Data ID.

<span id="page-83-4"></span>tion).c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_E2E\\_08539\)](#page-18-0)*

the Data ID.c*[\(RS\\_E2E\\_08539,](#page-18-0) [RS\\_E2E\\_08536\)](#page-17-3)*

receiver can detect loss of communication and timeouts.

In Profile 5 there is no explicit transmission of the length.

ID.

<span id="page-83-0"></span>**6.6.4 Length**

<span id="page-83-1"></span>**6.6.5 CRC**

84 of 185

Hamming Distance.

<span id="page-83-2"></span>**6.6.6 Timeout detection**

**[PRS\_E2E\_UC\_00463]** dIn the E2E profile 5, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

E2E Profile 5 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

<span id="page-83-3"></span>**[PRS\_E2E\_00400]** dE2E Profile 5 shall use the Crc\_CalculateCRC16() function of the SWS CRC Supervision for calculating the CRC (Polynomial: 0x1021; Autosar nota-

**[PRS\_E2E\_00401]** dIn E2E Profile 5, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended at the end with

The previously mentioned mechanisms (for Profile 5: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == FALSE means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P05STATUS\_REPEATED means that the

— AUTOSAR CONFIDENTIAL —

transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions repre-

The function E2E\_P05Protect() performs the steps as specified by the following six

<span id="page-84-1"></span>**[PRS\_E2E\_00403]** dThe function E2E\_P05Protect() shall have the overall behavior as shown in [Figure](#page-84-3) [6.50.](#page-84-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Verify inputs of the protect function

> > Compute offset

[input ok]

Write Counter

Compute CRC

Write CRC

Increment Counter

<span id="page-84-3"></span>return E2E\_E\_OK

**Figure 6.50: E2E Profile 5 Protect**

— AUTOSAR CONFIDENTIAL —

return

85 of 185

<span id="page-84-2"></span>E2E\_E\_INPUTERR\_NULL

[null input]

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Length)

E2E\_P05Protect(Config, State, Data,

[wrong input]

sent an unavailability of valid data that was updated since the previous cycle.

<span id="page-84-0"></span>**6.6.7 E2E\_P05Protect**

diagrams in this section.

**[PRS\_E2E\_00404]** dThe step "Verify inputs of the protect function" in E2E\_P05Protect() shall behave as shown in [Figure](#page-85-3) [6.51.](#page-85-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Length == Config->DataLength/8

**Figure 6.51: E2E Profile 5 Protect step "Verify inputs of the protect function"**

<span id="page-85-2"></span>**[PRS\_E2E\_00469]** dThe step "Compute offset" in E2E\_P05Protect(), E2E\_P05Forward() and E2E\_P05Check() shall behave as shown in [Figure](#page-85-4) [6.52.](#page-85-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-85-4"></span>**Figure 6.52: E2E Profile 5 Protect step "Compute offset"**

<span id="page-85-0"></span>**[PRS\_E2E\_00405]** dThe step "Write Counter" in E2E\_P05Protect() shall behave as shown in [Figure](#page-85-5) [6.53.](#page-85-5)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

E2E\_P05Protect()

Copy 1-byte State->Counter on byte Data[Offset+2] in Little Endian order

<span id="page-85-5"></span>**Figure 6.53: E2E Profile 5 Protect step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

E2E\_P05Protect()

E2E\_P05Protect()

E2E\_P05Check()

E2E\_P05Forward()

<span id="page-85-3"></span>no input

<span id="page-85-1"></span>86 of 185

[FALSE]

(Config != NULL) && (State != NULL) && (Data != NULL)

input ok wrong input

-

Offset = Config->Offset / 8

 - 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

[FALSE] [TRUE]

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

**[PRS\_E2E\_00406]** dThe step "Compute CRC" in E2E\_P05Protect() and in E2E\_P05Check shall behave as shown in [Figure](#page-86-2) [6.54.](#page-86-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Config->Offset > 0

[TRUE] [FALSE]

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-86-2"></span>ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.54: E2E Profile 5 Protect and Check step "Compute CRC"**

<span id="page-86-0"></span>**[PRS\_E2E\_00407]** dThe step "Write CRC" in E2E\_P05Protect() and E2E\_P05Forward() shall behave as shown in [Figure](#page-86-3) [6.55.](#page-86-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

E2E\_P05Protect()

Copy 2-byte local variable CRC on bytes Data[Offset+0...Offset+1] using Little Endian order

<span id="page-86-3"></span>**Figure 6.55: E2E Profile 5 Protect step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P05Check()

<span id="page-86-1"></span>87 of 185

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P05Protect()

-

-

 

 

 

**[PRS\_E2E\_00409]** dThe step "Increment Counter" in E2E\_P05Protect() and E2E\_P05Forward() shall behave as shown in [Figure](#page-87-2) [6.56.](#page-87-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

State->Counter++

<span id="page-87-2"></span>**Figure 6.56: E2E Profile 5 Protect step "Increment Counter"**

The E2E\_P05Forward() function of E2E Profile 5 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P05Protect(). The function E2E\_P05Forward() performs the steps as specified by the following four dia-

<span id="page-87-1"></span>**[PRS\_E2E\_00639] Draft** dThe function E2E\_P05Forward() shall have the overall be-

E2E\_P05Forward(Config, State, Data, Length,

Verify inputs of the protect function

Compute offset

Write Counter

Compute CRC

Write CRC

Increment Counter

<span id="page-87-3"></span>return E2E\_E\_OK

**Figure 6.57: E2E Profile 5 Forward**

— AUTOSAR CONFIDENTIAL —

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P05Protect()

E2E\_P05Forward()

<span id="page-87-0"></span>**6.6.8 E2E\_P05Forward**

grams in this section.

havior as shown in [Figure](#page-87-3) [6.57.](#page-87-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

return

88 of 185

E2E\_E\_INPUTERR\_NULL

ForwardStatus )

Following steps are described in Section in Section [6.6.7](#page-84-0)

• "Compute Offset" see [\[PRS\\_E2E\\_00469\]](#page-85-2)

• "Increment Counter" see [\[PRS\\_E2E\\_00409\]](#page-86-1)

E2E\_P05Foward()

no input

have as shown in [Figure](#page-88-4) [6.59.](#page-88-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

if ForwardStatus == E2E\_P\_REPEATED

 

 

<span id="page-88-4"></span> 

-

<span id="page-88-2"></span>89 of 185

-

[FALSE]

<span id="page-88-0"></span>**[PRS\_E2E\_00619] Draft** dThe step "Verify inputs of the forward function" in

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

input ok

[TRUE]

<span id="page-88-3"></span>**Figure 6.58: E2E Profile 5 Forward step "Verify inputs of the forward function"**

<span id="page-88-1"></span>**[PRS\_E2E\_00620] Draft** dThe step "Write Counter" in E2E\_P05Forward() shall be-

E2E\_P05Forward()

[FALSE]

[TRUE]

&& ForwardStatus != E2E\_P\_NONEWDATA

> wrong input

Copy 1-byte State->Counter on byte Data[Offset+2] in Little Endian order

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Config->MaxDeltaCounter

if ForwardStatus ==

State->Counter - - State->Counter = State->Counter +

[TRUE] [TRUE]

**Figure 6.59: E2E Profile 5 Forward step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

E2E\_P\_WRONGSEQUENCE else

[FALSE]

Length == Config->DataLength/8

[FALSE]

E2E\_P05Forward() shall behave as shown in [Figure](#page-88-3) [6.58.](#page-88-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

• "Write CRC" see [\[PRS\\_E2E\\_00407\]](#page-86-0)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[FALSE]

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1) & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1)>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00621] Draft** dThe step "Compute CRC" in E2E\_P05Forward() shall behave as shown in [Figure](#page-89-2) [6.60.](#page-89-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Config->Offset > 0

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

[FALSE]

[TRUE]

<span id="page-89-2"></span>**Figure 6.60: E2E Profile 5 Forward step "Compute CRC"**

The function E2E\_P05Check performs the actions as specified by the following six

— AUTOSAR CONFIDENTIAL —

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

E2E\_P05Forward()

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-89-0"></span>**6.6.9 E2E\_P05Check**

<span id="page-89-1"></span>diagrams in this section.

**[PRS\_E2E\_00411]** dThe function E2E\_P05Check() shall have the overall behavior as shown in [Figure](#page-90-1) [6.61.](#page-90-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Verify inputs of the check function

> > NewDataAvailable == TRUE

Read Counter

Compute offset

[TRUE]

Read CRC

Compute CRC

Do checks

**Figure 6.61: E2E Profile 5 Check**

— AUTOSAR CONFIDENTIAL —

return

91 of 185

<span id="page-90-0"></span>E2E\_E\_INPUTERR\_NULL

[null input]

[FALSE]

<span id="page-90-1"></span>return E2E\_E\_OK

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P05Check(Config, State, Data, Length)

[input ok] [wrong input]

wrong input

[FALSE]

[FALSE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00412]** dThe step "Verify inputs of the check function" in E2E\_P05Check() shall behave as shown in [Figure](#page-91-2) [6.62.](#page-91-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> NewDataAvailable = FALSE

> > [TRUE]

[TRUE]

<span id="page-91-2"></span>input ok

**Figure 6.62**

<span id="page-91-0"></span>**[PRS\_E2E\_00413]** dThe step "Read Counter" in E2E\_P05Check() shall behave as shown in [Figure](#page-91-3) [6.63.](#page-91-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Copy byte Data[Offset+2] in Little Endian order on uint8 local variable ReceivedCounter

<span id="page-91-3"></span>**Figure 6.63: E2E Profile 5 Check step "Read Counter"**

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

<span id="page-91-1"></span>92 of 185

 

E2E\_P05Check()

[FALSE]

 

**[PRS\_E2E\_00414]** dThe step "Read CRC" in E2E\_P05Check() shall behave as shown in [Figure](#page-92-1) [6.64.](#page-92-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

E2E\_P05Check()

93 of 185

Copy bytes Data[Offset+0...Offset+1] using Little Endian order on 2-byte local variable ReceivedCRC

<span id="page-92-1"></span><span id="page-92-0"></span>**Figure 6.64: E2E Profile 5 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

**[PRS\_E2E\_00416]** dThe step "Do Checks' in E2E\_P05Check() shall behave as shown in [Figure](#page-93-2) [6.65.](#page-93-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-93-2"></span>**Figure 6.65: E2E Profile 5 Check step "Do Checks"**

<span id="page-93-1"></span>**[PRS\_E2E\_00591]** dThe step "Do Checks" in E2E\_P05Check shall set State->Status

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

to one of the following enumeration values (see [Table](#page-94-1) [6.29\)](#page-94-1).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-93-0"></span>**6.6.9.1 Profile 5 Check Status Enumeration**

were successful (including counter check,

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

which was incremented by 1).

to E2E\_P05STATUS\_REPEATED.

<span id="page-94-1"></span>**Name State**

<span id="page-94-0"></span>**6.6.10 E2E Profile 5 Protocol Examples**

to be different:

95 of 185

**Type**

E2E\_P05STATUS\_OK OK The checks of the Data in this cycle

E2E\_P05STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P05STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P05STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P05STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P05STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.29: E2E Profile 5 Check Status Enumeration**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.30: E2E Profile 5 protocol example configuration**

**Table 6.31: E2E Profile 5 example state initialization**

— AUTOSAR CONFIDENTIAL —

**E2E\_P05ConfigType field Value** DataID 0x1234 Offset 0x0000 DataLength 24 MaxDeltaCounter 1

**E2E\_P05ProtectStateType field Value** Counter 0

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

Result data of E2E\_P05Protect() with short data length (length 8 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x01c 0xca 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.32: E2E Profile 5 example short**

Result data of E2E\_P05Protect() with short data length (length 16 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x28 0x91 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.33: E2E Profile 5 example short with SOME/IP use case**

<span id="page-95-1"></span>**[PRS\_E2E\_00479]** dProfile 6 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Table](#page-95-2)

Length 16 bits, to support dynamic-size data. (explicitly sent)

Data ID 16-bits, unique system-wide. (implicitly sent)

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

CRC 16-bits, polynomial in normal form 0x1021 (Autosar nota-

**Table 6.34: E2E Profile 6 mechanisms**

— AUTOSAR CONFIDENTIAL —

tion), provided by CRC library. (explicitly sent)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *CRC Counter Data*

**Field** *Data (upper header)*

[6.34\)](#page-95-2).c*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1) [RS\\_E2E\\_08533\)](#page-17-2)*

Counter 8-bits. (explicitly sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter

96 of 185

Masquerading Data ID, CRC

<span id="page-95-0"></span>**6.7 Specification of E2E Profile 6**

<span id="page-95-2"></span>**Control field Description**

**Field** *CRC Counter Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

data bytes), offset = 0, counter = 0:

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

Corruption of information CRC

Blocking access to a communication channel Counter (loss or timeout)

The header of the E2E Profile 6 has one fixed layout, as follows:

E2E header fields (e.g. E2E Counter) are encoded as:

header fields - imposed by profile

**Table 6.35: Detectable communication faults using Profile 6**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 6, the user data layout (of the data to be protected) is not constrained by E2E Profile 6 - there is only a requirement that the length of data to be protected is

**Figure 6.66: E2E Profile 6 header**

The bit numbering shown above represents the order in which bits are transmitted. The

1. Big Endian (most significant byte fist), applicable for both implicit and explicit

In E2E Profile 6, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-96-4"></span>**[PRS\_E2E\_00417]** dIn E2E Profile 6, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

2. LSB Fist (least significant bit within byte first) - imposed by TCP/IP bus

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[2\]](#page-10-6).

<span id="page-96-0"></span>**6.7.1 Data Layout**

multiple of 1 byte.

<span id="page-96-3"></span>**6.7.2 Counter**

97 of 185

<span id="page-96-2"></span>**6.7.1.2 Header layout**

<span id="page-96-1"></span>**6.7.1.1 User data layout**

subset of the receivers

by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Note that the counter value 0xFF is not reserved as a special invalid value, but it is

In E2E Profile 6, on the receiver side, by evaluating the counter of received data against

a. no new data has arrived since last invocation of E2E Supervision check func-

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

**[PRS\_E2E\_00419]** dIn the E2E Profile 6, the Data ID shall be implicitly transmitted, by

**[PRS\_E2E\_UC\_00464]** dIn the E2E profile 6, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

adding the Data ID after the user data in the CRC calculation.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-97-2"></span>The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 5).

the counter of previously received data, the following is detected:

a. counter is incremented by one (i.e. no data lost),

used as a normal counter value.

b. the data is repeated

some data lost),

sequence counter check.

<span id="page-97-0"></span>**6.7.3 Data ID**

<span id="page-97-1"></span>element.

ID.

98 of 185

following document sections.

different data).c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

1. Repetition:

tion,

2. OK:

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

In Profile 6 the length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. In Profile 6 there is a explicit transmission of the length. The Length includes user data +

E2E Profile 6 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

<span id="page-98-3"></span>**[PRS\_E2E\_00420]** dE2E Profile 6 shall use the Crc\_CalculateCRC16() function of the SWS CRC Supervision for calculating the CRC (Polynomial: 0x1021; Autosar nota-

<span id="page-98-4"></span>**[PRS\_E2E\_00421]** dIn E2E Profile 6, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended with the Data ID.c

The previously mentioned mechanisms (for Profile 6: CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively I-PDUs, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == FALSE means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P06STATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions repre-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

sent an unavailability of valid data that was updated since the previous cycle.

checked by E2E Supervision using Data ID.

E2E Header (CRC + Counter + Length).

tion).c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_E2E\\_08539\)](#page-18-0)*

receiver can detect loss of communication and timeouts.

*[\(RS\\_E2E\\_08539,](#page-18-0) [RS\\_E2E\\_08536\)](#page-17-3)*

<span id="page-98-2"></span>**6.7.6 Timeout detection**

<span id="page-98-0"></span>**6.7.4 Length**

<span id="page-98-1"></span>**6.7.5 CRC**

99 of 185

Hamming Distance.

<span id="page-99-0"></span>**6.7.7 E2E\_P06Protect**

<span id="page-99-1"></span>diagrams in this section.

The function E2E\_P06Protect() performs the steps as specified by the following seven

**[PRS\_E2E\_00423]** dThe function E2E\_P06Protect() shall have the overall behavior as shown in [Figure](#page-99-3) [6.67.](#page-99-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)* E2E\_P06Protect(Config, State, Data,

> Verify inputs of the protect function

> > [input ok]

Compute offset

Write Counter

Write Length

Compute CRC

Write CRC

Increment Counter

**Figure 6.67: E2E Profile 6 Protect**

— AUTOSAR CONFIDENTIAL —

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[wrong input]

<span id="page-99-3"></span>return E2E\_E\_OK

return

100 of 185

<span id="page-99-2"></span>E2E\_E\_INPUTERR\_NULL

[null input] Length)

[FALSE]

**[PRS\_E2E\_00424]** dThe step "Verify inputs of the protect function" in E2E\_P06Protect() shall behave as shown in [Figure](#page-100-3) [6.68.](#page-100-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

E2E\_P06Protect()

<span id="page-100-3"></span>no input

E2E\_P06Protect()

E2E\_P06Check()

E2E\_P06Forward()

E2E\_P06Protect()

E2E\_P06Forward()

<span id="page-100-1"></span>101 of 185

[FALSE]

(Config != NULL) && (State != NULL) && (Data != NULL)

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

**Figure 6.68: E2E Profile 6 Protect step "Verify inputs of the protect function"**

<span id="page-100-2"></span>**[PRS\_E2E\_00470]** dThe step "Compute offset" in E2E\_P06Protect(), E2E\_P06Forward() and E2E\_P06Check() shall behave as shown in [Figure](#page-100-4) [6.69.](#page-100-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-100-4"></span>**Figure 6.69: E2E Profile 6 Protect, Forward and Check step "Compute offset"**

<span id="page-100-0"></span>**[PRS\_E2E\_00425]** dThe step "Write Length" in E2E\_P06Protect() and E2E\_P06Forward() shall behave as shown in [Figure](#page-100-5) [6.70.](#page-100-5)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-100-5"></span>**Figure 6.70: E2E Profile 6 Protect and Forward step "Write Length"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

[TRUE]

input ok wrong input

-

Offset = Config->Offset / 8

Copy 2-byte Length on bytes Data[Offset+2...Offset+3] in Big Endian order

 - 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

**[PRS\_E2E\_00426]** dThe step "Write Counter" in E2E\_P06Protect() shall behave as shown in [Figure](#page-101-2) [6.71.](#page-101-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

E2E\_P06Protect()

E2E\_P06Protect()

102 of 185

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

E2E\_P06Check()

Copy 1-byte State->Counter on byte Data[Offset+4] in Big Endian order

<span id="page-101-2"></span>**Figure 6.71: E2E Profile 6 Protect step "Write Counter"**

<span id="page-101-0"></span>**[PRS\_E2E\_00427]** dThe step "Compute CRC" in E2E\_P06Protect() and E2E\_P06Check() shall behave as shown in [Figure](#page-101-3) [6.72.](#page-101-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Config->Offset > 0

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-101-3"></span>ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-101-1"></span>**Figure 6.72: E2E Profile 6 Protect and Check step "Compute CRC"**

— AUTOSAR CONFIDENTIAL —

**[PRS\_E2E\_00428]** dThe step "Write CRC" in E2E\_P06Protect() and E2E\_P06Forward() shall behave as shown in [Figure](#page-102-3) [6.73.](#page-102-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-102-3"></span>**Figure 6.73: E2E Profile 6 Protect and Forward step "Write CRC"**

<span id="page-102-1"></span>**[PRS\_E2E\_00429]** dThe step "Increment Counter" in E2E\_P06Protect() and E2E\_P06Forward() shall behave as shown in [Figure](#page-102-4) [6.74.](#page-102-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

State->Counter++

<span id="page-102-4"></span>**Figure 6.74: E2E Profile 6 Protect and Forward step "Increment Counter"**

The E2E\_P06Forward() function of E2E Profile 6 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P06Protect(). The function E2E\_P06Forward() performs the steps as specified by the following four dia-

**[PRS\_E2E\_00622] Draft** dThe function E2E\_P06Forward() shall have the overall be-

— AUTOSAR CONFIDENTIAL —

E2E\_P06Protect()

E2E\_P06Forward()

E2E\_P06Protect()

E2E\_P06Forward()

<span id="page-102-0"></span>**6.7.8 E2E\_P06Forward**

<span id="page-102-2"></span>grams in this section.

103 of 185

havior as shown in [Figure](#page-103-1) [6.75.](#page-103-1)c*[\(RS\\_E2E\\_08639\)](#page-20-0)*

Copy 2-byte local variable CRC on bytes Data[Offset+0...Offset +1] using big Endian order

-

-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

 

E2E\_P06Forward(Config, State, Data, Length,

Verify inputs of the protect function

Compute offset

[input ok]

Write Counter

Write Length

Compute CRC

Write CRC

Increment Counter

<span id="page-103-1"></span>return E2E\_E\_OK

**Figure 6.75: E2E Profile 6 Forward**

<span id="page-103-0"></span>**[PRS\_E2E\_00623] Draft** dThe step "Verify inputs of the forward function" in

— AUTOSAR CONFIDENTIAL —

E2E\_P06Forward() shall behave as shown in [Figure](#page-104-2) [6.76.](#page-104-2)c*[\(RS\\_E2E\\_08639\)](#page-20-0)*

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ForwardStatus)

return

104 of 185

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.7.7](#page-99-0)

• "Compute Offset" see [\[PRS\\_E2E\\_00470\]](#page-100-2)

• "Increment Counter" see [\[PRS\\_E2E\\_00429\]](#page-102-1)

• "Write Length" see [\[PRS\\_E2E\\_00425\]](#page-100-0)

• "Write CRC" see [\[PRS\\_E2E\\_00428\]](#page-101-1)

> wrong input

else

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

(Length >= Config- >MinDataLength/8) && (Length <= Config- >MaxDataLength/8) && (ForwardStatus != E2E\_P\_NONEWDATA)

<span id="page-104-3"></span>Copy 1-byte State->Counter on byte Data[Offset+4] in Big Endian order

State->Counter = State- >Counter + Config->MaxDeltaCounter

[FALSE] [FALSE]

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

input ok

**Figure 6.76: E2E Profile 6 Forward step "Verify inputs of the forward function"**

<span id="page-104-0"></span>**[PRS\_E2E\_00624] Draft** dThe step "Write Counter" in E2E\_P06Forward() shall be-

[TRUE] [TRUE]

<span id="page-104-1"></span>**Figure 6.77: E2E Profile 6 Forward step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

[FALSE] [TRUE] [FALSE]

[TRUE]

E2E\_P06Forward()

<span id="page-104-2"></span>no input

-

105 of 185

-

 

 

 

have as shown in [Figure](#page-104-3) [6.77.](#page-104-3)c*[\(RS\\_E2E\\_08639\)](#page-20-0)*

E2E\_P06Forward()

State->Counter - -

if ForwardStatus == E2E\_P\_REPEATED

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1)>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1) & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00625] Draft** dThe step "Compute CRC" in E2E\_P06Forward() shall behave as shown in [Figure](#page-105-2) [6.78.](#page-105-2)c*[\(RS\\_E2E\\_08639\)](#page-20-0)*

[FALSE] [TRUE]

<span id="page-105-2"></span>**Figure 6.78: E2E Profile 6 Forward step "Compute CRC"**

The function E2E\_P06Check performs the actions as specified by the following seven

— AUTOSAR CONFIDENTIAL —

Config->Offset > 0

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

E2E\_P06Forward()

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-105-0"></span>**6.7.9 E2E\_P06Check**

<span id="page-105-1"></span>diagrams in this section.

**[PRS\_E2E\_00430]** dThe function E2E\_P06Check() shall have the overall behavior as shown in [Figure](#page-106-1) [6.79.](#page-106-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Length)

NewDataAvailable == TRUE

Verify inputs of the check function

> [input ok]

[FALSE]

[null input]

Read Length

Compute offset

[TRUE]

Read Counter

Read CRC

Compute CRC

Do checks

return

107 of 185

<span id="page-106-0"></span>E2E\_E\_INPUTERR\_NULL

<span id="page-106-1"></span>return E2E\_E\_OK

**Figure 6.79: E2E Profile 6 Check**

— AUTOSAR CONFIDENTIAL —

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P06Check(Config, State, Data,

[wrong input]

**[PRS\_E2E\_00431]** dThe step "Verify Inputs" in E2E\_P06Check() shall behave as shown in [Figure](#page-107-2) [6.80.](#page-107-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> NewDataAvailable = FALSE

> > [TRUE]

NewDataAvailable = TRUE

<span id="page-107-2"></span>**Figure 6.80: E2E Profile 6 Check step "Verify Inputs"**

<span id="page-107-0"></span>**[PRS\_E2E\_00432]** dThe step "Read Length" in E2E\_P06Check() shall behave as shown in [Figure](#page-107-3) [6.81.](#page-107-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Copy bytes Data[Offset+2...Offset+3] in Big Endian order to uint16 local variable ReceivedLength

<span id="page-107-3"></span>**Figure 6.81: E2E Profile 6 Check step "Read Length"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

[TRUE]

- - - 

-

no input

<span id="page-107-1"></span>108 of 185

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

[FALSE]

((Data != NULL) && (Length != 0)) || ((Data == NULL) && (Length == 0))

[FALSE] [TRUE]

  -

!

**[PRS\_E2E\_00433]** dThe step "Read Counter" in E2E\_P06Check() shall behave as shown in [Figure](#page-108-2) [6.82.](#page-108-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

E2E\_P06Check()

E2E\_P06Check()

109 of 185

Copy byte Data[Offset+4] in Big Endian order on uint8 local variable ReceivedCounter

<span id="page-108-2"></span>**Figure 6.82: E2E Profile 6 Check step "Read Counter"**

<span id="page-108-0"></span>**[PRS\_E2E\_00434]** dThe step "Read CRC" in E2E\_P06Check() shall behave as shown in [Figure](#page-108-3) [6.83.](#page-108-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-108-3"></span><span id="page-108-1"></span>**Figure 6.83: E2E Profile 6 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Copy bytes Data[Offset+0...Offset+1] using big Endian order on 2-byte local variable ReceivedCRC

**[PRS\_E2E\_00436]** dThe step "Do Checks" in E2E\_P06Check() shall behave as shown in [Figure](#page-109-0) [6.84.](#page-109-0)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-109-0"></span>**Figure 6.84: E2E Profile 6 Check step "Do Checks"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

were successful (including counter check,

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

which was incremented by 1).

to E2E\_P06STATUS\_REPEATED.

<span id="page-110-0"></span>**6.7.9.1 Profile 6 Check Status Enumeration**

<span id="page-110-3"></span>**Name State**

<span id="page-110-1"></span>**6.7.10 E2E Profile 6 Protocol Examples**

to be different:

111 of 185

<span id="page-110-2"></span>**[PRS\_E2E\_00592]** dThe step "Do Checks" in E2E\_P06Check shall set State->Status

**Type**

E2E\_P06STATUS\_OK OK The checks of the Data in this cycle

E2E\_P06STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P06STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P06STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P06STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P06STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.36: E2E Profile 6 Check Status Enumeration**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.37: E2E Profile 6 protocol example configuration**

— AUTOSAR CONFIDENTIAL —

**E2E\_P06ConfigType field Value** DataID 0x1234 Offset 0x0000 MinDataLength 40 MaxDataLength 32768 MaxDeltaCounter 1

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

to one of the following enumeration values (see [Table](#page-110-3) [6.36\)](#page-110-3).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

**E2E\_P06ProtectStateType field Value** Counter 0

data bytes), offset = 0, counter = 0:

**Table 6.38: E2E Profile 6 example state initialization**

Result data of E2E\_P06Protect() with short data length (length 8 bytes, with 3 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0xb1 0x55 0x00 0x08 0x00 0x00 0x00 0x00

**Table 6.39: E2E Profile 6 example short**

Result data of E2E\_P06Protect() with short data length (length 16 bytes, with 3 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x4e 0xb7 0x00 0x10 0x00 0x00 0x00 0x00

**Table 6.40: E2E Profile 6 example short with SOME/IP use case**

<span id="page-111-1"></span>**[PRS\_E2E\_00480]** dProfile 7 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Table](#page-111-2)

CRC 64 bits, polynomial in normal form 0x42F0E1EBA9EA3693, pro-

**Table 6.41: E2E Profile 7 mechanisms**

— AUTOSAR CONFIDENTIAL —

Note: This CRC polynomial is also known as "CRC-64 (ECMA)".

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

vided by CRC library.

The E2E mechanisms can detect the following faults or effects of faults:

**Field** *CRC Length Counter Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

**Field** *CRC Length Counter Data*

**Field** *Data (upper header)*

[6.41\)](#page-111-2).c*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1) [RS\\_E2E\\_08533\)](#page-17-2)*

Data ID 32 bits, unique system-wide.

Length 32 bits, to support dynamic-size data.

<span id="page-111-0"></span>**6.8 Specification of E2E Profile 7**

<span id="page-111-2"></span>**Control field Description**

Counter 32 bits.

CRC (to detect corruption at any of receivers)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter (loss on specific receivers)

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

The header of the E2E Profile 7 has one fixed layout, as follows:

E2E header fields (e.g. E2E Counter) are encoded as:

1. Big Endian (most significant byte fist) - imposed by profile

**Table 6.42: Detectable communication faults using Profile 7**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 7, the user data layout (of the data to be protected) is not constrained by E2E Profile 7 - there is only a requirement that the length of data to be protected is

**Figure 6.85: Profile 7 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

— AUTOSAR CONFIDENTIAL —

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID, CRC Masquerading Data ID, CRC

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[2\]](#page-10-6).

<span id="page-112-0"></span>**6.8.1 Data Layout**

multiple of 1 byte.

113 of 185

<span id="page-112-2"></span>**6.8.1.2 Header layout**

<span id="page-112-1"></span>**6.8.1.1 User data layout**

subset of the receivers

2. LSB Fist (least significant bit within byte first) - imposed by TCPIP bus

21 22 23 7 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

the offset of the entire E2E header.

but it is used as a normal counter value.

tion, b. the data is repeated

<span id="page-113-0"></span>**6.8.2 Counter**

*[E2E\\_08539\)](#page-18-0)*

1. Repetition:

data lost).

<span id="page-113-1"></span>**6.8.3 Data ID**

<span id="page-113-3"></span>element.

114 of 185

sequence counter check.

following document sections.

For example, the 32 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 24 25 26 27 28 29 30 31 16 17 18 19 20

The header can be placed at a specific location in the protected data, by configuring

In E2E Profile 7, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-113-2"></span>**[PRS\_E2E\_00481]** dIn E2E Profile 7, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF'FF'FF'FF), then it shall restart with 0 for the next send request.c*[\(RS\\_-](#page-18-0)*

Note that the counter value 0xFF'FF'FF'FF is not reseved as a special invalid value,

In E2E Profile 7, on the receiver side, by evaluating the counter of received data against

a. no new data has arrived since last invocation of E2E Supervision check func-

2. OK: a. counter is incremented by one (i.e. no data lost), b. counter is incremented

3. Wrong sequence: a. counter is incremented more than allowed (i.e. too many

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

more than by one, but still within allowed limits (i.e. some data lost),

the counter of previously received data, the following is detected:

**[PRS\_E2E\_00482]** dIn the E2E Profile 7, the Data ID shall be explicitly transmitted, i.e.

There are currently no limitations on the values of Data ID - any values within the

<span id="page-114-5"></span>**[PRS\_E2E\_00483]** dIn the E2E profile 7, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending different

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

E2E Profile 7 uses a 64-bit CRC, to ensure a high detection rate and high Hamming

**[PRS\_E2E\_00484]** dE2E Profile 7 shall use the Crc\_CalculateCRC64 4 () function of the SWS CRC Supervision for calculating the CRC.c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_E2E\\_-](#page-18-0)*

**[PRS\_E2E\_00485]** dIn E2E Profile 7, the CRC shall be calculated over the entire E2E

The previously mentioned mechanisms (CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

header (excluding the CRC bytes) and over the user data.c*[\(RS\\_E2E\\_08536\)](#page-17-3)*

receiver can detect loss of communication and timeouts.

includes user data + E2E Header (CRC + Counter + Length + DataID).

it shall be the part of the transmitted E2E headerc*[\(RS\\_E2E\\_08539\)](#page-18-0)*

addres space of 32 bits are allowed.

checked by E2E Supervision using Data ID.

data).c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

ID.

<span id="page-114-0"></span>**6.8.4 Length**

<span id="page-114-1"></span>**6.8.5 CRC**

<span id="page-114-3"></span>Distance.

<span id="page-114-4"></span>*[08539\)](#page-18-0)*

115 of 185

<span id="page-114-2"></span>**6.8.6 Timeout detection**

<span id="page-115-0"></span>**6.8.7 E2E Profile 7 variants**

2. The max Delta Counter is 1

2. The max Delta Counter is 2

<span id="page-115-3"></span>c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-115-1"></span>**6.8.8 E2E\_P07Protect**

<span id="page-115-4"></span>diagrams in this section.

116 of 185

<span id="page-115-2"></span>**[PRS\_E2E\_00586]** dThe E2E Profile variant 7A is defined as follows:

**[PRS\_E2E\_00587]** dThe E2E Profile variant 7B is defined as follows:

The function E2E\_P07Protect() performs the steps as specified by the following eight

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

1. The CRC is the 64th bit in the signal group

1. The CRC is the 64th bit in the signal group

**[PRS\_E2E\_00486]** dThe function E2E\_P07Protect() shall have the overall behavior as shown in [Figure](#page-116-1) [6.86.](#page-116-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Verify inputs of the protect function

> > [input ok]

Compute offset

Write DataID

Compute CRC

Write CRC

Increment Counter

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-116-1"></span>return E2E\_E\_OK

**Figure 6.86: E2E Profile 7 Protect**

— AUTOSAR CONFIDENTIAL —

return

117 of 185

<span id="page-116-0"></span>E2E\_E\_INPUTERR\_NULL

[null input]

Write Counter

Write Length

Length)

E2E\_P07Protect(Config, State, Data,

[wrong input]

wrong input

[FALSE]

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

**[PRS\_E2E\_00487]** dThe step "Verify inputs of the protect function" in E2E\_P07Protect() shall behave as shown in [Figure](#page-117-1) [6.87.](#page-117-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

[TRUE]

[TRUE]

input ok

**Figure 6.87: E2E Profile 7 Protect step "Verify inputs of the protect function"**

<span id="page-117-3"></span>**[PRS\_E2E\_00488]** dThe step "Compute offset" in E2E\_P07Protect(), E2E\_P07Forward() and E2E\_P07Check() shall behave as shown in [Figure](#page-117-2) [6.88.](#page-117-2)c*()*

<span id="page-117-2"></span><span id="page-117-0"></span>**Figure 6.88: E2E Profile 7 Protect and Forward step "Compute offset"**

— AUTOSAR CONFIDENTIAL —

Offset = Config->Offset / 8

-

 - 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

E2E\_P07Protect()

[FALSE]

<span id="page-117-1"></span>null input

118 of 185

(Config != NULL) && (State != NULL) && (Data != NULL)

E2E\_P07Protect()

E2E\_P07Check()

E2E\_P07Forward()

**[PRS\_E2E\_00489]** dThe step "Write Length" in E2E\_P07Protect() and E2E\_P07Forward() shall behave as shown in [Figure](#page-118-3) [6.89.](#page-118-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

**Figure 6.89: E2E Profile 7 Protect and Forward step "Write Length"**

<span id="page-118-0"></span>**[PRS\_E2E\_00490]** dThe step "Write Counter" in E2E\_P07Protect() shall behave as shown in [Figure](#page-118-4) [6.90.](#page-118-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-118-4"></span>**Figure 6.90: E2E Profile 7 Protect step "Write Counter"**

<span id="page-118-1"></span>**[PRS\_E2E\_00491]** dThe step "Write DataID"in E2E\_P07Protect() shall behave as shown in [Figure](#page-118-5) [6.91.](#page-118-5)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-118-5"></span>**Figure 6.91: E2E Profile 7 Protect step "Write Data ID"**

<span id="page-118-2"></span>**[PRS\_E2E\_00492]** dThe step "Compute CRC" in E2E\_P07Protect(), E2E\_P07Forward() and in E2E\_P07Check()

— AUTOSAR CONFIDENTIAL —

<span id="page-118-3"></span>Copy 4-byte Length on bytes Data[Offset+8...Offset+11] in Big Endian order

Copy 4-byte State->Counter on bytes Data[Offset+12...Offset+15] in Big Endian order

Copy 4-byte Config->DataID to bytes Data[Offset+16...Offset+19] in Big Endian order

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P07Protect()

E2E\_P07Forward()

E2E\_P07Protect()

E2E\_P07Protect()

ComputedCRC = Crc\_CalculateCRC64(Crc\_DataPtr: &Data[offset+8], Crc\_Length: Length-Offset-8, Crc\_StartValue64: ComputedCRC, Crc\_IsFirstCall: FALSE)

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

! " # " \$!

 -

 

  -

 %  %

 -

Copy 8-byte local variable CRC on bytes Data[Offset...Offset+7] using big Endian order

 

 

ComputedCRC = Crc\_CalculateCRC64(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue64: 0xFF'FF'FF'FF'FF'FF'FF'FF, Crc\_IsFirstCall: TRUE)

shall behave as shown in [Figure](#page-119-2) [6.92.](#page-119-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

uint64 ComputedCRC

[FALSE] [TRUE]

  -

  -

 

 

Offset > 0

 

-

E2E\_P07Protect()

E2E\_P07Check()

E2E\_P07Forward()

 --

ComputedCRC = Crc\_CalculateCRC64(Crc\_DataPtr: &Data[offset+8], Crc\_Length: Length-Offset-8, Crc\_StartValue64:0xFF'FF'FF'FF'FF'FF'FF'FF, Crc\_IsFirstCall: TRUE)

E2E\_P07Protect()

E2E\_P07Forward()

120 of 185

 -

 -

-

 - 

-

return ComputedCRC

<span id="page-119-2"></span>**Figure 6.92: E2E Profile 7 Protect, Forward and Check step "ComputeCRC"**

<span id="page-119-0"></span>**[PRS\_E2E\_00493]** dThe step "Write CRC"in E2E\_P07Protect() and E2E\_P07Forward() shall behave as shown in [Figure](#page-119-3) [6.93.](#page-119-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-119-3"></span><span id="page-119-1"></span>**Figure 6.93: E2E Profile 7 Protect and Forward step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

 -

-

 

 

-

 

**[PRS\_E2E\_00494]** dThe step "Increment Counter" in E2E\_P07Protect() and E2E\_P07Forward() shall behave as shown in [Figure](#page-120-2) [6.94.](#page-120-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

State->Counter++

<span id="page-120-2"></span>**Figure 6.94: E2E Profile 7 Protect and Forward step "Increment Counter"**

The E2E\_P07Forward() function of E2E Profile 7 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P07Protect(). The function E2E\_P07Forward() performs the steps as specified by the following four dia-

**[PRS\_E2E\_00626] Draft** dThe function E2E\_P07Forward() shall have the overall be-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P07Protect()

<span id="page-120-0"></span>**6.8.9 E2E\_P07Forward**

<span id="page-120-1"></span>grams in this section.

121 of 185

havior as shown in [Figure](#page-121-1) [6.95.](#page-121-1)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

E2E\_P07Forward(Config, State, Data, Length,

Verify inputs of the protect function

Compute offset

Write Length

Write DataID

Compute CRC

Write CRC

Increment Counter

<span id="page-121-1"></span>return E2E\_E\_OK

**Figure 6.95: E2E Profile 7 Forward**

<span id="page-121-0"></span>**[PRS\_E2E\_00627] Draft** dThe step "Verify inputs of the forward function" in

— AUTOSAR CONFIDENTIAL —

E2E\_P07Forward() shall behave as shown in [Figure](#page-122-2) [6.96.](#page-122-2)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

return

122 of 185

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.8.8](#page-115-1)

• "Compute Offset" see [\[PRS\\_E2E\\_00488\]](#page-117-3)

• "Write Length" see [\[PRS\\_E2E\\_00489\]](#page-117-0)

• "Write CRC" see [\[PRS\\_E2E\\_00493\]](#page-119-0)

• "Compute CRC" see [\[PRS\\_E2E\\_00492\]](#page-118-2)

• "Increment Counter" see [\[PRS\\_E2E\\_00494\]](#page-119-1)

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Write Counter

ForwardStatus)

> wrong input

else

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL )

(Length >= Config- >MinDataLength/8) && (Length <= Config- >MaxDataLength/8) && (ForwardStatus != E2E\_P\_NONEWDATA)

[TRUE]

[TRUE] [FALSE]

input ok

Copy 4-byte State->Counter on bytes Data[Offset+12...Offset+15] in Big Endian order

<span id="page-122-3"></span><span id="page-122-1"></span>**Figure 6.97: E2E Profile 7 Forward step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

State->Counter = State- >Counter + Config->MaxDeltaCounter

[FALSE] [FALSE] [TRUE]

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

**Figure 6.96: E2E Profile 7 Forward step "Verify inputs of the forward function"**

<span id="page-122-0"></span>**[PRS\_E2E\_00628] Draft** dThe step "Write Counter" in E2E\_P07Forward() shall be-

E2E\_P07Forward()

<span id="page-122-2"></span>null input

have as shown in [Figure](#page-122-3) [6.97.](#page-122-3)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

E2E\_P07Forward()

-

123 of 185

 

 

-

if ForwardStatus == E2E\_P\_REPEATED

 

State->Counter - -

[TRUE]

[FALSE]

Copy 4-byte Config->DataID to bytes Data[Offset+16...Offset+19] in Big Endian order

**[PRS\_E2E\_00629] Draft** dThe step "Write DataID" in E2E\_P07Forward() shall behave as shown in [Figure](#page-123-2) [6.98.](#page-123-2)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

<span id="page-123-2"></span>**Figure 6.98: E2E Profile 7 Forward step "Write DataID"**

<span id="page-123-1"></span>The function E2E\_P07Check performs the actions as as specified by the following seven diagrams in this section and according to diagram PRS\_E2EProtocol\_00492.

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

if ForwardStatus == E2E\_P\_ERROR

E2E\_P07Forward()

<span id="page-123-0"></span>**6.8.10 E2E\_P07Check**

124 of 185

Copy 4-byte Config->DataID+1 to bytes Data[Offset+16...Offset +19] in Big Endian order

return E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00495]** dThe function E2E\_P07Check() shall have the overall behavior as shown in [Figure](#page-124-1) [6.99.](#page-124-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

NewDataAvailable == TRUE

Read DataID

Read CRC

Compute CRC

Do checks

<span id="page-124-0"></span>return E2E\_E\_INPUTERR\_NULL

125 of 185

<span id="page-124-1"></span>return E2E\_E\_OK

**Figure 6.99: E2E Profile 7 Check**

— AUTOSAR CONFIDENTIAL —

Read Length

Compute offset

[TRUE]

[FALSE]

Verify inputs of the check function

[wrong input] [null input] [input ok]

Read Counter

E2E\_P07Check(Config, State, Data, Length)

> wrong input

**[PRS\_E2E\_00496]** dThe step "Verify inputs of the check function" in E2E\_P07Check() shall behave as shown in [Figure](#page-125-2) [6.100.](#page-125-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> NewDataAvailable = FALSE

> > [TRUE]

[TRUE]

[TRUE]

Length == 0)

[FALSE]

NULL)

Data != NULL

>MaxDataLength/8)

[FALSE]

(Data != NULL && Length != 0) || (Data == NULL &&

(Length >= Config->MinDataLength/8) && (Length <= Config-

 -

 

- -

-

(Config != NULL) && (State !=

   

E2E\_P07Check()

[FALSE]

<span id="page-125-2"></span>null input

<span id="page-125-1"></span>126 of 185

 

- -

-- 

[FALSE]

 

 

  -

> !

 "# 

 \$%

E2E\_P07Check()

 

- -

 -

 

 -

 

 

 

 

input ok

**Figure 6.100: E2E Profile 7 Check step "Verify inputs of the check function"**

<span id="page-125-0"></span>**[PRS\_E2E\_00497]** dThe step "Read Length" in E2E\_P07Check() shall behave as shown in [Figure](#page-125-3) [6.101.](#page-125-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

**Figure 6.101: E2E Profile 7 Check step "Read Length"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-125-3"></span>Copy bytes Data[Offset+8...Offset+11] in Big Endian order to uint32 local variable ReceivedLength

NewDataAvailable = TRUE

[TRUE]

**[PRS\_E2E\_00498]** dThe step "Read Counter" in E2E\_P07Check() shall behave as shown in [Figure](#page-126-3) [6.102.](#page-126-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-126-3"></span>**Figure 6.102: E2E Profile 7 Check step "Read Counter"**

<span id="page-126-0"></span>**[PRS\_E2E\_00499]** dThe step "Read DataID" in E2E\_P07Check() shall behave as shown in [Figure](#page-126-4) [6.103.](#page-126-4)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-126-4"></span>**Figure 6.103: E2E Profile 7 Check step "Read DataID"**

<span id="page-126-1"></span>**[PRS\_E2E\_00500]** dThe step "Read CRC" in E2E\_P07Check() shall behave as shown in [Figure](#page-126-5) [6.104.](#page-126-5)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-126-5"></span><span id="page-126-2"></span>**Figure 6.104: E2E Profile 7 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

E2E\_P07Check()

E2E\_P07Check()

E2E\_P07Check()

127 of 185

Copy bytes Data[Offset+12...Offset+15] in Big Endian order on uint32 local variable ReceivedCounter

> Copy bytes Data[Offset+16...Offset+19] in Big Endian order on uint32 local variable ReceivedDataID

Copy bytes Data[Offset...Offset+7] using big Endian order on 8 byte local variable ReceivedCRC

**[PRS\_E2E\_00501]** dThe step "Do Checks" in E2E\_P07Check() shall behave as shown in [Figure](#page-127-0) [6.105.](#page-127-0)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

**Figure 6.105: E2E Profile 7 Check step "Do Checks"**

<span id="page-127-0"></span>— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

were successful (including counter check,

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

which was incremented by 1).

to E2E\_P07STATUS\_REPEATED.

<span id="page-128-0"></span>**6.8.10.1 Profile 7 Check Status Enumeration**

<span id="page-128-3"></span>**Name State**

<span id="page-128-1"></span>**6.8.11 E2E Profile 7 Protocol Examples**

to be different:

129 of 185

<span id="page-128-2"></span>**[PRS\_E2E\_00593]** dThe step "Do Checks" in E2E\_P07Check shall set State->Status

**Type**

E2E\_P07STATUS\_OK OK The checks of the Data in this cycle

E2E\_P07STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P07STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P07STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P07STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P07STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.43: E2E Profile 7 Check Status Enumeration**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.44: E2E Profile 7 protocol example configuration**

— AUTOSAR CONFIDENTIAL —

**E2E\_P07ConfigType field Value**

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 160 MaxDataLength 32768 MaxDeltaCounter 1

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

to one of the following enumeration values (see [Table](#page-128-3) [6.43\)](#page-128-3).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

**E2E\_P07ProtectStateType field Value** Counter 0

actual data bytes), offset = 0, counter = 0:

**Field** *CRC*

**Table 6.45: E2E Profile 7 example state initialization**

Result data of E2E\_P07Protect() with short data length (length 24 bytes, means 4

**Byte 0 1 2 3 4 5 6 7 Data** 0x1f 0xb2 0xe7 0x37 0xfc 0xed 0xbc 0xd9

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x18 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.46: E2E Profile 7 example short**

Result data of E2E\_P07Protect() with short data length (length 32, means 4 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x17 0xf7 0xc8 0x17 0x32 0x38 0x65 0xa8

**Byte 16 17 18 19 20 21 22 23 Data** 0x00 0x00 0x00 0x20 0x00 0x00 0x00 0x00

**Byte 24 25 26 27 28 29 30 31 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.47: E2E Profile 7 example short with SOME/IP use case**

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

<span id="page-129-0"></span>**6.9 Specification of E2E Profile 11**

<span id="page-129-1"></span>obsolete are omitted.

**[PRS\_E2E\_00503]** dProfile 11 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Table](#page-130-2) [6.48\)](#page-130-2).c

CRC 8 bits, CRC-8-SAE J1850, provided by CRC library. (explicitly

Data ID 16 bits or 12 bit, unique system-wide. (either implicitly sent (16

**Table 6.48: E2E Profile 11 mechanisms**

bits) or partly explicitly sent (12 bits; 4 bits explicitly and 8 bits

CRC (to detect corruption at any of receivers)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter (loss on specific receivers)

<span id="page-130-2"></span>*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1) [RS\\_E2E\\_08533\)](#page-17-2)*

Counter 4 bits. (explicitly sent)

sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

subset of receivers and the receivers

multiple receivers

SWS\_CRCLibrary[\[2\]](#page-10-6).

<span id="page-130-0"></span>**6.9.1 Data Layout**

131 of 185

<span id="page-130-1"></span>**6.9.1.1 User data layout**

protected is multiple of 1 byte.

Masquerading Data ID, CRC

implicitly sent))

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

**Table 6.49: Detectable communication faults using Profile 11**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 11, the user data layout (of the data to be protected) is not constrained by E2E Profile 11 - there is only a requirement, that the length of data to be

— AUTOSAR CONFIDENTIAL —

**Control field Description**

<span id="page-131-0"></span>**6.9.1.2 Header layout**

1. CRCOffset = 0

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

offset 12)

132 of 185

<span id="page-131-1"></span>there.

3. DataIDNibbleOffset = 12

Namely, profile 1 variant 1A and variant 1C.

2. CounterOffset = 8 by FlexrayCAN bus.

4. SignalIPdu.unusedBitPattern = 0xFF.

Below is an example compliant to 11A:

Profile 11 is backward compatible to the bus-layout of profile 1. This means that while all the header fields are configurable, the profile variants of profile 1 are also applicable.

**Figure 6.106: E2E Profile 11 header**

The figure above shows Profile 11 variant 11C where the configuration is given as: The

For Profile 11 Variant 11A, DataIDNibble is not used. Instead, user data can be placed

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

**Figure 6.107: E2E Profile 11 Variant A**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-131-2"></span>**[PRS\_E2E\_00541]** dThe E2E Profile variant 11C is defined as follows:

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

**[PRS\_E2E\_00540]** dThe E2E Profile variant 11A is defined as follows:

3. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

4. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_NIBBLE

fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

E2E Profile variants 11A and 11C relate to the recommended Configuration of E2E Profile 11 configuration settings 11A and 11C in system template (system template is

The transmission order shown above represents the order in which bits are transmitted. For comparability to the figures of profile 1, also the bit order is given. The E2E header

1. Little Endian (least significant byte fist) applicable for both implicit and explicit

2. MSB Fist (most significant bit within byte first) - imposed by Flexray/CAN bus.

In E2E Profile 11, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-132-1"></span>**[PRS\_E2E\_00504]** dIn E2E Profile 11, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x0E), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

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

c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

more specific).

<span id="page-132-0"></span>**6.9.2 Counter**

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

<span id="page-133-5"></span>**[PRS\_E2E\_0507]** dIn the E2E profile 11, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending different

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

E2E Profile 11 uses a 8-bit CRC, to ensure a sufficient detection rate and sufficient

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00583]** dThe following two Data ID modes shall be supported:

calculation: first the low byte and then the high byte.

calculation when computing the CRC over Data.

following document sections.

2. E2E\_P11\_DATAID\_NIBBLE:

limited to 12 bits,

value.

ID.

<span id="page-133-1"></span>**6.9.4 Length**

<span id="page-133-2"></span>**6.9.5 CRC**

134 of 185

<span id="page-133-3"></span>Hamming Distance.

c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

data).c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

checked by E2E Supervision using Data ID.

In Profile 11 there is no explicit transmission of the length.

<span id="page-133-0"></span>**6.9.3 Data ID**

<span id="page-133-4"></span>element.

**[PRS\_E2E\_00508]** dE2E Profile 11 shall use the Crc\_CalculateCRC8 function of the SWS CRC Supervision for calculating the CRC (CRC-8-SAE J1850).c*[\(RS\\_E2E\\_-](#page-15-1)*

**[PRS\_E2E\_00505]** dIn the E2E Profile 11 with DataIDMode set to E2E\_P11\_DATAID\_BOTH, the Data ID shall be implicitly transmitted, by adding first the Data ID low byte, then the Data ID high byte before the user data in the CRC

**[PRS\_E2E\_00506]** dIn E2E Profile 11 with DataIDMode set to E2E\_P11\_DATAID\_NIBBLE, the lower nibble of the high byte of the DataID shall be placed in the transmitted data at bit position DataIDNibbleOffset, and the CRC calculation shall be done by first calculating over the low byte of the Data ID, then a

The previously mentioned mechanisms (for Profile 11: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == E2E\_P11STATUS\_NONEWDATA means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P11STATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions represent an unavailability of valid data that

The function E2E\_P11Protect() performs the steps as specified by the following six

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note: the byte containing the CRC is always omitted from the CRC calculation.

<span id="page-134-2"></span>*[08528,](#page-15-1) [RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-134-3"></span>calculationc*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-134-0"></span>**6.9.6 Timeout detection**

0-byte, and then the user data.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

receiver can detect loss of communication and timeouts.

was updated since the previous cycle.

<span id="page-134-1"></span>**6.9.7 E2E\_P11Protect**

<span id="page-134-4"></span>diagrams in this section.

**[PRS\_E2E\_00509]** dThe function E2E\_P11Protect() shall have the overall behavior as shown in [Figure](#page-135-2) [6.108.](#page-135-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Verify inputs of the protect function

> > Write Counter

Compute CRC

Write DataIDNibble

[input ok]

Increment Counter

return

E2E\_E\_INPUTERR\_WRONG

input ok wrong input

[FALSE]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Write CRC

<span id="page-135-2"></span>return E2E\_E\_OK

**Figure 6.108: E2E Profile 11 Protect**

<span id="page-135-0"></span>**[PRS\_E2E\_00510]** dThe step "Verify inputs of the protect function" in E2E\_P11Protect() shall behave as shown in [Figure](#page-135-3) [6.109.](#page-135-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Length == Config->DataLength/8

<span id="page-135-1"></span>**Figure 6.109: E2E Profile 11 Protect step "Verify inputs of the protect function"**

— AUTOSAR CONFIDENTIAL —

[TRUE]

[TRUE]

(Config != NULL) && (State != NULL) && (Data != NULL)

return

E2E\_P11Protect()

<span id="page-135-3"></span>no input

136 of 185

[FALSE]

E2E\_E\_INPUTERR\_NULL

[null input] Length)

E2E\_P11Protect(Config, State, Data,

[wrong input]

> -

 -

! "#)%

 (

 -

 -

" #\$(&

**[PRS\_E2E\_00511]** dThe step "Write DataIDNibble" in E2E\_P11Protect() shall behave as shown in [Figure](#page-136-2) [6.110.](#page-136-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-136-2"></span>**Figure 6.110: E2E Profile 11 Protect step "Write DataIDNibble"**

<span id="page-136-0"></span>**[PRS\_E2E\_00512]** dThe step "Write Counter" in E2E\_P11Protect() shall behave as shown in [Figure](#page-136-3) [6.111.](#page-136-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-136-3"></span><span id="page-136-1"></span>**Figure 6.111: E2E Profile 11 Protect step "Write Counter"**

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

[TRUE]

[FALSE]

Copy lower 4 bits of State->Counter to data array at position Config- >CounterOffset, using little-endian byte-order.

E2E\_P11Protect()

E2E\_P11Protect()

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[1], Crc\_Length: Length-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

uint8 ComputedCRC= Crc\_CalculateCRC8(Config->DataID, Crc\_Length: 1, Crc\_StartValue8: 0xff, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(0, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

**[PRS\_E2E\_00513]** dThe step "Compute CRC" in E2E\_P11Protect() and in E2E\_P11Check shall behave as shown in [Figure](#page-137-2) [6.112.](#page-137-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Offset = Config->CRCOffset / 8

Offset > 0

<span id="page-137-2"></span>**Figure 6.112: E2E Profile 11 Protect and Check step "Compute CRC"**

<span id="page-137-0"></span>**[PRS\_E2E\_00514]** dThe step "Write CRC" in E2E\_P11Protect() and E2E\_P11Forward() shall behave as shown in [Figure](#page-137-3) [6.113.](#page-137-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

**Figure 6.113: E2E Profile 11 Protect and Forward step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

<span id="page-137-3"></span>Copy 1-byte local variable ComputedCRC on bytes Data[Config->CRCOffset/8]

[TRUE]

[FALSE]

switch Config- >DataIDMode

[case E2E\_P11\_DATAID\_NIBBLE]

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[0], Crc\_Length: Offset, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(Config->DataID, Crc\_Length: 1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: FALSE)

[case E2E\_P11\_DATAID\_BOTH]

E2E\_P11Protect()

E2E\_P11Check()

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[Offset+1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P11Protect()

E2E\_P11Forward()

<span id="page-137-1"></span>138 of 185

[TRUE]

Length > Offset + 1

[FALSE]

 

 -

 

**[PRS\_E2E\_00515]** dThe step "Increment Counter" in E2E\_P11Protect() and E2E\_P11Forward() shall behave as shown in [Figure](#page-138-2) [6.114.](#page-138-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

State->Counter %= 15

<span id="page-138-2"></span>**Figure 6.114: E2E Profile 11 Protect and Forward step "Increment Counter"**

The E2E\_P11Forward() function of E2E Profile 11 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P11Protect(). The function E2E\_P11Forward() performs the steps as specified

**[PRS\_E2E\_00630] Draft** dThe function E2E\_P11Forward() shall have the overall be-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P11Protect()

E2E\_P11Forward()

<span id="page-138-0"></span>**6.9.8 E2E\_P11Forward**

139 of 185

<span id="page-138-1"></span>by the following five diagrams in this section.

havior as shown in [Figure](#page-139-2) [6.115.](#page-139-2)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

State->Counter++ -

E2E\_P11Forward(Config, State, Data, Length,

Verify inputs of the protect function

Write Counter

Write DataIDNibble

[input ok]

Compute CRC

Write CRC

Increment Counter

<span id="page-139-2"></span>return E2E\_E\_OK

**Figure 6.115: E2E Profile 11 Forward**

<span id="page-139-1"></span>**[PRS\_E2E\_00631] Draft** dThe step "Verify inputs of the forward function" in

input ok

**Figure 6.116: E2E Profile 11 Forward step "Verify inputs of the forward function"**

— AUTOSAR CONFIDENTIAL —

&& (ForwardStatus != E2E\_P\_NONEWDATA)

[TRUE]

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

Length == Config->DataLength/8

[TRUE] [FALSE]

E2E\_P11Forward() shall behave as shown in [Figure](#page-139-3) [6.116.](#page-139-3)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

return

• "Write CRC" see [\[PRS\\_E2E\\_00514\]](#page-137-0)

<span id="page-139-3"></span>no input

<span id="page-139-0"></span>140 of 185

[FALSE]

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.9.7](#page-134-1)

E2E\_P11Forward()

• "Increment Counter" see [\[PRS\\_E2E\\_00515\]](#page-137-1)

return

E2E\_E\_INPUTERR\_WRONG

wrong input

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[wrong input]

CheckStatus)

Copy lower 4 bits of second byte of State->DataID to data array at position Config->DataIDNibblerOffset, using littleendian byte-order.

-

 

!

 

 

 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

  

- 

 - 

" #\$%& ''

 

 -

 -

" #\$

 -

 -

 

**[PRS\_E2E\_00632] Draft** dThe step "Write DataIDNibble" in E2E\_P11Forward() shall behave as shown in [Figure](#page-140-2) [6.117.](#page-140-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

-

 

Copy lower 4 bits of State->Counter to data array at position Config- >CounterOffset, using little-endian byte-order.

<span id="page-140-3"></span>**Figure 6.118: E2E Profile 11 Forward step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

State->Counter = State- >Counter + Config->MaxDeltaCounter

[FALSE] [FALSE]

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

[FALSE]

(

Copy lower 4 bits of second byte of (State->DataID+1) to data array at position Config->DataIDNibblerOffset, using little-endian byte-order.

have as shown in [Figure](#page-140-3) [6.118.](#page-140-3)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

E2E\_P11Forward()

[TRUE] [TRUE]

if ForwardStatus == E2E\_P\_REPEATED

) - \*+ -

\$ . #/

<span id="page-140-1"></span>141 of 185

.  / 0 #\$1+

State->Counter - -

,-

[TRUE]

[TRUE]

[FALSE]

if ForwardStatus == E2E\_P\_ERROR

E2E\_P11Forward()

 

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

 

  

- 

 - 

<span id="page-140-2"></span>**Figure 6.117: E2E Profile 11 Forward step "Write DataIDNibble"**

<span id="page-140-0"></span>**[PRS\_E2E\_00633] Draft** dThe step "Write Counter" in E2E\_P11Forward() shall be-

else

! "#)%

  ! "#"\$""% &% ''

 

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[1], Crc\_Length: Length-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

uint8 ComputedCRC= Crc\_CalculateCRC8(DataID, Crc\_Length: 1, Crc\_StartValue8: 0xff, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(0, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

Offset > 0

[FALSE] [TRUE]

CoumptedCRC ^= 0xFF

<span id="page-141-2"></span>**Figure 6.119: E2E Profile 11 Forward step "Compute CRC"**

The function E2E\_P11Check performs the actions as specified by the following six

— AUTOSAR CONFIDENTIAL —

switch Config- >DataIDMode

[case E2E\_P11\_DATAID\_NIBBLE]

DataID = Config- >DataID

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[0], Crc\_Length: Offset, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(DataID, Crc\_Length: 1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

> DataID = Config- >DataID+1

[case E2E\_P11\_DATAID\_BOTH]

E2E\_P11Forward()

<span id="page-141-0"></span>**6.9.9 E2E\_P11Check**

<span id="page-141-1"></span>diagrams in this section.

142 of 185

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[Offset +1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

**[PRS\_E2E\_00634] Draft** dThe step "Compute CRC" in E2E\_P11Forward() shall behave as shown in [Figure](#page-141-2) [6.119.](#page-141-2)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

Offset = Config->CRCOffset / 8

**[PRS\_E2E\_00516]** dThe function E2E\_P11Check() shall have the overall behavior as shown in [Figure](#page-142-1) [6.120.](#page-142-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Verify inputs of the check function

> > ok]

Read Counter

Read DataIDNibble

Read CRC

Compute CRC

Do checks

<span id="page-142-1"></span>return E2E\_E\_OK

**Figure 6.120: E2E Profile 11 Check**

— AUTOSAR CONFIDENTIAL —

return

143 of 185

<span id="page-142-0"></span>E2E\_E\_INPUTERR\_NULL

[FALSE]

[null input] Length)

NewDataAvailable == TRUE

E2E\_P11Check(Config, State, Data,

input] [input

[wrong

return

E2E\_E\_INPUTERR\_WRONG

wrong input

 -

 " #\$%&& " #\$'

 

 -

[FALSE]

[FALSE]

**[PRS\_E2E\_00517]** dThe step "Verify inputs of the check function" in E2E\_P11Check() shall behave as shown in [Figure](#page-143-2) [6.121.](#page-143-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> NewDataAvailable = FALSE

> > [TRUE]

[TRUE]

[TRUE]

input ok

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

**Figure 6.121: E2E Profile 11 Check step "Verify inputs of the check function"**

<span id="page-143-1"></span>**[PRS\_E2E\_00582]** dThe step "Read DataIDNibble" in E2E\_P11Check() shall behave as shown in [Figure](#page-143-3) [6.122.](#page-143-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-143-3"></span>**Figure 6.122: E2E Profile 11 Check step "Read DataIDNibble"**

— AUTOSAR CONFIDENTIAL —

NewDataAvailable = TRUE

[TRUE]

(Config != NULL) && (State != NULL)

Length == Config->DataLength/8

-

-

 

 

 

  

- 

 - 

!

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

!-

Data != NULL

  -

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

E2E\_P11Check()

- - - 

[FALSE]

<span id="page-143-2"></span>null input

E2E\_P11Check()

[FALSE]

<span id="page-143-0"></span>144 of 185

 

[FALSE]

Copy DataIDNibble from bit-position Config->NibbleOffset in Data in Little Endian order to uint8 local variable ReceivedNibble

[TRUE]

 

> -

" #\$%&& " #\$'

 -

**[PRS\_E2E\_00518]** dThe step "Read Counter" in E2E\_P11Check() shall behave as shown in [Figure](#page-144-2) [6.123.](#page-144-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-144-2"></span>**Figure 6.123: E2E Profile 11 Check step "Read Counter"**

<span id="page-144-0"></span>**[PRS\_E2E\_00519]** dThe step "Read CRC" in E2E\_P11Check() shall behave as shown in [Figure](#page-144-3) [6.124.](#page-144-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-144-1"></span>**Figure 6.124: E2E Profile 11 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-144-3"></span>Copy byte Data[Config->CRCOffset/8] to local variable ReceivedCRC

-

-

 

 

 

  

- 

 - 

 ! 

!-

Copy nibble from bit-position Config->CounterOffset in Data in Little Endian order to uint8 local variable ReceivedCounter

E2E\_P11Check()

E2E\_P11Check()

**[PRS\_E2E\_00521]** dThe step "Do Checks' in E2E\_P11Check() shall behave as shown in [Figure](#page-145-0) [6.125.](#page-145-0)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-145-0"></span>**Figure 6.125: E2E Profile 11 Check step "Do Checks"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

were successful (including counter check,

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

which was incremented by 1).

to E2E\_P11STATUS\_REPEATED.

<span id="page-146-0"></span>**6.9.9.1 Profile 11 Check Status Enumeration**

<span id="page-146-3"></span>**Name State**

<span id="page-146-1"></span>**6.9.10 E2E Profile 11 Protocol Examples**

to be different:

147 of 185

<span id="page-146-2"></span>**[PRS\_E2E\_00594]** dThe step "Do Checks" in E2E\_P11Check shall set State->Status

**Type**

E2E\_P11STATUS\_OK OK The checks of the Data in this cycle

E2E\_P11STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P11STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P11STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P11STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P11STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.50: E2E Profile 11 Check Status Enumeration**

The default configuration assumed for the following examples, if not otherwise stated

DataIDMode E2E\_P11DATAID\_BOTH

— AUTOSAR CONFIDENTIAL —

**E2E\_P11ConfigType field Value** CounterOffset 8 CRCOffset 0 DataID 0x123 DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounter 1 MaxNoNewOrRepeatedData 15

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

to one of the following enumeration values (see [Table](#page-146-3) [6.50\)](#page-146-3).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

SyncCounterInit 0

**E2E\_P11ProtectStateType field Value** Counter 0

<span id="page-147-0"></span>**6.9.10.1 DataIDMode set to E2E\_P11DATAID\_NIBBLE**

**0**

1:

**1**

**0**

1:

148 of 185

**Table 6.51: E2E Profile 11 protocol example configuration**

**Table 6.52: E2E Profile 11 example state initialization**

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.53: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter =

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.54: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.55: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter =

— AUTOSAR CONFIDENTIAL —

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.56: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

This is a typical use-case for using P11 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. "Offset 64" means CRCOffset set to 64, CounterOffset set to 72, DataIDNibbleOffset set to 76. Result data of

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x7d 0x10 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.57: E2E Profile 11 example protect result with short data and SOME/IP**

<span id="page-148-2"></span>**[PRS\_E2E\_00522]** dProfile 22 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Table](#page-148-3) [6.58\)](#page-148-3).c

CRC 8 bits, polynomial in normal form 0x2F (Autosar notation), provided by CRC library. (explicitly sent) Data ID List 16 8 bits values, linked to Counter value. Effectively 16 different

**Table 6.58: E2E Profile 22 mechanisms**

— AUTOSAR CONFIDENTIAL —

unique system-wide.

The E2E mechanisms can detect the following faults or effects of faults:

Counter Repetition, loss, insertion, incorrect sequence, blocking

**E2E Mechanism Detected communication faults**

*Data*

values, one for each counter value. The Data ID List must be

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-148-0"></span>**6.9.10.2 DataIDMode set to E2E\_P11DATAID\_NIBBLE, Offset set to 64**

E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

**Field** *Data (upper header)*

*Nibble |Counter*

<span id="page-148-1"></span>**6.10 Specification of E2E Profile 22**

**Control field Description**

149 of 185

<span id="page-148-3"></span>*[\(RS\\_E2E\\_08529,](#page-17-0) [RS\\_E2E\\_08530,](#page-17-1) [RS\\_E2E\\_08533\)](#page-17-2)*

Counter 4 bits. (explicitly sent)

**Field** *CRC DataID-*

**1**

Transmission on a regular bases and timeout monitoring using E2E-Library [5](#page-149-3)

SWS\_CRCLibrary[\[2\]](#page-10-6).

<span id="page-149-0"></span>**6.10.1 Data Layout**

<span id="page-149-1"></span>**6.10.1.1 User data layout**

<span id="page-149-2"></span>**6.10.1.2 Header layout**

compatibility to profile 2 bus-layout.

in bit and a multiple of 8 (full bytes).

<span id="page-149-3"></span>5

<span id="page-149-4"></span>6

150 of 185

header fields - imposed by profile

Implementation by sender and receiver

for a set of data protected by same CRC

fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

Loss, delay, blocking

Data ID + CRC Masquerade and icorrect addressing, insertion

**Table 6.59: Detectable communication faults using Profile 22**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 22, the user data layout (of the data to be protected) is not constrained by E2E Profile 22. The total length of transmitted data must be a multiple of 8 bit (full bytes). Also, as the header only used 12 bit, there are 4 bit unused and

Profile 22 is backward compatible to the bus-layout of profile 2. In addition, the configuration field offset can be used to offset the header fields, then breaking with backward-

**Figure 6.126: E2E Profile22 header with offset 0.**

The figure above shows Profile 22 with offset configured with 0. Offset is always given

The transmission order shown above represents the order in which bits are transmitted. For comparability to the figures of profile 2, also the bit order is given. The E2E header

1. Little Endian (least significant byte fist) applicable for both implicit and explicit

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

available for user data in the byte where the 4 bit of the counter are placed.

CRC Corruption, asymmetric information [6](#page-149-4)

2. MSB Fist (most significant bit within byte first) - imposed by Flexray/CAN bus.

In E2E Profile 22, the counter is initialized, incremented, reset and checked by E2E profile check and protect functions. The counter is not manipulated or used by the

**[PRS\_E2E\_00523]** dIn E2E Profile 22, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x0F), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

In E2E Profile 22, on the receiver side, by evaluating the counter of received data

a. no new data has arrived since last invocation of E2E Supervision check func-

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data ID List is used to verify the identity of each transmitted safety-related

<span id="page-150-4"></span>**[PRS\_E2E\_00524]** dIn the E2E Profile 22, the Data ID shall be implicitly transmitted, by adding the Data ID after the user data in the CRC calculation.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note that the counter value 0x0F is not reserved as a special invalid value.

against the counter of previously received data, the following is detected:

a. counter is incremented by one (i.e. no data lost),

<span id="page-150-0"></span>**6.10.2 Counter**

1. Repetition:

tion,

2. OK:

<span id="page-150-2"></span>caller of the E2E Supervision. .

b. the data is repeated

some data lost),

sequence counter check.

<span id="page-150-1"></span>**6.10.3 Data ID**

<span id="page-150-3"></span>data element.

151 of 185

following document sections.

**[PRS\_E2E\_00525]** dIn the E2E profiles 2 and 22, the Data ID Lists shall be globally unique within the network of communicating system (made of several ECUs each

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

E2E Profile 22 uses an 8-bit CRC, to ensure a sufficient detection rate and sufficient

**[PRS\_E2E\_00526]** dE2E Profile 22 shall use the Crc\_CalculateCRC8H2F() function of the SWS CRC Supervision for calculating the CRC (Polynomial 0x2F, see also

<span id="page-151-4"></span>**[PRS\_E2E\_00527]** dIn E2E Profile 22, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended at the end with the

The previously mentioned mechanisms (for Profile 22: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->Status = E2E\_P22STATUS\_NONEWDATA means that the transmission medium (e.g RTE) reported that no new data element is available at the transmission medium. The attribute State->Status = E2E\_P22STATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

coresponding Data ID from the Data ID List.c*[\(RS\\_E2E\\_08539,](#page-18-0) [RS\\_E2E\\_08536\)](#page-17-3)*

<span id="page-151-3"></span>Hamming Distance. The CRC polynomial is the same as used in profile 2.

sending different data.)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

checked by E2E Supervision using Data ID.

In Profile 22 there is no explicit transmission of the length.

SWS\_E2E\_00117)c*[\(RS\\_E2E\\_08528,](#page-15-1) [RS\\_E2E\\_08539\)](#page-18-0)*

receiver can detect loss of communication and timeouts.

ID.

<span id="page-151-0"></span>**6.10.4 Length**

<span id="page-151-1"></span>**6.10.5 CRC**

152 of 185

<span id="page-151-2"></span>**6.10.6 Timeout detection**

data element has the same counter as the previous valid data element. Both conditions represent an unavailability of valid data that was updated since the previous

The function E2E\_P22Protect() performs the steps as specified by the following dia-

<span id="page-152-1"></span>**[PRS\_E2E\_00528]** dThe function E2E\_P22Protect() shall have the overall behavior as shown in [Figure](#page-152-3) [6.127.](#page-152-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Write Counter

Write CRC

**Figure 6.127: E2E Profile 22 Protect**

— AUTOSAR CONFIDENTIAL —

Compute CRC

<span id="page-152-3"></span>return E2E\_E\_OK

return

<span id="page-152-2"></span>E2E\_E\_INPUTERR\_NULL

[null input]

Increment Counter

[input ok]

Verify inputs of the protect function

Length)

E2E\_P22Protect(Config, State, Data,

[wrong input]

return

E2E\_E\_INPUTERR\_WRONG

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

cycle.

153 of 185

<span id="page-152-0"></span>**6.10.7 E2E\_P22Protect**

grams in this section.

> wrong input

> > -

**[PRS\_E2E\_00529]** dThe step "Verify inputs of the protect function" in E2E\_P22Protect() shall behave as shown in [Figure](#page-153-2) [6.128.](#page-153-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

(Config != NULL) && (State != NULL) &&

Length == Config->DataLength/8 && Length >=

Counter = State->Counter !"# #

-

 

 

"#" 

  

- 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

!
 " " # 

 

 ""

\$

(Data != NULL)

[FALSE]

**Figure 6.128: E2E Profile 22 Protect step "Verify inputs of the protect function"**

<span id="page-153-0"></span>**[PRS\_E2E\_00530]** dThe step "Write Counter" in E2E\_P22Protect() and E2E\_P22Forward() shall behave as shown in [Figure](#page-153-3) [6.129.](#page-153-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-153-3"></span><span id="page-153-1"></span>**Figure 6.129: E2E Profile 22 Protect step "Write Counter"**

— AUTOSAR CONFIDENTIAL —

Offset+2

input ok

Copy lower 4 bits of State->Counter to data array at bit position Config->Offset +8

[TRUE]

[TRUE]

E2E\_P22Protect()

[FALSE]

<span id="page-153-2"></span>no input

E2E\_P22Protect()

E2E\_P22Forward()

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[1], Crc\_Length: Length-1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE)

**[PRS\_E2E\_00531]** dThe step "Compute CRC" in E2E\_P22Protect() and in E2E\_P22Check shall behave as shown in [Figure](#page-154-2) [6.130.](#page-154-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

Offset = Config->Offset / 8

[TRUE] [FALSE]

Config->CRCOffset

> 0

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE)

E2E\_P22Check()

E2E\_P22Protect()

ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr:&Data [Offset+1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P22Protect()

E2E\_P22Forward()

155 of 185

<span id="page-154-2"></span>ComputedCRC= Crc\_CalculateCRC8H2F(Config->DataIDList [Counter], Crc\_Length: 1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.130: E2E Profile 22 Protect and Check step "Compute CRC"**

<span id="page-154-0"></span>**[PRS\_E2E\_00532]** dThe step "Write CRC" in E2E\_P22Protect() and E2E\_P22Forward() shall behave as shown in [Figure](#page-154-3) [6.131.](#page-154-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-154-1"></span>**Figure 6.131: E2E Profile 22 Protect and Forward step "Write CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-154-3"></span>Copy 1-byte local variable ComputedCRC on bytes Data[Config->Offset/8]

 

 -

 

**[PRS\_E2E\_00533]** dThe step "Increment Counter" in E2E\_P22Protect() shall behave as shown in [Figure](#page-155-2) [6.132.](#page-155-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

State->Counter++ -

**Figure 6.132: E2E Profile 22 Protect step "Increment Counter"**

The E2E\_P22Forward() function of E2E Profile 22 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P22Protect(). The function E2E\_P22Forward() performs the steps as specified

**[PRS\_E2E\_00635] Draft** dThe function E2E\_P22Forward() shall have the overall be-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-155-2"></span>State->Counter %= 16

E2E\_P22Protect()

<span id="page-155-0"></span>**6.10.8 E2E\_P22Forward**

156 of 185

<span id="page-155-1"></span>by the following four diagrams in this section.

havior as shown in [Figure](#page-156-2) [6.133.](#page-156-2)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

E2E\_P22Forward(Config, State, Data, Length,

Compute CRC

Write Counter

Write CRC

<span id="page-156-2"></span>return E2E\_E\_OK

**Figure 6.133: E2E Profile 22 Forward**

<span id="page-156-0"></span>**[PRS\_E2E\_00636] Draft** dThe step "Verify inputs of the forward function" in

input ok

<span id="page-156-1"></span>**Figure 6.134: E2E Profile 22 Forward step "Verify inputs of the forward function"**

— AUTOSAR CONFIDENTIAL —

&&

[TRUE]

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

Length == Config->DataLength/8

[FALSE] [TRUE]

Length >= Offset+2 && (ForwardStatus != E2E\_P\_NONEWDATA)

E2E\_P22Forward() shall behave as shown in [Figure](#page-156-3) [6.134.](#page-156-3)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

return

• "Write Length" see [\[PRS\\_E2E\\_00530\]](#page-153-0)

• "Write CRC" see [\[PRS\\_E2E\\_00532\]](#page-154-0)

E2E\_P22Forward()

<span id="page-156-3"></span>no input

157 of 185

[FALSE]

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.10.7](#page-152-0)

[null input]

return

E2E\_E\_INPUTERR\_WRONG

wrong input

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[wrong input]

Increment Counter

[input ok]

Verify inputs of the protect function

FowardStatus)

**[PRS\_E2E\_00637] Draft** dThe step "Increment Counter" in E2E\_P22Forward() shall

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

[FALSE]

State->Counter = State- >Counter + Config->MaxDeltaCounter+1

[TRUE] [TRUE]

[FALSE]

State->Counter %= 16

<span id="page-157-1"></span><span id="page-157-0"></span>**Figure 6.135: E2E Profile 22 Forward step "Increment Counter"**

— AUTOSAR CONFIDENTIAL —

State->Counter++

 

 -

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

-

behave as shown in [Figure](#page-157-1) [6.135.](#page-157-1)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

if ForwardStatus == E2E\_P\_REPEATED

158 of 185

E2E\_P22Forward()

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[1], Crc\_Length: Length-1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE)

> DataID = Config->DataIDList [Counter]

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**[PRS\_E2E\_00638] Draft** dThe step "Compute CRC" in E2E\_P22Forward() shall behave as shown in [Figure](#page-158-2) [6.136.](#page-158-2)c*[\(RS\\_E2E\\_08739\)](#page-20-1)*

Offset = Config->Offset / 8

[TRUE]

[TRUE]

Config->CRCOffset

[FALSE]

if ForwardStatus == E2E\_P\_ERROR

[FALSE]

> 0

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE

E2E\_P22Forward()

<span id="page-158-0"></span>**6.10.9 E2E\_P22Check**

<span id="page-158-1"></span>diagrams in this section.

159 of 185

ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr:&Data [Offset+1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

> DataID = Config->DataIDList [Counter]+1

> > <span id="page-158-2"></span>ComputedCRC= Crc\_CalculateCRC8H2F(DataID, Crc\_Length: 1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.136: E2E Profile 22 Forward step "Compute CRC"**

The function E2E\_P22Check performs the actions as specified by the following six

— AUTOSAR CONFIDENTIAL —

**[PRS\_E2E\_00534]** dThe function E2E\_P22Check() shall have the overall behavior as shown in [Figure](#page-159-1) [6.137.](#page-159-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> Verify inputs of the check function

> > [input ok]

Read Counter

Read CRC

Compute CRC

Do checks

<span id="page-159-1"></span>return E2E\_E\_OK

**Figure 6.137: E2E Profile 22 Check**

— AUTOSAR CONFIDENTIAL —

return

160 of 185

<span id="page-159-0"></span>E2E\_E\_INPUTERR\_NULL

[null input]

[FALSE]

Length)

NewDataAvailable == TRUE

E2E\_P22Check(Config, State, Data,

[wrong input]

return

E2E\_E\_INPUTERR\_WRONG

> wrong input

 

 ! "

**[PRS\_E2E\_00535]** dThe step "Verify inputs of the check function" in E2E\_P22Check() shall behave as shown in [Figure](#page-160-2) [6.138.](#page-160-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

NULL)

Data != NULL

Offset+2

[FALSE]

-

-

 

-

  - 

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Length == 0)

NewDataAvailable = FALSE

[TRUE]

[TRUE]

[TRUE]

input ok

**Figure 6.138: E2E Profile 22 Check step "Verify inputs of the check function"**

<span id="page-160-0"></span>**[PRS\_E2E\_00536]** dThe step "Read Counter" in E2E\_P22Check() shall behave as shown in [Figure](#page-160-3) [6.139.](#page-160-3)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-160-3"></span>**Figure 6.139: E2E Profile 22 Check step "Read Counter"**

— AUTOSAR CONFIDENTIAL —

NewDataAvailable = TRUE

[TRUE]

(Config != NULL) && (State !=

[FALSE]

(Data != NULL && Length != 0) || (Data == NULL &&

Length == Config->DataLength/8 && Length >=

  -

E2E\_P22Check()

- - - 

[FALSE]

<span id="page-160-2"></span>null input

E2E\_P22Check()

<span id="page-160-1"></span>161 of 185

 

Copy 4 bit counter value from bit-position Config->Offset+8 in Data in Little Endian order to uint8 local variable Counter

[FALSE]

 

**[PRS\_E2E\_00537]** dThe step "Read CRC" in E2E\_P22Check() shall behave as shown in [Figure](#page-161-1) [6.140.](#page-161-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-161-0"></span>**Figure 6.140: E2E Profile 22 Check step "Read CRC"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P22Check()

162 of 185

<span id="page-161-1"></span>Copy byte Data[Config->Offset/8] to local variable ReceivedCRC

**[PRS\_E2E\_00539]** dThe step "Do Checks' in E2E\_P22Check() shall behave as shown in [Figure](#page-162-0) [6.141.](#page-162-0)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-162-0"></span>**Figure 6.141: E2E Profile 22 Check step "Do Checks"**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently

communication medium, but the CRC is

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

cording to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta-Counter =MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-163-0"></span>**6.10.9.1 Profile 22 Check Status Enumeration**

<span id="page-163-2"></span>**Name State**

<span id="page-163-1"></span>**[PRS\_E2E\_00595]** dThe step "Do Checks" in E2E\_P22Check shall set State->Status

**Type**

E2E\_P22STATUS\_OK OK The new data has been received accord-

E2E\_P22STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P22STATUS\_ERROR Error The data has been received according to

E2E\_P22STATUS\_REPEATED Error The new data has been received accord-

E2E\_P22STATUS\_OKSOMELOST OK The new data has been received ac-

E2E\_P22STATUS\_WRONGSEQUENCE Error The new data has been received ac-

**Table 6.60: E2E Profile 22 Check Status Enumeration**

— AUTOSAR CONFIDENTIAL —

164 of 185

**Description**

tion.

executed.

incorrect.

to one of the following enumeration values (see [Table](#page-163-2) [6.60\)](#page-163-2).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

<span id="page-164-0"></span>**6.10.10 E2E Profile 22 Protocol Examples**

incremented before usage):

**Counter Byte**

*CRC 4 bit Data*

165 of 185

*+ 4 bit Counter*

**E2E\_P22ConfigType field Value** DataLength 64

MaxDeltaCounter 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P22ProtectStateType field Value** Counter 0

DataIDList 0x01, 0x02, 0x03, 0x04,

**Table 6.61: E2E Profile 22 protocol example configuration**

**Table 6.62: E2E Profile 22 example state initialization**

Result data of E2E\_P22Protect() with data equals all zeros (0x00), counter starting with 1 (note: first used counter is 1, although counter field is initialized with 0, as counter is

 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.63: E2E Profile 22 example protect result**

— AUTOSAR CONFIDENTIAL —

**0 1 2 3 4 5 6 7**

*Data*

<span id="page-165-0"></span>**6.10.10.1 Offset set to 64**

**Field** *CRC DataID*

machine.

166 of 185

equals all zeros (0x00), counter = 1:

**Field** *Data (upper header)*

*|Counter*

<span id="page-165-1"></span>**6.11 Specification of E2E state machine**

provided to the consumer (RTE/SWC/COM).

<span id="page-165-2"></span>**6.11.1 Overview of the state machine**

The diagram below summarizes the state machine.

This is a typical use-case for using P22 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. Result data of E2E\_P22Protect() with data

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x14 0x01 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.64: E2E Profile 2 example protect result with short data and SOME/IP**

The E2E Profile check()-functions verifies data in one cycle. This function only determines if data in that cycle are correct or not. In contrary, the state machine builds up a state out of several results of check() function within a reception window, which is then

The state machine is applicable for all E2E profiles. Profiles P01 and P02 can be configured to work together with the state machine. However, the behavior of P01/P02 alone, regardless how it is configured, is different to the behavior of P01/P02 + state

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

*Data*

E2E\_SM\_VALID - communication within limits - ok to USE data

E2E\_SM\_INVALID - communication not within limits - do NOT use data

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[too many ERRORs or too few OKs]

[NOT (too many ERROR or too few OK)]

**Figure 6.142: E2E state machine overview**

<span id="page-166-2"></span>**[PRS\_E2E\_00354]** dThe E2E state machine shall be implemented by the functions

**[PRS\_E2E\_00345]** dThe E2E State machine shall have the behavior with respect to

2. At every invocation of E2E\_SMCheck, the ProfileStatus is processed (as shown

3. After that, there is an examination of two counters: State->ErrorCount and State- >OKCount. Depending on their values, there is a transition to a new state, stored

— AUTOSAR CONFIDENTIAL —

1. The current state (e.g. E2E\_SM\_VALID) is stored in State->SMState

[too many ERRORs] [NOT (too many ERROR or too few OK)]

E2E\_SM\_DEINIT

E2E\_SM\_INIT - COMMUNICATION INITIALIZATION - do NOT use data

<span id="page-166-0"></span>**6.11.2 State machine specification**

This shall be understood as follows:

in State->SMState.

c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

167 of 185

<span id="page-166-1"></span>E2E\_SMCheck() and E2E\_SMCheckInit()c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

the function E2E\_SMCheck() as shown in [Figure](#page-167-1) [6.143.](#page-167-1)

by logical step E2E\_SMAddStatus()

1st Data with no ERROR

E2E\_SM\_NODATA - wait for 1st reception - do NOT use data

init

**E2E\_SM\_INIT**

[ELSE]

<span id="page-167-0"></span>168 of 185

[ELSE]

Config‐>ClearToInvalid == TRUE

[State‐>ErrorCount > Config‐>MaxErrorStateInit]

/E2E\_SMClearStatus(State, Config)

/E2E\_SMClearRemainingStatus(State, Config,

[TRUE]

[FALSE ]

E2E\_SM\_INVALID)

E2E\_SM\_VALID)

E2E\_SMCheck(ProfileStatus, Config, State) /E2E\_SMAddStatus(ProfileStatus, State)

> [(State‐>ErrorCount <= Config‐>MaxErrorStateInit) && (State‐>OkCount >= Config‐>MinOkStateInit)] /E2E\_SMClearRemainingStatus(State, Config,

[ProfileStatus != E2E\_P\_ERROR && ProfileStatus != E2E\_P\_NONEWDATA]

[E2E\_SMCheck(ProfileStatus, Config, State)] /return E2E\_E\_WRONGSTATE

**E2E\_SM\_NODATA**

E2E\_SMCheck(ProfileStatus, Config, State)

Transition through E2E\_SMCheckInit()

E2E\_SM\_DEINIT

**E2E\_SM\_INVALID**

**Figure 6.143: E2E state machine check**

— AUTOSAR CONFIDENTIAL —

[ELSE]

[Config‐>ClearToInvalid == TRUE]] /E2E\_SMClearStatus(State, Config)

[ELSE]

[(State‐>ErrorCount <= Config‐>MaxErrorStateValid) && (State‐>OkCount >= Config‐>MinOkStateValid)]

> E2E\_SMCheck(ProfileStatus, Config, State) /E2E\_SMAddStatus(ProfileStatus, State)

> > E2E\_SM\_VALID)

[(State‐>ErrorCount <= Config‐>MaxErrorStateInvalid) && (State‐>OkCount >= Config‐>MinOkStateInvalid)] /E2E\_SMClearRemainingStatus(State, Config,

<span id="page-167-1"></span>Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[ELSE]

[State == E2E\_SMError] /E2E\_SMClearStatus (State, Config)

**E2E\_SM\_VALID**

E2E\_SMCheck(ProfileStatus, Config, State) /E2E\_SMAddStatus(ProfileStatus, State)

[ELSE]

**[PRS\_E2E\_00466]** dThe step E2E\_SMAddStatus(ProfileStatus, State) in E2E\_SMCheck() shall behave as shown in [Figure](#page-168-1) [6.144.](#page-168-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)* E2E\_SMAddStatus(ProfileStatus,

State->ProfileStatusWindow[State->WindowTopIndex] = ProfileStatus

CurrentWindowSize = WindowSizeInit, WindowSizeValid or WindowSizeInvalid, depending on the current value of State->SMState

State->OKCount = number of elements in State -> ProfileStatusWindow[] with values E2E\_P\_OK, for n = CurrentWindowSize

State->ErrorCount = number of elements in State -> ProfileStatusWindow[] with values E2E\_P\_ERROR, for n = CurrentWindowSize

If (State->WindowTopIndex == CurrentWindowSize -1) then State->WindowTopIndex=0, else State->WindowTopIndex+ +

<span id="page-168-1"></span>**Figure 6.144: E2E state machine step E2E\_SMAddStatus**

E2E\_SMAddStatus is just a logical step in the algorithm, it may (but it does not have to

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-168-0"></span>be) implemented a a separate function. It is not a module API function.

169 of 185

State)

**[PRS\_E2E\_00375]** dThe E2E State machine shall have the behavior with respect to the function E2E\_SMCheckInit() as shown in [Figure](#page-169-1) [6.145.](#page-169-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

<span id="page-169-1"></span><span id="page-169-0"></span>**Figure 6.145: E2E state machine step E2E\_SMCheckInit**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_SMClearStatus(ProfileStatus, State)

-

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

 

 

 

 

 - 

!

 --

"#

 -

**[PRS\_E2E\_00467]** dThe step E2E\_SMClearStatus(State, Config) in E2E\_SMCheck() shall behave as shown in [Figure](#page-170-1) [6.146.](#page-170-1)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

-

 - 

 
-

 

 

State->ProfileStatusWindow[] = E2E\_P\_NOTAVAILABLE

State->OKCount = 0

State->ErrorCount = 0

State->WindowTopIndex = 0

<span id="page-170-1"></span>**Figure 6.146: E2E state machine step E2E\_SMCheck**

<span id="page-170-0"></span>**[PRS\_E2E\_00607]** dThe step E2E\_SMClearRemainingStatus(Config, State) in E2E\_SMCheck() shall have the following behavior: [Figure](#page-170-2) [6.147.](#page-170-2)c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

> E2E\_SMClearRemainingStatus(State, Config, NextState)

CurrentWindowSize = WindowSizeValid, WIndowSizeInit or WIndowSizeInvalid, dependent on the current value of State->SMState

NextWindowSize = WindowSizeValid or WindowSizeInvalid, dependent on NextState

Set all elements in State->ProfileStatusWindow[] to E2E\_P\_NOTAVAILABLE except the latest n elements, for n = CurrentWindowSize

171 of 185

CurrentWindowSize < NextWindowSize

<span id="page-170-2"></span>**Figure 6.147: E2E state machine step E2E\_SMClearRemainingStatus**

— AUTOSAR CONFIDENTIAL —

<span id="page-171-0"></span>**6.11.2.1 E2E State Machine Status Enumeration**

used.

be used.

<span id="page-171-3"></span>the check states used by the E2E Statemachine

<span id="page-171-6"></span>**Name Description**

<span id="page-171-7"></span>[Table](#page-171-7) [6.67\)](#page-171-7).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P01STATUS\_OK,

172 of 185

E2E\_P01STATUS\_SYNC

E2E\_P01STATUS\_OKSOMELOST,

**Name Description**

<span id="page-171-5"></span>indicate its current status (see [Table](#page-171-5) [6.65\)](#page-171-5).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-171-2"></span>**[PRS\_E2E\_00596]** dThe E2E State Machine uses the following enumeration values to

E2E\_SM\_VALID Communication functioning properly according to E2E, data can be

E2E\_SM\_INIT There has been some data received since startup, but it is not yet pos-

**Table 6.65: E2E State Machine Check Status Enumeration**

<span id="page-171-1"></span>**6.11.2.2 Profile specific Check Status to State Machine Check Status mappings**

This section targets the single mappings between each Profile specific check state to

**[PRS\_E2E\_00597]** dThe E2E State Machine uses the following enumeration values as input from the Profile specific check functions (see [Table](#page-171-6) [6.66\)](#page-171-6).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P\_OK Check of the message was successful and no error was

**Table 6.66: E2E State Machine Check Status Enumeration**

<span id="page-171-4"></span>**[PRS\_E2E\_00598] Mapping Profile 1 to State-Machine** dThe mapping between Profile 1 specific check states to the input for the E2E-State Machine is described in table

— AUTOSAR CONFIDENTIAL —

E2E\_P\_OK

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

found

E2E\_P\_REPEATED A repeated messages was received E2E\_P\_NONEWDATA No new message was received

**Profile Specific State State Machine State**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P\_ERROR An error was detected in the received message.

E2E\_P\_WRONGSEQUENCE The received message contains wrong counter

E2E\_SM\_DEINIT State before E2E\_SMCheckInit() is invoked, data cannot be used. E2E\_SM\_NODATA No data from the sender is available since the initialization, data cannot

sible use it, data cannot be used.

E2E\_SM\_INVALID Communication not functioning properly, data cannot be used.

E2E\_P\_WRONGSEQUENCE

E2E\_P\_WRONGSEQUENCE

**Table 6.67: E2E Profile 1 specific Check Status Mapping**

<span id="page-172-0"></span>**[PRS\_E2E\_00599] Mapping Profile 2 to State-Machine** dThe mapping between Profile 2 specific check states to the input for the E2E-State Machine is described in table

**Table 6.68: E2E Profile 2 specific Check Status Mapping**

<span id="page-172-1"></span>**[PRS\_E2E\_00600] Mapping Profile 4 to State-Machine** dThe mapping between Profile 4 specific check states to the input for the E2E-State Machine is described in table

**Table 6.69: E2E Profile 4 specific Check Status Mapping**

<span id="page-172-2"></span>**[PRS\_E2E\_00601] Mapping Profile 5 to State-Machine** dThe mapping between Profile 5 specific check states to the input for the E2E-State Machine is described in table

— AUTOSAR CONFIDENTIAL —

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_OK

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Profile Specific State State Machine State**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

<span id="page-172-4"></span>**Profile Specific State State Machine State**

<span id="page-172-5"></span>**Profile Specific State State Machine State**

E2E\_P05STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P05STATUS\_ERROR E2E\_P\_ERROR E2E\_P05STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P05STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P04STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P04STATUS\_ERROR E2E\_P\_ERROR E2E\_P04STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P01STATUS\_WRONGSEQUENCE

E2E\_P01STATUS\_INITIAL

<span id="page-172-3"></span>[Table](#page-172-3) [6.68\)](#page-172-3).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P02STATUS\_OK,

E2E\_P02STATUS\_INITIAL

E2E\_P02STATUS\_SYNC

[Table](#page-172-4) [6.69\)](#page-172-4).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P04STATUS\_OK,

[Table](#page-172-5) [6.70\)](#page-172-5).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P05STATUS\_OK,

173 of 185

E2E\_P05STATUS\_OKSOMELOST

E2E\_P04STATUS\_OKSOMELOST

E2E\_P02STATUS\_OKSOMELOST,

E2E\_P02STATUS\_WRONGSEQUENCE

**Table 6.70: E2E Profile 5 specific Check Status Mapping**

<span id="page-173-0"></span>**[PRS\_E2E\_00602] Mapping Profile 6 to State-Machine** dThe mapping between Profile 6 specific check states to the input for the E2E-State Machine is described in table

**Table 6.71: E2E Profile 6 specific Check Status Mapping**

<span id="page-173-1"></span>**[PRS\_E2E\_00603] Mapping Profile 7 to State-Machine** dThe mapping between Profile 7 specific check states to the input for the E2E-State Machine is described in table

**Table 6.72: E2E Profile 7 specific Check Status Mapping**

<span id="page-173-2"></span>**[PRS\_E2E\_00604] Mapping Profile 11 to State-Machine** dThe mapping between Profile 11 specific check states to the input for the E2E-State Machine is described

**Table 6.73: E2E Profile 11 specific Check Status Mapping**

— AUTOSAR CONFIDENTIAL —

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_OK

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-173-4"></span>**Profile Specific State State Machine State**

<span id="page-173-5"></span>**Profile Specific State State Machine State**

**Profile Specific State State Machine State**

E2E\_P11STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P11STATUS\_ERROR E2E\_P\_ERROR E2E\_P11STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P11STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P07STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P07STATUS\_ERROR E2E\_P\_ERROR E2E\_P07STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P06STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P06STATUS\_ERROR E2E\_P\_ERROR E2E\_P06STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P06STATUS\_NONEWDATA E2E\_P\_NONEWDATA

[Table](#page-173-4) [6.71\)](#page-173-4).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P06STATUS\_OK,

[Table](#page-173-5) [6.72\)](#page-173-5).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P07STATUS\_OK,

E2E\_P07STATUS\_OKSOMELOST

<span id="page-173-6"></span>in table [Table](#page-173-6) [6.73\)](#page-173-6).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P11STATUS\_OKSOMELOST

E2E\_P11STATUS\_OK,

<span id="page-173-3"></span>174 of 185

E2E\_P06STATUS\_OKSOMELOST

**[PRS\_E2E\_00605] Mapping Profile 22 to State-Machine** dThe mapping between Profile 22 specific check states to the input for the E2E-State Machine is described

**Table 6.74: E2E Profile 22 specific Check Status Mapping**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P\_OK

<span id="page-174-0"></span>**Profile Specific State State Machine State**

E2E\_P22STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P22STATUS\_ERROR E2E\_P\_ERROR E2E\_P22STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P22STATUS\_NONEWDATA E2E\_P\_NONEWDATA

in table [Table](#page-174-0) [6.74\)](#page-174-0).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E\_P11STATUS\_OKSOMELOST

E2E\_P22STATUS\_OK,

<span id="page-175-0"></span>**7 E2E API specification**

<span id="page-175-1"></span>**7.1 API of middleware to applications**

<span id="page-175-5"></span>provides an additional output object providing E2E check results.

• middleware\_receive(out dataRecord, out e2eResult)

values are: VALID, DEINIT, NODATA, INIT, INVALID.

<span id="page-175-3"></span>**[PRS\_E2E\_00322]** dThe e2eResult shall contain pieces of information:

chapter is split into two parts.

dataRecord, a set of functions:

ABLE, NONEWDATA.

c*[\(RS\\_E2E\\_08534\)](#page-17-4)*

c*[\(RS\\_E2E\\_08534\)](#page-17-4)*

<span id="page-175-2"></span>**7.2 API of E2E**

where:

176 of 185

requesting to protect its data.

• middleware\_send(in dataRecord)

This chapter defines an abstract API of E2E supervision. E2E is supposed to be invoked by middleware, but the results of checks are visible to the application, so this

The API to the applications is imposed by the middleware (e.g. RTE or ARA). E2E

**[PRS\_E2E\_USE\_00321]** dThe middleware shall provide, for each exchanged

• e2eStatus: Profile-independent status of the reception on one single Data in one cycle. Possible values are: OK, REPEATED, WRONGSEQUENCE, NOTAVAIL-

• e2eState: Status of the communication channel exchanging the data. Possible

The E2E interface is independent from any middleware. It is designed with SOME/IP in mind, but it could work for any other middleware or software services, e.g. a database

The interface between the middleware and E2E operates on the serialized data, where:

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-175-4"></span>E2E adds E2E header (sender side) and E2E check E2E header (receiver side).

**[PRS\_E2E\_00323]** dE2E protocol shall provide the following interface:

• E2E\_protect(in dataID, inout serializedData): e2eResult

• E2E\_check(in dataID, inout serializedData)

• dataID is a unique identifier of the exchanged data/information. In case of multiple instantiation, each single instance gets typically a separate dataID, even if the

• serializedData - vector/array of serialized data, where E2E header is located, next

• e2eResult - result of E2E checks, see previous section for the definition.

<span id="page-176-0"></span>The middleware is responsible to provide an adaptation to E2E functional interface.

**[PRS\_E2E\_00318]** dThe middleware shall determine the DataID of the currently ex-

For example, in case of vsomeip, it needs to determine DataID based on servicei-

**[PRS\_E2E\_00319]** dThe middleware invoke E2E functions providing them the DataID

**[PRS\_E2E\_00320]** dOn the receiver side, the middleware shall provide the e2eResult

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

same type of information is transmitted

to serialized data

<span id="page-176-1"></span>d/eventid/instanceid tuple.

177 of 185

changed information.c*[\(RS\\_E2E\\_08534\)](#page-17-4)*

<span id="page-176-2"></span>together with the data.c*[\(RS\\_E2E\\_08534\)](#page-17-4)*

determined by E2E to the receiver.c*[\(RS\\_E2E\\_08534\)](#page-17-4)*

c*[\(RS\\_E2E\\_08534\)](#page-17-4)*

<span id="page-177-0"></span>**8 Configuration Parameters**

channel with E2E communication protection.

<span id="page-177-1"></span>ration options.

in [Table](#page-177-2) [8.1](#page-177-2)c*[\(RS\\_E2E\\_08534\)](#page-17-4)*

dataID 1, 4, 5,

dataLength 1, 2, 5,

offset 2, 4, 5,

maxDeltaCounter 4, 5, 6,

maxNoNewOrRepeated-

**Parameters of E2E State Machine**

Data

178 of 185

**Parameters of legacy profiles (Only CP)**

<span id="page-177-2"></span>**Parameters Profile Description**

6, 7, 11

11, 22

6, 7, 22

7, 11, 22

Protection.

minDataLength 4, 6, 7 For variable size data: minimum length of data in bits. maxDataLength 4, 6, 7 For variable size data: maximum length of data in bits.

counter value.

counterOffset 1, 11 Offset of the counter in the Data[] array in bits. Fixed for AP to 0. crcOffset 1, 11 Offset of the CRC in the Data[] array in bits. Fixed for AP to 8.

lost messages.

dataIdNibbleOffset 1, 11 Offset of the dataID nibble in the Data[] array in bits. Fixed for AP to 12.

and the previous valid message.

maxDeltaCounterInit 1, 2 Initial maximum allowed gap between two counter values of two consecutively

syncCounterInit 1, 2 The number of messages required for validating the consistency of the counter

profileBehavior 1, 2 Mapping of specific profile status values to unified profileStatus. False: legacy

5

— AUTOSAR CONFIDENTIAL —

AUTOSAR Classic Platform Release 4.2.

E2E supervision has the following configuration options for each protected data. Note that it is platform-specific how middleware associates a middleware communication

For each DataID, which uniquely represents data exchanged, there is a set of configu-

**[PRS\_E2E\_00324]** dThe options for a E2E-protected data shall be available as defined

appear only once in the configuration. profileName all This represents the identification of the concrete E2E profile. Possible profiles: 1 (only CP), 2 (only CP), 4, 5, 6, 7, 11, 22.

For fixed size data: length of data in bits.

dataIdList 2, 22 List of 16 dataID values, where a a different value is transmitted depending on

dataIdMode 1, 11 This attribute describes the inclusion mode that is used to include the two-byte Data ID in E2E communication protection.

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

4

maxErrorStateInit Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSizeInit checks, for the state E2E\_SM\_INIT. maxErrorStateInvalid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined,

maxErrorStateValid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSizeValid checks, for the state E2E\_SM\_VALID.

minOkStateInit Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined, within the last WindowSizeInit checks, for the state E2E\_SM\_INIT.

minOkStateInvalid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

minOkStateValid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

<span id="page-178-0"></span>**8.1 General Constraints**

<span id="page-178-1"></span>**8.1.1 E2E-Statemachine Settings**

dowSizeValidc*()*

Validc*()*

0c*()*

179 of 185

be respected:

configuration parameters mentioned in [Table](#page-177-2) [8.1.](#page-177-2)

Valid attribute shall be greater or equal to 1.c*()*

within the last WindowSizeInvalid checks, for the state E2E\_SM\_INVALID.

within the last WindowSizeInvalid checks, for the state E2E\_SM\_INVALID.

within the last WindowSizeValid checks, for the state E2E\_SM\_VALID.

**Table 8.1: E2E configuration parameters**

This section contains general platform independent constraints. These belong to the

<span id="page-178-2"></span>**[constr\_3176] Value range of windowSizeValid** dThe value of the windowSize-

<span id="page-178-6"></span>**[constr\_6301] Dependency between windowSizeInvalid and windowSize-Valid** dThe following restriction shall be respected: WindowSizeInvalid <= Win-

<span id="page-178-7"></span>**[constr\_6302] Dependency between windowSizeInit and windowSizeValid** dThe following restriction shall be respected: windowSizeInit <= WindowSize-

<span id="page-178-3"></span>**[constr\_3177] Dependency between maxErrorStateValid, maxErrorStateInit and maxErrorStateInvalid** dThe following restriction shall

maxErrorStateValid >= maxErrorStateInit >= maxErrorStateInvalid >=

<span id="page-178-4"></span>**[constr\_3178] Dependency between minOkStateValid, minOkStateInit and**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-178-5"></span>1 <= minOkStateValid <= minOkStateInit <= minOkStateInvalidc*()*

**minOkStateInvalid** dThe following restriction shall be respected:

windowSizeValid Size of the monitoring window of state Valid for the E2E state machine. windowSizeInvalid Size of the monitoring window of state Invalid for the E2E state machine. windowSizeInit Size of the monitoring window of state Init for the E2E state machine. clearFromValidToInvalid Clear monitoring window on transition from state Valid to state Invalid.

**[constr\_3179] Dependency between minOkStateInit, maxErrorStateInit**

<span id="page-179-0"></span>**[constr\_3180] Dependency between minOkStateValid, maxErrorStateValid**

<span id="page-179-1"></span>**[constr\_3181] Dependency between minOkStateInvalid, maxErrorStateInvalid and windowSizeValid** dThe following restriction shall be respected: mi-

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

nOkStateInvalid + maxErrorStateInvalid <= windowSizeValidc*()*

**and windowSizeValid** dThe following restriction shall be respected: minOkStateInit + maxErrorStateInit <= windowSizeValidc*()*

**and windowSizeValid** dThe following restriction shall be respected: minOkStateValid + maxErrorStateValid <= windowSizeValidc*()*

<span id="page-180-0"></span>**9 Protocol usage and guidelines**

[chapter](#page-21-0) [6](#page-21-0) also provides several requirements on usage.

<span id="page-180-1"></span>**9.1 E2E and SOME/IP**

limited to fixed length messages.

of the serialized SOME/IP message.

2. Protocol Version [8 bit]

3. Interface Version [8 bit]

4. Message Type [8 bit]

5. Return Code [8 bit]

c*[\(RS\\_E2E\\_08540\)](#page-20-2)*

181 of 185

6. Payload [variable size]

1. Request ID (Client ID / Session ID) [32 bit]

header exactly after the Return Code.c*[\(RS\\_E2E\\_08540\)](#page-20-2)*

<span id="page-180-2"></span>**9.2 Client-Server Communication**

<span id="page-180-6"></span>response or error response.c*[\(RS\\_E2E\\_08541\)](#page-20-3)*

This chapter contains requirements on usage of E2E Supervision when designing and implementing safety-related systems, which are depending on E2E communication protection and which are not directly related to some specific functionality. Note that

For the combination of E2E communication protection with SOME/IP, there needs to be a common definition of the on-wire protocol. Depending on architecture properties,

In general, all available E2E profiles can be used in combination with SOME/IP. However, they may have limitations, as for the maximum usable length of data, or being

**[PRS\_E2E\_USE\_00236]** dThe E2E CRC shall be calculated over the following parts

<span id="page-180-4"></span>**[PRS\_E2E\_USE\_00237]** dThe E2E header shall be placed after the Return Code depending on the chosen Offset value. The default Offset is 64 bit, which puts the E2E

<span id="page-180-5"></span>**[PRS\_E2E\_USE\_00606]** dWhen a client sends a request to the server, the server shall use the received counter as sequence counter for the response, no matter if regular

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

the implementing components need to be configured and used accordingly.

<span id="page-180-3"></span>The size of the E2E Header is dependent on the selected E2E profile.

**[constr\_6300] MaxDeltaCounter for Client-Server Communication** dFor Client-Server Communication the MaxDeltaCounter on server-side shall be set to the maxi-

<span id="page-181-4"></span>**[PRS\_E2E\_USE\_00325]** dThe E2E check function shall be invoked at least once within FTTI (FTTI is for the safety goals from which the requirements for this E2E checks are

The E2E Supervision itself does not handle detected communication errors. It only detects such errors for single received data elements and returns this information to the callers (e.g. SW-Cs), which have to react appropriately. A general standardization

**[PRS\_E2E\_USE\_00235]** dThe user (caller) of E2E Supervision, in particular the receiver, shall provide the error handling mechanisms for the faults detected by the E2E

The length of the message and the achieved hamming distance for a given CRC are related. To ensure the required diagnostic coverage the maximum length of data elements protected by a CRC needs to be selected appropriately. The E2E profiles are

All length values stated in this section are based on assumptions on suitable hamming distances for specific scenarios, without explicitly listing those assumptions. As such,

<span id="page-181-5"></span>**E2E Profile Suggested maximum applicable length including control**

**Table 9.1: E2E maximum data length**

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**fields for inter-ECU communication**

intended to protect inter-ECU communication with lengths as listed in [Table](#page-181-5) [9.1](#page-181-5)

mum of the value range of the sequence counterc*()*

<span id="page-181-3"></span>of the error handing of an application is usually not possible.

<span id="page-181-2"></span>**9.5 Maximal lengths of Data, communication buses**

actual suitable values may differ based on the use case scenarios.

<span id="page-181-0"></span>**9.3 Periodic use of E2E check**

derived).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-181-1"></span>**9.4 Error handling**

Supervision.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

E2E Profile 1 and 11 32B E2E Profile 2 and 22 32B E2E Profile 4 4 kB E2E Profile 5 4 kB E2E Profile 6 4 kB E2E Profile 7 4 MB

In E2E Profiles 1 and 2, the Hamming Distance is 2, up to the given lengths. Due to 8

**[PRS\_E2E\_UC\_00051]** dIn case of inter-ECU communication over FlexRay, the length of the complete Data (including application data, CRC and counter) protected by E2E

This requirement only contains a reasonable maximum length evaluated during the design of the E2E profiles. The responsibility to ensure the adequacy of the implemented E2E communication protection using E2E Supervision for a particular system remains

**[PRS\_E2E\_UC\_00466]** dIn case of inter-ECU communication over FlexRay, CAN, CAN FD, Ethernet suggested max. data length can be adopted (extended or reduced) if it can by justified by an analysis of a particular use case or network architecture.c

<span id="page-182-1"></span>**[PRS\_E2E\_UC\_00061]** dIn case of CAN or LIN the length of the complete data element (including application data, CRC and counter) protected by E2E Profile 1 should

**[PRS\_E2E\_UC\_00351]** dThe length of the complete Data (including application data and E2E header) protected by E2E Profile 4, 5 or 6 shall not exceed 4kB.c*[\(RS\\_E2E\\_-](#page-15-1)*

**[PRS\_E2E\_UC\_00316]** dThe length of the complete Data (including application data and E2E header) protected by E2E Profile 7 shall not exceed 4MB.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-182-5"></span>**[PRS\_E2E\_UC\_00236]** dWhen using E2E Supervision, the designer of the functional or technical safety concept of a particular system using E2E Supervision shall evaluate the maximum permitted length of the protected Data in that system, to ensure an

Thus, the specific maximum lengths for a particular system may be shorter (or maybe in some rare cases even longer) than the recommended maximum applicable lengths

If the protected data length exceeds the network bus frame limit (or payload limit), the data can be segmented on the sender side after the E2E communication protection, and be assembled on the receiver side before the E2E evaluation. The possible faults happening during segmentation/desegmentation can be considered as "corruption of

**[PRS\_E2E\_UC\_00170]** dWhen designing the functional or technical safety concept of a particular system any user of E2E shall ensure that the transmission of one undetected erroneous data element in a sequence of data elements between sender and receiver, protected with profile 1, 11, 2, 22, will not directly lead to the violation of a

In other words, SW-C shall be able to tolerate the reception of one erroneous data element, which error was not detected by the E2E Supervision. What is not required is

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Profile 1 or E2E Profile 2 should not exceed 32 bytes.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-182-0"></span>bit CRC, the burst error detection is up to 8 bits.

<span id="page-182-4"></span>by the user.

<span id="page-182-2"></span>*[08528\)](#page-15-1)*

*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-182-3"></span>not exceed 8 bytes.c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

defined for the E2E Profiles.

safety goal of this system.c*()*

information".

183 of 185

appropriate error detection capability.c*[\(RS\\_E2E\\_08539\)](#page-18-0)*

that an SW-C tolerates two consecutive undetected erroneous data elements, because it is enough unlikely that two consecutive Data are wrong AND that for both Data the

When using LIN as the underlying communication network the residual error rate on protocol level is several orders of magnitude higher (compared to FlexRay and CAN) for the same bit error rate on the bus. The LIN checksum compared to the protocol CRC of FlexRay (CRC-24) and CAN (CRC-15) has different properties (e.g. hamming distance) resulting in a higher number of undetected errors coming from the bus (e.g. due to EMV). In order to achieve a maximum allowed residual error rate on application level, different error detection capabilities of the application CRC may be necessary,

**[PRS\_E2E\_UC\_00237]** dAny user of E2E Supervision shall ensure, that within one implementation of a communication network every safety-related Data, protected by E2E Supervision, has a unique Data ID (E2E Profiles 1, 4, 5, 6, 7, 11) or a unique

E2E Profile 1 with E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH and E2E Profile 11 with E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH uses an implicit 2-byte Data ID, over which CRC8 is calculated. As a CRC over two different 2-byte numbers may result with the same CRC, some precautions must be taken by the user. See

[\[constr\\_3177\]](#page-178-3) Dependency between maxErrorStateValid, maxErrorStateInit and

[\[constr\\_3178\]](#page-178-4) Dependency between minOkStateValid, minOkStateInit and minOk-

[\[constr\\_3179\]](#page-178-5) Dependency between minOkStateInit, maxErrorStateInit and window-

[\[constr\\_3180\]](#page-179-0) Dependency between minOkStateValid, maxErrorStateValid and win-

[\[constr\\_3181\]](#page-179-1) Dependency between minOkStateInvalid, maxErrorStateInvalid and

— AUTOSAR CONFIDENTIAL —

Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[\[constr\\_6301\]](#page-178-6) Dependency between windowSizeInvalid and windowSizeValid [\[constr\\_6302\]](#page-178-7) Dependency between windowSizeInit and windowSizeValid

<span id="page-183-3"></span>depending on the strength of the protection on the bus protocol level.

SWS\_E2ELibrary items UC\_E2E\_00072 and UC\_E2E\_00073 [\[3\]](#page-10-7).

error remains undetected by the E2E Supervision.

DataIDList[] (E2E Profiles 2, 22).c*[\(RS\\_E2E\\_08528\)](#page-15-1)*

<span id="page-183-0"></span>**A Constraint History**

<span id="page-183-2"></span>**A.1.1 Added Constraints**

**Number Heading**

184 of 185

<span id="page-183-1"></span>**A.1 Constraint History R19-11**

[\[constr\\_3176\]](#page-178-2) Value range of windowSizeValid

StateInvalid

dowSizeValid

windowSizeValid

[\[constr\\_6300\]](#page-180-6) MaxDeltaCounter for Client-Server Communication

SizeValid

maxErrorStateInvalid

**Number Heading**

<span id="page-184-0"></span>**A.1.2 Changed Constraints**

<span id="page-184-1"></span>**A.1.3 Deleted Constraints**

<span id="page-184-2"></span>**A.1.4 Added Specification Items**

<span id="page-184-3"></span>**A.1.5 Changed Specification Items**

<span id="page-184-4"></span>**A.1.6 Deleted Specification Items**

N/A

N/A

N/A

N/A

N/A

185 of 185

**Table A.1: changed Constraints in R19-11**

— AUTOSAR CONFIDENTIAL —