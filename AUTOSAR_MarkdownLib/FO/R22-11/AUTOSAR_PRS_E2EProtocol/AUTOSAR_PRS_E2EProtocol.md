**Document Title** E2E Protocol Specification

**Document Change History**

• New chapter 6.3 added with

and items

generalized flowcharts and SWS items for non method profiles. • Protocol specific flowcharts and SWS items for method (P04m and P07m) and non method profiles replaced by generalized flowcharts

• Use consistent function names (e.g. E2EXf\_handling\_PXXm\_server, E2EXf\_handling\_PXXm\_client) • Corrections of Min/MaxDataLength in

• Counter handling for client/server

• New protocol independent flowcharts

P04m, P07m and P08m • Corrections of errors in state machine specification

communication updated

• New profiles 08,44,4m,7m

• Extension of E2E State Machine

• New profiles 08m,44m

• E2E for methods.

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Identification No** 849

• Introduction of Constraints for Client-Server Communication.

• Incorporated new configuration

P01 and P11, P02 and P22. • Changed Document Status from

• clarification on choosing suitable maximum data lengths for E2E

• Migrated all functional specifications from Classic Platform's SWS E2ELibrary into Foundation's E2E

• Moved all figures and tables out of specifications and added references

• Fixed duplicate/missing figures in

• Added protocol examples for each

11 (Read DataIDNibble).

• No content changes

• No content changes

• Initial Release

2 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

profiles 2 (Calculate DeltaCounter), 5 (Read CRC), 6 (Read Counter) and

Final to published.

Protocol Specification

functionality to provide a mechanism for replicating received E2E Errors.

options for switching between valid and invalid state of E2E State

• Fixed interoperability issues between

• Added E2E\_PXXForward

Machine.

profiles.

to them

profile

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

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

3 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-13-0) 14

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-15-0) 16

[3.1 Input documents](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.2 Standards and Norms](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.1 Limitations in general](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.2 Limitations in signal based communication](#page-15-3) . . . . . . . . . . 16 [4.1.3 Limitations in service oriented communication with events](#page-16-0) . . 17

[4.1.4 Limitations in service oriented communication in Clien-](#page-16-1)

[5 Requirements Tracing](#page-18-0) 19

[6 Functional specification](#page-29-0) 30

[6.1 Overview of communication protection](#page-29-1) . . . . . . . . . . . . . . . . . . 30 [6.2 Overview of E2E Profiles](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.2.1 Error detection](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.2.2 Common Types of E2E Profiles](#page-31-1) . . . . . . . . . . . . . . . . . 32 [6.2.2.1 Profile Xm Message Type Enumeration](#page-31-2) . . . . . . . . 32 [6.2.2.2 Profile Xm Message Result Enumeration](#page-31-3) . . . . . . . 32 [6.2.3 General Functionality of an E2E-Profile](#page-32-0) . . . . . . . . . . . . 33 [6.2.3.1 Functionality of the Counter](#page-32-1) . . . . . . . . . . . . . . 33 [6.2.3.2 Timeout detection](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [6.2.3.3 Cyclic Redundancy Check](#page-33-1) . . . . . . . . . . . . . . . 34

[6.3 Specification of E2E Profiles - Generalized Part](#page-34-0) . . . . . . . . . . . . . 35 [6.3.1 Counter](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.3.2 Data ID](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.3 Length](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.4 CRC](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.5 Timeout detection](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [6.3.6 Creation of E2E-Header](#page-36-1) . . . . . . . . . . . . . . . . . . . . . 37 [6.3.6.1 E2E\\_PXXProtect\(\)](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [6.3.6.2 E2E\\_PXXForward\(\)](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [6.3.7 Evaluation of the E2E-Header](#page-43-0) . . . . . . . . . . . . . . . . . 44 [6.3.7.1 E2E\\_PXXCheck\(\)](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44 [6.3.8 Profile Data Types](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [6.3.8.1 Profile Protect State Type](#page-48-1) . . . . . . . . . . . . . . . 49

4 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[4.1.5 Signal to Service Translation](#page-17-0) . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18

[t/Server architecture](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . 17

**Contents**

[6.3.8.2 Profile Check Status Type](#page-48-2) . . . . . . . . . . . . . . . 49 [6.3.8.3 Profile Check Status Enumeration](#page-48-3) . . . . . . . . . . 49

[6.4 Specification of E2E Profiles for Methods - Generalized Part](#page-49-0) . . . . . . 50 [6.4.1 Counter](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.4.2 Data ID](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.4.3 Length](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.4.4 CRC](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.4.5 Message Type](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.4.6 Message Result](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.4.7 Source ID](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.4.8 Timeout detection](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [6.4.9 Creation of the E2E header](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [6.4.9.1 E2E\\_PXXmProtect\(\)](#page-53-2) . . . . . . . . . . . . . . . . . . 54 [6.4.9.2 E2E\\_PXXmForward\(\)](#page-59-0) . . . . . . . . . . . . . . . . . 60 [6.4.10 Evaluation of the E2E Header](#page-63-0) . . . . . . . . . . . . . . . . . 64 [6.4.10.1 E2E\\_PXXmSourceCheck\(\)](#page-63-1) . . . . . . . . . . . . . . 64 [6.4.10.2 E2E\\_PXXmSinkCheck\(\)](#page-71-0) . . . . . . . . . . . . . . . . 72 [6.4.11 Profile Data Types](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [6.4.11.1 Profile XXm Protect State Type](#page-76-1) . . . . . . . . . . . . 77 [6.4.11.2 Profile XXm Check State Type](#page-76-2) . . . . . . . . . . . . . 77 [6.4.11.3 Profile XXm Check Status Enumeration](#page-76-3) . . . . . . . 77

[6.5 Specification of E2E Profile 1](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . 78 [6.5.1 Header Layout](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.5.1.1 Counter](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.5.1.2 Data ID](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.5.1.3 CRC calculation](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82 [6.5.2 Creation of E2E-Header](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84 [6.5.2.1 E2E\\_P01Protect](#page-83-1) . . . . . . . . . . . . . . . . . . . . 84 [6.5.2.2 Calculate CRC](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [6.5.2.3 E2E\\_P01Forward](#page-87-0) . . . . . . . . . . . . . . . . . . . . 88 [6.5.3 Evaluation of E2E- Header](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [6.5.3.1 E2E\\_P01Check](#page-90-1) . . . . . . . . . . . . . . . . . . . . . 91 [6.5.4 Profile Data Types](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . 97 [6.5.4.1 Profile 1 Protect State Type](#page-96-1) . . . . . . . . . . . . . . 97 [6.5.4.2 Profile 1 Check Status Type](#page-96-2) . . . . . . . . . . . . . . 97 [6.5.4.3 Profile 1 Check Status Enumeration](#page-97-0) . . . . . . . . . 98 [6.5.4.4 Profile 1 Configuration Type](#page-98-0) . . . . . . . . . . . . . . 99 [6.5.5 E2E Profile 1 Protocol Examples](#page-99-0) . . . . . . . . . . . . . . . . 100 [6.5.5.1 DataIDMode set to E2E\\_P01\\_DATAID\\_ALT](#page-100-0) . . . . . 101 [6.5.5.2 DataIDMode set to E2E\\_P01\\_DATAID\\_LOW](#page-101-0) . . . . . 102 [6.5.5.3 DataIDMode set to E2E\\_P01\\_DATAID\\_NIBBLE](#page-101-1) . . . 102

[6.6 Specification of E2E Profile 2](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . 102 [6.6.1 Header Layout](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [6.6.1.1 Counter](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . 104 [6.6.1.2 DataID](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [6.6.1.3 CRC](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

[6.6.2 Creation of E2E-Header](#page-104-1) . . . . . . . . . . . . . . . . . . . . . 105 [6.6.2.1 E2E\\_P02Protect](#page-104-2) . . . . . . . . . . . . . . . . . . . . 105 [6.6.2.2 E2E\\_P02Forward](#page-106-0) . . . . . . . . . . . . . . . . . . . . 107 [6.6.3 Evaluation of the E2E-Check](#page-107-0) . . . . . . . . . . . . . . . . . . 108 [6.6.3.1 E2E\\_P02Check](#page-107-1) . . . . . . . . . . . . . . . . . . . . . 108 [6.6.4 Profile Data Types](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . 117 [6.6.4.1 Profile 2 Protect State Type](#page-116-1) . . . . . . . . . . . . . . 117 [6.6.4.2 Profile 2 Check Status Type](#page-117-0) . . . . . . . . . . . . . . 118 [6.6.4.3 Profile 2 Check Status Enumeration](#page-117-1) . . . . . . . . . 118 [6.6.4.4 Profile 2 Configuration Type](#page-119-0) . . . . . . . . . . . . . . 120 [6.6.5 E2E Profile 2 Protocol Examples](#page-119-1) . . . . . . . . . . . . . . . . 120 [6.7 Specification of E2E Profile 4](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . 122 [6.7.1 Header Layout](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [6.7.2 Profile 4 Configuration Type](#page-122-0) . . . . . . . . . . . . . . . . . . . 123 [6.7.3 E2E Profile 4 Protocol Examples](#page-123-0) . . . . . . . . . . . . . . . . 124 [6.8 Specification of E2E Profile 5](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . 125 [6.8.1 Header layout](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [6.8.1.1 Counter](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . . . . 126 [6.8.1.2 Data ID](#page-125-2) . . . . . . . . . . . . . . . . . . . . . . . . . 126 [6.8.1.3 Length](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [6.8.1.4 CRC](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [6.8.2 Creation of the E2E-Header](#page-126-2) . . . . . . . . . . . . . . . . . . 127 [6.8.2.1 E2E\\_P05Protect](#page-126-3) . . . . . . . . . . . . . . . . . . . . 127 [6.8.2.2 E2E\\_P05Forward](#page-128-0) . . . . . . . . . . . . . . . . . . . . 129 [6.8.3 Evaluation of the E2E-Header](#page-130-0) . . . . . . . . . . . . . . . . . 131 [6.8.3.1 E2E\\_P05Check](#page-130-1) . . . . . . . . . . . . . . . . . . . . . 131 [6.8.4 Profile Data Types](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . 132 [6.8.4.1 Profile 5 Protect State Type](#page-131-1) . . . . . . . . . . . . . . 132 [6.8.4.2 Profile 5 Check Status Type](#page-132-0) . . . . . . . . . . . . . . 133 [6.8.4.3 Profile 5 Check Status Enumeration](#page-132-1) . . . . . . . . . 133 [6.8.4.4 Profile 5 Configuration Type](#page-133-0) . . . . . . . . . . . . . . 134 [6.8.5 E2E Profile 5 Protocol Examples](#page-133-1) . . . . . . . . . . . . . . . . 134 [6.9 Specification of E2E Profile 6](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . 135 [6.9.1 Header layout](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [6.9.1.1 Counter](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . 137 [6.9.1.2 Data ID](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . 137 [6.9.1.3 Length](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [6.9.1.4 CRC](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [6.9.2 Creation of E2E-Header](#page-137-2) . . . . . . . . . . . . . . . . . . . . . 138 [6.9.2.1 E2E\\_P06Protect](#page-137-3) . . . . . . . . . . . . . . . . . . . . 138 [6.9.2.2 E2E\\_P06Forward](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140 [6.9.3 Evaluation of E2E-Header](#page-141-0) . . . . . . . . . . . . . . . . . . . 142 [6.9.3.1 E2E\\_P06Check](#page-141-1) . . . . . . . . . . . . . . . . . . . . . 142 [6.9.4 Profile Data Types](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . 144 [6.9.4.1 Profile 6 Protect State Type](#page-143-1) . . . . . . . . . . . . . . 144 [6.9.4.2 Profile 6 Check Status Type](#page-143-2) . . . . . . . . . . . . . . 144

[6.9.4.3 Profile 6 Check Status Enumeration](#page-143-3) . . . . . . . . . 144 [6.9.4.4 Profile 6 Configuration Type](#page-144-0) . . . . . . . . . . . . . . 145 [6.9.5 E2E Profile 6 Protocol Examples](#page-145-0) . . . . . . . . . . . . . . . . 146 [6.10 Specification of E2E Profile 7](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . 146 [6.10.1 Header layout](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [6.10.2 Profile 7 Configuration Type](#page-147-0) . . . . . . . . . . . . . . . . . . . 148 [6.10.3 E2E Profile 7 Protocol Examples](#page-148-0) . . . . . . . . . . . . . . . . 149 [6.11 Specification of E2E Profile 8](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . 150 [6.11.1 Header layout](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [6.11.2 Profile 8 Configuration Type](#page-150-1) . . . . . . . . . . . . . . . . . . . 151 [6.11.3 E2E Profile 8 Protocol Examples](#page-151-0) . . . . . . . . . . . . . . . . 152 [6.12 Specification of E2E Profile 11](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . 153 [6.12.1 Header Layout](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [6.12.1.1 Counter](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . 155 [6.12.1.2 Data ID](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [6.12.1.3 Length](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [6.12.1.4 CRC](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [6.12.2 Creation of the E2E-Header](#page-156-2) . . . . . . . . . . . . . . . . . . 157 [6.12.2.1 E2E\\_P11Protect](#page-156-3) . . . . . . . . . . . . . . . . . . . . 157 [6.12.2.2 E2E\\_P11Forward](#page-160-0) . . . . . . . . . . . . . . . . . . . . 161 [6.12.3 E2E\\_P11Check](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . 164 [6.12.4 Profile 11 Data Types](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . 169 [6.12.4.1 Profile 11 Protect State Type](#page-168-1) . . . . . . . . . . . . . 169 [6.12.4.2 Profile 11 Check Status Type](#page-168-2) . . . . . . . . . . . . . 169 [6.12.4.3 Profile 11 Check Status Enumeration](#page-168-3) . . . . . . . . . 169 [6.12.4.4 Profile 11 Configuration Type](#page-169-0) . . . . . . . . . . . . . 170 [6.12.5 E2E Profile 11 Protocol Examples](#page-170-0) . . . . . . . . . . . . . . . 171 [6.12.5.1 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE](#page-170-1) . . . . 171

[6.12.5.2 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE, Off-](#page-171-0)

[6.13 Specification of E2E Profile 22](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . 172 [6.13.1 Header layout](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [6.13.1.1 Counter](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . 174 [6.13.1.2 Data ID](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . . . . 174 [6.13.1.3 Length](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [6.13.1.4 CRC](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [6.13.2 Creation of E2E-Header](#page-174-2) . . . . . . . . . . . . . . . . . . . . . 175 [6.13.2.1 E2E\\_P22Protect](#page-174-3) . . . . . . . . . . . . . . . . . . . . 175 [6.13.2.2 E2E\\_P22Forward](#page-177-0) . . . . . . . . . . . . . . . . . . . . 178 [6.13.3 Evaluation of E2E-Header](#page-180-0) . . . . . . . . . . . . . . . . . . . 181 [6.13.3.1 E2E\\_P22Check](#page-180-1) . . . . . . . . . . . . . . . . . . . . . 181 [6.13.4 Profile 22 Data Types](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . 186 [6.13.4.1 Profile 22 Protect State Type](#page-185-1) . . . . . . . . . . . . . 186 [6.13.4.2 Profile 22 Check Status Type](#page-185-2) . . . . . . . . . . . . . 186 [6.13.4.3 Profile 22 Check Status Enumeration](#page-185-3) . . . . . . . . . 186 [6.13.4.4 Profile 22 Configuration Type](#page-186-0) . . . . . . . . . . . . . 187

7 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[set set to 64](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . 172

[6.13.5 E2E Profile 22 Protocol Examples](#page-187-0) . . . . . . . . . . . . . . . 188 [6.13.5.1 Offset set to 64](#page-188-0) . . . . . . . . . . . . . . . . . . . . . 189

[6.19.3.4 Profile specific Check Status to State Machine Check](#page-217-1)

[7 E2E API specification](#page-223-0) 224

8 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[7.1 API of middleware to applications](#page-223-1) . . . . . . . . . . . . . . . . . . . . . 224

[Status mappings](#page-217-1) . . . . . . . . . . . . . . . . . . . . 218

[6.14 Specification of E2E Profile 44](#page-188-1) . . . . . . . . . . . . . . . . . . . . . . . 189 [6.14.1 Header Layout](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [6.14.2 Profile 44 Configuration Type](#page-190-0) . . . . . . . . . . . . . . . . . . 191 [6.14.3 E2E Profile 44 Protocol Examples](#page-190-1) . . . . . . . . . . . . . . . 191 [6.15 Specification of E2E Profile 4m](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . 192 [6.15.1 Header Layout](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [6.15.2 Profile 4m Configuration Type](#page-193-0) . . . . . . . . . . . . . . . . . 194 [6.15.3 E2E Profile 4m Protocol Examples](#page-194-0) . . . . . . . . . . . . . . . 195 [6.15.4 Request Example](#page-194-1) . . . . . . . . . . . . . . . . . . . . . . . . 195 [6.15.5 Response Example](#page-195-0) . . . . . . . . . . . . . . . . . . . . . . . 196 [6.15.6 Error Response Example](#page-195-1) . . . . . . . . . . . . . . . . . . . . 196 [6.16 Specification of E2E Profile 7m](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . 197 [6.16.1 Header Layout](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 198 [6.16.2 Profile 7m Configuration Type](#page-197-1) . . . . . . . . . . . . . . . . . 198 [6.16.3 E2E Profile 7m Protocol Examples](#page-198-0) . . . . . . . . . . . . . . . 199 [6.16.4 Request Example](#page-198-1) . . . . . . . . . . . . . . . . . . . . . . . . 199 [6.16.5 Response Example](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . 200 [6.16.6 Error Response Example](#page-200-0) . . . . . . . . . . . . . . . . . . . . 201 [6.17 Specification of E2E Profile 8m](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . 201 [6.17.1 Header Layout](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [6.17.2 Profile 8m Configuration Type](#page-202-0) . . . . . . . . . . . . . . . . . 203 [6.17.3 E2E Profile 8m Protocol Examples](#page-202-1) . . . . . . . . . . . . . . . 203 [6.17.4 Request Example](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . . . 204 [6.17.5 Response Example](#page-203-1) . . . . . . . . . . . . . . . . . . . . . . . 204 [6.17.6 Error Response Example](#page-204-0) . . . . . . . . . . . . . . . . . . . . 205 [6.18 Specification of E2E Profile 44m](#page-204-1) . . . . . . . . . . . . . . . . . . . . . 205 [6.18.1 Header Layout](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [6.18.2 Profile 44m Configuration Type](#page-206-0) . . . . . . . . . . . . . . . . . 207 [6.18.3 E2E Profile 44m Protocol Examples](#page-207-0) . . . . . . . . . . . . . . 208 [6.18.4 Request Example](#page-207-1) . . . . . . . . . . . . . . . . . . . . . . . . 208 [6.18.5 Response Example](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . 209 [6.18.6 Error Response Example](#page-208-1) . . . . . . . . . . . . . . . . . . . . 209 [6.19 Specification of E2E state machine](#page-209-0) . . . . . . . . . . . . . . . . . . . . 210 [6.19.1 Overview of the state machine](#page-209-1) . . . . . . . . . . . . . . . . . 210 [6.19.2 State machine specification](#page-210-0) . . . . . . . . . . . . . . . . . . . 211 [6.19.3 FTTI and E2E parameters](#page-212-0) . . . . . . . . . . . . . . . . . . . 213 [6.19.3.1 E2E State Machine Configuration Type](#page-216-0) . . . . . . . . 217 [6.19.3.2 E2E State Machine State Type](#page-216-1) . . . . . . . . . . . . 217 [6.19.3.3 E2E State Machine Status Enumeration](#page-217-0) . . . . . . . 218

[7.2 API of E2E](#page-224-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 225

[8.1 General Constraints](#page-227-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 228 [8.1.1 E2E State Machine Settings](#page-227-1) . . . . . . . . . . . . . . . . . . 228

[9.1 E2E and SOME/IP](#page-229-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 230 [9.2 Client-Server Communication](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . 231 [9.3 Periodic use of E2E check](#page-230-1) . . . . . . . . . . . . . . . . . . . . . . . . . 231 [9.4 Error handling](#page-230-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 231 [9.5 Maximal lengths of Data, communication buses](#page-231-0) . . . . . . . . . . . . . 232 [9.6 Functional Safety Requirements](#page-232-0) . . . . . . . . . . . . . . . . . . . . . . 233 [9.7 Message Layout](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [9.7.1 Alignment of signals to byte limits](#page-233-1) . . . . . . . . . . . . . . . 234 [9.7.2 Unused bits](#page-234-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 235 [9.7.3 Byte order \(Endianness\)](#page-234-1) . . . . . . . . . . . . . . . . . . . . 235 [9.8 Configuration constraints on Data IDs](#page-235-0) . . . . . . . . . . . . . . . . . . . 236 [9.8.1 Data IDs](#page-235-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 236 [9.8.2 Double Data ID configuration of E2E Profile 1 and 11](#page-235-2) . . . . 236 [9.8.3 Alternating Data ID configuration of E2E Profile 1 and 11](#page-237-0) . . 238 [9.8.4 Nibble configuration of E2E Profile 1 and 11](#page-237-1) . . . . . . . . . 238

[8 Configuration Parameters](#page-226-0) 227

[9 Protocol usage and guidelines](#page-229-0) 230

[A Usage and generation of DataID Lists for E2E profile 2 and 22](#page-239-0) 240

[B Constraint History](#page-251-0) 252

9 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[B.1 Constraint History R19-11](#page-251-1) . . . . . . . . . . . . . . . . . . . . . . . . . 252 [B.1.1 Added Constraints](#page-251-2) . . . . . . . . . . . . . . . . . . . . . . . . 252 [B.1.2 Changed Constraints](#page-251-3) . . . . . . . . . . . . . . . . . . . . . . 252 [B.1.3 Deleted Constraints](#page-252-0) . . . . . . . . . . . . . . . . . . . . . . . 253 [B.1.4 Added Specification Items](#page-252-1) . . . . . . . . . . . . . . . . . . . 253 [B.1.5 Changed Specification Items](#page-252-2) . . . . . . . . . . . . . . . . . . 253 [B.1.6 Deleted Specification Items](#page-252-3) . . . . . . . . . . . . . . . . . . . 253 [B.2 Constraint History R20-11](#page-252-4) . . . . . . . . . . . . . . . . . . . . . . . . . 253 [B.2.1 Added Constraints in R20-11](#page-252-5) . . . . . . . . . . . . . . . . . . 253 [B.2.2 Changed Constraints in R20-11](#page-252-6) . . . . . . . . . . . . . . . . 253 [B.2.3 Deleted Constraints in R20-11](#page-252-7) . . . . . . . . . . . . . . . . . 253 [B.2.4 Added Traceables in R20-11](#page-253-0) . . . . . . . . . . . . . . . . . . 254 [B.2.5 Changed Traceables in R20-11](#page-259-0) . . . . . . . . . . . . . . . . . 260 [B.2.6 Deleted Traceables in R20-11](#page-261-0) . . . . . . . . . . . . . . . . . 262 [B.3 Constraint History R21-11](#page-262-0) . . . . . . . . . . . . . . . . . . . . . . . . . 263

[A.1 Example A \(persistent routing error\)](#page-239-1) . . . . . . . . . . . . . . . . . . . 240 [A.1.1 Assumptions](#page-239-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 240 [A.1.2 Solution](#page-240-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 241 [A.1.3 Example B \(forbidden configuration\)](#page-241-0) . . . . . . . . . . . . . . 242 [A.2 Conclusion](#page-242-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 243 [A.3 DataID List example](#page-242-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 243

[B.3.1 Added Constraints in R21-11](#page-262-1) . . . . . . . . . . . . . . . . . . 263 [B.3.2 Changed Constraints in R21-11](#page-262-2) . . . . . . . . . . . . . . . . 263 [B.3.3 Deleted Constraints in R21-11](#page-262-3) . . . . . . . . . . . . . . . . . 263 [B.3.4 Added Traceables in R21-11](#page-263-0) . . . . . . . . . . . . . . . . . . 264 [B.3.5 Changed Traceables in R21-11](#page-265-0) . . . . . . . . . . . . . . . . . 266 [B.3.6 Deleted Traceables in R21-11](#page-270-0) . . . . . . . . . . . . . . . . . 271

Receiver

upper Communication Layers

E2E Communication Protection

**Lower Communication Layers**

**MCU Hardware**

<span id="page-10-0"></span>**1 Introduction and functional overview**

communication lines or other communication infrastructure.

munication layers (e.g. RTE, IOC, COM and network stacks).

ECU 1 ECU 2 Sender

> E2E Communication Protection

upper Communication Layers

**Lower Communication Layers**

**MCU Hardware**

munication having requirements up to ASIL D.

tines.

The concept of E2E communication protection assumes that safety-related [\[1\]](#page-14-3) data exchange shall be protected at runtime against the effects of faults on the communication link (see [Figure](#page-10-1) [1.1\)](#page-10-1). Faults detected between a sender and a receiver using E2E communication protection include systematic software faults, such as faults that are introduced on the lower communication layers of sender or receiver, and random hardware faults introduced by the MCU hardware, communication peripherals, transceivers,

Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), and systematic faults of the lower com-

> **Communication Infrastructure**

<span id="page-10-1"></span>**Figure 1.1: Overview of E2E communication protection between a sender and a receiver**

By using E2E communication protection mechanisms, faults in lower software and hardware layers can be detected and handled at runtime. The E2E Supervision provides mechanisms for E2E communication protection, adequate for safety-related com-

The algorithms of protection mechanisms are implemented in the E2E Supervision. The callers of the E2E Supervision are responsible for the correct usage of the E2E Supervision, in particular for providing correct parameters the E2E Supervision rou-

The E2E communication protection allows the following:

header layout and status evaluation on the receiver side.

The following routines for CRC calculation are specified:

• CRC32P4: CRC32 0xF4ACFB13 polynomial

• CRC8H2F: CRC8 0x2F polynomial

or intra-ECU bus stacks.

• CRC8: SAEJ1850

• CRC64: CRC-64-ECMA

lowing calculation methods are possible:

• CRC16

• CRC32

routines.

1. It protects the safety-related data to be sent by adding control data,

2. It verifies the safety-related data received using this control data, and

3. It provides the check result to the receiver, which then has to handle it sufficiently.

To provide the appropriate solution addressing flexibility and standardization, AUTOSAR specifies a set of flexible E2E profiles that implement an appropriate combination of E2E communication protection mechanisms. Each specified E2E profile has a fixed set of mechanisms, as well as configuration options to configure the protocol

The E2E Supervision can be invoked from communication middleware e.g. from Adaptive Platform's ara::com, Classic Platform's RTE. It can be also invoked in a nonstandardized way from other software, e.g. non-volatile memory managers, local IPCs,

Appropriate usage of the E2E Supervision to fulfill the specific safety requirements for communication depends on several aspects. The specified profiles are capable, to a high probability, of detecting a large variety of communication faults. However, the use of a specific E2E profile requires the user to demonstrate that the selected profile provides sufficient error detection capabilities for the considered use case (taking into account various contributing factors, such as hardware failure rates, bit error rates, number of nodes in the network, repetition rate of messages, the usage of a gateway, potential software faults on the communication channel), as well as appropriate reaction on detected faults (e.g. by revoking repeated messages, determining timed-out

communication or reacting on corrupt messages by initiating a safety reaction).

This specification specifies also the functionality, API and the configuration of the CRC

For all routines (CRC8, CRC8H2F, CRC16, CRC32, CRC32P4 and CRC64), the fol-

• Table based calculation: Fast execution, but larger code size (ROM table)

• Runtime calculation: Slower execution, but small code size (no ROM table)

• Hardware supported CRC calculation (device specific): Fast execution, less CPU

All routines are re-entrant and can be used by multiple applications at the same time. Hardware supported CRC calculation may be supported by some devices in the future.

13 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

time

<span id="page-13-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Communica-

Data ID An identifier that uniquely identifies the message / data element /

Source ID An identifier that uniquely identifies the source of the message /

ing the same method at a server).

data element / data (i.e., in case different sources produce the same message / data element / data – like different clients invok-

tion Management that are not included in the [\[2,](#page-14-4) AUTOSAR glossary].

data.

Loss A message was not received.

Repetition The same message was received more than once.

Insertion Unexpected information or an extra message was inserted.

Masquerade non-authentic information is accepted as authentic information

Incorrect addressing information is accepted from an incorrect sender or by an incor-

Asymmetric information Receivers do receive different information from the same sender.

Subset Information from a sender received by only a subset of the re-

FTTI Fault tolerant time interval, maximum time a fault can be active before a hazard occurs.

**Table 2.1: Acronyms and Abbreviations**

14 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Delay A message was received later than expected.

by a receiver.

rect receiver.

ceivers.

Blocking Blocking access to a communication channel.

Corruption A communication fault, which changes information.

<span id="page-14-0"></span>**3 Related documentation**

<span id="page-14-3"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-14-6"></span>[4] Specification of SW-C End-to-End Communication Protection Library

ITU-T Recommendation X.25 (1096) (Previously "CCITT Recommendation") SERIES X: DATA NETWORKS AND OPEN SYSTEM COMMUNICATION

Interface between Data Terminal Equipment (DTE) and Data Circuit-terminating Equipment (DCE) for terminals operating in the packet mode and connected to

Section 2.2.7.4 "Frame Check Sequence (FCS) field" and Appendix I "Examples

[http://www.itu.int/rec/dologin\\_pub.asp?lang=e&id=T-REC-X.](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

4. "32-Bit Cyclic Redundancy Codes for Internet Applications" [Koopman 2002]

lon University <https://users.ece.cmu.edu/~koopman/crc/>

5. Collection and evaluation of CRC polynomials by Philip Koopman, Carnegie Mel-

15 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

of data link layer transmitted bit patterns by the DCE and the DTE"

<span id="page-14-1"></span>**3.1 Input documents**

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

<span id="page-14-5"></span>[3] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

AUTOSAR\_SWS\_E2ELibrary

2. CCITT-FALSE 16-bit CRC. Refer to:

Public data networks - Interfaces

public data networks by dedicated circuit

[25-199610-I!!PDF-E&type=items](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

3. IEEE 802.3 Ethernet 32-bit CRC

<span id="page-14-2"></span>**3.2 Standards and Norms**

1. SAE-J1850 8-bit CRC

<span id="page-14-4"></span>[2] Glossary

<span id="page-15-0"></span>**4 Constraints and assumptions**

• Service oriented communication with events

<span id="page-15-3"></span>**4.1.2 Limitations in signal based communication**

It is also called sender/receiver communication.

• Signal based communication

• Signal to Service Translation

<span id="page-15-2"></span>**4.1.1 Limitations in general**

application at all.

error handling.

have the same layout.

detected.

tion. From E2E perspective the following types are distinguished:

• Service oriented communication in Client/Server architecture

ever, some limitations exist depending on the communication type.

E2E communication protection is limited depending on the used type of communica-

In general, the behavior of the E2E protection mechanisms should be the same. How-

• Communication errors which are detected at **lower layer** (e.g. by Ethernet FCS, IP header checksum, UDP checksum, SOME/IP header irregularities) will lead to **discarding the related message**. Thus, these messages might not reach the

• E2E communication protection is limited to periodic or semi-periodic data communication paradigm, where the receiver has any expectancy on the regular reception of data and in case of communication loss/timeout or error, it performs an

• If one of E2E functions to protect (sender) or to check (receiver) is not called periodically, then some communication failure modes (loss, delay) may not be

• If E2E protection is invoked at the level of data elements (e.g. from SW-Cs or from E2E Protection Wrapper) and 1:N communication model is used and the data elements are sent using more than one IPDU, then all these I-PDUs shall

• Currently AUTOSAR does not provide the functionality to describe and handle more than one layout for the same data element (e.g. within the RTE) by using different protection mechanisms depending on Intra-ECU and Inter-ECU communication. Thus, for a 1:N sender-receiver relationship the user of E2E-protection

16 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-15-1"></span>**4.1 Limitations**

is responsible to select one appropriate layout for the to be protected data elements. E.g. for a 1:N sender-receiver relationship the message layout can be used for the transmission of data elements protected by protection to receivers

• If a given sender-receiver communication is only intra-ECU (within microcontroller), then it is not defined within the configuration what the layout of the serialized Data shall be. On the other side, as the communication is intra-ECU, on both sides the software is probably generated by the same RTE generator, so the decision on the layout can be specific to the generator. It is recommended to serialize the data to have the CRC at the profile-specific position of the CRC and the Counter at the profile-specific position of the Counter (like for inter-ECU

• Non-blocking characteristics of queued sender-receiver communication only is considered (blocking characteristic for queued communication is not supported).

It is also called event communication. (Note that here the name event is a bit confusing

• E2E communication protection is limited to periodic or semi-periodic data communication paradigm, where the receiver has any expectancy on the regular reception of data and in case of communication loss/timeout or error, it performs an

• If one of the E2E functions to protect (sender) or to check (receiver) data is not called periodically, then some communication failure modes (loss, delay) may not

<span id="page-16-1"></span>**4.1.4 Limitations in service oriented communication in Client/Server architec-**

• Communication between N clients and one dedicated server (N:1); this means, an E2E protected service is provided by exactly one server per system. In other words, if E2E protection is invoked at the level of data elements, then N:1 multiplicity, implicit communication, and remaining communication models (in particu-

The specified E2E communication protection for methods may not detect all communi-

17 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

• If method requests are not invoked periodically, then some communication failure modes (loss, delay) may not be detected for received requests at the server.

The specified E2E communication protection for methods is limited to

lar client-server model) are not supported.

as a periodic communication is required. This is taken from the SOME/IP event.)

<span id="page-16-0"></span>**4.1.3 Limitations in service oriented communication with events**

located within and without the ECU.

communication).

error handling.

be detected.

**ture**

cation failure modes:

• As the defined E2E protection mechanisms assume no a priori knowledge at the server about the client that is requesting data (N:1 communication), communication failure modes (repetition, insertion) which are client specific may not be detected for received requests at the server. In this case, additional measures need to be implemented at application level to address those non-detected failure modes and complete E2E protection or arguments are to be provided showing

The values of the following E2E parameters are defined by the standard and shall not

E2E Profiles 1, 2, 11 and 22 are not suggested to be used in Client-Server Communi-

Signal to service translation is limited to translation between sender/receiver and ser-

The E2E supervision is applicable for the realization of safety-related automotive systems implemented by various SW-Cs distributed across different ECUs in a vehicle, interacting via communication links. The Supervision may also be used for intra-ECU communication (e.g. between memory partitions, processes, OSes/VMs in the same

18 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

that these failure modes are not relevant for a particular project.

be changed.

• dataIdMode

• counterOffset

• dataIdNibbleOffset

<span id="page-17-0"></span>**4.1.5 Signal to Service Translation**

vice oriented communication with events.

<span id="page-17-1"></span>**4.2 Applicability to car domains**

microcontroller, between CPU cores or microcontrollers).

• crcOffset

• offset

cation.

[\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [\[PRS\\_E2E\\_UC\\_00317\]](#page-237-2)

[\[PRS\\_E2E\\_00012\]](#page-31-4) [\[PRS\\_E2E\\_00075\]](#page-79-3) [\[PRS\\_E2E\\_00076\]](#page-79-4) [\[PRS\\_E2E\\_00085\]](#page-80-0) [\[PRS\\_E2E\\_00117\]](#page-104-3) [\[PRS\\_E2E\\_00118\]](#page-104-4) [\[PRS\\_E2E\\_00119\]](#page-103-3) [\[PRS\\_E2E\\_00120\]](#page-103-4) [\[PRS\\_E2E\\_00121\]](#page-103-5) [\[PRS\\_E2E\\_00122\]](#page-104-5) [\[PRS\\_E2E\\_00123\]](#page-103-6) [\[PRS\\_E2E\\_00124\]](#page-104-6) [\[PRS\\_E2E\\_00125\]](#page-107-2) [\[PRS\\_E2E\\_00126\]](#page-104-7) [\[PRS\\_E2E\\_00127\]](#page-105-0) [\[PRS\\_E2E\\_00128\]](#page-103-7) [\[PRS\\_E2E\\_00129\]](#page-103-8) [\[PRS\\_E2E\\_00130\]](#page-105-1) [\[PRS\\_E2E\\_00132\]](#page-106-1) [\[PRS\\_E2E\\_00133\]](#page-106-2) [\[PRS\\_E2E\\_00134\]](#page-107-3) [\[PRS\\_E2E\\_00135\]](#page-113-0) [\[PRS\\_E2E\\_00136\]](#page-113-1) [\[PRS\\_E2E\\_00137\]](#page-113-2)

<span id="page-18-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

shall fulfill ISO 26262

different E2E profiles

19 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-18-2"></span>**[RS\_E2E\_08527]** Implementation of E2E protocol

<span id="page-18-1"></span>**[RS\_E2E\_08528]** E2E protocol shall provide

[\[PRS\\_E2E\\_00138\]](#page-113-3) [\[PRS\\_E2E\\_00139\]](#page-114-0) [\[PRS\\_E2E\\_00140\]](#page-114-1) [\[PRS\\_E2E\\_00141\]](#page-114-2) [\[PRS\\_E2E\\_00142\]](#page-114-3) [\[PRS\\_E2E\\_00143\]](#page-114-4) [\[PRS\\_E2E\\_00145\]](#page-114-5) [\[PRS\\_E2E\\_00146\]](#page-114-6) [\[PRS\\_E2E\\_00147\]](#page-114-7) [\[PRS\\_E2E\\_00148\]](#page-115-0) [\[PRS\\_E2E\\_00149\]](#page-115-1) [\[PRS\\_E2E\\_00150\]](#page-115-2) [\[PRS\\_E2E\\_00151\]](#page-116-2) [\[PRS\\_E2E\\_00163\]](#page-80-1) [\[PRS\\_E2E\\_00169\]](#page-80-2) [\[PRS\\_E2E\\_00190\]](#page-81-1) [\[PRS\\_E2E\\_00195\]](#page-83-2) [\[PRS\\_E2E\\_00196\]](#page-90-2) [\[PRS\\_E2E\\_00298\]](#page-114-8) [\[PRS\\_E2E\\_00299\]](#page-115-3) [\[PRS\\_E2E\\_00300\]](#page-116-3) [\[PRS\\_E2E\\_00301\]](#page-116-4) [\[PRS\\_E2E\\_00306\]](#page-80-3) [\[PRS\\_E2E\\_00400\]](#page-126-4) [\[PRS\\_E2E\\_00420\]](#page-137-4) [\[PRS\\_E2E\\_00508\]](#page-156-4) [\[PRS\\_E2E\\_00526\]](#page-174-4) [\[PRS\\_E2E\\_00540\]](#page-153-1) [\[PRS\\_E2E\\_00541\]](#page-154-1) [\[PRS\\_E2E\\_00588\]](#page-97-1) [\[PRS\\_E2E\\_00589\]](#page-117-2) [\[PRS\\_E2E\\_00591\]](#page-132-2) [\[PRS\\_E2E\\_00592\]](#page-143-4) [\[PRS\\_E2E\\_00594\]](#page-168-4) [\[PRS\\_E2E\\_00595\]](#page-185-4) [\[PRS\\_E2E\\_00596\]](#page-217-2) [\[PRS\\_E2E\\_00597\]](#page-217-3) [\[PRS\\_E2E\\_00598\]](#page-218-0) [\[PRS\\_E2E\\_00599\]](#page-218-1) [\[PRS\\_E2E\\_00600\]](#page-219-0) [\[PRS\\_E2E\\_00601\]](#page-219-1) [\[PRS\\_E2E\\_00602\]](#page-220-0) [\[PRS\\_E2E\\_00603\]](#page-220-1) [\[PRS\\_E2E\\_00604\]](#page-221-0) [\[PRS\\_E2E\\_00605\]](#page-221-1) [\[PRS\\_E2E\\_00608\]](#page-87-1) [\[PRS\\_E2E\\_00609\]](#page-87-2) [\[PRS\\_E2E\\_00610\]](#page-87-3)

**Requirement Description Satisfied by**

[\[PRS\\_E2E\\_00611\]](#page-87-4) [\[PRS\\_E2E\\_00612\]](#page-88-0) [\[PRS\\_E2E\\_00613\]](#page-106-3) [\[PRS\\_E2E\\_00614\]](#page-107-4) [\[PRS\\_E2E\\_00641\]](#page-218-2) [\[PRS\\_E2E\\_00644\]](#page-96-3) [\[PRS\\_E2E\\_00645\]](#page-96-4) [\[PRS\\_E2E\\_00646\]](#page-98-1) [\[PRS\\_E2E\\_00647\]](#page-116-5) [\[PRS\\_E2E\\_00648\]](#page-117-3) [\[PRS\\_E2E\\_00651\]](#page-122-1) [\[PRS\\_E2E\\_00652\]](#page-131-2) [\[PRS\\_E2E\\_00653\]](#page-132-3) [\[PRS\\_E2E\\_00654\]](#page-133-2) [\[PRS\\_E2E\\_00655\]](#page-143-5) [\[PRS\\_E2E\\_00656\]](#page-143-6) [\[PRS\\_E2E\\_00657\]](#page-144-1) [\[PRS\\_E2E\\_00660\]](#page-147-1) [\[PRS\\_E2E\\_00661\]](#page-168-5) [\[PRS\\_E2E\\_00662\]](#page-168-6) [\[PRS\\_E2E\\_00663\]](#page-169-1) [\[PRS\\_E2E\\_00664\]](#page-185-5) [\[PRS\\_E2E\\_00665\]](#page-185-6) [\[PRS\\_E2E\\_00666\]](#page-186-1) [\[PRS\\_E2E\\_00667\]](#page-119-2) [\[PRS\\_E2E\\_00668\]](#page-216-2) [\[PRS\\_E2E\\_00669\]](#page-216-3) [\[PRS\\_E2E\\_00670\]](#page-219-2) [\[PRS\\_E2E\\_00673\]](#page-31-5) [\[PRS\\_E2E\\_00677\]](#page-223-2) [\[PRS\\_E2E\\_00706\]](#page-150-2) [\[PRS\\_E2E\\_00735\]](#page-190-2) [\[PRS\\_E2E\\_00738\]](#page-221-2) [\[PRS\\_E2E\\_00739\]](#page-31-6) [\[PRS\\_E2E\\_00743\]](#page-31-7) [\[PRS\\_E2E\\_00826\]](#page-221-3) [\[PRS\\_E2E\\_00827\]](#page-222-0) [\[PRS\\_E2E\\_00850\]](#page-220-2) [\[PRS\\_E2E\\_00851\]](#page-197-2) [\[PRS\\_E2E\\_00852\]](#page-193-1) [\[PRS\\_E2E\\_01154\]](#page-202-2) [\[PRS\\_E2E\\_01159\]](#page-51-3) [\[PRS\\_E2E\\_01160\]](#page-51-4) [\[PRS\\_E2E\\_01161\]](#page-52-3) [\[PRS\\_E2E\\_01162\]](#page-52-4) [\[PRS\\_E2E\\_01163\]](#page-52-5) [\[PRS\\_E2E\\_01164\]](#page-52-6) [\[PRS\\_E2E\\_01165\]](#page-52-7)

**Requirement Description Satisfied by**

[\[PRS\\_E2E\\_01166\]](#page-52-8) [\[PRS\\_E2E\\_01199\]](#page-76-4) [\[PRS\\_E2E\\_01200\]](#page-76-5) [\[PRS\\_E2E\\_01201\]](#page-76-6) [\[PRS\\_E2E\\_01202\]](#page-206-1) [\[PRS\\_E2E\\_01203\]](#page-52-9) [\[PRS\\_E2E\\_01206\]](#page-35-3) [\[PRS\\_E2E\\_01250\]](#page-48-4) [\[PRS\\_E2E\\_01251\]](#page-48-5) [\[PRS\\_E2E\\_01252\]](#page-48-6)

[\[PRS\\_E2E\\_CONSTR\\_03176\]](#page-227-2) [\[PRS\\_E2E\\_CONSTR\\_03177\]](#page-227-3) [\[PRS\\_E2E\\_CONSTR\\_03178\]](#page-228-0) [\[PRS\\_E2E\\_CONSTR\\_03179\]](#page-228-1) [\[PRS\\_E2E\\_CONSTR\\_03180\]](#page-228-2) [\[PRS\\_E2E\\_CONSTR\\_03181\]](#page-228-3) [\[PRS\\_E2E\\_CONSTR\\_06300\]](#page-230-3) [\[PRS\\_E2E\\_CONSTR\\_06301\]](#page-227-4) [\[PRS\\_E2E\\_CONSTR\\_06302\]](#page-227-5) [\[PRS\\_E2E\\_CONSTR\\_06303\]](#page-230-4) [\[PRS\\_E2E\\_UC\\_00051\]](#page-231-1) [\[PRS\\_E2E\\_UC\\_00055\]](#page-235-3) [\[PRS\\_E2E\\_UC\\_00061\]](#page-231-2) [\[PRS\\_E2E\\_UC\\_00062\]](#page-233-2) [\[PRS\\_E2E\\_UC\\_00063\]](#page-233-3) [\[PRS\\_E2E\\_UC\\_00071\]](#page-235-4) [\[PRS\\_E2E\\_UC\\_00072\]](#page-236-0) [\[PRS\\_E2E\\_UC\\_00073\]](#page-236-1) [\[PRS\\_E2E\\_UC\\_00170\]](#page-232-1) [\[PRS\\_E2E\\_UC\\_00171\]](#page-233-4) [\[PRS\\_E2E\\_UC\\_00173\]](#page-234-2) [\[PRS\\_E2E\\_UC\\_00235\]](#page-230-5) [\[PRS\\_E2E\\_UC\\_00308\]](#page-237-3) [\[PRS\\_E2E\\_UC\\_00316\]](#page-232-2) [\[PRS\\_E2E\\_UC\\_00320\]](#page-233-5) [\[PRS\\_E2E\\_UC\\_00325\]](#page-230-6) [\[PRS\\_E2E\\_UC\\_00351\]](#page-231-3) [\[PRS\\_E2E\\_UC\\_00466\]](#page-231-4)

[\[PRS\\_E2E\\_00070\]](#page-81-2) [\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [\[PRS\\_E2E\\_00707\]](#page-188-2) [\[PRS\\_E2E\\_00736\]](#page-149-1) [\[PRS\\_E2E\\_00740\]](#page-191-1) [\[PRS\\_E2E\\_00783\]](#page-196-1) [\[PRS\\_E2E\\_01107\]](#page-200-2) [\[PRS\\_E2E\\_01155\]](#page-204-2)

**Requirement Description Satisfied by**

<span id="page-21-0"></span>**[RS\_E2E\_08529]** Each E2E profile shall use an

appropriate subset of specific protection mechanisms

[\[PRS\\_E2E\\_00196\]](#page-90-2) [\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [\[PRS\\_E2E\\_00707\]](#page-188-2) [\[PRS\\_E2E\\_00736\]](#page-149-1) [\[PRS\\_E2E\\_00740\]](#page-191-1) [\[PRS\\_E2E\\_00783\]](#page-196-1) [\[PRS\\_E2E\\_01107\]](#page-200-2) [\[PRS\\_E2E\\_01155\]](#page-204-2)

[\[PRS\\_E2E\\_00082\]](#page-82-0) [\[PRS\\_E2E\\_00125\]](#page-107-2) [\[PRS\\_E2E\\_00126\]](#page-104-7) [\[PRS\\_E2E\\_00134\]](#page-107-3) [\[PRS\\_E2E\\_00401\]](#page-126-5) [\[PRS\\_E2E\\_00421\]](#page-137-5) [\[PRS\\_E2E\\_00527\]](#page-174-5) [\[PRS\\_E2E\\_00613\]](#page-106-3) [\[PRS\\_E2E\\_01207\]](#page-35-4)

[\[PRS\\_E2E\\_00070\]](#page-81-2) [\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [\[PRS\\_E2E\\_00707\]](#page-188-2) [\[PRS\\_E2E\\_00736\]](#page-149-1) [\[PRS\\_E2E\\_00740\]](#page-191-1) [\[PRS\\_E2E\\_00783\]](#page-196-1) [\[PRS\\_E2E\\_01107\]](#page-200-2) [\[PRS\\_E2E\\_01155\]](#page-204-2)

[\[PRS\\_E2E\\_00318\]](#page-225-0) [\[PRS\\_E2E\\_00319\]](#page-225-1) [\[PRS\\_E2E\\_00320\]](#page-225-2) [\[PRS\\_E2E\\_00322\]](#page-223-3) [\[PRS\\_E2E\\_00323\]](#page-224-1) [\[PRS\\_E2E\\_00324\]](#page-226-1) [\[PRS\\_E2E\\_00677\]](#page-223-2) [\[PRS\\_E2E\\_00678\]](#page-224-2) [\[PRS\\_E2E\\_00828\]](#page-224-3) [\[PRS\\_E2E\\_UC\\_00321\]](#page-223-4)

**Requirement Description Satisfied by**

and its behavior

routines of CRC library

be different than the CRC used by the underlying physical communication protocol

Check status to the application

23 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

set of protection mechanisms

<span id="page-22-1"></span>**[RS\_E2E\_08530]** Each E2E profile shall define a

<span id="page-22-0"></span>**[RS\_E2E\_08531]** E2E Library shall call the CRC

<span id="page-22-2"></span>**[RS\_E2E\_08533]** CRC used in a E2E profile shall

<span id="page-22-3"></span>**[RS\_E2E\_08534]** E2E protocol shall provide E2E

[\[PRS\\_E2E\\_00646\]](#page-98-1) [\[PRS\\_E2E\\_00648\]](#page-117-3) [\[PRS\\_E2E\\_00651\]](#page-122-1) [\[PRS\\_E2E\\_00654\]](#page-133-2) [\[PRS\\_E2E\\_00657\]](#page-144-1) [\[PRS\\_E2E\\_00660\]](#page-147-1) [\[PRS\\_E2E\\_00663\]](#page-169-1) [\[PRS\\_E2E\\_00666\]](#page-186-1) [\[PRS\\_E2E\\_00706\]](#page-150-2) [\[PRS\\_E2E\\_00735\]](#page-190-2) [\[PRS\\_E2E\\_00851\]](#page-197-2) [\[PRS\\_E2E\\_00852\]](#page-193-1)

[\[PRS\\_E2E\\_00345\]](#page-210-1) [\[PRS\\_E2E\\_00354\]](#page-210-2) [\[PRS\\_E2E\\_00375\]](#page-214-0) [\[PRS\\_E2E\\_00397\]](#page-125-3) [\[PRS\\_E2E\\_00399\]](#page-126-6) [\[PRS\\_E2E\\_00400\]](#page-126-4) [\[PRS\\_E2E\\_00401\]](#page-126-5) [\[PRS\\_E2E\\_00403\]](#page-127-0) [\[PRS\\_E2E\\_00404\]](#page-127-1) [\[PRS\\_E2E\\_00405\]](#page-127-2) [\[PRS\\_E2E\\_00406\]](#page-128-1) [\[PRS\\_E2E\\_00407\]](#page-128-2) [\[PRS\\_E2E\\_00409\]](#page-128-3) [\[PRS\\_E2E\\_00411\]](#page-131-3) [\[PRS\\_E2E\\_00412\]](#page-131-4) [\[PRS\\_E2E\\_00413\]](#page-131-5) [\[PRS\\_E2E\\_00414\]](#page-131-6) [\[PRS\\_E2E\\_00416\]](#page-131-7) [\[PRS\\_E2E\\_00417\]](#page-136-2) [\[PRS\\_E2E\\_00419\]](#page-136-3) [\[PRS\\_E2E\\_00420\]](#page-137-4) [\[PRS\\_E2E\\_00421\]](#page-137-5) [\[PRS\\_E2E\\_00423\]](#page-138-0) [\[PRS\\_E2E\\_00424\]](#page-138-1)

**Requirement Description Satisfied by**

data elements

of invalid/corrupted received

for inter-ECU communication of short to large data shall be

24 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-23-1"></span>**[RS\_E2E\_08537]** SW-Cs shall tolerate a number

<span id="page-23-0"></span>**[RS\_E2E\_08539]** An E2E protection mechanism

provided

[\[PRS\\_E2E\\_00425\]](#page-138-2) [\[PRS\\_E2E\\_00426\]](#page-138-3) [\[PRS\\_E2E\\_00427\]](#page-139-1) [\[PRS\\_E2E\\_00428\]](#page-139-2) [\[PRS\\_E2E\\_00429\]](#page-139-3) [\[PRS\\_E2E\\_00430\]](#page-142-0) [\[PRS\\_E2E\\_00431\]](#page-142-1) [\[PRS\\_E2E\\_00432\]](#page-142-2) [\[PRS\\_E2E\\_00433\]](#page-142-3) [\[PRS\\_E2E\\_00434\]](#page-142-4) [\[PRS\\_E2E\\_00436\]](#page-142-5) [\[PRS\\_E2E\\_00466\]](#page-212-1) [\[PRS\\_E2E\\_00467\]](#page-215-0) [\[PRS\\_E2E\\_00469\]](#page-127-3) [\[PRS\\_E2E\\_00470\]](#page-138-4) [\[PRS\\_E2E\\_00504\]](#page-155-1) [\[PRS\\_E2E\\_00505\]](#page-156-5) [\[PRS\\_E2E\\_00506\]](#page-156-6) [\[PRS\\_E2E\\_00507\]](#page-155-2) [\[PRS\\_E2E\\_00508\]](#page-156-4) [\[PRS\\_E2E\\_00509\]](#page-157-0) [\[PRS\\_E2E\\_00510\]](#page-157-1) [\[PRS\\_E2E\\_00511\]](#page-158-0) [\[PRS\\_E2E\\_00512\]](#page-158-1) [\[PRS\\_E2E\\_00513\]](#page-159-0) [\[PRS\\_E2E\\_00514\]](#page-159-1) [\[PRS\\_E2E\\_00515\]](#page-160-1) [\[PRS\\_E2E\\_00516\]](#page-164-0) [\[PRS\\_E2E\\_00517\]](#page-165-0) [\[PRS\\_E2E\\_00518\]](#page-166-0) [\[PRS\\_E2E\\_00519\]](#page-166-1) [\[PRS\\_E2E\\_00521\]](#page-167-0) [\[PRS\\_E2E\\_00523\]](#page-173-2) [\[PRS\\_E2E\\_00524\]](#page-173-3) [\[PRS\\_E2E\\_00525\]](#page-173-4) [\[PRS\\_E2E\\_00526\]](#page-174-4) [\[PRS\\_E2E\\_00527\]](#page-174-5) [\[PRS\\_E2E\\_00528\]](#page-175-0) [\[PRS\\_E2E\\_00529\]](#page-175-1) [\[PRS\\_E2E\\_00530\]](#page-176-0) [\[PRS\\_E2E\\_00531\]](#page-176-1) [\[PRS\\_E2E\\_00532\]](#page-176-2) [\[PRS\\_E2E\\_00533\]](#page-177-1) [\[PRS\\_E2E\\_00534\]](#page-181-0) [\[PRS\\_E2E\\_00535\]](#page-182-0) [\[PRS\\_E2E\\_00536\]](#page-182-1) [\[PRS\\_E2E\\_00537\]](#page-183-0) [\[PRS\\_E2E\\_00539\]](#page-184-0)

**Requirement Description Satisfied by**

[\[PRS\\_E2E\\_00582\]](#page-165-1) [\[PRS\\_E2E\\_00583\]](#page-155-3) [\[PRS\\_E2E\\_00607\]](#page-215-1) [\[PRS\\_E2E\\_00619\]](#page-129-0) [\[PRS\\_E2E\\_00620\]](#page-129-1) [\[PRS\\_E2E\\_00621\]](#page-130-2) [\[PRS\\_E2E\\_00622\]](#page-139-4) [\[PRS\\_E2E\\_00623\]](#page-140-0) [\[PRS\\_E2E\\_00624\]](#page-140-1) [\[PRS\\_E2E\\_00625\]](#page-141-2) [\[PRS\\_E2E\\_00630\]](#page-160-2) [\[PRS\\_E2E\\_00631\]](#page-161-0) [\[PRS\\_E2E\\_00632\]](#page-162-0) [\[PRS\\_E2E\\_00633\]](#page-162-1) [\[PRS\\_E2E\\_00634\]](#page-163-1) [\[PRS\\_E2E\\_00635\]](#page-177-2) [\[PRS\\_E2E\\_00636\]](#page-178-0) [\[PRS\\_E2E\\_00637\]](#page-179-0) [\[PRS\\_E2E\\_00638\]](#page-180-2) [\[PRS\\_E2E\\_00639\]](#page-128-4) [\[PRS\\_E2E\\_00640\]](#page-82-1) [\[PRS\\_E2E\\_00654\]](#page-133-2) [\[PRS\\_E2E\\_00675\]](#page-209-2) [\[PRS\\_E2E\\_00676\]](#page-209-3) [\[PRS\\_E2E\\_01156\]](#page-50-1) [\[PRS\\_E2E\\_01157\]](#page-51-5) [\[PRS\\_E2E\\_01159\]](#page-51-3) [\[PRS\\_E2E\\_01161\]](#page-52-3) [\[PRS\\_E2E\\_01162\]](#page-52-4) [\[PRS\\_E2E\\_01163\]](#page-52-5) [\[PRS\\_E2E\\_01164\]](#page-52-6) [\[PRS\\_E2E\\_01165\]](#page-52-7) [\[PRS\\_E2E\\_01166\]](#page-52-8) [\[PRS\\_E2E\\_01167\]](#page-52-10) [\[PRS\\_E2E\\_01169\]](#page-54-0) [\[PRS\\_E2E\\_01170\]](#page-55-0) [\[PRS\\_E2E\\_01171\]](#page-55-1) [\[PRS\\_E2E\\_01172\]](#page-56-0) [\[PRS\\_E2E\\_01173\]](#page-56-1) [\[PRS\\_E2E\\_01174\]](#page-56-2) [\[PRS\\_E2E\\_01175\]](#page-57-0) [\[PRS\\_E2E\\_01176\]](#page-57-1) [\[PRS\\_E2E\\_01177\]](#page-57-2) [\[PRS\\_E2E\\_01178\]](#page-58-0) [\[PRS\\_E2E\\_01179\]](#page-58-1) [\[PRS\\_E2E\\_01180\]](#page-59-1) [\[PRS\\_E2E\\_01181\]](#page-59-2) [\[PRS\\_E2E\\_01182\]](#page-61-0)

**Requirement Description Satisfied by**

[\[PRS\\_E2E\\_01183\]](#page-62-0) [\[PRS\\_E2E\\_01184\]](#page-63-2) [\[PRS\\_E2E\\_01185\]](#page-64-0) [\[PRS\\_E2E\\_01186\]](#page-65-0) [\[PRS\\_E2E\\_01187\]](#page-66-0) [\[PRS\\_E2E\\_01188\]](#page-66-1) [\[PRS\\_E2E\\_01189\]](#page-67-0) [\[PRS\\_E2E\\_01190\]](#page-67-1) [\[PRS\\_E2E\\_01191\]](#page-68-0) [\[PRS\\_E2E\\_01192\]](#page-68-1) [\[PRS\\_E2E\\_01193\]](#page-69-0) [\[PRS\\_E2E\\_01194\]](#page-70-0) [\[PRS\\_E2E\\_01195\]](#page-71-1) [\[PRS\\_E2E\\_01196\]](#page-73-0) [\[PRS\\_E2E\\_01197\]](#page-74-0) [\[PRS\\_E2E\\_01198\]](#page-75-0) [\[PRS\\_E2E\\_01203\]](#page-52-9) [\[PRS\\_E2E\\_01205\]](#page-34-2) [\[PRS\\_E2E\\_01206\]](#page-35-3) [\[PRS\\_E2E\\_01209\]](#page-36-3) [\[PRS\\_E2E\\_01210\]](#page-37-0) [\[PRS\\_E2E\\_01211\]](#page-37-1) [\[PRS\\_E2E\\_01212\]](#page-38-0) [\[PRS\\_E2E\\_01213\]](#page-38-1) [\[PRS\\_E2E\\_01214\]](#page-38-2) [\[PRS\\_E2E\\_01215\]](#page-38-3) [\[PRS\\_E2E\\_01216\]](#page-39-0) [\[PRS\\_E2E\\_01217\]](#page-40-1) [\[PRS\\_E2E\\_01218\]](#page-40-2) [\[PRS\\_E2E\\_01219\]](#page-42-0) [\[PRS\\_E2E\\_01220\]](#page-42-1) [\[PRS\\_E2E\\_01221\]](#page-44-0) [\[PRS\\_E2E\\_01222\]](#page-45-0) [\[PRS\\_E2E\\_01223\]](#page-45-1) [\[PRS\\_E2E\\_01224\]](#page-46-0) [\[PRS\\_E2E\\_01225\]](#page-46-1) [\[PRS\\_E2E\\_01226\]](#page-47-0) [\[PRS\\_E2E\\_01227\]](#page-47-1) [\[PRS\\_E2E\\_01228\]](#page-41-0) [\[PRS\\_E2E\\_UC\\_00236\]](#page-232-3) [\[PRS\\_E2E\\_UC\\_00463\]](#page-126-7) [\[PRS\\_E2E\\_UC\\_00464\]](#page-136-4) [\[PRS\\_E2E\\_UC\\_01158\]](#page-51-6) [\[PRS\\_E2E\\_UC\\_01168\]](#page-52-11) [\[PRS\\_E2E\\_UC\\_01204\]](#page-35-5)

[\[PRS\\_E2E\\_UC\\_00238\]](#page-229-2) [\[PRS\\_E2E\\_UC\\_00239\]](#page-229-3) [\[PRS\\_E2E\\_USE\\_00741\]](#page-229-4)

[\[PRS\\_E2E\\_UC\\_00238\]](#page-229-2) [\[PRS\\_E2E\\_UC\\_00239\]](#page-229-3) [\[PRS\\_E2E\\_UC\\_00606\]](#page-230-7)

**Requirement Description Satisfied by**

<span id="page-26-0"></span>**[RS\_E2E\_08540]** E2E protocol shall support

<span id="page-26-1"></span>**[RS\_E2E\_08541]** E2E protocol shall support

protected periodic/mixed periodic communication

protected non-periodic

27 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

communication

[\[PRS\\_E2E\\_00324\]](#page-226-1)

[\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2)

[\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2)

[\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2)

[\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2)

[\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2)

[\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [\[PRS\\_E2E\\_00678\]](#page-224-2)

**Requirement Description Satisfied by**

dynamic restart of communication peers

variable length of transmitted

timeout detection mechanism

detection mechanism for

detection mechanism for masquerade or incorrect

detection mechanism for repetition, insertion or incorrect

overall state to the application

28 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

sequence of data

corrupted data

addressing

<span id="page-27-6"></span>**[RS\_E2E\_08542]** E2E protocol shall support

<span id="page-27-0"></span>**[RS\_E2E\_08543]** E2E protocol shall support

<span id="page-27-1"></span>**[RS\_E2E\_08544]** E2E protocol shall provide a

<span id="page-27-2"></span>**[RS\_E2E\_08545]** E2E protocol shall provide a

<span id="page-27-3"></span>**[RS\_E2E\_08546]** E2E protocol shall provide a

<span id="page-27-4"></span>**[RS\_E2E\_08547]** E2E protocol shall provide a

<span id="page-27-5"></span>**[RS\_E2E\_08548]** E2E protocol shall provide E2E

data

[\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [\[PRS\\_E2E\\_00736\]](#page-149-1)

[\[PRS\\_E2E\\_00372\]](#page-121-2)

**Requirement Description Satisfied by**

unique Profile ID

Supervision shall provide at least one of the E2E Profiles

29 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-28-0"></span>**[RS\_E2E\_08549]** Each E2E profile shall have a

<span id="page-28-1"></span>**[RS\_E2E\_08550]** The implementation of the E2E

<span id="page-29-0"></span>**6 Functional specification**

[chapter](#page-10-0) [1.](#page-10-0)

configuration parameters.

This chapter contains the specification of the internal functional behavior of the E2E supervision, this includes how the layout of the E2E-Header is defined, how the E2E-Header is created and how the E2E-Header is evaluated, and how the E2E-Statemachine is defined. For general introduction of the E2E supervision, see

Use case items like [PRS\_E2E\_UC\_xxx] represent general hints on how to use the

An important aspect of a communication protection mechanism is its standardization and its flexibility for different purposes. This is resolved by having a set of E2E Profiles, that define a combination of protection mechanisms, a message format, and a set of

Moreover, some E2E Profiles have standard E2E variants. An E2E variant is simply a set of configuration options to be used with a given E2E Profile. For example, in E2E Profile 1, the positions of CRC and counter are configurable. The E2E variant 1A

• Sender: addition of control fields like CRC or counter to the transmitted data;

**Figure 6.1: Safety protocol concept (with exemplary location of the E2E header)**

Each E2E Profile has a specific set of control fields with a specific functional behavior

30 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

and with specific properties for the detection of communication faults.

• Receiver: evaluation of the control fields from the received data, calculation of control fields (e.g. CRC calculation on the received data), comparison of calcu-

E2E protocol. However, they should not be read as requirements or limitation.

<span id="page-29-1"></span>**6.1 Overview of communication protection**

requires that CRC starts at bit 0 and counter starts at bit 8.

lated control fields with an expected/received content.

E2E communication protection works as follows:

<span id="page-30-0"></span>**6.2 Overview of E2E Profiles**

protecting against the faults considered in the fault model.

checked at receiver side for correct incrementation;

1. A CRC, provided by CRC Supervision;

communication protection for methods

(a) Receiver communication timeout.

(b) Sender acknowledgement timeout.

(only with usage of CRC Supervision).

E2E Profiles provided by E2E Supervision.

FD, FlexRay, LIN, Ethernet.

these mechanisms are defined as E2E communication profiles.

E2E communication protection for methods

several ECUs);

8. Timeout detection:

The E2E Profiles provide a consistent set of data protection mechanisms, designed to

Each E2E Profile provides an alternative way to protect the communication, by means of different algorithms. However, E2E Profiles have similar interfaces and behavior.

2. A Sequence Counter incremented at every transmission request, the value is

3. An Alive Counter incremented at every transmission request, the value checked at the receiver side if it changes at all, but correct incrementation is not checked;

4. A specific ID for every port data element sent over a port or a specific ID for every message-group (global to system, where the system may contain potentially

5. A specific ID for every source (e.g., client) of a data element or message group

6. A message type distinguishing between requests and responses in case of E2E

7. A message result distinguishing between normal and error responses in case of

Depending on the used communication and network stack, appropriate subsets of

Some of the above mechanisms are implemented in RTE, COM, and/or communication stacks. However, to reduce or avoid an allocation of safety requirements to these modules, they are not considered: E2E Supervision provides all mechanisms internally

The E2E Profiles can be used for both inter and intra ECU communication. The E2E Profiles were specified for specific communication infrastructure, such as CAN, CAN

Depending on the system, the user selects which E2E Profile is to be used, from the

31 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Each E2E Profile uses a subset of the following data protection mechanisms:

<span id="page-31-0"></span>**6.2.1 Error detection**

document.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-31-8"></span>[Table](#page-31-8) [6.1\)](#page-31-8).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

specific sections.

<span id="page-31-1"></span>**6.2.2 Common Types of E2E Profiles**

<span id="page-31-2"></span>**6.2.2.1 Profile Xm Message Type Enumeration**

<span id="page-31-3"></span>**6.2.2.2 Profile Xm Message Result Enumeration**

<span id="page-31-10"></span>lowing enumeration values (see [Table](#page-31-10) [6.3\)](#page-31-10).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

lowing enumeration values (see [Table](#page-31-9) [6.2\)](#page-31-9).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-31-9"></span>**Name Value Description**

<span id="page-31-4"></span>**[PRS\_E2E\_00012]** dThe internal Supervision mechanisms error detection and reporting shall be implemented according to the pre-defined E2E Profiles specified in this

<span id="page-31-5"></span>**[PRS\_E2E\_00673]** dThe AUTOSAR E2E-Protocol uses the following error codes: (see

**Table 6.1: Error Codes**

Some E2E profile make use of common data types which are shared among the different profiles. – Those shared types are introduced in this section instead of the profile

<span id="page-31-6"></span>**[PRS\_E2E\_00739]** dThe MessageType argument of the E2E\_PXXmProtect, E2E\_PXXmForward, and E2E\_PXXmCheck functions shall be set to one of the fol-

STD\_MESSAGETYPE\_REQUEST 0 The type of the message is a request mes-

STD\_MESSAGETYPE\_RESPONSE 1 The type of the message is a response

**Table 6.2: E2E Profile Xm Message Type Enumeration**

<span id="page-31-7"></span>**[PRS\_E2E\_00743]** dThe MessageResult argument of the E2E\_PXXmProtect, E2E\_PXXmForward, and E2E\_PXXmCheck functions shall be set to one of the fol-

32 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

server.

the client.

sage which is sent from the client to the

message which is sent from the server to

At least one pointer parameter is a NULL pointer E2E\_E\_INPUTERR\_NULL At least one input parameter is erroneous, e.g. out of range E2E\_E\_INPUTERR\_WRONG

**Type or error or status Related code**

Function completed successfully E2E\_E\_OK

sage is a normal (i.e., a non erroneus) result. This value is also used for the request messages, where the value of this

message is an error (i.e., an erroneus) re-

field is fixed to this value.

**Name Value Description**

<span id="page-32-0"></span>**6.2.3 General Functionality of an E2E-Profile**

shall be replicated on the outgoing side.

are mirrored in the returned E2E-States.

<span id="page-32-1"></span>**6.2.3.1 Functionality of the Counter**

b. the data is repeated

previously received data, the following is detected:

States over a longer period.

1. Repetition:

tion,

1. Protect

2. Forward

3. Check

Each E2E-Profile provides the following 3 functionalities:

STD\_MESSAGERESULT\_OK 0 The type of the result in the response mes-

STD\_MESSAGERESULT\_ERROR 1 The type of the result int the response

**Table 6.3: E2E Profile Xm Message Result Enumeration**

The 'protect' functionality, simply called the 'protect function' creates the E2E-Header

The 'forward' functionality, simply called the 'forward function', is similar to the protect function and creates the header for the data to be transmitted but allows the additional replication of a received E2E-State. The main use-case for this function is Signal-Service-Translation where e.g. a E2E-protected signal is received, and the E2E-Status

The 'check' functionality, simply called the 'check function', evaluates the E2E-Header of the received message and checks for occurred communication faults. These faults

In addition to the single E2E-Profiles a E2E-Statemachine evaluates the returned E2E-

On the receiver side, by evaluating the counter of received data against the counter of

33 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

a. no new data has arrived since last invocation of E2E Supervision check func-

and therefore protects the data to be sent over a communication medium.

sult.

2. OK:

some data lost),

sequence counter check.

following document sections.

<span id="page-33-0"></span>**6.2.3.2 Timeout detection**

<span id="page-33-1"></span>**6.2.3.3 Cyclic Redundancy Check**

the transmission of a message.

of undetected corrupted data.

undetected corrupted data.

a. counter is incremented by one (i.e. no data lost),

receiver can detect loss of communication and timeouts.

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The previously mentioned mechanisms (e.g. for Profile 5: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is running independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == FALSE means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_PXXSTATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions represent an unavailability of valid data that was updated since the previous cycle.

The Cyclic Redundancy Check, short CRC, is used to determine if bits flipped during

In contrast to errors indicated based on the evaluation of the counter - CRC-errors are unlikely to be a ,false alarm' (e.g. when using a good CRC-polynomial a detected CRCerror indicates that a data corruption occurred). Considering this fact, it is implausible that a stream of data without any detected CRC-errors contains a significant number

Due to this, a more stringent reaction upon CRC-errors is adequate. After detection of the first CRC-error on the subsequent data stream may contain a significant number of

The maximum number of CRC-errors a receiver tolerates shall be limited, because the probability of receiving more than one undetected erroneous, within its error detection

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

and qualification time interval, messages cannot be neglected. A wrong CRC indicates,

The fault tolerance designed into the receiver (see UC\_E2E\_00170) may be exceeded

This chapter contains the part of the specification for E2E profiles that is used in more than one profile specification. The behavior of E2E profiles is described independently of a specific profile. Text and figures use placeholder like "XX" which are replaced by a profile-specific value or text. All profile-specific content, including these placeholders, is defined in the corresponding profile-specific sub-chapter. This chapter does not apply to method profiles. This chapter does only apply to profiles where the fields of DataID and Length are part of the profile header. The E2E mechanisms can detect the

that the integrity of the communication channel is affected.

<span id="page-34-0"></span>**6.3 Specification of E2E Profiles - Generalized Part**

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

**Table 6.4: Detectable communication faults**

In E2E Profiles the counter is initialized, incremented, reset and checked by E2E profile.

<span id="page-34-2"></span>**[PRS\_E2E\_01205]** dIn E2E Profiles, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value, then it shall restart with 0 for the next send request. The maximum value of the

35 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

The counter is not manipulated or used by the caller of the E2E Supervision.

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

<span id="page-34-1"></span>**6.3.1 Counter**

subset of the receivers

Masquerading Data ID, CRC

as a possible consequence.

following faults or effects of faults:

counter depends on the size of the counter It is 0xFF (8bit counter), 0xFF'FF (16bit

The unique Data IDs are to verify the identity of each transmitted safety-related data

<span id="page-35-5"></span>**[PRS\_E2E\_UC\_01204]** dIn E2E profiles, the Data IDs should be globally unique within the network of communicating system (made of several ECUs each sending different

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

E2E Profiles use CRC of different length depending on the length of the message to

<span id="page-35-3"></span>**[PRS\_E2E\_01206]** dE2E Profiles shall use the CRC functions listed in chapters [section](#page-121-0) [6.7,](#page-121-0) [section](#page-145-1) [6.10,](#page-145-1) [section](#page-149-0) [6.11,](#page-149-0) [section](#page-188-1) [6.14,](#page-188-1) for calculating the CRC.c*[\(RS\\_-](#page-18-1)*

Note: The Crc\_CalculateCRC32P4() is different from the 32 bit CRCs used by FlexRay, CAN and TCP/IP. It is also provided by different software modules (FlexRay, CAN and TCP/IP stack CRCs/checksums are provided by hardware support in Communication

<span id="page-35-4"></span>**[PRS\_E2E\_01207]** dThe CRC shall be calculated over the entire E2E header (exclud-

36 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Controllers or by communication stack software, but not by CRC Supervision).

includes user data + E2E Header (CRC + Counter + Length + DataID).

ensure a high detection rate and high Hamming Distance.

ing the CRC bytes) and over the user data.c*[\(RS\\_E2E\\_08531\)](#page-22-0)*

counter) or 0xFF'FF'FF'FF (32 bit).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-35-0"></span>**6.3.2 Data ID**

data).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

checked by E2E Supervision using Data ID.

element.

ID.

<span id="page-35-1"></span>**6.3.3 Length**

<span id="page-35-2"></span>**6.3.4 CRC**

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-36-0"></span>**6.3.5 Timeout detection**

<span id="page-36-1"></span>**6.3.6 Creation of E2E-Header**

shown in [Figure](#page-36-4) [6.2.](#page-36-4)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

-- 

return

E2E\_E\_INPUTERR\_NULL

<span id="page-36-2"></span>**6.3.6.1 E2E\_PXXProtect()**

grams in this section.

The previously mentioned mechanisms (CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The function E2E\_PXXProtect() performs the steps as specified by the following dia-

<span id="page-36-3"></span>**[PRS\_E2E\_01209]** dThe function E2E\_PXXProtect() shall have the overall behavior as

Verify inputs of the protect function

> [input ok]

Compute offset

Write DataID

Compute CRC

Write CRC

Increment Counter

<span id="page-36-4"></span>return E2E\_E\_OK

**Figure 6.2: Behaviour of E2E\_PXXProtect()**

37 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Write Counter

Write Length

Length)

E2E\_PXXProtect(Config, State, Data,

[wrong input]

return

E2E\_E\_INPUTERR\_WRONG

receiver can detect loss of communication and timeouts.

 

 

 

> [null input]

 

 

 

 

 

> wrong input

[FALSE]

(Length >= Config->MinDataLength/8) && (Length <= Config-

-- 

<span id="page-37-0"></span>**[PRS\_E2E\_01210]** dThe step "Verify inputs of the protect function" in

input ok

**Figure 6.3: E2E\_PXXProtect() step "Verify inputs of the protect function"**

<span id="page-37-1"></span>**[PRS\_E2E\_01211]** dThe step "Compute offset" in E2E\_PXXProtect(), E2E\_PXXForward() and E2E\_PXXCheck() shall behave as shown in [Figure](#page-37-3) [6.4.](#page-37-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 E2E\_PXXSourceCheck()

<span id="page-37-3"></span>**Figure 6.4: E2E\_PXXProtect(), E2E\_PXXForward() and E2E\_PXXCheck() step "Compute**

38 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Offset = Config->Offset / 8

-

 - 

--

 - ! -

 -

 

 

 

[TRUE]

[TRUE]

>MaxDataLength/8)

E2E\_PXXProtect() shall behave as shown in [Figure](#page-37-2) [6.3.](#page-37-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

(Config != NULL) && (State != NULL) &&

(Data != NULL)

E2E\_PXXProtect()

[FALSE]

<span id="page-37-2"></span>null input

**offset"**

E2E\_PXXProtect()

E2E\_PXXForward()

<span id="page-38-0"></span>**[PRS\_E2E\_01212]** dThe step "Write Length" in E2E\_PXXProtect() and E2E\_PXXForward() shall behave as shown in [Figure](#page-38-4) [6.5.](#page-38-4)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> --

 

  %

#! 

<span id="page-38-4"></span>**Figure 6.5: E2E\_PXXProtect() and E2E\_PXXForward() step "Write Length"**

<span id="page-38-1"></span>**[PRS\_E2E\_01213]** dThe step "Write Counter" in E2E\_PXXProtect() shall behave as shown in [Figure](#page-38-5) [6.6.](#page-38-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

 

 

 & --

Copy parameter State->Counter to bytstring Data in Big Endian order.

 

 

  \$ 

(\*  (

 --

 (\* ) --

   (

 ) --

!" # \$% 

 )

&

!"

 

 

 

 --

%' & --

> --

 

 

\$ 
  %

 

 

! 

( )

 

 

 

"

 & --

%'

 

Copy parameter Length to bytestring Data in Big Endian order.

E2E\_PXXProtect()

E2E\_PXXForward()

E2E\_PXXProtect()

 

&' ( )' 

--

--   & 

!"#\$ ,

E2E\_PXXProtect()

!"# 

 --

\* 
 

<span id="page-38-5"></span> <sup>+</sup> --

!"#\$ %

!"# <sup>+</sup>

Copy parameter Config->DataID to bytestring Data in Big Endian order.

 <sup>+</sup>

**Figure 6.6: E2E\_PXXProtect() step "Write Counter"**

<span id="page-38-2"></span>**[PRS\_E2E\_01214]** dThe step "Write DataID" in E2E\_PXXProtect() shall behave as shown in [Figure](#page-38-6) [6.7.](#page-38-6)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> --

 

<span id="page-38-6"></span> + **Figure 6.7: E2E\_PXXProtect() step "Write DataID"**

<span id="page-38-3"></span>**[PRS\_E2E\_01215]** dThe step "Compute CRC" in E2E\_PXXProtect(), E2E\_PXXForward() and in E2E\_PXXCheck()

39 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

'% 

--

()  \* +++ () -

1 - 1

shall behave as shown in [Figure](#page-39-1) [6.8.](#page-39-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

/ -

-

<span id="page-39-1"></span>**Figure 6.8: E2E\_PXXProtect(), E2E\_PXXCheck() and E2E\_PXXForward() step "Compute**

<span id="page-39-0"></span>**[PRS\_E2E\_01216]** dThe step "Write CRC" in E2E\_PXXProtect() and E2E\_PXXForward() shall behave as shown in [Figure](#page-39-2) [6.9.](#page-39-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> --

" 

--

--

<span id="page-39-2"></span>**Figure 6.9: E2E\_PXXProtect() and E2E\_PXXForward() step "Write CRC"**

40 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

Copy variable CRC to bytestring Data in Big Endian order

0 -

 , 1

3)341 1 \*-

1

1,6

 

 !

\$& %

 %

#   \$

 

 

\$&  \$

' (

 

 --

> % --

 1

- -

%% -1-

-6 1 1
-

> -

-

  --

 &'

, --

 !

.

 

%%/"7"/.36

& 1 -

-

 &'

 --

 

1  -

 

 3)3

 " # 

\$%%#&

 

 

()

/"&3

1 2

 3)3 51 \*0 -<sup>0</sup>

 -1
-

 # \$ %%#& \$ %%"38! " " <sup>4</sup> \*# \$ %%#& \$ %%"38,

1

0 2

Offset + PXXCRC\_POS + PXXCRC\_LEN < Length

ComputedCRC = PXXCALCULATE\_CRC

E2E\_PXXProtect()

E2E\_PXXForward()

[true]

ComputedCRC = PXXCALCULATE\_CRC

26 E2E\_PXXCheck()

E2E\_PXXProtect()

[false]

**CRC"**

<span id="page-40-1"></span>**[PRS\_E2E\_01217]** dThe step "Increment Counter" in E2E\_PXXProtect() and E2E\_PXXForward() shall behave as shown in [Figure](#page-40-3) [6.10.](#page-40-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-40-3"></span>**Figure 6.10: E2E\_PXXProtect() and E2E\_PXXForward() step "Increment Counter"**

The E2E\_PXXForward() function of an E2E profile is called by a SW-C to protect its application data and to forward an received E2E status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_PXXProtect(). The function E2E\_PXXForward() performs the steps as specified by the following diagrams

<span id="page-40-2"></span>**[PRS\_E2E\_01218]** dThe function E2E\_PXXForward() shall have the overall behavior

41 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Counter++

- 

 -

-

 

 -  -

 

 

 

E2E\_PXXProtect()

E2E\_PXXForward()

<span id="page-40-0"></span>**6.3.6.2 E2E\_PXXForward()**

as shown in [Figure](#page-41-1) [6.11.](#page-41-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

in this section.

 

Write DataID

Write Length

Write Counter

Protect\_Compute CRC

Write CRC

Verify inputs of the protect function

E2E\_PXXForward(Config, State, Data,

Length, ForwardStatus)

[null input]

 !! "#

Compute offset

return E2E\_E\_OK

**Figure 6.11: Behaviour of E2E\_PXXForward()**

<span id="page-41-0"></span>**[PRS\_E2E\_01228]** dThe step "Verify inputs of the forward function" in

42 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_PXXForward() shall behave as shown in [Figure](#page-42-2) [6.12.](#page-42-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Increment Counter

return

Following steps are described in section [6.3.6.1](#page-36-2)

• "Write Length" see [\[PRS\\_E2E\\_01212\]](#page-38-0)

• "Write CRC" see [\[PRS\\_E2E\\_01216\]](#page-39-0)

• "Compute CRC" see [\[PRS\\_E2E\\_01215\]](#page-38-3)

• "Increment Counter" see [\[PRS\\_E2E\\_01217\]](#page-40-1)

• "Compute Offset" see [\[PRS\\_E2E\\_01211\]](#page-37-1)

<span id="page-41-1"></span>E2E\_E\_INPUTERR\_NULL

return

-

[wrong input]

 - 

E2E\_E\_INPUTERR\_WRONG

 

 

> wrong input

[FALSE]

- 

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8) && ForwardStatus != E2E\_P\_NONEWDATA

E2E\_PXXForward() -

<span id="page-42-2"></span>null input

shown in [Figure](#page-42-3) [6.13.](#page-42-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

State->Counter - -

shown in [Figure](#page-43-2) [6.14.](#page-43-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

[TRUE]

 

&' ( !-

% /

.

 

--

E2E\_PXXForward()

ForwardStatus == E2E\_P\_REPEATED [FALSE]

input ok

**Figure 6.12: E2E\_PXXForward() step "Verify inputs of the forward function"**

<span id="page-42-0"></span>**[PRS\_E2E\_01219]** dThe step "Write Counter" in E2E\_PXXForward() shall behave as

-- 

ForwardStatus == E2E\_P\_WRONGSEQUENCE

State->Counter = State->Counter + Config->MaxDeltaCounter

[TRUE] [FALSE]

Copy parameter State->Counter to bytestring Data in Big Endian order

<span id="page-42-3"></span>**Figure 6.13: E2E\_PXXForward() step "Write Counter"**

<span id="page-42-1"></span>**[PRS\_E2E\_01220]** dThe step "Write DataID" in E2E\_PXXForward() shall behave as

43 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 . 

!"#\$ %

[FALSE]

.(  

   

> 

)' 

--

--

% &' (

> &

!"#\$ ,

!"# 

 

 

 

 

 --

\*  

 <sup>+</sup> --

!"#\$

!"# <sup>+</sup>

 <sup>+</sup>

[TRUE]

[TRUE]

Copy parameter Config->DataID to bytestring Data in Big Endian order.

- 

 

ForwardStatus == E2E\_P\_ERROR

E2E\_PXXForward() -

Copy parameter Config->DataID + 1 to bytestring Data in Big Endian order.

> --

') ( --

 
  '

<span id="page-43-2"></span> ( --

! " #\$ 

 (

**Figure 6.14: E2E\_PXXForward() step "Write DataID"**

The function E2E\_PXXCheck() performs the actions as specified by the following dia-

44 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

%

!

[TRUE] [FALSE]

 

grams in this section and according to diagram [Figure](#page-44-1) [6.15.](#page-44-1)

  # 

')  '

 

\*

<span id="page-43-0"></span>**6.3.7 Evaluation of the E2E-Header**

<span id="page-43-1"></span>**6.3.7.1 E2E\_PXXCheck()**

&\$ 

--

E2E\_PXXCheck(Config, State, Data,

input]

NewDataAvailable ==

Length)

TRUE

Read DataID

Read CRC

Compute CRC

Do checks

<span id="page-44-1"></span>return E2E\_E\_OK

**Figure 6.15: Behaviour of E2E\_PXXCheck()**

45 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

return

Following steps are described in section [6.3.6.1](#page-36-2)

• "Compute Offset" see [\[PRS\\_E2E\\_01211\]](#page-37-1)

• "Compute CRC" see [\[PRS\\_E2E\\_01215\]](#page-38-3)

-- 

 

[null

 

E2E\_E\_INPUTERR\_NULL

return

E2E\_E\_INPUTERR\_WRONG

Read Length

Compute offset

[TRUE]

Verify inputs of the check function

> [input ok]

input] [FALSE] [wrong

Read Counter

<span id="page-44-0"></span>**[PRS\_E2E\_01221]** dThe function E2E\_PXXCheck() shall have the overall behavior as shown in [Figure](#page-44-1) [6.15.](#page-44-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> wrong input

[FALSE]

[FALSE]

<span id="page-45-0"></span>**[PRS\_E2E\_01222]** dThe step "Verify inputs of the check function" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-45-2) [6.16.](#page-45-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> NewDataAvailable = FALSE

> > [TRUE]

 

&''& 

-   - (

- - 

-- 

 

  -

-

- --

 -

> - --

 "\$ " -

E2E\_PXXCheck() '' -

 % &

 -

! " -

 

<span id="page-45-3"></span>#  "\$ #

 - !- ( ! -

#

**Figure 6.17: E2E\_PXXCheck() step "Read Length"**

46 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

!

 "#  \$%

[FALSE]

 

 

- -

 -

 

 

 

 -

 

- - 

- -

 

(Config != NULL) && (State !=

(Data != NULL && Length != 0) || (Data == NULL &&

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

 

Length == 0)

NULL)

Data != NULL

E2E\_PXXCheck()

[FALSE]

null input input ok

<span id="page-45-2"></span>**Figure 6.16: E2E\_PXXCheck() step 'Verify inputs of the check function"**

<span id="page-45-1"></span>**[PRS\_E2E\_01223]** dThe step "Read Length" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-45-3) [6.17.](#page-45-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Copy length value from bytestring Data to local variable ReceivedLength in Big Endian order.

NewDataAvailable = TRUE

[TRUE]

[TRUE]

[TRUE]

<span id="page-46-0"></span>**[PRS\_E2E\_01224]** dThe step "Read Counter" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-46-2) [6.18.](#page-46-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> 

E2E\_PXXCheck() -

 --

> --

 

  ! % 

 ( --

 --

<span id="page-46-3"></span>') ( --

!" 

\* +

**Figure 6.19: E2E\_PXXCheck() step "Read DataID"**

47 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

&   '

#

 ( --

') 

 & 

( ' --

 

E2E\_PXXCheck()

 

\$" 

'

% !

\$" 

-- - 

!" 

<span id="page-46-2"></span>) \*

 

%  

#

 ' --

( 

**Figure 6.18: E2E\_PXXCheck() step "Read Counter"**

<span id="page-46-1"></span>**[PRS\_E2E\_01225]** dThe step "Read DataID" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-46-3) [6.19.](#page-46-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Copy counter from bytestring Data to local variable ReceivedCounter in Big Endian order.

 '

Copy DataID from bytestring Data to local variable ReceivedDataID in Big Endian order.

<span id="page-47-0"></span>**[PRS\_E2E\_01226]** dThe step "Read CRC" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-47-2) [6.20.](#page-47-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_PXXCheck()

\$ --

 

 --

#% \$ --

 ! 

E2E\_PXXCheck()

State->Status = E2E\_PXXSTATUS\_NONEWDATA -- 

 

State->Status = E2E\_PXXSTATUS\_ERROR

-- 

> State->Status = E2E\_PXXSTATUS\_REPEATED

> > State->Status = E2E\_PXXSTATUS\_OKSOMELOST

<span id="page-47-3"></span>**Figure 6.21: E2E\_PXXCheck() step "Do Checks"**

48 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Status = E2E\_PXXSTATUS\_WRONGSEQUENCE

[FALSE]

[FALSE]

[FALSE]

[FALSE]

& '

"   #

<span id="page-47-2"></span> \$ --

#%  #

**Figure 6.20: E2E\_PXXCheck() step "Read CRC"**

<span id="page-47-1"></span>**[PRS\_E2E\_01227]** dThe step "Do Checks" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-47-3) [6.21.](#page-47-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

!

!

 

[FALSE]

[FALSE]

 

 

 

> Copy CRC from bytestring Data to local variable ReceivedCRC in Big Endian order.

> > ReceivedCRC == ComputedCRC

NewDataAvailable == TRUE

ReceivedDataID == Config- >DataID ReceivedLength == Length

(DeltaCounter <= Config- >MaxDeltaCounter) && (DeltaCounter

> 

--

!" # \$ % 

 &'(

%

 ( 

 

 

%# 

 

>=0)

Compute local variable DeltaCounter: ReceivedCounter - State->Counter

[TRUE]

[TRUE]

[TRUE]

[TRUE]

[TRUE]

State->Status = E2E\_PXXSTATUS\_OK

[TRUE]

[TRUE]

[FALSE]

State->Counter = ReceivedCounter

DeltaCounter > 0

DeltaCounter == 1

Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_PXXProtect() is called, it increments the counter up to the maximum value (0xFF for 8 bit counter, 0xFF'FF for a 16 bit counter and 0xFF'FF'FF'FF for a 32 bit counter). After the maximum value is reached, the next value is 0x0. The over-

flow is not reported to the caller.

cycle, determined by the Check function.

were successful (including counter check,

which was incremented by 1).

<span id="page-48-0"></span>**6.3.8 Profile Data Types**

<span id="page-48-1"></span>**6.3.8.1 Profile Protect State Type**

<span id="page-48-2"></span>**6.3.8.2 Profile Check Status Type**

defined in (see [Table](#page-48-8) [6.6\)](#page-48-8).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-48-3"></span>**6.3.8.3 Profile Check Status Enumeration**

<span id="page-48-9"></span>**Name State**

<span id="page-48-8"></span>**Name Type Description**

<span id="page-48-4"></span>**[PRS\_E2E\_01250]** dThe E2E\_PXXProtect and E2E\_PXXForward functions 'state'

Counter Unsigned Integer Counter to be used for protecting the next

**Table 6.5: E2E Profile Protect State Type**

<span id="page-48-5"></span>**[PRS\_E2E\_01251]** dThe E2E\_PXXCheck functions 'State' shall have the members

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

**Table 6.6: E2E Profile XX Check State Type**

<span id="page-48-6"></span>**[PRS\_E2E\_01252]** dThe E2E\_PXXCheck functions 'State->Status' enumeration type shall consist the following enumeration values (see [Table](#page-48-9) [6.7\)](#page-48-9).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

**Type**

E2E\_PXXSTATUS\_OK OK The checks of the Data in this cycle

49 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Description**

shall have the members defined in (see [Table](#page-48-7) [6.5\)](#page-48-7).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-48-7"></span>**Name Type Description**

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_PXXSTATUS\_REPEATED.

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

wrong Data ID).

configured delta).

lowed delta

tition.

E2E\_PXXSTATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_PXXSTATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_PXXSTATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_PXXSTATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_PXXSTATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.7: E2E Profile Check Status Enumeration**

<span id="page-49-0"></span>**6.4 Specification of E2E Profiles for Methods - Generalized Part**

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Repetition of information Counter Loss of information Counter Delay of information Counter

Incorrect sequence of information Counter

the profile header.

This chapter contains the part of the specification for E2E profiles for methods that is used in more than one profile specification. The behavior of E2E profiles is described independently of a specific profile. Text and figures use placeholder like "XXm" which are replaced by a profile-specific value or text. All profile-specific content, including these placeholders, is defined in the corresponding profile-specific sub-chapter. This chapter applies to all method profiles where the fields of DataID and Length are part of

Insertion of information Data ID, Message type, Message Result,

Masquerading Data ID, Message type, Message Result,

Incorrect addressing Data ID, Message type, Message Result,

50 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Source ID

Source ID

Source ID, CRC

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

Corruption of information CRC

Blocking access to a communication channel Counter (loss or timeout)

**Table 6.8: Detectable communication faults using method profiles**

In E2E profiles for methods, the counter is initialized, incremented, reset and checked by the E2E profile. The counter is not manipulated or used by the caller of the E2E

<span id="page-50-1"></span>**[PRS\_E2E\_01156]** dIn E2E profiles for methods, the counter on the sender side shall be initialized with 0 for the first transmission request of a data element the counter and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF'FF for a 16bit counter, 0xFF'FF'FF'FF for a 32bit counter, 0xFF'FF'FF'FF' FF'FF'FF'FF for a 64bit counter), then it shall restart with 0 for

Note that the maximum counter value (0xFF'FF for a 16bit counter, 0xFF'FF'FF'FF for a 32bit counter, 0xFF'FF'FF'FF' FF'FF'FF'FF for a 64bit counter) is not reserved as a

In E2E profiles for methods, the following is detected on the receiver side by evaluating

a. no new data has arrived since last invocation of E2E supervision check func-

b. counter is incremented by more than one, but still within allowed limits (i.e.

Case 1 corresponds to the failed alive counter check, and case 2 correspond to suc-

The above requirements are specified in more details by the UML diagrams in the

51 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

the counter of received data against the counter of previously received data:

Asymmetric information sent from a sender to

Information from a sender received by only a

the next send request.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

special invalid value, but it is used as a normal counter value.

a. counter is incremented by one (i.e. no data lost),

multiple receivers

<span id="page-50-0"></span>**6.4.1 Counter**

supervision.

1. Repetition:

tion,

2. OK:

b. the data is repeated

some data lost),

cessful alive counter check.

following document sections.

subset of the receivers

The unique Data IDs are to verify the identity of each transmitted safety-related data

<span id="page-51-5"></span>**[PRS\_E2E\_01157]** dIn the E2E profiles for methods, the Data ID shall be explicitly transmitted, i.e. it shall be the part of the transmitted E2E header.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-51-6"></span>**[PRS\_E2E\_UC\_01158]** dIn the E2E profiles for methods, the Data IDs shall be globally unique within the network of communicating systems (made of several ECUs each

In case of usage of E2E supervision to protect data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is to be checked by E2E supervision using Data ID.

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

E2E profiles for methods uses a suitable CRC, to ensure a high detection rate and high

<span id="page-51-3"></span>**[PRS\_E2E\_01159]** dE2E profiles for methods shall use the function defined in PXXM-CALCULATE\_CRC of the SWS CRC supervision for calculating the CRC.c*[\(RS\\_E2E\\_-](#page-18-1)*

Note: The CRC used by E2E profiles for methods is different from the CRCs used by FlexRay, CAN and TCP/IP. It is also provided by different software modules (FlexRay, CAN and TCP/IP stack CRCs/checksums are provided by hardware support in Communication Controllers or by communication stack software, but not by CRC supervi-

<span id="page-51-4"></span>**[PRS\_E2E\_01160]** dIn E2E profiles for methods, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes) and over the user data.c*[\(RS\\_E2E\\_-](#page-18-1)*

52 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

includes user data + E2E Header (CRC + Counter + Length + DataID).

<span id="page-51-0"></span>**6.4.2 Data ID**

<span id="page-51-1"></span>**6.4.3 Length**

<span id="page-51-2"></span>**6.4.4 CRC**

sion).

*[08528\)](#page-18-1)*

Hamming Distance.

*[08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

sending different data).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

checked by E2E Supervision using Data ID.

element.

The Message Type field is used to distinguish request messages from response mes-

<span id="page-52-3"></span>**[PRS\_E2E\_01161]** dIn the E2E profiles for methods the Message Type field shall be explicitly transmitted, i.e. it shall be the part of the transmitted E2E header.c*[\(RS\\_E2E\\_-](#page-18-1)*

<span id="page-52-4"></span>**[PRS\_E2E\_01162]** dA Message Type field with a value of 0 indicates a request mes-

<span id="page-52-5"></span>**[PRS\_E2E\_01163]** dA Message Type field with a value of 1 indicates a response mes-

The Message Result field is used to distinguish normal response messages from error

<span id="page-52-9"></span>**[PRS\_E2E\_01203]** dIn the E2E profiles for methods the Message Result field shall be explicitly transmitted, i.e. it shall be the part of the transmitted E2E header.c*[\(RS\\_E2E\\_-](#page-18-1)*

<span id="page-52-6"></span>**[PRS\_E2E\_01164]** dA Message Result field with a value of 0 indicates a normal re-

<span id="page-52-7"></span>**[PRS\_E2E\_01165]** dA Message Result field with a value of 1 indicates an error re-

<span id="page-52-8"></span>**[PRS\_E2E\_01166]** dThe Message Result field shall be set to 0 for request messages (i.e., in case the Message Type field is set to 0).c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

The unique Source IDs are to verify the identity of the source of each transmitted safety-related data element. In case of method communication, the Source ID identifies

<span id="page-52-10"></span>**[PRS\_E2E\_01167]** dIn the E2E profiles for methods, the Source ID shall be explicitly transmitted, i.e. it shall be the part of the transmitted E2E header.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-52-11"></span>**[PRS\_E2E\_UC\_01168]** dIn the E2E profiles for methods, the Source IDs shall be globally unique within the network of communicating systems (made of several ECUs).c

53 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-52-0"></span>**6.4.5 Message Type**

*[08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-52-1"></span>**6.4.6 Message Result**

*[08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-52-2"></span>**6.4.7 Source ID**

*[\(RS\\_E2E\\_08539\)](#page-23-0)*

sages in method communication.

sage.c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

sage.c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

response messages in method communication.

sponse message.c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

sponse message.c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

the client which performs a method call.

<span id="page-53-0"></span>**6.4.8 Timeout detection**

<span id="page-53-1"></span>**6.4.9 Creation of the E2E header**

<span id="page-53-2"></span>**6.4.9.1 E2E\_PXXmProtect()**

grams in this section.

The previously mentioned mechanisms (CRC, Counter, Data ID, Length, Message Type, Message Result, and Source ID) enable to check the validity of received messages, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the

The function E2E\_PXXmProtect() performs the steps as specified by the following dia-

54 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

counter, the receiver can detect loss of communication and timeouts.

<span id="page-54-0"></span>**[PRS\_E2E\_01169]** dThe function E2E\_PXXmProtect() shall have the overall behavior as shown in [Figure](#page-54-1) [6.22.](#page-54-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Verify inputs of the protect function

> > [input ok]

Compute offset

Write DataID

Write SourceID

Compute CRC

Write Message Result

Write Message Type

Write CRC

Increment Counter

return

E2E\_E\_INPUTERR\_WRONG

<span id="page-54-1"></span>return E2E\_E\_OK

**Figure 6.22: Behavior of E2E\_PXXmProtect()**

55 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

return

--

 

 

> [null input]

 

E2E\_E\_INPUTERR\_NULL

Write Counter

Write Length

E2E\_PXXmProtect(Config, State, SourceID, MessageType, MessageResult, Data, Length)

> [wrong input]

(Length >= Config->MinDataLength/8) && (Length <= Config-

>MaxDataLength/8)

SourceID <= 0xFFFFFFF

[TRUE]

[TRUE]

[TRUE]

(MessageType >= 0) && (MessageType <= 1)

(MessageResult >= 0) && (MessageResult <= 1)

> wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

<span id="page-55-0"></span>**[PRS\_E2E\_01170]** dThe step "Verify inputs of the protect function" in E2E\_PXXmProtect() shall behave as shown in [Figure](#page-55-2) [6.23.](#page-55-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> input ok

Offset = Config->Offset / 8

-

 - 

 

[TRUE]

**Figure 6.23: E2E\_PXXmProtect() step "Verify inputs of the protect function"**

<span id="page-55-1"></span>**[PRS\_E2E\_01171]** dThe step "Compute offset" in E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-55-3) [6.24.](#page-55-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

**Figure 6.24: E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and**

56 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 - -

> -

-

[TRUE]

E2E\_PXXmProtect()

[FALSE]

<span id="page-55-2"></span>null input

E2E\_PXXmProtect()

E2E\_PXXmSinkCheck()

<span id="page-55-3"></span>E2E\_PXXmForward()

**E2E\_PXXmSinkCheck() step "Compute offset"**

E2E\_PXXmSourceCheck ()

(Data != NULL)

(Config != NULL) && (State != NULL) &&

--

 

 

> 

 

<span id="page-56-0"></span>**[PRS\_E2E\_01172]** dThe step "Write Length" in E2E\_PXXmProtect() and E2E\_PXXmForward() shall behave as shown in [Figure](#page-56-3) [6.25.](#page-56-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

Copy parameter Length to bytestring Data in Big Endian order.

Copy parameter State->Counter to bytstring Data in Big Endian order.

Copy parameter Config->DataID to bytestring Data in Big Endian order.

&(

**Figure 6.25: E2E\_PXXmProtect() and E2E\_PXXmForward() step "Write Length"**

<span id="page-56-1"></span>**[PRS\_E2E\_01173]** dThe step "Write Counter" in E2E\_PXXmProtect() shall behave as shown in [Figure](#page-56-4) [6.26.](#page-56-4)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

! "

) (

**Figure 6.26: E2E\_PXXmProtect() step "Write Counter"**

<span id="page-56-2"></span>**[PRS\_E2E\_01174]** dThe step "Write DataID" in E2E\_PXXmProtect() shall behave as shown in [Figure](#page-56-5) [6.27.](#page-56-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

!" #

)  \*

)+ \*

**Figure 6.27: E2E\_PXXmProtect() step "Write DataID"**

57 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

  (

E2E\_PXXmProtect()

--

 

 

 

 

!"

 &  ' --

) \*

 

E2E\_PXXmForward()

   -

#! \$ 

&  ' --

E2E\_PXXmProtect()

-

--

 

--

--

E2E\_PXXmProtect()

 

\$%& '% ( \$

--

--

#\$% &\$ #

)

) ! \*

--

 

 

 --

> <span id="page-56-5"></span> )  \* --

 

)+

!" ,

 

 

 

> 

  --

> '

<span id="page-56-4"></span>  ( --

> 

> >

 

 % 

<span id="page-56-3"></span>&( ' --

<span id="page-57-0"></span>**[PRS\_E2E\_01175]** dThe step "Write SourceID" in E2E\_PXXmProtect() shall behave as shown in [Figure](#page-57-3) [6.28.](#page-57-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

**Figure 6.28: E2E\_PXXmProtect() step "Write SourceID"**

<span id="page-57-1"></span>**[PRS\_E2E\_01176]** dThe step "Write Message Type" in E2E\_PXXmProtect() shall behave as shown in [Figure](#page-57-4) [6.29.](#page-57-4)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

> 

**Figure 6.29: E2E\_PXXmProtect() step "Write Message Type"**

<span id="page-57-2"></span>**[PRS\_E2E\_01177]** dThe step "Write Message Result" in E2E\_PXXmProtect() shall behave as shown in [Figure](#page-57-5) [6.30.](#page-57-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

 

 

 

Copy 28 bit SourceID to Data in Big Endian order.

Copy parameter MessageType to byte string Data in Big Endian order.

Copy parameter MessageID to Data in Big Endian order.

 

E2E\_PXXmProtect()

--

 

 

 

 !"# \$%   &  

 

--

E2E\_PXXmProtect()

--

E2E\_PXXmProtect()

 

 

 

!"#!\$

<span id="page-57-3"></span>  --

> --

 

<span id="page-57-4"></span> 

--

 

 

  --

 

<span id="page-57-5"></span> !" #\$%   &  

 

 

**Figure 6.30: E2E\_PXXmProtect() step "Write Message Result"**

58 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

 

 

> 

 

 

 

> 

!"#!\$ %

 

> 

()  \* +++ () -

1 - 1

<span id="page-58-0"></span>**[PRS\_E2E\_01178]** dThe step "Compute CRC" in E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-58-2) [6.31.](#page-58-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> - -

26

  -

-

%% 1  1 -

 &'

 1 1
-

, --

 !

.

 

%%7/"8"/.36

& 1 -

-

 &'

 --

 

1  -

 

6

 " # 

\$%%#&

 

 

()

/"&3

1 2

 3)3 51 \*0 -<sup>0</sup>

 -1
-

 # \$ %%#& \$ %%"39! " " <sup>4</sup> \*# \$ %%#& \$ %%"39,

1

0 2

Offset + PXXMCRC\_POS + PXXMCRC\_LEN < Length

/ -

-

<span id="page-58-2"></span>**Figure 6.31: E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and**

<span id="page-58-1"></span>**[PRS\_E2E\_01179]** dThe step "Write CRC"in E2E\_PXXmProtect() and E2E\_PXXmForward() shall behave as shown in [Figure](#page-58-3) [6.32.](#page-58-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

!"

**Figure 6.32: E2E\_PXXmProtect() and E2E\_PXXmForward() step "Write CRC"**

59 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

&  '

&( '

0 -

 , 1

3)341 1 \*-

1

1,6

Copy variable CRC to bytestring Data in Big Endian order

 1

ComputedCRC = PXXMCALCULATE\_CRC

--

 

  -

&(

#! \$ 

)\*

--

<span id="page-58-3"></span>-- -

 % 

 &  ' --

 

 

 

> 

**E2E\_PXXmSinkCheck() step "Compute CRC"**

E2E\_PXXmProtect()

E2E\_PXXmForward ()

[true]

ComputedCRC = PXXMCALCULATE\_CRC

E2E\_PXXmProtect()

E2E\_PXXmSinkCheck()

E2E\_PXXmForward()

[false]

E2E\_PXXmSourceCheck ()

> -

 

 

 

<span id="page-59-1"></span>**[PRS\_E2E\_01180]** dThe step "Increment Counter" in E2E\_PXXmProtect() and E2E\_PXXmForward() shall behave as shown in [Figure](#page-59-3) [6.33.](#page-59-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

State->Counter++

<span id="page-59-3"></span>**Figure 6.33: E2E\_PXXmProtect() and E2E\_PXXmForward() step "Increment Counter"**

The E2E\_PXXmForward() function of E2E profiles for methods is called by a SW-C to protect its application data and to forward a received E2E status for use cases like translation of signal-based to service-oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_PXXmProtect(). The function E2E\_PXXmForward() performs the steps as speci-

<span id="page-59-2"></span>**[PRS\_E2E\_01181] Draft** dThe function E2E\_PXXmForward() shall have the overall

60 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_PXXmProtect()

 

 -

 -

E2E\_PXXmForward()

<span id="page-59-0"></span>**6.4.9.2 E2E\_PXXmForward()**

fied by the following diagrams in this section.

behavior as shown in [Figure](#page-60-0) [6.34.](#page-60-0)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Write DataID

Protect\_Write Message Type

Write Length

Write Counter

Verify inputs of the forward function

E2E\_PXXmForward(Config, State, SourceID, MessageType, MessageResult, Data, Length,

> [null input]

CheckStatus)

 !! " #

Compute offset

-

[wrong input]

 - 

 

return E2E\_E\_OK

Increment Counter

**Figure 6.34: Behavior of E2E\_PXXmForward()**

61 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Protect\_Write CRC

Protect\_Compute CRC

Protect\_Write Message Result

Protect\_Write SourceID

return E2E\_E\_INPUTERR\_WRONG

<span id="page-60-0"></span>E2E\_E\_INPUTERR\_NULL

Following steps are described in section [6.4.9.1](#page-53-2)

• "Write Length" see [\[PRS\\_E2E\\_01172\]](#page-56-0)

• "Compute offset" see [\[PRS\\_E2E\\_01171\]](#page-55-1)

• "Write SourceID" see [\[PRS\\_E2E\\_01175\]](#page-57-0)

• "Compute CRC" see [\[PRS\\_E2E\\_01178\]](#page-58-0)

• "Increment Counter" see [\[PRS\\_E2E\\_01180\]](#page-59-1)

• "Write CRC" see [\[PRS\\_E2E\\_01179\]](#page-58-1)

• "Write Message Type" see [\[PRS\\_E2E\\_01176\]](#page-57-1)

• "Write Message Result" see [\[PRS\\_E2E\\_01177\]](#page-57-2)

return

--

 

 

> 

<span id="page-61-0"></span>**[PRS\_E2E\_01182] Draft** dThe step "Verify inputs of the forward function" in E2E\_PXXmForward() shall behave as shown in [Figure](#page-61-1) [6.35.](#page-61-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> (Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

> > [TRUE]

[TRUE]

[TRUE]

[TRUE]

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8) && ForwardStatus != E2E\_P\_NONEWDATA

> SourceID <= 0xFFFFFFF

> > (MessageType >= 0) && (MessageType <= 1)

(MessageResult >= 0) && (MessageResult <= 1)

**Figure 6.35: E2E\_PXXmForward() step "Verify inputs of the forward function"**

62 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-61-1"></span>null input

[FALSE]

E2E\_PXXmForward()

input ok

[TRUE]

wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

else

<span id="page-62-0"></span>**[PRS\_E2E\_01183] Draft** dThe step "Write Counter" in E2E\_PXXmForward() shall behave as shown in [Figure](#page-62-1) [6.36.](#page-62-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> [TRUE] [TRUE] [FALSE]

if ForwardStatus == E2E\_P\_REPEATED

" " #"! \$"-

! " \$"-

- 

" & '

<sup>+</sup> '

\*) # ( "! \$"" -


, + '

 ! -

%" ! !-

E2E\_PXXmForward()

State->Counter - -



 ()

+ '

<span id="page-62-1"></span>

 - .


, " --

**Figure 6.36: E2E\_PXXmForward() step "Write Counter"**

63 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

-

Copy State->Counter to Data in Big Endian order.

State->Counter = State- >Counter + Config->MaxDeltaCounter

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

<span id="page-63-2"></span>**[PRS\_E2E\_01184] Draft** dThe step "Write DataID" in E2E\_PXXmForward() shall behave as shown in [Figure](#page-63-3) [6.37.](#page-63-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> if ForwardStatus == E2E\_P\_ERROR

 

 

 

 

E2E\_PXXmForward()

 

!"# \$ %

--

--

<span id="page-63-0"></span>**6.4.10 Evaluation of the E2E Header**

<span id="page-63-1"></span>**6.4.10.1 E2E\_PXXmSourceCheck()**

E2E\_PXXmSinkCheck() for the server side.

specified by the following diagrams in this section.

 

> <span id="page-63-3"></span>  --

 

[TRUE] [FALSE]

**Figure 6.37: E2E\_PXXmForward() step "Write DataID"**

There are two check functions: E2E\_PXXmSourceCheck() for the client side and

The function E2E\_PXXmSourceCheck() for the client side performs the actions as

64 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

-- 

 

 

Copy parameter Config->DataID + 1 to bytestring Data in Big Endian order.

Copy parameter Config->DataID to bytestring Data in Big Endian order.

E2E\_PXXmSourceCheck(Config, State, SourceID, MessageType, MessageResult,

input]

Data, Length)

TRUE

NewDataAvailable ==

Read DataID

Read SourceID

Read Message Type

Read CRC

Read Message Result

Compute CRC

Do checks

return E2E\_E\_OK

**Figure 6.38: Behavior of E2E\_PXXmSourceCheck()**

65 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

return

--

 

 

> 

> > [null

<span id="page-64-1"></span>E2E\_E\_INPUTERR\_NULL

return

E2E\_E\_INPUTERR\_WRONG

Read Length

Compute offset

input] [wrong

[FALSE]

[TRUE]

Verify inputs of the check function

> [input ok]

Read Counter

<span id="page-64-0"></span>**[PRS\_E2E\_01185]** d"The function E2E\_PXXmSourceCheck() for the client side shall have the overall behavior as shown in [Figure](#page-64-1) [6.38.](#page-64-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

[FALSE]

<span id="page-65-0"></span>**[PRS\_E2E\_01186]** dThe step "Verify inputs of the function" in E2E\_PXXmSourceCheck() shall behave as shown in [Figure](#page-65-1) [6.39.](#page-65-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> NewDataAvailable = FALSE

> > [TRUE]

 

&''&  - - -

> 

( - 

 

> - -

-- 

 

  -

!

 "#  \$%

[FALSE]

 

 

- -

 -

 

 

 

 -

 

 - 

 - -

- - 

- -

 

(Config != NULL) && (State !=

(Data != NULL && Length != 0) || (Data == NULL &&

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

(MessageType >= 0) && (MessageType <=

(MessageResult >= 0) && (MessageResult <=

1)

[TRUE]

[TRUE]

[TRUE]

[TRUE]

[TRUE]

1)

 

Length == 0)

NULL)

Data != NULL

SourceID <= 0xFFFFFFF

E2E\_PXXmSourceCheck()

[FALSE]

<span id="page-65-1"></span>null input input ok

**Figure 6.39: E2E\_PXXmSourceCheck() step "Verify inputs of the check function"**

66 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

<span id="page-66-0"></span>**[PRS\_E2E\_01187]** dThe step "Read Length" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-66-2) [6.40.](#page-66-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> \$ %"\$#-

\$ %"\$#-

 -

---- 

E2E\_PXXmSourceCheck

E2E\_PXXmSinkCheck()

 - - -! "
-

E2E\_PXXmSourceCheck

E2E\_PXXmSinkCheck()

<span id="page-66-3"></span>--  - 

() ++

-\$-" "- -#-

--

&(

<span id="page-66-2"></span>) \*

() -

  --

&\$ # ' 

 ) ( --

 #"\$ %\$ \$ &##-

-

 

 

! " #\$%

  ( --

! \* +

)

**Figure 6.41: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Counter"**

67 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

#\$" \$-

\$ &##-

-

'

**Figure 6.40: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Length"**

<span id="page-66-1"></span>**[PRS\_E2E\_01188]** dThe step "Read Counter" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-66-3) [6.41.](#page-66-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

 

Copy counter from bytstring Data to local variable ReceivedCounter in Big Endian order.

  (

' &( '

Copy length value from bytestring Data to local variable ReceivedLength in Big Endian order.

<span id="page-67-0"></span>**[PRS\_E2E\_01189]** dThe step "Read DataID" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-67-2) [6.42.](#page-67-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> 

 

 

 

E2E\_PXXmSourceCheck

E2E\_PXXmSinkCheck()

E2E\_PXXmSourceCheck

() -

() -

-

 

 

  -

!" 
# \$

-

 

--

<span id="page-67-3"></span> 

 

 

<span id="page-67-2"></span>& --

-

 

%' & --

> 

 

 

 !  " --

 !  " --

#\$\$%&#'!\$ " (

#\$\$%&#'!\$

#\$\$%&#'!\$ **Figure 6.43: E2E\_PXXmSourceCheck() step "Read SourceID"**

68 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

( )

 %  & --

**Figure 6.42: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read DataID"**

<span id="page-67-1"></span>**[PRS\_E2E\_01190]** dThe step "Read SourceID" in E2E\_PXXmSourceCheck() shall behave as shown in [Figure](#page-67-3) [6.43.](#page-67-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> 

 

 

!  "

 

%'

 

 

 

 

> Copy DataID from bytestring Data to local variable ReceivedDataID in Big Endian order.

> > Copy MessageID from bytestring Data to output argument SourceID in Big Endian order.

% 

<span id="page-68-0"></span>**[PRS\_E2E\_01191]** dThe step "Read Message Type" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-68-2) [6.44.](#page-68-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

 

**Figure 6.44: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Message**

<span id="page-68-1"></span>**[PRS\_E2E\_01192]** dThe step "Read Message Result" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-68-3) [6.45.](#page-68-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 

 

 

 

Copy the 2 bit message type from bytestring Data to local variable ReceivedMessageType.

Copy the 2 bit message result from bytestring Data to local variable ReceivedMessageResult.

E2E\_PXXmSourceCheck ()

E2E\_PXXmSinkCheck()

E2E\_PXXmSourceCheck ()

E2E\_PXXmSinkCheck()

 

!

 

  --

" 

<span id="page-68-3"></span>##

**Type"**

**sult"**

-- 

 

 

 

! " 

  --

 #!

 

 

<span id="page-68-2"></span>

-- 

 

 

 

 

 

**Figure 6.45: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Message Re-**

69 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-69-0"></span>**[PRS\_E2E\_01193]** dThe step "Read CRC" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-69-1) [6.46.](#page-69-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> 

 

\$&

**Figure 6.46: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read CRC"**

70 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

\$  %

E2E\_PXXmSourceCheck ()

E2E\_PXXmSinkCheck()

  --

> \$& % --

"  # 

<span id="page-69-1"></span>-- --

 

 

!

' (

 

 \$  % --

 

 

 

 

Copy CRC from bytestring Data to local variable ReceivedCRC in Big Endian order.

ReceivedCRC == ComputedCRC

NewDataAvailable ==

>DataID

TRUE

[TRUE]

[TRUE]

[TRUE]

ReceivedDataID == Config-

ReceivedSourceID == SourceID

ReceivedMessageType == MessageType

ReceivedMessageResult == MessageResult

ReceivedLength == Length

(DeltaCounter <= Config- >MaxDeltaCounter) && (DeltaCounter

--

 

 

 " '% 

 

 ! " #\$% &  

  '

'

 

>=0)

Compute local variable DeltaCounter: ReceivedCounter - State->Counter

[TRUE]

[TRUE]

[TRUE]

[TRUE]

[TRUE]

[FALSE]

[FALSE]

[TRUE]

[FALSE]

State->Status = E2E\_PXXMSTATUS\_OK

[TRUE]

State->Counter = ReceivedCounter

DeltaCounter > 0

DeltaCounter == 1

<span id="page-70-0"></span>**[PRS\_E2E\_01194]** dThe step "Do Checks" in E2E\_PXXmSourceCheck() shall behave as shown in [Figure](#page-70-1) [6.47.](#page-70-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> 

> >

 

 

--

 

 

State->Status = E2E\_PXXMSTATUS\_ERROR

[FALSE]

[FALSE]

[FALSE]

E2E\_PXXmSourceCheck ()

State->Status = E2E\_PXXMSTATUS\_NONEWDATA

[FALSE]

[FALSE]

[FALSE]

State->Status = E2E\_PXXMSTATUS\_REPEATED

> State->Status = E2E\_PXXMSTATUS\_OKSOMELOST

<span id="page-70-1"></span>**Figure 6.47: E2E\_PXXmSourceCheck() step "Do Checks"**

71 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Status = E2E\_PXXMSTATUS\_WRONGSEQUENCE

[FALSE]

<span id="page-71-0"></span>**6.4.10.2 E2E\_PXXmSinkCheck()**

 

> 

--

 

ified by the following diagrams in this section.

return

<span id="page-71-2"></span>E2E\_E\_INPUTERR\_NULL

[null input]

The function E2E\_PXXmSinkCheck() for the server side performs the actions as spec-

<span id="page-71-1"></span>**[PRS\_E2E\_01195]** dThe function E2E\_PXXmSinkCheck() for the server side shall have the overall behavior as shown in [Figure](#page-71-2) [6.48.](#page-71-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Verify inputs of the check function

> > [input ok]

> > > NewDataAvailable ==

Data, Length)

E2E\_PXXmSinkCheck(Config, State, SourceID, MessageType, MessageResult,

TRUE

Read DataID

Read SourceID

Read Message Type

Read CRC

Read Message Result

Compute CRC

Do checks

return

E2E\_E\_INPUTERR\_WRONG

[wrong input]

return E2E\_E\_OK

**Figure 6.48: Behavior of E2E\_PXXmSinkCheck()**

72 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Read Length

Compute offset

[FALSE]

[TRUE]

Read Counter

Following steps are the same as for the client side and thus already described previ-

73 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

• "Read Length" see [\[PRS\\_E2E\\_01187\]](#page-66-0)

• "Read Counter" see [\[PRS\\_E2E\\_01188\]](#page-66-1)

• "Read DataID" see [\[PRS\\_E2E\\_01189\]](#page-67-0)

• "Read CRC" see [\[PRS\\_E2E\\_01193\]](#page-69-0)

• "Read Message Type" see [\[PRS\\_E2E\\_01191\]](#page-68-0)

• "Read Message Result" see [\[PRS\\_E2E\\_01192\]](#page-68-1)

• "Increment Counter" see [\[PRS\\_E2E\\_01180\]](#page-59-1)

ously

> wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

<span id="page-73-0"></span>**[PRS\_E2E\_01196]** dThe step "Verify inputs of the check function" in E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-73-1) [6.49.](#page-73-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> NewDataAvailable = FALSE

 

&''&  - - -

( - 

 

> - -

-- 

 

  -

!

 "#  \$%

[FALSE]

 

 

- -

 -

 

 

 

 -

 

 - 

 - -

- - 

- -

 

(Config != NULL) && (State !=

Length == 0)

NULL)

Data != NULL

(Data != NULL && Length != 0) || (Data == NULL &&

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

(MessageType >= 0) && (MessageType <=

(MessageResult >= 0) && (MessageResult <=

1)

[TRUE]

[TRUE]

[TRUE]

[TRUE]

[TRUE]

1)

 

E2E\_PXXmSinkCheck ()

[FALSE]

<span id="page-73-1"></span>null input input ok

**Figure 6.49: E2E\_PXXmSinkCheck() step 'Verify inputs of the check function"**

74 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

Copy MessageID from bytestring Data to local variable ReceivedSourceID in Big Endian order.

<span id="page-74-0"></span>**[PRS\_E2E\_01197]** dThe step "Read SourceID" in E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-74-1) [6.50.](#page-74-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> 

 

 

 

 !  " --

**Figure 6.50: E2E\_PXXmSinkCheck() step "Read SourceID"**

75 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

#\$\$%&#'!\$ "

 

-- 

E2E\_PXXmSinkCheck ()

 

!  " --

 

!  " --

(

 

#\$\$%&#'!\$

<span id="page-74-1"></span>#\$\$%&#'!\$

 

 

ReceivedCRC == ComputedCRC

NewDataAvailable ==

>DataID

TRUE

[TRUE]

[TRUE]

ReceivedDataID == Config-

ReceivedMessageType == MessageType

ReceivedMessageResult == MessageResult

ReceivedLength == Length

(DeltaCounter <= Config- >MaxDeltaCounter) && (DeltaCounter

> -

 -

 

> \$ -%!-" -

! --


 -! -

> !- " #

> >

% " -

>=0)

Compute local variable DeltaCounter: ReceivedCounter - State->Counter

[TRUE]

[TRUE]

[FALSE]

[TRUE]

[TRUE]

[TRUE]

[TRUE]

State->Status = E2E\_PXXMSTATUS\_OK

[TRUE]

State->Counter = ReceivedCounter

DeltaCounter > 0

DeltaCounter == 1

<span id="page-75-0"></span>**[PRS\_E2E\_01198]** dThe step "Do Checks" in E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-75-1) [6.51.](#page-75-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> \$ #-!

 \$!\$ - #-!

&& \$ !- -' -

%

 -\$

State->Status = E2E\_PXXMSTATUS\_ERROR

[FALSE]

[FALSE]

[FALSE]

[FALSE]

E2E\_PXXmSinkCheck ()

State->Status = E2E\_PXXMSTATUS\_NONEWDATA

[FALSE]

[FALSE]

State->Status = E2E\_PXXMSTATUS\_REPEATED

> State->Status = E2E\_PXXMSTATUS\_OKSOMELOST

<span id="page-75-1"></span>**Figure 6.51: E2E\_PXXmSinkCheck() step "Do Checks"**

76 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[FALSE]

[FALSE]

State->Status = E2E\_PXXMSTATUS\_WRONGSEQUENCE

next Data. The initial value is 0, which means that in the first cycle, counter is 0. Each time E2E\_PXXmProtect() is called, it increments the counter up to its maximum value (0xFF'FF for a 16 bit counter, 0xFF'FF'FF'FF for a 32 bit counter, 0xFF'FF'FF'FF' FF'FF'FF'FF for a 64 bit counter). After the maximum value is reached, the next value is 0x0. The overflow is not reported to the caller.

cycle, determined by the Check function.

were successful (including counter check,

which was incremented by 1).

<span id="page-76-0"></span>**6.4.11 Profile Data Types**

<span id="page-76-1"></span>**6.4.11.1 Profile XXm Protect State Type**

<span id="page-76-2"></span>**6.4.11.2 Profile XXm Check State Type**

<span id="page-76-4"></span>**[PRS\_E2E\_01199]** dThe E2E\_PXXmProtect() and E2E\_PXXmForward() functions'

Counter Unsigned Integer Counter to be used for protecting the

**Table 6.9: E2E Profile XXm Protect State Type**

<span id="page-76-5"></span>**[PRS\_E2E\_01200]** dThe E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() functions' "state" shall have the members defined in [Table](#page-76-8) [6.10.](#page-76-8)c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

**Table 6.10: E2E Profile XXm Check State Type**

<span id="page-76-6"></span>**[PRS\_E2E\_01201]** dThe step "Do Checks" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall set State->Status to one of the following enumeration

**Type**

E2E\_PXXMSTATUS\_OK OK The checks of the Data in this cycle

77 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Description**

"state" shall have the members defined in [Table](#page-76-7) [6.9.](#page-76-7)c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-76-7"></span>**Name Type Description**

<span id="page-76-8"></span>**Name Type Description**

<span id="page-76-3"></span>**6.4.11.3 Profile XXm Check Status Enumeration**

values (see [Table](#page-76-9) [6.11\)](#page-76-9).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-76-9"></span>**Name State**

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_PXXMSTATUS\_REPEATED.

wrong CRC, wrong Length, wrong Op-

were successful (including counter check, which was incremented within the allowed

successful, except for a counter jump, which changed more than the allowed

successful, except for the repetition.

tions, wrong Data ID).

configured delta).

cremented on every send request. Both Alive Counter and Sequence Counter mechanisms are provided by E2E Pro-

of evaluation of the Counter, by a nonblocking read at the receiver. Timeout is reported by E2E Supervision to the caller by means of the status flags in

delta

E2E\_PXXMSTATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_PXXMSTATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_PXXMSTATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_PXXMSTATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_PXXMSTATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.11: E2E Profile XXm Check Status Enumeration**

Profile 1 is a Legacy Profile and is only maintained for compatibility reasons. New

<span id="page-77-1"></span>**[PRS\_E2E\_00218]** dProfile 1 shall provide the following mechanisms: Counter, Timeout monitoring, Data ID, CRC (see [Table](#page-77-2) [6.12\)](#page-77-2).c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_-](#page-22-1) [08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_-](#page-27-3)*

Counter 4bit (explicitly sent) representing numbers from 0 to 14 in-

Timeout monitoring Timeout is determined by E2E Supervision by means

78 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P01CheckStatusType.

file 1, evaluating the same 4 bits.

<span id="page-77-0"></span>**6.5 Specification of E2E Profile 1**

<span id="page-77-2"></span>*[E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4) [RS\\_E2E\\_08548\)](#page-27-5)*

**Mechanism Description**

Projects shall use Profile 11.

Data ID 16 bit, unique number, included in the CRC calculation.

.

value are 0x00).

CRC CRC-8-SAE J1850 - 0x1D (x8 + x4 + x3 + x2 + 1), but with

value and XOR value.

**Table 6.12: E2E Profile 1 mechanisms**

Counter Repetition, Loss, insertion, incorrect sequence, blocking

Loss, delay, blocking

**Table 6.13: Detectable communication faults using Profile 1**

79 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Data ID + CRC Masquerade and incorrect addressing, insertion

The E2E mechanisms can detect the following faults or effects of faults:

**E2E Mechanism Detected communication faults**

CRC Corruption, Asymmetric information [2](#page-78-1)

<span id="page-78-0"></span>Implementation by sender and receiver, which are using E2E-Supervision

Transmission on a regular basis and timeout monitoring using

<span id="page-78-1"></span>for a set of data protected by same CRC

E2E-Supervision [1](#page-78-0)

1

2

mission). For dataIdMode equal to 3:

computing the CRC over Data.

For dataIdMode equal to 0, 1 or 2, the Data ID is not transmitted, but included in the CRC computation (implicit trans-

is 0x0), as the DataID is limited to 12 bits,

• the high nibble of high byte of DataID is not used (it

• the low nibble of high byte of DataID is transmitted explicitly and covered by CRC calculation when

• the low byte is not transmitted, but it is included in the CRC computation as the first value (implicit transmission, like for dataIDMode equal to 0, 1 or 2)

different start and XOR values (both start value and XOR

This CRC is provided by CRC Supervision. Starting with AUTOSAR R4.0, the SAE8 CRC function of the CRC Supervision uses 0xFF as start value and XOR value. To compensate a different behavior of the CRC Supervision, the E2E Supervision applies additional XOR 0xFF operations starting with R4.0, to come up with 0x00 as start

Note: This CRC polynomial is different from the CRC-

polynomials used by FlexRay, CAN and LIN.

<span id="page-79-0"></span>**6.5.1 Header Layout**

sage.

<span id="page-79-1"></span>**6.5.1.1 Counter**

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-79-2"></span>**6.5.1.2 Data ID**

data element.

sequence counter check.

following document sections.

profile.

the basic limitations of signal alignment are followed:

they should not span over two bytes.

protocol data fields, see subsection 6.3.6.

In the E2E Profile 1, the layout is in general free to be defined by the user, as long as

• signals that have length < 8 bits should be allocated to one byte of an I-PDU, i.e.

• signals that have length >= 8 bits should start or finish at the byte limit of a mes-

However, predefined E2E Profile 1 variants define specific data layouts regarding the

In E2E Profile 1, the counter is initialized, incremented, reset and checked by E2E

<span id="page-79-3"></span>**[PRS\_E2E\_00075]** dIn E2E Profile 1, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request (from sender SW-C). When the counter reaches the value 14 (0xE), then it shall restart with 0 for the next send request (i.e. value 0xF shall be skipped). All these actions shall be executed by E2E Supervision.

<span id="page-79-4"></span>**[PRS\_E2E\_00076]** dIn E2E Profile 1, on the receiver side, by evaluating the counter of received data against the counter of previously received data, the following shall be detected by the E2E Supervision: (1) no new data has arrived since last invocation of E2E Supervision check function, (2) no new data has arrived since receiver start, (3) the data is repeated (4) counter is incremented by one (i.e. no data lost), (5) counter is incremented more than by one, but still within allowed limits (i.e. some data lost), (6)

Case 3 corresponds to the failed alive counter check, and case 6 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are used to verify the identity of each transmitted safety-related

80 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

counter is incremented more than allowed (i.e. too many data lost).

<span id="page-80-1"></span>**[PRS\_E2E\_00163]** dThere shall be following four inclusion modes for the two-byte

1. E2E\_P01\_DATAID\_BOTH: both two bytes (double ID configuration) are included in the CRC, first low byte and then high byte (see variant 1A -

2. E2E\_P01\_DATAID\_ALT: depending on parity of the counter (alternating ID configuration) the high and the low byte is included (see variant 1B - PRS\_E2EProtocol\_00228). For even counter values the low byte is included and

3. E2E\_P01\_DATAID\_LOW: only the low byte is included and high byte is never used. This equals to the situation if the Data IDs (in a given application) are only

• the high nibble of high byte of DataID is not used (it is 0x0), as the DataID is

• the low nibble of high byte of DataID is transmitted explicitly and covered by

• the low byte is not transmitted, but it is included in the CRC computation as start value (implicit transmission, like for the inclusion modes \_BOTH, \_ALT

<span id="page-80-0"></span>**[PRS\_E2E\_00085]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_BOTH or E2E\_P01\_DATAID\_ALT the length of the Data ID shall

<span id="page-80-2"></span>**[PRS\_E2E\_00169]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_LOW, the high byte of Data ID shall be set to 0x00.c*[\(RS\\_E2E\\_-](#page-18-1)*

The above requirement means that when high byte of Data ID is unused, it is set to

<span id="page-80-3"></span>**[PRS\_E2E\_00306]** dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_NIBBLE, the high nibble of the high byte shall be 0x0.c*[\(RS\\_E2E\\_-](#page-18-1)*

The above requirement means that the address space with

In case of usage of E2E Supervision for protecting data elements, due to multiplicity of communication (1:1 or 1:N), a receiver of a data element receives it only from one sender. In case of usage of E2E Supervision for protecting messages, because each message has a unique Data ID, the receiver COM of a message receives it only from

81 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

CRC calculation when computing the CRC over Data.

Data ID into the calculation of the one-byte CRC:

for odd counter values the high byte is included.

PRS\_E2EProtocol\_00227) or

4. E2E\_P01\_DATAID\_NIBBLE:

limited to 12 bits,

and \_LOW)

be 16 bits (i.e. 2 byte).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P01\_DATAID\_NIBBLE is limited to 12 bits.

8 bits.

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

*[08528\)](#page-18-1)*

0x00.

*[08528\)](#page-18-1)*

one sender COM. As a result (regardless if the protection is at data element level or at messages), the receiver expects data with only one Data ID. The receiver uses the expected Data ID to calculate the CRC. If CRC matches, it means that the Data ID

E2E Profile 1 uses CRC-8-SAE J1850, but using different start and XOR values. This checksum is already provided by AUTOSAR CRC Supervision, which typically is quite

<span id="page-81-2"></span>**[PRS\_E2E\_00070]** dE2E Profile 1 shall use the polynomial of CRC-8-SAE J1850, i.e. the polynomial 0x1D (x8 + x4 + x3 + x2 + 1), but with start value and XOR value equal

Note: To calculate a CRC with CRCLib function Crc\_CalculateCRC8() with start value = 0x00 this function must be called with third parameter (Crc\_StartValue8) equal to the complement of the intended start value. For start value = 0x00 this parameter must be

See also table 6.1 (E2E Profile 1 mechanisms) and figure 6.7 (Subdiagram 'getDataID-

For details of CRC calculation, the usage of start values and XOR values see also

<span id="page-81-1"></span>**[PRS\_E2E\_00190]** dE2E Profile 1 shall use the Crc\_CalculateCRC8 () function of the

Note: The CRC used by E2E Profile 1 is different than the CRCs used by FlexRay and CAN and is provided by different software modules (FlexRay and CAN CRCs are provided by hardware support in Communication Controllers, not by CRC Supervision).

Figures 6.2 and 6.3 show how the CRC for signal based communication would be

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

82 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

SWS CRC Supervision for calculating CRC checksums.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

The CRC calculation is illustrated by the following two examples.

1. CRC is the 0th byte in message (i.e. starts with bit offset 0)

calculated. Figure 6.2 uses the following configuration

3. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH

4. unusedBitPattern = 0xFF.

used by the sender and expected Data ID used by the receiver are the same.

<span id="page-81-0"></span>**6.5.1.3 CRC calculation**

equal to 0xFF.

SWS\_CRCLibrary[\[3\]](#page-14-5).

efficient and may use hardware support.

to 0x00.c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08533\)](#page-22-2)*

CRC', used by E2E\_P01Protect() and E2E\_P01Check() ).

**Figure 6.52: E2E Profile 1 variant 1A CRC calculation example**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

**Figure 6.53: E2E Profile 1 variant 1C CRC calculation example**

1. First over the one or two bytes of the Data ID (depending on Data ID configura-

2. then over all transmitted bytes of a safety-related complex data element/signal

<span id="page-82-1"></span>**[PRS\_E2E\_00640]** dIf DataIDMode is set to E2E\_P01\_DATAID\_NIBBLE, the CRC calculation shall be done by first calculating over the low byte of the Data ID, then a

83 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

The Data ID can be encoded in CRC in different ways, see [\[PRS\\_E2E\\_00163\]](#page-80-1).

<span id="page-82-0"></span>**[PRS\_E2E\_00082]** dIn E2E Profile 1, the CRC is calculated over:

zero-byte (0x00), and then the user data.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

1. CRC is the 0th byte in the message (i.e. starts with bit offset 0)

4. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_NIBBLE

Figure 6.3 uses the following configuration

offset 12)

tion), and

c*[\(RS\\_E2E\\_08531\)](#page-22-0)*

group (except the CRC byte).

5. unusedBitPattern = 0xFF.

<span id="page-83-0"></span>**6.5.2 Creation of E2E-Header**

1. write the Counter in Data,

<span id="page-83-2"></span>**[PRS\_E2E\_00195]** dThe function E2E\_P01Protect() shall:

2. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

5. increment the Counter (which will be used in the next invocation of

84 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P01Protect()),as specified by [Figure](#page-84-1) [6.54](#page-84-1) and [Figure](#page-85-0) [6.55](#page-85-0)

<span id="page-83-1"></span>**6.5.2.1 E2E\_P01Protect**

3. compute the CRC

4. write CRC in Data

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P01Protect(Config, State,

== 0

Config->CounterOffset % 8

[FALSE]

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

[FALSE]

Config->DataIDNibbleOffset %

8 == 0

[TRUE]

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0x0F) | ((State- >Counter<<4) & 0xF0)

\*(Data+(Config->CRCOffset/8)) = CRC

CRC = Calculate CRC over Data

( State->Counter ++ ) % 15 "-

! -

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0x0F) | ((Config->DataID>>4) & 0xF0)

[FALSE]

 - 

> -#& '

%

 

-

 #\$

<span id="page-84-1"></span>return

**Figure 6.54: E2E\_P01Protect()**

The diagram of the function E2E\_P01Protect() (see above chapter), E2E\_P01Forward() and E2E\_P01Check() (see below chapters) have a sub-diagram

85 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Data)

[TRUE]

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0xF0) | (State- >Counter & 0x0F)

 

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0xF0) | ((Config->DataID>>8) & 0x0F)

[TRUE]

-

-

 - 

 -

<span id="page-84-0"></span>**6.5.2.2 Calculate CRC**

specifying the calculation of CRC:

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

Calculate CRC over DataId and Data

CRC = E2E\_P01\_getDataIDCRC(Config->DataID, Config->DataIDMode)

CRC = Crc\_CalculateCRC8 (Data, (Config->CRCOffset / 8), CRC, FALSE)

[TRUE]

[FALSE]

 --

-

-

( -

-

-

-

-

-

 

 --

 -

!" #\$%% & '  ( -

!"  #\$##

 --

 \*  (\$( -

 !" -

 !" -

 -

 -

 

-

 #\$%% 

-

 

!" 

!" 

(\$(

 

-

 /  !" 

**E2E\_P01Protect(), E2E\_P01Forward() and E2E\_P01Check()**

( -

  #\$%% )

( <sup>+</sup> , #\$%% , #\$%% -    -

!"   . -

 !" #\$%% -

\$ 0\*0 1

CRC = Crc\_CalculateCRC8 (& Data[Config->CRCOffset/8 + 1], (Config- >DataLength / 8 - Config->CRCOffset / 8 - 1), CRC, FALSE)

[TRUE]

[FALSE]

CRC = CRC ^ 0xFF

<span id="page-85-0"></span>**Figure 6.55: Subdiagram "Calculate CRC over Data ID and Data", used by**

The diagram of the function "Calculate CRC over Data ID and Data" has a sub-diagram

86 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

specifying the calculation of DataID CRC, which is shown by [Figure](#page-86-0) [6.56.](#page-86-0)

Config->CRCOffset >= 8

-

-

 -

 

 -

 -

     -

 

 

Config->CRCOffset / 8 < (Config- >DataLength / 8) - 1

-

> CRC = Crc\_CalculateCRC8 (DataID>>8, 1, 0xFF, FALSE)

State->Counter % 2 == 0

[TRUE] [FALSE]

[case E2E\_P01\_DATAID\_ALT]

> CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

[case E2E\_P01\_DATAID\_NIBBLE]

> CRC = Crc\_CalculateCRC8 (0, 1, CRC, FALSE)

E2E\_P01\_getDataIDCRC(DataID, DataIDMode)

 -

CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

switch DataIDMode

 

ActivityFinal

**Figure 6.56: Subdiagram "getDataIDCRC", used by E2E\_P01Protect() and**

It is important to note that the function Crc\_CalculateCRC8 of CRC Supervision / CRC routines have changed is functionality since R4.0, i.e. it is different in R3.2 and >=R4.0:

2. The function has different start value and different XOR values (changed from

To have the same results of the functions E2E\_P01Protect() and E2E\_P0-2-1Check() in >=R4.0 and R3.2, while using differently functioning CRC Supervision, E2E "compensates" different behavior of the CRC Supervision. This results with different invocation of the CRC Supervision by E2E Supervision [Figure](#page-85-0) [6.55](#page-85-0) in >=R4.0 and R3.2.

87 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

 

CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

 ()

 %&''

This results with a different value of computed CRC of a given buffer.

 -

 -

, -
-  ()  %&'' .

 () -&- () -
- / <sup>0</sup> %&'' <sup>0</sup> %&'' <sup>1</sup>

1. There is an additional parameter Crc\_IsFirstCall

This means [Figure](#page-85-0) [6.55](#page-85-0) is different in >=R4.0 and R3.2.

<span id="page-86-0"></span>() %&%%\$

-

 %&''

%&%%

CRC = Crc\_CalculateCRC8 (DataID, 1, 0xFF, FALSE)

!-

 - -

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

 

 -

 

-

"#\$ -

-

 --#\*-

 \*-

[case E2E\_P01\_DATAID\_LOW]

-

 -

"#\$ () -

<span id="page-87-0"></span>**6.5.2.3 E2E\_P01Forward**

E2E\_P01Forward() shall:

4. write CRC in Data

E2E\_P01Forward() shall :

1. decrement the Counter

2. write Counter in Data

5. write CRC in Data

2. write the Counter in Data

5. write CRC in Data

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

1. write the Counter in Data

3. compute the CRC over DataID and Data

4. compute the CRC over DataID and Data

4. compute the CRC over DataID and Data

<span id="page-87-1"></span>**[PRS\_E2E\_00608]** dThe function E2E\_P01Forward() shall calculate the e2e header data based on the current value of the IN parameter ForwardStatus.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

The E2E\_P01Forward() has additional requirements to the E2E\_P01Protect() since it

<span id="page-87-2"></span>**[PRS\_E2E\_00609]** dIf ForwardStatus equals to E2E\_P\_OK the function

2. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

5. increment the Counter (which will be used in the next invocation of

<span id="page-87-3"></span>**[PRS\_E2E\_00610]** dIf ForwardStatus equals to E2E\_P\_REPEATED the function

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

<span id="page-87-4"></span>**[PRS\_E2E\_00611]** dIf ForwardStatus equals to E2E\_P\_WRONGSEQUENCE the

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

88 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P01Forward()), as specified by [Figure](#page-89-0) [6.57](#page-89-0) and [Figure](#page-85-0) [6.55](#page-85-0)

E2E\_P01Forward()), as specified by [Figure](#page-89-0) [6.57](#page-89-0) and [Figure](#page-85-0) [6.55](#page-85-0)

function E2E\_P01Forward() shall use counter + MaxDeltaCounterInit :

1. calculate Counter = Counter + MaxDeltaCounterInit

E2E\_P01Forward()), as specified by [Figure](#page-89-0) [6.57](#page-89-0) and [Figure](#page-85-0) [6.55](#page-85-0)

shall be used to reconstruct an E2E-State on an outgoing message.

<span id="page-88-0"></span>**[PRS\_E2E\_00612]** dIf ForwardStatus equals to E2E\_P\_ERROR the function

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

89 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P01Forward()), as specified by [Figure](#page-89-0) [6.57](#page-89-0) and [Figure](#page-85-0) [6.55](#page-85-0)

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

1. DataID = DataID+1

5. write CRC in Data

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

2. write the Counter in Data

E2E\_P01Forward() shall use DataID + 1:

4. compute the CRC over DataID and Data

[FALSE]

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

 -- -%

[FALSE]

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

 #\$

 

%

 

-

[FALSE]

<span id="page-89-0"></span>return

**Figure 6.57: E2E\_P01Forward()**

90 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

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

<span id="page-90-0"></span>**6.5.3 Evaluation of E2E- Header**

<span id="page-90-2"></span>**[PRS\_E2E\_00196]** dThe function E2E\_P01Check shall

value (for E2E\_P01\_DATAID\_NIBBLE configuration only)

2. Check the Data ID nibble, i.e. compare the expected value with the received

4. determine the check Status,as specified by [Figure](#page-91-0) [6.58](#page-91-0) and [Figure](#page-85-0) [6.55.](#page-85-0)

91 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-90-1"></span>**6.5.3.1 E2E\_P01Check**

1. Check the CRC

3. Check the Counter,

c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08530\)](#page-22-1)*

E2E\_P01Check(Config, State,

State->MaxDeltaCounter = min (State->MaxDeltaCounter++, 14)

[TRUE]

State->WaitForFirstData= FALSE

[TRUE]

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

State->LastValidCounter = ReceivedCounter

State->Status= E2E\_P01STATUS\_INTIAL

<span id="page-91-0"></span>return

**Figure 6.58: E2E\_P01Check()**

The diagram of the function E2E\_P01Check() has a sub-diagram E2E\_P01\_CRCAndDataIDNibble specifying the calculation of CRC and comparing it with the received CRC, which is shown by [Figure](#page-85-0) [6.55.](#page-85-0) The subroutines of

92 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Status= E2E\_P01STATUS\_WRONGCRC

[Figure](#page-92-0) [6.59](#page-92-0) are described in [Figure](#page-85-0) [6.55](#page-85-0) and [Figure](#page-86-0) [6.56](#page-86-0)

State->Status = E2E\_P01STATUS\_NONEWDATA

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

[TRUE]

" 

 

 --

[FALSE] [TRUE]

dataValid = E2E\_P01\_CRCAndDataIDNibble

TRUE

== 0

State->NewDataAvailable ==

 ! -

# \$% & '

Config->CounterOffset % 8

[FALSE]

ReceivedCounter <15

[FALSE]

[FALSE]

State->WaitForFirstData == TRUE

ReceivedCounter = (\*(Data+(Config->CounterOffset/8)) >> 4) & 0x0F

return

&   --

> !-

 -

-

 - -

 -

E2E\_P01\_process\_counter

 - - -

E2E\_E\_INPUTERR\_WRONG

-

" -

((--

 -

"

Data)

[FALSE]

[TRUE]

 - - -

ReceivedCRC = \*(Data+(Config- >CRCOffset/8))

-

-

-

-

-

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

[TRUE]

the different counter states, which is shown in [Figure](#page-93-0) [6.60.](#page-93-0)

<span id="page-92-0"></span>return TRUE return FALSE

DataIDNibble

return

**Figure 6.59: E2E Profile Check step "E2E\_P01\_CRCAndDataIDNibble"**

The diagram of the function E2E\_P01Check() has a sub-diagram E2E\_P01\_process\_NoNewOrRepeatedDataCounter specifying the evaluation of

93 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

[FALSE]

[FALSE]

Config->DataIDNibbleOffset % 8 == 0

0x0F

ReceivedCRC == CalculatedRCR && ReceivedDataIDNibble ==

[FALSE]

> DeltaCounter = 15 + ReceivedCounter - State- >LastValidCounter

E2E\_P01\_handle\_ok\_and\_okSomeLost

ReceivedCounter >= State- >LastValidCounter

DeltaCounter > State- >MaxDeltaCounter

E2E\_P01STATUS\_WRONGSEQUENCE

return returnvalue

<span id="page-93-0"></span>**Figure 6.60: E2E Profile Check step "E2E\_P01\_process\_counter"**

The diagram of the function E2E\_P01Check() and "E2E\_P01\_process\_counter" have a sub-diagram E2E\_P01\_process\_NoNewOrRepeatedDataCounter specifying the handling of receiving a repeated message and receiving no message, which is shown in

94 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P01\_handle\_wrongSequence returnvalue =

DeltaCounter = ReceivedCounter - State- >LastValidCounter

 

E2E\_P01\_process\_NoNewOrRepeatedDataCounter

 -

-

-

[Figure](#page-94-0) [6.61.](#page-94-0)

 

 

 

DeltaCounter == 0

-

--

 

[FALSE] [FALSE]

[TRUE] [TRUE]

 - - 

returnvalue = E2E\_P01STATUS\_REPEATED returnvalue =

State-

[FALSE]

14

State->NoNewOrRepeatedDataCounter++

[Figure](#page-94-1) [6.62.](#page-94-1)

[TRUE]

>NoNewOrRepeatedDataCounter <

<span id="page-94-0"></span>**Figure 6.61: E2E Profile Check step "E2E\_P01\_process\_NoNewOrRepeatedDataCounter"**

The diagram of the step "E2E\_P01\_process\_counter" has a sub-diagram "E2E\_P01\_handle\_wrongSequence" specifying the handling of receiving a message where the counter exceeded the maximum between two messages, which is shown in

State->NoNewOrRepeatedDataCounter = 0

State->SyncCounter = Config->SyncCounterInit

State->MaxDeltaCounter = Config- >MaxDeltaCounterInit

[TRUE]

State->LastValidCounter = ReceivedCounter

<span id="page-94-1"></span>**Figure 6.62: E2E Profile Check step "E2E\_P01\_handle\_wrongSequence"**

95 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->SyncCounter > 0

[FALSE]

> State->SyncCounter > 0

deltacounter == 1

State->NoNewOrRepeatedDataCounter = 0

[TRUE]

[TRUE]

[FALSE]

E2E\_P01STATUS\_OKSOMELOST

[FALSE]

The diagram of the step "E2E\_P01\_process\_counter" has a sub-diagram "E2E\_P01\_handle\_ok\_and\_okSomeLost" specifying the handling of receiving a message of valid messages where the no fault was detected, some messages where lost but this particular is valid or the the profile is synchronizing the counter, which is shown

> State->MaxDeltaCounter = Config- >MaxDeltaCounterInit

> > State->LastValidCounter = ReceivedCounter

State->LostData = deltacounter - 1

[TRUE]

returnvalue = E2E\_P01STATUS\_SYNC returnvalue = E2E\_P01STATUS\_OK returnvalue =

return returnvalue

<span id="page-95-0"></span>**Figure 6.63: E2E Profile Check step "E2E\_P01\_handle\_ok\_and\_okSomeLost"**

96 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State-

Config-

>NoNewOrRepeatedDataCounter >

>MaxNoNewOrRepeatedData

[FALSE]

in [Figure](#page-95-0) [6.63.](#page-95-0)

State->SyncCounter = Config- >SyncCounterInit

= 0

State->SyncCounter-- State-> NoNewOrRepeatedDataCounter

<span id="page-96-0"></span>**6.5.4 Profile Data Types**

<span id="page-96-1"></span>**6.5.4.1 Profile 1 Protect State Type**

<span id="page-96-2"></span>**6.5.4.2 Profile 1 Check Status Type**

fined in (see [Table](#page-96-6) [6.15\)](#page-96-6).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-96-6"></span>**Member Name Type Description**

<span id="page-96-5"></span>**Name Type Description**

have the members defined in [Table](#page-96-5) [6.14.](#page-96-5)c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-96-3"></span>**[PRS\_E2E\_00644]** dThe E2E\_P01Protect and E2E\_P01Forward functions 'state' shall

Counter Unsigned Integer Counter to be used for protecting the next Data. The ini-

four high bits are always 0.

**Table 6.14: Profile 1 Protect State Type**

<span id="page-96-4"></span>**[PRS\_E2E\_00645]** dThe E2E\_P01Check functions 'State' shall have the members de-

LastValidCounter Unsigned Integer Counter value most recently received. If

MaxDeltaCounter Unsigned Integer MaxDeltaCounter specifies the maximum

WaitForFirstData Boolean If true, that means no correct data (with

NewDataAvailable Boolean Indicates that new data is available to be

LostData Unsigned Integer Number of data (messages) lost

Status Enumeration Result of the verification of the Data, de-

97 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ceived.

messages.

reinitialization.

LostData is undefined.

termined by the Check function.

tial value is 0, which means that the first Data will have the counter 0. After the protection by the Counter, the Counter is incremented modulo 0xF. The value 0xF is skipped (after 0xE the next is 0x0), as 0xF value represents the error value. The

> no data has been yet received, then the value is 0x0. After each reception, the counter is updated with the value re-

> allowed difference between two counter values of consecutively received valid

> correct Data ID and CRC) has been yet received after the receiver initialization or

> checked. This attribute has to be set by the caller of the E2E\_P01Check function.

> since reception of last valid one. This attribute is set only if Status equals E2E\_P01STATUS\_OK or E2E\_P01STATUS\_OKSOMELOST. For other values of Status, the value of

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a

which either (1) there was no new data, or

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed

ing to communication medium, but 1. the CRC is incorrect (applicable for all E2E Profile 1 configurations) or 2. the low nibble of the high byte of Data ID is incorrect (applicable only for E2E Profile 1 with E2E\_P01DataIDMode = E2E\_P01\_DATAID\_NIBBLE). The two above errors can be a result of corruption, incorrect addressing or masquerade.

detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

counter is not finalized yet.

(2) when the data was repeated.

received counter.

SyncCounter Unsigned Integer Number of Data required for validating the

NoNewOrRepeatedData Unsigned Integer Amount of consecutive reception cycles in

**Table 6.15: E2E Profile 1 Check Status Type Members**

<span id="page-97-1"></span>**[PRS\_E2E\_00588]** dThe E2E\_P01Check function 'State->Status' enumeration type

E2E\_P01STATUS\_OK OK The new data has been received accord-

E2E\_P01STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P01STATUS\_WRONGCRC Error The data has been received accord-

E2E\_P01STATUS\_SYNC Not Valid The new data has been received after

98 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

tion.

shall have the following enumeration values (see [Table](#page-97-2) [6.16\)](#page-97-2).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-97-0"></span>**6.5.4.3 Profile 1 Check Status Enumeration**

<span id="page-97-2"></span>**Name State Type Description**

ing to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

ing to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

terOffset shall be a multiple of 4. In variants

first order. The offset shall be a multiple of 8. In variants 1A, 1B, and 1C, CRCOffset is 0.

1A, 1B, and 1C, CounterOffset is 8.

configured tolerance range.

E2E\_P01STATUS\_INITIAL Initial The new data has been received accord-

E2E\_P01STATUS\_REPEATED Error The new data has been received accord-

E2E\_P01STATUS\_OKSOMELOST OK The new data has been received accord-

E2E\_P01STATUS\_WRONGSEQUENCE Error The new data has been received ac-

**Table 6.16: E2E Profile 1 Check Status Enumeration**

<span id="page-98-1"></span>**[PRS\_E2E\_00646]** dThe E2E\_P01Protect, E2E\_P01Forward and E2E\_P01Check functions 'Config' shall have the following members defined in (see [Table](#page-98-2) [6.17\)](#page-98-2).c*[\(RS\\_-](#page-18-1)*

CounterOffset Unsigned Integer Bit offset of Counter in MSB first order. Coun-

CRCOffset Unsigned Integer Bit offset of CRC (i.e. since \*Data) in MSB

99 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-98-0"></span>**6.5.4.4 Profile 1 Configuration Type**

<span id="page-98-2"></span>**MemberName Type Description**

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

masquerading. There are some constraints on the selection of ID values, described in section "Configuration constraints on Data

(both bytes, alternating, or low byte only of

counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3, but not 4. Note that if the receiver does not receive new Data at a consecutive read, then the receiver increments the tolerance by 1.

Data which the receiver does not expect to exceed under normal communication condi-

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a received

multiple of 8 and shall be <= 256.

DataID Unsigned Integer A unique identifier, for protection against

DataIDNibbleOffset Unsigned Integer Bit offset of the low nibble of the high byte of

DataIDMode Enumeration Inclusion mode of ID in CRC computation

DataLength Unsigned Integer Length of data, in bits. The value shall be a

MaxDeltaCounterInit Unsigned Integer Initial maximum allowed gap between two

MaxNoNewOrRepeatedData Unsigned Integer The maximum amount of missing or repeated

SyncCounterInit Unsigned Integer Number of Data required for validating the

**Table 6.17: E2E Profile 1 Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

DataIDMode E2E\_P01\_DATAID\_BOTH

100 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P01ConfigType field Value** CounterOffset 8 CRCOffset 0 DataID 0x123 DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15

<span id="page-99-0"></span>**6.5.5 E2E Profile 1 Protocol Examples**

to be different:

tions.

counter.

IDs".

Data ID.

ID included).

SyncCounterInit 0

**E2E\_P01ProtectStateType field Value** Counter 0

**0**

**1**

**Table 6.18: E2E Profile 1 protocol example configuration**

**Table 6.19: E2E Profile 1 example state initialization**

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.20: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_BOTH, counter**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

**Byte 0 1 2 3 4 5 6 7** 0xCE 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.22: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_ALT, counter 0**

**Byte 0 1 2 3 4 5 6 7** 0x02 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.23: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_ALT, counter 1**

101 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-100-0"></span>**6.5.5.1 DataIDMode set to E2E\_P01\_DATAID\_ALT**

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.21: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_BOTH, counter**

<span id="page-101-0"></span>**6.5.5.2 DataIDMode set to E2E\_P01\_DATAID\_LOW**

<span id="page-101-1"></span>**6.5.5.3 DataIDMode set to E2E\_P01\_DATAID\_NIBBLE**

<span id="page-101-2"></span>**6.6 Specification of E2E Profile 2**

Projects shall use Profile 22.

**0**

**1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.27: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_NIBBLE, counter**

Profile 2 is a Legacy Profile and is only maintained for compatibility reasons. New

<span id="page-101-3"></span>**[PRS\_E2E\_00219]** dProfile 2 shall provide the following mechanisms: Sequence Number (Counter), Message Key used for CRC calculation (Data ID), Data ID + CRC, [S](#page-22-1)afety Code (CRC) (see [Table](#page-102-0) [6.28\)](#page-102-0).c*[\(RS\\_E2E\\_08527,](#page-18-2) [RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_-](#page-22-1)*

102 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.26: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_NIBBLE, counter**

**Byte 0 1 2 3 4 5 6 7** 0xCE 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.24: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_LOW, counter 0**

**Byte 0 1 2 3 4 5 6 7** 0x93 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.25: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_LOW, counter 1**

*[08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_-](#page-27-3)*

Counter (Sequence Number) 4bit (explicitly sent) representing numbers from 0 to 15 in-

sion request of the SW-C

Data ID + CRC Masquerade and incorrect addressing, insertion

Timeout monitoring Timeout is determined by E2E Supervision by means

**Table 6.28: E2E Profile 2 mechanisms**

The mechanisms provided by Profile 2 enable the detection of the relevant failure

Since this profile is implemented in a Supervision, the Supervision's E2E\_P02Check() function itself cannot ensure to be called in a periodic manner. Thus, a required protection mechanism against undetected message delay (e.g. Timeout) must be imple-

Counter Repetition, Loss, insertion, incorrect sequence, blocking

Loss, delay, blocking

103 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

modes except message delay (for details see the table in [Table](#page-102-0) [6.28\)](#page-102-0):

The E2E mechanisms can detect the following faults or effects of faults:

**E2E Mechanism Detected communication faults**

E2E\_P02CheckStatusType.

cremented by 1 on every send request (Bit 0:3 of Data

1

) at sender side. The counter is incremented on every call of the E2E\_P02Protect() function, i.e. on every transmis-

8 bit (not explicitly sent) The specific Data ID used to calculate the CRC depends on the value of the Counter and is an element of an pre-defined set of Data IDs (value of the counter as index to select the particular Data ID used for the protection). For every Data element, the List of Data IDs depending on each value of the counter is unique.

8 bit explicitly sent (Data[0]) Polynomial: 0x2F (x8 + x5 + x3 + x2 + x + 1) Start value: 0xFF Final XOR-value: 0xFF Note: This CRC polynomial is different from the CRC-

of evaluation of the Counter, by a nonblocking read at the receiver. Timeout is reported by E2E Supervision to the caller by means of the status flags in

polynomials used by FlexRay and CAN.

<span id="page-102-0"></span>*[E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4) [RS\\_E2E\\_08548\)](#page-27-5)*

**Mechanism Description**

Data ID (Message Key used for

Safety Code(CRC(Safety

CRC calculation)

Code))

mented in the caller.

E2E-Library [3](#page-102-1)

3

Transmission on a regular basis and timeout monitoring using

<span id="page-102-1"></span>Implementation by sender and receiver

Data ID + CRC Masquerade and incorrect addressing, insertion

**Table 6.29: Detectable communication faults using Profile 2**

<span id="page-103-5"></span>**[PRS\_E2E\_00121]** dIn E2E Profile 2, the layout of the data buffer (Data) shall be as depicted in [Figure](#page-103-10) [6.64,](#page-103-10) with a maximum length of 256 bytes (i.e. N=255)c*[\(RS\\_E2E\\_-](#page-18-1)*

<span id="page-103-10"></span>**Figure 6.64: E2E Profile 2 data buffer layout**

<span id="page-103-6"></span>**[PRS\_E2E\_00123]** dIn E2E Profile 2, the Counter shall be the low nibble (Bit 0...Bit 3)

<span id="page-103-7"></span>**[PRS\_E2E\_00128]** dIn E2E Profile 2, the range of the value of the Counter shall be

<span id="page-103-8"></span>**[PRS\_E2E\_00129]** dWhen the Counter has reached its upper bound of 15 (0xF), it shall restart at 0 for the next call of the E2E\_P02Protect() from the sending SW-C.c

<span id="page-103-3"></span>**[PRS\_E2E\_00119]** dIn E2E Profile 2, the specific Data ID used to calculate a specific

<span id="page-103-4"></span>**[PRS\_E2E\_00120]** dIn E2E Profile 2, the specific Data ID used for CRC calculation shall be selected from a pre-defined DataIDList[16] using the value of the Counter as

Each data, which is protected by a CRC owns a dedicated DataIDList which is de-

The pre-defined DataIDList[16] is generated offline. In general, there are several fac-

104 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

CRC Corruption, Asymmetric information [4](#page-103-9)

<span id="page-103-0"></span>**6.6.1 Header Layout**

<span id="page-103-1"></span>**6.6.1.1 Counter**

*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-103-2"></span>**6.6.1.2 DataID**

4

of Data[1].c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

CRC shall be of length 8 bit.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

posited on the sender site and all the receiver sites.

tors influencing the contents of DataIDList, e.g:

1. length of the protected data

<span id="page-103-9"></span>for a set of data protected by same CRC

[0...15].c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

an index.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

*[08528\)](#page-18-1)*

2. number of protected data elements

4. number of senders and receivers

of the successive communication cycles.

number of communication cycles.

for CRC calculation.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

ing the CRC and the Counter.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P02Protect() is depicted in [Figure](#page-105-2) [6.65](#page-105-2) and [Figure](#page-105-3) [6.66.](#page-105-3)

<span id="page-104-1"></span>**6.6.2 Creation of E2E-Header**

<span id="page-104-2"></span>**6.6.2.1 E2E\_P02Protect**

*[08531\)](#page-22-0)*

<span id="page-104-0"></span>**6.6.1.3 CRC**

5. characteristics of the CRC polynomial.

3. number of cycles within a masquerading fault has to be detected

Due to the limited length of the 8bit polynomial, it is possible that a masquerading fault cannot be detected in a specific cycle when evaluating a received CRC value. Due to the adequate Data IDs in the DataIDList, a masquerading fault can be detected in one

Due to the underlying rules for the DataIDList, the system design of the application has to take into account that a masquerading fault is detected not until evaluating a certain

<span id="page-104-3"></span>**[PRS\_E2E\_00117]** dE2E Profile 2 shall use the Crc\_CalculateCRC8H2F() function of

<span id="page-104-4"></span>**[PRS\_E2E\_00118]** dE2E Profile 2 shall use 0xFF as the start value CRC\_StartValue8

<span id="page-104-6"></span>**[PRS\_E2E\_00124]** dIn E2E Profile 2, both the E2E\_P02Protect() and the E2E\_P02Forward() function shall not modify any bit of Data except the bits represent-

The E2E\_P02Protect() function of E2E Profile 2 is called by a SW-C in order to protect its application data against the failure modes as shown in table in [Table](#page-102-0) [6.28.](#page-102-0) E2E\_P02Protect() therefore calculates the Counter and then the CRC and puts both into the data buffer (Data). A flow chart with the visual description of the function

<span id="page-104-7"></span>**[PRS\_E2E\_00126]** dIn E2E Profile 2, the E2E\_P02Protect() function shall perform the activities as specified in [Figure](#page-105-2) [6.65](#page-105-2) and [Figure](#page-105-3) [6.66.](#page-105-3)c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_-](#page-22-0)*

105 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-104-5"></span>**[PRS\_E2E\_00122]** dIn E2E Profile 2, the CRC shall be Data[0].c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

the SWS CRC Supervision for calculating CRC checksums.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

- 

 -

 

State->Counter < 15 ?

[FALSE]

 -

 - 

E2E\_P02Protect(Config, State, Data)

Increment State->Counter

\*(Data+1) = (\*(Data+1) & 0xF0) | (State->Counter & 0x0F)

> DataID = Config->DataIDList[State- >Counter]

CRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config- >DataLength/8-1], DataID

Data[0] = CRC

<span id="page-105-2"></span>return

**Figure 6.65: E2E\_P02Protect()**

State->Counter ++ State-> Counter = 0

<span id="page-105-3"></span>**Figure 6.66: Increment Counter**

<span id="page-105-0"></span>**[PRS\_E2E\_00127]** dIn E2E Profile 2, the E2E\_P02Protect() function shall increment the Counter of the state (E2E\_P02ProtectStateType) by 1 on every transmission request from the sending SW-C, i.e. on every call of E2E\_P02Protect().c*[\(RS\\_E2E\\_-](#page-18-1)*

<span id="page-105-1"></span>**[PRS\_E2E\_00130]** dIn E2E Profile 2, the E2E\_P02Protect() function shall update the Counter (i.e. low nibble (Bit 0...Bit 3) of Data byte 1) in the data buffer (Data) after

The specific Data ID used for this send request is then determined from a DataIDList[] depending on the value of the Counter (Counter is used as an index to select the Data

106 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ID from DataIDList[]). The DataIDList[] is defined in E2E\_P02ConfigType.

*[08528\)](#page-18-1)*

incrementing the Counter.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

[TRUE]

Increment State- >Counter

<span id="page-106-1"></span>**[PRS\_E2E\_00132]** dIn E2E Profile 2, after determining the specific Data ID, the E2E\_P02Protect() and E2E\_P02Forward() functions shall calculate the CRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data buffer (Data) extended

<span id="page-106-2"></span>**[PRS\_E2E\_00133]** dIn E2E Profile 2, the E2E\_P02Protect() and E2E\_P02Forward() functions shall update the CRC (i.e. Data[0]) in the data buffer (Data) after computing

The specific Data ID itself is not transmitted on the bus. It is just a virtual message key

The E2E\_P02Forward() function of E2E Profile 2 is called by a SW-C in order to protect its application data and forward a received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P02Protect(). A flow chart with the visual description of the function E2E\_P02Forward() is depicted in

<span id="page-106-3"></span>**[PRS\_E2E\_00613]** dIn E2E Profile 2, the E2E\_P02Forward() function shall perform the activities as specified in [Figure](#page-106-4) [6.67](#page-106-4) and [Figure](#page-105-3) [6.66.](#page-105-3)c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_-](#page-22-0)*

E2E\_P02Forward(Config, State, Data,

Increment State->Counter

\*(Data+1) = (\*(Data+1) & 0xF0) | (State->Counter & 0x0F)

[FALSE] [TRUE]

- 

 -

DataID = Config->DataIDList[State- >Counter]

 -

 - 

CRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config- >DataLength/8-1], DataID

Data[0] = CRC

<span id="page-106-4"></span>return

**Figure 6.67: E2E\_P02Forward()**

107 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ForwardStatus)

DataID = Config->DataIDList[State->Counter] + 1

if ForwardStatus == E2E\_P\_ERROR

with the Data ID.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

the CRC.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

used for the CRC calculation.

<span id="page-106-0"></span>**6.6.2.2 E2E\_P02Forward**

[Figure](#page-106-4) [6.67](#page-106-4) and [Figure](#page-107-5) [6.68.](#page-107-5)

*[08531\)](#page-22-0)*

<span id="page-107-4"></span>**[PRS\_E2E\_00614]** dIn E2E Profile 2, the E2E\_P02Forward() function shall increment

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

State-> Counter += Config- >MaxDeltaCounterInit + 1

[TRUE] [TRUE] [TRUE]

Increment State- >Counter

[FALSE] [FALSE] [FALSE]

<span id="page-107-5"></span>**Figure 6.68: Increment Counter**

<span id="page-107-2"></span>**[PRS\_E2E\_00125]** dIn E2E Profile 2, the E2E\_P02Check() function shall not modify

The E2E\_P02Check() function is used as an error detection mechanism by a caller in order to check if the received data is correct with respect to the failure modes men-

A flow chart with the visual description of the function E2E\_P02Check() is depicted in

<span id="page-107-3"></span>**[PRS\_E2E\_00134]** dIn E2E Profile 2, the E2E\_P02Check() function shall perform the activities as specified in [Figure](#page-108-0) [6.69,](#page-108-0) [Figure](#page-109-0) [6.70](#page-109-0) and [Figure](#page-109-1) [6.71.](#page-109-1)c*[\(RS\\_E2E\\_08528,](#page-18-1)*

108 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Counter >= 15 ?

State-> Counter = 0 State->Counter ++

the Counter according to [Figure](#page-107-5) [6.68.](#page-107-5)c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

if ForwardStatus == E2E\_P\_REPEATED

<span id="page-107-0"></span>**6.6.3 Evaluation of the E2E-Check**

<span id="page-107-1"></span>**6.6.3.1 E2E\_P02Check**

tioned in the profile summary.

*[RS\\_E2E\\_08531\)](#page-22-0)*

[Figure](#page-108-0) [6.69,](#page-108-0) [Figure](#page-109-0) [6.70](#page-109-0) and [Figure](#page-109-1) [6.71.](#page-109-1)

any bit in Data.c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08531\)](#page-22-0)*

State->NewDataAvailable ==

State->WaitForFirstData ==

E2E\_P02Check(Config, State,

State->MaxDeltaCounter = min (State->MaxDeltaCounter++, 15)

TRUE

DataID = Config->DataIDList[ReceivedCounter]

[TRUE]

Checksum OK

[TRUE]

[FALSE]

return

State->Status = E2E\_P02\_processCounter

State->WaitForFirstData = FALSE

[FALSE]

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

State->LastValidCounter = ReceivedCounter

<span id="page-108-0"></span>State->Status= E2E\_P02STATUS\_INITIAL

**Figure 6.69: E2E\_P02Check** 109 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Status= E2E\_P02STATUS\_WRONGCRC

State->Status = E2E\_P02STATUS\_NONEWDATA

E2E\_P02\_process\_NoNewOrRepeatedDataCounter

-

 -

-

 - 

 -

 - -

- - 

 - - 

 -

 

TRUE

Data)

ReceivedCounter = ( \*(Data + 1) &0xF)

[TRUE]

[FALSE]

Checksum OK

CalcualtedCRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config->DataLength/8-1], DataID

[TRUE] [FALSE]

**Figure 6.70: Checksum OK**

<span id="page-109-0"></span>Calculate DeltaCounter

[TRUE]

DeltaCounter = ReceivedCounter - State- >LastValidCounter

<span id="page-109-1"></span>return

**Figure 6.71: Calculate Delta Counter**

110 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

0 ?

[FALSE]

return TRUE

DeltaCounter = DeltaCounter + 16

CalculatedCRC == Data[0]

> return FALSE

(sint8) DeltaCounter <

E2E\_P02\_handle\_ok\_and\_okSomeLost

return returnvalue

DeltaCounter = DeltaCounter + 16

**Figure 6.72: E2E Profile Check step "E2E\_P02\_process\_counter"**

Calculate DeltaCounter

DeltaCounter = ReceivedCounter - State->LastValidCounter

[FALSE]

[TRUE]

return DeltaCounter

**Figure 6.73: E2E Profile Check step "E2E\_P02\_process\_counter"**

111 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

(sint8) DeltaCounter < 0 ?

E2E\_P02STATUS\_WRONGSEQUENCE

DeltaCounter = E2E\_P02\_calculateDeltaCounter

[TRUE]

DeltaCounter > State>MaxDeltaCounter

[FALSE]

E2E\_P02\_process\_NoNewOrRepeatedDataCounter E2E\_P02\_handle\_wrongSequence returnvalue =

DeltaCounter == 0

[TRUE]

[FALSE]

returnvalue = E2E\_P02STATUS\_REPEATED returnvalue =

State-

15

State->NoNewOrRepeatedDataCounter += 1

[TRUE]

>NoNewOrRepeatedDataCounter <

**Figure 6.74: E2E Profile Check step "E2E\_P02\_process\_NoNewOrRepeatedDataCounter"**

State->NoNewOrRepeatedDataCounter = 0

State->SyncCounter = Config->SyncCounterInit

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

[TRUE]

State-> LastValidCounter = ReceivedCounter

**Figure 6.75: E2E Profile Check step "E2E\_P02\_handle\_wrongSequence"**

112 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->SyncCounter > 0

[FALSE]

[FALSE]

> State->SyncCounter > 0

DeltaCounter == 1

E2E\_P02STATUS\_OKSOMELOST

[FALSE]

[FALSE]

[TRUE]

[TRUE]

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

State->LastValidCounter = State->ReceivedCounter

State->LostData = DeltaCounter - 1

[FALSE]

State->SyncCounter -= 1

State->SyncCounter = Config->SyncCounterInit

ing actions are performed:

returnvalue = E2E\_P02STATUS\_OK

returnvalue = E2E\_P02STATUS\_SYNC returnvalue =

State->NoNewOrRepeatedDataCounter = 0

return returnvalue

**Figure 6.76: E2E Profile Check step "E2E\_P02\_handle\_ok\_and\_okSomeLost"**

First, the E2E\_P02Check() function increments the value MaxDeltaCounter by 1 up to maximum value 15. MaxDeltaCounter specifies the maximum allowed difference between two Counter values of two consecutively received valid messages. Note: MaxDeltaCounter is used in order to perform a plausibility check for the failure mode re-sequencing. If the flag NewDataAvailable is set, the E2E\_P02Check() function continues with the evaluation of the CRC. Otherwise, it returns with Status set to E2E\_P02STATUS\_NONEWDATA. To evaluate the correctness of the CRC, the follow-

113 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State-

[TRUE]

>NoNewOrRepeatedDataCounter <= Config->MaxNoNewOrRepeatedData

• The specific Data ID is determined using the value of the Counter as provided in

• Then the CRC is calculated over Data payload extended with the Data ID as last Byte: CalculatedCRC = Crc\_CalculateCRC8H2F() calculated over Data[1],

• Finally, the check for correctness of the received Data is performed by comparing

In case CRC in Data and CalculatedCRC do not match, the E2E\_P02Check() function returns with Status E2E\_P02STATUS\_WRONGCRC, otherwise it continues with

The flag WaitForFirstData specifies if the SW-C expects the first message after startup or after a timeout error. This flag should be set by the SW-C if the SW-C expects the first message e.g. after startup or after reinitialization due to error handling. This flag is allowed to be reset by the E2E\_P02Check() function only. The reception of the first message is a special event because no plausibility checks against previously received

If the flag WaitForFirstData is set by the SW-C, E2E\_P02Check() does not evaluate the Counter of Data and returns with Status E2E\_P02STATUS\_INITIAL. However, if the flag WaitForFirstData is reset (the SW-C does not expect the first message) the

For messages with a received Counter value within a valid range, the E2E\_P02Check() function returns either with E2E\_P02STATUS\_OK or E2E\_P02STATUS\_OKSOMELOST. In LostData, the number of missing messages

For messages with a received Counter value outside of a valid range, E2E\_P02Check() returns with one of the following states: E2E\_P02STATUS\_WRONGSEQUENCE or

<span id="page-113-0"></span>**[PRS\_E2E\_00135]** dIn E2E Profile 2, the local variable DeltaCounter shall be calculated by subtracting LastValidCounter from Counter in Data, considering an overflow

<span id="page-113-1"></span>**[PRS\_E2E\_00136]** dIn E2E Profile 2, MaxDeltaCounter shall specify the maximum allowed difference between two Counter values of two consecutively received valid

<span id="page-113-2"></span>**[PRS\_E2E\_00137]** dIn E2E Profile 2, MaxDeltaCounter shall be incremented by 1 every time the E2E\_P02Check() function is called, up to the maximum value of 15 (0xF).c

<span id="page-113-3"></span>**[PRS\_E2E\_00138]** dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_NONEWDATA if the attribute NewDataAvailable is FALSE.c*[\(RS\\_-](#page-18-1)*

114 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02Check() function evaluates the value of the Counter in Data.

since the most recently received valid message is provided to the SW-C.

Details on the calculation of DeltaCounter are depicted in Figure 7-12.

Data[2], ... Data[Config->DataLength/8-1], Data ID

CalculatedCRC with the value of CRC stored in Data.

Data.

further evaluation steps.

messages is performed.

E2E\_P02STATUS\_REPEATED.

messages.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

*[\(RS\\_E2E\\_08528\)](#page-18-1)*

*[E2E\\_08528\)](#page-18-1)*

due to the range of values [0...15].c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-114-0"></span>**[PRS\_E2E\_00139]** dIn E2E Profile 2, the E2E\_P02Check() function shall determine the specific Data ID from DataIDList using the Counter of the received Data as index.c

<span id="page-114-1"></span>**[PRS\_E2E\_00140]** dIn E2E Profile 2, the E2E\_P02Check() function shall calculate CalculatedCRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data

<span id="page-114-2"></span>**[PRS\_E2E\_00141]** dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_WRONGCRC if the calculated CalculatedCRC value differs from

<span id="page-114-3"></span>**[PRS\_E2E\_00142]** dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_INITIAL if the flag WaitForFirstData is TRUE.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-114-4"></span>**[PRS\_E2E\_00143]** dIn E2E Profile 2, the E2E\_P02Check() function shall clear the flag WaitForFirstData if it returns with Status E2E\_P02STATUS\_INITIAL.c*[\(RS\\_E2E\\_-](#page-18-1)*

For the first message after start up no plausibility check of the Counter is possible. Thus, at least a minimum number of messages need to be received in order to perform a check of the Counter values and in order to guarantee that at least one correct

if the calculated value of DeltaCounter exceeds the value of MaxDeltaCounter.c*[\(RS\\_-](#page-18-1)*

<span id="page-114-6"></span>**[PRS\_E2E\_00146]** dThe E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_REPEATED if the calculated DeltaCounter equals 0.c*[\(RS\\_-](#page-18-1)*

<span id="page-114-7"></span>**[PRS\_E2E\_00147]** dThe E2E\_P02Check() function shall set Status to

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State –> NoNewOrRepeatedDataCounter <=

115 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

buffer (Data) extended with the determined Data ID.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-114-5"></span>**[PRS\_E2E\_00145]** dThe E2E\_P02Check() function shall

• re-initialize SyncCounter with SyncCounterInit

E2E\_P02STATUS\_OK if the following conditions are true:

Config –> MaxNoNewOrRepeatedData); and

<span id="page-114-8"></span>**[PRS\_E2E\_00298]** dThe E2E\_P02Check() function shall

• the calculated DeltaCounter equals 1; and

• the SyncCounter equals 0.

• set Status to E2E\_P02STATUS\_WRONGSEQUENCE; and

*[\(RS\\_E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

message was received.

*[08528\)](#page-18-1)*

*[E2E\\_08528\)](#page-18-1)*

*[E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

the value of the CRC in Data.

• re-initialize SyncCounter with SyncCounterInit; and

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

<span id="page-115-3"></span>**[PRS\_E2E\_00299]** dThe E2E\_P02Check() function shall

Config MaxNoNewOrRepeatedData); and

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

RepeatedData)

following conditions are true:

• the SyncCounter exceeds 0.

MaxNoNewOrRepeatedData); and

equal to MaxDeltaCounter.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

• E2E\_P02STATUS\_OKSOMELOST; or

• the SyncCounter equals 0.

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_INITIAL; or

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

• set Status to E2E\_P02STATUS\_SYNC; if the following conditions are true:

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

• the value of the NoNewOrRepeatedDataCounter exceeds MaxNoNewOrRepeatedData. (i.e. State NoNewOrRepeatedDataCounter > Config MaxNoNewOr-

• decrement SyncCounter by 1 and set Status to E2E\_P02STATUS\_SYNC if the

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State NoNewOrRepeatedDataCounter =/<

<span id="page-115-0"></span>**[PRS\_E2E\_00148]** dThe E2E\_P02Check() function shall set Status to

• the calculated DeltaCounter is greater-than 1 but less-than or equal to MaxDelta-

• the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOr-RepeatedData (i.e. State NoNewOrRepeatedDataCounter =/< Config

<span id="page-115-1"></span>**[PRS\_E2E\_00149]** dThe E2E\_P02Check() function shall set the value LostData to (DeltaCounter - 1) if the calculated DeltaCounter is greater-than 1 but less-than or

<span id="page-115-2"></span>**[PRS\_E2E\_00150]** dThe E2E\_P02Check() function shall re-initialize MaxDeltaCounter

116 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02STATUS\_OKSOMELOST if the following conditions are true:

Counter (i.e. 1 < DeltaCounter =/< MaxDeltaCounter); and

with MaxDeltaCounterInit if it returns one of the following Status:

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

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-116-0"></span>**6.6.4 Profile Data Types**

<span id="page-116-1"></span>**6.6.4.1 Profile 2 Protect State Type**

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

<span id="page-116-2"></span>**[PRS\_E2E\_00151]** dThe E2E\_P02Check() function shall set LastValidCounter to

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

<span id="page-116-3"></span>**[PRS\_E2E\_00300]** dThe E2E\_P02Check() function shall reset the NoNewOrRe-

<span id="page-116-4"></span>**[PRS\_E2E\_00301]** dThe E2E\_P02Check() function shall increment NoNewOrRepeatedDataCounter by 1 if it returns the Status E2E\_P02STATUS\_NONEWDATA or E2E\_P02STATUS\_REPEATED up to the maximum value of Counter (i.e. 15 or 0xF).c

<span id="page-116-5"></span>**[PRS\_E2E\_00647]** dThe E2E\_P02Protect and E2E\_P02Forward functions 'state' shall

Counter Unsigned Integer Counter to be used for protecting the Data.

117 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

The initial value is 0. As the counter is incremented before sending, the first Data

will have the counter value 1

have the members defined in (see [Table](#page-116-6) [6.30\)](#page-116-6).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-116-6"></span>**Name State Type Description**

allowed difference between two counter values of consecutively received valid

correct Data ID and CRC) has been yet received after the receiver initialization or

be checked. This attribute is set by the E2E\_P02Check function caller, and not by

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a

which either (1) there was no new data, or

(2) when the data was repeated.

**Table 6.30: E2E Profile 2 Protect State Type**

<span id="page-117-3"></span>**[PRS\_E2E\_00648]** dThe E2E\_P02Check functions 'State' shall have the members de-

LastValidCounter Unsigned Integer Counter of last valid received message. MaxDeltaCounter Unsigned Integer MaxDeltaCounter specifies the maximum

WaitForFirstData Boolean If true, that means no correct data (with

NewDataAvailable Boolean Indicates that a new data is available to

LostData Unsigned Integer Number of data (messages) lost since re-

Status Enumeration Result of the verification of the Data, de-

SyncCounter Unsigned Integer Number of Data required for validating the

NoNewOrRepeatedData Unsigned Integer Amount of consecutive reception cycles in

**Table 6.31: E2E Profile 2 Check Status Type**

<span id="page-117-2"></span>**[PRS\_E2E\_00589]** dThe E2E\_P02Check functions 'State->Status' enumeration type shall consist of the following enumeration values (see [Table](#page-117-5) [6.32\)](#page-117-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

**Type**

118 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-117-1"></span>**6.6.4.3 Profile 2 Check Status Enumeration**

<span id="page-117-5"></span>**Name State**

messages.

reinitialization.

the function itself.

received counter.

**Description**

ception of last valid one.

termined by the Check function.

<span id="page-117-0"></span>**6.6.4.2 Profile 2 Check Status Type**

fined in (see [Table](#page-117-4) [6.31\)](#page-117-4).c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

<span id="page-117-4"></span>**Member Name Type Description**

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

communication medium, but the CRC is

The new data has been received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

ing to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

cording to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta-Counter =MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

counter is not finalized yet.

E2E\_P02STATUS\_OK OK The new data has been received accord-

E2E\_P02STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P02STATUS\_WRONGCRC Error The data has been received according to

Valid

E2E\_P02STATUS\_INITIAL Initial The new data has been received accord-

E2E\_P02STATUS\_REPEATED Error The new data has been received accord-

E2E\_P02STATUS\_OKSOMELOST OK The new data has been received ac-

119 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P02STATUS\_SYNC Not

tion.

incorrect.

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

An array of appropriately chosen Data IDs for protection against masquerading.

counter values of two consecutively re-

peated Data which the receiver does not expect to exceed under normal communi-

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a

ray in bits. It shall be: 0 <= Offset <= DataLength-(2\*8).Note that if the receiver does not receive new Data at a consecutive read, then the receiver increments the

E2E\_P02STATUS\_WRONGSEQUENCE Error The new data has been received ac-

**Table 6.32: E2E Profile 2 Check Status Enumeration**

<span id="page-119-2"></span>**[PRS\_E2E\_00667]** dThe E2E\_P02Protect, E2E\_P02Forward and E2E\_P02Check functions 'Config' shall have the following members defined in (see [Table](#page-119-3) [6.33\)](#page-119-3).c*[\(RS\\_-](#page-18-1)*

DataLength Unsigned Integer Length of Data, in bits. The value shall be

MaxDeltaCounterInit Unsigned Integer Initial maximum allowed gap between two

MaxNoNewOrRepeatedData Unsigned Integer The maximum amount of missing or re-

SyncCounterInit Unsigned Integer Number of Data required for validating the

Offset Unsigned Integer Offset of the E2E header in the Data[] ar-

**Table 6.33: E2E Profile 2 Configuration Type**

120 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

a multiple of 8.

ceived valid Data.

cation conditions.

received counter.

tolerance by 1.

<span id="page-119-0"></span>**6.6.4.4 Profile 2 Configuration Type**

<span id="page-119-3"></span>**Member Name Type Description**

Array

DataIDList Unsigned Integer

<span id="page-119-1"></span>**6.6.5 E2E Profile 2 Protocol Examples**

*[E2E\\_08528\)](#page-18-1)*

0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

**E2E\_P02ConfigType field Value** DataLength 64

MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P02ProtectStateType field Value** Counter 0

**Counter DataID Byte**

*CRC 4 bit*

*Data + 4 bit Counter*

incremented before usage):

DataIDList 0x01, 0x02, 0x03, 0x04,

**Table 6.34: E2E Profile 2 protocol example configuration**

**Table 6.35: E2E Profile 2 example state initialization**

Result data of E2E\_P02Protect() with data equals all zeros (0x00), counter starting with 1 (note: first used counter is 1, although counter field is initialized with 0, as counter is

 0x02 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x03 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x04 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x05 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 0x06 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x07 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x08 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 0x09 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x0a 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x0c 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 0x0e 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x0f 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x10 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 0x01 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.36: E2E Profile 2 example protect result**

121 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**0 1 2 3 4 5 6 7**

*Data*

<span id="page-121-0"></span>**6.7 Specification of E2E Profile 4**

<span id="page-121-3"></span>*[RS\\_E2E\\_08548,](#page-27-5) [RS\\_E2E\\_08549,](#page-28-0) [RS\\_E2E\\_08550\)](#page-28-1)*

Length 16 bits, to support dynamic-size data.

Data ID 32-bits, unique system-wide.

The specification of the profile uses the following placeholders:

P04LENGTH\_POS 0 P04LENGTH\_LEN 2 P04COUNTER\_POS 2 P04COUNTER\_LEN 2 P04DATAID\_POS 4 P04DATAID\_LEN 4 P04CRC\_POS 8 P04CRC\_LEN 4

For behavior and flowcharts of E2E Profile 04 see [section](#page-34-0) [6.3.](#page-34-0)

**Placeholder Replacement**

**Control field Description**

Counter 16-bits.

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-121-1"></span>**6.7.1 Header Layout**

multiple of 1 byte.

<span id="page-121-2"></span>**[PRS\_E2E\_00372]** dProfile 4 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Ta](#page-121-3)[ble](#page-121-3) [6.37\)](#page-121-3).c*[\(RS\\_E2E\\_08527,](#page-18-2) [RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_-](#page-27-0) [E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4)*

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided

**Table 6.37: E2E Profile 4 mechanisms**

For details of CRC calculation, the usage of start values and XOR values see

P04CALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.38: Profile 4-specific data**

In the E2E Profile 4, the user data layout (of the data to be protected) is not constrained by E2E Profile 4 - there is only a requirement that the length of data to be protected is

122 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCPIP.

by CRC library.

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that Length is >= MinDataLength. The value shall be <= 4096\*8 (4kB) and

checks that DataLength is <= MinDataLength. The value shall be <= 4096\*8 (4kB)

counter values of two consecutively re-

and it shall be >= MinDataLength

shall be >= 12\*8

ceived valid Data.

The header of the E2E Profile 4 has one fixed layout, as follows:

1. Big Endian (most significant byte first) - imposed by profile

<span id="page-122-2"></span>**Member Name Type Description**

E2E header fields (e.g. E2E Counter) are encoded as:

the offset of the entire E2E header.

<span id="page-122-0"></span>**6.7.2 Profile 4 Configuration Type**

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

**Figure 6.77: E2E Profile 4 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

For example, the 16 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

The header can be placed at a specific location in the protected data, by configuring

<span id="page-122-1"></span>**[PRS\_E2E\_00651]** dThe E2E\_P04Protect, E2E\_P04Forward and E2E\_P04Check functions 'Config' shall have the following members defined in (see [Table](#page-122-2) [6.39\)](#page-122-2).c*[\(RS\\_-](#page-18-1)*

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

**Table 6.39: E2E Profile 4 Configuration Type**

123 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

2. LSB First (least significant bit within byte first) - imposed by TCPIP bus

<span id="page-123-0"></span>**6.7.3 E2E Profile 4 Protocol Examples**

actual data bytes), offset = 0, counter = 0:

to be different:

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.40: E2E Profile 4 protocol example configuration**

**Table 6.41: E2E Profile 4 example state initialization**

Result data of E2E\_P04Protect() with short data length (length 16 bytes, means 4

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x10 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x86 0x2b 0x05 0x56 0x00 0x00 0x00 0x00

**Table 6.42: E2E Profile 4 example short**

Result data of E2E\_P04Protect() with minimum data length (4 data bytes), offset = 64

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x18 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x69 0xd7 0x50 0x2e 0x00 0x00 0x00 0x00

**Table 6.43: E2E Profile 4 example short with SOME/IP use case**

124 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P04ConfigType field Value**

**E2E\_P04ProtectStateType field Value** Counter 0

**Field** *Length Counter DataID*

**Field** *CRC Data*

**Field** *Length Counter DataID*

**Field** *CRC Data*

(as with SOME/IP header use case), datalength = 24, counter = 0:

**Field** *Data (upper header)*

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 96 MaxDataLength 32768 MaxDeltaCounter 1

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

<span id="page-124-0"></span>**6.8 Specification of E2E Profile 5**

**Control field Description**

Counter 8 bits. (explicitly sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID, CRC Masquerading Data ID, CRC

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[3\]](#page-14-5).

subset of the receivers

<span id="page-124-2"></span>*[RS\\_E2E\\_08548,](#page-27-5) [RS\\_E2E\\_08549\)](#page-28-0)*

<span id="page-124-1"></span>**[PRS\_E2E\_00394]** dProfile 5 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Table](#page-124-2) [6.44\)](#page-124-2).c*[\(RS\\_E2E\\_08527,](#page-18-2) [RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_-](#page-27-0) [E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4)*

CRC 16 bits, polynomial in normal form 0x1021 (Autosar notation), provided by CRC library. (explicitly sent)

**Table 6.44: E2E Profile 5 mechanisms**

Data ID 16 bits, unique system-wide. (implicitly sent)E2E

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

The specification of the profile uses the following placeholders:

P05LENGTH\_POS 0 P05LENGTH\_LEN 0 P05COUNTER\_POS 2 P05COUNTER\_LEN 1 P05DATAID\_POS 0

**Placeholder Replacement**

**Table 6.45: Detectable communication faults using Profile 5**

For details of CRC calculation, the usage of start values and XOR values see

P05DATAID\_LEN 0 P05CRC\_POS 0 P05CRC\_LEN 2

The header of the E2E Profile 5 has one fixed layout, as follows:

header fields - imposed by profile

<span id="page-125-0"></span>**6.8.1 Header layout**

multiple of 1 byte.

<span id="page-125-1"></span>**6.8.1.1 Counter**

as a normal counter value.

<span id="page-125-2"></span>**6.8.1.2 Data ID**

element.

P05CALCULATE\_CRC Crc\_CalculateCRC16()

**Table 6.46: Profile 5-specific data**

In the E2E Profile 5, the user data layout (of the data to be protected) is not constrained by E2E Profile 5 - there is only a requirement, that the length of data to be protected is

**Figure 6.78: E2E Profile 5 header**

The bit numbering shown above represents the order in which bits are transmitted. The

1. Little Endian (least significant byte first) applicable for both implicit and explicit

2. MSB First (most significant bit within byte first) - imposed by FlexrayCAN bus.

In E2E Profile 5, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-125-3"></span>**[PRS\_E2E\_00397]** dIn E2E Profile 5, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Note :The counter value 0xFF is not reserved as a special invalid value, but it is used

The unique Data IDs are to verify the identity of each transmitted safety-related data

126 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

<span id="page-126-6"></span>**[PRS\_E2E\_00399]** dIn the E2E Profile 5, the Data ID shall be implicitly transmitted, by

<span id="page-126-7"></span>**[PRS\_E2E\_UC\_00463]** dIn the E2E profile 5, the Data IDs should be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

E2E Profile 5 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

<span id="page-126-4"></span>**[PRS\_E2E\_00400]** dE2E Profile 5 shall use the Crc\_CalculateCRC16() function of the SWS CRC Supervision for calculating the CRC (Polynomial: 0x1021; Autosar nota-

<span id="page-126-5"></span>**[PRS\_E2E\_00401]** dIn E2E Profile 5, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended at the end with

The function E2E\_P05Protect() performs the steps as specified by the following dia-

127 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

adding the Data ID after the user data in the CRC calculation.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

different data).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

checked by E2E Supervision using Data ID.

tion).c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-126-2"></span>**6.8.2 Creation of the E2E-Header**

<span id="page-126-3"></span>**6.8.2.1 E2E\_P05Protect**

grams (see also [section](#page-34-0) [6.3\)](#page-34-0).

the Data ID.c*[\(RS\\_E2E\\_08539,](#page-23-0) [RS\\_E2E\\_08531\)](#page-22-0)*

In Profile 5 there is no explicit transmission of the length.

ID.

<span id="page-126-0"></span>**6.8.1.3 Length**

<span id="page-126-1"></span>**6.8.1.4 CRC**

Hamming Distance.

The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 6).

<span id="page-127-0"></span>**[PRS\_E2E\_00403]** dThe function E2E\_P05Protect() shall have the overall behavior as shown in [Figure](#page-127-4) [6.79.](#page-127-4)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Verify inputs of the protect function

> > Compute offset

[input ok]

Write Counter

Compute CRC

Write CRC

Increment Counter

<span id="page-127-4"></span>return E2E\_E\_OK

E2E\_P05Protect() shall behave as shown in [Figure](#page-37-2) [6.3.](#page-37-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

**Figure 6.79: E2E Profile 5 Protect**

<span id="page-127-1"></span>**[PRS\_E2E\_00404]** dThe step "Verify inputs of the protect function" in

<span id="page-127-3"></span>**[PRS\_E2E\_00469]** dThe step "Compute offset" in E2E\_P05Protect(), E2E\_P05Forward() and E2E\_P05Check() shall behave as shown in [Figure](#page-37-3) [6.4.](#page-37-3)c

<span id="page-127-2"></span>**[PRS\_E2E\_00405]** dThe step "Write Counter" in E2E\_P05Protect() shall behave as

128 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

return

shown in [Figure](#page-38-5) [6.6.](#page-38-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_E\_INPUTERR\_NULL

[null input]

return

E2E\_E\_INPUTERR\_WRONG

Length)

E2E\_P05Protect(Config, State, Data,

[wrong input]

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

<span id="page-128-1"></span>**[PRS\_E2E\_00406]** dThe step "Compute CRC" in E2E\_P05Protect() and in E2E\_P05Check shall behave as shown in [Figure](#page-128-5) [6.80.](#page-128-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Config->Offset > 0

[TRUE] [FALSE]

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-128-5"></span>ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.80: E2E Profile 5 Protect and Check step "Compute CRC"**

<span id="page-128-2"></span>**[PRS\_E2E\_00407]** dThe step "Write CRC" in E2E\_P05Protect() and

<span id="page-128-3"></span>**[PRS\_E2E\_00409]** dThe step "Increment Counter" in E2E\_P05Protect() and

The E2E\_P05Forward() function of E2E Profile 5 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P05Protect(). The function E2E\_P05Forward() performs the steps as specified by the following diagrams

<span id="page-128-4"></span>**[PRS\_E2E\_00639]** dThe function E2E\_P05Forward() shall have the overall behavior

129 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P05Forward() shall behave as shown in [Figure](#page-39-2) [6.9.](#page-39-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_P05Forward() shall behave as shown in [Figure](#page-40-3) [6.10.](#page-40-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_P05Check()

<span id="page-128-0"></span>**6.8.2.2 E2E\_P05Forward**

(see also [section](#page-34-0) [6.3\)](#page-34-0).

as shown in [Figure](#page-129-2) [6.81.](#page-129-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P05Protect()

E2E\_P05Forward(Config, State, Data, Length,

Verify inputs of the protect function

Compute offset

Write Counter

Compute CRC

Write CRC

Increment Counter

<span id="page-129-2"></span>return E2E\_E\_OK

**Figure 6.81: E2E Profile 5 Forward**

<span id="page-129-0"></span>**[PRS\_E2E\_00619]** dThe step "Verify inputs of the forward function" in

<span id="page-129-1"></span>**[PRS\_E2E\_00620]** dThe step "Write Counter" in E2E\_P05Forward() shall behave as

130 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P05Forward() shall behave as shown in [Figure](#page-42-2) [6.12.](#page-42-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

ForwardStatus )

return

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.8.2.1](#page-126-3)

• "Compute Offset" see [\[PRS\\_E2E\\_00469\]](#page-127-3)

• "Increment Counter" see [\[PRS\\_E2E\\_00409\]](#page-128-3)

• "Write CRC" see [\[PRS\\_E2E\\_00407\]](#page-128-2)

shown in [Figure](#page-42-3) [6.13.](#page-42-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[FALSE]

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1) & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1)>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-130-2"></span>**[PRS\_E2E\_00621]** dThe step "Compute CRC" in E2E\_P05Forward() shall behave as shown in [Figure](#page-130-3) [6.82.](#page-130-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Config->Offset > 0

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

[FALSE]

[TRUE]

<span id="page-130-3"></span>**Figure 6.82: E2E Profile 5 Forward step "Compute CRC"**

The function E2E\_P05Check() performs the actions as specified by the following dia-

131 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

E2E\_P05Forward()

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-130-0"></span>**6.8.3 Evaluation of the E2E-Header**

<span id="page-130-1"></span>**6.8.3.1 E2E\_P05Check**

grams (see also [section](#page-34-0) [6.3\)](#page-34-0).

<span id="page-131-3"></span>**[PRS\_E2E\_00411]** dThe function E2E\_P05Check() shall have the overall behavior as shown in [Figure](#page-131-8) [6.83.](#page-131-8)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Verify inputs of the check function

> > NewDataAvailable == TRUE

Read Counter

Compute offset

[TRUE]

Read CRC

Compute CRC

Do checks

**Figure 6.83: E2E Profile 5 Check**

<span id="page-131-4"></span>**[PRS\_E2E\_00412]** dThe step "Verify inputs of the check function" in E2E\_P05Check()

<span id="page-131-5"></span>**[PRS\_E2E\_00413]** dThe step "Read Counter" in E2E\_P05Check() shall behave as

<span id="page-131-6"></span>**[PRS\_E2E\_00414]** dThe step "Read CRC" in E2E\_P05Check() shall behave as shown

<span id="page-131-7"></span>**[PRS\_E2E\_00416]** dThe step "Do Checks' in E2E\_P05Check() shall behave as shown

<span id="page-131-2"></span>**[PRS\_E2E\_00652]** dThe E2E\_P05Protect and E2E\_P05Forward functions 'state' shall

132 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

have the members defined in (see [Table](#page-131-9) [6.47\)](#page-131-9).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-131-9"></span>**Name State Type Description**

return

E2E\_E\_INPUTERR\_NULL

shown in [Figure](#page-46-2) [6.18.](#page-46-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

in [Figure](#page-47-2) [6.20.](#page-47-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

in [Figure](#page-47-3) [6.21.](#page-47-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-131-1"></span>**6.8.4.1 Profile 5 Protect State Type**

<span id="page-131-0"></span>**6.8.4 Profile Data Types**

[null input]

[FALSE]

shall behave as shown in [Figure](#page-45-2) [6.16.](#page-45-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-131-8"></span>return E2E\_E\_OK

return

E2E\_E\_INPUTERR\_WRONG

E2E\_P05Check(Config, State, Data, Length)

[wrong input] [input ok]

Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P05Protect() is called, it incre-

cycle, determined by the Check function.

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

which was incremented by 1).

to E2E\_P05STATUS\_REPEATED.

ments the counter up to 0xFF.

Counter Unsigned Integer Counter to be used for protecting the next

**Table 6.47: E2E Profile 5 Protect State Type**

<span id="page-132-3"></span>**[PRS\_E2E\_00653]** dThe E2E\_P05Check functions 'State' shall have the members de-

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

**Table 6.48: E2E Profile 5 Check Status Type**

<span id="page-132-2"></span>**[PRS\_E2E\_00591]** dThe E2E\_P05Check functions 'State->Status' enumeration type shall consist the following enumeration values (see [Table](#page-132-5) [6.49\)](#page-132-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

**Type**

E2E\_P05STATUS\_OK OK The checks of the Data in this cycle

E2E\_P05STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P05STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P05STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P05STATUS\_OKSOMELOST OK The checks of the Data in this cycle

133 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Description**

wrong Data ID).

configured delta).

tition.

<span id="page-132-0"></span>**6.8.4.2 Profile 5 Check Status Type**

fined in (see [Table](#page-132-4) [6.48\)](#page-132-4).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-132-1"></span>**6.8.4.3 Profile 5 Check Status Enumeration**

<span id="page-132-5"></span>**Name State**

<span id="page-132-4"></span>**Member Name State Type Description**

successful, with the exception of counter jump, which changed more than the al-

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= DataLength-(3\*8). Example: If Offset equals 8, then the low byte of the E2E Crc (16 bit) is written to Byte 1, the

high Byte is written to Byte 2.

ceived valid Data.

<= 4096\*8 (4kB) and shall be >= 3\*8

counter values of two consecutively re-

E2E\_P05STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.49: E2E Profile 5 Check Status Enumeration**

<span id="page-133-2"></span>**[PRS\_E2E\_00654]** dThe E2E\_P05Protect, E2E\_P05Forward and E2E\_P05Check functions 'Config' shall have the following members defined in (see [Table](#page-133-3) [6.50\)](#page-133-3).c*[\(RS\\_-](#page-18-1)*

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

DataLength Unsigned Integer Length of Data, in bits. The value shall be

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

**Table 6.50: E2E Profile 5 Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.51: E2E Profile 5 protocol example configuration**

134 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P05ConfigType field Value** DataID 0x1234 Offset 0x0000 DataLength 24 MaxDeltaCounter 1

**E2E\_P05ProtectStateType field Value**

<span id="page-133-0"></span>**6.8.4.4 Profile 5 Configuration Type**

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537,](#page-23-1) [RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-133-1"></span>**6.8.5 E2E Profile 5 Protocol Examples**

to be different:

<span id="page-133-3"></span>**Member Name Type Description**

lowed delta

Counter 0

**Field** *CRC Counter Data*

**Field** *CRC Counter Data*

**Field** *Data (upper header)*

<span id="page-134-0"></span>**6.9 Specification of E2E Profile 6**

**Control field Description**

Counter 8-bits. (explicitly sent)

<span id="page-134-2"></span>*[RS\\_E2E\\_08548,](#page-27-5) [RS\\_E2E\\_08549\)](#page-28-0)*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

data bytes), offset = 0, counter = 0:

**Table 6.52: E2E Profile 5 example state initialization**

Result data of E2E\_P05Protect() with short data length (length 8 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x01c 0xca 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.53: E2E Profile 5 example short**

Result data of E2E\_P05Protect() with short data length (length 16 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x28 0x91 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.54: E2E Profile 5 example short with SOME/IP use case**

<span id="page-134-1"></span>**[PRS\_E2E\_00479]** dProfile 6 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Ta](#page-134-2)[ble](#page-134-2) [6.55\)](#page-134-2).c*[\(RS\\_E2E\\_08527,](#page-18-2) [RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_-](#page-27-0) [E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4)*

Length 16 bits, to support dynamic-size data. (explicitly sent)

Data ID 16-bits, unique system-wide. (implicitly sent)

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

CRC 16-bits, polynomial in normal form 0x1021 (Autosar nota-

**Table 6.55: E2E Profile 6 mechanisms**

135 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

tion), provided by CRC library. (explicitly sent)

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-135-0"></span>**6.9.1 Header layout**

multiple of 1 byte.

subset of the receivers

Masquerading Data ID, CRC

Blocking access to a communication channel Counter (loss or timeout)

The specification of the profile uses the following placeholders:

P06LENGTH\_POS 2 P06LENGTH\_LEN 2 P06COUNTER\_POS 4 P06COUNTER\_LEN 1 P06DATAID\_POS 0 P06DATAID\_LEN 0 P06CRC\_POS 0 P06CRC\_LEN 2

The header of the E2E Profile 6 has one fixed layout, as follows:

**Placeholder Replacement**

P06CALCULATE\_CRC Crc\_CalculateCRC16()

**Table 6.57: Profile 6-specific data**

In the E2E Profile 6, the user data layout (of the data to be protected) is not constrained by E2E Profile 6 - there is only a requirement that the length of data to be protected is

136 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Table 6.56: Detectable communication faults using Profile 6**

For details of CRC calculation, the usage of start values and XOR values see

**Figure 6.84: E2E Profile 6 header**

The bit numbering shown above represents the order in which bits are transmitted. The

1. Big Endian (most significant byte first), applicable for both implicit and explicit

In E2E Profile 6, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

<span id="page-136-2"></span>**[PRS\_E2E\_00417]** dIn E2E Profile 6, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Note that the counter value 0xFF is not reserved as a special invalid value, but it is

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

<span id="page-136-3"></span>**[PRS\_E2E\_00419]** dIn the E2E Profile 6, the Data ID shall be implicitly transmitted, by

<span id="page-136-4"></span>**[PRS\_E2E\_UC\_00464]** dIn the E2E profile 6, the Data IDs should be globally unique within the network of communicating system (made of several ECUs each sending

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

137 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

adding the Data ID after the user data in the CRC calculation.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 5).

2. LSB First (least significant bit within byte first) - imposed by TCP/IP bus

E2E header fields (e.g. E2E Counter) are encoded as:

header fields - imposed by profile

<span id="page-136-0"></span>**6.9.1.1 Counter**

used as a normal counter value.

different data).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

following document sections.

<span id="page-136-1"></span>**6.9.1.2 Data ID**

element.

ID.

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

In Profile 6 the length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. In Profile 6 there is an explicit transmission of the length. The Length includes user data

E2E Profile 6 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

<span id="page-137-4"></span>**[PRS\_E2E\_00420]** dE2E Profile 6 shall use the Crc\_CalculateCRC16() function of the SWS CRC Supervision for calculating the CRC (Polynomial: 0x1021; Autosar nota-

<span id="page-137-5"></span>**[PRS\_E2E\_00421]** dIn E2E Profile 6, the CRC shall be calculated over the entire E2E header (excluding the CRC bytes), including the user data extended with the Data ID.c

The function E2E\_P06Protect() performs the steps as specified by the following dia-

138 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

checked by E2E Supervision using Data ID.

+ E2E Header (CRC + Counter + Length).

tion).c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

*[\(RS\\_E2E\\_08539,](#page-23-0) [RS\\_E2E\\_08531\)](#page-22-0)*

<span id="page-137-2"></span>**6.9.2 Creation of E2E-Header**

<span id="page-137-3"></span>**6.9.2.1 E2E\_P06Protect**

grams (see also [section](#page-34-0) [6.3\)](#page-34-0).

<span id="page-137-0"></span>**6.9.1.3 Length**

<span id="page-137-1"></span>**6.9.1.4 CRC**

Hamming Distance.

<span id="page-138-0"></span>**[PRS\_E2E\_00423]** dThe function E2E\_P06Protect() shall have the overall behavior as shown in [Figure](#page-138-5) [6.85.](#page-138-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)* E2E\_P06Protect(Config, State, Data,

> Verify inputs of the protect function

> > [input ok]

Compute offset

Write Counter

Write Length

Compute CRC

Write CRC

Increment Counter

**Figure 6.85: E2E Profile 6 Protect**

<span id="page-138-1"></span>**[PRS\_E2E\_00424]** dThe step "Verify inputs of the protect function" in

<span id="page-138-4"></span>**[PRS\_E2E\_00470]** dThe step "Compute offset" in E2E\_P06Protect(), E2E\_P06Forward() and E2E\_P06Check() shall behave as shown in [Figure](#page-37-3) [6.4.](#page-37-3)c

<span id="page-138-2"></span>**[PRS\_E2E\_00425]** dThe step "Write Length" in E2E\_P06Protect() and

<span id="page-138-3"></span>**[PRS\_E2E\_00426]** dThe step "Write Counter" in E2E\_P06Protect() shall behave as

139 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P06Protect() shall behave as shown in [Figure](#page-37-2) [6.3.](#page-37-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_P06Forward() shall behave as shown in [Figure](#page-38-4) [6.5.](#page-38-4)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

return

E2E\_E\_INPUTERR\_WRONG

[wrong input]

<span id="page-138-5"></span>return E2E\_E\_OK

return

shown in [Figure](#page-38-5) [6.6.](#page-38-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_E\_INPUTERR\_NULL

[null input] Length)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

<span id="page-139-1"></span>**[PRS\_E2E\_00427]** dThe step "Compute CRC" in E2E\_P06Protect() and E2E\_P06Check() shall behave as shown in [Figure](#page-139-5) [6.86.](#page-139-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Config->Offset > 0

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-139-5"></span>ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.86: E2E Profile 6 Protect and Check step "Compute CRC"**

<span id="page-139-2"></span>**[PRS\_E2E\_00428]** dThe step "Write CRC" in E2E\_P06Protect() and

<span id="page-139-3"></span>**[PRS\_E2E\_00429]** dThe step "Increment Counter" in E2E\_P06Protect() and

The E2E\_P06Forward() function of E2E Profile 6 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P06Protect(). The function E2E\_P06Forward() performs the steps as specified by the following diagrams

<span id="page-139-4"></span>**[PRS\_E2E\_00622]** dThe function E2E\_P06Forward() shall have the overall behavior

140 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P06Forward() shall behave as shown in [Figure](#page-39-2) [6.9.](#page-39-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_P06Forward() shall behave as shown in [Figure](#page-40-3) [6.10.](#page-40-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_P06Protect()

<span id="page-139-0"></span>**6.9.2.2 E2E\_P06Forward**

(see also [section](#page-34-0) [6.3\)](#page-34-0).

as shown in [Figure](#page-140-2) [6.87.](#page-140-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

E2E\_P06Check()

E2E\_P06Forward(Config, State, Data, Length,

Verify inputs of the protect function

Compute offset

[input ok]

Write Counter

Write Length

Compute CRC

Write CRC

Increment Counter

<span id="page-140-2"></span>return E2E\_E\_OK

**Figure 6.87: E2E Profile 6 Forward**

<span id="page-140-0"></span>**[PRS\_E2E\_00623]** dThe step "Verify inputs of the forward function" in

<span id="page-140-1"></span>**[PRS\_E2E\_00624]** dThe step "Write Counter" in E2E\_P06Forward() shall behave as

141 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P06Forward() shall behave as shown in [Figure](#page-42-2) [6.12.](#page-42-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

ForwardStatus)

return

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.9.2.1](#page-137-3)

• "Compute Offset" see [\[PRS\\_E2E\\_00470\]](#page-138-4)

• "Increment Counter" see [\[PRS\\_E2E\\_00429\]](#page-139-3)

• "Write Length" see [\[PRS\\_E2E\\_00425\]](#page-138-2)

• "Write CRC" see [\[PRS\\_E2E\\_00428\]](#page-139-2)

shown in [Figure](#page-42-3) [6.13.](#page-42-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1)>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1) & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-141-2"></span>**[PRS\_E2E\_00625]** dThe step "Compute CRC" in E2E\_P06Forward() shall behave as shown in [Figure](#page-141-3) [6.88.](#page-141-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Config->Offset > 0

> > [TRUE]

<span id="page-141-3"></span>**Figure 6.88: E2E Profile 6 Forward step "Compute CRC"**

The function E2E\_P06Check() performs the actions as specified by the following dia-

142 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

E2E\_P06Forward()

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

[FALSE]

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-141-0"></span>**6.9.3 Evaluation of E2E-Header**

<span id="page-141-1"></span>**6.9.3.1 E2E\_P06Check**

grams (see also [section](#page-34-0) [6.3\)](#page-34-0).

<span id="page-142-0"></span>**[PRS\_E2E\_00430]** dThe function E2E\_P06Check() shall have the overall behavior as shown in [Figure](#page-142-6) [6.89.](#page-142-6)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Length)

NewDataAvailable == TRUE

Verify inputs of the check function

input] [null

ok]

[FALSE]

input] [input

Read Length

Compute offset

[TRUE]

Read Counter

Read CRC

Compute CRC

Do checks

return

E2E\_E\_INPUTERR\_NULL

shown in [Figure](#page-45-2) [6.16.](#page-45-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

shown in [Figure](#page-45-3) [6.17.](#page-45-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

shown in [Figure](#page-46-2) [6.18.](#page-46-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

in [Figure](#page-47-2) [6.20.](#page-47-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

in [Figure](#page-47-3) [6.21.](#page-47-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-142-6"></span>return E2E\_E\_OK

**Figure 6.89: E2E Profile 6 Check**

<span id="page-142-1"></span>**[PRS\_E2E\_00431]** dThe step "Verify Inputs" in E2E\_P06Check() shall behave as

<span id="page-142-2"></span>**[PRS\_E2E\_00432]** dThe step "Read Length" in E2E\_P06Check() shall behave as

<span id="page-142-3"></span>**[PRS\_E2E\_00433]** dThe step "Read Counter" in E2E\_P06Check() shall behave as

<span id="page-142-4"></span>**[PRS\_E2E\_00434]** dThe step "Read CRC" in E2E\_P06Check() shall behave as shown

<span id="page-142-5"></span>**[PRS\_E2E\_00436]** dThe step "Do Checks" in E2E\_P06Check() shall behave as shown

143 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

return

E2E\_E\_INPUTERR\_WRONG

E2E\_P06Check(Config, State, Data,

[wrong

initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P06Protect() is called, it increments the counter up to 0xFF. After the maximum value is reached, the next value is 0x0. The

cycle, determined by the Check function.

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

which was incremented by 1).

to E2E\_P06STATUS\_REPEATED.

overflow is not reported to the caller.

<span id="page-143-0"></span>**6.9.4 Profile Data Types**

<span id="page-143-1"></span>**6.9.4.1 Profile 6 Protect State Type**

<span id="page-143-2"></span>**6.9.4.2 Profile 6 Check Status Type**

fined in (see [Table](#page-143-8) [6.59\)](#page-143-8).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-143-3"></span>**6.9.4.3 Profile 6 Check Status Enumeration**

<span id="page-143-9"></span>**Name State**

<span id="page-143-8"></span>**Member Name Type Description**

<span id="page-143-5"></span>**[PRS\_E2E\_00655]** dThe E2E\_P06Protect and E2E\_P06Forward functions 'state' shall

Counter Unsigned Integer Counter to be used for protecting the next Data. The

**Table 6.58: E2E Profile 6 Protect State Type**

<span id="page-143-6"></span>**[PRS\_E2E\_00656]** dThe E2E\_P06Check functions 'State' shall have the members de-

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

**Table 6.59: E2E Profile 6 Check Status Type**

<span id="page-143-4"></span>**[PRS\_E2E\_00592]** dThe E2E\_P06Check functions 'State->Status' enumeration type shall consist of the following enumeration values (see [Table](#page-143-9) [6.60\)](#page-143-9).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

**Type**

E2E\_P06STATUS\_OK OK The checks of the Data in this cycle

E2E\_P06STATUS\_NONEWDATA Error The Check function has been invoked but

144 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Description**

have the members defined in (see [Table](#page-143-7) [6.58\)](#page-143-7).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-143-7"></span>**Name Type Description**

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(5\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2. This may be considered similar to

is >= MinDataLength. The value shall be <= 4096\*8

ength is <= MinDataLength. The value shall be <=

two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDelta-Counter is 3, then at the next reception the receiver can

4096\*8 (4kB) and it shall be >= MinDataLength

accept Counters with values 2, 3 or 4.

wrong Data ID).

configured delta).

lowed delta

E2E\_P06STATUS\_REPEATED.

(4kB) and shall be >= 5\*8

tition.

E2E\_P06STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P06STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P06STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P06STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.60: E2E Profile 6 Check Status Enumeration**

<span id="page-144-1"></span>**[PRS\_E2E\_00657]** dThe E2E\_P06Protect, E2E\_P06Forward and E2E\_P06Check functions 'Config' shall have the following members defined in (see [Table](#page-144-2) [6.61\)](#page-144-2).c*[\(RS\\_-](#page-18-1)*

Offset Unsigned Integer Bit offset of the first bit of the E2E header from the

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E checks that Length

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E checks that DataL-

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter values of

**Table 6.61: E2E Profile 6 Configuration Type**

145 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

DataID Unsigned Integer A system-unique identifier of the Data.

<span id="page-144-0"></span>**6.9.4.4 Profile 6 Configuration Type**

<span id="page-144-2"></span>**Member Name State Type Description**

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

<span id="page-145-0"></span>**6.9.5 E2E Profile 6 Protocol Examples**

data bytes), offset = 0, counter = 0:

to be different:

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.62: E2E Profile 6 protocol example configuration**

**Table 6.63: E2E Profile 6 example state initialization**

Result data of E2E\_P06Protect() with short data length (length 8 bytes, with 3 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0xb1 0x55 0x00 0x08 0x00 0x00 0x00 0x00

**Table 6.64: E2E Profile 6 example short**

Result data of E2E\_P06Protect() with short data length (length 16 bytes, with 3 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x4e 0xb7 0x00 0x10 0x00 0x00 0x00 0x00

**Table 6.65: E2E Profile 6 example short with SOME/IP use case**

<span id="page-145-2"></span>**[PRS\_E2E\_00480]** dProfile 7 shall provide the following control fields, transmitted at [r](#page-146-1)untime together with the protected data: Length, Counter, CRC, Data ID (see [Ta-](#page-146-1)

146 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *CRC Length Counter Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

**Field** *CRC Length Counter Data*

**Field** *Data (upper header)*

<span id="page-145-1"></span>**6.10 Specification of E2E Profile 7**

**E2E\_P06ConfigType field Value** DataID 0x1234 Offset 0x0000 MinDataLength 40 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P06ProtectStateType field Value** Counter 0

[ble](#page-146-1) [6.66\)](#page-146-1).c*[\(RS\\_E2E\\_08527,](#page-18-2) [RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_-](#page-27-0) [E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4)*

CRC 64 bits, polynomial in normal form 0x42F0E1EBA9EA3693, pro-

**Table 6.66: E2E Profile 7 mechanisms**

For details of CRC calculation, the usage of start values and XOR values see

Note: This CRC polynomial is also known as "CRC-64 (ECMA)".

vided by CRC library.

**Placeholder Replacement**

P07CALCULATE\_CRC Crc\_CalculateCRC64()

**Table 6.67: Profile 7-specific data**

In the E2E Profile 7, the user data layout (of the data to be protected) is not constrained by E2E Profile 7 - there is only a requirement that the length of data to be protected is

147 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-146-1"></span>*[RS\\_E2E\\_08548\)](#page-27-5)*

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-146-0"></span>**6.10.1 Header layout**

multiple of 1 byte.

**Control field Description**

Counter 32 bits.

Length 32 bits, to support dynamic-size data.

The specification of the profile uses the following placeholders:

P07LENGTH\_POS 8 P07LENGTH\_LEN 4 P07COUNTER\_POS 12 P07COUNTER\_LEN 4 P07DATAID\_POS 16 P07DATAID\_LEN 4 P07CRC\_POS 0 P07CRC\_LEN 8

For behavior and flowcharts of E2E Profile 07 see [section](#page-34-0) [6.3.](#page-34-0)

The header of the E2E Profile 7 has one fixed layout, as follows:

Data ID 32 bits, unique system-wide.

**Figure 6.90: Profile 7 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

For example, the 32 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 24 25 26 27 28 29 30 31 16 17 18 19 20

The header can be placed at a specific location in the protected data, by configuring

<span id="page-147-1"></span>**[PRS\_E2E\_00660]** dThe E2E\_P07Protect, E2E\_P07Forward and E2E\_P07Check functions 'Config' shall have the following members defined in (see [Table](#page-147-2) [6.68\)](#page-147-2).c*[\(RS\\_-](#page-18-1)*

Offset Unsigned Integer Bit offset of the first bit of the E2E header from

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E checks that

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E checks

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter val-

**Table 6.68: E2E Profile 7 Configuration Type**

148 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

DataLength

the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength- (20\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

Length is >= MinDataLength. The value shall be

that DataLength is <= MinDataLength. The value shall be >= MinDataLengthMaximal length of Data, in bits. E2E checks that DataLength is <= MinDataLength. The value shall be >= Min-

ues of two consecutively received valid Data.

>= 20\*8 and <= MaxDataLength.

DataID Unsigned Integer A system-unique identifier of the Data.

2. LSB First (least significant bit within byte first) - imposed by TCPIP bus

E2E header fields (e.g. E2E Counter) are encoded as:

21 22 23 7 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

<span id="page-147-2"></span>**Member Name Type Description**

the offset of the entire E2E header.

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

<span id="page-147-0"></span>**6.10.2 Profile 7 Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

<span id="page-148-0"></span>**6.10.3 E2E Profile 7 Protocol Examples**

actual data bytes), offset = 0, counter = 0:

**Field** *CRC*

to be different:

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.69: E2E Profile 7 protocol example configuration**

**Table 6.70: E2E Profile 7 example state initialization**

Result data of E2E\_P07Protect() with short data length (length 24 bytes, means 4

**Byte 0 1 2 3 4 5 6 7 Data** 0x1f 0xb2 0xe7 0x37 0xfc 0xed 0xbc 0xd9

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x18 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.71: E2E Profile 7 example short**

Result data of E2E\_P07Protect() with short data length (length 32, means 4 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x17 0xf7 0xc8 0x17 0x32 0x38 0x65 0xa8

5

149 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *Length Counter*

**Field** *DataID Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

**Field** *Data (upper header)*

**Field** *CRC*

**E2E\_P07ConfigType field Value**

**E2E\_P07ProtectStateType field Value** Counter 0

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 160 MaxDataLength 32768 MaxDeltaCounter 1

4 **Byte 16 17 18 19 20 21 22 23 Data** 0x00 0x00 0x00 0x20 0x00 0x00 0x00 0x00

**Byte 24 25 26 27 28 29 30 31 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.72: E2E Profile 7 example short with SOME/IP use case**

<span id="page-149-1"></span>**[PRS\_E2E\_00736]** dProfile 8 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Table](#page-149-2)

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided by

**Table 6.73: E2E Profile 8 mechanisms**

For details of CRC calculation, the usage of start values and XOR values see

P08CALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.74: Profile 8-specific data**

150 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

used by FlexRay, CAN and LIN and TCPIP.

Note: This CRC polynomial is different from the CRC polynomials

<span id="page-149-2"></span>[6.73\)](#page-149-2).c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_E2E\\_08549\)](#page-28-0)*

Length 32 bits, to support dynamic-size data.

CRC library.

The specification of the profile uses the following placeholders:

P08LENGTH\_POS 4 P08LENGTH\_LEN 4 P08COUNTER\_POS 8 P08COUNTER\_LEN 4 P08DATAID\_POS 12 P08DATAID\_LEN 4 P08CRC\_POS 0 P08CRC\_LEN 4

**Placeholder Replacement**

Data ID 32 bits, unique system-wide.

**Field** *Length Counter*

**Field** *DataID Data*

<span id="page-149-0"></span>**6.11 Specification of E2E Profile 8**

**Control field Description**

Counter 32 bits.

SWS\_CRCLibrary[\[3\]](#page-14-5).

For behavior and flowcharts of E2E Profile 08 see [section](#page-34-0) [6.3.](#page-34-0)

The header of the E2E Profile 8 has one fixed layout, as follows:

E2E header fields (e.g. E2E Counter) are encoded as:

21 22 23 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

<span id="page-150-3"></span>**Member Name Type Description**

the offset of the entire E2E header.

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

<span id="page-150-1"></span>**6.11.2 Profile 8 Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

In the E2E Profile 8, the user data layout (of the data to be protected) is not constrained by E2E Profile 8 - there is only a requirement that the length of data to be protected is

**Figure 6.91: Profile 8 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

For example, the 32 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 24 25 26 27 28 29 30 31 16 17 18 19 20

The header can be placed at a specific location in the protected data, by configuring

<span id="page-150-2"></span>**[PRS\_E2E\_00706]** dThe E2E\_P08Protect, E2E\_P08Forward and E2E\_P08Check functions 'Config' shall have the following members defined in (see [Table](#page-150-3) [6.75\)](#page-150-3).c*[\(RS\\_-](#page-18-1)*

Offset Unsigned Integer Bit offset of the first bit of the E2E header from

151 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength- (16\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

DataID Unsigned Integer A system-unique identifier of the Data.

2. LSB First (least significant bit within byte first) - imposed by TCPIP bus

<span id="page-150-0"></span>**6.11.1 Header layout**

multiple of 1 byte.

Length is >= MinDataLength. The value shall be

DataLength is <= MaxDataLength. The value shall be <= 4294967295 and >= MinDataLength.

ues of two consecutively received valid Data.

>= 16\*8 and <= MaxDataLength.

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E checks that

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E checks that

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter val-

**Table 6.75: E2E Profile 8 Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.76: E2E Profile 8 protocol example configuration**

**Table 6.77: E2E Profile 8 example state initialization**

Result data of E2E\_P08Protect() with short data length (length 20 bytes, means 4

**Byte 1 2 3 4 5 6 7 8 Data** 0x41 0x49 0x4e 0x52 0x00 0x00 0x00 0x14

**Byte 9 10 11 12 13 14 15 16 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Table 6.78: E2E Profile 8 example short**

152 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P08ConfigType field Value**

MinDataLength 128

MaxDeltaCounter 1

**E2E\_P08ProtectStateType field Value** Counter 0

**Field** *CRC32 Length*

**Field** *Counter DataID*

DataID 0x0a0b0c0d Offset 0x0000 0000

MaxDataLength 4294967295

<span id="page-151-0"></span>**6.11.3 E2E Profile 8 Protocol Examples**

actual data bytes), offset = 0, counter = 0:

**Byte 17 18 19 20 Data** 0x00 0x00 0x00 0x00

**Field** *Data*

to be different:

Result data of E2E\_P08Protect() with minimum data length (4 data bytes), offset = 64

**Byte 1 2 3 4 5 6 7 8 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 9 10 11 12 13 14 15 16 Data** 0xe8 0x91 0xe5 0xa8 0x00 0x00 0x00 0x1c

**Byte 17 18 19 20 21 22 23 24 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Table 6.79: E2E Profile 8 example short with SOME/IP use case**

Profile 11 is bus-compatible to profile 1, but provides "new" profile behavior similar to profiles 4 to 7 on receiver side. Moreover, the following legacy DataIDModes are by

<span id="page-152-1"></span>**[PRS\_E2E\_00503]** dProfile 11 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Ta](#page-152-2)[ble](#page-152-2) [6.80\)](#page-152-2).c*[\(RS\\_E2E\\_08527,](#page-18-2) [RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_-](#page-27-0) [E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4)*

CRC 8 bits, CRC-8-SAE J1850, provided by CRC library. (explicitly

Data ID 16 bits or 12 bit, unique system-wide. (either implicitly sent (16

**Table 6.80: E2E Profile 11 mechanisms**

153 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

bits) or partly explicitly sent (12 bits; 4 bits explicitly and 8 bits

now obsolete and omitted: E2E P11 DATAID LOW, E2E P11 DATAID ALT.

(as with SOME/IP header use case), datalength = 28, counter = 0:

**Field** *CRC32 Length*

**Field** *Counter DataID*

**Field** *Data (upper header)*

**Byte 25 26 27 28 Data** 0x00 0x00 0x00 0x00

<span id="page-152-0"></span>**6.12 Specification of E2E Profile 11**

**Field** *Data*

<span id="page-152-2"></span>*[RS\\_E2E\\_08548,](#page-27-5) [RS\\_E2E\\_08549\)](#page-28-0)*

**Control field Description**

Counter 4 bits. (explicitly sent)

sent)

Repetition of information Counter Loss of information Counter

implicitly sent))

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

Delay of information Counter Insertion of information Data ID

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

subset of receivers and the receivers

multiple receivers

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-153-0"></span>**6.12.1 Header Layout**

1. CRCOffset = 0

there.

3. DataIDNibbleOffset = 12

protected is multiple of 1 byte.

Namely, profile 1 variant 1A and variant 1C.

2. CounterOffset = 8 by FlexrayCAN bus.

Masquerading Data ID, CRC

Blocking access to a communication channel Counter (loss or timeout)

**Table 6.81: Detectable communication faults using Profile 11**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 11, the user data layout (of the data to be protected) is not constrained by E2E Profile 11 - there is only a requirement, that the length of data to be

Profile 11 is backward compatible to the bus-layout of profile 1. This means that while all the header fields are configurable, the profile variants of profile 1 are also applicable.

**Figure 6.92: E2E Profile 11 header**

The figure above shows Profile 11 variant 11C where the configuration is given as: The

For Profile 11 Variant 11A, DataIDNibble is not used. Instead, user data can be placed

154 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

<span id="page-153-1"></span>**[PRS\_E2E\_00540]** dThe E2E Profile variant 11A is defined as follows:

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

3. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH

4. SignalIPdu.unusedBitPattern = 0xFF.

Below is an example compliant to 11A:

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

offset 12)

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-154-0"></span>**6.12.1.1 Counter**

more specific).

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

**Figure 6.93: E2E Profile 11 Variant A**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

E2E Profile variants 11A and 11C relate to the recommended Configuration of E2E Profile 11 configuration settings 11A and 11C in system template (system template is

The transmission order shown above represents the order in which bits are transmitted. For comparability to the figures of profile 1, also the bit order is given. The E2E header

1. Little Endian (least significant byte first) applicable for both implicit and explicit

2. MSB First (most significant bit within byte first) - imposed by Flexray/CAN bus.

In E2E Profile 11, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

155 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-154-1"></span>**[PRS\_E2E\_00541]** dThe E2E Profile variant 11C is defined as follows:

4. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_NIBBLE

fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

5. SignalIPdu.unusedBitPattern = 0xFF

header fields - imposed by profile

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

<span id="page-155-1"></span>**[PRS\_E2E\_00504]** dIn E2E Profile 11, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x0E), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Note that the counter value 0x0F is reserved as a special invalid value, and shall never

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

1. E2E\_P11\_DATAID\_BOTH: both bytes of the 16 bit Data ID are used in the CRC

the high nibble of high byte of DataID is not used (it is 0x0), as the DataID is

the low nibble of high byte of DataID is transmitted explicitly and covered by CRC

the low byte is not transmitted, but it is included in the CRC computation as start

<span id="page-155-2"></span>**[PRS\_E2E\_00507]** dIn the E2E profile 11, the Data IDs shall be globally unique within the network of communicating system (made of several ECUs each sending different

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

156 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-155-3"></span>**[PRS\_E2E\_00583]** dThe following two Data ID modes shall be supported:

calculation: first the low byte and then the high byte.

calculation when computing the CRC over Data.

be used by the E2E profile 11.

following document sections.

2. E2E\_P11\_DATAID\_NIBBLE:

limited to 12 bits,

value.

ID.

c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

data).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

checked by E2E Supervision using Data ID.

<span id="page-155-0"></span>**6.12.1.2 Data ID**

element.

<span id="page-156-0"></span>**6.12.1.3 Length**

<span id="page-156-1"></span>**6.12.1.4 CRC**

Hamming Distance.

*[08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

calculationc*[\(RS\\_E2E\\_08539\)](#page-23-0)*

0-byte, and then the user data.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-156-2"></span>**6.12.2 Creation of the E2E-Header**

<span id="page-156-3"></span>**6.12.2.1 E2E\_P11Protect**

diagrams in this section.

In Profile 11 there is no explicit transmission of the length.

E2E Profile 11 uses a 8-bit CRC, to ensure a sufficient detection rate and sufficient

<span id="page-156-4"></span>**[PRS\_E2E\_00508]** dE2E Profile 11 shall use the Crc\_CalculateCRC8 function of the SWS CRC Supervision for calculating the CRC (CRC-8-SAE J1850).c*[\(RS\\_E2E\\_-](#page-18-1)*

<span id="page-156-5"></span>**[PRS\_E2E\_00505]** dIn the E2E Profile 11 with DataIDMode set to E2E\_P11\_DATAID\_BOTH, the Data ID shall be implicitly transmitted, by adding first the Data ID low byte, then the Data ID high byte before the user data in the CRC

<span id="page-156-6"></span>**[PRS\_E2E\_00506]** dIn E2E Profile 11 with DataIDMode set to E2E\_P11\_DATAID\_NIBBLE, the lower nibble of the high byte of the DataID shall be placed in the transmitted data at bit position DataIDNibbleOffset, and the CRC calculation shall be done by first calculating over the low byte of the Data ID, then a

The function E2E\_P11Protect() performs the steps as specified by the following seven

157 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note: the byte containing the CRC is always omitted from the CRC calculation.

<span id="page-157-0"></span>**[PRS\_E2E\_00509]** dThe function E2E\_P11Protect() shall have the overall behavior as shown in [Figure](#page-157-2) [6.94.](#page-157-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Verify inputs of the protect function

> > Write Counter

Write DataIDNibble

[input ok]

Increment Counter

return

E2E\_E\_INPUTERR\_WRONG

input ok wrong input

[FALSE]

Write CRC

Compute CRC

<span id="page-157-2"></span>return E2E\_E\_OK

**Figure 6.94: E2E Profile 11 Protect**

<span id="page-157-1"></span>**[PRS\_E2E\_00510]** dThe step "Verify inputs of the protect function" in E2E\_P11Protect() shall behave as shown in [Figure](#page-157-3) [6.95.](#page-157-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Length == Config->DataLength/8

**Figure 6.95: E2E Profile 11 Protect step "Verify inputs of the protect function"**

158 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[TRUE]

[TRUE]

(Config != NULL) && (State != NULL) && (Data != NULL)

return

E2E\_P11Protect()

<span id="page-157-3"></span>no input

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

<span id="page-158-0"></span>**[PRS\_E2E\_00511]** dThe step "Write DataIDNibble" in E2E\_P11Protect() shall behave as shown in [Figure](#page-158-2) [6.96.](#page-158-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-158-2"></span>**Figure 6.96: E2E Profile 11 Protect step "Write DataIDNibble"**

<span id="page-158-1"></span>**[PRS\_E2E\_00512]** dThe step "Write Counter" in E2E\_P11Protect() shall behave as shown in [Figure](#page-158-3) [6.97.](#page-158-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-158-3"></span>**Figure 6.97: E2E Profile 11 Protect step "Write Counter"**

159 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

-

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

 

- 

 

 

!

  

- 

 - 

" #\$%& ''

 

 

 

 

  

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

<span id="page-159-0"></span>**[PRS\_E2E\_00513]** dThe step "Compute CRC" in E2E\_P11Protect() and in E2E\_P11Check shall behave as shown in [Figure](#page-159-2) [6.98.](#page-159-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Offset = Config->CRCOffset / 8

Offset > 0

[TRUE] [FALSE]

ComputedCRC = ComputedCRC ^ 0xff

<span id="page-159-2"></span>**Figure 6.98: E2E Profile 11 Protect and Check step "Compute CRC"**

<span id="page-159-1"></span>**[PRS\_E2E\_00514]** dThe step "Write CRC" in E2E\_P11Protect() and E2E\_P11Forward() shall behave as shown in [Figure](#page-159-3) [6.99.](#page-159-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

**Figure 6.99: E2E Profile 11 Protect and Forward step "Write CRC"**

160 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-159-3"></span>Copy 1-byte local variable ComputedCRC on bytes Data[Config->CRCOffset/8]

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

[TRUE]

Length > Offset + 1

[FALSE]

 

 -

 

<span id="page-160-1"></span>**[PRS\_E2E\_00515]** dThe step "Increment Counter" in E2E\_P11Protect() and E2E\_P11Forward() shall behave as shown in [Figure](#page-160-3) [6.100.](#page-160-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

State->Counter %= 15

<span id="page-160-3"></span>**Figure 6.100: E2E Profile 11 Protect and Forward step "Increment Counter"**

The E2E\_P11Forward() function of E2E Profile 11 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P11Protect(). The function E2E\_P11Forward() performs the steps as specified

<span id="page-160-2"></span>**[PRS\_E2E\_00630]** dThe function E2E\_P11Forward() shall have the overall behavior

161 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P11Protect()

E2E\_P11Forward()

<span id="page-160-0"></span>**6.12.2.2 E2E\_P11Forward**

by the following five diagrams in this section.

as shown in [Figure](#page-161-1) [6.101.](#page-161-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

State->Counter++ -

E2E\_P11Forward(Config, State, Data, Length,

Verify inputs of the protect function

Write Counter

Write DataIDNibble

[input ok]

Compute CRC

Write CRC

Increment Counter

<span id="page-161-1"></span>return E2E\_E\_OK

**Figure 6.101: E2E Profile 11 Forward**

<span id="page-161-0"></span>**[PRS\_E2E\_00631]** dThe step "Verify inputs of the forward function" in

input ok

**Figure 6.102: E2E Profile 11 Forward step "Verify inputs of the forward function"**

162 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

&& (ForwardStatus != E2E\_P\_NONEWDATA)

[TRUE]

[TRUE] [FALSE] [FALSE]

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

Length == Config->DataLength/8

E2E\_P11Forward() shall behave as shown in [Figure](#page-161-2) [6.102.](#page-161-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

return

• "Write CRC" see [\[PRS\\_E2E\\_00514\]](#page-159-1)

<span id="page-161-2"></span>no input

E2E\_E\_INPUTERR\_NULL

• "Increment Counter" see [\[PRS\\_E2E\\_00515\]](#page-160-1)

E2E\_P11Forward()

Following steps are described in Section in Section [6.12.2.1](#page-156-3)

return

E2E\_E\_INPUTERR\_WRONG

wrong input

[wrong input]

CheckStatus)

Copy lower 4 bits of second byte of State->DataID to data array at position Config->DataIDNibblerOffset, using littleendian byte-order.

 -

 -

 

-

 

 

!

 

 

  

- 

 - 

" #\$%& ''

 

 

 -

 -

" #\$(&

<span id="page-162-0"></span>**[PRS\_E2E\_00632]** dThe step "Write DataIDNibble" in E2E\_P11Forward() shall behave as shown in [Figure](#page-162-2) [6.103.](#page-162-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> -

 - 

<span id="page-162-2"></span>**Figure 6.103: E2E Profile 11 Forward step "Write DataIDNibble"**

<span id="page-162-1"></span>**[PRS\_E2E\_00633]** dThe step "Write Counter" in E2E\_P11Forward() shall behave as

else

<span id="page-162-3"></span>**Figure 6.104: E2E Profile 11 Forward step "Write Counter"**

163 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

! "#)%

  ! "#"\$""% &% ''

 

- 

 

[FALSE]

(

Copy lower 4 bits of State->Counter to data array at position Config- >CounterOffset, using little-endian byte-order.

State->Counter = State- >Counter + Config->MaxDeltaCounter

[FALSE] [FALSE]

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

Copy lower 4 bits of second byte of (State->DataID+1) to data array at position Config->DataIDNibblerOffset, using little-endian byte-order.

[TRUE]

[TRUE]

[FALSE]

if ForwardStatus == E2E\_P\_ERROR

shown in [Figure](#page-162-3) [6.104.](#page-162-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

if ForwardStatus == E2E\_P\_REPEATED

) - \*+ -

\$ . #/

.  / 0 #\$1+

State->Counter - -

,-

E2E\_P11Forward()

[TRUE] [TRUE]

E2E\_P11Forward()

 

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[1], Crc\_Length: Length-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(DataID, Crc\_Length: 1, Crc\_StartValue8: 0xff, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(0, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

Offset > 0

[TRUE] [FALSE]

CoumptedCRC ^= 0xFF

<span id="page-163-2"></span>**Figure 6.105: E2E Profile 11 Forward step "Compute CRC"**

The function E2E\_P11Check performs the actions as specified by the following six

164 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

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

<span id="page-163-0"></span>**6.12.3 E2E\_P11Check**

diagrams in this section.

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[Offset +1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-163-1"></span>**[PRS\_E2E\_00634]** dThe step "Compute CRC" in E2E\_P11Forward() shall behave as shown in [Figure](#page-163-2) [6.105.](#page-163-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Offset = Config->CRCOffset / 8

<span id="page-164-0"></span>**[PRS\_E2E\_00516]** dThe function E2E\_P11Check() shall have the overall behavior as shown in [Figure](#page-164-1) [6.106.](#page-164-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Verify inputs of the check function

> > ok]

Read Counter

Read DataIDNibble

Read CRC

Compute CRC

Do checks

<span id="page-164-1"></span>return E2E\_E\_OK

**Figure 6.106: E2E Profile 11 Check**

165 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

return

E2E\_E\_INPUTERR\_NULL

[null input]

[FALSE]

Length)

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

 

!

[FALSE]

[FALSE]

<span id="page-165-0"></span>**[PRS\_E2E\_00517]** dThe step "Verify inputs of the check function" in E2E\_P11Check() shall behave as shown in [Figure](#page-165-2) [6.107.](#page-165-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> NewDataAvailable = FALSE

> > [TRUE]

[TRUE]

input ok

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

**Figure 6.107: E2E Profile 11 Check step "Verify inputs of the check function"**

<span id="page-165-1"></span>**[PRS\_E2E\_00582]** dThe step "Read DataIDNibble" in E2E\_P11Check() shall behave as shown in [Figure](#page-165-3) [6.108.](#page-165-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-165-3"></span>**Figure 6.108: E2E Profile 11 Check step "Read DataIDNibble"**

166 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

[TRUE]

(Config != NULL) && (State != NULL)

Length == Config->DataLength/8

-

-

 

 

 

  

- 

 - 

!-

Data != NULL

  -

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

E2E\_P11Check()

- - - 

[FALSE]

<span id="page-165-2"></span>null input

E2E\_P11Check()

[FALSE]

 

[FALSE]

Copy DataIDNibble from bit-position Config->NibbleOffset in Data in Little Endian order to uint8 local variable ReceivedNibble

[TRUE]

 

> -

" #\$%&& " #\$'

 -

<span id="page-166-0"></span>**[PRS\_E2E\_00518]** dThe step "Read Counter" in E2E\_P11Check() shall behave as shown in [Figure](#page-166-2) [6.109.](#page-166-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-166-2"></span>**Figure 6.109: E2E Profile 11 Check step "Read Counter"**

<span id="page-166-1"></span>**[PRS\_E2E\_00519]** dThe step "Read CRC" in E2E\_P11Check() shall behave as shown in [Figure](#page-166-3) [6.110.](#page-166-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

**Figure 6.110: E2E Profile 11 Check step "Read CRC"**

167 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-166-3"></span>Copy byte Data[Config->CRCOffset/8] to local variable ReceivedCRC

-

-

 

 

 

  

- 

 - 

!-

 

 ! 

Copy nibble from bit-position Config->CounterOffset in Data in Little Endian order to uint8 local variable ReceivedCounter

E2E\_P11Check()

E2E\_P11Check()

ReceivedCRC == ComputedCRC

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE && (ReceivedNibble == (Config->DataID>>8) &

TRUE

NewDataAvailable ==

DeltaCounter > 0

>=0)

0xFF)

Compute local variable DeltaCounter: ReceivedCounter - State- >Counter (taking into wrap around 0xE)

[TRUE]

[TRUE]

[TRUE]

[TRUE]

[TRUE]

[FALSE]

[FALSE]

[FALSE]

(DeltaCounter <= Config- >MaxDeltaCounter) && (DeltaCounter

DeltaCounter == 1

[TRUE]

State->Status = E2E\_P11STATUS\_OKSOMELOST

[FALSE]

[FALSE]

[FALSE]

State->Counter = ReceivedCounter

State->Status = E2E\_P11STATUS\_OK

<span id="page-167-0"></span>**[PRS\_E2E\_00521]** dThe step "Do Checks' in E2E\_P11Check() shall behave as shown in [Figure](#page-167-1) [6.111.](#page-167-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> State->Status = E2E\_P11STATUS\_REPEATED

<span id="page-167-1"></span>**Figure 6.111: E2E Profile 11 Check step "Do Checks"**

168 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Status = E2E\_P11STATUS\_WRONGSEQUENCE

State->Status = E2E\_P11STATUS\_ERROR

State->Status = E2E\_P11STATUS\_NONEWDATA

E2E\_P11Check()

The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P11Protect() is called, it increments the counter up to 0xFF.

determined by the Check function.

**Description**

wrong Data ID).

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

which was incremented by 1).

to E2E\_P11STATUS\_REPEATED.

<span id="page-168-0"></span>**6.12.4 Profile 11 Data Types**

<span id="page-168-1"></span>**6.12.4.1 Profile 11 Protect State Type**

<span id="page-168-2"></span>**6.12.4.2 Profile 11 Check Status Type**

fined in (see [Table](#page-168-8) [6.83\)](#page-168-8).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-168-5"></span>**[PRS\_E2E\_00661]** dThe E2E\_P11Protect and E2E\_P11Forward functions 'State' shall

Counter Unsigned Integer Counter to be used for protecting the next Data.

**Table 6.82: E2E Profile 11 Protect State Type**

<span id="page-168-6"></span>**[PRS\_E2E\_00662]** dThe E2E\_P11Check functions 'State' shall have the members de-

Status Enumeration Result of the verification of the Data in this cycle,

**Table 6.83: E2E Profile 11 Check Status Type**

<span id="page-168-4"></span>**[PRS\_E2E\_00594]** dThe E2E\_P11Check functions 'State->Status' shall consist of the

**Type**

E2E\_P11STATUS\_OK OK The checks of the Data in this cycle

E2E\_P11STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P11STATUS\_ERROR Error Error not related to counters occurred (e.g.

169 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter Unsigned Integer Counter of the data in previous cycle.

have the members defined in (see [Table](#page-168-7) [6.82\)](#page-168-7).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-168-7"></span>**Name Type Description**

<span id="page-168-8"></span>**Member Name Type Description**

<span id="page-168-3"></span>**6.12.4.3 Profile 11 Check Status Enumeration**

<span id="page-168-9"></span>**Name State**

following enumeration values (see [Table](#page-168-9) [6.84\)](#page-168-9).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

ants 1A and 1B, CounterOffset is 8. The offset

order. The offset shall be a multiple of 8. In vari-

querading. There are some constraints on the selection of ID values, described in section "Con-

bytes, alternating, or low byte only of ID in-

ues of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with

ants 11A and 11C, CRCOffset is 0.

figuration constraints on Data IDs".

E2E\_P11STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P11STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P11STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

**Table 6.84: E2E Profile 11 Check Status Enumeration**

<span id="page-169-1"></span>**[PRS\_E2E\_00663]** dThe E2E\_P11Protect, E2E\_P11Forward and E2E\_P11Check functions 'Config' shall have the following members defined in (see [Table](#page-169-2) [6.85\)](#page-169-2).c*[\(RS\\_-](#page-18-1)*

CounterOffset Unsigned Integer Bit offset of Counter in MSB first order. In vari-

CRCOffset Unsigned Integer Bit offset of CRC (i.e. since \*Data) in MSB first

DataID Unsigned Integer A unique identifier, for protection against mas-

DataIDNibbleOffset Unsigned Integer Bit offset of the low nibble of the high byte of Data ID. DataIDMode Enumeration Inclusion mode of ID in CRC computation (both

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter val-

DataLength Unsigned Integer Length of data, in bits. The value shall be a mul-

**Table 6.85: E2E Profile 11 Configuration Type**

170 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

cluded).

values 2, 3 or 4.

tiple of 8 and shall be <= 256.

<span id="page-169-0"></span>**6.12.4.4 Profile 11 Configuration Type**

<span id="page-169-2"></span>**Member Name Type Description**

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

tition.

configured delta).

lowed delta

shall be a multiple of 4.

<span id="page-170-0"></span>**6.12.5 E2E Profile 11 Protocol Examples**

to be different:

**0**

**1**

The default configuration assumed for the following examples, if not otherwise stated

DataIDMode E2E\_P11DATAID\_BOTH

**Table 6.86: E2E Profile 11 protocol example configuration**

**Table 6.87: E2E Profile 11 example state initialization**

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.88: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 1:

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

171 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-170-1"></span>**6.12.5.1 DataIDMode set to E2E\_P11DATAID\_NIBBLE**

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.89: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

**E2E\_P11ConfigType field Value** CounterOffset 8 CRCOffset 0 DataID 0x123 DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounter 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0

**E2E\_P11ProtectStateType field Value** Counter 0

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.90: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 1:

<span id="page-171-0"></span>**6.12.5.2 DataIDMode set to E2E\_P11DATAID\_NIBBLE, Offset set to 64**

data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

**Field** *Data (upper header)*

*Nibble |Counter*

<span id="page-171-1"></span>**6.13 Specification of E2E Profile 22**

**Field** *CRC DataID-*

<span id="page-171-3"></span>*[RS\\_E2E\\_08548,](#page-27-5) [RS\\_E2E\\_08549\)](#page-28-0)*

**Control field Description**

Counter 4 bits. (explicitly sent)

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.91: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

This is a typical use-case for using P11 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. The CRC calculation includes the 8 byte header and then the payload data, excluding the CRC byte itself. "Offset 64" means CRCOffset set to 64, CounterOffset set to 72, DataIDNibbleOffset set to 76. Result

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x7d 0x10 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.92: E2E Profile 11 example protect result with short data and SOME/IP**

<span id="page-171-2"></span>**[PRS\_E2E\_00522]** dProfile 22 shall provide the following control fields, transmitted at runtime together with the protected data: Counter, CRC, Data ID (see [Ta](#page-171-3)[ble](#page-171-3) [6.93\)](#page-171-3).c*[\(RS\\_E2E\\_08527,](#page-18-2) [RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533,](#page-22-2) [RS\\_-](#page-27-0) [E2E\\_08543,](#page-27-0) [RS\\_E2E\\_08544,](#page-27-1) [RS\\_E2E\\_08545,](#page-27-2) [RS\\_E2E\\_08546,](#page-27-3) [RS\\_E2E\\_08547,](#page-27-4)*

172 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

*Data*

**0**

**1**

CRC 8 bits, polynomial in normal form 0x2F (Autosar notation), provided by CRC library. (explicitly sent) Data ID List 16 8 bits values, linked to Counter value. Effectively 16 different

**Table 6.93: E2E Profile 22 mechanisms**

**Table 6.94: Detectable communication faults using Profile 22**

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 22, the user data layout (of the data to be protected) is not constrained by E2E Profile 22. The total length of transmitted data shall be a multiple of 8 bit (full bytes). Also, as the header only used 12 bit, there are 4 bit unused and

Profile 22 is backward compatible to the bus-layout of profile 2. In addition, the configuration field offset can be used to offset the header fields, then breaking with backward-

**Figure 6.112: E2E Profile22 header with offset 0.**

The figure above shows Profile 22 with offset configured with 0. Offset is always given

173 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

available for user data in the byte where the 4 bit of the counter are placed.

unique system-wide.

The E2E mechanisms can detect the following faults or effects of faults:

Loss, delay, blocking

Data ID + CRC Masquerade and incorrect addressing, insertion

Counter Repetition, loss, insertion, incorrect sequence, blocking

**E2E Mechanism Detected communication faults**

CRC Corruption, asymmetric information [6](#page-172-2)

Transmission on a regular basis and timeout monitoring using E2E-Library [5](#page-172-1)

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-172-0"></span>**6.13.1 Header layout**

compatibility to profile 2 bus-layout.

in bit and a multiple of 8 (full bytes).

<span id="page-172-1"></span>Implementation by sender and receiver

<span id="page-172-2"></span>for a set of data protected by same CRC

5

6

values, one for each counter value. The Data ID List shall be

The transmission order shown above represents the order in which bits are transmitted. For comparability to the figures of profile 2, also the bit order is given. The E2E header

1. Little Endian (least significant byte first) applicable for both implicit and explicit

2. MSB First (most significant bit within byte first) - imposed by Flexray/CAN bus.

In E2E Profile 22, the counter is initialized, incremented, reset and checked by E2E profile check and protect functions. The counter is not manipulated or used by the

<span id="page-173-2"></span>**[PRS\_E2E\_00523]** dIn E2E Profile 22, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x0F), then it shall restart with 0 for the next send request.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

The above requirements are specified in more details by the UML diagrams in the

The unique Data ID List is used to verify the identity of each transmitted safety-related

<span id="page-173-3"></span>**[PRS\_E2E\_00524]** dIn the E2E Profile 22, the Data ID shall be implicitly transmitted, by adding the Data ID after the user data in the CRC calculation.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-173-4"></span>**[PRS\_E2E\_00525]** dIn the E2E profiles 2 and 22, the Data ID Lists shall be globally unique within the network of communicating system (made of several ECUs each

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

174 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note that the counter value 0x0F is not reserved as a special invalid value.

fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

header fields - imposed by profile

<span id="page-173-0"></span>**6.13.1.1 Counter**

caller of the E2E Supervision. .

following document sections.

sending different data.)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

checked by E2E Supervision using Data ID.

<span id="page-173-1"></span>**6.13.1.2 Data ID**

data element.

ID.

<span id="page-174-0"></span>**6.13.1.3 Length**

<span id="page-174-1"></span>**6.13.1.4 CRC**

In Profile 22 there is no explicit transmission of the length.

SWS\_E2E\_00117)c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-174-2"></span>**6.13.2 Creation of E2E-Header**

<span id="page-174-3"></span>**6.13.2.1 E2E\_P22Protect**

grams in this section.

E2E Profile 22 uses an 8-bit CRC, to ensure a sufficient detection rate and sufficient

<span id="page-174-4"></span>**[PRS\_E2E\_00526]** dE2E Profile 22 shall use the Crc\_CalculateCRC8H2F() function of the SWS CRC Supervision for calculating the CRC (Polynomial 0x2F, see also

<span id="page-174-5"></span>**[PRS\_E2E\_00527]** dIn E2E Profile 22, the CRC shall be calculated over the entire E2E header (excluding the CRC byte), including the user data extended at the end with the corresponding Data ID from the Data ID List.c*[\(RS\\_E2E\\_08539,](#page-23-0) [RS\\_E2E\\_08531\)](#page-22-0)*

The function E2E\_P22Protect() performs the steps as specified by the following dia-

175 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Hamming Distance. The CRC polynomial is the same as used in profile 2.

> wrong input

<span id="page-175-0"></span>**[PRS\_E2E\_00528]** dThe function E2E\_P22Protect() shall have the overall behavior as shown in [Figure](#page-175-2) [6.113.](#page-175-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Write Counter

Write CRC

**Figure 6.113: E2E Profile 22 Protect**

<span id="page-175-1"></span>**[PRS\_E2E\_00529]** dThe step "Verify inputs of the protect function" in E2E\_P22Protect() shall behave as shown in [Figure](#page-175-3) [6.114.](#page-175-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

(Config != NULL) && (State != NULL) &&

Length == Config->DataLength/8 && Length >=

Compute CRC

<span id="page-175-2"></span>return E2E\_E\_OK

(Data != NULL)

[FALSE]

**Figure 6.114: E2E Profile 22 Protect step "Verify inputs of the protect function"**

176 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Offset+2

input ok

[TRUE]

[TRUE]

[FALSE]

return

E2E\_E\_INPUTERR\_NULL

E2E\_P22Protect()

<span id="page-175-3"></span>no input [null input]

Increment Counter

[input ok]

Verify inputs of the protect function

Length)

E2E\_P22Protect(Config, State, Data,

[wrong input]

return

E2E\_E\_INPUTERR\_WRONG

> -

<span id="page-176-0"></span>**[PRS\_E2E\_00530]** dThe step "Write Counter" in E2E\_P22Protect() and E2E\_P22Forward() shall behave as shown in [Figure](#page-176-3) [6.115.](#page-176-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-176-3"></span>**Figure 6.115: E2E Profile 22 Protect step "Write Counter"**

<span id="page-176-1"></span>**[PRS\_E2E\_00531]** dThe step "Compute CRC" in E2E\_P22Protect() and in E2E\_P22Check shall behave as shown in [Figure](#page-176-4) [6.116.](#page-176-4)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Offset = Config->Offset / 8

[TRUE] [FALSE]

<span id="page-176-4"></span>ComputedCRC= Crc\_CalculateCRC8H2F(Config->DataIDList [Counter], Crc\_Length: 1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.116: E2E Profile 22 Protect and Check step "Compute CRC"**

<span id="page-176-2"></span>**[PRS\_E2E\_00532]** dThe step "Write CRC" in E2E\_P22Protect() and E2E\_P22Forward() shall behave as shown in [Figure](#page-176-5) [6.117.](#page-176-5)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

**Figure 6.117: E2E Profile 22 Protect and Forward step "Write CRC"**

177 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-176-5"></span>Copy 1-byte local variable ComputedCRC on bytes Data[Config->Offset/8]

Counter = State->Counter !"# #

Config->CRCOffset

> 0

-

 

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[1], Crc\_Length: Length-1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE)

 

"# " 

  

- 

!
 " " # 

 

 

""

\$

Copy lower 4 bits of State->Counter to data array at bit position Config->Offset +8

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr:&Data [Offset+1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P22Protect()

E2E\_P22Forward()

E2E\_P22Protect()

E2E\_P22Forward()

E2E\_P22Check()

E2E\_P22Protect()

<span id="page-177-1"></span>**[PRS\_E2E\_00533]** dThe step "Increment Counter" in E2E\_P22Protect() shall behave as shown in [Figure](#page-177-3) [6.118.](#page-177-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

State->Counter++ -

**Figure 6.118: E2E Profile 22 Protect step "Increment Counter"**

The E2E\_P22Forward() function of E2E Profile 22 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P22Protect(). The function E2E\_P22Forward() performs the steps as specified

<span id="page-177-2"></span>**[PRS\_E2E\_00635]** dThe function E2E\_P22Forward() shall have the overall behavior

178 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-177-3"></span>State->Counter %= 16

E2E\_P22Protect()

<span id="page-177-0"></span>**6.13.2.2 E2E\_P22Forward**

by the following four diagrams in this section.

as shown in [Figure](#page-178-1) [6.119.](#page-178-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 -

 

E2E\_P22Forward(Config, State, Data, Length,

Compute CRC

Write Counter

Write CRC

<span id="page-178-1"></span>return E2E\_E\_OK

**Figure 6.119: E2E Profile 22 Forward**

<span id="page-178-0"></span>**[PRS\_E2E\_00636]** dThe step "Verify inputs of the forward function" in

input ok

**Figure 6.120: E2E Profile 22 Forward step "Verify inputs of the forward function"**

179 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

&&

[TRUE]

[FALSE] [FALSE] [TRUE]

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

Length == Config->DataLength/8

Length >= Offset+2 && (ForwardStatus != E2E\_P\_NONEWDATA)

E2E\_P22Forward() shall behave as shown in [Figure](#page-178-2) [6.120.](#page-178-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

return

• "Write Length" see [\[PRS\\_E2E\\_00530\]](#page-176-0)

• "Write CRC" see [\[PRS\\_E2E\\_00532\]](#page-176-2)

E2E\_P22Forward()

<span id="page-178-2"></span>no input E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.13.2.1](#page-174-3)

[null input]

return

E2E\_E\_INPUTERR\_WRONG

wrong input

[wrong input]

Increment Counter

[input ok]

Verify inputs of the protect function

FowardStatus)

<span id="page-179-0"></span>**[PRS\_E2E\_00637]** dThe step "Increment Counter" in E2E\_P22Forward() shall behave

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

[FALSE]

State->Counter = State- >Counter + Config->MaxDeltaCounter+1

[TRUE] [TRUE] [FALSE]

State->Counter %= 16

<span id="page-179-1"></span>**Figure 6.121: E2E Profile 22 Forward step "Increment Counter"**

180 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Counter++

 

 -

 

 

-

as shown in [Figure](#page-179-1) [6.121.](#page-179-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

if ForwardStatus == E2E\_P\_REPEATED

E2E\_P22Forward()

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[1], Crc\_Length: Length-1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE)

> DataID = Config->DataIDList [Counter]

<span id="page-180-2"></span>**[PRS\_E2E\_00638]** dThe step "Compute CRC" in E2E\_P22Forward() shall behave as shown in [Figure](#page-180-3) [6.122.](#page-180-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

Offset = Config->Offset / 8

[TRUE]

Config->CRCOffset

[FALSE]

if ForwardStatus == E2E\_P\_ERROR

> 0

uint8 ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: TRUE

E2E\_P22Forward()

ComputedCRC= Crc\_CalculateCRC8H2F(Crc\_DataPtr:&Data [Offset+1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

> DataID = Config->DataIDList [Counter]+1

<span id="page-180-0"></span>**6.13.3 Evaluation of E2E-Header**

<span id="page-180-1"></span>**6.13.3.1 E2E\_P22Check**

diagrams in this section.

<span id="page-180-3"></span>ComputedCRC= Crc\_CalculateCRC8H2F(DataID, Crc\_Length: 1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.122: E2E Profile 22 Forward step "Compute CRC"**

The function E2E\_P22Check performs the actions as specified by the following six

181 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[TRUE] [FALSE]

<span id="page-181-0"></span>**[PRS\_E2E\_00534]** dThe function E2E\_P22Check() shall have the overall behavior as shown in [Figure](#page-181-1) [6.123.](#page-181-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> Verify inputs of the check function

> > [input ok]

Read Counter

Read CRC

Compute CRC

Do checks

<span id="page-181-1"></span>return E2E\_E\_OK

**Figure 6.123: E2E Profile 22 Check**

182 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

return

E2E\_E\_INPUTERR\_NULL

[FALSE]

[null input] Length)

NewDataAvailable == TRUE

E2E\_P22Check(Config, State, Data,

[wrong input]

return

E2E\_E\_INPUTERR\_WRONG

> wrong input

 

 ! "

<span id="page-182-0"></span>**[PRS\_E2E\_00535]** dThe step "Verify inputs of the check function" in E2E\_P22Check() shall behave as shown in [Figure](#page-182-2) [6.124.](#page-182-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> NewDataAvailable = FALSE

> > [TRUE]

NULL)

Data != NULL

Offset+2

[FALSE]

-

-

 

-

  - 

Length == 0)

input ok

**Figure 6.124: E2E Profile 22 Check step "Verify inputs of the check function"**

<span id="page-182-1"></span>**[PRS\_E2E\_00536]** dThe step "Read Counter" in E2E\_P22Check() shall behave as shown in [Figure](#page-182-3) [6.125.](#page-182-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-182-3"></span>**Figure 6.125: E2E Profile 22 Check step "Read Counter"**

183 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

[TRUE]

(Config != NULL) && (State !=

[FALSE]

(Data != NULL && Length != 0) || (Data == NULL &&

Length == Config->DataLength/8 && Length >=

  -

E2E\_P22Check()

- - - 

<span id="page-182-2"></span>null input

E2E\_P22Check()

 

Copy 4 bit counter value from bit-position Config->Offset+8 in Data in Little Endian order to uint8 local variable Counter

[TRUE] [FALSE]

[FALSE]

 

<span id="page-183-0"></span>**[PRS\_E2E\_00537]** dThe step "Read CRC" in E2E\_P22Check() shall behave as shown in [Figure](#page-183-1) [6.126.](#page-183-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

**Figure 6.126: E2E Profile 22 Check step "Read CRC"**

184 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P22Check()

<span id="page-183-1"></span>Copy byte Data[Config->Offset/8] to local variable ReceivedCRC

> ReceivedCRC == ComputedCRC

(DeltaCounter <= Config- >MaxDeltaCounter) && (DeltaCounter

TRUE

NewDataAvailable ==

DeltaCounter > 0

>=0)

[TRUE]

[TRUE]

Compute local variable DeltaCounter: Counter - State- >Counter (taking into wrap around 0xF)

[TRUE]

[TRUE]

[FALSE]

[FALSE]

[FALSE]

DeltaCounter == 1

[TRUE]

State->Counter = Counter

State->Status = E2E\_P22STATUS\_OK

<span id="page-184-0"></span>**[PRS\_E2E\_00539]** dThe step "Do Checks' in E2E\_P22Check() shall behave as shown in [Figure](#page-184-1) [6.127.](#page-184-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

> State->Status = E2E\_P22STATUS\_REPEATED

<span id="page-184-1"></span>**Figure 6.127: E2E Profile 22 Check step "Do Checks"**

185 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

State->Status = E2E\_P22STATUS\_OKSOMELOST

[FALSE]

[FALSE]

State->Status = E2E\_P22STATUS\_WRONGSEQUENCE

State->Status = E2E\_P22STATUS\_ERROR

State->Status = E2E\_P22STATUS\_NONEWDATA

E2E\_P22Check()

initial value is 0, which means that the first Data will have the counter 0. After the protection by the counter, the counter is incremented modulo

determined by the Check function.

**Description**

tion.

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

<span id="page-185-0"></span>**6.13.4 Profile 22 Data Types**

<span id="page-185-1"></span>**6.13.4.1 Profile 22 Protect State Type**

<span id="page-185-2"></span>**6.13.4.2 Profile 22 Check Status Type**

fined in (see [Table](#page-185-8) [6.96\)](#page-185-8).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-185-8"></span>**Member Name Type Description**

<span id="page-185-3"></span>**6.13.4.3 Profile 22 Check Status Enumeration**

<span id="page-185-9"></span>**Name State**

following enumeration values (see [Table](#page-185-9) [6.97\)](#page-185-9).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-185-5"></span>**[PRS\_E2E\_00664]** dThe E2E\_P22Protect and E2E\_P22Forward functions 'State' shall

Counter Unsigned Integer Counter to be used for protecting the Data. The

16.

**Table 6.95: E2E Profile 22 Protect State Type**

<span id="page-185-6"></span>**[PRS\_E2E\_00665]** dThe E2E\_P22Check functions 'State' shall have the members de-

Status Enumeration Result of the verification of the Data in this cycle,

**Table 6.96: E2E Profile 22 Check Status Type**

<span id="page-185-4"></span>**[PRS\_E2E\_00595]** dThe E2E\_P22Check functions 'State->Status' shall consist of the

**Type**

E2E\_P22STATUS\_OK OK The new data has been received accord-

186 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Counter Unsigned Integer Counter of the data in previous cycle.

have the members defined in (see [Table](#page-185-7) [6.95\)](#page-185-7).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-185-7"></span>**Name Type Description**

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

communication medium, but the CRC is

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

cording to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta-Counter =MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

An array of appropriately chosen Data IDs for

counter values of two consecutively received

protection against masquerading.

E2E\_P22STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P22STATUS\_ERROR Error The data has been received according to

E2E\_P22STATUS\_REPEATED Error The new data has been received accord-

E2E\_P22STATUS\_OKSOMELOST OK The new data has been received ac-

E2E\_P22STATUS\_WRONGSEQUENCE Error The new data has been received ac-

**Table 6.97: E2E Profile 22 Check Status Enumeration**

<span id="page-186-1"></span>**[PRS\_E2E\_00666]** dThe E2E\_P22Protect, E2E\_P22Forward and E2E\_P22Check functions 'Config' shall have the following members defined in (see [Table](#page-186-2) [6.98\)](#page-186-2).c*[\(RS\\_-](#page-18-1)*

DataLength Unsigned Integer Length of Data, in bits. The value shall be a mul-

MaxDeltaCounter Unsigned Integer Initial maximum allowed gap between two

187 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

tiple of 8.

valid Data.

<span id="page-186-0"></span>**6.13.4.4 Profile 22 Configuration Type**

DataIDList Unsigned Integer

<span id="page-186-2"></span>**Member Name Type Description**

Array

*[E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

incorrect.

0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

bits. It shall be: 0 <= Offset <= MaxDataLength-

Offset Unsigned Integer Offset of the E2E header in the Data[] array in

**Table 6.98: E2E Profile 22 Configuration Type**

DataIDList 0x01, 0x02, 0x03, 0x04,

**Table 6.99: E2E Profile 22 protocol example configuration**

**Table 6.100: E2E Profile 22 example state initialization**

Result data of E2E\_P22Protect() with data equals all zeros (0x00), counter starting with 1 (note: first used counter is 1, although counter field is initialized with 0, as counter is

 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 5

188 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**0 1 2 3 4 5 6 7**

**E2E\_P22ConfigType field Value** DataLength 64

MaxDeltaCounter 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P22ProtectStateType field Value** Counter 0

<span id="page-187-0"></span>**6.13.5 E2E Profile 22 Protocol Examples**

incremented before usage):

**Counter Byte**

(2\*8).

4

 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.101: E2E Profile 22 example protect result**

This is a typical use-case for using P22 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. Result data of E2E\_P22Protect() with data

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x14 0x01 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.102: E2E Profile 2 example protect result with short data and SOME/IP**

<span id="page-188-2"></span>**[PRS\_E2E\_00707]** dProfile 44 shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Table](#page-188-3)

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided

189 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

by CRC library.

**0 1 2 3 4 5 6 7**

*Data*

*Data*

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCPIP.

**Counter Byte**

*CRC 4 bit Data*

<span id="page-188-0"></span>**6.13.5.1 Offset set to 64**

equals all zeros (0x00), counter = 1:

**Field** *CRC DataID*

*+ 4 bit Counter*

**Field** *Data (upper header)*

<span id="page-188-3"></span>[6.103\)](#page-188-3).c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533\)](#page-22-2)*

Data ID 32-bits, unique system-wide.

Length 16 bits, to support dynamic-size data.

*|Counter*

<span id="page-188-1"></span>**6.14 Specification of E2E Profile 44**

**Control field Description**

Counter 16-bits.

**Table 6.103: E2E Profile 44 mechanisms**

For details of CRC calculation, the usage of start values and XOR values see

P44CALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.104: Profile 44-specific data**

In the E2E Profile 44, the user data layout (of the data to be protected) is not constrained by E2E Profile 44 - there is only a requirement that the length of data to be

**Figure 6.128: E2E Profile 44 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

For example, the 16 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

190 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

2. LSB First (least significant bit within byte first) - imposed by TCPIP bus

The specification of the profile uses the following placeholders:

P44LENGTH\_POS 0 P44LENGTH\_LEN 2 P44COUNTER\_POS 2 P44COUNTER\_LEN 2 P44DATAID\_POS 4 P44DATAID\_LEN 4 P44CRC\_POS 8 P44CRC\_LEN 4

For behavior and flowcharts of E2E Profile 44 see [section](#page-34-0) [6.3.](#page-34-0)

The header of the E2E Profile 44 has one fixed layout, as follows:

1. Big Endian (most significant byte first) - imposed by profile

E2E header fields (e.g. E2E Counter) are encoded as:

**Placeholder Replacement**

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-189-0"></span>**6.14.1 Header Layout**

protected is multiple of 1 byte.

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that Length is >= MinDataLength. The value shall be >= 12\*8 and <= Max-

E2Echecks that DataLength is <= MaxDataLength. The value shall be <= 65535\*8 and >= MinDataLength.

counter values of two consecutively re-

The header can be placed at a specific location in the protected data, by configuring

<span id="page-190-2"></span>**[PRS\_E2E\_00735]** dThe E2E\_P44Protect, E2E\_P44Forward and E2E\_P44Check functions 'Config' shall have the following members defined in [Table](#page-190-3) [6.105.](#page-190-3) The current DataLength shall be a multiple of 8 as well as the MaxDataLength and MinDataLength.c

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits.

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

**Table 6.105: E2E Profile 44 Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.106: E2E Profile 44 protocol example configuration**

191 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P44ConfigType field Value**

MinDataLength 96 MaxDataLength 524280

MaxDeltaCounter 1

DataID 0x0a0b0c0d Offset 0x0000 0000

DataLength

ceived valid Data.

the offset of the entire E2E header.

*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

<span id="page-190-1"></span>**6.14.3 E2E Profile 44 Protocol Examples**

to be different:

<span id="page-190-3"></span>**Member Name Type Description**

<span id="page-190-0"></span>**6.14.2 Profile 44 Configuration Type**

**E2E\_P44ProtectStateType field Value** Counter 0

**Field** *Length Counter DataID*

**Field** *CRC Data*

**Field** *Length Counter DataID*

**Field** *CRC Data*

Length 16 bits, to support dynamic-size data.

(as with SOME/IP header use case), datalength = 24, counter = 0:

**Field** *Data (upper header)*

<span id="page-191-0"></span>**6.15 Specification of E2E Profile 4m**

**Control field Description**

Counter 16 bits.

<span id="page-191-2"></span>*[RS\\_E2E\\_08533\)](#page-22-2)*

actual data bytes), offset = 0, counter = 0:

**Table 6.107: E2E Profile 44 example state initialization**

Result data of E2E\_P44Protect() with short data length (length 16 bytes, means 4

**Byte 1 2 3 4 5 6 7 8 Data** 0x00 0x10 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 9 10 11 12 13 14 15 16 Data** 0x86 0x2b 0x05 0x56 0x00 0x00 0x00 0x00

**Table 6.108: E2E Profile 44 example short**

Result data of E2E\_P44Protect() with minimum data length (4 data bytes), offset = 64

**Byte 1 2 3 4 5 6 7 8 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 9 10 11 12 13 14 15 16 Data** 0x00 0x18 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 17 18 19 20 21 22 23 24 Data** 0x69 0xd7 0x50 0x2e 0x00 0x00 0x00 0x00

**Table 6.109: E2E Profile 44 example short with SOME/IP use case**

<span id="page-191-1"></span>**[PRS\_E2E\_00740]** dProfile 4m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID, Source ID, Message Type, Message Result (see [Table](#page-191-2) [6.110\)](#page-191-2).c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1)*

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message

**Table 6.110: E2E Profile 4m mechanisms**

For details of CRC calculation, the usage of start values and XOR values see

P04MCALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.111: Profile 4m-specific data**

In the E2E Profile 4m, the user data layout (of the data to be protected) is not constrained by E2E Profile 4m - there is only a requirement that the length of data to be

193 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

For behavior and flowcharts of E2E method Profile 4m see [section](#page-49-0) [6.4.](#page-49-0)

The header of the E2E Profile 4m has one fixed layout, as follows:

Type 'request'.

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCPIP.

by CRC library.

Data ID 32 bits, unique system-wide.

Source ID 28-bits, unique system-wide.

The specification of the profile uses the following placeholders:

P04MLENGTH\_POS 0 P04MLENGTH\_LEN 2 P04MCOUNTER\_POS 2 P04MCOUNTER\_LEN 2 P04MDATAID\_POS 4 P04MDATAID\_LEN 4 P04MCRC\_POS 8 P04MCRC\_LEN 4 P04MMESSAGE\_POS 12

**Placeholder Replacement**

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-192-0"></span>**6.15.1 Header Layout**

protected is multiple of 1 byte.

Message Type 2-bits, request (0) vs. response (1).

**Transmission Order 0 1 2 3**

**Table 6.112: E2E Profile 4m Header**

Hereby 'T' denotes the E2E Message Type and 'R' denotes the E2E Message Result. The bit numbering shown above represents the order in which bits are transmitted. The

2. LSB First (least significant bit within byte first) - imposed by TCP/IP network

For example, the 16 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 7 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

The header can be placed at a specific location in the protected data, by configuring

<span id="page-193-1"></span>**[PRS\_E2E\_00852]** dThe E2E\_P04mProtect, E2E\_P04mForward, E2E\_P04mSourceCheck and E2E\_P04mSinkCheck functions "Config" shall have the following members defined in [Table](#page-193-2) [6.113.](#page-193-2)c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

194 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(16\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that DataLength is >= MinDataLength. The value shall be <= 4096\*8 (4kB)

checks that DataLength is <= MaxDataLength. The value shall be <= 4096\*8 (4kB)

and it shall be >= MinDataLength

and shall be >= 16\*8

**0** E2E Length E2E Counter

**4** E2E Data ID **8** E2E CRC

**12** T R E2E Source ID

E2E header fields (e.g. E2E Counter) are encoded as:

the offset of the entire E2E header.

<span id="page-193-0"></span>**6.15.2 Profile 4m Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

<span id="page-193-2"></span>**Name Type Description**

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

**Pos**

counter values of two consecutively re-

ceived valid Data.

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

**Table 6.113: E2E Profile 4m Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.114: E2E Profile 4m protocol example configuration**

**Table 6.115: E2E Profile 4m example state initialization**

The result data of an E2E\_P04mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

<span id="page-194-2"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0xae 0x67 0x4c 0xa0 0x00 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.116: E2E Profile 4m example short - request (Message Type =**

195 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

**E2E\_P04mConfigType field Value**

**E2E\_P04mProtectStateType field Value** Counter 0

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-194-2) [6.116.](#page-194-2)

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 128 MaxDataLength 32768 MaxDeltaCounter 1

<span id="page-194-0"></span>**6.15.3 E2E Profile 4m Protocol Examples**

to be different:

<span id="page-194-1"></span>**6.15.4 Request Example**

<span id="page-195-0"></span>**6.15.5 Response Example**

<span id="page-195-1"></span>**6.15.6 Error Response Example**

The result data of an E2E\_P04mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-195-2"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x85 0x25 0x76 0x19 0x40 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.117: E2E Profile 4m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

The result data of an E2E\_P04mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-195-3"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x23 0x45 0x57 0x0f 0x50 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.118: E2E Profile 4m example short - ERROR reponse (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_ERROR)**

196 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-195-3) [6.118.](#page-195-3)

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-195-2) [6.117.](#page-195-2)

<span id="page-196-0"></span>**6.16 Specification of E2E Profile 7m**

**Control field Description**

Counter 32 bits.

Length 32 bits, to support dynamic-size data.

Data ID 32 bits, unique system-wide.

Source ID 28-bits, unique system-wide.

Message Type 2-bits, request (0) vs. response (1).

'request'.

The specification of the profile uses the following placeholders:

P07MLENGTH\_POS 8 P07MLENGTH\_LEN 4 P07MCOUNTER\_POS 12 P07MCOUNTER\_LEN 4 P07MDATAID\_POS 16 P07MDATAID\_LEN 4 P07MCRC\_POS 0 P07MCRC\_LEN 8 P07MMESSAGE\_POS 20

**Placeholder Replacement**

P07MCALCULATE\_CRC Crc\_CalculateCRC64()

For behavior and flowcharts of E2E method Profile 7m see [section](#page-49-0) [6.4.](#page-49-0)

**Table 6.120: Profile 8m-specific data**

197 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-196-2"></span>*[RS\\_E2E\\_08533\)](#page-22-2)*

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-196-1"></span>**[PRS\_E2E\_00783]** dProfile 7m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID, Source ID, Message Type, Message Result (see [Table](#page-196-2) [6.119\)](#page-196-2).c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1)*

CRC 64 bits, polynomial in normal form 0x42F0E1EBA9EA3693, pro-

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message Type

**Table 6.119: E2E Profile 7m mechanisms**

For details of CRC calculation, the usage of start values and XOR values see

Note: This CRC polynomial is also known as "CRC-64 (ECMA)".

vided by CRC library.

<span id="page-197-0"></span>**6.16.1 Header Layout**

**Pos**

protected is multiple of 1 byte.

In the E2E Profile 7m, the user data layout (of the data to be protected) is not constrained by E2E Profile 7m - there is only a requirement that the length of data to be

> **Transmission Order 0 1 2 3**

> > **Table 6.121: E2E Profile 7m Header**

Hereby 'T' denotes the E2E Message Type and 'R' denotes the E2E Message Result. The bit numbering shown above represents the order in which bits are transmitted. The

2. LSB First (least significant bit within byte first) - imposed by TCP/IP network

For example, the 32 bits of the E2E counter are transmitted in the following order (higher number meaning higher significance): 24 25 26 27 28 29 30 31 16 17 18 19 20

The header can be placed at a specific location in the protected data, by configuring

<span id="page-197-2"></span>**[PRS\_E2E\_00851]** dThe E2E\_P07mProtect, E2E\_P07mForward, E2E\_P07mSourceCheck and E2E\_P07mSinkCheck functions "Config" shall have the following members defined in [Table](#page-197-3) [6.122.](#page-197-3)c*[\(RS\\_E2E\\_08528,](#page-18-1) [RS\\_E2E\\_08537\)](#page-23-1)*

DataID Unsigned Integer A system-unique identifier of the Data.

198 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

The header of the E2E Profile 7m has one fixed layout, as follows:

**0** E2E CRC **4** E2E CRC **8** E2E Length **12** E2E Counter **16** E2E Data ID

**20** T R E2E Source ID

E2E header fields (e.g. E2E Counter) are encoded as:

21 22 23 7 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

the offset of the entire E2E header.

<span id="page-197-1"></span>**6.16.2 Profile 7m Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

<span id="page-197-3"></span>**Name Type Description**

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(24\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

checks that DataLength is >= MinDataLength. The value shall be <= 4194304\*8

checks that DataLength is <= MaxDataLength. The value shall be <= 4194304\*8 (4MB) and it shall be >= MinDataLength

counter values of two consecutively re-

(4MB) and shall be >= 24\*8

ceived valid Data.

Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

**Table 6.122: E2E Profile 7m Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.123: E2E Profile 7m protocol example configuration**

**Table 6.124: E2E Profile 7m example state initialization**

The result data of an E2E\_P07mProtect() call with short data length (length 28 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID =

199 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P07mConfigType field Value**

**E2E\_P07mProtectStateType field Value** Counter 0

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 192 MaxDataLength 32768 MaxDeltaCounter 1

<span id="page-198-0"></span>**6.16.3 E2E Profile 7m Protocol Examples**

to be different:

<span id="page-198-1"></span>**6.16.4 Request Example**

0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

<span id="page-199-1"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0xae 0x96 0xa7 0xd0 0xa5 0x01 0x75 0x94

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x1c 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x12 0x34 0x56 **Field** *DataID Message Type*, *Message Result*, *Source ID*

**Table 6.125: E2E Profile 7m example short - request (Message Type =**

The result data of an E2E\_P07mProtect() call with short data length (length 28 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-199-2"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0xa6 0x2d 0x64 0x86 0xe8 0x3f 0x2c 0xaf

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x1c 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x40 0x12 0x34 0x56 **Field** *DataID Message Type*, *Message Result*, *Source ID*

**Table 6.126: E2E Profile 7m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

200 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *Length Counter*

**Byte 24 25 26 27 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Field** *Length Counter*

**Byte 24 25 26 27 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-199-2) [6.126.](#page-199-2)

**Field** *CRC*

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-199-1) [6.125.](#page-199-1)

**Field** *CRC*

<span id="page-199-0"></span>**6.16.5 Response Example**

<span id="page-200-0"></span>**6.16.6 Error Response Example**

The result data of an E2E\_P07mProtect() call with short data length (length 28 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-200-3"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x09 0xd9 0xe8 0x0c 0x47 0x34 0x32 0x02

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x1c 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x50 0x12 0x34 0x56 **Field** *DataID Message Type*, *Message Result*, *Source ID*

**Table 6.127: E2E Profile 7m example short - ERROR response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_ERROR)**

<span id="page-200-2"></span>**[PRS\_E2E\_01107]** dProfile 08m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [Table](#page-200-4)

CRC 32 bits, polynomial in normal form 0x1F4ACFB13, provided by

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message Type

**Table 6.128: E2E Profile 8m mechanisms**

201 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

used by FlexRay, CAN and LIN and TCPIP.

Note: This CRC polynomial is different from the CRC polynomials

**Field** *Length Counter*

**Byte 24 25 26 27 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-200-3) [6.127.](#page-200-3)

**Field** *CRC*

<span id="page-200-1"></span>**6.17 Specification of E2E Profile 8m**

<span id="page-200-4"></span>**Control field Description**

Counter 32 bits.

[6.128\)](#page-200-4).c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_08530,](#page-22-1) [RS\\_E2E\\_08533\)](#page-22-2)*

Length 32 bits, to support dynamic-size data.

CRC library.

Data ID 32 bits, unique system-wide.

Source ID 28-bits, unique system-wide.

Message Type 2-bits, request (0) vs. response (1).

'request'.

For details of CRC calculation, the usage of start values and XOR values see

P08MCALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.129: Profile 8m-specific data**

In the E2E Profile 8m, the user data layout (of the data to be protected) is not constrained by E2E Profile 8m - there is only a requirement that the length of data to be

> **Transmission Order 0 1 2 3**

> > **Table 6.130: E2E Profile 8m Header**

The bit numbering shown above represents the order in which bits are transmitted. The

202 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

2. LSB First (least significant bit within byte first) - imposed by TCPIP bus

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

For behavior and flowcharts of E2E method Profile 8m see [section](#page-49-0) [6.4.](#page-49-0)

The header of the E2E Profile 8m has one fixed layout, as follows:

**0** E2E CRC E2E Length E2E Counter E2E Data ID

**16** T R E2E Source ID

E2E header fields (e.g. E2E Counter) are encoded as:

1. Big Endian (most significant byte first) - imposed by profile

The specification of the profile uses the following placeholders:

P08MLENGTH\_POS 4 P08MLENGTH\_LEN 4 P08MCOUNTER\_POS 8 P08MCOUNTER\_LEN 4 P08MDATAID\_POS 12 P08MDATAID\_LEN 4 P08MCRC\_POS 0 P08MCRC\_LEN 4 P08MMESSAGE\_POS 16

**Placeholder Replacement**

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-201-0"></span>**6.17.1 Header Layout**

**Pos**

protected is multiple of 1 byte.

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(20\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

checks that DataLength is >= MinDataLength. The value shall be >= 20\*8 and <=

checks that DataLength is <= MaxDataLength. The value shall be <= 4294967295

counter values of two consecutively re-

MaxDataLength

>= MinDataLength

ceived valid Data.

For example, the 32 bits of the E2E Counter are transmitted in the following order (higher number meaning higher significance): 24 25 26 27 28 29 30 31 16 17 18 19 20

The header can be placed at a specific location in the protected data, by configuring

<span id="page-202-2"></span>**[PRS\_E2E\_01154]** dThe E2E\_P08mProtect, E2E\_P08mForward, and E2E\_P08mCheck functions "Config" shall have the following members defined in

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

**Table 6.131: E2E Profile 8m Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

203 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**E2E\_P08mConfigType field Value**

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 160 MaxDataLength 32768

21 22 23 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

<span id="page-202-3"></span>**Name Type Description**

the offset of the entire E2E header.

[Table](#page-202-3) [6.131.](#page-202-3)c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-202-0"></span>**6.17.2 Profile 8m Configuration Type**

<span id="page-202-1"></span>**6.17.3 E2E Profile 8m Protocol Examples**

to be different:

MaxDeltaCounter 1

**E2E\_P08mProtectStateType field Value** Counter 0

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-203-2) [6.134.](#page-203-2)

<span id="page-203-0"></span>**6.17.4 Request Example**

<span id="page-203-1"></span>**6.17.5 Response Example**

**Table 6.132: E2E Profile 8m protocol example configuration**

**Table 6.133: E2E Profile 8m example state initialization**

The result data of an E2E\_P08mProtect() call with short data length (length 24 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

<span id="page-203-2"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x6d 0xf0 0x5e 0xba 0x00 0x00 0x00 0x18

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x00 0x12 0x34 0x56 0x00 0x00 0x00 0x00

**Table 6.134: E2E Profile 8m example short - request (Message Type =**

The result data of an E2E\_P08mProtect() call with short data length (length 24 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-203-3"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x46 0xb2 0x64 0x03 0x00 0x00 0x00 0x18

**Byte 8 9 10 11 12 13 14 15** 5

204 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *CRC Length*

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Field** *CRC Length*

**Field** *Counter DataID*

**Field** *Message Type*, *Message Result*, *Source ID Data*

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-203-3) [6.135.](#page-203-3)

4 **Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x40 0x12 0x34 0x56 0x00 0x00 0x00 0x00

**Table 6.135: E2E Profile 8m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

The result data of an E2E\_P08mProtect() call with short data length (length 24 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-204-3"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0xe0 0xd2 0x45 0x15 0x00 0x00 0x00 0x18

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x50 0x12 0x34 0x56 0x00 0x00 0x00 0x00

**Table 6.136: E2E Profile 8m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

<span id="page-204-2"></span>**[PRS\_E2E\_01155]** dProfile 44m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID, Source ID, Message Type, Message Result (see [Table](#page-204-4) [6.137\)](#page-204-4).c*[\(RS\\_E2E\\_08529,](#page-21-0) [RS\\_E2E\\_-](#page-22-1)*

205 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *Counter DataID*

**Field** *Message Type*, *Message Result*, *Source ID Data*

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-204-3) [6.136.](#page-204-3)

**Field** *CRC Length*

**Field** *Counter DataID*

**Field** *Message Type*, *Message Result*, *Source ID Data*

Length 16 bits, to support dynamic-size data.

<span id="page-204-1"></span>**6.18 Specification of E2E Profile 44m**

**Control field Description**

Counter 16 bits.

<span id="page-204-4"></span>*[08530,](#page-22-1) [RS\\_E2E\\_08533\)](#page-22-2)*

<span id="page-204-0"></span>**6.17.6 Error Response Example**

CRC 32 bits, polynomial in normal form 0x1F4ACFB13, provided by CRC library.

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message

**Table 6.137: E2E Profile 44m mechanisms**

For details of CRC calculation, the usage of start values and XOR values see

P44MCALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.138: Profile 44m-specific data**

In the E2E Profile 44m, the user data layout (of the data to be protected) is not constrained by E2E Profile 44m - there is only a requirement that the length of data to be

206 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

For behavior and flowcharts of E2E method Profile 44m see [section](#page-49-0) [6.4.](#page-49-0)

The header of the E2E Profile 44m has one fixed layout, as follows:

Type 'request'.

Data ID 32 bits, unique system-wide.

Source ID 28-bits, unique system-wide.

The specification of the profile uses the following placeholders:

P44MLENGTH\_POS 0 P44MLENGTH\_LEN 2 P44MCOUNTER\_POS 2 P44MCOUNTER\_LEN 2 P44MDATAID\_POS 4 P44MDATAID\_LEN 4 P44MCRC\_POS 8 P44MCRC\_LEN 4 P44MMESSAGE\_POS 12

**Placeholder Replacement**

SWS\_CRCLibrary[\[3\]](#page-14-5).

<span id="page-205-0"></span>**6.18.1 Header Layout**

protected is multiple of 1 byte.

Message Type 2-bits, request (0) vs. response (1).

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCPIP.

**Transmission Order 0 1 2 3**

**Table 6.139: E2E Profile 44m Header**

Hereby 'T' denotes the E2E Message Type and 'R' denotes the E2E Message Result. The bit numbering shown above represents the order in which bits are transmitted. The

2. LSB First (least significant bit within byte first) - imposed by TCP/IP network

For example, the 16 bits of the E2E Counter are transmitted in the following order (higher number meaning higher significance): 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

The header can be placed at a specific location in the protected data, by configuring

<span id="page-206-1"></span>**[PRS\_E2E\_01202]** dThe E2E\_P44mProtect, E2E\_P44mForward, and E2E\_P44mCheck functions "Config" shall have the following members defined in

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

207 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(16\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that DataLength is >= MinDataLength. The value shall be <= 4096\*8 (4kB)

checks that DataLength is <= MaxDataLength. The value shall be <= 4096\*8 (4kB)

counter values of two consecutively re-

and it shall be >= MinDataLength

and shall be >= 16\*8

ceived valid Data.

**0** E2E Length E2E Counter

**4** E2E Data ID **8** E2E CRC

**12** T R E2E Source ID

E2E header fields (e.g. E2E Counter) are encoded as:

the offset of the entire E2E header.

[Table](#page-206-2) [6.140.](#page-206-2)c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-206-0"></span>**6.18.2 Profile 44m Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

<span id="page-206-2"></span>**Name Type Description**

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

**Pos**

**Table 6.140: E2E Profile 44m Configuration Type**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.141: E2E Profile 44m protocol example configuration**

**Table 6.142: E2E Profile 44m example state initialization**

The result data of an E2E\_P44mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

<span id="page-207-2"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x2e 0x82 0xb4 0x56 0x00 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.143: E2E Profile 44m example short - request (Message Type =**

208 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

**E2E\_P44mConfigType field Value**

**E2E\_P44mProtectStateType field Value** Counter 0

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-207-2) [6.143.](#page-207-2)

DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 128 MaxDataLength 32768 MaxDeltaCounter 1

<span id="page-207-0"></span>**6.18.3 E2E Profile 44m Protocol Examples**

to be different:

<span id="page-207-1"></span>**6.18.4 Request Example**

<span id="page-208-0"></span>**6.18.5 Response Example**

<span id="page-208-1"></span>**6.18.6 Error Response Example**

The result data of an E2E\_P44mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-208-2"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x1c 0xc0 0x8e 0xef 0x40 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.144: E2E Profile 44m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

The result data of an E2E\_P44mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

<span id="page-208-3"></span>**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x83 0xb1 0xed 0x25 0x50 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.145: E2E Profile 44m example short - ERROR response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_ERROR)**

209 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-208-3) [6.145.](#page-208-3)

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-208-2) [6.144.](#page-208-2)

<span id="page-209-0"></span>**6.19 Specification of E2E state machine**

provided to the consumer (RTE/SWC/COM).

<span id="page-209-1"></span>**6.19.1 Overview of the state machine**

or former behavior).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

machine extended).c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

machine.

tended:

The E2E Profile check()-functions verifies data in one cycle. This function only determines if data in that cycle are correct or not. In contrary, the state machine builds up a state out of several results of check() function within a reception window, which is then

The state machine is applicable for all E2E profiles. Profiles P01 and P02 can be configured to work together with the state machine. However, the behavior of P01/P02 alone, regardless how it is configured, is different to the behavior of P01/P02 + state

The state machine can be configured based on the parameter TransitToInvalidEx-

<span id="page-209-2"></span>**[PRS\_E2E\_00675]** dBy TransitToInvalidExtended==0 (false): the state machine shall behave according to [Figure](#page-210-3) [6.129.](#page-210-3) There is no direct transition from NODATA to IN-VALID, no transition from INIT to INVALID due to counter-related faults (Autosar R19-11

<span id="page-209-3"></span>**[PRS\_E2E\_00676]** dBy TransitToInvalidExtended==1 (true): the state machine shall behave according to [Figure](#page-211-0) [6.130.](#page-211-0) The direct transition from NODATA to INVALID is covered, transition from INIT to INVALID due to counter-related faults is covered (state

E2E\_SM\_VALID - communication within limits - ok to USE data

E2E\_SM\_INVALID - communication not within limits - do NOT use data

[too many ERRORs or too few

OKs]

[NOT (too many ERROR or too

<span id="page-210-3"></span>**Figure 6.129: E2E state machine overview**

<span id="page-210-2"></span>**[PRS\_E2E\_00354]** dThe E2E state machine shall be implemented by the functions

<span id="page-210-1"></span>**[PRS\_E2E\_00345]** dDepending on the configuration parameter TransitToInvalidExtended, the E2E State machine shall exhibit the behavior with respect to the function

1. In case of TransitToInvalidExtended==0 (false): The E2E\_SMCheck() shall be-

2. In case TransitToInvalidExtended==1 (true): The E2E\_SMCheck() shall behave

4. At every invocation of E2E\_SMCheck, the ProfileStatus can be processed (as

5. After that, there is an examination of two counters: State->ErrorCount and State- >OKCount (continuously used through all different states). Depending on their

211 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

3. The current state (e.g. E2E\_SM\_VALID) is stored in State->SMState

values, there is a transition to a new state, stored in State->SMState.

few OK)]

[too many ERRORs or WrongSequence or NoNewData or

Repeated]

E2E\_SMCheck() and E2E\_SMCheckInit()c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

E2E\_SMCheck() as shown in [Figure](#page-210-3) [6.129](#page-210-3) or [Figure](#page-211-0) [6.130:](#page-211-0)

shown by logical step E2E\_SMAddStatus())

[NOT (too many ERROR or

few OK)]

E2E\_SM\_DEINIT

E2E\_SM\_INIT - COMMUNICATION INITIALIZATION - for queued reception: do NOT use datat. For unqueued reception: configured InitValue might be provided.

1st Data with no ERROR

<span id="page-210-0"></span>**6.19.2 State machine specification**

have according to [Figure](#page-210-3) [6.129.](#page-210-3)

according to [Figure](#page-211-0) [6.130.](#page-211-0)

c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

[too many errors or NoNewData]

E2E\_SM\_NODATA - wait for 1st reception - do NOT use data

init

E2E\_SM\_INIT

E2E\_SMCheck(ProfileStatus, Config,

/E2E\_SMAddStatus(ProfileStatus,

[ProfileStatus != E2E\_P\_ERROR && ProfileStatus !=

E2E\_P\_NONEWDATA] /E2E\_SMClearStatus(State, Config)

> [(State->ErrorCount <= Config- >MaxErrorStateInit) && (State->OkCount >=

Config->MinOkStateInit)] /E2E\_SMClearRemainingStatus(State, Config, E2E\_SM\_VALID)

[FALSE ]

Config->ClearToInvalid == TRUE

[ELSE]

State)

State)

[State->ErrorCount > Config- >MaxErrorStateInit || (((State- >WindowTopIndex-1)% WindowSizeInit)+1-State->OkCount > Config->WindowSizeInit - Config-

>MinOkStateInit)]

[TRUE]

Config)

/E2E\_SMClearStatus(State,

E2E\_SM\_NODATA

State)

State)

[ELSE]

 - 

E2E\_SM\_DEINIT

E2E\_SMCheck(ProfileStatus, Config,

State)]

[E2E\_SMCheck(ProfileStatus, Config,

[ELSE]

/return E2E\_E\_WRONGSTATE

/E2E\_SMAddStatus(ProfileStatus,

-

 !

%%&

[State -> WindowTopIndex ==0]

"

#\$\$ --- - E2E\_SM\_INVALID

[ELSE]

State)

State)

[ProfileStatus == E2E\_P\_ERROR] /E2E\_SMClearStatus (State, Config)

<span id="page-211-0"></span>**Figure 6.130: E2E state machine check**

212 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

/E2E\_SMClearRemainingStatus(State, Config, E2E\_SM\_INVALID)

[ELSE]

[ELSE]

E2E\_SM\_VALID

E2E\_SMCheck(ProfileStatus, Config,

/E2E\_SMAddStatus(ProfileStatus,

[ELSE]

[Config->ClearToInvalid == TRUE]] /E2E\_SMClearStatus(State, Config)

State)

State)

[(State->ErrorCount <= Config- >MaxErrorStateValid) && (State- >OkCount >= Config- >MinOkStateValid)]

, -\* .\$ /

#13

\$-

!' " \$\$(

( # \$\$) \*+

\$ 0 1 #, # 13

> [(State->ErrorCount <= Config- >MaxErrorStateInvalid) && (State->OkCount >= Config- >MinOkStateInvalid)] /E2E\_SMClearRemainingStatus (State, Config, E2E\_SM\_VALID)

E2E\_SMCheck(ProfileStatus, Config,

/E2E\_SMAddStatus(ProfileStatus,

# !01 <sup>2</sup>

<span id="page-212-0"></span>**6.19.3 FTTI and E2E parameters**

parameters:

the fault detection). By neglectable tFR, FTTI=tFD.

tion can be used: 2 \* WindowSizeInit-2 <= nFD.

MinOkStateValid)\*CycleTime.

Considering the suggestion, switching to safe state by INVALID, the E2E state machine parameters can be chosen in such a way that the FTTI of the E2E fault can be fulfilled.

Usually, FTTI =tFD+tFR, where tFD is fault detection time (E2E fault-debouncing time), and tFR is fault reaction time (time for SW/HW fault reaction to switch to safe state after

With consideration of the cycle time of the E2E protected data, we can calculate nFD=tFD/cycleTime. The following hints can be considered by determining the E2E

1. WindowSizeInit-1 <= nFD. For example, by state NODATA, the state machine will switch to INVALID if the number of NoNewData reaches WindowSizeInit, and the duration is (WindowSizeInit-1)\*CycleTime. By state INIT, the fault detection time is then (WindowSizeInit-MinOkStateInit)\*CycleTime. By state transition from NO-DATA to INIT, and then to INVALID (e.g. first NoNewData, then WrongSequence), the total duration might exceed tFD. If this is relevant, then the following calcula-

2. WindowSizeValid-MinOkStateValid <= nFD. For example, by state VALID, the state machine will switch to INVALID, if the number of WrongSequence reaches (WindowSizeValid-MinOkStateValid+1), and the duration is (WindowSizeValid-

<span id="page-212-1"></span>**[PRS\_E2E\_00466]** dThe step E2E\_SMAddStatus(ProfileStatus, State) in

213 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_SMCheck() shall behave as shown in [Figure](#page-213-0) [6.131.](#page-213-0)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

 

 -

-

[FALSE]

E2E\_SMAddStatus(ProfileStatus,

State->ProfileStatusWindow[State->WindowTopIndex] = ProfileStatus

E2E\_SM\_NODATA -

<span id="page-213-0"></span>**Figure 6.131: E2E state machine step E2E\_SMAddStatus**

E2E\_SMAddStatus is just a logical step in the algorithm, it may (but it does not have to be) implemented as a separate function. It is not a module API function. The value State->OKCount represents the number of received E2E\_P\_OK status. The value State->ErrorCounter represents the number of E2E\_P\_ERROR status. The remaining status values represent counter errors, which don't contribute to State->OKCount or

214 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[TRUE]

CurrentWindowSize = WindowSizeValid, WindowSizeInvalid, WindowSizeInit, dependent on State->SMState

In State->ProfileStatusWindow[] count E2E\_P\_OK from State- >WindowTopIndex down to State->WindowTopIndex - CurrentWindowSize + 1 (with wraparound). Store number of E2E\_P\_OK to State->OKCount In State->ProfileStatusWindow[] count E2E\_P\_ERROR from State- >WindowTopIndex down to State->WindowTopIndex - CurrentWindowSize + 1 (with wraparound). Store number of E2E\_P\_ERROR to State->ErrorCount

> If State->WindowTopIndex >= WindowSizeValid -1 State->WindowTopIndex = 0 (wraparound) else State->WindowTopIndex++

> > -- -

-- -

-- -

State)

State->SMState ==

State->ErrorCount.

E2E\_SM\_INVALID

[E2E\_SMCheckInit(State, Config)]

[E2E\_SMCheckInit(State, Config)]

E2E\_SM\_VALID

<span id="page-214-0"></span>**[PRS\_E2E\_00375]** dThe E2E State machine shall have the behavior with respect to the function E2E\_SMCheckInit() as shown in [Figure](#page-214-1) [6.132.](#page-214-1)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

[E2E\_SMCheckInit(State, Config)]

<span id="page-214-1"></span>**Figure 6.132: E2E state machine step E2E\_SMCheckInit**

215 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

/E2E\_SMClearProfileStatus(ProfileStatus, State)

E2E\_SM\_INIT

E2E\_SM\_NODATA

E2E\_SM\_DEINIT

[E2E\_SMCheckInit(State, Config)]

E2E\_SMClearStatus(ProfileStatus, State)

<span id="page-215-0"></span>**[PRS\_E2E\_00467]** dThe step E2E\_SMClearStatus(State, Config) in E2E\_SMCheck() shall behave as shown in [Figure](#page-215-2) [6.133.](#page-215-2)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

-

 - 

 

 
-

State->ProfileStatusWindow[] = E2E\_P\_NOTAVAILABLE

State->OKCount = 0

State->ErrorCount = 0

State->WindowTopIndex = 0

<span id="page-215-2"></span>**Figure 6.133: E2E state machine step E2E\_SMCheck**

<span id="page-215-1"></span>**[PRS\_E2E\_00607]** dThe step E2E\_SMClearRemainingStatus(Config, State) in E2E\_SMCheck() shall have the following behavior: [Figure](#page-215-3) [6.134.](#page-215-3)c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

CurrentWindowSize < NextWindowSize

<span id="page-215-3"></span>**Figure 6.134: E2E state machine step E2E\_SMClearRemainingStatus**

216 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

-

 

 

 

 

 

 

!

 - 

 --

"#

 -

E2E\_SMClearRemainingStatus(State, Config, NextState)

Set CurrentWindowSize to WindowSizeValid if State->SMState equals E2E\_SM\_VALID or E2E\_SM\_NODATA WindowSizeInvalid if State->SMState equals E2E\_SM\_INVALID WindowSizeInit if State->SMState equals E2E\_SM\_INIT

NextWindowSize = WindowSizeValid or WindowSizeInvalid, dependent on NextState

Set all elements in State->ProfileStatusWindow[] to E2E\_P\_NOTAVAILABLE except the latest n elements, for n = CurrentWindowSize

<span id="page-216-0"></span>**6.19.3.1 E2E State Machine Configuration Type**

<span id="page-216-4"></span>**Name Type Description**

defined in (see [Table](#page-216-4) [6.146\)](#page-216-4).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-216-1"></span>**6.19.3.2 E2E State Machine State Type**

defined in (see [Table](#page-216-5) [6.147\)](#page-216-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

ProfileStatusWindow Unsigned Integer

<span id="page-216-5"></span>**Name Type Description**

Array

<span id="page-216-2"></span>**[PRS\_E2E\_00668]** dThe E2E State Machines 'Config' object shall have the members

WindowSizeValid Unsigned Integer Size of the monitoring window for the state ma-

WindowSizeInit Unsigned Integer Size of the monitoring windows for the state ma-

WindowSizeInvalid Unsigned Integer Size of the monitoring window for the state ma-

MaxErrorStateInit Unsigned Integer Maximal number of checks in which ProfileSta-

MinOkStateValid Unsigned Integer Minimal number of checks in which ProfileSta-

MaxErrorStateValid Unsigned Integer Maximal number of checks in which ProfileSta-

MinOkStateInvalid Unsigned Integer Minimum number of checks in which Pro-

MaxErrorStateInvalid Unsigned Integer Maximal number of checks in which ProfileSta-

ClearToInvalid Boolean Clear monitoring window data on transition to

**Table 6.146: E2E State Machine Configuration Type**

<span id="page-216-3"></span>**[PRS\_E2E\_00669]** dThe E2E State Machines 'State' object shall have the members

217 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

chine during state VALID.

chine during state INIT.

E2E\_SM\_INIT).

E2E\_SM\_VALID.

E2E\_SM\_VALID).

E2E\_SM\_VALID.

E2E\_SM\_INVALID).

be WindowSizeValid.

state INVALID.

chine during state INVALID.

tus equals to E2E\_P\_ERROR was determined, within the last WindowSize checks (for the state

tus equals to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_SM\_VALID) required to keep in state

tus equals to E2E\_P\_ERROR was determined, within the last WindowSize checks (for the state

fileStatus equals to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_SM\_INVALID) required to change to state

tus equals to E2E\_P\_ERROR was determined, within the last WindowSize checks (for the state

An array in which the ProfileStatus values of the last E2E-checks are stored. The array size shall

E2E\_P\_OK was determined, within the last Win-

E2E\_P\_ERROR was determined, within the last

is not explicitly used in the pseudocode of the state machine, because it is expressed in UML

WindowTopIndex Unsigned Integer index in the array, at which the next ProfileStatus

OkCount Unsigned Integer Count of checks in which ProfileStatus equal to

ErrorCount Unsigned Integer Count of checks in which ProfileStatus equal to

SMState Enumeration The current state in the state machine. The value

**Table 6.147: E2E State Machine State Type**

<span id="page-217-2"></span>**[PRS\_E2E\_00596]** dThe E2E State Machine uses the following enumeration values to

E2E\_SM\_VALID Communication functioning properly according to E2E, data can be

E2E\_SM\_INIT There has been some data received since startup, but it is not yet pos-

**Table 6.148: E2E State Machine Check Status Enumeration**

<span id="page-217-1"></span>**6.19.3.4 Profile specific Check Status to State Machine Check Status mappings**

This section targets the single mappings between each Profile specific check state to

<span id="page-217-3"></span>**[PRS\_E2E\_00597]** dThe E2E State Machine uses the following enumeration values as input from the Profile specific check functions (see [Table](#page-217-5) [6.149\)](#page-217-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P\_OK Check of the message was successful and no error was

218 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

found

E2E\_P\_REPEATED A repeated counter was received E2E\_P\_NONEWDATA No new message was received

E2E\_P\_ERROR An error was detected in the received message.

E2E\_SM\_DEINIT State before E2E\_SMCheckInit() is invoked, data cannot be used. E2E\_SM\_NODATA No data from the sender is available since the initialization, data cannot

sible use it, data cannot be used.

E2E\_SM\_INVALID Communication not functioning properly, data cannot be used.

<span id="page-217-0"></span>**6.19.3.3 E2E State Machine Status Enumeration**

used.

be used.

the check states used by the E2E State Machine.

<span id="page-217-5"></span>**Name Description**

**Name Description**

<span id="page-217-4"></span>indicate its current status (see [Table](#page-217-4) [6.148\)](#page-217-4).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

is to be written.

dowSize checks.

as UML states.

WindowSize checks.

E2E\_P\_WRONGSEQUENCE The received message contains wrong counter

**Profile Specific State State Machine State**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

<span id="page-218-4"></span>**Profile Specific State State Machine State**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**Profile Specific State State Machine State**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED

<span id="page-218-3"></span>scribed in table [Table](#page-218-3) [6.150\)](#page-218-3).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P01STATUS\_OK,

E2E\_P01STATUS\_SYNC

E2E\_P01STATUS\_INITIAL

E2E\_P01STATUS\_OK,

E2E\_P01STATUS\_INITIAL

E2E\_P01STATUS\_SYNC

E2E\_P02STATUS\_OK,

E2E\_P02STATUS\_SYNC

E2E\_P02STATUS\_OKSOMELOST,

E2E\_P01STATUS\_OKSOMELOST,

E2E\_P01STATUS\_WRONGSEQUENCE

<span id="page-218-5"></span>scribed in table [Table](#page-218-5) [6.152\)](#page-218-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P01STATUS\_OKSOMELOST,

E2E\_P01STATUS\_WRONGSEQUENCE

described in table [Table](#page-218-4) [6.151\)](#page-218-4).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

**Table 6.149: E2E State Machine Check Status Enumeration**

<span id="page-218-0"></span>**[PRS\_E2E\_00598] Mapping Profile 1 to State Machine** dThe mapping between Profile 1 specific check states to the input for the E2E State Machine since R4.2 is de-

**Table 6.150: E2E Profile 1 specific Check Status Mapping since R4.2**

<span id="page-218-2"></span>**[PRS\_E2E\_00641] Mapping Profile 1 to State Machine** dThe mapping between Profile 1 specific check states to the input for the E2E State Machine prior to R4.2 is

**Table 6.151: E2E Profile 1 specific Check Status Mapping prior to R4.2**

<span id="page-218-1"></span>**[PRS\_E2E\_00599] Mapping Profile 2 to State Machine** dThe mapping between Profile 2 specific check states to the input for the E2E State Machine since R4.2 is de-

219 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

E2E\_P\_WRONGSEQUENCE

E2E\_P\_WRONGSEQUENCE

E2E\_P\_WRONGSEQUENCE

E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**Profile Specific State State Machine State**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**Profile Specific State State Machine State**

**Profile Specific State State Machine State**

E2E\_P05STATUS\_ERROR E2E\_P\_ERROR E2E\_P05STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P05STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P04STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P04STATUS\_ERROR E2E\_P\_ERROR E2E\_P04STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**Table 6.152: E2E Profile 2 specific Check Status Mapping since R4.2**

<span id="page-219-2"></span>**[PRS\_E2E\_00670] Mapping Profile 2 to State Machine** dThe mapping between Profile 2 specific check states to the input for the E2E State Machine prior to R4.2 is

**Table 6.153: E2E Profile 2 specific Check Status Mapping prior to R4.2**

<span id="page-219-0"></span>**[PRS\_E2E\_00600] Mapping Profile 4 to State Machine** dThe mapping between Profile 4 specific check states to the input for the E2E State Machine is described in table

**Table 6.154: E2E Profile 4 specific Check Status Mapping**

<span id="page-219-1"></span>**[PRS\_E2E\_00601] Mapping Profile 5 to State Machine** dThe mapping between Profile 5 specific check states to the input for the E2E State Machine is described in table

220 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_OK

E2E\_P02STATUS\_WRONGSEQUENCE

<span id="page-219-3"></span>described in table [Table](#page-219-3) [6.153\)](#page-219-3).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P02STATUS\_INITIAL

E2E\_P02STATUS\_OK,

E2E\_P02STATUS\_SYNC

E2E\_P02STATUS\_INITIAL

<span id="page-219-4"></span>[Table](#page-219-4) [6.154\)](#page-219-4).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-219-5"></span>[Table](#page-219-5) [6.155\)](#page-219-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P05STATUS\_OKSOMELOST

E2E\_P05STATUS\_OK,

E2E\_P04STATUS\_OKSOMELOST

E2E\_P04STATUS\_OK,

E2E\_P02STATUS\_OKSOMELOST,

E2E\_P02STATUS\_WRONGSEQUENCE

E2E\_P05STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**Profile Specific State State Machine State**

**Profile Specific State State Machine State**

<span id="page-220-5"></span>**Profile Specific State State Machine State**

E2E\_P08STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P08STATUS\_ERROR E2E\_P\_ERROR E2E\_P08STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P08STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P07STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P07STATUS\_ERROR E2E\_P\_ERROR E2E\_P07STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P06STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P06STATUS\_ERROR E2E\_P\_ERROR E2E\_P06STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P06STATUS\_NONEWDATA E2E\_P\_NONEWDATA

<span id="page-220-3"></span>[Table](#page-220-3) [6.156\)](#page-220-3).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-220-4"></span>[Table](#page-220-4) [6.157\)](#page-220-4).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

[Table](#page-220-5) [6.158\)](#page-220-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P08STATUS\_OKSOMELOST

E2E\_P08STATUS\_OK,

E2E\_P07STATUS\_OKSOMELOST

E2E\_P07STATUS\_OK,

E2E\_P06STATUS\_OKSOMELOST

E2E\_P06STATUS\_OK,

**Table 6.155: E2E Profile 5 specific Check Status Mapping**

<span id="page-220-0"></span>**[PRS\_E2E\_00602] Mapping Profile 6 to State Machine** dThe mapping between Profile 6 specific check states to the input for the E2E State Machine is described in table

**Table 6.156: E2E Profile 6 specific Check Status Mapping**

<span id="page-220-1"></span>**[PRS\_E2E\_00603] Mapping Profile 7 to State Machine** dThe mapping between Profile 7 specific check states to the input for the E2E State Machine is described in table

**Table 6.157: E2E Profile 7 specific Check Status Mapping**

<span id="page-220-2"></span>**[PRS\_E2E\_00850] Mapping Profile 8 to State Machine** dThe mapping between Profile 8 specific check states to the input for the E2E State Machine is described in table

**Table 6.158: E2E Profile 8 specific Check Status Mapping**

221 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_OK

<span id="page-221-0"></span>**[PRS\_E2E\_00604] Mapping Profile 11 to State Machine** dThe mapping between Profile 11 specific check states to the input for the E2E State Machine is described in

**Table 6.159: E2E Profile 11 specific Check Status Mapping**

<span id="page-221-1"></span>**[PRS\_E2E\_00605] Mapping Profile 22 to State Machine** dThe mapping between Profile 22 specific check states to the input for the E2E State Machine is described in

**Table 6.160: E2E Profile 22 specific Check Status Mapping**

<span id="page-221-2"></span>**[PRS\_E2E\_00738] Mapping Profile 44 to State Machine** dThe mapping between Profile 44 specific check states to the input for the E2E State Machine is described in

**Table 6.161: E2E Profile 44 specific Check Status Mapping**

<span id="page-221-3"></span>**[PRS\_E2E\_00826] Mapping Profile 4m to State-Machine** dThe mapping between Profile 4m specific check states to the input for the E2E-State Machine is described in

222 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_OK

<span id="page-221-4"></span>**Profile Specific State State Machine State**

**Profile Specific State State Machine State**

**Profile Specific State State Machine State**

E2E\_P44STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P44STATUS\_ERROR E2E\_P\_ERROR E2E\_P44STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P44STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P22STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P22STATUS\_ERROR E2E\_P\_ERROR E2E\_P22STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P22STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P11STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P11STATUS\_ERROR E2E\_P\_ERROR E2E\_P11STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P11STATUS\_NONEWDATA E2E\_P\_NONEWDATA

table [Table](#page-221-4) [6.159\)](#page-221-4).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P11STATUS\_OKSOMELOST

<span id="page-221-5"></span>table [\(Table](#page-221-5) [6.160\)](#page-221-5).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P22STATUS\_OKSOMELOST

<span id="page-221-6"></span>table [Table](#page-221-6) [6.161\)](#page-221-6).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P44STATUS\_OKSOMELOST

<span id="page-221-7"></span>table [Table](#page-221-7) [6.162\)](#page-221-7).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P44STATUS\_OK,

E2E\_P22STATUS\_OK,

E2E\_P11STATUS\_OK,

**Profile Specific State State Machine State**

<span id="page-222-1"></span>**Profile Specific State State Machine State**

E2E\_P07MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P07MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P07MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P04MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**Table 6.162: E2E Profile 4m specific Check Status Mapping**

<span id="page-222-0"></span>**[PRS\_E2E\_00827] Mapping Profile 7m to State-Machine** dThe mapping between Profile 7m specific check states to the input for the E2E-State Machine is described in

**Table 6.163: E2E Profile 7m specific Check Status Mapping**

223 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E\_P04MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P04MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P\_OK

E2E\_P\_OK

E2E\_P04MSTATUS\_OK,

E2E\_P04MSTATUS\_OKSOMELOST

table [Table](#page-222-1) [6.163\)](#page-222-1).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E\_P07MSTATUS\_OKSOMELOST

E2E\_P07MSTATUS\_OK,

<span id="page-223-0"></span>**7 E2E API specification**

<span id="page-223-1"></span>**7.1 API of middleware to applications**

provides an additional output object providing E2E check results.

• middleware\_receive(out dataRecord, out e2eResult)

QUENCE, NOTAVAILABLE, NONEWDATA.

OK E2E\_PyySTATUS\_OK

WRONGCRC E2E\_PyySTATUS\_ERROR REPEATED E2E\_PyySTATUS\_REPEATED NONEWDATA E2E\_PyySTATUS\_NONEWDATA

OK E2E\_PyySTATUS\_OKSOMELOST

WRONGSEQUENCE E2E\_PyySTATUS\_WRONGSEQUENCE

values are: VALID, DEINIT, NODATA, INIT, INVALID.

<span id="page-223-3"></span>**[PRS\_E2E\_00322]** dThe e2eResult shall contain pieces of information:

chapter is split into two parts.

dataRecord, a set of functions:

c*[\(RS\\_E2E\\_08534\)](#page-22-3)*

c*[\(RS\\_E2E\\_08534\)](#page-22-3)*

• middleware\_send(in dataRecord)

This chapter defines an abstract API of E2E supervision. E2E is supposed to be invoked by middleware, but the results of checks are visible to the application, so this

Use case items like [PRS\_E2E\_UC\_xxx] represent general hints on how to use the

The API to the applications is imposed by the middleware (e.g. RTE or ara::com). E2E

<span id="page-223-4"></span>**[PRS\_E2E\_UC\_00321]** dThe middleware should provide, for each exchanged

• e2eStatus: Profile-independent status of the reception on one single Data in one cycle. Possible values are: OK, REPEATED, WRONGCRC, WRONGSE-

• e2eState: Status of the communication channel exchanging the data. Possible

<span id="page-223-2"></span>**[PRS\_E2E\_00677]** dThe mapping between profile independent and profile specific states shall be as described in the table[\(Table](#page-223-5) [7.1\)](#page-223-5): (yy is one of the profiles

**Profile independent result Profile specific result with yy one of profiles**

**Table 7.1: Mapping between profile independent and specific states**

224 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**(01,02,04,05,06,07,08,11,22,44,04m,07m)**

<span id="page-223-5"></span>01,02,04,05,06,07,08,11,22,44,04m,07m)c*[\(RS\\_E2E\\_08534,](#page-22-3) [RS\\_E2E\\_08528\)](#page-18-1)*

E2E protocol. However, they should not be read as requirements or limitation.

<span id="page-224-2"></span>**[PRS\_E2E\_00678]** dThe mapping between communication channel status and state machine states shall be as described in the tabl[eTable](#page-224-4) [7.2\)](#page-224-4):c*[\(RS\\_E2E\\_08534,](#page-22-3) [RS\\_-](#page-27-5)*

**Table 7.2: Mapping between Communication Channel and State Machine States**

The E2E interface is independent from any middleware. It is designed with SOME/IP in mind, but it could work for any other middleware or software services, e.g. a database

The interface between the middleware and E2E operates on the serialized data, where:

• dataID is a unique identifier of the exchanged data/information. In case of multiple instantiation, each single instance gets typically a separate dataID, even if the

• serializedData - vector/array of serialized data, where E2E header is located, next

• e2eResult - result of E2E checks, see previous section for the definition.

<span id="page-224-3"></span>**[PRS\_E2E\_00828]** dFor C/S (method) communication the E2E protocol shall provide

• E2E\_check(in dataID, in messageType, in messageResult, in sourceID, in serial-

• E2E\_check(in dataID, in messageType, in messageResult, out sourceID, in seri-

225 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2E adds E2E header (sender side) and E2E check E2E header (receiver side).

<span id="page-224-1"></span>**[PRS\_E2E\_00323]** dE2E protocol shall provide the following interface:

• E2E\_check(in dataID, inout serializedData): e2eResult

• E2E\_protect(in dataID, inout serializedData)

• E2E\_forward(in dataID, inout serializedData)

same type of information is transmitted

**Communication channel status Result of E2E\_SMCheck**

VALID E2E\_SM\_VALID NODATA E2E\_SM\_NODATA DEINIT E2E\_SM\_DEINIT INIT E2E\_SM\_INIT INVALID E2E\_SM\_INVALID

<span id="page-224-4"></span>*[E2E\\_08548\)](#page-27-5)*

<span id="page-224-0"></span>**7.2 API of E2E**

where:

requesting to protect its data.

to serialized data

c*[\(RS\\_E2E\\_08534\)](#page-22-3)*

the following interface:

izedData): e2eResult

alizedData): e2eResult

• E2E\_protect(in dataID, in messageType, in messageResult, in sourceID, inout

• E2E\_forward(in dataID, in messageType, in messageResult, in sourceID, inout

• dataID is a unique identifier of the exchanged data/information. In case of multiple instantiation, each single instance gets typically a separate dataID, even if the

• messageType is used to distinguish between request and response messages

• messageResult is used to distinguish between normal response and error re-

• sourceID is a unique identifier of the source of the exchanged data/information. In case C/S (method) communication, each single client gets a separate sourceID.

• serializedData - vector/array of serialized data, where E2E header is located, next

• e2eResult - result of E2E checks, see previous section for the definition.

E2E header by E2E\_check() and shall be provided to caller.c*[\(RS\\_E2E\\_08534\)](#page-22-3)*

The middleware is responsible to provide an adaptation to E2E functional interface.

<span id="page-225-0"></span>**[PRS\_E2E\_00318]** dThe middleware shall determine the DataID, the Message Type, the Message Result, and the SourceID of the currently exchanged information.c*[\(RS\\_-](#page-22-3)*

For example, in case of SOME/IP events, it needs to determine DataID based on ser-

<span id="page-225-1"></span>**[PRS\_E2E\_00319]** dThe middleware invokes E2E functions providing them the DataID the Message Type, the Message Result, and the SourceID together with the data.c

<span id="page-225-2"></span>**[PRS\_E2E\_00320]** dOn the receiver side, the middleware shall provide the e2eResult

226 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Note that there are two overloads for E2E\_check() that differ w.r.t. the direction of the sourceID. On the source side (i.e., the client side in case of C/S communication) the sourceID shall be provided by the caller to the E2E\_check() in order to have the sourceID in the E2E header verified against the passed one. On the sink side (i.e., the server side in case of C/S communication) the sourceID shall be extracted from the

serializedData)

serializedData)

sponse messages

to serialized data

viceid/eventid/instanceid tuple.

determined by E2E to the receiver.c*[\(RS\\_E2E\\_08534\)](#page-22-3)*

*[E2E\\_08534\)](#page-22-3)*

*[\(RS\\_E2E\\_08534\)](#page-22-3)*

same type of information is transmitted

where:

<span id="page-226-0"></span>**8 Configuration Parameters**

channel with E2E communication protection.

in [Table](#page-226-2) [8.1](#page-226-2)c*[\(RS\\_E2E\\_08534,](#page-22-3) [RS\\_E2E\\_08542\)](#page-27-6)*

6, 7, 11

11, 22

6, 7, 22

7, 11, 22

Protection.

the dataID.

minDataLength 4, 6, 7 For variable size data: minimum length of data in bits. maxDataLength 4, 6, 7 For variable size data: maximum length of data in bits.

counter value.

counterOffset 1, 11 Offset of the counter in the Data[] array in bits. Fixed for AP to 8. crcOffset 1, 11 Offset of the CRC in the Data[] array in bits. Fixed for AP to 0.

lost messages.

dataIdNibbleOffset 1, 11 Offset of the dataID nibble in the Data[] array in bits. Fixed for AP to 12.

and the previous valid message.

maxDeltaCounterInit 1, 2 Initial maximum allowed gap between two counter values of two consecutively

syncCounterInit 1, 2 The number of messages required for validating the consistency of the counter

5

227 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

<span id="page-226-2"></span>**Parameters Profile Description**

dataID 1, 4, 5,

dataLength 1, 2, 5,

offset 2, 4, 5,

maxDeltaCounter 4, 5, 6,

maxNoNewOrRepeated-

Data

**Parameters of legacy profiles (Only CP)**

ration options.

E2E supervision has the following configuration options for each protected data. Note that it is platform-specific how middleware associates a middleware communication

For each DataID, which uniquely represents data exchanged, there is a set of configu-

<span id="page-226-1"></span>**[PRS\_E2E\_00324]** dThe options for a E2E-protected data shall be available as defined

appear only once in the configuration. sourceID 4m, 7m This represents a unique numerical identifier. Note: ID is used for protection

profileName all This represents the identification of the concrete E2E profile. Possible profiles: 1 (only CP), 2 (only CP), 4, 5, 6, 7, 11, 22.

dataIdList 2, 22 List of 16 dataID values, where a different value is transmitted depending on

dataIdMode 1, 11 This attribute describes the inclusion mode that is used to include the two-byte Data ID in E2E communication protection.

Offset of the E2E header in the Data[] array in bits.

For fixed size data: length of data in bits.

sourceId can appear only once in the configuration.

This represents a unique numerical identifier. Note: ID is used for protection against masquerading. The details concerning the maximum number of values (this information is specific for each E2E profile) applicable for this attribute are controlled by a semantic constraint that depends on the category of the EndToEnd-

dataId is used as a unique identifier of a configuration object. One dataId can

against masquerading among different sources producing the same data w.r.t.

sourceId is used as a unique identifier of the source producing certaing data. One

Maximum allowed difference between the counter value of the current message

received valid Data. The maxDeltaCounter is increased on each reception try but only reset when receiving a valid message. This is to compensate for and tolerate

1, 2 The maximum amount of missing or repeated Data which the receiver does not

expect to exceed under normal communication conditions.

after exceeding the maxNoNewOrRepeatedData threshold.

4 profileBehavior 1, 2 Mapping of specific profile status values to unified profileStatus. False: legacy

AUTOSAR Classic Platform Release 4.2.

maxErrorStateInit Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSizeInit checks, for the state E2E\_SM\_INIT. maxErrorStateInvalid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined,

maxErrorStateValid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSizeValid checks, for the state E2E\_SM\_VALID.

minOkStateInit Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined, within the last WindowSizeInit checks, for the state E2E\_SM\_INIT.

minOkStateInvalid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

minOkStateValid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

within the last WindowSizeInvalid checks, for the state E2E\_SM\_INVALID.

within the last WindowSizeInvalid checks, for the state E2E\_SM\_INVALID.

within the last WindowSizeValid checks, for the state E2E\_SM\_VALID.

**Table 8.1: E2E configuration parameters**

This section contains general platform independent constraints. These belong to the

<span id="page-227-2"></span>**[PRS\_E2E\_CONSTR\_03176] Value range of windowSizeValid** d The value of the

<span id="page-227-4"></span>**[PRS\_E2E\_CONSTR\_06301] Dependency between windowSizeInvalid and windowSizeValid** d The following restriction shall be respected: WindowSizeIn-

<span id="page-227-5"></span>**[PRS\_E2E\_CONSTR\_06302] Dependency between windowSizeInit and windowSizeValid** d The following restriction shall be respected: windowSizeInit <=

<span id="page-227-3"></span>**[PRS\_E2E\_CONSTR\_03177] Dependency between maxErrorStateValid** d maxErrorStateInit and maxErrorStateInvalid The following restriction shall be respected: maxErrorStateValid >= maxErrorStateInit >= maxEr-

228 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

windowSizeValidattribute shall be greater or equal to 1.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

windowSizeValid Size of the monitoring window of state Valid for the E2E state machine. windowSizeInvalid Size of the monitoring window of state Invalid for the E2E state machine. windowSizeInit Size of the monitoring window of state Init for the E2E state machine. clearFromValidToInvalid Clear monitoring window on transition from state Valid to state Invalid.

**Parameters of E2E State Machine**

<span id="page-227-0"></span>**8.1 General Constraints**

<span id="page-227-1"></span>**8.1.1 E2E State Machine Settings**

WindowSizeValidc*[\(RS\\_E2E\\_08528\)](#page-18-1)*

rorStateInvalid >= 0c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

configuration parameters mentioned in [Table](#page-226-2) [8.1.](#page-226-2)

valid <= WindowSizeValidc*[\(RS\\_E2E\\_08528\)](#page-18-1)*

behavior, as before AUTOSAR Classic Platform Release 4.2,True: mapping according to new profiles (profile 4 and newer) interpretation of status, introduced in

<span id="page-228-0"></span>**[PRS\_E2E\_CONSTR\_03178] Dependency between minOkStateValid, minOk-StateInit and minOkStateInvalid** d The following restriction shall be respected: 1 <= minOkStateValid <= minOkStateInit <= minOkStateInvalidc*[\(RS\\_-](#page-18-1)*

<span id="page-228-1"></span>**[PRS\_E2E\_CONSTR\_03179] Dependency between minOkStateInit, maxErrorStateInit and WindowSizeInit** d The following restriction shall be respected: minOkStateInit + maxErrorStateInit <= WindowSizeInitc*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-228-2"></span>**[PRS\_E2E\_CONSTR\_03180] Dependency between minOkStateValid, maxErrorStateValid and windowSizeValid** d The following restriction shall be respected: minOkStateValid + maxErrorStateValid <= windowSizeValidc

<span id="page-228-3"></span>**[PRS\_E2E\_CONSTR\_03181] Dependency between minOkStateInvalid, max-ErrorStateInvalid and WindowSizeInvalid** d The following restriction shall be respected: minOkStateInvalid + maxErrorStateInvalid <= WindowSizeIn-

229 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

*[E2E\\_08528\)](#page-18-1)*

*[\(RS\\_E2E\\_08528\)](#page-18-1)*

validc*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-229-0"></span>**9 Protocol usage and guidelines**

[chapter](#page-29-0) [6](#page-29-0) also provides several requirements on usages.

<span id="page-229-1"></span>**9.1 E2E and SOME/IP**

limited to fixed length messages.

2. Protocol Version [8 bit]

3. Interface Version [8 bit]

4. Message Type [8 bit]

5. Return Code [8 bit]

6. Payload [variable size]

1. Payload [variable size]

c*[\(RS\\_E2E\\_08540\)](#page-26-0)*

c*[\(RS\\_E2E\\_08540,](#page-26-0) [RS\\_E2E\\_08541\)](#page-26-1)*

This chapter contains requirements on usage of E2E Supervision when designing and implementing safety-related systems, which are depending on E2E communication protection and which are not directly related to some specific functionality. Note that

Use case items like [PRS\_E2E\_UC\_xxx] represent general hints on how to use the

For the combination of E2E communication protection with SOME/IP, there needs to be a common definition of the on-wire protocol. Depending on architecture properties,

In general, all available E2E profiles can be used in combination with SOME/IP. However, they may have limitations, as for the maximum usable length of data, or being

<span id="page-229-3"></span>**[PRS\_E2E\_UC\_00239]** dFor profiles 1, 2, 4, 5, 6, 7, 11, and 22 the E2E CRC should

<span id="page-229-4"></span>**[PRS\_E2E\_USE\_00741]** dFor profiles 4m, 7m, 8m and 44m the E2E CRC shall be

<span id="page-229-2"></span>**[PRS\_E2E\_UC\_00238]** dThe E2E header should be placed after the Return Code depending on the chosen Offset value. The default Offset is 64 bit, which puts the E2E

230 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

calculated over the following parts of the serialized SOME/IP message.

header exactly after the Return Code.c*[\(RS\\_E2E\\_08540,](#page-26-0) [RS\\_E2E\\_08541\)](#page-26-1)*

E2E protocol. However, they should not be read as requirements or limitation.

the implementing components need to be configured and used accordingly.

The size of the E2E Header is dependent on the selected E2E profile.

1. Request ID (Client ID / Session ID) [32 bit]

be calculated over the following parts of the serialized SOME/IP message.

<span id="page-230-0"></span>**9.2 Client-Server Communication**

response or error response.c*[\(RS\\_E2E\\_08541\)](#page-26-1)*

of the counter range all possible jumps are valid.

tion can be interpreted as E2E\_P\_OK.

<span id="page-230-1"></span>**9.3 Periodic use of E2E check**

checks are derived).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

E2E Supervision.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

the E2E Protocol user.

<span id="page-230-2"></span>**9.4 Error handling**

be set to 1.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-230-7"></span>**[PRS\_E2E\_UC\_00606]** dWhen a client sends a request to the server, the server should use the received counter as sequence counter for the response, no matter if regular

<span id="page-230-3"></span>**[PRS\_E2E\_CONSTR\_06300] MaxDeltaCounter for Client-Server Communication (server)** d For Client-Server Communication the MaxDeltaCounter on server-side shall be set to the maximum of the value range of the sequence counter.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

<span id="page-230-4"></span>**[PRS\_E2E\_CONSTR\_06303] MaxDeltaCounter for Client-Server Communication (client)** d For Client-Server Communication the MaxDeltaCounter on client-side shall

Due to different send intervals of Clients the used counters will increment in a different rate, therefore counter jumps are inevitable. Due to the usage of the maximum value

Nonetheless the server could receive the same counter from two or more clients, which will raise a E2E\_P\_REPEATED error on the server side. Since the E2E-protection of Client-Server Communication cannot detect counter related errors reliably on the server side, the potentially raised E2E\_P\_REPEATED status code from the check func-

To detect specific communication failure modes e. g. loss a deadline monitoring on client side is required. Since the request and the response counter have to be equal, no deadline monitoring is possible via the E2E Protocol, this has to be implemented by

<span id="page-230-6"></span>**[PRS\_E2E\_UC\_00325]** dThe E2E check function should be invoked at least once within FTTI (FTTI is for the safety goals from which the requirements for this E2E

The E2E Supervision itself does not handle detected communication errors. It only detects such errors for single received data elements and returns this information to the callers (e.g. SW-Cs), which have to react appropriately. A general standardization

<span id="page-230-5"></span>**[PRS\_E2E\_UC\_00235]** dThe user (caller) of E2E Supervision, in particular the receiver, should provide the error handling mechanisms for the faults detected by the

231 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

of the error handling of an application is usually not possible.

<span id="page-231-0"></span>**9.5 Maximal lengths of Data, communication buses**

actual suitable values may differ based on the use case scenarios.

E2E Profile 1 and 11 32B E2E Profile 2 and 22 32B E2E Profile 4 and 4m 4 kB E2E Profile 5 4 kB E2E Profile 6 4 kB E2E Profile 7 and 7m 4 MB

by the user.

*[\(RS\\_E2E\\_08528\)](#page-18-1)*

*[\(RS\\_E2E\\_08528\)](#page-18-1)*

bit CRC, the burst error detection is up to 8 bits.

should not exceed 8 bytesc*[\(RS\\_E2E\\_08528\)](#page-18-1)*

The length of the message and the achieved hamming distance for a given CRC are related. To ensure the required diagnostic coverage the maximum length of data elements protected by a CRC needs to be selected appropriately. The E2E profiles are

All length values stated in this section are based on assumptions on suitable hamming distances for specific scenarios, without explicitly listing those assumptions. As such,

<span id="page-231-5"></span>**E2E Profile Suggested maximum applicable length including control**

**Table 9.1: E2E maximum data length**

In E2E Profiles 1 and 2, the Hamming Distance is 2, up to the given lengths. Due to 8

<span id="page-231-1"></span>**[PRS\_E2E\_UC\_00051]** dIn case of inter-ECU communication over FlexRay, the length of the complete Data (including application data, CRC and counter) protected by

This requirement only contains a reasonable maximum length evaluated during the design of the E2E profiles. The responsibility to ensure the adequacy of the implemented E2E communication protection using E2E Supervision for a particular system remains

<span id="page-231-4"></span>**[PRS\_E2E\_UC\_00466]** dIn case of inter-ECU communication over FlexRay, CAN, CAN FD, Ethernet suggested max. data length can be adopted (extended or reduced) if it can be justified by an analysis of a particular use case or network architecture.c

<span id="page-231-2"></span>**[PRS\_E2E\_UC\_00061]** dIn case of CAN or LIN the length of the complete data element (including application data, CRC and counter) protected by E2E Profiles 1 or 11

<span id="page-231-3"></span>**[PRS\_E2E\_UC\_00351]** dThe length of the complete Data (including application data and E2E header) protected by E2E Profiles 4, 5, 6 or 4m should not exceed 4kB.c

232 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

E2EProfiles 1, 2, 11, or 22 should not exceed 32 bytesc*[\(RS\\_E2E\\_08528\)](#page-18-1)*

**fields for inter-ECU communication**

intended to protect inter-ECU communication with lengths as listed in [Table](#page-231-5) [9.1](#page-231-5)

<span id="page-232-2"></span>**[PRS\_E2E\_UC\_00316]** dThe length of the complete Data (including application data and E2E header) protected by E2E Profile 7 or 7m should not exceed 4MB.c*[\(RS\\_-](#page-18-1)*

<span id="page-232-3"></span>**[PRS\_E2E\_UC\_00236]** dWhen using E2E Supervision, the designer of the functional or technical safety concept of a particular system using E2E Supervision should evaluate the maximum permitted length of the protected Data in that system, to ensure an

Thus, the specific maximum lengths for a particular system may be shorter (or maybe in some rare cases even longer) than the recommended maximum applicable lengths

If the protected data length exceeds the network bus frame limit (or payload limit), the data can be segmented on the sender side after the E2E communication protection, and be assembled on the receiver side before the E2E evaluation. The possible faults happening during segmentation/desegmentation can be considered as "corruption of

<span id="page-232-1"></span>**[PRS\_E2E\_UC\_00170]** dWhen designing the functional or technical safety concept of a particular system any user of E2E should ensure that the transmission of one undetected erroneous data element in a sequence of data elements between sender and receiver, protected with profile 1, 11, 2, 22, will not directly lead to the violation of

In other words, SW-C shall be able to tolerate the reception of one erroneous data element, whose error was not detected by the E2E Supervision. What is not required is that an SW-C tolerates two consecutive undetected erroneous data elements, because it is enough unlikely that two consecutive Data are wrong AND that for both Data the

When using LIN as the underlying communication network the residual error rate on protocol level is several orders of magnitude higher (compared to FlexRay and CAN) for the same bit error rate on the bus. The LIN checksum compared to the protocol CRC of FlexRay (CRC-24) and CAN (CRC-15) has different properties (e.g. hamming distance) resulting in a higher number of undetected errors coming from the bus (e.g. due to EMV). In order to achieve a maximum allowed residual error rate on application level, different error detection capabilities of the application CRC may be necessary,

E2E Profile 1 with E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH and E2E Profile 11 with E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH uses an implicit 2-byte Data ID, over which CRC8 is calculated. As a CRC over two different 2-byte numbers may result with the same CRC, some precautions must be taken by the user. See

233 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

SWS\_E2ELibrary items PRS\_E2E\_UC\_00072 and PRS\_E2E\_UC\_00073 [\[4\]](#page-14-6).

depending on the strength of the protection on the bus protocol level.

*[E2E\\_08528\)](#page-18-1)*

information".

defined for the E2E Profiles.

<span id="page-232-0"></span>**9.6 Functional Safety Requirements**

a safety goal of this system.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

error remains undetected by the E2E Supervision.

appropriate error detection capability.c*[\(RS\\_E2E\\_08539\)](#page-23-0)*

<span id="page-233-4"></span>**[PRS\_E2E\_UC\_00171]** dAny user of E2E Supervision should ensure, that within one implementation of a communication network every source of safety-related Data, protected by E2E Supervision, has a unique Source ID (E2E Profiles 4m, 7m).c*[\(RS\\_E2E\\_-](#page-18-1)*

This chapter provides some requirements and recommendations on how safety-related messages shall or should be defined. These recommendations can be also extended

This chapter provides some requirements and recommendation on how safety-related data structures shall or can be defined. They could also be extended to non-safety-

<span id="page-233-2"></span>**[PRS\_E2E\_UC\_00062]** dWhen using E2E Profiles, messages that have length < 8 bits should be allocated to one byte of a message, i.e. they should not span over two

<span id="page-233-3"></span>**[PRS\_E2E\_UC\_00063]** dWhen using E2E Profiles, messages that have length >= 8

<span id="page-233-5"></span>**[PRS\_E2E\_UC\_00320]** dWhen using E2E Profiles, the length of the data to be pro-

The previous recommendations cause that signals of type uint8, uint16 and uint32 fit exactly to respectively one, two or four byte(s) of a message. These recommendations

Figure [Figure](#page-233-6) [9.1](#page-233-6) is an example of signals (CRC, Alive and Sig1) that are not aligned

<span id="page-233-6"></span>**Figure 9.1: Example for alignment not following recommendations**

234 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

bits should start or finish at the byte limit of a messagec*[\(RS\\_E2E\\_08528\)](#page-18-1)*

also cause that for uint8, uint16 and uint32, the bit offsets are a multiple of 8.

*[08528\)](#page-18-1)*

<span id="page-233-0"></span>**9.7 Message Layout**

bytes.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

to the Byte limits.

to non-safety-related data transmissions.

<span id="page-233-1"></span>**9.7.1 Alignment of signals to byte limits**

related data structures if found adequate.

tected should be multiple of 8 bits.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

It can happen that some bits in a protected data structure are unused. In such a case, the sender does not send signals represented by these bits, and the receiver does not expect to receive signals represented by these bits. In order to have a systematically defined data structure and sender-receiver behavior, the unused bits are set to the

<span id="page-234-2"></span>**[PRS\_E2E\_UC\_00173]** dAny sender, which uses the E2E-Profiles, should fill all unused areas of a messages to a default value configured for the message).c*[\(RS\\_E2E\\_-](#page-18-1)*

For signal based communication of I-PDU's this is defined in the system template parameter ISignalIpdu.unusedBitPattern. The attribute unusedBitPattern is actually an

For each signal that is longer than 1 byte (e.g. uint16, uint32), the bytes of the signal

1. start with the least significant byte first - the significance of the byte increases with the increasing byte significance. This is called little Endian (i.e. little end

2. start with the most significant byte first - the significance of the byte decreases with the increasing byte significance. This is called big Endian (i.e. big end first).

For signal communication the underlaying COM-stack in contrary is responsible for copying each signal into/from an I-PDU (i.e. for serialization of set of variables into an array). An I-PDU is transmitted over a network without any alteration. Before placing a

2. Sender copies the converted data on I-PDU (serializes the signal), while copying

3. Sender COM delivers unaltered I-PDU to receiver COM (an I-PDU is just a byte

4. Receiver COM converts the Endianness of the signals in the received I-PDU (if

To achieve high level of interoperability, the automotive networks recommend a partic-

235 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

signal in an I-PDU, COM can, if needed, change the byte Endianness the value:

1. Sender converts the byte Endianness of the data

5. Receiver COM returns the converted signals.

<span id="page-234-3"></span>ular byte order, which is depicted in table [Table](#page-234-3) [9.2.](#page-234-3)

array unaltered by lower layers of the network stack),

configured). It may also do the sign extension (if configured),

**Network Byte order**

only used bits from the signals,

8-bit Byte pattern. It can take any value from 0x00 to 0xFF. Often 0xFF is used.

need to be placed in associated endianness. There are two ways to do it:

<span id="page-234-0"></span>**9.7.2 Unused bits**

*[08528\)](#page-18-1)*

first).

defined default value before calculation of the CRC.

<span id="page-234-1"></span>**9.7.3 Byte order (Endianness)**

FlexRay Little Endian CAN Little Endian LIN Little Endian TCP/IP Big Endian Byteflight Big Endian MOST Big Endian

and LIN are Little Endian, which results with the following requirement:

<span id="page-235-0"></span>**9.8 Configuration constraints on Data IDs**

unique DataIDList[] (for E2EProfile 2, 22).c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

additional requirements/constraints described in the sections below.

<span id="page-235-2"></span>**9.8.2 Double Data ID configuration of E2E Profile 1 and 11**

<span id="page-235-1"></span>**9.8.1 Data IDs**

**Table 9.2: Networks and their byte order**

The networks that have been initially targeted by E2E, which have been FlexRay, CAN

<span id="page-235-3"></span>**[PRS\_E2E\_UC\_00055]** dAny user of an E2E Profile should place multi-Byte data in the same byte order as the underlaying communication network.c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

To be able to verify the identity of the data elements or signal groups, none of two are allowed to have the same Data ID (E2E Profiles 1, 4, 5, 6, 7, 11, 4m, 7m) or same

It is recommended that the value of the Data ID be assigned by a central authority rather than by the developer of the software-component. The Data IDs are defined in

<span id="page-235-4"></span>**[PRS\_E2E\_UC\_00071]** dAny user of E2E Protocol should ensure that within one implementation of a communication network every safety-related data element, protected by E2E Protocol, has a unique Data ID (E2E Profiles 1, 4, 5, 6, 7, 11, 4m, 7m) or a

Note: For Profile 1 requirement (PRS\_E2E\_UC\_00071) may not be sufficient in some cases, because Data ID is longer than CRC, which results with additional requirements PRS\_E2E\_UC\_00072 and PRS\_E2E\_UC\_00073. In Case of Profile 1 the ID can be encoded in CRC by double Data ID configuration (both bytes of Data ID are included in CRC every time), or in alternating Data ID configuration (high byte or low byte of Data ID are put in CRC alternatively, depending of parity of Counter), there are different

In E2E Profiles 1 and 11, the CRC is 8 bits, whereas Data ID is 16bits. In the double Data ID configuration (both bytes of Data ID are included in CRC every time), like

236 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Software Component Template, and then realized in E2E\_PXXConfig structures.

DataIDList[] (E2E Profile 2, 22) within one system of communicating ECUs.

it is in the E2E variant 1A, all 16 bits are always included in the CRC calculation. In consequence, two different 16 bit Data IDs DI1 and DI2 of data elements DE1 and DE2 may have the same 8 bit CRC value. Now, a possible failure mode is for example that a gateway incorrectly routes a safety-related signal DE1 to the receiver of DE2. The receiver of DE2 receives DE1, but because the DI1 and DI2 are identical, the receiver might accept the message (this assumes that by accident the counter was also correct

To resolve this, there are additional requirements limiting the usage of ID space. Data elements with ASIL B and above shall have unique CRC over their Data ID, and signals having ASIL A requirements shall have a unique CRC over their Data IDs for a given

<span id="page-236-0"></span>**[PRS\_E2E\_UC\_00072]** dAny user of Profile 1 or 11 in Double Data ID configuration should ensure that assuming two data elements DE1 and DE2 on the same system (vehicle): for any data element DE1 having ASIL B, ASIL C or ASIL D requirements with Data ID DI1, there should not exist any other data element DE2 (of any ASIL) with

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI1),highbyte(DI1)} )

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI2),highbyte(DI2)} ).

The above requirement limits the usage of Data IDs of data having ASIL B, C, D to 255 distinct values in a given ECU, but gives the flexibility to define the Data IDs within the

For data elements having ASIL A requirements, the requirement is weaker - it requires

<span id="page-236-1"></span>**[PRS\_E2E\_UC\_00073]** dAny user of Profile 1 or 11 in Double Data ID configuration should ensure, that assuming two data elements DE1 and DE2, on the same system (vehicle): for any data element DE1 having ASIL A requirements with Data ID DI1, there should not exist any other data element DE2 (having ASIL A requirements) with

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI1),highbyte(DI1)} )

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI2),highbyte(DI2)} ).

The above two requirements PRS\_E2E\_UC\_00072 and PRS\_E2E\_UC\_00073 assume that DE1 and DE2 are on the same system. If DE1 and DE2 are exclusive

237 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

that there are no CRC collisions for the ASIL A signals of the same length:

Data ID DI2 and of the same lengthas DE1, where

exist any other data element DE2 (of any ASIL) with Data ID DI2, where:

and that possibly data length was the same for DE1 and DE2).

data element/signal length.

Data ID DI2, where:

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

16-bit naming space.

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

=

=

(i.e. either DE1 or DE2 are used, but never both together in the same system / vehicle configuration, e.g. DI is available in coupe configuration and DI2 in station wagon

In the alternating Data ID configuration, either high byte or low byte of Data ID is put in CRC alternatively, depending of parity of Counter. In this configuration, two consecutive Data are needed to verify the data identity. This is not about the reliability of the checksum or software, but really the algorithm constraint, as on every single Data only a single byte of the Data ID is transmitted and therefore it requires two consecutive

In the nibble Data ID configuration of E2E Profile 1 and 11, the low byte is not transmitted, but included in the CRC. Because the low byte has the length of 8 bits, it is the same as the CRC.Therefore, if two Data IDs are different in the low byte, this results

<span id="page-237-3"></span>**[PRS\_E2E\_UC\_00308]** dAny user of Profile 1 or 11 in Nibble Data ID configuration

2. the low nibble of high byte of Data ID is within the range 0x1..0xE (to avoid collisions with other E2E Profile 1 configurations that have 0x0 on this nibble, and to

3. The low byte of Data ID is different to low byte of any Data ID present in the same

<span id="page-237-2"></span>**[PRS\_E2E\_UC\_00317]** dWhen using E2E Profile Variants 1/11A and 1/11C in one

1. 1/11A data should use IDs that are < 256 (this means high byte shall be always

2. 1/11C data should use IDs that are >= 256 (this means high byte is always != 0)

3. Any low byte of 1/11C data id should be different to any low byte of 1/11A data

238 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

configuration), then CRC(DI1) = CRC(DI2) is allowed.

receptions to verify the Data ID of received Data.

with a different CRC over the Data ID low byte.

exclude the invalid value 0xF).

bus/system, the following should be respected:

should ensure that:

c*[\(RS\\_E2E\\_08528\)](#page-18-1)*

= 0)

ID.

c*[\(RS\\_E2E\\_08527\)](#page-18-2)*

<span id="page-237-1"></span>**9.8.4 Nibble configuration of E2E Profile 1 and 11**

1. the high nibble of high byte of Data ID is equal to 0

bus that uses E2E Profile in Double Data ID configuration.

and < 4'096 (0x10'00 - it means they fit to 12 bits).

<span id="page-237-0"></span>**9.8.3 Alternating Data ID configuration of E2E Profile 1 and 11**

Thanks to the Data ID distribution according to the above requirement, addressing errors can be detected: in particular, it can be detected when 1/11C message arrives to 1/11A destination. If 1/11C message receives to a 1/11A destination, then the CRC check will pass if low byte of the sent 1/11C message equals to the expected 1/11A

Example: 1A may use addresses 0 to 199, while 1C may use addresses where low byte is 200 to 255 and high byte is between 1 and 15. This allows to use additional (256-200)\*15 = 840 Data IDs. Once it is known, the corresponding E2E Library CRC

239 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

address - and this is excluded by the above requirement.

routines should be used.

<span id="page-239-0"></span>**A Usage and generation of DataID Lists for E2E**

An appropriate selection of DataIDs for the DataIDList in E2E Profiles 2 and 22 allows increasing the number of messages for which detection of masquerading is possible. The DataID is used when calculating the CRC checksum of a message, whereas the DataID is not part of the transmitted message itself, i.e. the message received by the

Any receiver of the intended message needs to know the DataID a priori. The performed check of the received CRC at the receiver side does only match if and only if the assumed DataID on the receiver side is identical to the DataID used at the sender side. Thus, the DataID allows protecting messages against masquerading. It is important that the used DataID is known solely by the intended sender and the intended

With a constant DataID (independent of the Counter) the maximum number of messages that can be protected independently using E2E Profile 2 is limited by the length of the CRC (i.e. with a CRC length of 8 bits the number of independent DataID is 2 \* 8 = 256, this equates to the maximum number of independent messages for detection of

However, E2E Profiles 2 and 22 uses a method to allow more messages to be protected against masquerading by exploiting the prerequisite that a single erroneously received message content does not violate the safety goal (a basic assumption taken in the

The basic idea in E2E Profiles 2 and 22 is to use a DataIDList with several DataIDs that are selected in a dynamic behavior for the calculation of the CRC checksum. The DataID is determined by selecting one element out of DataIDList, using the value of

The examples given below were selected to show two exemplary use cases. It is

Although the examples take some assumptions on the configuration, the argumentation is valid without loss of generality. For sake of simplicity, these additional constraints are

Consider a network with one or more nodes as sender (messages A to F) and one node as the intended receiver of the safety relevant message (message B). The messages

240 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

are configured to use the DataIDList as shown in [Figure](#page-240-1) [A.1](#page-240-1) and [Figure](#page-240-2) [A.2.](#page-240-2)

Counter as an index (for detailed description see E2E profile 2).

demonstrated how the detection of masquerading is performed.

**profile 2 and 22**

receiver does not contain this information.

design of applications of receiving SW-Cs).

not explained in the following examples.

<span id="page-239-2"></span>**A.1.1 Assumptions**

<span id="page-239-1"></span>**A.1 Example A (persistent routing error)**

receiver.

masquerading).

<span id="page-240-1"></span>**Figure A.1: Example for alignment not following recommendations -> Sender-ECU IDs**

<span id="page-240-2"></span>**Figure A.2: Example for alignment not following recommendations -> Receiver-ECU IDs**

In the example of Figure A.3 it is assumed that a routing error occurs at a specific point in time. All messages are of same length. The routing error persists until it is detected. For instance a bit flip of the routing table in a gateway could lead to such a constant misrouting. It is further assumed that the senders of messages B and E have the same

The receiver should only receive message B and expects therefore the DataIDs of DataIDList of message B. Every time the expected DataID matches with the used DataID in the CRC-protected message, the result of the CRC check will be valid. In any other case the CRC checksum in the message differs from the expected CRC result

As depicted, the first routing error occurs when both senders reach Counter = 6. Since the DataIDList in both senders have DataID = 18 for Counter = 6, the receiver will not detect the erroneously routed message of sender E. However, for any other Counter the values of DataIDs do not match, thus the CRC check in the receiver will be not valid. With this, it is obvious that the misrouting is detected at least for the second

241 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

received misrouted message (even if some messages were not received at all).

sequence counter (worst case situation for detection in the receiver).

and the outcome of the CRC check is not valid.

<span id="page-240-0"></span>**A.1.2 Solution**

**Figure A.3: Example A configuration**

Not every DataIDList is allowed to be used for every message length. A short explana-

Consider a message G with a total length of 8 bytes. Both, sender and receiver are

<span id="page-241-1"></span>**Figure A.4: Example B configuration (forbidden configuration)**

For the defined CRC generator polynomial in profile 2 and 22 the CRC checksums are

242 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Without loss of generality the payload is assumed to be [22,33,44,55,66,77].

<span id="page-241-0"></span>**A.1.3 Example B (forbidden configuration)**

tion to demonstrate this is shown in this example.

as follows:

configured to use the DataIDList depicted in [Figure](#page-241-1) [A.4](#page-241-1)

Counter Data DataID CRC-result

CRC( 0,22,33,44,55,66,77, 73) = 114 CRC( 1,22,33,44,55,66,77,144) = 197 CRC( 2,22,33,44,55,66,77,215) = 66 CRC( 3,22,33,44,55,66,77, 35) = 66 CRC( 4,22,33,44,55,66,77,106) = 207 CRC( 5,22,33,44,55,66,77,177) = 38 CRC( 6,22,33,44,55,66,77,248) = 20 CRC( 7,22,33,44,55,66,77, 68) = 165 CRC( 8,22,33,44,55,66,77,139) = 120 CRC( 9,22,33,44,55,66,77,210) = 44 CRC(10,22,33,44,55,66,77, 30) = 110 CRC(11,22,33,44,55,66,77,101) = 23

CRC(12,22,33,44,55,66,77,172) = 121 CRC(13,22,33,44,55,66,77,243) = 207 CRC(14,22,33,44,55,66,77, 63) = 141 CRC(15,22,33,44,55,66,77,134) = 175

on the bus).

<span id="page-242-0"></span>**A.2 Conclusion**

with a static DataID.

message length.

target network.

<span id="page-242-1"></span>**A.3 DataID List example**

same CRC checksum as DataID = 243 for Counter = 13.

quence counter could be undetected at the receiver side if

In both cases the second masquerading error is not detected.

which means that this enables to identify 500 different data.

1. the first routing error occurs at Counter = 2 and is persistent, or

2. the routing error occurs only at Counter = 4 and Counter = 13.

One can see that DataID = 215 for Counter = 2 leads to the same CRC checksum as DataID = 35 for Counter = 3. Moreover, DataID = 106 for Counter = 4 leads to the

A routing error of a non-CRC-protected message with constant payload and a se-

Thus, the considered DataIDList of message G in Figure A.4 shall not be used for messages with a total length of 8 bytes. (Remember: the DataID itself is never transmitted

The proposed method with dynamic DataIDs for CRC calculation allows protecting significantly (several orders of magnitude) more messages against masquerading than

The set of DataIDList needs to be generated with appropriate care to utilize the strength of the shown method. Every DataIDList is only allowed to be assigned once to a message within the network/system. The message length needs to be considered in the assignment process since not every DataIDList is allowed to be used for every

This section presents a part of exemplary DataIDList. The example has 500 lines,

This DataIDList of 9 subtables has been selected and tested with appropriate care to comply with current safety standards. Every user of the provided DataIDLists is responsible to check if the following list is suitable to fulfill his constraints of the intended

**Figure A.5**

**Figure A.6**

**Figure A.7**

**Figure A.8**

**Figure A.9**

**Figure A.10**

**Figure A.11**

**Figure A.12**

**Figure A.13**

<span id="page-251-0"></span>**B Constraint History**

<span id="page-251-2"></span>**B.1.1 Added Constraints**

**Number Heading**

Constraint 03176 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

Constraint 03177 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

Constraint 03178 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

Constraint 03179 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

Constraint 03180 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

Constraint 03181 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

Constraint 06300 in chapter [9.2](#page-230-0) ["Client-](#page-230-0)[Server Communi-](#page-230-0)

Constraint 06301 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

Constraint 06302 in chapter [8.1.1](#page-227-1) ["E2E](#page-227-1) [State Machine Set-](#page-227-1)

<span id="page-251-3"></span>**B.1.2 Changed Constraints**

[tings"](#page-227-1)

[tings"](#page-227-1)

[tings"](#page-227-1)

[tings"](#page-227-1)

[tings"](#page-227-1)

[tings"](#page-227-1)

[cation"](#page-230-0)

[tings"](#page-227-1)

[tings"](#page-227-1)

N/A

<span id="page-251-1"></span>**B.1 Constraint History R19-11**

Value range of windowSizeValid

maxErrorStateInvalid

StateInvalid

dowSizeValid

windowSizeInvalid

MaxDeltaCounter for Client-Server Communication

SizeInit

Dependency between maxErrorStateValid, maxErrorStateInit and

Dependency between minOkStateValid, minOkStateInit and minOk-

Dependency between minOkStateInit, maxErrorStateInit and window-

Dependency between minOkStateValid, maxErrorStateValid and win-

Dependency between minOkStateInvalid, maxErrorStateInvalid and

Dependency between windowSizeInvalid and windowSizeValid

Dependency between windowSizeInit and windowSizeValid

**Table B.1: added Constraints in R19-11**

<span id="page-252-0"></span>**B.1.3 Deleted Constraints**

<span id="page-252-1"></span>**B.1.4 Added Specification Items**

<span id="page-252-2"></span>**B.1.5 Changed Specification Items**

<span id="page-252-3"></span>**B.1.6 Deleted Specification Items**

<span id="page-252-4"></span>**B.2 Constraint History R20-11**

<span id="page-252-5"></span>**B.2.1 Added Constraints in R20-11**

<span id="page-252-6"></span>**B.2.2 Changed Constraints in R20-11**

<span id="page-252-7"></span>**B.2.3 Deleted Constraints in R20-11**

253 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

N/A

N/A

N/A

N/A

none

none

none

<span id="page-253-0"></span>**B.2.4 Added Traceables in R20-11**

[\[PRS\\_E2E\\_00641\]](#page-218-2) Mapping Profile 1 to State Machine

[\[PRS\\_E2E\\_00670\]](#page-219-2) Mapping Profile 2 to State Machine

5

254 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00640\]](#page-82-1)

[\[PRS\\_E2E\\_00644\]](#page-96-3) [\[PRS\\_E2E\\_00645\]](#page-96-4) [\[PRS\\_E2E\\_00646\]](#page-98-1) [\[PRS\\_E2E\\_00647\]](#page-116-5) [\[PRS\\_E2E\\_00648\]](#page-117-3) [PRS\_E2E\_00649] [PRS\_E2E\_00650] [\[PRS\\_E2E\\_00651\]](#page-122-1) [\[PRS\\_E2E\\_00652\]](#page-131-2) [\[PRS\\_E2E\\_00653\]](#page-132-3) [\[PRS\\_E2E\\_00654\]](#page-133-2) [\[PRS\\_E2E\\_00655\]](#page-143-5) [\[PRS\\_E2E\\_00656\]](#page-143-6) [\[PRS\\_E2E\\_00657\]](#page-144-1) [PRS\_E2E\_00658] [PRS\_E2E\_00659] [\[PRS\\_E2E\\_00660\]](#page-147-1) [\[PRS\\_E2E\\_00661\]](#page-168-5) [\[PRS\\_E2E\\_00662\]](#page-168-6) [\[PRS\\_E2E\\_00663\]](#page-169-1) [\[PRS\\_E2E\\_00664\]](#page-185-5) [\[PRS\\_E2E\\_00665\]](#page-185-6) [\[PRS\\_E2E\\_00666\]](#page-186-1) [\[PRS\\_E2E\\_00667\]](#page-119-2) [\[PRS\\_E2E\\_00668\]](#page-216-2) [\[PRS\\_E2E\\_00669\]](#page-216-3)

[\[PRS\\_E2E\\_00673\]](#page-31-5) [\[PRS\\_E2E\\_00675\]](#page-209-2) [\[PRS\\_E2E\\_00676\]](#page-209-3) [\[PRS\\_E2E\\_00677\]](#page-223-2) [\[PRS\\_E2E\\_00678\]](#page-224-2) [PRS\_E2E\_00679] [PRS\_E2E\_00680]

4

5

255 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00681] [PRS\_E2E\_00682] [PRS\_E2E\_00683] [PRS\_E2E\_00684] [PRS\_E2E\_00685] [PRS\_E2E\_00686] [PRS\_E2E\_00687] [PRS\_E2E\_00688] [PRS\_E2E\_00689] [PRS\_E2E\_00690] [PRS\_E2E\_00691] [PRS\_E2E\_00692] [PRS\_E2E\_00693] [PRS\_E2E\_00694] [PRS\_E2E\_00695] [PRS\_E2E\_00696] [PRS\_E2E\_00697] [PRS\_E2E\_00698] [PRS\_E2E\_00699] [PRS\_E2E\_00700] [PRS\_E2E\_00701] [PRS\_E2E\_00702] [PRS\_E2E\_00703] [PRS\_E2E\_00704] [PRS\_E2E\_00705] [\[PRS\\_E2E\\_00706\]](#page-150-2) [\[PRS\\_E2E\\_00707\]](#page-188-2) [PRS\_E2E\_00708] [PRS\_E2E\_00709] [PRS\_E2E\_00710] [PRS\_E2E\_00711] [PRS\_E2E\_00712] [PRS\_E2E\_00713] [PRS\_E2E\_00714] [PRS\_E2E\_00715] [PRS\_E2E\_00716] [PRS\_E2E\_00717] [PRS\_E2E\_00718] [PRS\_E2E\_00719]

4

5

256 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00738\]](#page-221-2) Mapping Profile 44 to State Machine

[PRS\_E2E\_00720] [PRS\_E2E\_00721] [PRS\_E2E\_00722] [PRS\_E2E\_00723] [PRS\_E2E\_00724] [PRS\_E2E\_00725] [PRS\_E2E\_00726] [PRS\_E2E\_00727] [PRS\_E2E\_00728] [PRS\_E2E\_00729] [PRS\_E2E\_00730] [PRS\_E2E\_00731] [PRS\_E2E\_00732] [PRS\_E2E\_00733] [PRS\_E2E\_00734] [\[PRS\\_E2E\\_00735\]](#page-190-2) [\[PRS\\_E2E\\_00736\]](#page-149-1) [PRS\_E2E\_00737]

[\[PRS\\_E2E\\_00739\]](#page-31-6) [\[PRS\\_E2E\\_00740\]](#page-191-1) [PRS\_E2E\_00741] [PRS\_E2E\_00742] [\[PRS\\_E2E\\_00743\]](#page-31-7) [PRS\_E2E\_00744] [PRS\_E2E\_00745] [PRS\_E2E\_00746] [PRS\_E2E\_00747] [PRS\_E2E\_00748] [PRS\_E2E\_00749] [PRS\_E2E\_00750] [PRS\_E2E\_00751] [PRS\_E2E\_00752] [PRS\_E2E\_00753] [PRS\_E2E\_00756] [PRS\_E2E\_00757] [PRS\_E2E\_00758] [PRS\_E2E\_00759] [PRS\_E2E\_00760]

4

5

257 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00768] Draft [PRS\_E2E\_00769] Draft [PRS\_E2E\_00770] Draft [PRS\_E2E\_00771] Draft

[PRS\_E2E\_00761] [PRS\_E2E\_00762] [PRS\_E2E\_00763] [PRS\_E2E\_00764] [PRS\_E2E\_00765] [PRS\_E2E\_00766] [PRS\_E2E\_00767]

[PRS\_E2E\_00772] [PRS\_E2E\_00773] [PRS\_E2E\_00774] [PRS\_E2E\_00775] [PRS\_E2E\_00776] [PRS\_E2E\_00777] [PRS\_E2E\_00778] [PRS\_E2E\_00779] [PRS\_E2E\_00780] [PRS\_E2E\_00781] [\[PRS\\_E2E\\_00783\]](#page-196-1) [PRS\_E2E\_00784] [PRS\_E2E\_00785] [PRS\_E2E\_00787] [PRS\_E2E\_00788] [PRS\_E2E\_00789] [PRS\_E2E\_00790] [PRS\_E2E\_00791] [PRS\_E2E\_00792] [PRS\_E2E\_00793] [PRS\_E2E\_00794] [PRS\_E2E\_00795] [PRS\_E2E\_00796] [PRS\_E2E\_00799] [PRS\_E2E\_00800] [PRS\_E2E\_00801] [PRS\_E2E\_00802] [PRS\_E2E\_00803]

4

5

258 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00811] Draft [PRS\_E2E\_00812] Draft [PRS\_E2E\_00813] Draft [PRS\_E2E\_00814] Draft

[\[PRS\\_E2E\\_00826\]](#page-221-3) Mapping Profile 4m to State-Machine [\[PRS\\_E2E\\_00827\]](#page-222-0) Mapping Profile 7m to State-Machine

[PRS\_E2E\_00804] [PRS\_E2E\_00805] [PRS\_E2E\_00806] [PRS\_E2E\_00807] [PRS\_E2E\_00808] [PRS\_E2E\_00809] [PRS\_E2E\_00810]

[PRS\_E2E\_00815] [PRS\_E2E\_00816] [PRS\_E2E\_00817] [PRS\_E2E\_00818] [PRS\_E2E\_00819] [PRS\_E2E\_00820] [PRS\_E2E\_00821] [PRS\_E2E\_00822] [PRS\_E2E\_00823] [PRS\_E2E\_00824] [PRS\_E2E\_00825]

[\[PRS\\_E2E\\_00828\]](#page-224-3) [PRS\_E2E\_00829] [PRS\_E2E\_00830] [PRS\_E2E\_00831] [PRS\_E2E\_00832] [PRS\_E2E\_00834] [PRS\_E2E\_00835] [PRS\_E2E\_00836] [PRS\_E2E\_00837] [PRS\_E2E\_00840] [PRS\_E2E\_00841] [PRS\_E2E\_00842] [PRS\_E2E\_00843] [PRS\_E2E\_00844] [PRS\_E2E\_00848]

4

5

259 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00850\]](#page-220-2) Mapping Profile 8 to State Machine

[PRS\_E2E\_00849]

[\[PRS\\_E2E\\_UC\\_-](#page-235-3)

[\[PRS\\_E2E\\_UC\\_-](#page-233-2)

[\[PRS\\_E2E\\_UC\\_-](#page-233-3)

[\[PRS\\_E2E\\_UC\\_-](#page-235-4)

[\[PRS\\_E2E\\_UC\\_-](#page-236-0)

[\[PRS\\_E2E\\_UC\\_-](#page-236-1)

[\[PRS\\_E2E\\_UC\\_-](#page-233-4)

[\[PRS\\_E2E\\_UC\\_-](#page-234-2)

[\[PRS\\_E2E\\_UC\\_-](#page-230-5)

[\[PRS\\_E2E\\_UC\\_-](#page-229-2)

[\[PRS\\_E2E\\_UC\\_-](#page-229-3)

[\[PRS\\_E2E\\_UC\\_-](#page-237-3)

[\[PRS\\_E2E\\_UC\\_-](#page-237-2)

[\[PRS\\_E2E\\_UC\\_-](#page-233-5)

[\[PRS\\_E2E\\_UC\\_-](#page-223-4)

[\[PRS\\_E2E\\_UC\\_-](#page-230-6)

[PRS\_E2E\_UC\_-

[\[PRS\\_E2E\\_UC\\_-](#page-230-7)

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[00055\]](#page-235-3)

[00062\]](#page-233-2)

[00063\]](#page-233-3)

[00071\]](#page-235-4)

[00072\]](#page-236-0)

[00073\]](#page-236-1)

[00171\]](#page-233-4)

[00173\]](#page-234-2)

[00235\]](#page-230-5)

[00238\]](#page-229-2)

[00239\]](#page-229-3)

[00308\]](#page-237-3)

[00317\]](#page-237-2)

[00320\]](#page-233-5)

[00321\]](#page-223-4)

[00325\]](#page-230-6)

00328]

[00606\]](#page-230-7)

00743]

00754]

00786]

4

**Table B.2: Added Traceables in R20-11**

5

260 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

<span id="page-259-0"></span>**B.2.5 Changed Traceables in R20-11**

**Number Heading**

[PRS\_E2E\_UC\_-

[\[PRS\\_E2E\\_USE\\_-](#page-229-4)

[\[PRS\\_E2E\\_00070\]](#page-81-2) [\[PRS\\_E2E\\_00082\]](#page-82-0) [\[PRS\\_E2E\\_00117\]](#page-104-3) [\[PRS\\_E2E\\_00118\]](#page-104-4) [\[PRS\\_E2E\\_00119\]](#page-103-3) [\[PRS\\_E2E\\_00120\]](#page-103-4) [\[PRS\\_E2E\\_00125\]](#page-107-2) [\[PRS\\_E2E\\_00126\]](#page-104-7) [\[PRS\\_E2E\\_00134\]](#page-107-3) [\[PRS\\_E2E\\_00150\]](#page-115-2) [\[PRS\\_E2E\\_00195\]](#page-83-2) [\[PRS\\_E2E\\_00218\]](#page-77-1) [\[PRS\\_E2E\\_00219\]](#page-101-3) [\[PRS\\_E2E\\_00299\]](#page-115-3) [\[PRS\\_E2E\\_00318\]](#page-225-0) [\[PRS\\_E2E\\_00319\]](#page-225-1) [\[PRS\\_E2E\\_00322\]](#page-223-3) [\[PRS\\_E2E\\_00323\]](#page-224-1) [\[PRS\\_E2E\\_00324\]](#page-226-1) [PRS\_E2E\_00330] [\[PRS\\_E2E\\_00345\]](#page-210-1) [\[PRS\\_E2E\\_00372\]](#page-121-2) [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00401\]](#page-126-5) [\[PRS\\_E2E\\_00421\]](#page-137-5) [\[PRS\\_E2E\\_00479\]](#page-134-1) [\[PRS\\_E2E\\_00480\]](#page-145-2) [PRS\_E2E\_00484]

00797]

[00741\]](#page-229-4)

4

5

261 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00598\]](#page-218-0) Mapping Profile 1 to State Machine [\[PRS\\_E2E\\_00599\]](#page-218-1) Mapping Profile 2 to State Machine [\[PRS\\_E2E\\_00600\]](#page-219-0) Mapping Profile 4 to State Machine [\[PRS\\_E2E\\_00601\]](#page-219-1) Mapping Profile 5 to State Machine [\[PRS\\_E2E\\_00602\]](#page-220-0) Mapping Profile 6 to State Machine [\[PRS\\_E2E\\_00603\]](#page-220-1) Mapping Profile 7 to State Machine [\[PRS\\_E2E\\_00604\]](#page-221-0) Mapping Profile 11 to State Machine [\[PRS\\_E2E\\_00605\]](#page-221-1) Mapping Profile 22 to State Machine

[PRS\_E2E\_00485] [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [\[PRS\\_E2E\\_00527\]](#page-174-5) [\[PRS\\_E2E\\_00588\]](#page-97-1) [\[PRS\\_E2E\\_00589\]](#page-117-2) [PRS\_E2E\_00590] [\[PRS\\_E2E\\_00591\]](#page-132-2) [\[PRS\\_E2E\\_00592\]](#page-143-4) [PRS\_E2E\_00593] [\[PRS\\_E2E\\_00594\]](#page-168-4) [\[PRS\\_E2E\\_00595\]](#page-185-4)

[\[PRS\\_E2E\\_00608\]](#page-87-1) [\[PRS\\_E2E\\_00609\]](#page-87-2) [\[PRS\\_E2E\\_00610\]](#page-87-3) [\[PRS\\_E2E\\_00611\]](#page-87-4) [\[PRS\\_E2E\\_00612\]](#page-88-0) [\[PRS\\_E2E\\_00613\]](#page-106-3) [\[PRS\\_E2E\\_00614\]](#page-107-4) [PRS\_E2E\_00615] [PRS\_E2E\_00616] [PRS\_E2E\_00617] [PRS\_E2E\_00618] [\[PRS\\_E2E\\_00619\]](#page-129-0) [\[PRS\\_E2E\\_00620\]](#page-129-1) [\[PRS\\_E2E\\_00621\]](#page-130-2) [\[PRS\\_E2E\\_00622\]](#page-139-4) [\[PRS\\_E2E\\_00623\]](#page-140-0) [\[PRS\\_E2E\\_00624\]](#page-140-1) [\[PRS\\_E2E\\_00625\]](#page-141-2) [PRS\_E2E\_00626]

4

**Table B.3: Changed Traceables in R20-11**

5

262 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00627] [PRS\_E2E\_00628] [PRS\_E2E\_00629] [\[PRS\\_E2E\\_00630\]](#page-160-2) [\[PRS\\_E2E\\_00631\]](#page-161-0) [\[PRS\\_E2E\\_00632\]](#page-162-0) [\[PRS\\_E2E\\_00633\]](#page-162-1) [\[PRS\\_E2E\\_00634\]](#page-163-1) [\[PRS\\_E2E\\_00635\]](#page-177-2) [\[PRS\\_E2E\\_00636\]](#page-178-0) [\[PRS\\_E2E\\_00637\]](#page-179-0) [\[PRS\\_E2E\\_00638\]](#page-180-2) [\[PRS\\_E2E\\_00639\]](#page-128-4) [\[PRS\\_E2E\\_UC\\_-](#page-231-1)

[00051\]](#page-231-1)

[00061\]](#page-231-2)

[00170\]](#page-232-1)

[00316\]](#page-232-2)

[00351\]](#page-231-3)

[00466\]](#page-231-4)

[\[PRS\\_E2E\\_UC\\_-](#page-231-2)

[\[PRS\\_E2E\\_UC\\_-](#page-232-1)

[\[PRS\\_E2E\\_UC\\_-](#page-232-2)

[\[PRS\\_E2E\\_UC\\_-](#page-231-3)

[\[PRS\\_E2E\\_UC\\_-](#page-231-4)

[PRS\_E2E\_00217] [PRS\_E2E\_00221] [PRS\_E2E\_00227] [PRS\_E2E\_00228] [PRS\_E2E\_00307] [PRS\_E2E\_00584] [PRS\_E2E\_00585]

<span id="page-261-0"></span>**B.2.6 Deleted Traceables in R20-11**

**Number Heading**

4

**Table B.4: Deleted Traceables in R20-11**

[constr\_3177] Dependency between maxErrorStateValid, maxErrorStateInit and

5

263 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

[constr\_3178] Dependency between minOkStateValid, minOkStateInit and

**Number Heading**

[PRS\_E2E\_00586] [PRS\_E2E\_00587] [PRS\_E2E\_UC\_-

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

<span id="page-262-0"></span>**B.3 Constraint History R21-11**

<span id="page-262-1"></span>**B.3.1 Added Constraints in R21-11**

<span id="page-262-2"></span>**B.3.2 Changed Constraints in R21-11**

<span id="page-262-3"></span>**B.3.3 Deleted Constraints in R21-11**

[constr\_3176] Value range of windowSizeValid

maxErrorStateInvalid

minOkStateInvalid

**Number Heading**

00237]

00235]

00236]

00237]

00321]

00325]

00606]

none

none

4

[constr\_3179] Dependency between minOkStateInit, maxErrorStateInit and

[constr\_3180] Dependency between minOkStateValid, maxErrorStateValid and

[constr\_6301] Dependency between windowSizeInvalid and windowSizeValid [constr\_6302] Dependency between windowSizeInit and windowSizeValid

[constr\_3181] Dependency between minOkStateInvalid, maxErrorStateInvalid and

**Table B.5: Deleted Constraints in R21-11**

5

264 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

windowSizeValid

windowSizeValid

windowSizeValid

<span id="page-263-0"></span>**B.3.4 Added Traceables in R21-11**

**Number Heading**

[\[PRS\\_E2E\\_00507\]](#page-155-2) [\[PRS\\_E2E\\_01107\]](#page-200-2) [\[PRS\\_E2E\\_01154\]](#page-202-2) [\[PRS\\_E2E\\_01155\]](#page-204-2) [\[PRS\\_E2E\\_01156\]](#page-50-1) [\[PRS\\_E2E\\_01157\]](#page-51-5) [\[PRS\\_E2E\\_01159\]](#page-51-3) [\[PRS\\_E2E\\_01160\]](#page-51-4) [\[PRS\\_E2E\\_01161\]](#page-52-3) [\[PRS\\_E2E\\_01162\]](#page-52-4) [\[PRS\\_E2E\\_01163\]](#page-52-5) [\[PRS\\_E2E\\_01164\]](#page-52-6) [\[PRS\\_E2E\\_01165\]](#page-52-7) [\[PRS\\_E2E\\_01166\]](#page-52-8) [\[PRS\\_E2E\\_01167\]](#page-52-10) [\[PRS\\_E2E\\_01169\]](#page-54-0) [\[PRS\\_E2E\\_01170\]](#page-55-0) [\[PRS\\_E2E\\_01171\]](#page-55-1) [\[PRS\\_E2E\\_01172\]](#page-56-0) [\[PRS\\_E2E\\_01173\]](#page-56-1) [\[PRS\\_E2E\\_01174\]](#page-56-2) [\[PRS\\_E2E\\_01175\]](#page-57-0) [\[PRS\\_E2E\\_01176\]](#page-57-1)

[constr\_6300] MaxDeltaCounter for Client-Server Communication

4

5

265 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_01181\]](#page-59-2) Draft [\[PRS\\_E2E\\_01182\]](#page-61-0) Draft [\[PRS\\_E2E\\_01183\]](#page-62-0) Draft [\[PRS\\_E2E\\_01184\]](#page-63-2) Draft

[\[PRS\\_E2E\\_01177\]](#page-57-2) [\[PRS\\_E2E\\_01178\]](#page-58-0) [\[PRS\\_E2E\\_01179\]](#page-58-1) [\[PRS\\_E2E\\_01180\]](#page-59-1)

[\[PRS\\_E2E\\_01185\]](#page-64-0) [\[PRS\\_E2E\\_01186\]](#page-65-0) [\[PRS\\_E2E\\_01187\]](#page-66-0) [\[PRS\\_E2E\\_01188\]](#page-66-1) [\[PRS\\_E2E\\_01189\]](#page-67-0) [\[PRS\\_E2E\\_01190\]](#page-67-1) [\[PRS\\_E2E\\_01191\]](#page-68-0) [\[PRS\\_E2E\\_01192\]](#page-68-1) [\[PRS\\_E2E\\_01193\]](#page-69-0) [\[PRS\\_E2E\\_01194\]](#page-70-0) [\[PRS\\_E2E\\_01195\]](#page-71-1) [\[PRS\\_E2E\\_01196\]](#page-73-0) [\[PRS\\_E2E\\_01197\]](#page-74-0) [\[PRS\\_E2E\\_01198\]](#page-75-0) [\[PRS\\_E2E\\_01199\]](#page-76-4) [\[PRS\\_E2E\\_01200\]](#page-76-5) [\[PRS\\_E2E\\_01201\]](#page-76-6) [\[PRS\\_E2E\\_01202\]](#page-206-1) [\[PRS\\_E2E\\_01203\]](#page-52-9) [PRS\_E2E\_02355] [PRS\_E2E\_02356] [PRS\_E2E\_02357] [PRS\_E2E\_02358] [PRS\_E2E\_02359] [PRS\_E2E\_02360] [PRS\_E2E\_02361] [PRS\_E2E\_02362] [PRS\_E2E\_02363] [PRS\_E2E\_02364] [PRS\_E2E\_02365] [PRS\_E2E\_02366]

4

Value range of windowSizeValid

minOkStateInvalid

WindowSizeInit

windowSizeValid

and WindowSizeInvalid

Dependency between maxErrorStateValid

MaxDeltaCounter for Client-Server Communication

**Table B.6: Added Traceables in R21-11**

5

266 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

Dependency between minOkStateValid, minOkStateInit and

Dependency between minOkStateInit, maxErrorStateInit and

Dependency between minOkStateValid, maxErrorStateValid and

Dependency between minOkStateInvalid, maxErrorStateInvalid

Dependency between windowSizeInvalid and windowSizeValid

Dependency between windowSizeInit and windowSizeValid

**Number Heading**

[PRS\_E2E\_02367] [PRS\_E2E\_02368] [PRS\_E2E\_02369] [PRS\_E2E\_02376] [PRS\_E2E\_02615] [PRS\_E2E\_02616] [PRS\_E2E\_02617] [PRS\_E2E\_02618]

[\[PRS\\_E2E\\_-](#page-227-2) [CONSTR\\_03176\]](#page-227-2)

[\[PRS\\_E2E\\_-](#page-227-3) [CONSTR\\_03177\]](#page-227-3)

[\[PRS\\_E2E\\_-](#page-228-0) [CONSTR\\_03178\]](#page-228-0)

[\[PRS\\_E2E\\_-](#page-228-1) [CONSTR\\_03179\]](#page-228-1)

[\[PRS\\_E2E\\_-](#page-228-2) [CONSTR\\_03180\]](#page-228-2)

[\[PRS\\_E2E\\_-](#page-228-3) [CONSTR\\_03181\]](#page-228-3)

[\[PRS\\_E2E\\_-](#page-230-3) [CONSTR\\_06300\]](#page-230-3)

[\[PRS\\_E2E\\_-](#page-227-4) [CONSTR\\_06301\]](#page-227-4)

[\[PRS\\_E2E\\_-](#page-227-5) [CONSTR\\_06302\]](#page-227-5)

[01158\]](#page-51-6)

[01168\]](#page-52-11)

[\[PRS\\_E2E\\_UC\\_-](#page-51-6)

[\[PRS\\_E2E\\_UC\\_-](#page-52-11)

[PRS\_E2E\_00329] [PRS\_E2E\_00355] [PRS\_E2E\_00356]

<span id="page-265-0"></span>**B.3.5 Changed Traceables in R21-11**

**Number Heading**

4

5

267 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00357] [PRS\_E2E\_00358] [PRS\_E2E\_00359] [PRS\_E2E\_00360] [PRS\_E2E\_00361] [PRS\_E2E\_00362] [PRS\_E2E\_00363] [PRS\_E2E\_00364] [PRS\_E2E\_00365] [PRS\_E2E\_00366] [PRS\_E2E\_00367] [PRS\_E2E\_00368] [PRS\_E2E\_00369] [\[PRS\\_E2E\\_00372\]](#page-121-2) [PRS\_E2E\_00376] [\[PRS\\_E2E\\_00394\]](#page-124-1) [\[PRS\\_E2E\\_00404\]](#page-127-1) [\[PRS\\_E2E\\_00405\]](#page-127-2) [\[PRS\\_E2E\\_00407\]](#page-128-2) [\[PRS\\_E2E\\_00409\]](#page-128-3) [\[PRS\\_E2E\\_00412\]](#page-131-4) [\[PRS\\_E2E\\_00413\]](#page-131-5) [\[PRS\\_E2E\\_00414\]](#page-131-6) [\[PRS\\_E2E\\_00416\]](#page-131-7) [\[PRS\\_E2E\\_00424\]](#page-138-1) [\[PRS\\_E2E\\_00425\]](#page-138-2) [\[PRS\\_E2E\\_00426\]](#page-138-3) [\[PRS\\_E2E\\_00428\]](#page-139-2) [\[PRS\\_E2E\\_00429\]](#page-139-3) [\[PRS\\_E2E\\_00431\]](#page-142-1) [\[PRS\\_E2E\\_00432\]](#page-142-2) [\[PRS\\_E2E\\_00433\]](#page-142-3) [\[PRS\\_E2E\\_00434\]](#page-142-4) [\[PRS\\_E2E\\_00436\]](#page-142-5) [\[PRS\\_E2E\\_00469\]](#page-127-3) [\[PRS\\_E2E\\_00470\]](#page-138-4) [\[PRS\\_E2E\\_00479\]](#page-134-1) [PRS\_E2E\_00486] [PRS\_E2E\_00487]

4

5

268 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00488] [PRS\_E2E\_00489] [PRS\_E2E\_00490] [PRS\_E2E\_00491] [PRS\_E2E\_00492] [PRS\_E2E\_00493] [PRS\_E2E\_00494] [PRS\_E2E\_00495] [PRS\_E2E\_00496] [PRS\_E2E\_00497] [PRS\_E2E\_00498] [PRS\_E2E\_00499] [PRS\_E2E\_00500] [PRS\_E2E\_00501] [\[PRS\\_E2E\\_00503\]](#page-152-1) [\[PRS\\_E2E\\_00522\]](#page-171-2) [PRS\_E2E\_00615] [PRS\_E2E\_00616] [PRS\_E2E\_00617] [PRS\_E2E\_00618] [\[PRS\\_E2E\\_00619\]](#page-129-0) [\[PRS\\_E2E\\_00620\]](#page-129-1) [\[PRS\\_E2E\\_00623\]](#page-140-0) [\[PRS\\_E2E\\_00624\]](#page-140-1) [PRS\_E2E\_00626] [PRS\_E2E\_00627] [PRS\_E2E\_00628] [PRS\_E2E\_00629] [\[PRS\\_E2E\\_00646\]](#page-98-1) [\[PRS\\_E2E\\_00648\]](#page-117-3) [\[PRS\\_E2E\\_00651\]](#page-122-1) [\[PRS\\_E2E\\_00654\]](#page-133-2) [\[PRS\\_E2E\\_00657\]](#page-144-1) [\[PRS\\_E2E\\_00660\]](#page-147-1) [\[PRS\\_E2E\\_00663\]](#page-169-1) [\[PRS\\_E2E\\_00666\]](#page-186-1) [PRS\_E2E\_00683] [PRS\_E2E\_00684] [PRS\_E2E\_00685]

4

5

269 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00686] [PRS\_E2E\_00687] [PRS\_E2E\_00688] [PRS\_E2E\_00689] [PRS\_E2E\_00690] [PRS\_E2E\_00691] [PRS\_E2E\_00692] [PRS\_E2E\_00693] [PRS\_E2E\_00694] [PRS\_E2E\_00695] [PRS\_E2E\_00696] [PRS\_E2E\_00697] [PRS\_E2E\_00698] [PRS\_E2E\_00699] [PRS\_E2E\_00700] [PRS\_E2E\_00701] [PRS\_E2E\_00702] [\[PRS\\_E2E\\_00706\]](#page-150-2) [PRS\_E2E\_00712] [PRS\_E2E\_00713] [PRS\_E2E\_00714] [PRS\_E2E\_00715] [PRS\_E2E\_00716] [PRS\_E2E\_00717] [PRS\_E2E\_00718] [PRS\_E2E\_00719] [PRS\_E2E\_00720] [PRS\_E2E\_00721] [PRS\_E2E\_00722] [PRS\_E2E\_00723] [PRS\_E2E\_00724] [PRS\_E2E\_00725] [PRS\_E2E\_00726] [PRS\_E2E\_00727] [PRS\_E2E\_00728] [PRS\_E2E\_00729] [PRS\_E2E\_00730] [PRS\_E2E\_00731] [\[PRS\\_E2E\\_00735\]](#page-190-2)

4

5

270 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00736\]](#page-149-1) [PRS\_E2E\_00824] [PRS\_E2E\_00831] [PRS\_E2E\_00836] [PRS\_E2E\_00840] [\[PRS\\_E2E\\_UC\\_-](#page-235-3)

[\[PRS\\_E2E\\_UC\\_-](#page-235-4)

[\[PRS\\_E2E\\_UC\\_-](#page-236-0)

[\[PRS\\_E2E\\_UC\\_-](#page-236-1)

[\[PRS\\_E2E\\_UC\\_-](#page-232-1)

[\[PRS\\_E2E\\_UC\\_-](#page-233-4)

[\[PRS\\_E2E\\_UC\\_-](#page-234-2)

[\[PRS\\_E2E\\_UC\\_-](#page-230-5)

[\[PRS\\_E2E\\_UC\\_-](#page-232-3)

[\[PRS\\_E2E\\_UC\\_-](#page-229-2)

[\[PRS\\_E2E\\_UC\\_-](#page-229-3)

[\[PRS\\_E2E\\_UC\\_-](#page-237-3)

[\[PRS\\_E2E\\_UC\\_-](#page-232-2)

[\[PRS\\_E2E\\_UC\\_-](#page-237-2)

[\[PRS\\_E2E\\_UC\\_-](#page-233-5)

[\[PRS\\_E2E\\_UC\\_-](#page-223-4)

[\[PRS\\_E2E\\_UC\\_-](#page-230-6)

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[00055\]](#page-235-3)

[00071\]](#page-235-4)

[00072\]](#page-236-0)

[00073\]](#page-236-1)

[00170\]](#page-232-1)

[00171\]](#page-233-4)

[00173\]](#page-234-2)

[00235\]](#page-230-5)

[00236\]](#page-232-3)

[00238\]](#page-229-2)

[00239\]](#page-229-3)

[00308\]](#page-237-3)

[00316\]](#page-232-2)

[00317\]](#page-237-2)

[00320\]](#page-233-5)

[00321\]](#page-223-4)

[00325\]](#page-230-6)

00327]

00328]

4

**Table B.7: Changed Traceables in R21-11**

**Table B.8: Deleted Traceables in R21-11**

271 of 271 Document ID 849: AUTOSAR\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_UC\\_-](#page-231-3)

[\[PRS\\_E2E\\_UC\\_-](#page-126-7)

[\[PRS\\_E2E\\_UC\\_-](#page-136-4)

[\[PRS\\_E2E\\_UC\\_-](#page-230-7)

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[\[PRS\\_E2E\\_USE\\_-](#page-229-4)

[PRS\_E2E\_0507]

<span id="page-270-0"></span>**B.3.6 Deleted Traceables in R21-11**

**Number Heading**

[00351\]](#page-231-3)

[00463\]](#page-126-7)

[00464\]](#page-136-4)

[00606\]](#page-230-7)

00743]

00754]

00786]

00797]

[00741\]](#page-229-4)