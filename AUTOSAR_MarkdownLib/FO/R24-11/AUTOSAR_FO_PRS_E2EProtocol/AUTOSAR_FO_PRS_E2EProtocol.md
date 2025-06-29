<span id="page-0-0"></span>**Document Title** E2E Protocol Specification

**Document Change History**

• E2EPW Support removed

• Description of E2E state machine

• New chapter 6.3 added with generalized flowcharts and SWS items for non

• Protocol specific flowcharts and SWS items for method (P04m and P07m) and

non method profiles replaced by generalized flowcharts and items

• Use consistent function names (e.g. E2EXf\_handling\_PXXm\_server, E2EXf\_handling\_PXXm\_client)

• Corrections of Min/MaxDataLength in

• Corrections of errors in state machine

• New protocol independent flowcharts

• Counter handling for client/server

P04m, P07m and P08m

communication updated

• New profiles 08m,44m

specification

• Profile 76 added

method profiles.

reworked

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Document Identification No** 849

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

4

• E2E for methods.

• New profiles 08,44,4m,7m

received E2E Errors.

published.

Specification

them

• Extension of E2E State Machine

• Added E2E\_PXXForward functionality to provide a mechanism for replicating

• Incorporated new configuration options for switching between valid and invalid

• Fixed interoperability issues between

• Changed Document Status from Final to

maximum data lengths for E2E profiles.

from Classic Platform's SWS E2ELibrary

specifications and added references to

• Added protocol examples for each profile

• Introduction of Constraints for Client-Server Communication.

state of E2E State Machine.

P01 and P11, P02 and P22.

• clarification on choosing suitable

into Foundation's E2E Protocol

• Moved all figures and tables out of

• Fixed duplicate/missing figures in profiles 2 (Calculate DeltaCounter), 5 (Read CRC), 6 (Read Counter) and 11

(Read DataIDNibble).

• No content changes

• No content changes

• Migrated all functional specifications

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

2 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

4

3 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

• Initial Release

AUTOSAR Release Management

2017-10-27 1.2.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-14-0) 15

[3 Related documentation](#page-15-0) 16

[4 Constraints and assumptions](#page-16-0) 17

[3.1 Input documents](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.2 Standards and Norms](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.1 Limitations in general](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.2 Limitations in signal based communication](#page-16-3) . . . . . . . . . . 17 [4.1.3 Limitations in service oriented communication with events](#page-17-0) . . 18

[4.1.4 Limitations in service oriented communication in Clien-](#page-17-1)

[5 Requirements Tracing](#page-19-0) 20

[6 Functional specification](#page-26-0) 27

[6.1 Overview of communication protection](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [6.2 Overview of E2E Profiles](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.2.1 Error detection](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.2.2 Common Types of E2E Profiles](#page-28-1) . . . . . . . . . . . . . . . . . 29 [6.2.2.1 Profile Xm Message Type Enumeration](#page-28-2) . . . . . . . . 29 [6.2.2.2 Profile Xm Message Result Enumeration](#page-29-0) . . . . . . . 30 [6.2.3 General Functionality of an E2E-Profile](#page-29-1) . . . . . . . . . . . . 30 [6.2.3.1 Functionality of the Counter](#page-30-0) . . . . . . . . . . . . . . 31 [6.2.3.2 Timeout detection](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [6.2.3.3 Cyclic Redundancy Check](#page-31-1) . . . . . . . . . . . . . . . 32

[6.3 Specification of E2E Profiles - Generalized Part](#page-31-2) . . . . . . . . . . . . . 32 [6.3.1 Counter](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.3.2 Data ID](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.3.3 Length](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [6.3.4 CRC](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [6.3.5 Timeout detection](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . 34 [6.3.6 Creation of E2E-Header](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [6.3.6.1 E2E\\_PXXProtect\(\)](#page-34-1) . . . . . . . . . . . . . . . . . . . 35 [6.3.6.2 E2E\\_PXXForward\(\)](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [6.3.7 Evaluation of the E2E-Header](#page-42-0) . . . . . . . . . . . . . . . . . 43 [6.3.7.1 E2E\\_PXXCheck\(\)](#page-42-1) . . . . . . . . . . . . . . . . . . . . 43 [6.3.8 Profile Data Types](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [6.3.8.1 Profile Protect State Type](#page-46-1) . . . . . . . . . . . . . . . 47

5 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[4.1.5 Signal to Service Translation](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [4.2 Applicability to car domains](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19

[t/Server architecture](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[6.3.8.2 Profile Check Status Type](#page-47-0) . . . . . . . . . . . . . . . 48 [6.3.8.3 Profile Check Status Enumeration](#page-47-1) . . . . . . . . . . 48

[6.4 Specification of E2E Profiles for Methods - Generalized Part](#page-48-0) . . . . . . 49 [6.4.1 Counter](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [6.4.2 Data ID](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.4.3 Length](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.4.4 CRC](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.4.5 Message Type](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.4.6 Message Result](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.4.7 Source ID](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.4.8 Timeout detection](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [6.4.9 Creation of the E2E header](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [6.4.9.1 E2E\\_PXXmProtect\(\)](#page-53-2) . . . . . . . . . . . . . . . . . . 54 [6.4.9.2 E2E\\_PXXmForward\(\)](#page-60-0) . . . . . . . . . . . . . . . . . 61 [6.4.10 Evaluation of the E2E Header](#page-64-0) . . . . . . . . . . . . . . . . . 65 [6.4.10.1 E2E\\_PXXmSourceCheck\(\)](#page-64-1) . . . . . . . . . . . . . . 65 [6.4.10.2 E2E\\_PXXmSinkCheck\(\)](#page-72-0) . . . . . . . . . . . . . . . . 73 [6.4.11 Profile Data Types](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [6.4.11.1 Profile XXm Protect State Type](#page-78-1) . . . . . . . . . . . . 79 [6.4.11.2 Profile XXm Check State Type](#page-78-2) . . . . . . . . . . . . . 79 [6.4.11.3 Profile XXm Check Status Enumeration](#page-79-0) . . . . . . . 80

[6.5 Specification of E2E Profile 1](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [6.5.1 Header Layout](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [6.5.1.1 Counter](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [6.5.1.2 Data ID](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [6.5.1.3 CRC calculation](#page-84-0) . . . . . . . . . . . . . . . . . . . . 85 [6.5.2 Creation of E2E-Header](#page-86-0) . . . . . . . . . . . . . . . . . . . . . 87 [6.5.2.1 E2E\\_P01Protect](#page-86-1) . . . . . . . . . . . . . . . . . . . . 87 [6.5.2.2 Calculate CRC](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88 [6.5.2.3 E2E\\_P01Forward](#page-90-0) . . . . . . . . . . . . . . . . . . . . 91 [6.5.3 Evaluation of E2E- Header](#page-93-0) . . . . . . . . . . . . . . . . . . . 94 [6.5.3.1 E2E\\_P01Check](#page-93-1) . . . . . . . . . . . . . . . . . . . . . 94 [6.5.4 Profile Data Types](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . 100 [6.5.4.1 Profile 1 Protect State Type](#page-99-1) . . . . . . . . . . . . . . 100 [6.5.4.2 Profile 1 Check Status Type](#page-99-2) . . . . . . . . . . . . . . 100 [6.5.4.3 Profile 1 Check Status Enumeration](#page-100-0) . . . . . . . . . 101 [6.5.4.4 Profile 1 Configuration Type](#page-102-0) . . . . . . . . . . . . . . 103 [6.5.5 E2E Profile 1 Protocol Examples](#page-103-0) . . . . . . . . . . . . . . . . 104 [6.5.5.1 DataIDMode set to E2E\\_P01\\_DATAID\\_ALT](#page-104-0) . . . . . 105 [6.5.5.2 DataIDMode set to E2E\\_P01\\_DATAID\\_LOW](#page-104-1) . . . . . 105 [6.5.5.3 DataIDMode set to E2E\\_P01\\_DATAID\\_NIBBLE](#page-105-0) . . . 106

[6.6 Specification of E2E Profile 2](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . 106 [6.6.1 Header Layout](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.6.1.1 Counter](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.6.1.2 DataID](#page-107-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.6.1.3 CRC](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 109

[6.6.2 Creation of E2E-Header](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110 [6.6.2.1 E2E\\_P02Protect](#page-109-1) . . . . . . . . . . . . . . . . . . . . 110 [6.6.2.2 E2E\\_P02Forward](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [6.6.3 Evaluation of the E2E-Check](#page-113-0) . . . . . . . . . . . . . . . . . . 114 [6.6.3.1 E2E\\_P02Check](#page-113-1) . . . . . . . . . . . . . . . . . . . . . 114 [6.6.4 Profile Data Types](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.6.4.1 Profile 2 Protect State Type](#page-124-1) . . . . . . . . . . . . . . 125 [6.6.4.2 Profile 2 Check Status Type](#page-124-2) . . . . . . . . . . . . . . 125 [6.6.4.3 Profile 2 Check Status Enumeration](#page-125-0) . . . . . . . . . 126 [6.6.4.4 Profile 2 Configuration Type](#page-127-0) . . . . . . . . . . . . . . 128 [6.6.5 E2E Profile 2 Protocol Examples](#page-127-1) . . . . . . . . . . . . . . . . 128 [6.7 Specification of E2E Profile 4](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . 130 [6.7.1 Header Layout](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [6.7.2 Profile 4 Configuration Type](#page-130-1) . . . . . . . . . . . . . . . . . . . 131 [6.7.3 E2E Profile 4 Protocol Examples](#page-131-0) . . . . . . . . . . . . . . . . 132 [6.8 Specification of E2E Profile 5](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . 133 [6.8.1 Header layout](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [6.8.1.1 Counter](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . 135 [6.8.1.2 Data ID](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . . . . 135 [6.8.1.3 Length](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [6.8.1.4 CRC](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [6.8.2 Creation of the E2E-Header](#page-135-2) . . . . . . . . . . . . . . . . . . 136 [6.8.2.1 E2E\\_P05Protect](#page-135-3) . . . . . . . . . . . . . . . . . . . . 136 [6.8.2.2 E2E\\_P05Forward](#page-138-0) . . . . . . . . . . . . . . . . . . . . 139 [6.8.3 Evaluation of the E2E-Header](#page-140-0) . . . . . . . . . . . . . . . . . 141 [6.8.3.1 E2E\\_P05Check](#page-140-1) . . . . . . . . . . . . . . . . . . . . . 141 [6.8.4 Profile Data Types](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . 142 [6.8.4.1 Profile 5 Protect State Type](#page-141-1) . . . . . . . . . . . . . . 142 [6.8.4.2 Profile 5 Check Status Type](#page-142-0) . . . . . . . . . . . . . . 143 [6.8.4.3 Profile 5 Check Status Enumeration](#page-142-1) . . . . . . . . . 143 [6.8.4.4 Profile 5 Configuration Type](#page-143-0) . . . . . . . . . . . . . . 144 [6.8.5 E2E Profile 5 Protocol Examples](#page-144-0) . . . . . . . . . . . . . . . . 145 [6.9 Specification of E2E Profile 6](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . 146 [6.9.1 Header layout](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [6.9.1.1 Counter](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . 147 [6.9.1.2 Data ID](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . 148 [6.9.1.3 Length](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [6.9.1.4 CRC](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [6.9.2 Creation of E2E-Header](#page-148-1) . . . . . . . . . . . . . . . . . . . . . 149 [6.9.2.1 E2E\\_P06Protect](#page-148-2) . . . . . . . . . . . . . . . . . . . . 149 [6.9.2.2 E2E\\_P06Forward](#page-151-0) . . . . . . . . . . . . . . . . . . . . 152 [6.9.3 Evaluation of E2E-Header](#page-153-0) . . . . . . . . . . . . . . . . . . . 154 [6.9.3.1 E2E\\_P06Check](#page-153-1) . . . . . . . . . . . . . . . . . . . . . 154 [6.9.4 Profile Data Types](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . 155 [6.9.4.1 Profile 6 Protect State Type](#page-154-1) . . . . . . . . . . . . . . 155 [6.9.4.2 Profile 6 Check Status Type](#page-155-0) . . . . . . . . . . . . . . 156

[6.9.4.3 Profile 6 Check Status Enumeration](#page-155-1) . . . . . . . . . 156 [6.9.4.4 Profile 6 Configuration Type](#page-156-0) . . . . . . . . . . . . . . 157 [6.9.5 E2E Profile 6 Protocol Examples](#page-157-0) . . . . . . . . . . . . . . . . 158 [6.10 Specification of E2E Profile 7](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . 159 [6.10.1 Header layout](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [6.10.2 Profile 7 Configuration Type](#page-159-1) . . . . . . . . . . . . . . . . . . . 160 [6.10.3 E2E Profile 7 Protocol Examples](#page-160-0) . . . . . . . . . . . . . . . . 161 [6.11 Specification of E2E Profile 8](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . 162 [6.11.1 Header layout](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [6.11.2 Profile 8 Configuration Type](#page-163-0) . . . . . . . . . . . . . . . . . . . 164 [6.11.3 E2E Profile 8 Protocol Examples](#page-163-1) . . . . . . . . . . . . . . . . 164 [6.12 Specification of E2E Profile 11](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . 166 [6.12.1 Header Layout](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [6.12.1.1 Counter](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . 168 [6.12.1.2 Data ID](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . 169 [6.12.1.3 Length](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [6.12.1.4 CRC](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [6.12.2 Creation of the E2E-Header](#page-169-2) . . . . . . . . . . . . . . . . . . 170 [6.12.2.1 E2E\\_P11Protect](#page-169-3) . . . . . . . . . . . . . . . . . . . . 170 [6.12.2.2 E2E\\_P11Forward](#page-173-0) . . . . . . . . . . . . . . . . . . . . 174 [6.12.3 E2E\\_P11Check](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . 178 [6.12.4 Profile 11 Data Types](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . 184 [6.12.4.1 Profile 11 Protect State Type](#page-183-1) . . . . . . . . . . . . . 184 [6.12.4.2 Profile 11 Check Status Type](#page-183-2) . . . . . . . . . . . . . 184 [6.12.4.3 Profile 11 Check Status Enumeration](#page-184-0) . . . . . . . . . 185 [6.12.4.4 Profile 11 Configuration Type](#page-185-0) . . . . . . . . . . . . . 186 [6.12.5 E2E Profile 11 Protocol Examples](#page-185-1) . . . . . . . . . . . . . . . 186 [6.12.5.1 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE](#page-186-0) . . . . 187

[6.12.5.2 DataIDMode set to E2E\\_P11DATAID\\_NIBBLE, Off-](#page-187-0)

[6.13 Specification of E2E Profile 22](#page-187-1) . . . . . . . . . . . . . . . . . . . . . . . 188 [6.13.1 Header layout](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [6.13.1.1 Counter](#page-189-1) . . . . . . . . . . . . . . . . . . . . . . . . . 190 [6.13.1.2 Data ID](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . . . . 191 [6.13.1.3 Length](#page-190-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 191 [6.13.1.4 CRC](#page-190-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 191 [6.13.2 Creation of E2E-Header](#page-191-0) . . . . . . . . . . . . . . . . . . . . . 192 [6.13.2.1 E2E\\_P22Protect](#page-191-1) . . . . . . . . . . . . . . . . . . . . 192 [6.13.2.2 E2E\\_P22Forward](#page-194-0) . . . . . . . . . . . . . . . . . . . . 195 [6.13.3 Evaluation of E2E-Header](#page-196-0) . . . . . . . . . . . . . . . . . . . 197 [6.13.3.1 E2E\\_P22Check](#page-196-1) . . . . . . . . . . . . . . . . . . . . . 197 [6.13.4 Profile 22 Data Types](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . 199 [6.13.4.1 Profile 22 Configuration Type](#page-198-1) . . . . . . . . . . . . . 199 [6.13.5 E2E Profile 22 Protocol Examples](#page-199-0) . . . . . . . . . . . . . . . 200 [6.13.5.1 Offset set to 64](#page-200-0) . . . . . . . . . . . . . . . . . . . . . 201

[6.14 Specification of E2E Profile 44](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . . 201

8 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[set set to 64](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . 188

[6.14.1 Header Layout](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [6.14.2 Profile 44 Configuration Type](#page-202-0) . . . . . . . . . . . . . . . . . . 203 [6.14.3 E2E Profile 44 Protocol Examples](#page-202-1) . . . . . . . . . . . . . . . 203 [6.15 Specification of E2E Profile 76](#page-204-0) . . . . . . . . . . . . . . . . . . . . . . . 205 [6.15.1 Header Layout](#page-204-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 205 [6.15.1.1 Counter](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . 206 [6.15.1.2 Length](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [6.15.1.3 CRC](#page-205-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [6.15.2 Creation of the E2E-Header](#page-206-0) . . . . . . . . . . . . . . . . . . 207 [6.15.2.1 E2E\\_P76Protect](#page-206-1) . . . . . . . . . . . . . . . . . . . . 207 [6.15.3 Evaluation of the E2E-Header](#page-209-0) . . . . . . . . . . . . . . . . . 210 [6.15.3.1 E2E\\_P76Check](#page-209-1) . . . . . . . . . . . . . . . . . . . . . 210 [6.15.4 Profile Data Types](#page-213-0) . . . . . . . . . . . . . . . . . . . . . . . . 214 [6.15.4.1 Profile 76 Protect State Type](#page-213-1) . . . . . . . . . . . . . 214 [6.15.4.2 Profile 76 Check State Type](#page-213-2) . . . . . . . . . . . . . . 214 [6.15.4.3 Profile 76 Check Status Enumeration](#page-214-0) . . . . . . . . . 215 [6.15.4.4 Profile 76 Configuration Type](#page-215-0) . . . . . . . . . . . . . 216 [6.15.5 E2E Profile 76 Protocol Examples](#page-215-1) . . . . . . . . . . . . . . . 216 [6.16 Specification of E2E Profile 4m](#page-216-0) . . . . . . . . . . . . . . . . . . . . . . 217 [6.16.1 Header Layout](#page-217-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 218 [6.16.2 Profile 4m Configuration Type](#page-218-0) . . . . . . . . . . . . . . . . . 219 [6.16.3 E2E Profile 4m Protocol Examples](#page-219-0) . . . . . . . . . . . . . . . 220 [6.16.4 Request Example](#page-219-1) . . . . . . . . . . . . . . . . . . . . . . . . 220 [6.16.5 Response Example](#page-219-2) . . . . . . . . . . . . . . . . . . . . . . . 220 [6.16.6 Error Response Example](#page-220-0) . . . . . . . . . . . . . . . . . . . . 221 [6.17 Specification of E2E Profile 7m](#page-220-1) . . . . . . . . . . . . . . . . . . . . . . 221 [6.17.1 Header Layout](#page-221-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [6.17.2 Profile 7m Configuration Type](#page-222-0) . . . . . . . . . . . . . . . . . 223 [6.17.3 E2E Profile 7m Protocol Examples](#page-223-0) . . . . . . . . . . . . . . . 224 [6.17.4 Request Example](#page-223-1) . . . . . . . . . . . . . . . . . . . . . . . . 224 [6.17.5 Response Example](#page-224-0) . . . . . . . . . . . . . . . . . . . . . . . 225 [6.17.6 Error Response Example](#page-224-1) . . . . . . . . . . . . . . . . . . . . 225 [6.18 Specification of E2E Profile 8m](#page-225-0) . . . . . . . . . . . . . . . . . . . . . . 226 [6.18.1 Header Layout](#page-226-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 227 [6.18.2 Profile 8m Configuration Type](#page-227-0) . . . . . . . . . . . . . . . . . 228 [6.18.3 E2E Profile 8m Protocol Examples](#page-228-0) . . . . . . . . . . . . . . . 229 [6.18.4 Request Example](#page-228-1) . . . . . . . . . . . . . . . . . . . . . . . . 229 [6.18.5 Response Example](#page-228-2) . . . . . . . . . . . . . . . . . . . . . . . 229 [6.18.6 Error Response Example](#page-229-0) . . . . . . . . . . . . . . . . . . . . 230 [6.19 Specification of E2E Profile 44m](#page-229-1) . . . . . . . . . . . . . . . . . . . . . 230 [6.19.1 Header Layout](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 231 [6.19.2 Profile 44m Configuration Type](#page-231-0) . . . . . . . . . . . . . . . . . 232 [6.19.3 E2E Profile 44m Protocol Examples](#page-232-0) . . . . . . . . . . . . . . 233 [6.19.4 Request Example](#page-232-1) . . . . . . . . . . . . . . . . . . . . . . . . 233 [6.19.5 Response Example](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . 234 [6.19.6 Error Response Example](#page-233-1) . . . . . . . . . . . . . . . . . . . . 234

[6.20 Specification of E2E state machine](#page-234-0) . . . . . . . . . . . . . . . . . . . . 235 [6.20.1 Overview of the state machine](#page-234-1) . . . . . . . . . . . . . . . . . 235 [6.20.2 State machine specification](#page-236-0) . . . . . . . . . . . . . . . . . . . 237 [6.20.2.1 Transition from E2E\\_SM\\_NODATA](#page-240-0) . . . . . . . . . . 241 [6.20.2.2 Transition from E2E\\_SM\\_INIT](#page-240-1) . . . . . . . . . . . . . 241 [6.20.2.3 Transition from E2E\\_SM\\_VALID](#page-241-0) . . . . . . . . . . . . 242 [6.20.2.4 Transition from E2E\\_SM\\_INVALID](#page-241-1) . . . . . . . . . . 242 [6.20.3 State Machine Types](#page-245-0) . . . . . . . . . . . . . . . . . . . . . . 246 [6.20.3.1 E2E State Machine Configuration Type](#page-245-1) . . . . . . . . 246 [6.20.3.2 E2E State Machine State Type](#page-246-0) . . . . . . . . . . . . 247 [6.20.3.3 E2E State Machine Status Enumeration](#page-247-0) . . . . . . . 248

[6.20.3.4 Profile specific Check Status to State Machine Check](#page-248-0)

[6.20.4 FTTI and E2E Parameters](#page-251-0) . . . . . . . . . . . . . . . . . . . 252

[7 E2E API specification](#page-252-0) 253

[8 Configuration Parameters](#page-256-0) 257

[9 Protocol usage and guidelines](#page-261-0) 262

[A Usage and generation of DataID Lists for E2E profile 2 and 22](#page-273-0) 274

10 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[A.1 Example A \(persistent routing error\)](#page-273-1) . . . . . . . . . . . . . . . . . . . 274 [A.1.1 Assumptions](#page-273-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 274 [A.1.2 Solution](#page-274-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 275 [A.1.3 Example B \(forbidden configuration\)](#page-275-0) . . . . . . . . . . . . . . 276 [A.2 Conclusion](#page-276-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 277 [A.3 DataID List example](#page-276-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 277

[7.1 API of middleware to applications](#page-252-1) . . . . . . . . . . . . . . . . . . . . . 253 [7.2 API of E2E](#page-254-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 255

[8.1 General Constraints](#page-258-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 259 [8.1.1 E2E State Machine Settings](#page-259-0) . . . . . . . . . . . . . . . . . . 260

[9.1 E2E and SOME/IP](#page-261-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 262 [9.2 Client-Server Communication](#page-262-0) . . . . . . . . . . . . . . . . . . . . . . . 263 [9.3 Periodic use of E2E check](#page-263-0) . . . . . . . . . . . . . . . . . . . . . . . . . 264 [9.4 Error handling](#page-263-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 264 [9.5 Maximal lengths of Data, communication buses](#page-263-2) . . . . . . . . . . . . . 264 [9.6 Functional Safety Requirements](#page-265-0) . . . . . . . . . . . . . . . . . . . . . . 266 [9.7 Message Layout](#page-266-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 267 [9.7.1 Alignment of signals to byte limits](#page-266-1) . . . . . . . . . . . . . . . 267 [9.7.2 Unused bits](#page-267-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 268 [9.7.3 Byte order \(Endianness\)](#page-267-1) . . . . . . . . . . . . . . . . . . . . 268 [9.8 Configuration constraints on Data IDs](#page-269-0) . . . . . . . . . . . . . . . . . . . 270 [9.8.1 Data IDs](#page-269-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 270 [9.8.2 Double Data ID configuration of E2E Profile 1 and 11](#page-269-2) . . . . 270 [9.8.3 Alternating Data ID configuration of E2E Profile 1 and 11](#page-271-0) . . 272 [9.8.4 Nibble configuration of E2E Profile 1 and 11](#page-271-1) . . . . . . . . . 272

[Status Mappings](#page-248-0) . . . . . . . . . . . . . . . . . . . . 249

[B Change History](#page-285-0) 286

11 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[B.1 Constraint History R19-11](#page-285-1) . . . . . . . . . . . . . . . . . . . . . . . . . 286 [B.1.1 Added Constraints](#page-285-2) . . . . . . . . . . . . . . . . . . . . . . . . 286 [B.1.2 Changed Constraints](#page-285-3) . . . . . . . . . . . . . . . . . . . . . . 286 [B.1.3 Deleted Constraints](#page-285-4) . . . . . . . . . . . . . . . . . . . . . . . 286 [B.1.4 Added Specification Items](#page-286-0) . . . . . . . . . . . . . . . . . . . 287 [B.1.5 Changed Specification Items](#page-286-1) . . . . . . . . . . . . . . . . . . 287 [B.1.6 Deleted Specification Items](#page-286-2) . . . . . . . . . . . . . . . . . . . 287 [B.2 Change History R20-11](#page-286-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 287 [B.2.1 Added Constraints in R20-11](#page-286-4) . . . . . . . . . . . . . . . . . . 287 [B.2.2 Changed Constraints in R20-11](#page-286-5) . . . . . . . . . . . . . . . . 287 [B.2.3 Deleted Constraints in R20-11](#page-286-6) . . . . . . . . . . . . . . . . . 287 [B.2.4 Added Specification Items in R20-11](#page-286-7) . . . . . . . . . . . . . . 287 [B.2.5 Changed Specification Items in R20-11](#page-293-0) . . . . . . . . . . . . 294 [B.2.6 Deleted Specification Items in R20-11](#page-295-0) . . . . . . . . . . . . . 296 [B.3 Change History R21-11](#page-296-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 297 [B.3.1 Added Constraints in R21-11](#page-296-1) . . . . . . . . . . . . . . . . . . 297 [B.3.2 Changed Constraints in R21-11](#page-296-2) . . . . . . . . . . . . . . . . 297 [B.3.3 Deleted Constraints in R21-11](#page-296-3) . . . . . . . . . . . . . . . . . 297 [B.3.4 Added Specification Items in R21-11](#page-297-0) . . . . . . . . . . . . . . 298 [B.3.5 Changed Specification Items in R21-11](#page-299-0) . . . . . . . . . . . . 300 [B.3.6 Deleted Specification Items in R21-11](#page-304-0) . . . . . . . . . . . . . 305 [B.4 Change History R22-11](#page-304-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 305 [B.4.1 Added Constraints in R22-11](#page-304-2) . . . . . . . . . . . . . . . . . . 305 [B.4.2 Changed Constraints in R22-11](#page-304-3) . . . . . . . . . . . . . . . . 305 [B.4.3 Deleted Constraints in R22-11](#page-304-4) . . . . . . . . . . . . . . . . . 305 [B.4.4 Added Specification Items in R22-11](#page-304-5) . . . . . . . . . . . . . . 305 [B.4.5 Changed Specification Items in R22-11](#page-305-0) . . . . . . . . . . . . 306 [B.4.6 Deleted Specification Items in R22-11](#page-307-0) . . . . . . . . . . . . . 308 [B.5 Change History R23-11](#page-313-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 314 [B.5.1 Added Constraints in R23-11](#page-313-1) . . . . . . . . . . . . . . . . . . 314 [B.5.2 Changed Constraints in R23-11](#page-313-2) . . . . . . . . . . . . . . . . 314 [B.5.3 Deleted Constraints in R23-11](#page-313-3) . . . . . . . . . . . . . . . . . 314 [B.5.4 Added Specification Items in R23-11](#page-313-4) . . . . . . . . . . . . . . 314 [B.5.5 Changed Specification Items in R23-11](#page-314-0) . . . . . . . . . . . . 315 [B.5.6 Deleted Specification Items in R23-11](#page-314-1) . . . . . . . . . . . . . 315 [B.6 Change History R24-11](#page-314-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 315 [B.6.1 Added Constraints in R24-11](#page-314-3) . . . . . . . . . . . . . . . . . . 315 [B.6.2 Changed Constraints in R24-11](#page-315-0) . . . . . . . . . . . . . . . . 316 [B.6.3 Deleted Constraints in R24-11](#page-315-1) . . . . . . . . . . . . . . . . . 316 [B.6.4 Added Specification Items in R24-11](#page-315-2) . . . . . . . . . . . . . . 316 [B.6.5 Changed Specification Items in R24-11](#page-318-0) . . . . . . . . . . . . 319 [B.6.6 Deleted Specification Items in R24-11](#page-320-0) . . . . . . . . . . . . . 321

Receiver

upper Communication Layers

E2E Communication Protection

**Lower Communication Layers**

**MCU Hardware**

<span id="page-11-0"></span>**1 Introduction and functional overview**

communication lines or other communication infrastructure.

munication layers (e.g. RTE, IOC, COM and network stacks).

ECU 1 ECU 2 Sender

> E2E Communication Protection

upper Communication Layers

**Lower Communication Layers**

**MCU Hardware**

munication having requirements up to ASIL D.

tines.

The concept of E2E communication protection assumes that safety-related [\[1\]](#page-15-3) data exchange shall be protected at runtime against the effects of faults on the communication link (see [Figure](#page-11-1) [1.1\)](#page-11-1). Faults detected between a sender and a receiver using E2E communication protection include systematic software faults, such as faults that are introduced on the lower communication layers of sender or receiver, and random hardware faults introduced by the MCU hardware, communication peripherals, transceivers,

Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), and systematic faults of the lower com-

> **Communication Infrastructure**

<span id="page-11-1"></span>**Figure 1.1: Overview of E2E communication protection between a sender and a receiver**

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

14 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

time

<span id="page-14-0"></span>**2 Acronyms and Abbreviations**

, **Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Communica-

Data ID An identifier that uniquely identifies the message / data element /

Source ID An identifier that uniquely identifies the source of the message /

ing the same method at a server).

data element / data (i.e., in case different sources produce the same message / data element / data – like different clients invok-

tion Management that are not included in the [\[2,](#page-15-4) AUTOSAR glossary].

data.

Loss A message was not received.

Repetition The same message was received more than once.

Insertion Unexpected information or an extra message was inserted.

Masquerade non-authentic information is accepted as authentic information

Incorrect addressing information is accepted from an incorrect sender or by an incor-

Asymmetric information Receivers do receive different information from the same sender.

Subset Information from a sender received by only a subset of the re-

FTTI Fault tolerant time interval, maximum time a fault can be active before a hazard occurs.

tFD Fault detection time interval. Time between occurence of a fault

tFR Fault reaction time interval. Time between fault detection and

**Table 2.1: Acronyms and Abbreviations**

15 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

emergency operation).

the reaction to the fault (switching to safe state or starting an

Delay A message was received later than expected.

by a receiver.

rect receiver.

ceivers.

Blocking Blocking access to a communication channel.

and its detection.

Corruption A communication fault, which changes information.

<span id="page-15-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_CRCLibrary

AUTOSAR\_CP\_SWS\_E2ELibrary

2. CCITT-FALSE 16-bit CRC. Refer to:

Public data networks - Interfaces

public data networks by dedicated circuit

[25-199610-I!!PDF-E&type=items](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

3. IEEE 802.3 Ethernet 32-bit CRC

<span id="page-15-5"></span>[3] Specification of CRC Routines

<span id="page-15-2"></span>**3.2 Standards and Norms**

1. SAE-J1850 8-bit CRC

<span id="page-15-3"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-15-6"></span>[4] Specification of SW-C End-to-End Communication Protection Library

ITU-T Recommendation X.25 (10/96) (Previously "CCITT Recommendation") SERIES X: DATA NETWORKS AND OPEN SYSTEM COMMUNICATION

Interface between Data Terminal Equipment (DTE) and Data Circuit-terminating Equipment (DCE) for terminals operating in the packet mode and connected to

Section 2.2.7.4 "Frame Check Sequence (FCS) field" and Appendix I "Examples

[http://www.itu.int/rec/dologin\\_pub.asp?lang=e&id=T-REC-X.](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

4. "32-Bit Cyclic Redundancy Codes for Internet Applications" [Koopman 2002]

lon University <https://users.ece.cmu.edu/~koopman/crc/>

5. Collection and evaluation of CRC polynomials by Philip Koopman, Carnegie Mel-

16 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

of data link layer transmitted bit patterns by the DCE and the DTE"

<span id="page-15-1"></span>**3.1 Input documents**

<https://www.iso.org>

<span id="page-15-4"></span>[2] Glossary

<span id="page-16-0"></span>**4 Constraints and assumptions**

• Service oriented communication with events

<span id="page-16-3"></span>**4.1.2 Limitations in signal based communication**

It is also called sender/receiver communication.

• Signal based communication

• Signal to Service Translation

<span id="page-16-2"></span>**4.1.1 Limitations in general**

application at all.

error handling.

detected.

tion. From E2E perspective the following types are distinguished:

• Service oriented communication in Client/Server architecture

ever, some limitations exist depending on the communication type.

E2E communication protection is limited depending on the used type of communica-

In general, the behavior of the E2E protection mechanisms should be the same. How-

• Communication errors which are detected at **lower layer** (e.g. by Ethernet FCS, IP header checksum, UDP checksum, SOME/IP header irregularities) will lead to **discarding the related message**. Thus, these messages might not reach the

• E2E communication protection is limited to periodic or semi-periodic data communication paradigm, where the receiver has any expectancy on the regular reception of data and in case of communication loss/timeout or error, it performs an

• If one of E2E functions to protect (sender) or to check (receiver) is not called periodically, then some communication failure modes (loss, delay) may not be

• If E2E protection is invoked at the level of data elements (e.g. from SW-Cs) and 1:N communication model is used and the data elements are sent using more

• Currently AUTOSAR does not provide the functionality to describe and handle more than one layout for the same data element (e.g. within the RTE) by using different protection mechanisms depending on Intra-ECU and Inter-ECU communication. Thus, for a 1:N sender-receiver relationship the user of E2E-protection is responsible to select one appropriate layout for the to be protected data ele-

17 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

than one IPDU, then all these I-PDUs shall have the same layout.

<span id="page-16-1"></span>**4.1 Limitations**

ments. E.g. for a 1:N sender-receiver relationship the message layout can be used for the transmission of data elements protected by protection to receivers

• If a given sender-receiver communication is only intra-ECU (within microcontroller), then it is not defined within the configuration what the layout of the serialized Data shall be. On the other side, as the communication is intra-ECU, on both sides the software is probably generated by the same RTE generator, so the decision on the layout can be specific to the generator. It is recommended to serialize the data to have the CRC at the profile-specific position of the CRC and the Counter at the profile-specific position of the Counter (like for inter-ECU

• Non-blocking characteristics of queued sender-receiver communication only is considered (blocking characteristic for queued communication is not supported).

It is also called event communication. (Note that here the name event is a bit confusing

• E2E communication protection is limited to periodic or semi-periodic data communication paradigm, where the receiver has any expectancy on the regular reception of data and in case of communication loss/timeout or error, it performs an

• If one of the E2E functions to protect (sender) or to check (receiver) data is not called periodically, then some communication failure modes (loss, delay) may not

<span id="page-17-1"></span>**4.1.4 Limitations in service oriented communication in Client/Server architec-**

• Communication between N clients and one dedicated server (N:1); this means, an E2E protected service is provided by exactly one server per system. In other words, if E2E protection is invoked at the level of data elements, then N:1 multiplicity, implicit communication, and remaining communication models (in particu-

The specified E2E communication protection for methods may not detect all communi-

18 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

• If method requests are not invoked periodically, then some communication failure modes (loss, delay) may not be detected for received requests at the server.

The specified E2E communication protection for methods is limited to

lar client-server model) are not supported.

as a periodic communication is required. This is taken from the SOME/IP event.)

<span id="page-17-0"></span>**4.1.3 Limitations in service oriented communication with events**

located within and without the ECU.

communication).

error handling.

be detected.

**ture**

cation failure modes:

• For C/S communication the following use cases need to be considered:

project.

be changed.

• dataIdMode

• counterOffset

• dataIdNibbleOffset

<span id="page-18-0"></span>**4.1.5 Signal to Service Translation**

vice oriented communication with events.

<span id="page-18-1"></span>**4.2 Applicability to car domains**

microcontroller, between CPU cores or microcontrollers).

• crcOffset

• offset

cation.

the possibility to distinguish them.

In case of using any PXX profile the defined E2E protection mechanisms assume no a priori knowledge at the server about the client that is requesting data (N:1 communication), communication failure modes (repetition, insertion) which are client specific may not be detected for received requests at the server. In this case, additional measures need to be implemented at application level to address those non-detected failure modes and complete E2E protection or arguments are to be provided showing that these failure modes are not relevant for a particular

In case of using E2E PXXm profiles, those failure modes could be covered. These profiles include the sourceID of the calling client which give the servers

The values of the following E2E parameters are defined by the standard and shall not

E2E Profiles 1, 2, 11 and 22 are not suggested to be used in Client-Server Communi-

Signal to service translation is limited to translation between sender/receiver and ser-

The E2E supervision is applicable for the realization of safety-related automotive systems implemented by various SW-Cs distributed across different ECUs in a vehicle, interacting via communication links. The Supervision may also be used for intra-ECU communication (e.g. between memory partitions, processes, OSes/VMs in the same

[\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00904\]](#page-158-2) [\[PRS\\_E2E\\_01318\]](#page-204-2) [\[PRS\\_E2E\\_UC\\_00317\]](#page-271-2)

[\[PRS\\_E2E\\_00012\]](#page-28-3) [\[PRS\\_E2E\\_00075\]](#page-82-2) [\[PRS\\_E2E\\_00076\]](#page-82-3) [\[PRS\\_E2E\\_00085\]](#page-83-0) [\[PRS\\_E2E\\_00117\]](#page-108-1) [\[PRS\\_E2E\\_00118\]](#page-108-2) [\[PRS\\_E2E\\_00119\]](#page-107-3) [\[PRS\\_E2E\\_00120\]](#page-108-3) [\[PRS\\_E2E\\_00121\]](#page-107-4) [\[PRS\\_E2E\\_00122\]](#page-109-2) [\[PRS\\_E2E\\_00123\]](#page-107-5) [\[PRS\\_E2E\\_00124\]](#page-109-3) [\[PRS\\_E2E\\_00125\]](#page-113-2) [\[PRS\\_E2E\\_00126\]](#page-109-4) [\[PRS\\_E2E\\_00127\]](#page-110-0) [\[PRS\\_E2E\\_00128\]](#page-107-6) [\[PRS\\_E2E\\_00129\]](#page-107-7) [\[PRS\\_E2E\\_00130\]](#page-110-1) [\[PRS\\_E2E\\_00132\]](#page-111-1) [\[PRS\\_E2E\\_00133\]](#page-111-2) [\[PRS\\_E2E\\_00134\]](#page-113-3) [\[PRS\\_E2E\\_00135\]](#page-119-0) [\[PRS\\_E2E\\_00136\]](#page-119-1) [\[PRS\\_E2E\\_00137\]](#page-120-0) [\[PRS\\_E2E\\_00138\]](#page-120-1) [\[PRS\\_E2E\\_00139\]](#page-120-2) [\[PRS\\_E2E\\_00140\]](#page-120-3) [\[PRS\\_E2E\\_00141\]](#page-120-4) [\[PRS\\_E2E\\_00142\]](#page-120-5) [\[PRS\\_E2E\\_00143\]](#page-120-6) [\[PRS\\_E2E\\_00145\]](#page-121-0) [\[PRS\\_E2E\\_00146\]](#page-121-1) [\[PRS\\_E2E\\_00147\]](#page-121-2) [\[PRS\\_E2E\\_00148\]](#page-122-0) [\[PRS\\_E2E\\_00149\]](#page-122-1) [\[PRS\\_E2E\\_00150\]](#page-123-0) [\[PRS\\_E2E\\_00151\]](#page-123-1) [\[PRS\\_E2E\\_00163\]](#page-82-4) [\[PRS\\_E2E\\_00169\]](#page-83-1) [\[PRS\\_E2E\\_00190\]](#page-84-1) [\[PRS\\_E2E\\_00195\]](#page-86-2) [\[PRS\\_E2E\\_00196\]](#page-93-2) [\[PRS\\_E2E\\_00298\]](#page-121-3) [\[PRS\\_E2E\\_00299\]](#page-122-2) [\[PRS\\_E2E\\_00300\]](#page-123-2) [\[PRS\\_E2E\\_00301\]](#page-124-3) [\[PRS\\_E2E\\_00306\]](#page-83-2) [\[PRS\\_E2E\\_00400\]](#page-135-4) [\[PRS\\_E2E\\_00420\]](#page-148-3) [\[PRS\\_E2E\\_00508\]](#page-169-4) [\[PRS\\_E2E\\_00526\]](#page-191-2) [\[PRS\\_E2E\\_00540\]](#page-166-1) [\[PRS\\_E2E\\_00541\]](#page-167-1) [\[PRS\\_E2E\\_00588\]](#page-100-1) [\[PRS\\_E2E\\_00589\]](#page-125-1) [\[PRS\\_E2E\\_00591\]](#page-142-2) [\[PRS\\_E2E\\_00592\]](#page-155-2) [\[PRS\\_E2E\\_00594\]](#page-184-1) [\[PRS\\_E2E\\_00596\]](#page-247-1) [\[PRS\\_E2E\\_00597\]](#page-248-1) [\[PRS\\_E2E\\_00598\]](#page-249-0) [\[PRS\\_E2E\\_00599\]](#page-250-0) [\[PRS\\_E2E\\_00600\]](#page-251-1) [\[PRS\\_E2E\\_00608\]](#page-90-1) [\[PRS\\_E2E\\_00609\]](#page-90-2) [\[PRS\\_E2E\\_00610\]](#page-90-3) [\[PRS\\_E2E\\_00611\]](#page-91-0) [\[PRS\\_E2E\\_00612\]](#page-91-1) [\[PRS\\_E2E\\_00613\]](#page-111-3) [\[PRS\\_E2E\\_00614\]](#page-112-0) [\[PRS\\_E2E\\_00641\]](#page-249-1) [\[PRS\\_E2E\\_00644\]](#page-99-3) [\[PRS\\_E2E\\_00645\]](#page-99-4) [\[PRS\\_E2E\\_00646\]](#page-102-1) [\[PRS\\_E2E\\_00647\]](#page-124-4) [\[PRS\\_E2E\\_00648\]](#page-124-5) [\[PRS\\_E2E\\_00651\]](#page-130-2) [\[PRS\\_E2E\\_00652\]](#page-141-2) [\[PRS\\_E2E\\_00653\]](#page-142-3) [\[PRS\\_E2E\\_00654\]](#page-143-1) [\[PRS\\_E2E\\_00655\]](#page-154-2) [\[PRS\\_E2E\\_00656\]](#page-155-3) [\[PRS\\_E2E\\_00657\]](#page-156-1) [\[PRS\\_E2E\\_00660\]](#page-159-2) [\[PRS\\_E2E\\_00661\]](#page-183-3) [\[PRS\\_E2E\\_00662\]](#page-183-4) [\[PRS\\_E2E\\_00663\]](#page-185-2) [\[PRS\\_E2E\\_00666\]](#page-198-2) [\[PRS\\_E2E\\_00667\]](#page-127-2) [\[PRS\\_E2E\\_00668\]](#page-245-2) [\[PRS\\_E2E\\_00669\]](#page-246-1) [\[PRS\\_E2E\\_00670\]](#page-250-1) [\[PRS\\_E2E\\_00673\]](#page-28-4) [\[PRS\\_E2E\\_00677\]](#page-253-0) [\[PRS\\_E2E\\_00706\]](#page-163-2) [\[PRS\\_E2E\\_00735\]](#page-202-2) [\[PRS\\_E2E\\_00739\]](#page-28-5) [\[PRS\\_E2E\\_00743\]](#page-29-2) [\[PRS\\_E2E\\_00851\]](#page-222-1) [\[PRS\\_E2E\\_00852\]](#page-218-1) [\[PRS\\_E2E\\_00855\]](#page-28-6) [\[PRS\\_E2E\\_00856\]](#page-29-3) [\[PRS\\_E2E\\_00857\]](#page-29-4) [\[PRS\\_E2E\\_00858\]](#page-46-2)

5

5

20 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-19-0"></span>**5 Requirements Tracing**

<span id="page-19-2"></span>**[RS\_E2E\_08527]** Implementation of E2E protocol shall fulfill ISO 26262

<span id="page-19-1"></span>**[RS\_E2E\_08528]** E2E protocol shall provide different E2E profiles

**Requirement Description Satisfied by**

4

[\[PRS\\_E2E\\_01416\]](#page-215-3) [\[PRS\\_E2E\\_CONSTR\\_03176\]](#page-259-1)

[\[PRS\\_E2E\\_UC\\_00051\]](#page-264-0) [\[PRS\\_E2E\\_UC\\_00055\]](#page-268-0) [\[PRS\\_E2E\\_UC\\_00061\]](#page-264-1) [\[PRS\\_E2E\\_UC\\_00062\]](#page-266-2) [\[PRS\\_E2E\\_UC\\_00063\]](#page-266-3) [\[PRS\\_E2E\\_UC\\_00071\]](#page-269-3) [\[PRS\\_E2E\\_UC\\_00072\]](#page-270-0) [\[PRS\\_E2E\\_UC\\_00073\]](#page-270-1) [\[PRS\\_E2E\\_UC\\_00170\]](#page-265-1) [\[PRS\\_E2E\\_UC\\_00171\]](#page-266-4) [\[PRS\\_E2E\\_UC\\_00173\]](#page-267-2) [\[PRS\\_E2E\\_UC\\_00235\]](#page-263-3) [\[PRS\\_E2E\\_UC\\_00308\]](#page-271-3) [\[PRS\\_E2E\\_UC\\_00316\]](#page-265-2) [\[PRS\\_E2E\\_UC\\_00320\]](#page-267-3) [\[PRS\\_E2E\\_UC\\_00325\]](#page-263-4) [\[PRS\\_E2E\\_UC\\_00351\]](#page-264-2) [\[PRS\\_E2E\\_UC\\_00466\]](#page-264-3)

[\[PRS\\_E2E\\_CONSTR\\_03177\]](#page-259-2) [\[PRS\\_E2E\\_CONSTR\\_03178\]](#page-259-3) [\[PRS\\_E2E\\_CONSTR\\_03179\]](#page-259-4) [\[PRS\\_E2E\\_CONSTR\\_03180\]](#page-260-0) [\[PRS\\_E2E\\_CONSTR\\_03181\]](#page-260-1) [\[PRS\\_E2E\\_CONSTR\\_06300\]](#page-262-1) [\[PRS\\_E2E\\_CONSTR\\_06301\]](#page-259-5) [\[PRS\\_E2E\\_CONSTR\\_06302\]](#page-259-6) [\[PRS\\_E2E\\_CONSTR\\_06303\]](#page-262-2)

[\[PRS\\_E2E\\_00859\]](#page-47-2) [\[PRS\\_E2E\\_00860\]](#page-48-1) [\[PRS\\_E2E\\_00862\]](#page-78-3) [\[PRS\\_E2E\\_00863\]](#page-78-4) [\[PRS\\_E2E\\_00864\]](#page-79-1) [\[PRS\\_E2E\\_00866\]](#page-99-5) [\[PRS\\_E2E\\_00867\]](#page-99-6) [\[PRS\\_E2E\\_00868\]](#page-100-2) [\[PRS\\_E2E\\_00869\]](#page-102-2) [\[PRS\\_E2E\\_00871\]](#page-124-6) [\[PRS\\_E2E\\_00872\]](#page-124-7) [\[PRS\\_E2E\\_00873\]](#page-125-2) [\[PRS\\_E2E\\_00874\]](#page-127-3) [\[PRS\\_E2E\\_00876\]](#page-130-3) [\[PRS\\_E2E\\_00878\]](#page-141-3) [\[PRS\\_E2E\\_00879\]](#page-142-4) [\[PRS\\_E2E\\_00880\]](#page-142-5) [\[PRS\\_E2E\\_00881\]](#page-143-2) [\[PRS\\_E2E\\_00883\]](#page-154-3) [\[PRS\\_E2E\\_00884\]](#page-155-4) [\[PRS\\_E2E\\_00885\]](#page-155-5) [\[PRS\\_E2E\\_00886\]](#page-156-2) [\[PRS\\_E2E\\_00887\]](#page-159-3) [\[PRS\\_E2E\\_00889\]](#page-183-5) [\[PRS\\_E2E\\_00891\]](#page-183-6) [\[PRS\\_E2E\\_00892\]](#page-184-2) [\[PRS\\_E2E\\_00893\]](#page-185-3) [\[PRS\\_E2E\\_00898\]](#page-198-3) [\[PRS\\_E2E\\_00900\]](#page-218-2) [\[PRS\\_E2E\\_00902\]](#page-163-3) [\[PRS\\_E2E\\_00905\]](#page-222-2) [\[PRS\\_E2E\\_00907\]](#page-202-3) [\[PRS\\_E2E\\_00909\]](#page-227-1) [\[PRS\\_E2E\\_00911\]](#page-231-1) [\[PRS\\_E2E\\_00912\]](#page-245-3) [\[PRS\\_E2E\\_00913\]](#page-247-2) [\[PRS\\_E2E\\_00914\]](#page-248-2) [\[PRS\\_E2E\\_00915\]](#page-248-3) [\[PRS\\_E2E\\_00916\]](#page-249-2) [\[PRS\\_E2E\\_00917\]](#page-249-3) [\[PRS\\_E2E\\_00918\]](#page-250-2) [\[PRS\\_E2E\\_00919\]](#page-250-3) [\[PRS\\_E2E\\_00920\]](#page-251-2) [\[PRS\\_E2E\\_00921\]](#page-253-1) [\[PRS\\_E2E\\_01154\]](#page-227-2) [\[PRS\\_E2E\\_01159\]](#page-51-2) [\[PRS\\_E2E\\_01160\]](#page-51-3) [\[PRS\\_E2E\\_01161\]](#page-51-4) [\[PRS\\_E2E\\_01162\]](#page-51-5) [\[PRS\\_E2E\\_01163\]](#page-51-6) [\[PRS\\_E2E\\_01164\]](#page-52-2) [\[PRS\\_E2E\\_01165\]](#page-52-3) [\[PRS\\_E2E\\_01166\]](#page-52-4) [\[PRS\\_E2E\\_01199\]](#page-78-5) [\[PRS\\_E2E\\_01200\]](#page-78-6) [\[PRS\\_E2E\\_01201\]](#page-79-2) [\[PRS\\_E2E\\_01202\]](#page-231-2) [\[PRS\\_E2E\\_01203\]](#page-52-5) [\[PRS\\_E2E\\_01206\]](#page-33-3) [\[PRS\\_E2E\\_01250\]](#page-46-3) [\[PRS\\_E2E\\_01251\]](#page-47-3) [\[PRS\\_E2E\\_01252\]](#page-47-4) [\[PRS\\_E2E\\_01401\]](#page-205-3) [\[PRS\\_E2E\\_01409\]](#page-213-3) [\[PRS\\_E2E\\_01410\]](#page-213-4) [\[PRS\\_E2E\\_01411\]](#page-213-5) [\[PRS\\_E2E\\_01412\]](#page-213-6) [\[PRS\\_E2E\\_01413\]](#page-214-1) [\[PRS\\_E2E\\_01414\]](#page-214-2) [\[PRS\\_E2E\\_01415\]](#page-215-2)

4

5

21 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Requirement Description Satisfied by**

[\[PRS\\_E2E\\_00070\]](#page-84-2) [\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00707\]](#page-200-2) [\[PRS\\_E2E\\_00736\]](#page-161-1) [\[PRS\\_E2E\\_00740\]](#page-216-1) [\[PRS\\_E2E\\_00783\]](#page-220-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00899\]](#page-216-2) [\[PRS\\_E2E\\_00901\]](#page-161-2) [\[PRS\\_E2E\\_00903\]](#page-221-1) [\[PRS\\_E2E\\_00904\]](#page-158-2) [\[PRS\\_E2E\\_00906\]](#page-200-3) [\[PRS\\_E2E\\_00908\]](#page-225-1) [\[PRS\\_E2E\\_00910\]](#page-230-1) [\[PRS\\_E2E\\_01107\]](#page-225-2) [\[PRS\\_E2E\\_01155\]](#page-229-2) [\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_00196\]](#page-93-2) [\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00707\]](#page-200-2) [\[PRS\\_E2E\\_00736\]](#page-161-1) [\[PRS\\_E2E\\_00740\]](#page-216-1) [\[PRS\\_E2E\\_00783\]](#page-220-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00899\]](#page-216-2) [\[PRS\\_E2E\\_00901\]](#page-161-2) [\[PRS\\_E2E\\_00903\]](#page-221-1) [\[PRS\\_E2E\\_00904\]](#page-158-2) [\[PRS\\_E2E\\_00906\]](#page-200-3) [\[PRS\\_E2E\\_00908\]](#page-225-1) [\[PRS\\_E2E\\_00910\]](#page-230-1) [\[PRS\\_E2E\\_01107\]](#page-225-2) [\[PRS\\_E2E\\_01155\]](#page-229-2) [\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_00082\]](#page-85-0) [\[PRS\\_E2E\\_00125\]](#page-113-2) [\[PRS\\_E2E\\_00126\]](#page-109-4) [\[PRS\\_E2E\\_00134\]](#page-113-3) [\[PRS\\_E2E\\_00401\]](#page-135-5) [\[PRS\\_E2E\\_00421\]](#page-148-4) [\[PRS\\_E2E\\_00527\]](#page-191-3) [\[PRS\\_E2E\\_00613\]](#page-111-3) [\[PRS\\_E2E\\_01207\]](#page-33-4) [\[PRS\\_E2E\\_01402\]](#page-206-2)

[\[PRS\\_E2E\\_00070\]](#page-84-2) [\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00707\]](#page-200-2) [\[PRS\\_E2E\\_00736\]](#page-161-1) [\[PRS\\_E2E\\_00740\]](#page-216-1) [\[PRS\\_E2E\\_00783\]](#page-220-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00899\]](#page-216-2) [\[PRS\\_E2E\\_00901\]](#page-161-2) [\[PRS\\_E2E\\_00903\]](#page-221-1) [\[PRS\\_E2E\\_00904\]](#page-158-2) [\[PRS\\_E2E\\_00906\]](#page-200-3) [\[PRS\\_E2E\\_00908\]](#page-225-1) [\[PRS\\_E2E\\_00910\]](#page-230-1) [\[PRS\\_E2E\\_01107\]](#page-225-2) [\[PRS\\_E2E\\_01155\]](#page-229-2) [\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_00318\]](#page-255-0) [\[PRS\\_E2E\\_00319\]](#page-255-1) [\[PRS\\_E2E\\_00320\]](#page-255-2) [\[PRS\\_E2E\\_00322\]](#page-252-2) [\[PRS\\_E2E\\_00323\]](#page-254-1) [\[PRS\\_E2E\\_00324\]](#page-256-1) [\[PRS\\_E2E\\_00677\]](#page-253-0) [\[PRS\\_E2E\\_00678\]](#page-253-2) [\[PRS\\_E2E\\_00828\]](#page-254-2) [\[PRS\\_E2E\\_00853\]](#page-252-3) [\[PRS\\_E2E\\_00921\]](#page-253-1) [\[PRS\\_E2E\\_00922\]](#page-253-3) [\[PRS\\_E2E\\_00923\]](#page-256-2) [\[PRS\\_E2E\\_00924\]](#page-256-3) [\[PRS\\_E2E\\_00925\]](#page-258-1) [\[PRS\\_E2E\\_UC\\_00321\]](#page-252-4)

4

**Requirement Description Satisfied by**

appropriate subset of specific protection mechanisms

protection mechanisms and its

<span id="page-21-1"></span>**[RS\_E2E\_08529]** Each E2E profile shall use an

<span id="page-21-2"></span>**[RS\_E2E\_08530]** Each E2E profile shall define a set of

behavior

<span id="page-21-0"></span>**[RS\_E2E\_08531]** E2E Library shall call the CRC

<span id="page-21-3"></span>**[RS\_E2E\_08533]** CRC used in a E2E profile shall be

protocol

<span id="page-21-4"></span>**[RS\_E2E\_08534]** E2E protocol shall provide E2E

routines of CRC library

different than the CRC used by the underlying physical communication

Check status to the application

5

[\[PRS\\_E2E\\_00646\]](#page-102-1) [\[PRS\\_E2E\\_00648\]](#page-124-5) [\[PRS\\_E2E\\_00651\]](#page-130-2) [\[PRS\\_E2E\\_00654\]](#page-143-1) [\[PRS\\_E2E\\_00657\]](#page-156-1) [\[PRS\\_E2E\\_00660\]](#page-159-2) [\[PRS\\_E2E\\_00663\]](#page-185-2) [\[PRS\\_E2E\\_00666\]](#page-198-2) [\[PRS\\_E2E\\_00706\]](#page-163-2) [\[PRS\\_E2E\\_00735\]](#page-202-2) [\[PRS\\_E2E\\_00851\]](#page-222-1) [\[PRS\\_E2E\\_00852\]](#page-218-1) [\[PRS\\_E2E\\_00869\]](#page-102-2) [\[PRS\\_E2E\\_00872\]](#page-124-7) [\[PRS\\_E2E\\_00876\]](#page-130-3) [\[PRS\\_E2E\\_00881\]](#page-143-2) [\[PRS\\_E2E\\_00886\]](#page-156-2) [\[PRS\\_E2E\\_00887\]](#page-159-3) [\[PRS\\_E2E\\_00893\]](#page-185-3) [\[PRS\\_E2E\\_00898\]](#page-198-3) [\[PRS\\_E2E\\_00900\]](#page-218-2) [\[PRS\\_E2E\\_00902\]](#page-163-3) [\[PRS\\_E2E\\_00905\]](#page-222-2) [\[PRS\\_E2E\\_00907\]](#page-202-3) [\[PRS\\_E2E\\_01415\]](#page-215-2) [\[PRS\\_E2E\\_01416\]](#page-215-3)

[\[PRS\\_E2E\\_00345\]](#page-236-1) [\[PRS\\_E2E\\_00354\]](#page-236-2) [\[PRS\\_E2E\\_00375\]](#page-242-0) [\[PRS\\_E2E\\_00397\]](#page-134-2) [\[PRS\\_E2E\\_00399\]](#page-134-3) [\[PRS\\_E2E\\_00400\]](#page-135-4) [\[PRS\\_E2E\\_00401\]](#page-135-5) [\[PRS\\_E2E\\_00403\]](#page-135-6) [\[PRS\\_E2E\\_00404\]](#page-136-0) [\[PRS\\_E2E\\_00405\]](#page-136-1) [\[PRS\\_E2E\\_00406\]](#page-137-0) [\[PRS\\_E2E\\_00407\]](#page-137-1) [\[PRS\\_E2E\\_00409\]](#page-137-2) [\[PRS\\_E2E\\_00411\]](#page-140-2) [\[PRS\\_E2E\\_00412\]](#page-140-3) [\[PRS\\_E2E\\_00413\]](#page-141-4) [\[PRS\\_E2E\\_00414\]](#page-141-5) [\[PRS\\_E2E\\_00416\]](#page-141-6) [\[PRS\\_E2E\\_00417\]](#page-146-2) [\[PRS\\_E2E\\_00419\]](#page-147-2) [\[PRS\\_E2E\\_00420\]](#page-148-3) [\[PRS\\_E2E\\_00421\]](#page-148-4) [\[PRS\\_E2E\\_00423\]](#page-148-5) [\[PRS\\_E2E\\_00424\]](#page-149-0) [\[PRS\\_E2E\\_00425\]](#page-149-1) [\[PRS\\_E2E\\_00426\]](#page-150-0) [\[PRS\\_E2E\\_00427\]](#page-150-1) [\[PRS\\_E2E\\_00428\]](#page-150-2) [\[PRS\\_E2E\\_00429\]](#page-150-3) [\[PRS\\_E2E\\_00430\]](#page-153-2) [\[PRS\\_E2E\\_00431\]](#page-153-3) [\[PRS\\_E2E\\_00432\]](#page-154-4) [\[PRS\\_E2E\\_00433\]](#page-154-5) [\[PRS\\_E2E\\_00434\]](#page-154-6) [\[PRS\\_E2E\\_00436\]](#page-154-7) [\[PRS\\_E2E\\_00466\]](#page-242-1) [\[PRS\\_E2E\\_00467\]](#page-243-0) [\[PRS\\_E2E\\_00469\]](#page-136-2) [\[PRS\\_E2E\\_00470\]](#page-149-2) [\[PRS\\_E2E\\_00504\]](#page-167-2) [\[PRS\\_E2E\\_00505\]](#page-169-5) [\[PRS\\_E2E\\_00506\]](#page-169-6) [\[PRS\\_E2E\\_00507\]](#page-168-1) [\[PRS\\_E2E\\_00508\]](#page-169-4) [\[PRS\\_E2E\\_00509\]](#page-169-7) [\[PRS\\_E2E\\_00510\]](#page-170-0) [\[PRS\\_E2E\\_00511\]](#page-171-0) [\[PRS\\_E2E\\_00512\]](#page-171-1) [\[PRS\\_E2E\\_00513\]](#page-171-2) [\[PRS\\_E2E\\_00514\]](#page-172-0) [\[PRS\\_E2E\\_00515\]](#page-173-1) [\[PRS\\_E2E\\_00516\]](#page-177-1) [\[PRS\\_E2E\\_00517\]](#page-178-0) [\[PRS\\_E2E\\_00518\]](#page-180-0) [\[PRS\\_E2E\\_00519\]](#page-180-1) [\[PRS\\_E2E\\_00521\]](#page-181-0) [\[PRS\\_E2E\\_00523\]](#page-189-2) [\[PRS\\_E2E\\_00524\]](#page-190-3) [\[PRS\\_E2E\\_00525\]](#page-190-4) [\[PRS\\_E2E\\_00526\]](#page-191-2) [\[PRS\\_E2E\\_00527\]](#page-191-3) [\[PRS\\_E2E\\_00528\]](#page-191-4) [\[PRS\\_E2E\\_00529\]](#page-192-0) [\[PRS\\_E2E\\_00530\]](#page-192-1) [\[PRS\\_E2E\\_00531\]](#page-193-0) [\[PRS\\_E2E\\_00532\]](#page-193-1) [\[PRS\\_E2E\\_00533\]](#page-193-2) [\[PRS\\_E2E\\_00534\]](#page-196-2) [\[PRS\\_E2E\\_00535\]](#page-197-0) [\[PRS\\_E2E\\_00536\]](#page-197-1) [\[PRS\\_E2E\\_00537\]](#page-198-4) [\[PRS\\_E2E\\_00539\]](#page-198-5) [\[PRS\\_E2E\\_00582\]](#page-179-0) [\[PRS\\_E2E\\_00583\]](#page-168-2) [\[PRS\\_E2E\\_00607\]](#page-244-0) [\[PRS\\_E2E\\_00619\]](#page-139-0) [\[PRS\\_E2E\\_00620\]](#page-139-1) [\[PRS\\_E2E\\_00621\]](#page-139-2) [\[PRS\\_E2E\\_00622\]](#page-151-1) [\[PRS\\_E2E\\_00623\]](#page-152-0) [\[PRS\\_E2E\\_00624\]](#page-152-1) [\[PRS\\_E2E\\_00625\]](#page-152-2) [\[PRS\\_E2E\\_00630\]](#page-173-2) [\[PRS\\_E2E\\_00631\]](#page-174-0) [\[PRS\\_E2E\\_00632\]](#page-175-0) [\[PRS\\_E2E\\_00633\]](#page-176-0) [\[PRS\\_E2E\\_00634\]](#page-176-1) [\[PRS\\_E2E\\_00635\]](#page-194-1) [\[PRS\\_E2E\\_00636\]](#page-195-0) [\[PRS\\_E2E\\_00637\]](#page-195-1) [\[PRS\\_E2E\\_00639\]](#page-138-1) [\[PRS\\_E2E\\_00640\]](#page-86-3) [\[PRS\\_E2E\\_00654\]](#page-143-1) [\[PRS\\_E2E\\_00675\]](#page-234-2) [\[PRS\\_E2E\\_00676\]](#page-235-0) [\[PRS\\_E2E\\_00881\]](#page-143-2) [\[PRS\\_E2E\\_01156\]](#page-49-1) [\[PRS\\_E2E\\_01157\]](#page-50-2)

5

5

23 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

4

**Requirement Description Satisfied by**

invalid/corrupted received data

inter-ECU communication of short to large data shall be provided

<span id="page-22-1"></span>**[RS\_E2E\_08537]** SW-Cs shall tolerate a number of

<span id="page-22-0"></span>**[RS\_E2E\_08539]** An E2E protection mechanism for

elements

4

[\[PRS\\_E2E\\_UC\\_00238\]](#page-262-3) [\[PRS\\_E2E\\_UC\\_00239\]](#page-261-2)

[\[PRS\\_E2E\\_UC\\_00238\]](#page-262-3) [\[PRS\\_E2E\\_UC\\_00239\]](#page-261-2)

[\[PRS\\_E2E\\_00324\]](#page-256-1) [\[PRS\\_E2E\\_00923\]](#page-256-2) [\[PRS\\_E2E\\_00924\]](#page-256-3) [\[PRS\\_E2E\\_00925\]](#page-258-1)

[\[PRS\\_E2E\\_USE\\_00741\]](#page-261-3)

[\[PRS\\_E2E\\_UC\\_00606\]](#page-262-4)

[\[PRS\\_E2E\\_01159\]](#page-51-2) [\[PRS\\_E2E\\_01161\]](#page-51-4) [\[PRS\\_E2E\\_01162\]](#page-51-5) [\[PRS\\_E2E\\_01163\]](#page-51-6) [\[PRS\\_E2E\\_01164\]](#page-52-2) [\[PRS\\_E2E\\_01165\]](#page-52-3) [\[PRS\\_E2E\\_01166\]](#page-52-4) [\[PRS\\_E2E\\_01167\]](#page-52-6) [\[PRS\\_E2E\\_01169\]](#page-53-3) [\[PRS\\_E2E\\_01170\]](#page-54-0) [\[PRS\\_E2E\\_01171\]](#page-55-0) [\[PRS\\_E2E\\_01172\]](#page-56-0) [\[PRS\\_E2E\\_01173\]](#page-56-1) [\[PRS\\_E2E\\_01174\]](#page-56-2) [\[PRS\\_E2E\\_01175\]](#page-57-0) [\[PRS\\_E2E\\_01176\]](#page-57-1) [\[PRS\\_E2E\\_01177\]](#page-58-0) [\[PRS\\_E2E\\_01178\]](#page-58-1) [\[PRS\\_E2E\\_01179\]](#page-59-0) [\[PRS\\_E2E\\_01180\]](#page-60-1) [\[PRS\\_E2E\\_01181\]](#page-60-2) [\[PRS\\_E2E\\_01182\]](#page-62-0) [\[PRS\\_E2E\\_01183\]](#page-62-1) [\[PRS\\_E2E\\_01184\]](#page-63-0) [\[PRS\\_E2E\\_01185\]](#page-64-2) [\[PRS\\_E2E\\_01186\]](#page-65-0) [\[PRS\\_E2E\\_01187\]](#page-66-0) [\[PRS\\_E2E\\_01188\]](#page-67-0) [\[PRS\\_E2E\\_01189\]](#page-67-1) [\[PRS\\_E2E\\_01190\]](#page-68-0) [\[PRS\\_E2E\\_01191\]](#page-68-1) [\[PRS\\_E2E\\_01192\]](#page-69-0) [\[PRS\\_E2E\\_01193\]](#page-69-1) [\[PRS\\_E2E\\_01194\]](#page-70-0) [\[PRS\\_E2E\\_01195\]](#page-72-1) [\[PRS\\_E2E\\_01196\]](#page-74-0) [\[PRS\\_E2E\\_01197\]](#page-75-0) [\[PRS\\_E2E\\_01198\]](#page-76-0) [\[PRS\\_E2E\\_01203\]](#page-52-5) [\[PRS\\_E2E\\_01205\]](#page-32-2) [\[PRS\\_E2E\\_01206\]](#page-33-3) [\[PRS\\_E2E\\_01209\]](#page-34-2) [\[PRS\\_E2E\\_01210\]](#page-35-0) [\[PRS\\_E2E\\_01211\]](#page-35-1) [\[PRS\\_E2E\\_01212\]](#page-36-0) [\[PRS\\_E2E\\_01213\]](#page-36-1) [\[PRS\\_E2E\\_01214\]](#page-36-2) [\[PRS\\_E2E\\_01215\]](#page-37-0) [\[PRS\\_E2E\\_01216\]](#page-38-1) [\[PRS\\_E2E\\_01217\]](#page-38-2) [\[PRS\\_E2E\\_01218\]](#page-39-0) [\[PRS\\_E2E\\_01219\]](#page-40-0) [\[PRS\\_E2E\\_01220\]](#page-41-0) [\[PRS\\_E2E\\_01221\]](#page-42-2) [\[PRS\\_E2E\\_01222\]](#page-43-0) [\[PRS\\_E2E\\_01223\]](#page-43-1) [\[PRS\\_E2E\\_01224\]](#page-44-0) [\[PRS\\_E2E\\_01225\]](#page-44-1) [\[PRS\\_E2E\\_01226\]](#page-45-0) [\[PRS\\_E2E\\_01227\]](#page-45-1) [\[PRS\\_E2E\\_01228\]](#page-40-1) [\[PRS\\_E2E\\_01253\]](#page-192-2) [\[PRS\\_E2E\\_01254\]](#page-193-3) [\[PRS\\_E2E\\_01255\]](#page-195-2) [\[PRS\\_E2E\\_01400\]](#page-205-4) [\[PRS\\_E2E\\_01401\]](#page-205-3) [\[PRS\\_E2E\\_01402\]](#page-206-2) [\[PRS\\_E2E\\_01403\]](#page-209-2) [\[PRS\\_E2E\\_01404\]](#page-209-3) [\[PRS\\_E2E\\_01405\]](#page-210-0) [\[PRS\\_E2E\\_01406\]](#page-210-1) [\[PRS\\_E2E\\_01407\]](#page-210-2) [\[PRS\\_E2E\\_01408\]](#page-211-0) [\[PRS\\_E2E\\_01415\]](#page-215-2) [\[PRS\\_E2E\\_01416\]](#page-215-3) [\[PRS\\_E2E\\_01420\]](#page-206-3) [\[PRS\\_E2E\\_01421\]](#page-206-4) [\[PRS\\_E2E\\_01422\]](#page-207-0) [\[PRS\\_E2E\\_01424\]](#page-207-1) [\[PRS\\_E2E\\_01427\]](#page-207-2) [\[PRS\\_E2E\\_01428\]](#page-207-3) [\[PRS\\_E2E\\_01429\]](#page-208-0) [\[PRS\\_E2E\\_01430\]](#page-208-1) [\[PRS\\_E2E\\_01431\]](#page-208-2) [\[PRS\\_E2E\\_01433\]](#page-211-1) [\[PRS\\_E2E\\_01434\]](#page-207-4) [\[PRS\\_E2E\\_01436\]](#page-212-0) [\[PRS\\_E2E\\_01437\]](#page-243-1) [\[PRS\\_E2E\\_UC\\_00236\]](#page-265-3) [\[PRS\\_E2E\\_UC\\_00463\]](#page-134-4) [\[PRS\\_E2E\\_UC\\_00464\]](#page-147-3) [\[PRS\\_E2E\\_UC\\_01158\]](#page-50-3) [\[PRS\\_E2E\\_UC\\_01168\]](#page-52-7) [\[PRS\\_E2E\\_UC\\_01204\]](#page-32-3)

4

**Requirement Description Satisfied by**

<span id="page-23-1"></span>**[RS\_E2E\_08540]** E2E protocol shall support protected

<span id="page-23-2"></span>**[RS\_E2E\_08541]** E2E protocol shall support protected

<span id="page-23-0"></span>**[RS\_E2E\_08542]** E2E protocol shall support dynamic

periodic/mixed periodic communication

non-periodic communication

restart of communication peers

5

[\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00904\]](#page-158-2)

[\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00904\]](#page-158-2)

[\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00904\]](#page-158-2)

[\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00904\]](#page-158-2)

[\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00904\]](#page-158-2)

[\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00678\]](#page-253-2) [\[PRS\\_E2E\\_00865\]](#page-80-2) [\[PRS\\_E2E\\_00870\]](#page-105-3) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00904\]](#page-158-2) [\[PRS\\_E2E\\_00922\]](#page-253-3)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

5

25 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

4

**Requirement Description Satisfied by**

length of transmitted data

detection mechanism

mechanism for corrupted data

detection mechanism for masquerade

mechanism for repetition, insertion or

incorrect sequence of data

overall state to the application

or incorrect addressing

<span id="page-24-0"></span>**[RS\_E2E\_08543]** E2E protocol shall support variable

<span id="page-24-1"></span>**[RS\_E2E\_08544]** E2E protocol shall provide a timeout

<span id="page-24-2"></span>**[RS\_E2E\_08545]** E2E protocol shall provide a detection

<span id="page-24-3"></span>**[RS\_E2E\_08546]** E2E protocol shall provide a

<span id="page-24-4"></span>**[RS\_E2E\_08547]** E2E protocol shall provide a detection

<span id="page-24-5"></span>**[RS\_E2E\_08548]** E2E protocol shall provide E2E

[\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00736\]](#page-161-1) [\[PRS\\_E2E\\_00875\]](#page-129-2) [\[PRS\\_E2E\\_00877\]](#page-132-2) [\[PRS\\_E2E\\_00882\]](#page-145-2) [\[PRS\\_E2E\\_00888\]](#page-165-2) [\[PRS\\_E2E\\_00894\]](#page-187-3) [\[PRS\\_E2E\\_00901\]](#page-161-2)

[\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00875\]](#page-129-2)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

[\[PRS\\_E2E\\_01318\]](#page-204-2)

4

**Table 5.1: Requirements Tracing**

26 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Requirement Description Satisfied by**

Supervision shall provide at least one

<span id="page-25-0"></span>**[RS\_E2E\_08549]** Each E2E profile shall have a unique Profile ID

<span id="page-25-1"></span>**[RS\_E2E\_08550]** The implementation of the E2E

of the E2E Profiles

<span id="page-26-0"></span>**6 Functional specification**

[Chapter](#page-11-0) [1.](#page-11-0)

configuration parameters.

This chapter contains the specification of the internal functional behavior of the E2E supervision, this includes how the layout of the E2E-Header is defined, how the E2E-Header is created and how the E2E-Header is evaluated, and how the E2E-Statemachine is defined. For general introduction of the E2E supervision, see

Use case items like [PRS\_E2E\_UC\_xxx] represent general hints on how to use the

An important aspect of a communication protection mechanism is its standardization and its flexibility for different purposes. This is resolved by having a set of E2E Profiles, that define a combination of protection mechanisms, a message format, and a set of

Moreover, some E2E Profiles have standard E2E variants. An E2E variant is simply a set of configuration options to be used with a given E2E Profile. For example, in E2E Profile 1, the positions of CRC and counter are configurable. The E2E variant 1A

• Sender: addition of control fields like CRC or counter to the transmitted data;

**Figure 6.1: Safety protocol concept (with exemplary location of the E2E header)**

Each E2E Profile has a specific set of control fields with a specific functional behavior

27 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

and with specific properties for the detection of communication faults.

• Receiver: evaluation of the control fields from the received data, calculation of control fields (e.g. CRC calculation on the received data), comparison of calcu-

E2E protocol. However, they should not be read as requirements or limitation.

<span id="page-26-1"></span>**6.1 Overview of communication protection**

requires that CRC starts at bit 0 and counter starts at bit 8.

lated control fields with an expected/received content.

E2E communication protection works as follows:

<span id="page-27-0"></span>**6.2 Overview of E2E Profiles**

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

28 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Each E2E Profile uses a subset of the following data protection mechanisms:

<span id="page-28-0"></span>**6.2.1 Error detection**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-28-1"></span>**6.2.2 Common Types of E2E Profiles**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-28-2"></span>**6.2.2.1 Profile Xm Message Type Enumeration**

<span id="page-28-6"></span>**[PRS\_E2E\_00855] Error Codes**

dThe internal Supervision mechanisms error detection and reporting shall be imple-

dThe AUTOSAR E2E-Protocol shall use the error codes defined in

mented according to the pre-defined E2E Profiles specified in this document.c

**Type or error or status Related code**

Function completed successfully E2E\_E\_OK

At least one pointer parameter is a NULL pointer E2E\_E\_INPUTERR\_NULL At least one input parameter is erroneous, e.g. out of range E2E\_E\_INPUTERR\_WRONG

Some E2E profile make use of common data types which are shared among the different profiles. – Those shared types are introduced in this section instead of the profile

dThe MessageType argument of the E2E\_PXXmProtect, E2E\_PXXmForward, and E2E\_PXXmCheck functions shall be set to one of the following enumeration values

29 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-28-3"></span>**[PRS\_E2E\_00012]**

<span id="page-28-4"></span>**[PRS\_E2E\_00673]**

[\[PRS\\_E2E\\_00855\]](#page-28-6).c

d

c

specific sections.

<span id="page-28-5"></span>**[PRS\_E2E\_00739]**

(see [\[PRS\\_E2E\\_00856\]](#page-29-3)).c

sage which is sent from the client to the

message which is sent from the server to

sage is a normal (i.e., a non erroneus) result. This value is also used for the request messages, where the value of this

message is an error (i.e., an erroneus) re-

field is fixed to this value.

<span id="page-29-3"></span>**[PRS\_E2E\_00856] E2E Profile Xm Message Type Enumeration**

STD\_MESSAGETYPE\_REQUEST 0 The type of the message is a request mes-

STD\_MESSAGETYPE\_RESPONSE 1 The type of the message is a response

dThe MessageResult argument of the E2E\_PXXmProtect, E2E\_PXXmForward, and E2E\_PXXmCheck functions shall be set to one of the following enumeration values

STD\_MESSAGERESULT\_OK 0 The type of the result in the response mes-

STD\_MESSAGERESULT\_ERROR 1 The type of the result int the response

30 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

sult.

<span id="page-29-4"></span>**[PRS\_E2E\_00857] E2E Profile Xm Message Result Enumeration**

**Name Value Description**

<span id="page-29-1"></span>**6.2.3 General Functionality of an E2E-Profile**

Each E2E-Profile provides the following 3 functionalities:

server.

the client.

**Name Value Description**

<span id="page-29-0"></span>**6.2.2.2 Profile Xm Message Result Enumeration**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

d

c

d

c

<span id="page-29-2"></span>**[PRS\_E2E\_00743]**

(see [\[PRS\\_E2E\\_00857\]](#page-29-4)).c

The 'protect' functionality, simply called the 'protect function' creates the E2E-Header

The 'forward' functionality, simply called the 'forward function', is similar to the protect function and creates the header for the data to be transmitted but allows the additional replication of a received E2E-State. The main use-case for this function is Signal-Service-Translation where e.g. a E2E-protected signal is received, and the E2E-Status

The 'check' functionality, simply called the 'check function', evaluates the E2E-Header of the received message and checks for occurred communication faults. These faults

In addition to the single E2E-Profiles a E2E-Statemachine evaluates the returned E2E-

On the receiver side, by evaluating the counter of received data against the counter of

a. no new data has arrived since last invocation of E2E Supervision check func-

b. counter is incremented more than by one, but still within allowed limits (i.e.

3. Error: a. counter is incremented more than allowed (i.e. too many data lost).

Case 1 corresponds to the failed alive counter check, and case 3 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

31 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

and therefore protects the data to be sent over a communication medium.

1. Protect

2. Forward

shall be replicated on the outgoing side.

are mirrored in the returned E2E-States.

<span id="page-30-0"></span>**6.2.3.1 Functionality of the Counter**

b. the data is repeated

some data lost),

sequence counter check.

following document sections.

previously received data, the following is detected:

a. counter is incremented by one (i.e. no data lost),

States over a longer period.

1. Repetition:

tion,

2. OK:

3. Check

<span id="page-31-0"></span>**6.2.3.2 Timeout detection**

<span id="page-31-1"></span>**6.2.3.3 Cyclic Redundancy Check**

the transmission of a message.

of undetected corrupted data.

undetected corrupted data.

as a possible consequence.

The previously mentioned mechanisms (e.g. for Profile 5: CRC, Counter, Data ID) enable to check the validity of received data element, when the receiver is running independently from the data transmission, i.e. when receiver is not blocked waiting for Data Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The attribute State->NewDataAvailable == FALSE means that the transmission medium (e.g RTE) reports that no new data element is available at the transmission medium. The attribute State->Status = E2E\_PXXSTATUS\_REPEATED means that the transmission medium (e.g. RTE) provided new valid data element, but this data element has the same counter as the previous valid data element. Both conditions represent an unavailability of valid data that was updated since the previous cycle.

The Cyclic Redundancy Check, short CRC, is used to determine if bits flipped during

In contrast to errors indicated based on the evaluation of the counter - CRC-errors are unlikely to be a ,false alarm' (e.g. when using a good CRC-polynomial a detected CRCerror indicates that a data corruption occurred). Considering this fact, it is implausible that a stream of data without any detected CRC-errors contains a significant number

Due to this, a more stringent reaction upon CRC-errors is adequate. After detection of the first CRC-error on the subsequent data stream may contain a significant number of

The maximum number of CRC-errors a receiver tolerates shall be limited, because the probability of receiving more than one undetected erroneous, within its error detection and qualification time interval, messages cannot be neglected. A wrong CRC indicates,

The fault tolerance designed into the receiver (see UC\_E2E\_00170) may be exceeded

This chapter contains the part of the specification for E2E profiles that is used in more than one profile specification. The behavior of E2E profiles is described independently of a specific profile. Text and figures use placeholder like "XX" which are replaced by a profile-specific value or text. All profile-specific content, including these placeholders, is defined in the corresponding profile-specific sub-chapter. This chapter does not

32 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

that the integrity of the communication channel is affected.

<span id="page-31-2"></span>**6.3 Specification of E2E Profiles - Generalized Part**

receiver can detect loss of communication and timeouts.

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

apply to method profiles. This chapter does only apply to profiles where the fields of DataID and Length are part of the profile header. The E2E mechanisms can detect the

**Table 6.1: Detectable communication faults**

In E2E Profiles the counter is initialized, incremented, reset and checked by E2E profile.

dIn E2E Profiles, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value, then it shall restart with 0 for the next send request. The maximum value of the counter depends on the size of the counter It is 0xFF (8bit counter), 0xFF'FF (16bit counter) or 0xFF'FF'FF'FF

The unique Data IDs are to verify the identity of each transmitted safety-related data

dIn E2E profiles, the Data IDs should be globally unique within the network of commu-

33 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

nicating system (made of several ECUs each sending different data).c

The counter is not manipulated or used by the caller of the E2E Supervision.

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID Masquerading Data ID, CRC Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

following faults or effects of faults:

multiple receivers

<span id="page-32-0"></span>**6.3.1 Counter**

<span id="page-32-2"></span>**[PRS\_E2E\_01205]**

(32 bit).c

element.

<span id="page-32-1"></span>**6.3.2 Data ID**

<span id="page-32-3"></span>**[PRS\_E2E\_UC\_01204]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

subset of the receivers

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

E2E Profiles use CRC of different length depending on the length of the message to

dE2E Profiles shall use the CRC functions listed in chapters [Section](#page-129-0) [6.7,](#page-129-0) [Section](#page-158-0) [6.10,](#page-158-0)

Note: The Crc\_CalculateCRC32P4() is different from the 32 bit CRCs used by FlexRay, CAN and TCP/IP. It is also provided by different software modules (FlexRay, CAN and TCP/IP stack CRCs/checksums are provided by hardware support in Communication

dThe CRC shall be calculated over the entire E2E header (excluding the CRC bytes)

The previously mentioned mechanisms (CRC, Counter, Data ID, Length) enable to check the validity of received data element, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for Data

34 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Controllers or by communication stack software, but not by CRC Supervision).

includes user data + E2E Header (CRC + Counter + Length + DataID).

ensure a high detection rate and high Hamming Distance.

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

[Section](#page-161-0) [6.11,](#page-161-0) [Section](#page-200-1) [6.14,](#page-200-1) for calculating the CRC.c

checked by E2E Supervision using Data ID.

ID.

<span id="page-33-0"></span>**6.3.3 Length**

<span id="page-33-1"></span>**6.3.4 CRC**

<span id="page-33-3"></span>**[PRS\_E2E\_01206]**

<span id="page-33-4"></span>**[PRS\_E2E\_01207]**

and over the user data.c

<span id="page-33-2"></span>**6.3.5 Timeout detection**

*Upstream requirements:* [RS\\_E2E\\_08531](#page-21-0)

Elements or respectively messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the counter, the

The function E2E\_PXXProtect() performs the steps as specified by the following dia-

dThe function E2E\_PXXProtect() shall have the overall behavior as shown in

Write DataID

Compute CRC

Write CRC

Increment Counter

<span id="page-34-3"></span>return E2E\_E\_OK

**Figure 6.2: Behaviour of E2E\_PXXProtect()**

35 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Write Counter

Write Length

Verify inputs of the protect function

> [input ok]

Compute offset

E2E\_PXXProtect(Config, State, Data,

[wrong input]

return

E2E\_E\_INPUTERR\_WRONG

Length)

receiver can detect loss of communication and timeouts.

<span id="page-34-0"></span>**6.3.6 Creation of E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

-- 

 

 

 

> [null input]

 

return

E2E\_E\_INPUTERR\_NULL

<span id="page-34-1"></span>**6.3.6.1 E2E\_PXXProtect()**

grams in this section.

<span id="page-34-2"></span>**[PRS\_E2E\_01209]**

[Figure](#page-34-3) [6.2.](#page-34-3)c

> wrong input

[FALSE]

(Length >= Config->MinDataLength/8) && (Length <= Config-

-- 

 

 

 

 

<span id="page-35-0"></span>**[PRS\_E2E\_01210]**

shown in [Figure](#page-35-2) [6.3.](#page-35-2)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXProtect()

[FALSE]

<span id="page-35-2"></span>null input

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXProtect()

E2E\_PXXForward()

()

E2E\_PXXCheck() shall behave as shown in [Figure](#page-35-3) [6.4.](#page-35-3)c

<span id="page-35-1"></span>**[PRS\_E2E\_01211]**

**offset"**

dThe step "Verify inputs of the protect function" in E2E\_PXXProtect() shall behave as

input ok

**Figure 6.3: E2E\_PXXProtect() step "Verify inputs of the protect function"**

dThe step "Compute offset" in E2E\_PXXProtect(), E2E\_PXXForward() and

 E2E\_PXXSourceCheck

<span id="page-35-3"></span>**Figure 6.4: E2E\_PXXProtect(), E2E\_PXXForward() and E2E\_PXXCheck() step "Compute**

36 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Offset = Config->Offset / 8

-

 - 

--

 - ! -

 -

 

 

 

[TRUE]

[TRUE]

>MaxDataLength/8)

(Config != NULL) && (State != NULL) &&

(Data != NULL)

<span id="page-36-0"></span>**[PRS\_E2E\_01212]**

<span id="page-36-1"></span>**[PRS\_E2E\_01213]**

as shown in [Figure](#page-36-3) [6.5.](#page-36-3)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXProtect()

E2E\_PXXForward()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXProtect()

 

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

&' ( )' 

--

--

<span id="page-36-2"></span>**[PRS\_E2E\_01214]**

<span id="page-36-4"></span> <sup>+</sup> --

  & 

!"#\$ ,

!"# 

 --

\* 
 

!"#\$ %

!"# <sup>+</sup>

 <sup>+</sup>

**Figure 6.6: E2E\_PXXProtect() step "Write Counter"**

dThe step "Write DataID" in E2E\_PXXProtect() shall behave as shown in [Figure](#page-37-1) [6.7.](#page-37-1)c

37 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

dThe step "Write Length" in E2E\_PXXProtect() and E2E\_PXXForward() shall behave

-- 

 

  %

#! 

<span id="page-36-3"></span>**Figure 6.5: E2E\_PXXProtect() and E2E\_PXXForward() step "Write Length"**

dThe step "Write Counter" in E2E\_PXXProtect() shall behave as shown in [Figure](#page-36-4) [6.6.](#page-36-4)c

 

 

 

 

 & --

Copy parameter State->Counter to bytstring Data.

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

 

Copy parameter Length to bytestring Data.

E2E\_PXXProtect()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXCheck() shall behave as shown in [Figure](#page-37-2) [6.8.](#page-37-2)c

26 E2E\_PXXCheck()

<span id="page-37-0"></span>**[PRS\_E2E\_01215]**

E2E\_PXXProtect()

[false]

**CRC"**

Copy parameter Config->DataID to bytestring Data in Big Endian order.

-- 

 

<span id="page-37-1"></span> + **Figure 6.7: E2E\_PXXProtect() step "Write DataID"**

dThe step "Compute CRC" in E2E\_PXXProtect(), E2E\_PXXForward() and in

Offset + PXXCRC\_POS + PXXCRC\_LEN < Length

/ -

-

<span id="page-37-2"></span>**Figure 6.8: E2E\_PXXProtect(), E2E\_PXXCheck() and E2E\_PXXForward() step "Compute**

38 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

0 -

 , 1

3)341 1 \*-

1

1,6

 1

ComputedCRC = PXXCALCULATE\_CRC

[true]

ComputedCRC = PXXCALCULATE\_CRC

'% 

--

 

 

- -

%% -1-

-6 1 1
-

> -

-

  -- 3)3

 &'

, --

 !

.

 

%%/"7"/.36

& 1 -

-

 &'

 --

  \$ 

(\*  (

 --

 (\* ) --

 

1  -

 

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

   (

 ) --

!" # \$% 

 )

&

!"

()  \* +++ () -

1 - 1

 

 

 

<span id="page-38-1"></span>**[PRS\_E2E\_01216]**

shown in [Figure](#page-38-3) [6.9.](#page-38-3)c

<span id="page-38-2"></span>**[PRS\_E2E\_01217]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXProtect()

E2E\_PXXForward()

have as shown in [Figure](#page-38-4) [6.10.](#page-38-4)c

<span id="page-38-0"></span>**6.3.6.2 E2E\_PXXForward()**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXProtect()

E2E\_PXXForward()

dThe step "Write CRC" in E2E\_PXXProtect() and E2E\_PXXForward() shall behave as

-- 

" 

--

--

<span id="page-38-3"></span>**Figure 6.9: E2E\_PXXProtect() and E2E\_PXXForward() step "Write CRC"**

dThe step "Increment Counter" in E2E\_PXXProtect() and E2E\_PXXForward() shall be-

<span id="page-38-4"></span>**Figure 6.10: E2E\_PXXProtect() and E2E\_PXXForward() step "Increment Counter"**

The E2E\_PXXForward() function of an E2E profile is called by a SW-C to protect its application data and to forward an received E2E status for use cases like translation

39 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->Counter++

- 

 -

-

 

 -  -

 

 

 

 

 

 

 !

\$& %

 %

#   \$

 

 

\$&  \$

' (

 

 --

> % --

Copy variable CRC to bytestring Data in Big Endian order

of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_PXXProtect(). The function E2E\_PXXForward() performs the steps as specified by the following diagrams

dThe function E2E\_PXXForward() shall have the overall behavior as shown in

E2E\_PXXForward(Config, State, Data,

Length, ForwardStatus)

[null input]

Write DataID

Write Length

Write Counter

Protect\_Compute CRC

Write CRC

Verify inputs of the protect function

Compute offset

return E2E\_E\_OK

**Figure 6.11: Behaviour of E2E\_PXXForward()**

40 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Increment Counter

return

Following steps are described in section [6.3.6.1](#page-34-1)

• "Write Length" see [\[PRS\\_E2E\\_01212\]](#page-36-0)

• "Write CRC" see [\[PRS\\_E2E\\_01216\]](#page-38-1)

• "Compute CRC" see [\[PRS\\_E2E\\_01215\]](#page-37-0)

• "Increment Counter" see [\[PRS\\_E2E\\_01217\]](#page-38-2)

• "Compute Offset" see [\[PRS\\_E2E\\_01211\]](#page-35-1)

<span id="page-39-1"></span>E2E\_E\_INPUTERR\_NULL

return

-

[wrong input]

 - 

 

E2E\_E\_INPUTERR\_WRONG

in this section.

[Figure](#page-39-1) [6.11.](#page-39-1)c

<span id="page-39-0"></span>**[PRS\_E2E\_01218]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 !! "#

<span id="page-40-1"></span>**[PRS\_E2E\_01228]**

shown in [Figure](#page-40-2) [6.12.](#page-40-2)c

<span id="page-40-0"></span>**[PRS\_E2E\_01219]**

[Figure](#page-41-1) [6.13.](#page-41-1)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-40-2"></span>null input

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[FALSE]

dThe step "Verify inputs of the forward function" in E2E\_PXXForward() shall behave as

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8) && ForwardStatus != E2E\_P\_NONEWDATA

E2E\_PXXForward() -

input ok

**Figure 6.12: E2E\_PXXForward() step "Verify inputs of the forward function"**

dThe step "Write Counter" in E2E\_PXXForward() shall behave as shown in

41 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[TRUE]

[TRUE]

wrong input

[FALSE]

- 

 

 

-- 

ForwardStatus == E2E\_P\_WRONGSEQUENCE

State->Counter = State->Counter + Config->MaxDeltaCounter

Copy parameter State->Counter to bytestring Data in Big Endian order

<span id="page-41-1"></span>**Figure 6.13: E2E\_PXXForward() step "Write Counter"**

dThe step "Write DataID" in E2E\_PXXForward() shall behave as shown in [Figure](#page-41-2) [6.14.](#page-41-2)c

[TRUE] [FALSE]

ForwardStatus == E2E\_P\_ERROR

E2E\_PXXForward() -

Copy parameter Config->DataID + 1 to bytestring Data in Big Endian order.

> --

') ( --

 
  '

<span id="page-41-2"></span> ( --

! " #\$ 

 (

**Figure 6.14: E2E\_PXXForward() step "Write DataID"**

42 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

%

!

 

  # 

')  '

 

 . 

[TRUE] [FALSE] [TRUE]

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

Copy parameter Config- >DataID to bytestring Data in Big Endian order.

- 

!"# 

 

 

 

 

 

 --

\*  

 <sup>+</sup> --

!"#\$

!"# <sup>+</sup>

 <sup>+</sup>

E2E\_PXXForward()

State->Counter - -

 

&' ( !-

% /

.

 

--

ForwardStatus == E2E\_P\_REPEATED

<span id="page-41-0"></span>**[PRS\_E2E\_01220]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

\*

&\$ 

--

<span id="page-42-0"></span>**6.3.7 Evaluation of the E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

[null

 

return

Following steps are described in section [6.3.6.1](#page-34-1)

E2E\_E\_INPUTERR\_NULL

grams in this section and according to diagram [Figure](#page-42-3) [6.15.](#page-42-3)

The function E2E\_PXXCheck() performs the actions as specified by the following dia-

dThe function E2E\_PXXCheck() shall have the overall behavior as shown in

E2E\_PXXCheck(Config, State, Data,

input]

NewDataAvailable ==

Length)

TRUE

Read DataID

Read CRC

Compute CRC

Do checks

<span id="page-42-3"></span>return E2E\_E\_OK

**Figure 6.15: Behaviour of E2E\_PXXCheck()**

43 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

E2E\_E\_INPUTERR\_WRONG

Read Length

Compute offset

[TRUE]

Verify inputs of the check function

> [input ok]

input] [wrong

[FALSE]

Read Counter

<span id="page-42-1"></span>**6.3.7.1 E2E\_PXXCheck()**

-- 

<span id="page-42-2"></span>**[PRS\_E2E\_01221]**

[Figure](#page-42-3) [6.15.](#page-42-3)c

> wrong input

[FALSE]

[FALSE]

• "Compute Offset" see [\[PRS\\_E2E\\_01211\]](#page-35-1)

• "Compute CRC" see [\[PRS\\_E2E\\_01215\]](#page-37-0)

&''& 

-   - (

 

- - 

-- 

 

  -

!

 "#  \$%

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[FALSE]

 

 

- -

 -

 

 

 

 -

 

dThe step "Verify inputs of the check function" in E2E\_PXXCheck() shall behave as

NewDataAvailable = FALSE

[TRUE]

(Data != NULL && Length != 0) || (Data == NULL &&

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

 

Length == 0)

NULL)

Data != NULL

- - 

- -

 

(Config != NULL) && (State !=

input ok

<span id="page-43-2"></span>**Figure 6.16: E2E\_PXXCheck() step 'Verify inputs of the check function"**

dThe step "Read Length" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-44-2) [6.17.](#page-44-2)c

44 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

[TRUE]

[TRUE]

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-43-0"></span>**[PRS\_E2E\_01222]**

shown in [Figure](#page-43-2) [6.16.](#page-43-2)c

E2E\_PXXCheck()

[FALSE]

null input

<span id="page-43-1"></span>**[PRS\_E2E\_01223]**

Copy length value from bytestring Data to local variable ReceivedLength in Big Endian order.

-

<span id="page-44-0"></span>**[PRS\_E2E\_01224]**

- --

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

% !

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

\$" 

--

<span id="page-44-1"></span>**[PRS\_E2E\_01225]**

 -

> - --

 "\$ " -

E2E\_PXXCheck() -

 --

 & 

( ' --

E2E\_PXXCheck() '' -

 % &

 -

- 

!" 

<span id="page-44-3"></span>) \*

%  

#

 ' --

( 

**Figure 6.18: E2E\_PXXCheck() step "Read Counter"**

dThe step "Read DataID" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-45-2) [6.19.](#page-45-2)c

45 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

! " -

 

<span id="page-44-2"></span>#  "\$ #

 - !- ( ! -

#

**Figure 6.17: E2E\_PXXCheck() step "Read Length"**

dThe step "Read Counter" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-44-3) [6.18.](#page-44-3)c

 

Copy counter from bytestring Data to local variable ReceivedCounter in Big Endian order.

 '

Copy DataID from bytestring Data to local variable ReceivedDataID in Big Endian order.

E2E\_PXXCheck()

<span id="page-45-0"></span>**[PRS\_E2E\_01226]**

 

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXCheck()

\$ --

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

<span id="page-45-1"></span>**[PRS\_E2E\_01227]**

 --

#% \$ --

 ! 

\$" 

'

-- 

 

  ! % 

 ( --

> --

 

& '

"   #

<span id="page-45-3"></span> \$ --

#%  #

**Figure 6.20: E2E\_PXXCheck() step "Read CRC"**

dThe step "Do Checks" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-46-4) [6.21.](#page-46-4)c

46 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

 

 --

> 

<span id="page-45-2"></span>') ( --

!" 

\* +

**Figure 6.19: E2E\_PXXCheck() step "Read DataID"**

dThe step "Read CRC" in E2E\_PXXCheck() shall behave as shown in [Figure](#page-45-3) [6.20.](#page-45-3)c

&   '

#

 ( --

') 

Copy CRC from bytestring Data to local variable ReceivedCRC in Big Endian order.

 

ReceivedCRC == ComputedCRC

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

State->Status = E2E\_PXXSTATUS\_ERROR

-- 

E2E\_PXXCheck()

State->Status = E2E\_PXXSTATUS\_NONEWDATA

<span id="page-46-0"></span>**6.3.8 Profile Data Types**

<span id="page-46-3"></span>**[PRS\_E2E\_01250]**

d

<span id="page-46-1"></span>**6.3.8.1 Profile Protect State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-46-2"></span>**[PRS\_E2E\_00858] E2E Profile Protect State Type**

**Name Type Description**

defined in [\[PRS\\_E2E\\_00858\]](#page-46-2).c

State->Status = E2E\_PXXSTATUS\_REPEATED

> State->Status = E2E\_PXXSTATUS\_OKSOMELOST

<span id="page-46-4"></span>**Figure 6.21: E2E\_PXXCheck() step "Do Checks"**

dThe E2E\_PXXProtect and E2E\_PXXForward functions 'state' shall have the members

47 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

!

!

 

[FALSE]

[FALSE]

 

State->Status = E2E\_PXXSTATUS\_WRONGSEQUENCE

[FALSE]

[FALSE]

[FALSE]

[FALSE]

Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_PXXProtect() is called, it increments the counter up to the maximum value (0xFF for 8 bit counter, 0xFF'FF for a 16 bit counter and 0xFF'FF'FF'FF for a 32 bit counter). After the maximum value is reached, the next value is 0x0. The over-

flow is not reported to the caller.

cycle, determined by the Check function.

Counter Unsigned Integer Counter to be used for protecting the next

dThe E2E\_PXXCheck functions 'State' shall have the members defined in

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

dThe E2E\_PXXCheck functions 'State->Status' enumeration type shall consist of the

48 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

c

d

c

<span id="page-47-0"></span>**6.3.8.2 Profile Check Status Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-47-1"></span>**6.3.8.3 Profile Check Status Enumeration**

following enumeration values (see [\[PRS\\_E2E\\_00860\]](#page-48-1)).c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-47-2"></span>**[PRS\_E2E\_00859] E2E Profile XX Check State Type**

**Name Type Description**

<span id="page-47-3"></span>**[PRS\_E2E\_01251]**

[\[PRS\\_E2E\\_00859\]](#page-47-2).c

<span id="page-47-4"></span>**[PRS\_E2E\_01252]**

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_PXXSTATUS\_REPEATED.

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

which was incremented by 1).

<span id="page-48-1"></span>**[PRS\_E2E\_00860] E2E Profile Check Status Enumeration**

**Type**

E2E\_PXXSTATUS\_OK OK The checks of the Data in this cycle

E2E\_PXXSTATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_PXXSTATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_PXXSTATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_PXXSTATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_PXXSTATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

<span id="page-48-0"></span>**6.4 Specification of E2E Profiles for Methods - Generalized Part**

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Repetition of information Counter Loss of information Counter Delay of information Counter

This chapter contains the part of the specification for E2E profiles for methods that is used in more than one profile specification. The behavior of E2E profiles is described independently of a specific profile. Text and figures use placeholder like "XXm" which are replaced by a profile-specific value or text. All profile-specific content, including these placeholders, is defined in the corresponding profile-specific sub-chapter. This chapter applies to all method profiles where the fields of DataID and Length are part of

49 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name State**

d

c

the profile header.

Insertion of information Data ID, Message type, Message Result,

Masquerading Data ID, Message type, Message Result,

Incorrect addressing Data ID, Message type, Message Result,

**Table 6.2: Detectable communication faults using method profiles**

In E2E profiles for methods, the counter is initialized, incremented, reset and checked by the E2E profile. The counter is not manipulated or used by the caller of the E2E

dIn E2E profiles for methods, the counter on the sender side shall be initialized with 0 for the first transmission request of a data element the counter and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF'FF for a 16bit counter, 0xFF'FF'FF'FF for a 32bit counter, 0xFF'FF'FF'FF' FF'FF'FF'FF for a 64bit counter), then it shall restart with 0 for the

Note that the maximum counter value (0xFF'FF for a 16bit counter, 0xFF'FF'FF'FF for a 32bit counter, 0xFF'FF'FF'FF' FF'FF'FF'FF for a 64bit counter) is not reserved as a

In E2E profiles for methods, the following is detected on the receiver side by evaluating

50 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

a. no new data has arrived since last invocation of E2E supervision check func-

the counter of received data against the counter of previously received data:

special invalid value, but it is used as a normal counter value.

Incorrect sequence of information Counter Corruption of information CRC

Blocking access to a communication channel Counter (loss or timeout)

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

<span id="page-49-0"></span>**6.4.1 Counter**

supervision.

<span id="page-49-1"></span>**[PRS\_E2E\_01156]**

next send request.c

1. Repetition:

tion,

2. OK:

b. the data is repeated

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

subset of the receivers

Source ID

Source ID

Source ID, CRC

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

a. counter is incremented by one (i.e. no data lost),

some data lost),

cessful alive counter check.

following document sections.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

be the part of the transmitted E2E header.c

checked by E2E Supervision using Data ID.

<span id="page-50-0"></span>**6.4.2 Data ID**

<span id="page-50-2"></span>**[PRS\_E2E\_01157]**

<span id="page-50-3"></span>**[PRS\_E2E\_UC\_01158]**

<span id="page-50-1"></span>**6.4.3 Length**

element.

b. counter is incremented by more than one, but still within allowed limits (i.e.

Case 1 corresponds to the failed alive counter check, and case 2 correspond to suc-

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

dIn the E2E profiles for methods, the Data ID shall be explicitly transmitted, i.e. it shall

dIn the E2E profiles for methods, the Data IDs shall be globally unique within the network of communicating systems (made of several ECUs each sending different data).c

In case of usage of E2E supervision to protect data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is to be checked by E2E supervision using Data ID.

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

The Length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. The Length

51 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

includes user data + E2E Header (CRC + Counter + Length + DataID).

E2E profiles for methods uses a suitable CRC, to ensure a high detection rate and high

dE2E profiles for methods shall use the function defined in PXXMCALCULATE\_CRC

Note: The CRC used by E2E profiles for methods is different from the CRCs used by FlexRay, CAN and TCP/IP. It is also provided by different software modules (FlexRay, CAN and TCP/IP stack CRCs/checksums are provided by hardware support in Communication Controllers or by communication stack software, but not by CRC supervi-

dIn E2E profiles for methods, the CRC shall be calculated over the entire E2E header

The Message Type field is used to distinguish request messages from response mes-

dIn the E2E profiles for methods the Message Type field shall be explicitly transmitted,

52 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-51-0"></span>**6.4.4 CRC**

sion).

Hamming Distance.

<span id="page-51-2"></span>**[PRS\_E2E\_01159]**

<span id="page-51-3"></span>**[PRS\_E2E\_01160]**

<span id="page-51-1"></span>**6.4.5 Message Type**

<span id="page-51-4"></span>**[PRS\_E2E\_01161]**

<span id="page-51-5"></span>**[PRS\_E2E\_01162]**

<span id="page-51-6"></span>**[PRS\_E2E\_01163]**

sages in method communication.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

(excluding the CRC bytes) and over the user data.c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

i.e. it shall be the part of the transmitted E2E header.c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

dA Message Type field with a value of 0 indicates a request message.c

dA Message Type field with a value of 1 indicates a response message.c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

of the SWS CRC supervision for calculating the CRC.c

<span id="page-52-0"></span>**6.4.6 Message Result**

<span id="page-52-5"></span>**[PRS\_E2E\_01203]**

<span id="page-52-2"></span>**[PRS\_E2E\_01164]**

<span id="page-52-3"></span>**[PRS\_E2E\_01165]**

<span id="page-52-4"></span>**[PRS\_E2E\_01166]**

<span id="page-52-1"></span>**6.4.7 Source ID**

<span id="page-52-6"></span>**[PRS\_E2E\_01167]**

<span id="page-52-7"></span>**[PRS\_E2E\_UC\_01168]**

Message Type field is set to 0).c

the client which performs a method call.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

shall be the part of the transmitted E2E header.c

network of communicating systems (made of several ECUs).c

response messages in method communication.

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

i.e. it shall be the part of the transmitted E2E header.c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

The Message Result field is used to distinguish normal response messages from error

dIn the E2E profiles for methods the Message Result field shall be explicitly transmitted,

dA Message Result field with a value of 0 indicates a normal response message.c

dA Message Result field with a value of 1 indicates an error response message.c

dThe Message Result field shall be set to 0 for request messages (i.e., in case the

The unique Source IDs are to verify the identity of the source of each transmitted safety-related data element. In case of method communication, the Source ID identifies

dIn the E2E profiles for methods, the Source ID shall be explicitly transmitted, i.e. it

dIn the E2E profiles for methods, the Source IDs shall be globally unique within the

<span id="page-53-0"></span>**6.4.8 Timeout detection**

<span id="page-53-1"></span>**6.4.9 Creation of the E2E header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-53-2"></span>**6.4.9.1 E2E\_PXXmProtect()**

grams in this section.

<span id="page-53-3"></span>**[PRS\_E2E\_01169]**

[Figure](#page-54-1) [6.22.](#page-54-1)c

The previously mentioned mechanisms (CRC, Counter, Data ID, Length, Message Type, Message Result, and Source ID) enable to check the validity of received messages, when the receiver is executed independently from the data transmission, i.e. when receiver is not blocked waiting for messages, but instead if the receiver reads the currently available data (i.e. checks if new data is available). Then, by means of the

The function E2E\_PXXmProtect() performs the steps as specified by the following dia-

dThe function E2E\_PXXmProtect() shall have the overall behavior as shown in

54 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

counter, the receiver can detect loss of communication and timeouts.

E2E\_PXXmProtect(Config, State, SourceID, MessageType, MessageResult, Data, Length)

> [wrong input]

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

dThe step "Verify inputs of the protect function" in E2E\_PXXmProtect() shall behave as

55 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-54-0"></span>**[PRS\_E2E\_01170]**

shown in [Figure](#page-55-1) [6.23.](#page-55-1)c

--

 

 

> [null input]

 

E2E\_E\_INPUTERR\_NULL

Write Counter

Write Length

Verify inputs of the protect function

> [input ok]

Compute offset

(Length >= Config->MinDataLength/8) && (Length <= Config-

>MaxDataLength/8)

SourceID <= 0xFFFFFFF

(MessageType >= 0) && (MessageType <= 1)

(MessageResult >= 0) && (MessageResult <= 1)

> wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

E2E\_PXXmProtect()

[FALSE]

<span id="page-55-1"></span>null input

<span id="page-55-0"></span>**[PRS\_E2E\_01171]**

in [Figure](#page-55-2) [6.24.](#page-55-2)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmProtect()

 - -

> -

-

E2E\_PXXmSinkCheck()

<span id="page-55-2"></span>E2E\_PXXmForward()

**E2E\_PXXmSinkCheck() step "Compute offset"**

E2E\_PXXmSourceCheck ()

(Data != NULL)

(Config != NULL) && (State != NULL) &&

--

 

 

> 

 

input ok

[TRUE]

**Figure 6.23: E2E\_PXXmProtect() step "Verify inputs of the protect function"**

dThe step "Compute offset" in E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown

**Figure 6.24: E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and**

56 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Offset = Config->Offset / 8

-

 - 

 

[TRUE]

[TRUE]

[TRUE]

[TRUE]

<span id="page-56-0"></span>**[PRS\_E2E\_01172]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmProtect()

--

 

 

 

 

!"

 &  ' --

) \*

 

E2E\_PXXmForward()

   -

#! \$ 

<span id="page-56-1"></span>**[PRS\_E2E\_01173]**

<span id="page-56-2"></span>**[PRS\_E2E\_01174]**

[Figure](#page-57-2) [6.27.](#page-57-2)c

[Figure](#page-56-4) [6.26.](#page-56-4)c

&  ' --

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmProtect()

-

--

 

--

--

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

#\$% &\$ #

)

) ! \*

 

 

> 

  --

> '

<span id="page-56-4"></span>  ( --

 

 % 

<span id="page-56-3"></span>&( ' --

have as shown in [Figure](#page-56-3) [6.25.](#page-56-3)c

dThe step "Write Length" in E2E\_PXXmProtect() and E2E\_PXXmForward() shall be-

 

 

Copy parameter Length to bytestring Data in Big Endian order.

Copy parameter State->Counter to bytstring Data in Big Endian order.

&(

**Figure 6.25: E2E\_PXXmProtect() and E2E\_PXXmForward() step "Write Length"**

dThe step "Write Counter" in E2E\_PXXmProtect() shall behave as shown in

! "

) (

**Figure 6.26: E2E\_PXXmProtect() step "Write Counter"**

dThe step "Write DataID" in E2E\_PXXmProtect() shall behave as shown in

57 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

  (

Copy parameter Config->DataID to bytestring Data in Big Endian order.

Copy 28 bit SourceID to Data in Big Endian order.

E2E\_PXXmProtect()

 

\$%& '% ( \$

--

--

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmProtect()

<span id="page-57-0"></span>**[PRS\_E2E\_01175]**

<span id="page-57-1"></span>**[PRS\_E2E\_01176]**

[Figure](#page-58-2) [6.29.](#page-58-2)c

[Figure](#page-57-3) [6.28.](#page-57-3)c

--

 

 

  -

<span id="page-57-2"></span> )  \* --

 

> --

 

 

 

--

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

 

 

!"#!\$

<span id="page-57-3"></span>  --

!"#!\$ %

 

> 

)+

!" ,

-

 

 

> 

 

!" #

)  \*

)+ \*

**Figure 6.27: E2E\_PXXmProtect() step "Write DataID"**

dThe step "Write SourceID" in E2E\_PXXmProtect() shall behave as shown in

 

 

**Figure 6.28: E2E\_PXXmProtect() step "Write SourceID"**

dThe step "Write Message Type" in E2E\_PXXmProtect() shall behave as shown in

58 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

 

 

 

Copy parameter MessageType to byte string Data in Big Endian order.

Copy parameter MessageID to Data in Big Endian order.

 

E2E\_PXXmProtect()

--

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmProtect()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-58-0"></span>**[PRS\_E2E\_01177]**

<span id="page-58-1"></span>**[PRS\_E2E\_01178]**

in [Figure](#page-59-1) [6.31.](#page-59-1)c

[Figure](#page-58-3) [6.30.](#page-58-3)c

--

 

<span id="page-58-2"></span> 

--

 

 

  --

 

<span id="page-58-3"></span> !" #\$%   &  

 

 

**Figure 6.30: E2E\_PXXmProtect() step "Write Message Result"**

dThe step "Compute CRC" in E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall behave as shown

59 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

 

 

 

> 

 

 !"# \$%   &  

 

 

 

> 

 

 

> 

**Figure 6.29: E2E\_PXXmProtect() step "Write Message Type"**

dThe step "Write Message Result" in E2E\_PXXmProtect() shall behave as shown in

 

 

 

()  \* +++ () -

1 - 1

Offset + PXXMCRC\_POS + PXXMCRC\_LEN < Length

/ -

-

<span id="page-59-1"></span>**Figure 6.31: E2E\_PXXmProtect(), E2E\_PXXmForward(), E2E\_PXXmSourceCheck() and**

dThe step "Write CRC"in E2E\_PXXmProtect() and E2E\_PXXmForward() shall behave

 

 

!"

**Figure 6.32: E2E\_PXXmProtect() and E2E\_PXXmForward() step "Write CRC"**

60 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

&  '

&( '

0 -

 , 1

3)341 1 \*-

1

1,6

Copy variable CRC to bytestring Data in Big Endian order

 1

- -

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

ComputedCRC = PXXMCALCULATE\_CRC

**E2E\_PXXmSinkCheck() step "Compute CRC"**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmProtect ()

> --

 

  -

&(

#! \$ 

)\*

--

<span id="page-59-2"></span>-- -

 % 

 &  ' --

 

 

 

> 

E2E\_PXXmForward ()

[true]

ComputedCRC = PXXMCALCULATE\_CRC

E2E\_PXXmProtect()

E2E\_PXXmSinkCheck ()

E2E\_PXXmSourceCheck ()

E2E\_PXXmForward()

[false]

<span id="page-59-0"></span>**[PRS\_E2E\_01179]**

as shown in [Figure](#page-59-2) [6.32.](#page-59-2)c

> -

 

 

 

<span id="page-60-1"></span>**[PRS\_E2E\_01180]**

E2E\_PXXmProtect()

E2E\_PXXmForward()

<span id="page-60-0"></span>**6.4.9.2 E2E\_PXXmForward()**

<span id="page-60-2"></span>**[PRS\_E2E\_01181] Draft**

[Figure](#page-61-0) [6.34.](#page-61-0)c

fied by the following diagrams in this section.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

 -

 -

behave as shown in [Figure](#page-60-3) [6.33.](#page-60-3)c

dThe step "Increment Counter" in E2E\_PXXmProtect() and E2E\_PXXmForward() shall

State->Counter++

<span id="page-60-3"></span>**Figure 6.33: E2E\_PXXmProtect() and E2E\_PXXmForward() step "Increment Counter"**

The E2E\_PXXmForward() function of E2E profiles for methods is called by a SW-C to protect its application data and to forward a received E2E status for use cases like translation of signal-based to service-oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_PXXmProtect(). The function E2E\_PXXmForward() performs the steps as speci-

dThe function E2E\_PXXmForward() shall have the overall behavior as shown in

Write DataID

Protect\_Write Message Type

Protect\_Write SourceID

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

62 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Protect\_Write CRC

Protect\_Compute CRC

Protect\_Write Message Result

return E2E\_E\_INPUTERR\_WRONG

<span id="page-61-0"></span>E2E\_E\_INPUTERR\_NULL

Following steps are described in section [6.4.9.1](#page-53-2)

• "Write Length" see [\[PRS\\_E2E\\_01172\]](#page-56-0)

• "Compute offset" see [\[PRS\\_E2E\\_01171\]](#page-55-0)

• "Write SourceID" see [\[PRS\\_E2E\\_01175\]](#page-57-0)

• "Compute CRC" see [\[PRS\\_E2E\\_01178\]](#page-58-1)

• "Increment Counter" see [\[PRS\\_E2E\\_01180\]](#page-60-1)

• "Write CRC" see [\[PRS\\_E2E\\_01179\]](#page-59-0)

• "Write Message Type" see [\[PRS\\_E2E\\_01176\]](#page-57-1)

• "Write Message Result" see [\[PRS\\_E2E\\_01177\]](#page-58-0)

return

<span id="page-62-0"></span>**[PRS\_E2E\_01182] Draft**

as shown in [Figure](#page-62-2) [6.35.](#page-62-2)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmForward()

<span id="page-62-2"></span>null input

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-62-1"></span>**[PRS\_E2E\_01183] Draft**

[Figure](#page-63-1) [6.36.](#page-63-1)c

[FALSE]

dThe step "Verify inputs of the forward function" in E2E\_PXXmForward() shall behave

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

[TRUE]

[TRUE]

[TRUE]

[TRUE]

--

 

 

> 

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8) && ForwardStatus != E2E\_P\_NONEWDATA

> SourceID <= 0xFFFFFFF

> > (MessageType >= 0) && (MessageType <= 1)

(MessageResult >= 0) && (MessageResult <= 1)

**Figure 6.35: E2E\_PXXmForward() step "Verify inputs of the forward function"**

dThe step "Write Counter" in E2E\_PXXmForward() shall behave as shown in

63 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

input ok

[TRUE]

wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

else

Copy State->Counter to Data in Big Endian order.

State->Counter = State- >Counter + Config- >MaxDeltaCounter

[TRUE]

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

if ForwardStatus == E2E\_P\_REPEATED

" " #"! \$"-

! " \$"-

- 

" & '

<sup>+</sup> '

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

\*) # ( "! \$"" -


, + '

<span id="page-63-0"></span>**[PRS\_E2E\_01184] Draft**

[Figure](#page-64-3) [6.37.](#page-64-3)c

 ! -

%" ! !-

E2E\_PXXmForward()

State->Counter - -

[TRUE]



 ()

+ '

<span id="page-63-1"></span>

 - .


, " --

**Figure 6.36: E2E\_PXXmForward() step "Write Counter"**

dThe step "Write DataID" in E2E\_PXXmForward() shall behave as shown in

64 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[FALSE]

-

Copy parameter Config- >DataID to bytestring Data in Big Endian order.

if ForwardStatus == E2E\_P\_ERROR

 

 

 

 

E2E\_PXXmForward()

 

!"# \$ %

--

--

<span id="page-64-0"></span>**6.4.10 Evaluation of the E2E Header**

<span id="page-64-1"></span>**6.4.10.1 E2E\_PXXmSourceCheck()**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

havior as shown in [Figure](#page-65-1) [6.38.](#page-65-1)c

<span id="page-64-2"></span>**[PRS\_E2E\_01185]**

E2E\_PXXmSinkCheck() for the server side.

specified by the following diagrams in this section.

 

> <span id="page-64-3"></span>  --

 

[TRUE] [FALSE]

**Figure 6.37: E2E\_PXXmForward() step "Write DataID"**

There are two check functions: E2E\_PXXmSourceCheck() for the client side and

The function E2E\_PXXmSourceCheck() for the client side performs the actions as

d"The function E2E\_PXXmSourceCheck() for the client side shall have the overall be-

65 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

-- 

 

 

Copy parameter Config->DataID + 1 to bytestring Data in Big Endian order.

E2E\_PXXmSourceCheck(Config, State, SourceID, MessageType, MessageResult,

> [wrong input]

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

dThe step "Verify inputs of the function" in E2E\_PXXmSourceCheck() shall behave as

66 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-65-0"></span>**[PRS\_E2E\_01186]**

shown in [Figure](#page-66-1) [6.39.](#page-66-1)c

--

 

 

> 

> > [null input]

[FALSE]

<span id="page-65-1"></span>E2E\_E\_INPUTERR\_NULL

return

E2E\_E\_INPUTERR\_WRONG

Read Length

Compute offset

[TRUE]

Verify inputs of the check function

> [input ok]

Read Counter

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

- - 

- -

NewDataAvailable = FALSE

[TRUE]

 

&''&  - - -

> 

( - 

 

> - -

-- 

 

  -

!

 "#  \$%

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

shall behave as shown in [Figure](#page-67-2) [6.40.](#page-67-2)c

[FALSE]

 

 

- -

 -

 

 

 

 -

 

 - 

 - -

 

(Config != NULL) && (State !=

wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

[FALSE]

input ok

**Figure 6.39: E2E\_PXXmSourceCheck() step "Verify inputs of the check function"**

dThe step "Read Length" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck()

67 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

E2E\_PXXmSourceCheck ()

[FALSE]

<span id="page-66-1"></span>null input

<span id="page-66-0"></span>**[PRS\_E2E\_01187]**

Copy length value from bytestring Data to local variable ReceivedLength in Big Endian order.

---- 

E2E\_PXXmSourceCheck

E2E\_PXXmSinkCheck()

 - - -! "
-

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

shall behave as shown in [Figure](#page-67-3) [6.41.](#page-67-3)c

E2E\_PXXmSourceCheck

E2E\_PXXmSinkCheck()

<span id="page-67-3"></span>--

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

shall behave as shown in [Figure](#page-68-2) [6.42.](#page-68-2)c

<span id="page-67-1"></span>**[PRS\_E2E\_01189]**

() -

  --

&\$ # ' 

 ) ( --

-

 

 

! " #\$%

  ( --

! \* +

)

**Figure 6.41: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Counter"**

dThe step "Read DataID" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck()

68 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

 

<span id="page-67-0"></span>**[PRS\_E2E\_01188]**

 - 

() ++

-\$-" "- -#-

--

&(

<span id="page-67-2"></span>) \*

 #"\$ %\$ \$ &##-

#\$" \$-

 -

\$ %"\$#-

\$ %"\$#-

\$ &##-

-

'

**Figure 6.40: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Length"**

dThe step "Read Counter" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck()

 

 

 

Copy counter from bytstring Data to local variable ReceivedCounter in Big Endian order.

  (

' &( '

Copy DataID from bytestring Data to local variable ReceivedDataID in Big Endian order.

Copy MessageID from bytestring Data to output argument SourceID in Big Endian order.

% 

E2E\_PXXmSourceCheck

E2E\_PXXmSinkCheck()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmSourceCheck

() -

-

 

--

<span id="page-68-3"></span> 

 

 

 

 

 

E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-69-2) [6.44.](#page-69-2)c

 !  " --

 !  " --

#\$\$%&#'!\$ " (

#\$\$%&#'!\$

#\$\$%&#'!\$ **Figure 6.43: E2E\_PXXmSourceCheck() step "Read SourceID"**

dThe step "Read Message Type" in E2E\_PXXmSourceCheck() and

69 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

 

 

<span id="page-68-0"></span>**[PRS\_E2E\_01190]**

<span id="page-68-1"></span>**[PRS\_E2E\_01191]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[Figure](#page-68-3) [6.43.](#page-68-3)c

() -

-

 

 

  -

!" 
# \$

<span id="page-68-2"></span>& --

-

 

%' & --

( )

 %  & --

**Figure 6.42: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read DataID"**

dThe step "Read SourceID" in E2E\_PXXmSourceCheck() shall behave as shown in

 

 

 

!  "

 

%'

 

 

 

 

 

 

Copy the 2 bit message type from bytestring Data to local variable ReceivedMessageType.

Copy the 2 bit message result from bytestring Data to local variable ReceivedMessageResult.

 

 

 

 

 

**Figure 6.44: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Message**

dThe step "Read Message Result" in E2E\_PXXmSourceCheck() and

 

 

 

E2E\_PXXmSourceCheck ()

E2E\_PXXmSinkCheck ()

**Type"**

**sult"**

<span id="page-69-1"></span>**[PRS\_E2E\_01193]**

<span id="page-69-0"></span>**[PRS\_E2E\_01192]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_PXXmSourceCheck ()

E2E\_PXXmSinkCheck()

 

!

 

  --

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

shall behave as shown in [Figure](#page-70-1) [6.46.](#page-70-1)c

" 

<span id="page-69-3"></span>##

-- 

 

 

 

! " 

E2E\_PXXmSinkCheck() shall behave as shown in [Figure](#page-69-3) [6.45.](#page-69-3)c

-- 

 

 

 

 

 

**Figure 6.45: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read Message Re-**

dThe step "Read CRC" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck()

70 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

  --

 #!

 

 

<span id="page-69-2"></span>

Copy CRC from bytestring Data to local variable ReceivedCRC in Big Endian order.

E2E\_PXXmSourceCheck ()

E2E\_PXXmSinkCheck ()

  --

> \$& % --

"  # 

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-70-1"></span>--

<span id="page-70-0"></span>**[PRS\_E2E\_01194]**

[Figure](#page-71-0) [6.47.](#page-71-0)c

--

 

 

!

' (

 

 \$  % --

 

 

 

 

 

 

\$&

**Figure 6.46: E2E\_PXXmSourceCheck()/E2E\_PXXmSinkCheck() step "Read CRC"**

dThe step "Do Checks" in E2E\_PXXmSourceCheck() shall behave as shown in

71 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

\$  %

ReceivedCRC == ComputedCRC

NewDataAvailable ==

>DataID

TRUE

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

[TRUE]

[TRUE]

[TRUE]

State->Status = E2E\_PXXMSTATUS\_OK

[TRUE]

[FALSE]

[FALSE]

[FALSE]

State->Counter = ReceivedCounter

DeltaCounter > 0

DeltaCounter == 1

State->Status = E2E\_PXXMSTATUS\_ERROR

[FALSE]

[FALSE]

[FALSE]

E2E\_PXXmSourceCheck ()

State->Status = E2E\_PXXMSTATUS\_NONEWDATA

[FALSE]

[FALSE]

State->Status = E2E\_PXXMSTATUS\_REPEATED

--

[TRUE] [FALSE]

 

 

 

 

 

 

State->Status = E2E\_PXXMSTATUS\_OKSOMELOST

<span id="page-71-0"></span>**Figure 6.47: E2E\_PXXmSourceCheck() step "Do Checks"**

72 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->Status = E2E\_PXXMSTATUS\_WRONGSEQUENCE

[FALSE]

<span id="page-72-0"></span>**6.4.10.2 E2E\_PXXmSinkCheck()**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

ior as shown in [Figure](#page-73-0) [6.48.](#page-73-0)c

<span id="page-72-1"></span>**[PRS\_E2E\_01195]**

ified by the following diagrams in this section.

The function E2E\_PXXmSinkCheck() for the server side performs the actions as spec-

dThe function E2E\_PXXmSinkCheck() for the server side shall have the overall behav-

Verify inputs of the check function

> [input ok]

> > NewDataAvailable ==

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

Following steps are the same as for the client side and thus already described previ-

74 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

• "Read Length" see [\[PRS\\_E2E\\_01187\]](#page-66-0)

• "Read Counter" see [\[PRS\\_E2E\\_01188\]](#page-67-0)

• "Read DataID" see [\[PRS\\_E2E\\_01189\]](#page-67-1)

ously

--

 

 

> 

> > <span id="page-73-0"></span>E2E\_E\_INPUTERR\_NULL

[null input] Read Length

Compute offset

[TRUE]

[FALSE]

Read Counter

• "Read Message Type" see [\[PRS\\_E2E\\_01191\]](#page-68-1)

• "Read Message Result" see [\[PRS\\_E2E\\_01192\]](#page-69-0)

dThe step "Verify inputs of the check function" in E2E\_PXXmSinkCheck() shall behave

75 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

• "Increment Counter" see [\[PRS\\_E2E\\_01180\]](#page-60-1)

• "Read CRC" see [\[PRS\\_E2E\\_01193\]](#page-69-1)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-74-0"></span>**[PRS\_E2E\_01196]**

as shown in [Figure](#page-75-1) [6.49.](#page-75-1)c

(Data != NULL && Length != 0) || (Data == NULL &&

(Length >= Config->MinDataLength/8) && (Length <= Config->MaxDataLength/8)

(MessageType >= 0) && (MessageType <=

(MessageResult >= 0) && (MessageResult <=

1)

[TRUE]

[TRUE]

1)

 

Length == 0)

NULL)

Data != NULL

- - 

- -

NewDataAvailable = FALSE

[TRUE]

[TRUE]

 

&''&  - - -

( - 

 

> - -

-- 

 

  -

!

 "#  \$%

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[FALSE]

 

 

- -

 -

 

 

 

 -

 

 - 

 - -

 

(Config != NULL) && (State !=

wrong input

[FALSE]

[FALSE]

[FALSE]

[FALSE]

input ok

**Figure 6.49: E2E\_PXXmSinkCheck() step 'Verify inputs of the check function"**

dThe step "Read SourceID" in E2E\_PXXmSinkCheck() shall behave as shown in

76 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

[TRUE]

E2E\_PXXmSinkCheck ()

[FALSE]

<span id="page-75-1"></span>null input

<span id="page-75-0"></span>**[PRS\_E2E\_01197]**

[Figure](#page-76-1) [6.50.](#page-76-1)c

Copy MessageID from bytestring Data to local variable ReceivedSourceID in Big Endian order.

-- 

E2E\_PXXmSinkCheck ()

 

!  " --

 

!  " --

(

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-76-0"></span>**[PRS\_E2E\_01198]**

[Figure](#page-77-0) [6.51.](#page-77-0)c

 

#\$\$%&#'!\$

<span id="page-76-1"></span>#\$\$%&#'!\$

 

 

 

 

 

 

 !  " --

**Figure 6.50: E2E\_PXXmSinkCheck() step "Read SourceID"**

dThe step "Do Checks" in E2E\_PXXmSinkCheck() shall behave as shown in

77 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

#\$\$%&#'!\$ "

 

ReceivedCRC == ComputedCRC

NewDataAvailable ==

>DataID

[TRUE]

[TRUE]

[TRUE]

[TRUE]

TRUE

\$ #-!

 \$!\$ - #-!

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

[TRUE]

[TRUE]

[FALSE]

State->Status = E2E\_PXXMSTATUS\_OK

[TRUE]

State->Counter = ReceivedCounter

DeltaCounter > 0

DeltaCounter == 1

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

&& \$ !- -' -

%

 -\$

State->Status = E2E\_PXXMSTATUS\_OKSOMELOST

<span id="page-77-0"></span>**Figure 6.51: E2E\_PXXmSinkCheck() step "Do Checks"**

78 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[FALSE]

[FALSE]

State->Status = E2E\_PXXMSTATUS\_WRONGSEQUENCE

next Data. The initial value is 0, which means that in the first cycle, counter is 0. Each time E2E\_PXXmProtect() is called, it increments the counter up to its maximum value (0xFF'FF for a 16 bit counter, 0xFF'FF'FF'FF for a 32 bit counter, 0xFF'FF'FF'FF' FF'FF'FF'FF for a 64 bit counter). After the maximum value is reached, the next value is 0x0. The overflow is not reported to the caller.

cycle, determined by the Check function.

<span id="page-78-0"></span>**6.4.11 Profile Data Types**

<span id="page-78-5"></span>**[PRS\_E2E\_01199]**

d

c

d

<span id="page-78-6"></span>**[PRS\_E2E\_01200]**

<span id="page-78-1"></span>**6.4.11.1 Profile XXm Protect State Type**

dThe E2E\_PXXmProtect() and E2E\_PXXmForward() functions' "state" shall have the

Counter Unsigned Integer Counter to be used for protecting the

dThe E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() functions' "state" shall

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

79 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-78-2"></span>**6.4.11.2 Profile XXm Check State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

have the members defined in [\[PRS\\_E2E\\_00863\]](#page-78-4).c

<span id="page-78-4"></span>**[PRS\_E2E\_00863] E2E Profile XXm Check State Type**

**Name Type Description**

members defined in [\[PRS\\_E2E\\_00862\]](#page-78-3).c

<span id="page-78-3"></span>**[PRS\_E2E\_00862] E2E Profile XXm Protect State Type**

**Name Type Description**

c

d

c

<span id="page-79-2"></span>**[PRS\_E2E\_01201]**

[\[PRS\\_E2E\\_00864\]](#page-79-1)).c

<span id="page-79-0"></span>**6.4.11.3 Profile XXm Check Status Enumeration**

dThe step "Do Checks" in E2E\_PXXmSourceCheck() and E2E\_PXXmSinkCheck() shall set State->Status to one of the following enumeration values (see

**Type**

E2E\_PXXMSTATUS\_OK OK The checks of the Data in this cycle

E2E\_PXXMSTATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_PXXMSTATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_PXXMSTATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_PXXMSTATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_PXXMSTATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

80 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Description**

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_PXXMSTATUS\_REPEATED.

wrong CRC, wrong Length, wrong Op-

were successful (including counter check, which was incremented within the allowed

successful, except for a counter jump, which changed more than the allowed

successful, except for the repetition.

which was incremented by 1).

tions, wrong Data ID).

configured delta).

delta

<span id="page-79-1"></span>**[PRS\_E2E\_00864] E2E Profile XXm Check Status Enumeration**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name State**

<span id="page-80-0"></span>**6.5 Specification of E2E Profile 1**

[RS\\_E2E\\_08548](#page-24-5)

[RS\\_E2E\\_08548](#page-24-5)

Projects shall use Profile 11.

ID, CRC (see [\[PRS\\_E2E\\_00865\]](#page-80-2)).c

<span id="page-80-2"></span>**[PRS\_E2E\_00865] E2E Profile 1 mechanisms**

**Mechanism Description**

<span id="page-80-1"></span>**[PRS\_E2E\_00218]**

d

Profile 1 is a Legacy Profile and is only maintained for compatibility reasons. New

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3) [RS\\_E2E\\_08543,](#page-24-0)

dProfile 1 shall provide the following mechanisms: Counter, Timeout monitoring, Data

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3) [RS\\_E2E\\_08543,](#page-24-0)

Counter 4bit (explicitly sent) representing numbers from 0 to 14 in-

Timeout monitoring Timeout is determined by E2E Supervision by means

.

81 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P01CheckStatusType. Data ID 16 bit, unique number, included in the CRC calculation.

mission). For dataIdMode equal to 3:

computing the CRC over Data.

file 1, evaluating the same 4 bits.

[RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3) [RS\\_E2E\\_08547,](#page-24-4)

[RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3) [RS\\_E2E\\_08547,](#page-24-4)

cremented on every send request. Both Alive Counter and Sequence Counter mechanisms are provided by E2E Pro-

of evaluation of the Counter, by a nonblocking read at the receiver. Timeout is reported by E2E Supervision to the caller by means of the status flags in

For dataIdMode equal to 0, 1 or 2, the Data ID is not transmitted, but included in the CRC computation (implicit trans-

is 0x0), as the DataID is limited to 12 bits,

• the high nibble of high byte of DataID is not used (it

• the low nibble of high byte of DataID is transmitted explicitly and covered by CRC calculation when

• the low byte is not transmitted, but it is included in the CRC computation as the first value (implicit transmission, like for dataIDMode equal to 0, 1 or 2)

CRC CRC-8-SAE J1850 - 0x1D (x8 + x4 + x3 + x2 + 1), but with

value and XOR value.

Counter Repetition, Loss, insertion, incorrect sequence, blocking

Loss, delay, blocking

**Table 6.3: Detectable communication faults using Profile 1**

In the E2E Profile 1, the layout is in general free to be defined by the user, as long as

• signals that have length < 8 bits should be allocated to one byte of an I-PDU, i.e.

• signals that have length >= 8 bits should start or finish at the byte limit of a mes-

However, predefined E2E Profile 1 variants define specific data layouts regarding the

82 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-81-1"></span>Implementation by sender and receiver, which are using E2E-Supervision

Data ID + CRC Masquerade and incorrect addressing, insertion

The E2E mechanisms can detect the following faults or effects of faults:

**E2E Mechanism Detected communication faults**

CRC Corruption, Asymmetric information [2](#page-81-2)

the basic limitations of signal alignment are followed:

they should not span over two bytes.

protocol data fields, see subsection 6.3.6.

<span id="page-81-2"></span>for a set of data protected by same CRC

Transmission on a regular basis and timeout monitoring using

E2E-Supervision [1](#page-81-1)

<span id="page-81-0"></span>**6.5.1 Header Layout**

sage.

1

2

c

value are 0x00).

different start and XOR values (both start value and XOR

This CRC is provided by CRC Supervision. Starting with AUTOSAR R4.0, the SAE8 CRC function of the CRC Supervision uses 0xFF as start value and XOR value. To compensate a different behavior of the CRC Supervision, the E2E Supervision applies additional XOR 0xFF operations starting with R4.0, to come up with 0x00 as start

Note: This CRC polynomial is different from the CRC-

polynomials used by FlexRay, CAN and LIN.

In E2E Profile 1, the counter is initialized, incremented, reset and checked by E2E

dIn E2E Profile 1, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request (from sender SW-C). When the counter reaches the value 14 (0xE), then it shall restart with 0 for the next send request (i.e. value 0xF shall be

dIn E2E Profile 1, on the receiver side, by evaluating the counter of received data against the counter of previously received data, the following shall be detected by the E2E Supervision: (1) no new data has arrived since last invocation of E2E Supervision check function, (2) no new data has arrived since receiver start, (3) the data is repeated (4) counter is incremented by one (i.e. no data lost), (5) counter is incremented more than by one, but still within allowed limits (i.e. some data lost), (6) counter is

Case 3 corresponds to the failed alive counter check, and case 6 correspond to failed

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are used to verify the identity of each transmitted safety-related

dThere shall be following four inclusion modes for the two-byte Data ID into the calcu-

83 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

skipped). All these actions shall be executed by E2E Supervision.

incremented more than allowed (i.e. too many data lost).

<span id="page-82-0"></span>**6.5.1.1 Counter**

<span id="page-82-2"></span>**[PRS\_E2E\_00075]**

<span id="page-82-3"></span>**[PRS\_E2E\_00076]**

sequence counter check.

<span id="page-82-1"></span>**6.5.1.2 Data ID**

<span id="page-82-4"></span>**[PRS\_E2E\_00163]**

lation of the one-byte CRC:

data element.

following document sections.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

profile.

c

c

1. E2E\_P01\_DATAID\_BOTH: both two bytes (double ID configuration) are included in the CRC, first low byte and then high byte (see variant 1A -

2. E2E\_P01\_DATAID\_ALT: depending on parity of the counter (alternating ID configuration) the high and the low byte is included (see variant 1B - PRS\_E2EProtocol\_00228). For even counter values the low byte is included and

3. E2E\_P01\_DATAID\_LOW: only the low byte is included and high byte is never used. This equals to the situation if the Data IDs (in a given application) are only

• the high nibble of high byte of DataID is not used (it is 0x0), as the DataID is

• the low nibble of high byte of DataID is transmitted explicitly and covered by

• the low byte is not transmitted, but it is included in the CRC computation as start value (implicit transmission, like for the inclusion modes \_BOTH, \_ALT

dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_BOTH or

dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_LOW, the

The above requirement means that when high byte of Data ID is unused, it is set to

dIn E2E Profile 1, with E2E\_P01DataIDMode equal to E2E\_P01\_DATAID\_NIBBLE, the

84 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P01\_DATAID\_ALT the length of the Data ID shall be 16 bits (i.e. 2 byte).c

CRC calculation when computing the CRC over Data.

PRS\_E2EProtocol\_00227) or

4. E2E\_P01\_DATAID\_NIBBLE:

limited to 12 bits,

and \_LOW)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

high nibble of the high byte shall be 0x0.c

high byte of Data ID shall be set to 0x00.c

<span id="page-83-0"></span>**[PRS\_E2E\_00085]**

<span id="page-83-1"></span>**[PRS\_E2E\_00169]**

<span id="page-83-2"></span>**[PRS\_E2E\_00306]**

8 bits.

c

0x00.

for odd counter values the high byte is included.

The above requirement means that the address space with

In case of usage of E2E Supervision for protecting data elements, due to multiplicity of communication (1:1 or 1:N), a receiver of a data element receives it only from one sender. In case of usage of E2E Supervision for protecting messages, because each message has a unique Data ID, the receiver COM of a message receives it only from one sender COM. As a result (regardless if the protection is at data element level or at messages), the receiver expects data with only one Data ID. The receiver uses the expected Data ID to calculate the CRC. If CRC matches, it means that the Data ID

E2E Profile 1 uses CRC-8-SAE J1850, but using different start and XOR values. This checksum is already provided by AUTOSAR CRC Supervision, which typically is quite

dE2E Profile 1 shall use the polynomial of CRC-8-SAE J1850, i.e. the polynomial 0x1D

Note: To calculate a CRC with CRCLib function Crc\_CalculateCRC8() with start value = 0x00 this function must be called with third parameter (Crc\_StartValue8) equal to the complement of the intended start value. For start value = 0x00 this parameter must be

See also table 6.1 (E2E Profile 1 mechanisms) and figure 6.7 (Subdiagram 'getDataID-

For details of CRC calculation, the usage of start values and XOR values see also

dE2E Profile 1 shall use the Crc\_CalculateCRC8 () function of the SWS CRC Supervi-

Note: The CRC used by E2E Profile 1 is different than the CRCs used by FlexRay and CAN and is provided by different software modules (FlexRay and CAN CRCs are provided by hardware support in Communication Controllers, not by CRC Supervision).

85 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

(x8 + x4 + x3 + x2 + 1), but with start value and XOR value equal to 0x00.c

used by the sender and expected Data ID used by the receiver are the same.

E2E\_P01\_DATAID\_NIBBLE is limited to 12 bits.

<span id="page-84-0"></span>**6.5.1.3 CRC calculation**

<span id="page-84-2"></span>**[PRS\_E2E\_00070]**

equal to 0xFF.

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-84-1"></span>**[PRS\_E2E\_00190]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

sion for calculating CRC checksums.c

efficient and may use hardware support.

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08533](#page-21-3)

CRC', used by E2E\_P01Protect() and E2E\_P01Check() ).

The CRC calculation is illustrated by the following two examples.

Figures 6.2 and 6.3 show how the CRC for signal based communication would be

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

**Figure 6.52: E2E Profile 1 variant 1A CRC calculation example**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

**Figure 6.53: E2E Profile 1 variant 1C CRC calculation example**

86 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

The Data ID can be encoded in CRC in different ways, see [\[PRS\\_E2E\\_00163\]](#page-82-4).

1. CRC is the 0th byte in the message (i.e. starts with bit offset 0)

4. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_NIBBLE

calculated. Figure 6.2 uses the following configuration

3. E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH

4. unusedBitPattern = 0xFF.

Figure 6.3 uses the following configuration

offset 12)

<span id="page-85-0"></span>**[PRS\_E2E\_00082]**

*Upstream requirements:* [RS\\_E2E\\_08531](#page-21-0)

dIn E2E Profile 1, the CRC is calculated over:

5. unusedBitPattern = 0xFF.

1. CRC is the 0th byte in message (i.e. starts with bit offset 0)

1. First over the one or two bytes of the Data ID (depending on Data ID configura-

2. then over all transmitted bytes of a safety-related complex data element/signal

dIf DataIDMode is set to E2E\_P01\_DATAID\_NIBBLE, the CRC calculation shall be done by first calculating over the low byte of the Data ID, then a zero-byte (0x00), and

2. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

5. increment the Counter (which will be used in the next invocation of

87 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P01Protect()),as specified by [Figure](#page-87-1) [6.54](#page-87-1) and [Figure](#page-88-0) [6.55](#page-88-0)

tion), and

<span id="page-86-3"></span>**[PRS\_E2E\_00640]**

then the user data.c

c

group (except the CRC byte).

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-86-0"></span>**6.5.2 Creation of E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1) dThe function E2E\_P01Protect() shall:

1. write the Counter in Data,

3. compute the CRC

4. write CRC in Data

c

<span id="page-86-1"></span>**6.5.2.1 E2E\_P01Protect**

<span id="page-86-2"></span>**[PRS\_E2E\_00195]**

E2E\_P01Protect(Config, State,

[TRUE] [FALSE]

== 0

Config->CounterOffset % 8

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

[FALSE]

Config->DataIDNibbleOffset %

8 == 0

[TRUE] [FALSE]

[TRUE]

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0x0F) | ((State- >Counter<<4) & 0xF0)

\*(Data+(Config->CRCOffset/8)) = CRC

CRC = Calculate CRC over Data

( State->Counter ++ ) % 15 "-

! -

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0x0F) | ((Config->DataID>>4) & 0xF0)

> -

> > -#& '

%

 

-

 #\$

<span id="page-87-1"></span>return

**Figure 6.54: E2E\_P01Protect()**

The diagram of the function E2E\_P01Protect() (see above chapter), E2E\_P01Forward() and E2E\_P01Check() (see below chapters) have a sub-diagram

88 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Data)

\*(Data+(Config->CounterOffset/8)) = (\*(Data +(Config->CounterOffset/8)) & 0xF0) | (State- >Counter & 0x0F)

 

\*(Data+(Config->DataIDNibbleOffset/8)) = (\* (Data+(Config->DataIDNibbleOffset/8)) & 0xF0) | ((Config->DataID>>8) & 0x0F)

-

-

 - 

 -

<span id="page-87-0"></span>**6.5.2.2 Calculate CRC**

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

<span id="page-88-0"></span>**Figure 6.55: Subdiagram "Calculate CRC over Data ID and Data", used by**

The diagram of the function "Calculate CRC over Data ID and Data" has a sub-diagram

89 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

specifying the calculation of DataID CRC, which is shown by [Figure](#page-89-0) [6.56.](#page-89-0)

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

**Figure 6.56: Subdiagram "getDataIDCRC", used by E2E\_P01Protect() and**

It is important to note that the function Crc\_CalculateCRC8 of CRC Supervision / CRC routines have changed is functionality since R4.0, i.e. it is different in R3.2 and >=R4.0:

2. The function has different start value and different XOR values (changed from

To have the same results of the functions E2E\_P01Protect() and E2E\_P0-2-1Check() in >=R4.0 and R3.2, while using differently functioning CRC Supervision, E2E "compensates" different behavior of the CRC Supervision. This results with different invocation of the CRC Supervision by E2E Supervision [Figure](#page-88-0) [6.55](#page-88-0) in >=R4.0 and R3.2.

90 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

 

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

This means [Figure](#page-88-0) [6.55](#page-88-0) is different in >=R4.0 and R3.2.

<span id="page-89-0"></span>() %&%%\$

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

<span id="page-90-0"></span>**6.5.2.3 E2E\_P01Forward**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

4. compute the CRC over DataID and Data

1. decrement the Counter

2. write Counter in Data

5. write CRC in Data

1. write the Counter in Data

4. write CRC in Data

<span id="page-90-3"></span>**[PRS\_E2E\_00610]**

c

:

c

current value of the IN parameter ForwardStatus.c

3. compute the CRC over DataID and Data

dThe function E2E\_P01Forward() shall calculate the e2e header data based on the

The E2E\_P01Forward() has additional requirements to the E2E\_P01Protect() since it

2. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

5. increment the Counter (which will be used in the next invocation of

dIf ForwardStatus equals to E2E\_P\_REPEATED the function E2E\_P01Forward() shall

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

91 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P01Forward()), as specified by [Figure](#page-92-0) [6.57](#page-92-0) and [Figure](#page-88-0) [6.55](#page-88-0)

dIf ForwardStatus equals to E2E\_P\_OK the function E2E\_P01Forward() shall:

E2E\_P01Forward()), as specified by [Figure](#page-92-0) [6.57](#page-92-0) and [Figure](#page-88-0) [6.55](#page-88-0)

shall be used to reconstruct an E2E-State on an outgoing message.

<span id="page-90-1"></span>**[PRS\_E2E\_00608]**

<span id="page-90-2"></span>**[PRS\_E2E\_00609]**

<span id="page-91-0"></span>**[PRS\_E2E\_00611]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

2. write the Counter in Data

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

5. write CRC in Data

<span id="page-91-1"></span>**[PRS\_E2E\_00612]**

1. DataID = DataID+1

5. write CRC in Data

2. write the Counter in Data

4. compute the CRC over DataID and Data

DataID + 1:

c

c

dIf ForwardStatus equals to E2E\_P\_WRONGSEQUENCE the function

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

dIf ForwardStatus equals to E2E\_P\_ERROR the function E2E\_P01Forward() shall use

3. write DataID nibble in Data, if E2E\_P01\_DATAID\_NIBBLE configuration is used

6. increment the Counter (which will be used in the next invocation of

92 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P01Forward()), as specified by [Figure](#page-92-0) [6.57](#page-92-0) and [Figure](#page-88-0) [6.55](#page-88-0)

E2E\_P01Forward()), as specified by [Figure](#page-92-0) [6.57](#page-92-0) and [Figure](#page-88-0) [6.55](#page-88-0)

E2E\_P01Forward() shall use counter + MaxDeltaCounterInit :

1. calculate Counter = Counter + MaxDeltaCounterInit

4. compute the CRC over DataID and Data

[FALSE]

E2E\_P01Forward(Config, State, Data,

DataID = Config->DataID

[FALSE]

[TRUE]

[TRUE]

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

<span id="page-92-0"></span>return

**Figure 6.57: E2E\_P01Forward()**

93 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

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

<span id="page-93-0"></span>**6.5.3 Evaluation of E2E- Header**

dThe function E2E\_P01Check shall

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08530](#page-21-2)

value (for E2E\_P01\_DATAID\_NIBBLE configuration only)

2. Check the Data ID nibble, i.e. compare the expected value with the received

4. determine the check Status,as specified by [Figure](#page-94-0) [6.58](#page-94-0) and [Figure](#page-88-0) [6.55.](#page-88-0)

94 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-93-1"></span>**6.5.3.1 E2E\_P01Check**

<span id="page-93-2"></span>**[PRS\_E2E\_00196]**

1. Check the CRC

3. Check the Counter,

c

!  "

E2E\_P01Check(Config, State,

State->MaxDeltaCounter = min (State->MaxDeltaCounter ++, 14)

[TRUE]

State->WaitForFirstData= FALSE

[TRUE]

[TRUE] [FALSE]

 -

[TRUE] [FALSE]

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

State->LastValidCounter = ReceivedCounter

State->Status= E2E\_P01STATUS\_INTIAL

<span id="page-94-0"></span>return

**Figure 6.58: E2E\_P01Check()**

The diagram of the function E2E\_P01Check() has a sub-diagram E2E\_P01\_CRCAndDataIDNibble specifying the calculation of CRC and comparing it with the received CRC, which is shown by [Figure](#page-88-0) [6.55.](#page-88-0) The subroutines of

95 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->Status= E2E\_P01STATUS\_WRONGCRC

[Figure](#page-95-0) [6.59](#page-95-0) are described in [Figure](#page-88-0) [6.55](#page-88-0) and [Figure](#page-89-0) [6.56](#page-89-0)

State->Status = E2E\_P01STATUS\_NONEWDATA

E2E\_P01\_process\_NoNewOrRepeatedDataCounter

-

 
-

-

-

ReceivedCounter = \*(Data+(Config->CounterOffset/8)) & 0x0F

dataValid == TRUE

" -

dataValid = E2E\_P01\_CRCAndDataIDNibble

[FALSE]

-

TRUE

== 0

State->NewDataAvailable ==

-

# \$ % &

Config->CounterOffset % 8

[FALSE]

ReceivedCounter <15

State->WaitForFirstData == TRUE

ReceivedCounter = (\*(Data+(Config->CounterOffset/8)) >> 4) & 0x0F

return

% ' !
( ( 

"

-

-

-

E2E\_E\_INPUTERR\_WRONG

--

E2E\_P01\_process\_counter

Data)

[TRUE]

[FALSE]

ReceivedCRC = \*(Data+(Config- >CRCOffset/8))

[TRUE]

[TRUE]

[TRUE]

the different counter states, which is shown in [Figure](#page-96-0) [6.60.](#page-96-0)

CalculatedCRC = E2E\_P01\_Calculate CRC over DataId and Data

ReceivedDataIDNibble = (\*(Data+(Config->DataIDNibbleOffset/8))) & 0x0F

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

 

<span id="page-95-0"></span>return TRUE return FALSE

DataIDNibble

return

**Figure 6.59: E2E Profile Check step "E2E\_P01\_CRCAndDataIDNibble"**

The diagram of the function E2E\_P01Check() has a sub-diagram E2E\_P01\_process\_NoNewOrRepeatedDataCounter specifying the evaluation of

96 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Config->DataIDMode == E2E\_P01\_DATAID\_NIBBLE

[FALSE]

Config->DataIDNibbleOffset % 8 == 0

[FALSE]

ReceivedDataIDNibble = (\*(Data+(Config->DataIDNibbleOffset/8)) >> 4) & 0x0F

ReceivedCRC == CalculatedRCR && ReceivedDataIDNibble ==

[FALSE]

> DeltaCounter = 15 + ReceivedCounter - State- >LastValidCounter

E2E\_P01\_handle\_ok\_and\_okSomeLost

ReceivedCounter >= State- >LastValidCounter

DeltaCounter > State- >MaxDeltaCounter

E2E\_P01STATUS\_WRONGSEQUENCE

return returnvalue

<span id="page-96-0"></span>**Figure 6.60: E2E Profile Check step "E2E\_P01\_process\_counter"**

The diagram of the function E2E\_P01Check() and "E2E\_P01\_process\_counter" have a sub-diagram E2E\_P01\_process\_NoNewOrRepeatedDataCounter specifying the handling of receiving a repeated message and receiving no message, which is shown in

97 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P01\_handle\_wrongSequence returnvalue =

DeltaCounter = ReceivedCounter - State- >LastValidCounter

 

E2E\_P01\_process\_NoNewOrRepeatedDataCounter

 -

-

-

[Figure](#page-97-0) [6.61.](#page-97-0)

 

 

 

DeltaCounter == 0

-

--

 

 - - 

returnvalue = E2E\_P01STATUS\_REPEATED returnvalue =

[TRUE] [TRUE]

[FALSE] [FALSE]

State-

[FALSE]

14

State->NoNewOrRepeatedDataCounter++

[Figure](#page-97-1) [6.62.](#page-97-1)

[TRUE]

>NoNewOrRepeatedDataCounter <

<span id="page-97-0"></span>**Figure 6.61: E2E Profile Check step "E2E\_P01\_process\_NoNewOrRepeatedDataCounter"**

The diagram of the step "E2E\_P01\_process\_counter" has a sub-diagram "E2E\_P01\_handle\_wrongSequence" specifying the handling of receiving a message where the counter exceeded the maximum between two messages, which is shown in

State->NoNewOrRepeatedDataCounter = 0

State->SyncCounter = Config->SyncCounterInit

State->MaxDeltaCounter = Config- >MaxDeltaCounterInit

[TRUE]

State->LastValidCounter = ReceivedCounter

<span id="page-97-1"></span>**Figure 6.62: E2E Profile Check step "E2E\_P01\_handle\_wrongSequence"**

98 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->SyncCounter > 0

[FALSE]

> State->SyncCounter > 0

deltacounter == 1

State->NoNewOrRepeatedDataCounter = 0

[FALSE]

[TRUE]

[TRUE]

E2E\_P01STATUS\_OKSOMELOST

[FALSE]

The diagram of the step "E2E\_P01\_process\_counter" has a sub-diagram "E2E\_P01\_handle\_ok\_and\_okSomeLost" specifying the handling of receiving a message of valid messages where the no fault was detected, some messages where lost but this particular is valid or the the profile is synchronizing the counter, which is shown

> State->MaxDeltaCounter = Config- >MaxDeltaCounterInit

> > State->LastValidCounter = ReceivedCounter

State->LostData = deltacounter - 1

[TRUE] [FALSE]

E2E\_P01STATUS\_SYNC returnvalue = E2E\_P01STATUS\_OK returnvalue =

return returnvalue

<span id="page-98-0"></span>**Figure 6.63: E2E Profile Check step "E2E\_P01\_handle\_ok\_and\_okSomeLost"**

99 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->SyncCounter-- State->

State-

Config-

>NoNewOrRepeatedDataCounter >

>MaxNoNewOrRepeatedData

in [Figure](#page-98-0) [6.63.](#page-98-0)

State->SyncCounter = Config- >SyncCounterInit

NoNewOrRepeatedDataCounter = 0

returnvalue =

<span id="page-99-0"></span>**6.5.4 Profile Data Types**

<span id="page-99-3"></span>**[PRS\_E2E\_00644]**

d

c

d

<span id="page-99-1"></span>**6.5.4.1 Profile 1 Protect State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-99-2"></span>**6.5.4.2 Profile 1 Check Status Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-99-4"></span>**[PRS\_E2E\_00645]**

[\[PRS\\_E2E\\_00867\]](#page-99-6).c

<span id="page-99-5"></span>**[PRS\_E2E\_00866] Profile 1 Protect State Type**

**Name Type Description**

defined in [\[PRS\\_E2E\\_00866\]](#page-99-5).c

dThe E2E\_P01Protect and E2E\_P01Forward functions 'state' shall have the members

Counter Unsigned Integer Counter to be used for protecting the next Data. The ini-

four high bits are always 0.

dThe E2E\_P01Check functions 'State' shall have the members defined in

LastValidCounter Unsigned Integer Counter value most recently received. If

100 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

ceived.

<span id="page-99-6"></span>**[PRS\_E2E\_00867] E2E Profile 1 Check Status Type Members**

**Member Name Type Description**

tial value is 0, which means that the first Data will have the counter 0. After the protection by the Counter, the Counter is incremented modulo 0xF. The value 0xF is skipped (after 0xE the next is 0x0), as 0xF value represents the error value. The

> no data has been yet received, then the value is 0x0. After each reception, the counter is updated with the value re-

allowed difference between two counter values of consecutively received valid

correct Data ID and CRC) has been yet received after the receiver initialization or

checked. This attribute has to be set by the caller of the E2E\_P01Check function.

since reception of last valid one. This attribute is set only if Status equals E2E\_P01STATUS\_OK or E2E\_P01STATUS\_OKSOMELOST. For other values of Status, the value of

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a

which either (1) there was no new data, or

MaxDeltaCounter Unsigned Integer MaxDeltaCounter specifies the maximum

WaitForFirstData Boolean If true, that means no correct data (with

NewDataAvailable Boolean Indicates that new data is available to be

LostData Unsigned Integer Number of data (messages) lost

Status Enumeration Result of the verification of the Data, de-

SyncCounter Unsigned Integer Number of Data required for validating the

NoNewOrRepeatedData Unsigned Integer Amount of consecutive reception cycles in

dThe E2E\_P01Check function 'State->Status' enumeration type shall have the follow-

101 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-100-0"></span>**6.5.4.3 Profile 1 Check Status Enumeration**

ing enumeration values (see [\[PRS\\_E2E\\_00868\]](#page-100-2)).c

<span id="page-100-2"></span>**[PRS\_E2E\_00868] E2E Profile 1 Check Status Enumeration**

**Name State Type Description**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

c

d

<span id="page-100-1"></span>**[PRS\_E2E\_00588]**

messages.

reinitialization.

LostData is undefined.

received counter.

termined by the Check function.

(2) when the data was repeated.

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed

ing to communication medium, but 1. the CRC is incorrect (applicable for all E2E Profile 1 configurations) or 2. the low nibble of the high byte of Data ID is incorrect (applicable only for E2E Profile 1 with E2E\_P01DataIDMode = E2E\_P01\_DATAID\_NIBBLE). The two above errors can be a result of corruption, incorrect addressing or masquerade.

detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

ing to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

ing to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

counter is not finalized yet.

configured tolerance range.

E2E\_P01STATUS\_OK OK The new data has been received accord-

E2E\_P01STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P01STATUS\_WRONGCRC Error The data has been received accord-

E2E\_P01STATUS\_SYNC Not Valid The new data has been received after

E2E\_P01STATUS\_INITIAL Initial The new data has been received accord-

E2E\_P01STATUS\_REPEATED Error The new data has been received accord-

E2E\_P01STATUS\_OKSOMELOST OK The new data has been received accord-

102 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

tion.

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

terOffset shall be a multiple of 4. In variants

first order. The offset shall be a multiple of 8. In variants 1A, 1B, and 1C, CRCOffset is 0.

masquerading. There are some constraints on the selection of ID values, described in section "Configuration constraints on Data

(both bytes, alternating, or low byte only of

multiple of 8 and shall be <= 256.

1A, 1B, and 1C, CounterOffset is 8.

E2E\_P01STATUS\_WRONGSEQUENCE Error The new data has been received ac-

dThe E2E\_P01Protect, E2E\_P01Forward and E2E\_P01Check functions 'Config' shall

CounterOffset Unsigned Integer Bit offset of Counter in MSB first order. Coun-

CRCOffset Unsigned Integer Bit offset of CRC (i.e. since \*Data) in MSB

DataID Unsigned Integer A unique identifier, for protection against

DataIDNibbleOffset Unsigned Integer Bit offset of the low nibble of the high byte of

DataIDMode Enumeration Inclusion mode of ID in CRC computation

DataLength Unsigned Integer Length of data, in bits. The value shall be a

103 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

IDs".

Data ID.

ID included).

c

d

<span id="page-102-0"></span>**6.5.4.4 Profile 1 Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-102-2"></span>**[PRS\_E2E\_00869] E2E Profile 1 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

**MemberName Type Description**

have the following members defined in [\[PRS\\_E2E\\_00869\]](#page-102-2).c

<span id="page-102-1"></span>**[PRS\_E2E\_00646]**

counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3, but not 4. Note that if the receiver does not receive new Data at a consecutive read, then the receiver increments the tolerance by 1.

Data which the receiver does not expect to exceed under normal communication condi-

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a received

MaxDeltaCounterInit Unsigned Integer Initial maximum allowed gap between two

MaxNoNewOrRepeatedData Unsigned Integer The maximum amount of missing or repeated

SyncCounterInit Unsigned Integer Number of Data required for validating the

The default configuration assumed for the following examples, if not otherwise stated

DataIDMode E2E\_P01\_DATAID\_BOTH

**Table 6.4: E2E Profile 1 protocol example configuration**

**Table 6.5: E2E Profile 1 example state initialization**

104 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

**E2E\_P01ConfigType field Value** CounterOffset 8 CRCOffset 0 DataID 0x123 DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0

**E2E\_P01ProtectStateType field Value** Counter 0

c

to be different:

<span id="page-103-0"></span>**6.5.5 E2E Profile 1 Protocol Examples**

tions.

counter.

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.6: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_BOTH, counter 0**

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.7: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_BOTH, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

**Byte 0 1 2 3 4 5 6 7** 0xCE 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.10: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_LOW, counter 0**

105 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Byte 0 1 2 3 4 5 6 7** 0xCE 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.8: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_ALT, counter 0**

**Byte 0 1 2 3 4 5 6 7** 0x02 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.9: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_ALT, counter 1**

<span id="page-104-0"></span>**6.5.5.1 DataIDMode set to E2E\_P01\_DATAID\_ALT**

<span id="page-104-1"></span>**6.5.5.2 DataIDMode set to E2E\_P01\_DATAID\_LOW**

**Byte 0 1 2 3 4 5 6 7** 0x93 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.11: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_LOW, counter 1**

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P01Protect() with data equals all zeros (0x00), counter = 1:

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.13: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_NIBBLE, counter**

Profile 2 is a Legacy Profile and is only maintained for compatibility reasons. New

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 2 shall provide the following mechanisms: Sequence Number (Counter), Message Key used for CRC calculation (Data ID), Data ID + CRC, Safety Code (CRC) (see

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

106 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548](#page-24-5)

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548](#page-24-5)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.12: E2E Profile 1 protect result DataIDMode = E2E\_P01\_DATAID\_NIBBLE, counter**

<span id="page-105-0"></span>**6.5.5.3 DataIDMode set to E2E\_P01\_DATAID\_NIBBLE**

<span id="page-105-1"></span>**6.6 Specification of E2E Profile 2**

<span id="page-105-3"></span>**[PRS\_E2E\_00870] E2E Profile 2 mechanisms**

Projects shall use Profile 22.

<span id="page-105-2"></span>**[PRS\_E2E\_00219]**

[\[PRS\\_E2E\\_00870\]](#page-105-3)).c

**0**

**1**

d

**Mechanism Description**

Data ID (Message Key used for

Safety Code(CRC(Safety

CRC calculation)

Code))

mented in the caller.

E2E-Library [3](#page-106-0)

3

4

Transmission on a regular basis and timeout monitoring using

<span id="page-106-0"></span>Implementation by sender and receiver

<span id="page-106-1"></span>for a set of data protected by same CRC

c

Counter (Sequence Number) 4bit (explicitly sent) representing numbers from 0 to 15 in-

request of the SW-C

Data ID + CRC Masquerade and incorrect addressing, insertion

Timeout monitoring Timeout is determined by E2E Supervision by means

The mechanisms provided by Profile 2 enable the detection of the relevant failure

Since this profile is implemented in a Supervision, the Supervision's E2E\_P02Check() function itself cannot ensure to be called in a periodic manner. Thus, a required protection mechanism against undetected message delay (e.g. Timeout) must be imple-

Counter Repetition, Loss, insertion, incorrect sequence, blocking

Loss, delay, blocking

**Table 6.14: Detectable communication faults using Profile 2**

107 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Data ID + CRC Masquerade and incorrect addressing, insertion

modes except message delay (for details see the table in [\[PRS\\_E2E\\_00870\]](#page-105-3)):

The E2E mechanisms can detect the following faults or effects of faults:

**E2E Mechanism Detected communication faults**

CRC Corruption, Asymmetric information [4](#page-106-1)

E2E\_P02CheckStatusType.

cremented by 1 on every send request (Bit 0:3 of Data[1]) at sender side. The counter is incremented on every call of the E2E\_P02Protect() function, i.e. on every transmission

8 bit (not explicitly sent) The specific Data ID used to calculate the CRC depends on the value of the Counter and is an element of an pre-defined set of Data IDs (value of the counter as index to select the particular Data ID used for the protection). For every Data element, the List of Data IDs depending on each value of the counter is unique.

8 bit explicitly sent (Data[0]) Polynomial: 0x2F (x8 + x5 + x3 + x2 + x + 1) Start value: 0xFF Final XOR-value: 0xFF Note: This CRC polynomial is different from the CRC-

of evaluation of the Counter, by a nonblocking read at the receiver. Timeout is reported by E2E Supervision to the caller by means of the status flags in

polynomials used by FlexRay and CAN.

<span id="page-107-0"></span>**6.6.1 Header Layout**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

dIn E2E Profile 2, the layout of the data buffer (Data) shall be as depicted in [Figure](#page-107-8)

<span id="page-107-8"></span>**Figure 6.64: E2E Profile 2 data buffer layout**

dIn E2E Profile 2, the Counter shall be the low nibble (Bit 0...Bit 3) of Data[1].c

dIn E2E Profile 2, the range of the value of the Counter shall be [0...15].c

next call of the E2E\_P02Protect() from the sending SW-C.c

dWhen the Counter has reached its upper bound of 15 (0xF), it shall restart at 0 for the

dIn E2E Profile 2, the specific Data ID used to calculate a specific CRC shall be of

108 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-107-4"></span>**[PRS\_E2E\_00121]**

<span id="page-107-1"></span>**6.6.1.1 Counter**

<span id="page-107-5"></span>**[PRS\_E2E\_00123]**

<span id="page-107-6"></span>**[PRS\_E2E\_00128]**

<span id="page-107-7"></span>**[PRS\_E2E\_00129]**

<span id="page-107-2"></span>**6.6.1.2 DataID**

<span id="page-107-3"></span>**[PRS\_E2E\_00119]**

length 8 bit.c

[6.64.](#page-107-8)c

<span id="page-108-3"></span>**[PRS\_E2E\_00120]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

posited on the sender site and all the receiver sites.

tors influencing the contents of DataIDList, e.g:

2. number of protected data elements

4. number of senders and receivers

of the successive communication cycles.

number of communication cycles.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

pervision for calculating CRC checksums.c

<span id="page-108-0"></span>**6.6.1.3 CRC**

<span id="page-108-1"></span>**[PRS\_E2E\_00117]**

<span id="page-108-2"></span>**[PRS\_E2E\_00118]**

tion.c

5. characteristics of the CRC polynomial.

1. length of the protected data

dIn E2E Profile 2, the specific Data ID used for CRC calculation shall be selected from

Each data, which is protected by a CRC owns a dedicated DataIDList which is de-

The pre-defined DataIDList[16] is generated offline. In general, there are several fac-

Due to the limited length of the 8bit polynomial, it is possible that a masquerading fault cannot be detected in a specific cycle when evaluating a received CRC value. Due to the adequate Data IDs in the DataIDList, a masquerading fault can be detected in one

Due to the underlying rules for the DataIDList, the system design of the application has to take into account that a masquerading fault is detected not until evaluating a certain

dE2E Profile 2 shall use the Crc\_CalculateCRC8H2F() function of the SWS CRC Su-

dE2E Profile 2 shall use 0xFF as the start value CRC\_StartValue8 for CRC calcula-

109 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

a pre-defined DataIDList[16] using the value of the Counter as an index.c

3. number of cycles within a masquerading fault has to be detected

<span id="page-109-2"></span>**[PRS\_E2E\_00122]**

<span id="page-109-3"></span>**[PRS\_E2E\_00124]**

<span id="page-109-1"></span>**6.6.2.1 E2E\_P02Protect**

<span id="page-109-4"></span>**[PRS\_E2E\_00126]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-109-0"></span>**6.6.2 Creation of E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

dIn E2E Profile 2, both the E2E\_P02Protect() and the E2E\_P02Forward() function shall not modify any bit of Data except the bits representing the CRC and the Counter.c

The E2E\_P02Protect() function of E2E Profile 2 is called by a SW-C in order to protect its application data against the failure modes as shown in table in [\[PRS\\_E2E\\_00870\]](#page-105-3). E2E\_P02Protect() therefore calculates the Counter and then the CRC and puts both into the data buffer (Data). A flow chart with the visual description of the function

dIn E2E Profile 2, the E2E\_P02Protect() function shall perform the activities as speci-

110 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P02Protect() is depicted in [Figure](#page-110-2) [6.65](#page-110-2) and [Figure](#page-110-3) [6.66.](#page-110-3)

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08531](#page-21-0)

fied in [Figure](#page-110-2) [6.65](#page-110-2) and [Figure](#page-110-3) [6.66.](#page-110-3)c

dIn E2E Profile 2, the CRC shall be Data[0].c

- 

 -

 

State->Counter < 15 ?

[FALSE]

 -

 - 

E2E\_P02Protect(Config, State, Data)

Increment State->Counter

\*(Data+1) = (\*(Data+1) & 0xF0) | (State- >Counter & 0x0F)

DataID = Config->DataIDList[State- >Counter]

CRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config- >DataLength/8-1], DataID

Data[0] = CRC

<span id="page-110-2"></span>return

**Figure 6.65: E2E\_P02Protect()**

State->Counter ++ State-> Counter = 0

<span id="page-110-3"></span>**Figure 6.66: Increment Counter**

dIn E2E Profile 2, the E2E\_P02Protect() function shall increment the Counter of the state (E2E\_P02ProtectStateType) by 1 on every transmission request from the sending

dIn E2E Profile 2, the E2E\_P02Protect() function shall update the Counter (i.e. low nibble (Bit 0...Bit 3) of Data byte 1) in the data buffer (Data) after incrementing the

111 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-110-0"></span>**[PRS\_E2E\_00127]**

<span id="page-110-1"></span>**[PRS\_E2E\_00130]**

Counter.c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

SW-C, i.e. on every call of E2E\_P02Protect().c

[TRUE]

Increment State- >Counter

The specific Data ID used for this send request is then determined from a DataIDList[] depending on the value of the Counter (Counter is used as an index to select the Data

dIn E2E Profile 2, after determining the specific Data ID, the E2E\_P02Protect() and E2E\_P02Forward() functions shall calculate the CRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data buffer (Data) extended with the Data ID.c

dIn E2E Profile 2, the E2E\_P02Protect() and E2E\_P02Forward() functions shall update

The specific Data ID itself is not transmitted on the bus. It is just a virtual message key

The E2E\_P02Forward() function of E2E Profile 2 is called by a SW-C in order to protect its application data and forward a received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P02Protect(). A flow chart with the visual description of the function E2E\_P02Forward() is depicted in

dIn E2E Profile 2, the E2E\_P02Forward() function shall perform the activities as spec-

112 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

the CRC (i.e. Data[0]) in the data buffer (Data) after computing the CRC.c

ID from DataIDList[]). The DataIDList[] is defined in E2E\_P02ConfigType.

<span id="page-111-1"></span>**[PRS\_E2E\_00132]**

<span id="page-111-2"></span>**[PRS\_E2E\_00133]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

used for the CRC calculation.

<span id="page-111-0"></span>**6.6.2.2 E2E\_P02Forward**

[Figure](#page-112-1) [6.67](#page-112-1) and [Figure](#page-112-2) [6.68.](#page-112-2)

ified in [Figure](#page-112-1) [6.67](#page-112-1) and [Figure](#page-110-3) [6.66.](#page-110-3)c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08531](#page-21-0)

<span id="page-111-3"></span>**[PRS\_E2E\_00613]**

> -

 

- 

 -

DataID = Config->DataIDList[State- >Counter]

 -

E2E\_P02Forward(Config, State, Data,

Increment State->Counter

\*(Data+1) = (\*(Data+1) & 0xF0) | (State- >Counter & 0x0F)

[TRUE] [FALSE]

CRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config- >DataLength/8-1], DataID

Data[0] = CRC

<span id="page-112-1"></span>return

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

[TRUE] [TRUE]

<span id="page-112-2"></span>**Figure 6.68: Increment Counter**

113 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State-> Counter += Config- >MaxDeltaCounterInit + 1

[TRUE]

[FALSE]

**Figure 6.67: E2E\_P02Forward()**

dIn E2E Profile 2, the E2E\_P02Forward() function shall increment the Counter accord-

Increment State- >Counter

> State->Counter >= 15 ?

[FALSE] [FALSE]

State-> Counter = 0 State->Counter ++

ForwardStatus)

DataID = Config->DataIDList[State- >Counter] + 1

<span id="page-112-0"></span>**[PRS\_E2E\_00614]**

ing to [Figure](#page-112-2) [6.68.](#page-112-2)c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

if ForwardStatus == E2E\_P\_REPEATED

if ForwardStatus == E2E\_P\_ERROR

<span id="page-113-0"></span>**6.6.3 Evaluation of the E2E-Check**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08531](#page-21-0)

dIn E2E Profile 2, the E2E\_P02Check() function shall not modify any bit in Data.c

The E2E\_P02Check() function is used as an error detection mechanism by a caller in order to check if the received data is correct with respect to the failure modes men-

A flow chart with the visual description of the function E2E\_P02Check() is depicted in

dIn E2E Profile 2, the E2E\_P02Check() function shall perform the activities as specified

114 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-113-2"></span>**[PRS\_E2E\_00125]**

<span id="page-113-1"></span>**6.6.3.1 E2E\_P02Check**

tioned in the profile summary.

<span id="page-113-3"></span>**[PRS\_E2E\_00134]**

[Figure](#page-114-0) [6.69,](#page-114-0) [Figure](#page-115-0) [6.70](#page-115-0) and [Figure](#page-115-1) [6.71.](#page-115-1)

in [Figure](#page-114-0) [6.69,](#page-114-0) [Figure](#page-115-0) [6.70](#page-115-0) and [Figure](#page-115-1) [6.71.](#page-115-1)c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08531](#page-21-0)

State->NewDataAvailable ==

State->WaitForFirstData ==

E2E\_P02Check(Config, State,

State->MaxDeltaCounter = min (State->MaxDeltaCounter+ +, 15)

TRUE

DataID = Config->DataIDList[ReceivedCounter]

[TRUE]

Checksum OK

[TRUE]

[FALSE]

[TRUE]

return

State->Status = E2E\_P02\_processCounter

TRUE

Data)

[FALSE]

 ReceivedCounter = ( \*(Data + 1) &0xF)

-

 


-

-

-

 - -

State->WaitForFirstData = FALSE

[FALSE]

State->MaxDeltaCounter = Config- >MaxDeltaCounterInit

State->LastValidCounter = ReceivedCounter

State->Status= E2E\_P02STATUS\_INITIAL

<span id="page-114-0"></span>**Figure 6.69: E2E\_P02Check**

115 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->Status= E2E\_P02STATUS\_WRONGCRC

State->Status = E2E\_P02STATUS\_NONEWDATA

E2E\_P02\_process\_NoNewOrRepeatedDataCounter

Checksum OK

CalcualtedCRC = Crc\_CalculateCRC8H2F() computed over Data[1], Data[2], … Data[Config->DataLength/8- 1], DataID

[TRUE] [FALSE]

**Figure 6.70: Checksum OK**

<span id="page-115-0"></span>Calculate DeltaCounter

[TRUE]

DeltaCounter = ReceivedCounter - State- >LastValidCounter

<span id="page-115-1"></span>return

**Figure 6.71: Calculate Delta Counter**

116 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

0 ?

[FALSE]

return TRUE

DeltaCounter = DeltaCounter + 16

CalculatedCRC == Data[0]

> return FALSE

(sint8) DeltaCounter <

returnvalue = E2E\_P02\_handle\_ok\_and\_okSomeLost

return returnvalue

State-

15

State->NoNewOrRepeatedDataCounter += 1

[TRUE]

<span id="page-116-0"></span>**Figure 6.72: E2E Profile Check step "E2E\_P02\_process\_counter"**

>NoNewOrRepeatedDataCounter <

**Figure 6.73: E2E Profile Check step "E2E\_P02\_process\_NoNewOrRepeatedDataCounter"**

117 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[FALSE]

E2E\_P02STATUS\_WRONGSEQUENCE

DeltaCounter = E2E\_P02\_calculateDeltaCounter

[TRUE]

DeltaCounter > State>MaxDeltaCounter

[FALSE]

E2E\_P02\_process\_NoNewOrRepeatedDataCounter E2E\_P02\_handle\_wrongSequence

returnvalue = E2E\_P02STATUS\_REPEATED returnvalue =

DeltaCounter == 0

[FALSE]

[TRUE]

State->NoNewOrRepeatedDataCounter = 0

State->SyncCounter = Config->SyncCounterInit

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

[TRUE]

State-> LastValidCounter = ReceivedCounter

**Figure 6.74: E2E Profile Check step "E2E\_P02\_handle\_wrongSequence"**

118 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->SyncCounter > 0

[FALSE]

> State->SyncCounter > 0

DeltaCounter == 1

E2E\_P02STATUS\_OKSOMELOST

[FALSE]

[FALSE]

[TRUE]

[TRUE]

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

State->LastValidCounter = ReceivedCounter

State->LostData = DeltaCounter - 1

[FALSE]

State->SyncCounter -= 1

State->SyncCounter = Config->SyncCounterInit

ing actions are performed:

returnvalue = E2E\_P02STATUS\_OK

returnvalue = E2E\_P02STATUS\_SYNC returnvalue =

State->NoNewOrRepeatedDataCounter = 0

return returnvalue

**Figure 6.75: E2E Profile Check step "E2E\_P02\_handle\_ok\_and\_okSomeLost"**

First, the E2E\_P02Check() function increments the value MaxDeltaCounter by 1 up to maximum value 15. MaxDeltaCounter specifies the maximum allowed difference between two Counter values of two consecutively received valid messages. Note: MaxDeltaCounter is used in order to perform a plausibility check for the failure mode re-sequencing. If the flag NewDataAvailable is set, the E2E\_P02Check() function continues with the evaluation of the CRC. Otherwise, it returns with Status set to E2E\_P02STATUS\_NONEWDATA. To evaluate the correctness of the CRC, the follow-

119 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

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

dIn E2E Profile 2, the local variable DeltaCounter shall be calculated by subtracting LastValidCounter from Counter in Data, considering an overflow due to the range of

dIn E2E Profile 2, MaxDeltaCounter shall specify the maximum allowed difference be-

120 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P02Check() function evaluates the value of the Counter in Data.

since the most recently received valid message is provided to the SW-C.

Details on the calculation of DeltaCounter are depicted in [Figure](#page-116-0) [6.72.](#page-116-0)

tween two Counter values of two consecutively received valid messages.c

Data[2], ... Data[Config->DataLength/8-1], Data ID

CalculatedCRC with the value of CRC stored in Data.

Data.

further evaluation steps.

messages is performed.

E2E\_P02STATUS\_REPEATED.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-119-0"></span>**[PRS\_E2E\_00135]**

values [0...15].c

<span id="page-119-1"></span>**[PRS\_E2E\_00136]**

<span id="page-120-0"></span>**[PRS\_E2E\_00137]**

<span id="page-120-1"></span>**[PRS\_E2E\_00138]**

<span id="page-120-2"></span>**[PRS\_E2E\_00139]**

<span id="page-120-3"></span>**[PRS\_E2E\_00140]**

<span id="page-120-4"></span>**[PRS\_E2E\_00141]**

<span id="page-120-5"></span>**[PRS\_E2E\_00142]**

<span id="page-120-6"></span>**[PRS\_E2E\_00143]**

c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

it returns with Status E2E\_P02STATUS\_INITIAL.c

from the value of the CRC in Data.

with the determined Data ID.c

dIn E2E Profile 2, MaxDeltaCounter shall be incremented by 1 every time the

dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to

dIn E2E Profile 2, the E2E\_P02Check() function shall determine the specific Data ID

dIn E2E Profile 2, the E2E\_P02Check() function shall calculate CalculatedCRC over Data[1], Data[2], ... Data[Config->DataLength/8-1] of the data buffer (Data) extended

dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_WRONGCRC if the calculated CalculatedCRC value differs

dIn E2E Profile 2, the E2E\_P02Check() function shall set Status to

dIn E2E Profile 2, the E2E\_P02Check() function shall clear the flag WaitForFirstData if

121 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P02STATUS\_INITIAL if the flag WaitForFirstData is TRUE.c

E2E\_P02STATUS\_NONEWDATA if the attribute NewDataAvailable is FALSE.c

from DataIDList using the Counter of the received Data as index.c

E2E\_P02Check() function is called, up to the maximum value of 15 (0xF).c

For the first message after start up no plausibility check of the Counter is possible. Thus, at least a minimum number of messages need to be received in order to perform a check of the Counter values and in order to guarantee that at least one correct

• set Status to E2E\_P02STATUS\_WRONGSEQUENCE; and

if the calculated value of DeltaCounter exceeds the value of MaxDeltaCounter.c

dThe E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_REPEATED if

dThe E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_OK if the follow-

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State –> NoNewOrRepeatedDataCounter <=

• set Status to E2E\_P02STATUS\_SYNC; if the following conditions are true:

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

122 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

• re-initialize SyncCounter with SyncCounterInit

message was received.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

the calculated DeltaCounter equals 0.c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

• the SyncCounter equals 0.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

dThe E2E\_P02Check() function shall

• the calculated DeltaCounter equals 1; and

Config –> MaxNoNewOrRepeatedData); and

• re-initialize SyncCounter with SyncCounterInit; and

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

dThe E2E\_P02Check() function shall

<span id="page-121-0"></span>**[PRS\_E2E\_00145]**

<span id="page-121-1"></span>**[PRS\_E2E\_00146]**

<span id="page-121-2"></span>**[PRS\_E2E\_00147]**

ing conditions are true:

<span id="page-121-3"></span>**[PRS\_E2E\_00298]**

c

• the value of the NoNewOrRepeatedDataCounter exceeds MaxNoNewOrRepeatedData. (i.e. State NoNewOrRepeatedDataCounter > Config MaxNoNewOr-

• decrement SyncCounter by 1 and set Status to E2E\_P02STATUS\_SYNC if the

• the calculated DeltaCounter is within the parameters of 1 and MaxDeltaCounter

• the value of the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOrRepeatedData (i.e. State NoNewOrRepeatedDataCounter =/<

dThe E2E\_P02Check() function shall set Status to E2E\_P02STATUS\_OKSOMELOST

Counter (i.e. 1 < DeltaCounter =/< MaxDeltaCounter); and

• the calculated DeltaCounter is greater-than 1 but less-than or equal to MaxDelta-

• the NoNewOrRepeatedDataCounter is less than or equal to MaxNoNewOr-RepeatedData (i.e. State NoNewOrRepeatedDataCounter =/< Config

dThe E2E\_P02Check() function shall set the value LostData to (DeltaCounter - 1) if the calculated DeltaCounter is greater-than 1 but less-than or equal to MaxDeltaCounter.c

123 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

RepeatedData)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

following conditions are true:

• the SyncCounter exceeds 0.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

MaxNoNewOrRepeatedData); and

if the following conditions are true:

• the SyncCounter equals 0.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

(i.e. 1 =/< DeltaCounter =/< MaxDeltaCounter); and

Config MaxNoNewOrRepeatedData); and

dThe E2E\_P02Check() function shall

<span id="page-122-2"></span>**[PRS\_E2E\_00299]**

<span id="page-122-0"></span>**[PRS\_E2E\_00148]**

<span id="page-122-1"></span>**[PRS\_E2E\_00149]**

c

c

c

<span id="page-123-0"></span>**[PRS\_E2E\_00150]**

<span id="page-123-1"></span>**[PRS\_E2E\_00151]**

<span id="page-123-2"></span>**[PRS\_E2E\_00300]**

c

c

c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_INITIAL; or

• E2E\_P02STATUS\_SYNC; or

0 (i.e. SyncCounter > 0).

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

turns one of the following Status:

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_INITIAL; or

• E2E\_P02STATUS\_SYNC; or

0 (i.e. SyncCounter > 0).

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

it returns one of the following status:

• E2E\_P02STATUS\_OK; or

• E2E\_P02STATUS\_SYNC; or

• E2E\_P02STATUS\_OKSOMELOST; or

• E2E\_P02STATUS\_WRONGSEQUENCE

• E2E\_P02STATUS\_OKSOMELOST; or

CounterInit if it returns one of the following Status:

• E2E\_P02STATUS\_OKSOMELOST; or

dThe E2E\_P02Check() function shall re-initialize MaxDeltaCounter with MaxDelta-

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

dThe E2E\_P02Check() function shall set LastValidCounter to Counter of Data if it re-

• E2E\_P02STATUS\_WRONGSEQUENCE on condition that SyncCounter exceeds

dThe E2E\_P02Check() function shall reset the NoNewOrRepeatedDataCounter to 0 if

<span id="page-124-3"></span>**[PRS\_E2E\_00301]**

<span id="page-124-0"></span>**6.6.4 Profile Data Types**

<span id="page-124-4"></span>**[PRS\_E2E\_00647]**

0xF).c

d

c

d

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-124-1"></span>**6.6.4.1 Profile 2 Protect State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-124-2"></span>**6.6.4.2 Profile 2 Check Status Type**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-124-7"></span>**[PRS\_E2E\_00872] E2E Profile 2 Check Status Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-124-5"></span>**[PRS\_E2E\_00648]**

[\[PRS\\_E2E\\_00872\]](#page-124-7).c

<span id="page-124-6"></span>**[PRS\_E2E\_00871] E2E Profile 2 Protect State Type**

**Name State Type Description**

defined in [\[PRS\\_E2E\\_00871\]](#page-124-6).c

dThe E2E\_P02Check() function shall increment NoNewOrRepeatedData-Counter by 1 if it returns the Status E2E\_P02STATUS\_NONEWDATA or E2E\_P02STATUS\_REPEATED up to the maximum value of Counter (i.e. 15 or

dThe E2E\_P02Protect and E2E\_P02Forward functions 'state' shall have the members

Counter Unsigned Integer Counter to be used for protecting the Data.

dThe E2E\_P02Check functions 'State' shall have the members defined in

125 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

The initial value is 0. As the counter is incremented before sending, the first Data

will have the counter value 1

allowed difference between two counter values of consecutively received valid

correct Data ID and CRC) has been yet received after the receiver initialization or

be checked. This attribute is set by the E2E\_P02Check function caller, and not by

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a

which either (1) there was no new data, or

**Member Name Type Description**

<span id="page-125-0"></span>**6.6.4.3 Profile 2 Check Status Enumeration**

following enumeration values (see [\[PRS\\_E2E\\_00873\]](#page-125-2)).c

<span id="page-125-2"></span>**[PRS\_E2E\_00873] E2E Profile 2 Check Status Enumeration**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name State**

c

d

<span id="page-125-1"></span>**[PRS\_E2E\_00589]**

LastValidCounter Unsigned Integer Counter of last valid received message. MaxDeltaCounter Unsigned Integer MaxDeltaCounter specifies the maximum

WaitForFirstData Boolean If true, that means no correct data (with

NewDataAvailable Boolean Indicates that a new data is available to

LostData Unsigned Integer Number of data (messages) lost since re-

Status Enumeration Result of the verification of the Data, de-

SyncCounter Unsigned Integer Number of Data required for validating the

NoNewOrRepeatedData Unsigned Integer Amount of consecutive reception cycles in

dThe E2E\_P02Check functions 'State->Status' enumeration type shall consist of the

**Type**

126 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Description**

messages.

reinitialization.

the function itself.

received counter.

ception of last valid one.

termined by the Check function.

(2) when the data was repeated.

ing to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that no Data has been lost since the last correct data recep-

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

communication medium, but the CRC is

The new data has been received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

ing to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

ing to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

cording to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta-Counter =MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

cording to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OK-SOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

counter is not finalized yet.

E2E\_P02STATUS\_OK OK The new data has been received accord-

E2E\_P02STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P02STATUS\_WRONGCRC Error The data has been received according to

Valid

E2E\_P02STATUS\_INITIAL Initial The new data has been received accord-

E2E\_P02STATUS\_REPEATED Error The new data has been received accord-

E2E\_P02STATUS\_OKSOMELOST OK The new data has been received ac-

E2E\_P02STATUS\_WRONGSEQUENCE Error The new data has been received ac-

127 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P02STATUS\_SYNC Not

tion.

incorrect.

c

d

c

<span id="page-127-0"></span>**6.6.4.4 Profile 2 Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

have the following members defined in [\[PRS\\_E2E\\_00874\]](#page-127-3).c

**Member Name Type Description**

Array

<span id="page-127-3"></span>**[PRS\_E2E\_00874] E2E Profile 2 Configuration Type**

DataIDList Unsigned Integer

<span id="page-127-1"></span>**6.6.5 E2E Profile 2 Protocol Examples**

**E2E\_P02ConfigType field Value**

dThe E2E\_P02Protect, E2E\_P02Forward and E2E\_P02Check functions 'Config' shall

DataLength Unsigned Integer Length of Data, in bits. The value shall be

MaxDeltaCounterInit Unsigned Integer Initial maximum allowed gap between two

MaxNoNewOrRepeatedData Unsigned Integer The maximum amount of missing or re-

SyncCounterInit Unsigned Integer Number of Data required for validating the

Offset Unsigned Integer Offset of the E2E header in the Data[] ar-

128 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

a multiple of 8.

ceived valid Data.

cation conditions.

received counter.

tolerance by 1.

An array of appropriately chosen Data IDs for protection against masquerading.

counter values of two consecutively re-

peated Data which the receiver does not expect to exceed under normal communi-

consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of a

ray in bits. It shall be: 0 <= Offset <= DataLength-(2\*8).Note that if the receiver does not receive new Data at a consecutive read, then the receiver increments the

<span id="page-127-2"></span>**[PRS\_E2E\_00667]**

0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

DataLength 64

MaxDeltaCounterInit 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P02ProtectStateType field Value** Counter 0

**Counter DataID Byte**

*CRC 4 bit*

*Data + 4 bit Counter*

incremented before usage):

DataIDList 0x01, 0x02, 0x03, 0x04,

**Table 6.15: E2E Profile 2 protocol example configuration**

**Table 6.16: E2E Profile 2 example state initialization**

Result data of E2E\_P02Protect() with data equals all zeros (0x00), counter starting with 1 (note: first used counter is 1, although counter field is initialized with 0, as counter is

 0x02 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x03 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x04 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x05 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 0x06 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x07 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x08 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 0x09 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x0a 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x0c 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 0x0e 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x0f 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x10 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 0x01 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.17: E2E Profile 2 example protect result**

129 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**0 1 2 3 4 5 6 7**

*Data*

<span id="page-129-0"></span>**6.7 Specification of E2E Profile 4**

<span id="page-129-2"></span>**[PRS\_E2E\_00875] E2E Profile 4 mechanisms**

**Control field Description**

Counter 16-bits.

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 4 shall provide the following control fields, transmitted at runtime together with

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided

For details of CRC calculation, the usage of start values and XOR values see

P04CALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.18: Profile 4-specific data**

130 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

by CRC library.

the protected data: Length, Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00875\]](#page-129-2)).c

Length 16 bits, to support dynamic-size data.

Data ID 32-bits, unique system-wide.

The specification of the profile uses the following placeholders:

P04LENGTH\_POS 0 P04LENGTH\_LEN 2 P04COUNTER\_POS 2 P04COUNTER\_LEN 2 P04DATAID\_POS 4 P04DATAID\_LEN 4 P04CRC\_POS 8 P04CRC\_LEN 4

For behavior and flowcharts of E2E Profile 04 see [Section](#page-31-2) [6.3.](#page-31-2)

**Placeholder Replacement**

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3) [RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549,](#page-25-0) [RS\\_E2E\\_08550](#page-25-1)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3) [RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549,](#page-25-0) [RS\\_E2E\\_08550](#page-25-1)

> Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCP/IP.

<span id="page-129-1"></span>**[PRS\_E2E\_00372]**

d

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-130-0"></span>**6.7.1 Header Layout**

multiple of 1 byte.

In the E2E Profile 4, the user data layout (of the data to be protected) is not constrained by E2E Profile 4 - there is only a requirement that the length of data to be protected is

**Figure 6.76: E2E Profile 4 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P04Protect, E2E\_P04Forward and E2E\_P04Check functions 'Config' shall

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

131 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that DataLength is >= MinDataLength. The value shall be <= MaxDataL-

ength and shall be >= 12\*8.

2. LSB First (least significant bit within byte first) - imposed by TCP/IP bus

The header of the E2E Profile 4 has one fixed layout, as follows:

1. Big Endian (most significant byte first) - imposed by profile

E2E header fields (e.g. E2E Counter) are encoded as:

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-130-3"></span>**[PRS\_E2E\_00876] E2E Profile 4 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

have the following members defined in [\[PRS\\_E2E\\_00876\]](#page-130-3).c

**Member Name Type Description**

the offset of the entire E2E header.

<span id="page-130-1"></span>**6.7.2 Profile 4 Configuration Type**

<span id="page-130-2"></span>**[PRS\_E2E\_00651]**

d

checks that DataLength is <= MaxDataLength. The value shall be <= 4096\*8 (4KB) and it shall be >= MinDataLength (see also [\[PRS\\_E2E\\_UC\\_00351\]](#page-264-2)).

counter values of two consecutively re-

ceived valid Data.

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.19: E2E Profile 4 protocol example configuration**

**Table 6.20: E2E Profile 4 example state initialization**

Result data of E2E\_P04Protect() with short data length (length 16 bytes, means 4

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x10 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x86 0x2b 0x05 0x56 0x00 0x00 0x00 0x00

**Table 6.21: E2E Profile 4 example short**

Result data of E2E\_P04Protect() with minimum data length (4 data bytes), offset = 64

132 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**E2E\_P04ConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 96 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P04ProtectStateType field Value** Counter 0

**Field** *Length Counter DataID*

**Field** *CRC Data*

(as with SOME/IP header use case), datalength = 24, counter = 0:

c

to be different:

<span id="page-131-0"></span>**6.7.3 E2E Profile 4 Protocol Examples**

actual data bytes), offset = 0, counter = 0:

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x18 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x69 0xd7 0x50 0x2e 0x00 0x00 0x00 0x00

**Table 6.22: E2E Profile 4 example short with SOME/IP use case**

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 5 shall provide the following control fields, transmitted at runtime together with

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

CRC 16 bits, polynomial in normal form 0x1021 (Autosar notation), provided by CRC library. (explicitly sent)

133 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Data ID 16 bits, unique system-wide. (implicitly sent)E2E

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

**Field** *Length Counter DataID*

**Field** *CRC Data*

the protected data: Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00877\]](#page-132-2)).c

**Field** *Data (upper header)*

<span id="page-132-0"></span>**6.8 Specification of E2E Profile 5**

<span id="page-132-2"></span>**[PRS\_E2E\_00877] E2E Profile 5 mechanisms**

**Control field Description**

Counter 8 bits. (explicitly sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID, CRC Masquerading Data ID, CRC

<span id="page-132-1"></span>**[PRS\_E2E\_00394]**

d

c

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Blocking access to a communication channel Counter (loss or timeout)

The specification of the profile uses the following placeholders:

P05LENGTH\_POS 0 P05LENGTH\_LEN 0 P05COUNTER\_POS 2 P05COUNTER\_LEN 1 P05DATAID\_POS 0 P05DATAID\_LEN 0 P05CRC\_POS 0 P05CRC\_LEN 2

The header of the E2E Profile 5 has one fixed layout, as follows:

header fields - imposed by profile

**Placeholder Replacement**

P05CALCULATE\_CRC Crc\_CalculateCRC16()

**Table 6.24: Profile 5-specific data**

In the E2E Profile 5, the user data layout (of the data to be protected) is not constrained by E2E Profile 5 - there is only a requirement, that the length of data to be protected is

**Figure 6.77: E2E Profile 5 header**

The bit numbering shown above represents the order in which bits are transmitted. The

1. Little Endian (least significant byte first) applicable for both implicit and explicit

2. MSB First (most significant bit within byte first) - imposed by Flexray/CAN bus.

134 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

**Table 6.23: Detectable communication faults using Profile 5**

For details of CRC calculation, the usage of start values and XOR values see

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-133-0"></span>**6.8.1 Header layout**

multiple of 1 byte.

subset of the receivers

In E2E Profile 5, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

dIn E2E Profile 5, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then

Note :The counter value 0xFF is not reserved as a special invalid value, but it is used

The unique Data IDs are to verify the identity of each transmitted safety-related data

dIn the E2E Profile 5, the Data ID shall be implicitly transmitted, by adding the Data ID

The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 6).

dIn the E2E profile 5, the Data IDs should be globally unique within the network of

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

135 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

communicating system (made of several ECUs each sending different data).c

<span id="page-134-0"></span>**6.8.1.1 Counter**

<span id="page-134-2"></span>**[PRS\_E2E\_00397]**

as a normal counter value.

<span id="page-134-1"></span>**6.8.1.2 Data ID**

<span id="page-134-3"></span>**[PRS\_E2E\_00399]**

<span id="page-134-4"></span>**[PRS\_E2E\_UC\_00463]**

element.

ID.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

checked by E2E Supervision using Data ID.

after the user data in the CRC calculation.c

it shall restart with 0 for the next send request.c

<span id="page-135-0"></span>**6.8.1.3 Length**

<span id="page-135-1"></span>**6.8.1.4 CRC**

Hamming Distance.

<span id="page-135-4"></span>**[PRS\_E2E\_00400]**

<span id="page-135-5"></span>**[PRS\_E2E\_00401]**

In Profile 5 there is no explicit transmission of the length.

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539,](#page-22-0) [RS\\_E2E\\_08531](#page-21-0)

<span id="page-135-2"></span>**6.8.2 Creation of the E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-135-3"></span>**6.8.2.1 E2E\_P05Protect**

grams (see also [Section](#page-31-2) [6.3\)](#page-31-2).

<span id="page-135-6"></span>**[PRS\_E2E\_00403]**

[6.78.](#page-136-3)c

E2E Profile 5 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

dE2E Profile 5 shall use the Crc\_CalculateCRC16() function of the SWS CRC Super-

dIn E2E Profile 5, the CRC shall be calculated over the entire E2E header (excluding

The function E2E\_P05Protect() performs the steps as specified by the following dia-

dThe function E2E\_P05Protect() shall have the overall behavior as shown in [Figure](#page-136-3)

136 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

the CRC bytes), including the user data extended at the end with the Data ID.c

vision for calculating the CRC (Polynomial: 0x1021; Autosar notation).c

E2E\_P05Protect(Config, State, Data,

[wrong input]

Length)

Write Counter

Verify inputs of the protect function

Compute offset

[input ok]

Compute CRC

Write CRC

Increment Counter

<span id="page-136-3"></span>return E2E\_E\_OK

**Figure 6.78: E2E Profile 5 Protect**

dThe step "Verify inputs of the protect function" in E2E\_P05Protect() shall behave as

dThe step "Compute offset" in E2E\_P05Protect(), E2E\_P05Forward() and

dThe step "Write Counter" in E2E\_P05Protect() shall behave as shown in [Figure](#page-36-4) [6.6.](#page-36-4)c

137 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-136-0"></span>**[PRS\_E2E\_00404]**

shown in [Figure](#page-35-2) [6.3.](#page-35-2)c

<span id="page-136-2"></span>**[PRS\_E2E\_00469]**

<span id="page-136-1"></span>**[PRS\_E2E\_00405]**

E2E\_E\_INPUTERR\_NULL

E2E\_P05Check() shall behave as shown in [Figure](#page-35-3) [6.4.](#page-35-3)c

[null input]

return

E2E\_E\_INPUTERR\_WRONG

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

<span id="page-137-0"></span>**[PRS\_E2E\_00406]**

<span id="page-137-1"></span>**[PRS\_E2E\_00407]**

shown in [Figure](#page-38-3) [6.9.](#page-38-3)c

<span id="page-137-2"></span>**[PRS\_E2E\_00409]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

have as shown in [Figure](#page-38-4) [6.10.](#page-38-4)c

as shown in [Figure](#page-137-3) [6.79.](#page-137-3)c

E2E\_P05Check()

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P05Protect()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

dThe step "Compute CRC" in E2E\_P05Protect() and in E2E\_P05Check shall behave

Config->Offset > 0

[TRUE] [FALSE]

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-137-3"></span>ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.79: E2E Profile 5 Protect and Check step "Compute CRC"**

dThe step "Write CRC" in E2E\_P05Protect() and E2E\_P05Forward() shall behave as

dThe step "Increment Counter" in E2E\_P05Protect() and E2E\_P05Forward() shall be-

<span id="page-138-0"></span>**6.8.2.2 E2E\_P05Forward**

(see also [Section](#page-31-2) [6.3\)](#page-31-2).

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

return

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.8.2.1](#page-135-3)

• "Compute Offset" see [\[PRS\\_E2E\\_00469\]](#page-136-2)

• "Increment Counter" see [\[PRS\\_E2E\\_00409\]](#page-137-2)

• "Write CRC" see [\[PRS\\_E2E\\_00407\]](#page-137-1)

<span id="page-138-1"></span>**[PRS\_E2E\_00639]**

[6.80.](#page-138-2)c

The E2E\_P05Forward() function of E2E Profile 5 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P05Protect(). The function E2E\_P05Forward() performs the steps as specified by the following diagrams

dThe function E2E\_P05Forward() shall have the overall behavior as shown in [Figure](#page-138-2)

E2E\_P05Forward(Config, State, Data, Length,

Verify inputs of the protect function

Compute offset

Write Counter

Compute CRC

Write CRC

Increment Counter

<span id="page-138-2"></span>return E2E\_E\_OK

**Figure 6.80: E2E Profile 5 Forward**

139 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

ForwardStatus )

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1) & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID +1)>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-139-0"></span>**[PRS\_E2E\_00619]**

shown in [Figure](#page-40-2) [6.12.](#page-40-2)c

<span id="page-139-1"></span>**[PRS\_E2E\_00620]**

<span id="page-139-2"></span>**[PRS\_E2E\_00621]**

[6.13.](#page-41-1)c

[6.81.](#page-139-3)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_P05Forward()

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

dThe step "Verify inputs of the forward function" in E2E\_P05Forward() shall behave as

dThe step "Write Counter" in E2E\_P05Forward() shall behave as shown in [Figure](#page-41-1)

dThe step "Compute CRC" in E2E\_P05Forward() shall behave as shown in [Figure](#page-139-3)

[FALSE] [TRUE]

<span id="page-139-3"></span>**Figure 6.81: E2E Profile 5 Forward step "Compute CRC"**

140 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Config->Offset > 0

[TRUE] [FALSE]

<span id="page-140-0"></span>**6.8.3 Evaluation of the E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

return

<span id="page-140-3"></span>**[PRS\_E2E\_00412]**

shown in [Figure](#page-43-2) [6.16.](#page-43-2)c

E2E\_E\_INPUTERR\_NULL

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[FALSE]

The function E2E\_P05Check() performs the actions as specified by the following dia-

dThe function E2E\_P05Check() shall have the overall behavior as shown in [Figure](#page-140-4)

Verify inputs of the check function

[null input] [wrong input] [input ok]

NewDataAvailable == TRUE

Read Counter

Compute offset

[TRUE]

Read CRC

Compute CRC

Do checks

**Figure 6.82: E2E Profile 5 Check**

dThe step "Verify inputs of the check function" in E2E\_P05Check() shall behave as

141 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-140-4"></span>return E2E\_E\_OK

return

E2E\_E\_INPUTERR\_WRONG

E2E\_P05Check(Config, State, Data, Length)

<span id="page-140-1"></span>**6.8.3.1 E2E\_P05Check**

<span id="page-140-2"></span>**[PRS\_E2E\_00411]**

[6.82.](#page-140-4)c

grams (see also [Section](#page-31-2) [6.3\)](#page-31-2).

<span id="page-141-4"></span>**[PRS\_E2E\_00413]**

<span id="page-141-5"></span>**[PRS\_E2E\_00414]**

<span id="page-141-6"></span>**[PRS\_E2E\_00416]**

<span id="page-141-2"></span>**[PRS\_E2E\_00652]**

d

c

<span id="page-141-0"></span>**6.8.4 Profile Data Types**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-141-1"></span>**6.8.4.1 Profile 5 Protect State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-141-3"></span>**[PRS\_E2E\_00878] E2E Profile 5 Protect State Type**

**Name State Type Description**

defined in [\[PRS\\_E2E\\_00878\]](#page-141-3).c

dThe step "Read Counter" in E2E\_P05Check() shall behave as shown in [Figure](#page-44-3) [6.18.](#page-44-3)c

dThe step "Read CRC" in E2E\_P05Check() shall behave as shown in [Figure](#page-45-3) [6.20.](#page-45-3)c

dThe step "Do Checks' in E2E\_P05Check() shall behave as shown in [Figure](#page-46-4) [6.21.](#page-46-4)c

dThe E2E\_P05Protect and E2E\_P05Forward functions 'state' shall have the members

Counter Unsigned Integer Counter to be used for protecting the next

142 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P05Protect() is called, it incre-

ments the counter up to 0xFF.

cycle, determined by the Check function.

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

which was incremented by 1).

to E2E\_P05STATUS\_REPEATED.

<span id="page-142-0"></span>**6.8.4.2 Profile 5 Check Status Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-142-4"></span>**[PRS\_E2E\_00879] E2E Profile 5 Check Status Type**

<span id="page-142-1"></span>**6.8.4.3 Profile 5 Check Status Enumeration**

lowing enumeration values (see [\[PRS\\_E2E\\_00880\]](#page-142-5)).c

<span id="page-142-5"></span>**[PRS\_E2E\_00880] E2E Profile 5 Check Status Enumeration**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name State**

**Member Name State Type Description**

dThe E2E\_P05Check functions 'State' shall have the members defined in

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

dThe E2E\_P05Check functions 'State->Status' enumeration type shall consist the fol-

**Type**

E2E\_P05STATUS\_OK OK The checks of the Data in this cycle

E2E\_P05STATUS\_NONEWDATA Error The Check function has been invoked but

143 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Description**

<span id="page-142-3"></span>**[PRS\_E2E\_00653]**

[\[PRS\\_E2E\\_00879\]](#page-142-4).c

<span id="page-142-2"></span>**[PRS\_E2E\_00591]**

d

c

d

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= DataLength-(3\*8). Example: If Offset equals 8, then the low byte of the E2E Crc (16 bit) is written to Byte 1, the

high Byte is written to Byte 2.

ceived valid Data.

<= 4096\*8 (4kB) and shall be >= 3\*8

counter values of two consecutively re-

wrong Data ID).

configured delta).

lowed delta

tition.

E2E\_P05STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P05STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P05STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P05STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

dThe E2E\_P05Protect, E2E\_P05Forward and E2E\_P05Check functions 'Config' shall

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

DataLength Unsigned Integer Length of Data, in bits. The value shall be

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

144 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537,](#page-22-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537,](#page-22-1) [RS\\_E2E\\_08539](#page-22-0)

have the following members defined in [\[PRS\\_E2E\\_00881\]](#page-143-2).c

**Member Name Type Description**

<span id="page-143-2"></span>**[PRS\_E2E\_00881] E2E Profile 5 Configuration Type**

c

d

c

<span id="page-143-0"></span>**6.8.4.4 Profile 5 Configuration Type**

<span id="page-143-1"></span>**[PRS\_E2E\_00654]**

<span id="page-144-0"></span>**6.8.5 E2E Profile 5 Protocol Examples**

data bytes), offset = 0, counter = 0:

to be different:

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.25: E2E Profile 5 protocol example configuration**

**Table 6.26: E2E Profile 5 example state initialization**

Result data of E2E\_P05Protect() with short data length (length 8 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x01c 0xca 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.27: E2E Profile 5 example short**

Result data of E2E\_P05Protect() with short data length (length 16 bytes, with 5 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x28 0x91 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.28: E2E Profile 5 example short with SOME/IP use case**

145 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**E2E\_P05ConfigType field Value** DataID 0x1234 Offset 0x0000 DataLength 24 MaxDeltaCounter 1

**E2E\_P05ProtectStateType field Value** Counter 0

**Field** *CRC Counter Data*

**Field** *CRC Counter Data*

**Field** *Data (upper header)*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

<span id="page-145-0"></span>**6.9 Specification of E2E Profile 6**

<span id="page-145-2"></span>**[PRS\_E2E\_00882] E2E Profile 6 mechanisms**

**Control field Description**

Counter 8-bits. (explicitly sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID Masquerading Data ID, CRC Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

multiple receivers

SWS\_CRCLibrary[\[3\]](#page-15-5).

subset of the receivers

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 6 shall provide the following control fields, transmitted at runtime together with

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

Length 16 bits, to support dynamic-size data. (explicitly sent)

Data ID 16-bits, unique system-wide. (implicitly sent)

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

The specification of the profile uses the following placeholders:

**Table 6.29: Detectable communication faults using Profile 6**

For details of CRC calculation, the usage of start values and XOR values see

146 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

CRC 16-bits, polynomial in normal form 0x1021 (Autosar nota-

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

the protected data: Length, Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00882\]](#page-145-2)).c

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

tion), provided by CRC library. (explicitly sent)

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

<span id="page-145-1"></span>**[PRS\_E2E\_00479]**

d

c

**Placeholder Replacement**

P06CALCULATE\_CRC Crc\_CalculateCRC16()

**Table 6.30: Profile 6-specific data**

In the E2E Profile 6, the user data layout (of the data to be protected) is not constrained by E2E Profile 6 - there is only a requirement that the length of data to be protected is

**Figure 6.83: E2E Profile 6 header**

The bit numbering shown above represents the order in which bits are transmitted. The

1. Big Endian (most significant byte first), applicable for both implicit and explicit

In E2E Profile 6, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

dIn E2E Profile 6, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0xFF), then

147 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

2. LSB First (least significant bit within byte first) - imposed by TCP/IP bus

P06LENGTH\_POS 2 P06LENGTH\_LEN 2 P06COUNTER\_POS 4 P06COUNTER\_LEN 1 P06DATAID\_POS 0 P06DATAID\_LEN 0 P06CRC\_POS 0 P06CRC\_LEN 2

The header of the E2E Profile 6 has one fixed layout, as follows:

E2E header fields (e.g. E2E Counter) are encoded as:

header fields - imposed by profile

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

it shall restart with 0 for the next send request.c

<span id="page-146-0"></span>**6.9.1 Header layout**

multiple of 1 byte.

<span id="page-146-1"></span>**6.9.1.1 Counter**

<span id="page-146-2"></span>**[PRS\_E2E\_00417]**

Note that the counter value 0xFF is not reserved as a special invalid value, but it is

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

dIn the E2E Profile 6, the Data ID shall be implicitly transmitted, by adding the Data ID

The Data ID is not a part of the transmitted E2E header (similar to Profile 2 and 5).

dIn the E2E profile 6, the Data IDs should be globally unique within the network of

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

In Profile 6 the length field is introduced to support variable-size length - the Data [] array storing the serialized data can potentially have a different length in each cycle. In Profile 6 there is an explicit transmission of the length. The Length includes user data

148 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

communicating system (made of several ECUs each sending different data).c

used as a normal counter value.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

checked by E2E Supervision using Data ID.

+ E2E Header (CRC + Counter + Length).

after the user data in the CRC calculation.c

following document sections.

<span id="page-147-0"></span>**6.9.1.2 Data ID**

<span id="page-147-2"></span>**[PRS\_E2E\_00419]**

<span id="page-147-3"></span>**[PRS\_E2E\_UC\_00464]**

element.

ID.

<span id="page-147-1"></span>**6.9.1.3 Length**

E2E Profile 6 uses a 16-bit CRC, to ensure a sufficient detection rate and sufficient

dE2E Profile 6 shall use the Crc\_CalculateCRC16() function of the SWS CRC Super-

dIn E2E Profile 6, the CRC shall be calculated over the entire E2E header (excluding

The function E2E\_P06Protect() performs the steps as specified by the following dia-

dThe function E2E\_P06Protect() shall have the overall behavior as shown in [Figure](#page-149-3)

149 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

vision for calculating the CRC (Polynomial: 0x1021; Autosar notation).c

the CRC bytes), including the user data extended with the Data ID.c

<span id="page-148-0"></span>**6.9.1.4 CRC**

Hamming Distance.

<span id="page-148-3"></span>**[PRS\_E2E\_00420]**

<span id="page-148-4"></span>**[PRS\_E2E\_00421]**

<span id="page-148-1"></span>**6.9.2 Creation of E2E-Header**

<span id="page-148-2"></span>**6.9.2.1 E2E\_P06Protect**

grams (see also [Section](#page-31-2) [6.3\)](#page-31-2).

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-148-5"></span>**[PRS\_E2E\_00423]**

[6.84.](#page-149-3)c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539,](#page-22-0) [RS\\_E2E\\_08531](#page-21-0)

E2E\_P06Protect(Config, State, Data,

Verify inputs of the protect function

> [input ok]

Compute offset

Write Counter

Write Length

Compute CRC

Write CRC

Increment Counter

**Figure 6.84: E2E Profile 6 Protect**

dThe step "Verify inputs of the protect function" in E2E\_P06Protect() shall behave as

dThe step "Compute offset" in E2E\_P06Protect(), E2E\_P06Forward() and

dThe step "Write Length" in E2E\_P06Protect() and E2E\_P06Forward() shall behave as

150 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

E2E\_E\_INPUTERR\_WRONG

[wrong input]

<span id="page-149-3"></span>return E2E\_E\_OK

return

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-149-0"></span>**[PRS\_E2E\_00424]**

shown in [Figure](#page-35-2) [6.3.](#page-35-2)c

<span id="page-149-2"></span>**[PRS\_E2E\_00470]**

<span id="page-149-1"></span>**[PRS\_E2E\_00425]**

shown in [Figure](#page-36-3) [6.5.](#page-36-3)c

E2E\_E\_INPUTERR\_NULL

E2E\_P06Check() shall behave as shown in [Figure](#page-35-3) [6.4.](#page-35-3)c

[null input] Length)

<span id="page-150-0"></span>**[PRS\_E2E\_00426]**

<span id="page-150-1"></span>**[PRS\_E2E\_00427]**

<span id="page-150-2"></span>**[PRS\_E2E\_00428]**

shown in [Figure](#page-38-3) [6.9.](#page-38-3)c

<span id="page-150-3"></span>**[PRS\_E2E\_00429]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

have as shown in [Figure](#page-38-4) [6.10.](#page-38-4)c

as shown in [Figure](#page-150-4) [6.85.](#page-150-4)c

E2E\_P06Protect()

E2E\_P06Check()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

dThe step "Write Counter" in E2E\_P06Protect() shall behave as shown in [Figure](#page-36-4) [6.6.](#page-36-4)c

dThe step "Compute CRC" in E2E\_P06Protect() and E2E\_P06Check() shall behave

Config->Offset > 0

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-150-4"></span>**Figure 6.85: E2E Profile 6 Protect and Check step "Compute CRC"**

dThe step "Write CRC" in E2E\_P06Protect() and E2E\_P06Forward() shall behave as

dThe step "Increment Counter" in E2E\_P06Protect() and E2E\_P06Forward() shall be-

<span id="page-151-0"></span>**6.9.2.2 E2E\_P06Forward**

(see also [Section](#page-31-2) [6.3\)](#page-31-2).

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

return

E2E\_E\_INPUTERR\_NULL

Following steps are described in Section in Section [6.9.2.1](#page-148-2)

• "Compute Offset" see [\[PRS\\_E2E\\_00470\]](#page-149-2)

• "Increment Counter" see [\[PRS\\_E2E\\_00429\]](#page-150-3)

• "Write Length" see [\[PRS\\_E2E\\_00425\]](#page-149-1)

• "Write CRC" see [\[PRS\\_E2E\\_00428\]](#page-150-2)

<span id="page-151-1"></span>**[PRS\_E2E\_00622]**

[6.86.](#page-151-2)c

The E2E\_P06Forward() function of E2E Profile 6 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P06Protect(). The function E2E\_P06Forward() performs the steps as specified by the following diagrams

dThe function E2E\_P06Forward() shall have the overall behavior as shown in [Figure](#page-151-2)

E2E\_P06Forward(Config, State, Data, Length,

Verify inputs of the protect function

Compute offset

[input ok]

Write Counter

Write Length

Compute CRC

Write CRC

Increment Counter

<span id="page-151-2"></span>return E2E\_E\_OK

**Figure 6.86: E2E Profile 6 Forward**

152 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

ForwardStatus)

<span id="page-152-0"></span>**[PRS\_E2E\_00623]**

shown in [Figure](#page-40-2) [6.12.](#page-40-2)c

<span id="page-152-1"></span>**[PRS\_E2E\_00624]**

<span id="page-152-2"></span>**[PRS\_E2E\_00625]**

[6.13.](#page-41-1)c

[6.87.](#page-152-3)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_P06Forward()

ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr:&Data [Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[0], Crc\_Length: Offset, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

[TRUE]

ComputedCRC= Crc\_CalculateCRC16(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

ComputedCRC= Crc\_CalculateCRC16(Config->DataID & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

dThe step "Verify inputs of the forward function" in E2E\_P06Forward() shall behave as

dThe step "Write Counter" in E2E\_P06Forward() shall behave as shown in [Figure](#page-41-1)

dThe step "Compute CRC" in E2E\_P06Forward() shall behave as shown in [Figure](#page-152-3)

[FALSE] [TRUE]

<span id="page-152-3"></span>**Figure 6.87: E2E Profile 6 Forward step "Compute CRC"**

153 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Config->Offset > 0

> uint16 ComputedCRC= Crc\_CalculateCRC16(Crc\_DataPtr: &Data[Offset+2], Crc\_Length: Length-Offset-2, Crc\_StartValue16: 0xFFFF, Crc\_IsFirstCall: TRUE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID +1)>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue16: computedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC16((Config->DataID+1) & 0xFF, Crc\_Length: 1, Crc\_StartValue16: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-153-0"></span>**6.9.3 Evaluation of E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[null input]

return

<span id="page-153-3"></span>**[PRS\_E2E\_00431]**

E2E\_E\_INPUTERR\_NULL

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

The function E2E\_P06Check() performs the actions as specified by the following dia-

dThe function E2E\_P06Check() shall have the overall behavior as shown in [Figure](#page-153-4)

Length)

NewDataAvailable == TRUE

Verify inputs of the check function

> [input ok]

[FALSE]

Read Length

Compute offset

[TRUE]

Read Counter

Read CRC

Compute CRC

Do checks

<span id="page-153-4"></span>return E2E\_E\_OK

**Figure 6.88: E2E Profile 6 Check**

dThe step "Verify Inputs" in E2E\_P06Check() shall behave as shown in [Figure](#page-43-2) [6.16.](#page-43-2)c

154 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

E2E\_E\_INPUTERR\_WRONG

E2E\_P06Check(Config, State, Data,

[wrong input]

<span id="page-153-1"></span>**6.9.3.1 E2E\_P06Check**

<span id="page-153-2"></span>**[PRS\_E2E\_00430]**

[6.88.](#page-153-4)c

grams (see also [Section](#page-31-2) [6.3\)](#page-31-2).

<span id="page-154-4"></span>**[PRS\_E2E\_00432]**

<span id="page-154-5"></span>**[PRS\_E2E\_00433]**

<span id="page-154-6"></span>**[PRS\_E2E\_00434]**

<span id="page-154-7"></span>**[PRS\_E2E\_00436]**

<span id="page-154-2"></span>**[PRS\_E2E\_00655]**

d

c

<span id="page-154-0"></span>**6.9.4 Profile Data Types**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-154-1"></span>**6.9.4.1 Profile 6 Protect State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-154-3"></span>**[PRS\_E2E\_00883] E2E Profile 6 Protect State Type**

**Name Type Description**

defined in [\[PRS\\_E2E\\_00883\]](#page-154-3).c

dThe step "Read Length" in E2E\_P06Check() shall behave as shown in [Figure](#page-44-2) [6.17.](#page-44-2)c

dThe step "Read Counter" in E2E\_P06Check() shall behave as shown in [Figure](#page-44-3) [6.18.](#page-44-3)c

dThe step "Read CRC" in E2E\_P06Check() shall behave as shown in [Figure](#page-45-3) [6.20.](#page-45-3)c

dThe step "Do Checks" in E2E\_P06Check() shall behave as shown in [Figure](#page-46-4) [6.21.](#page-46-4)c

dThe E2E\_P06Protect and E2E\_P06Forward functions 'state' shall have the members

Counter Unsigned Integer Counter to be used for protecting the next Data. The

155 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P06Protect() is called, it increments the counter up to 0xFF. After the maximum value is reached, the next value is 0x0. The

overflow is not reported to the caller.

cycle, determined by the Check function.

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

which was incremented by 1).

to E2E\_P06STATUS\_REPEATED.

<span id="page-155-0"></span>**6.9.4.2 Profile 6 Check Status Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-155-4"></span>**[PRS\_E2E\_00884] E2E Profile 6 Check Status Type**

<span id="page-155-1"></span>**6.9.4.3 Profile 6 Check Status Enumeration**

following enumeration values (see [\[PRS\\_E2E\\_00885\]](#page-155-5)).c

<span id="page-155-5"></span>**[PRS\_E2E\_00885] E2E Profile 6 Check Status Enumeration**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name State**

**Member Name Type Description**

dThe E2E\_P06Check functions 'State' shall have the members defined in

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

dThe E2E\_P06Check functions 'State->Status' enumeration type shall consist of the

**Type**

E2E\_P06STATUS\_OK OK The checks of the Data in this cycle

E2E\_P06STATUS\_NONEWDATA Error The Check function has been invoked but

156 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Description**

<span id="page-155-3"></span>**[PRS\_E2E\_00656]**

[\[PRS\\_E2E\\_00884\]](#page-155-4).c

<span id="page-155-2"></span>**[PRS\_E2E\_00592]**

d

c

d

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(5\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2. This may be considered similar to

ength is >= MinDataLength. The value shall be <= Max-

ength is <= MaxDataLength. The value shall be <= 4096\*8 (4KB) and it shall be >= MinDataLength (see

E2E\_P06STATUS\_REPEATED.

DataLength and shall be >= 5\*8.

also [\[PRS\\_E2E\\_UC\\_00351\]](#page-264-2)).

wrong Data ID).

configured delta).

lowed delta

tition.

E2E\_P06STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P06STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P06STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P06STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

dThe E2E\_P06Protect, E2E\_P06Forward and E2E\_P06Check functions 'Config' shall

Offset Unsigned Integer Bit offset of the first bit of the E2E header from the

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E checks that DataL-

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E checks that DataL-

157 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

DataID Unsigned Integer A system-unique identifier of the Data.

c

d

<span id="page-156-0"></span>**6.9.4.4 Profile 6 Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-156-2"></span>**[PRS\_E2E\_00886] E2E Profile 6 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

**Member Name State Type Description**

have the following members defined in [\[PRS\\_E2E\\_00886\]](#page-156-2).c

<span id="page-156-1"></span>**[PRS\_E2E\_00657]**

two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDelta-Counter is 3, then at the next reception the receiver can

accept Counters with values 2, 3 or 4.

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter values of

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.31: E2E Profile 6 protocol example configuration**

**Table 6.32: E2E Profile 6 example state initialization**

Result data of E2E\_P06Protect() with short data length (length 8 bytes, with 3 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0xb1 0x55 0x00 0x08 0x00 0x00 0x00 0x00

**Table 6.33: E2E Profile 6 example short**

Result data of E2E\_P06Protect() with short data length (length 16 bytes, with 3 actual

158 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Field** *CRC Length Counter Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

**E2E\_P06ConfigType field Value** DataID 0x1234 Offset 0x0000 MinDataLength 40 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P06ProtectStateType field Value** Counter 0

c

to be different:

<span id="page-157-0"></span>**6.9.5 E2E Profile 6 Protocol Examples**

data bytes), offset = 0, counter = 0:

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x4e 0xb7 0x00 0x10 0x00 0x00 0x00 0x00

**Table 6.34: E2E Profile 6 example short with SOME/IP use case**

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 7 shall provide the following control fields, transmitted at runtime together with

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

CRC 64 bits, polynomial in normal form 0x42F0E1EBA9EA3693, pro-

For details of CRC calculation, the usage of start values and XOR values see

159 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548](#page-24-5)

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548](#page-24-5)

vided by CRC library.

**Placeholder Replacement**

Length 32 bits, to support dynamic-size data.

The specification of the profile uses the following placeholders:

P07LENGTH\_POS 8 P07LENGTH\_LEN 4 P07COUNTER\_POS 12 P07COUNTER\_LEN 4

Data ID 32 bits, unique system-wide.

the protected data: Length, Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00904\]](#page-158-2)).c

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

Note: This CRC polynomial is also known as "CRC-64 (ECMA)".

**Field** *CRC Length Counter Data*

**Field** *Data (upper header)*

<span id="page-158-0"></span>**6.10 Specification of E2E Profile 7**

<span id="page-158-2"></span>**[PRS\_E2E\_00904] E2E Profile 7 mechanisms**

**Control field Description**

Counter 32 bits.

<span id="page-158-1"></span>**[PRS\_E2E\_00480]**

d

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

P07DATAID\_POS 16 P07DATAID\_LEN 4 P07CRC\_POS 0 P07CRC\_LEN 8

For behavior and flowcharts of E2E Profile 07 see [Section](#page-31-2) [6.3.](#page-31-2)

The header of the E2E Profile 7 has one fixed layout, as follows:

E2E header fields (e.g. E2E Counter) are encoded as:

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-159-3"></span>**[PRS\_E2E\_00887] E2E Profile 7 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

have the following members defined in [\[PRS\\_E2E\\_00887\]](#page-159-3).c

the offset of the entire E2E header.

<span id="page-159-2"></span>**[PRS\_E2E\_00660]**

d

<span id="page-159-1"></span>**6.10.2 Profile 7 Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

<span id="page-159-0"></span>**6.10.1 Header layout**

multiple of 1 byte.

P07CALCULATE\_CRC Crc\_CalculateCRC64()

**Table 6.35: Profile 7-specific data**

In the E2E Profile 7, the user data layout (of the data to be protected) is not constrained by E2E Profile 7 - there is only a requirement that the length of data to be protected is

**Figure 6.89: Profile 7 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P07Protect, E2E\_P07Forward and E2E\_P07Check functions 'Config' shall

160 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

2. LSB First (least significant bit within byte first) - imposed by TCP/IP bus

the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength- (20\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

DataLength is >= MinDataLength. The value shall be >= 20\*8 and <= MaxDataLength.

DataLength is <= MaxDataLength. The value shall be >= MinDataLength and it should be <= 4194304\*8 (see also [\[PRS\\_E2E\\_UC\\_00316\]](#page-265-2)).

ues of two consecutively received valid Data.

**Member Name Type Description**

<span id="page-160-0"></span>**6.10.3 E2E Profile 7 Protocol Examples**

actual data bytes), offset = 0, counter = 0:

c

to be different:

DataID Unsigned Integer A system-unique identifier of the Data.

Offset Unsigned Integer Bit offset of the first bit of the E2E header from

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E checks that

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E checks that

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter val-

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.36: E2E Profile 7 protocol example configuration**

**Table 6.37: E2E Profile 7 example state initialization**

Result data of E2E\_P07Protect() with short data length (length 24 bytes, means 4

161 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**E2E\_P07ConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 160 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P07ProtectStateType field Value** Counter 0

**Byte 0 1 2 3 4 5 6 7 Data** 0x1f 0xb2 0xe7 0x37 0xfc 0xed 0xbc 0xd9

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x18 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.38: E2E Profile 7 example short**

Result data of E2E\_P07Protect() with short data length (length 32, means 4 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x17 0xf7 0xc8 0x17 0x32 0x38 0x65 0xa8

**Byte 16 17 18 19 20 21 22 23 Data** 0x00 0x00 0x00 0x20 0x00 0x00 0x00 0x00

**Byte 24 25 26 27 28 29 30 31 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x00 0x00 0x00

**Table 6.39: E2E Profile 7 example short with SOME/IP use case**

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3) [RS\\_E2E\\_08549](#page-25-0)

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3) [RS\\_E2E\\_08549](#page-25-0)

162 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

the protected data: Length, Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00901\]](#page-161-2)).c

dProfile 8 shall provide the following control fields, transmitted at runtime together with

**Field** *Length Counter*

**Field** *DataID Data*

data bytes), offset = 64 (as with SOME/IP header use case), counter = 0:

**Field** *Length Counter*

**Field** *DataID Data*

**Field** *Data (upper header)*

**Field** *CRC*

<span id="page-161-0"></span>**6.11 Specification of E2E Profile 8**

<span id="page-161-2"></span>**[PRS\_E2E\_00901] E2E Profile 8 mechanisms**

<span id="page-161-1"></span>**[PRS\_E2E\_00736]**

d

**Field** *CRC*

**Control field Description**

Counter 32 bits.

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-162-0"></span>**6.11.1 Header layout**

multiple of 1 byte.

Length 32 bits, to support dynamic-size data.

CRC library.

The specification of the profile uses the following placeholders:

P08LENGTH\_POS 4 P08LENGTH\_LEN 4 P08COUNTER\_POS 8 P08COUNTER\_LEN 4 P08DATAID\_POS 12 P08DATAID\_LEN 4 P08CRC\_POS 0 P08CRC\_LEN 4

For behavior and flowcharts of E2E Profile 08 see [Section](#page-31-2) [6.3.](#page-31-2)

The header of the E2E Profile 8 has one fixed layout, as follows:

The E2E header fields (e.g. E2E Counter) are encoded as:

1. Big Endian (most significant byte first) - imposed by profile

**Placeholder Replacement**

Data ID 32 bits, unique system-wide.

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided by

For details of CRC calculation, the usage of start values and XOR values see

P08CALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.40: Profile 8-specific data**

In the E2E Profile 8, the user data layout (of the data to be protected) is not constrained by E2E Profile 8 - there is only a requirement that the length of data to be protected is

**Figure 6.90: Profile 8 Header**

163 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

used by FlexRay, CAN and LIN and TCPIP.

Note: This CRC polynomial is different from the CRC polynomials

2. LSB First (least significant bit within byte first) - imposed by TCP/IP bus

the offset of the entire E2E header.

<span id="page-163-2"></span>**[PRS\_E2E\_00706]**

d

c

to be different:

<span id="page-163-0"></span>**6.11.2 Profile 8 Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-163-3"></span>**[PRS\_E2E\_00902] E2E Profile 8 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

**Member Name Type Description**

<span id="page-163-1"></span>**6.11.3 E2E Profile 8 Protocol Examples**

have the following members defined in [\[PRS\\_E2E\\_00902\]](#page-163-3).c

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P08Protect, E2E\_P08Forward and E2E\_P08Check functions 'Config' shall

DataID Unsigned Integer A system-unique identifier of the Data.

Offset Unsigned Integer Bit offset of the first bit of the E2E header from

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E checks that

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E checks that

The default configuration assumed for the following examples, if not otherwise stated

164 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**E2E\_P08ConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 0000

ength. MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter val-

the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength- (16\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

DataLength is >= MinDataLength. The value shall be >= 16\*8 and <= MaxDataLength.

DataLength is <= MaxDataLength. The value shall be <= 536870912\*8 and >= MinDataL-

ues of two consecutively received valid Data.

MinDataLength 128

**E2E\_P08ProtectStateType field Value** Counter 0

**Field** *CRC32 Length*

**Field** *Counter DataID*

(as with SOME/IP header use case), datalength = 28, counter = 0:

**Field** *CRC32 Length*

**Field** *Counter DataID*

**Field** *Data (upper header)*

**Byte 25 26 27 28 Data** 0x00 0x00 0x00 0x00

**Field** *Data*

actual data bytes), offset = 0, counter = 0:

**Byte 17 18 19 20 Data** 0x00 0x00 0x00 0x00

**Field** *Data*

MaxDeltaCounter 1

MaxDataLength 4294967288

**Table 6.41: E2E Profile 8 protocol example configuration**

**Table 6.42: E2E Profile 8 example state initialization**

Result data of E2E\_P08Protect() with short data length (length 20 bytes, means 4

**Byte 1 2 3 4 5 6 7 8 Data** 0x41 0x49 0x4e 0x52 0x00 0x00 0x00 0x14

**Byte 9 10 11 12 13 14 15 16 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Table 6.43: E2E Profile 8 example short**

Result data of E2E\_P08Protect() with minimum data length (4 data bytes), offset = 64

**Byte 1 2 3 4 5 6 7 8 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 9 10 11 12 13 14 15 16 Data** 0xe8 0x91 0xe5 0xa8 0x00 0x00 0x00 0x1c

**Byte 17 18 19 20 21 22 23 24 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Table 6.44: E2E Profile 8 example short with SOME/IP use case**

<span id="page-165-0"></span>**6.12 Specification of E2E Profile 11**

<span id="page-165-2"></span>**[PRS\_E2E\_00888] E2E Profile 11 mechanisms**

Counter 4 bits. (explicitly sent)

sent)

Repetition of information Counter Loss of information Counter Delay of information Counter Insertion of information Data ID Masquerading Data ID, CRC Incorrect addressing Data ID Incorrect sequence of information Counter Corruption of information CRC

Asymmetric information sent from a sender to

Information from a sender received by only a

subset of receivers and the receivers

multiple receivers

implicitly sent))

The E2E mechanisms can detect the following faults or effects of faults:

**Fault Main safety mechanisms**

Blocking access to a communication channel Counter (loss or timeout)

**Table 6.45: Detectable communication faults using Profile 11**

166 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Control field Description**

<span id="page-165-1"></span>**[PRS\_E2E\_00503]**

d

c

Profile 11 is bus-compatible to profile 1, but provides "new" profile behavior similar to profiles 4 to 7 on receiver side. Moreover, the following legacy DataIDModes are by

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 11 shall provide the following control fields, transmitted at runtime together with

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

CRC 8 bits, CRC-8-SAE J1850, provided by CRC library. (explicitly

Data ID 16 bits or 12 bit, unique system-wide. (either implicitly sent (16

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

bits) or partly explicitly sent (12 bits; 4 bits explicitly and 8 bits

CRC (to detect corruption at any of receivers)

Counter (loss on specific receivers)

now obsolete and omitted: E2E P11 DATAID LOW, E2E P11 DATAID ALT.

the protected data: Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00888\]](#page-165-2)).c

For details of CRC calculation, the usage of start values and XOR values see

In the E2E Profile 11, the user data layout (of the data to be protected) is not constrained by E2E Profile 11 - there is only a requirement, that the length of data to be

Profile 11 is backward compatible to the bus-layout of profile 1. This means that while all the header fields are configurable, the profile variants of profile 1 are also applicable.

**Figure 6.91: E2E Profile 11 Variant C**

The figure above shows Profile 11 variant 11C where the configuration is given as: The

For Profile 11 Variant 11A, DataIDNibble is not used. Instead, user data can be placed

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

167 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-166-0"></span>**6.12.1 Header Layout**

1. CRCOffset = 0

<span id="page-166-1"></span>**[PRS\_E2E\_00540]**

there.

c

3. DataIDNibbleOffset = 12

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

protected is multiple of 1 byte.

Namely, profile 1 variant 1A and variant 1C.

2. CounterOffset = 8 by Flexray/CAN bus.

dThe E2E Profile variant 11A is defined as follows:

4. SignalIPdu.unusedBitPattern = 0xFF.

Below is an example compliant to 11A:

3. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH

**Figure 6.92: E2E Profile 11 Variant A**

2. Alive counter is located in lowest 4 bits of 1st byte (i.e. starts with bit offset 8)

3. The Data ID nibble is located in the highest 4 bits of 1st byte (i.e. starts with bit

E2E Profile variants 11A and 11C relate to the recommended Configuration of E2E Profile 11 configuration settings 11A and 11C in system template (system template is

For comparability to the figures of profile 1 the bit order is given. The E2E header fields

1. Little Endian (least significant byte first) applicable for both implicit and explicit

2. MSB First (most significant bit within byte first) - imposed by Flexray/CAN bus.

In E2E Profile 11, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

dIn E2E Profile 11, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x0E), then

168 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

1. CRC is the 0th byte in the signal group (i.e. starts with bit offset 0)

<span id="page-167-1"></span>**[PRS\_E2E\_00541]**

offset 12)

more specific).

<span id="page-167-0"></span>**6.12.1.1 Counter**

<span id="page-167-2"></span>**[PRS\_E2E\_00504]**

c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

dThe E2E Profile variant 11C is defined as follows:

5. SignalIPdu.unusedBitPattern = 0xFF

4. E2E\_P11DataIDMode = E2E\_P11\_DATAID\_NIBBLE

(e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

header fields - imposed by profile

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

it shall restart with 0 for the next send request.c

Note that the counter value 0x0F is reserved as a special invalid value, and shall never

The above requirements are specified in more details by the UML diagrams in the

The unique Data IDs are to verify the identity of each transmitted safety-related data

1. E2E\_P11\_DATAID\_BOTH: both bytes of the 16 bit Data ID are used in the CRC

the high nibble of high byte of DataID is not used (it is 0x0), as the DataID is

the low nibble of high byte of DataID is transmitted explicitly and covered by CRC

the low byte is not transmitted, but it is included in the CRC computation as start

dIn the E2E profile 11, the Data IDs shall be globally unique within the network of

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

169 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

communicating system (made of several ECUs each sending different data).c

be used by the E2E profile 11.

following document sections.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

2. E2E\_P11\_DATAID\_NIBBLE:

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

checked by E2E Supervision using Data ID.

limited to 12 bits,

value.

<span id="page-168-1"></span>**[PRS\_E2E\_00507]**

c

ID.

dThe following two Data ID modes shall be supported:

calculation: first the low byte and then the high byte.

calculation when computing the CRC over Data.

<span id="page-168-0"></span>**6.12.1.2 Data ID**

<span id="page-168-2"></span>**[PRS\_E2E\_00583]**

element.

<span id="page-169-0"></span>**6.12.1.3 Length**

<span id="page-169-1"></span>**6.12.1.4 CRC**

Hamming Distance.

<span id="page-169-4"></span>**[PRS\_E2E\_00508]**

<span id="page-169-5"></span>**[PRS\_E2E\_00505]**

<span id="page-169-6"></span>**[PRS\_E2E\_00506]**

In Profile 11 there is no explicit transmission of the length.

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

sion for calculating the CRC (CRC-8-SAE J1850).c

high byte before the user data in the CRC calculationc

low byte of the Data ID, then a 0-byte, and then the user data.c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-169-2"></span>**6.12.2 Creation of the E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-169-3"></span>**6.12.2.1 E2E\_P11Protect**

diagrams in this section.

<span id="page-169-7"></span>**[PRS\_E2E\_00509]**

[6.93.](#page-170-1)c

E2E Profile 11 uses a 8-bit CRC, to ensure a sufficient detection rate and sufficient

dE2E Profile 11 shall use the Crc\_CalculateCRC8 function of the SWS CRC Supervi-

dIn the E2E Profile 11 with DataIDMode set to E2E\_P11\_DATAID\_BOTH, the Data ID shall be implicitly transmitted, by adding first the Data ID low byte, then the Data ID

dIn E2E Profile 11 with DataIDMode set to E2E\_P11\_DATAID\_NIBBLE, the lower nibble of the high byte of the DataID shall be placed in the transmitted data at bit position DataIDNibbleOffset, and the CRC calculation shall be done by first calculating over the

The function E2E\_P11Protect() performs the steps as specified by the following seven

dThe function E2E\_P11Protect() shall have the overall behavior as shown in [Figure](#page-170-1)

170 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Note: the byte containing the CRC is always omitted from the CRC calculation.

E2E\_P11Protect(Config, State, Data,

[wrong input]

Length)

Write Counter

Write DataIDNibble

[input ok]

Verify inputs of the protect function

Increment Counter

return

E2E\_E\_INPUTERR\_WRONG

input ok wrong input

[FALSE] [TRUE]

Write CRC

Compute CRC

<span id="page-170-1"></span>return E2E\_E\_OK

**Figure 6.93: E2E Profile 11 Protect**

dThe step "Verify inputs of the protect function" in E2E\_P11Protect() shall behave as

Length == Config->DataLength/8

**Figure 6.94: E2E Profile 11 Protect step "Verify inputs of the protect function"**

171 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[TRUE]

(Config != NULL) && (State != NULL) && (Data != NULL)

return

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_P11Protect()

<span id="page-170-0"></span>**[PRS\_E2E\_00510]**

shown in [Figure](#page-170-2) [6.94.](#page-170-2)c

<span id="page-170-2"></span>no input

[FALSE]

E2E\_E\_INPUTERR\_NULL

[null input]

> -

 -

! "#)%

 (

 -

 -

" #\$(&

<span id="page-171-0"></span>**[PRS\_E2E\_00511]**

E2E\_P11Protect()

<span id="page-171-1"></span>**[PRS\_E2E\_00512]**

<span id="page-171-2"></span>**[PRS\_E2E\_00513]**

as shown in [Figure](#page-172-1) [6.97.](#page-172-1)c

E2E\_P11Protect()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

Copy lower 4 bits of State->Counter to data array at position Config- >CounterOffset, using little-endian byte-order.

[6.95.](#page-171-3)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

dThe step "Write DataIDNibble" in E2E\_P11Protect() shall behave as shown in [Figure](#page-171-3)

<span id="page-171-3"></span>**Figure 6.95: E2E Profile 11 Protect step "Write DataIDNibble"**

dThe step "Write Counter" in E2E\_P11Protect() shall behave as shown in [Figure](#page-171-4) [6.96.](#page-171-4)c

<span id="page-171-4"></span>**Figure 6.96: E2E Profile 11 Protect step "Write Counter"**

dThe step "Compute CRC" in E2E\_P11Protect() and in E2E\_P11Check shall behave

172 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

- 

 

 

!

  

- 

 - 

" #\$%& ''

 

 

-

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

 

 

 

  

- 

 - 

  ! "#"\$""% &% ''

 

Copy lower 4 bits of second byte of State->DataID to data array at position Config->DataIDNibblerOffset, using little-endian byte-order.

[TRUE]

[FALSE]

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[1], Crc\_Length: Length-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

Offset > 0

[TRUE]

[FALSE]

ComputedCRC = ComputedCRC ^ 0xff

<span id="page-172-1"></span>**Figure 6.97: E2E Profile 11 Protect and Check step "Compute CRC"**

dThe step "Write CRC" in E2E\_P11Protect() and E2E\_P11Forward() shall behave as

173 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

switch Config- >DataIDMode

[case E2E\_P11\_DATAID\_NIBBLE]

Offset = Config->CRCOffset / 8

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[0], Crc\_Length: Offset, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(Config->DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(Config->DataID, Crc\_Length: 1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: FALSE)

[case E2E\_P11\_DATAID\_BOTH]

E2E\_P11Protect()

E2E\_P11Check()

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[Offset +1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-172-0"></span>**[PRS\_E2E\_00514]**

shown in [Figure](#page-173-3) [6.98.](#page-173-3)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[TRUE]

Length > Offset + 1

[FALSE]

uint8 ComputedCRC= Crc\_CalculateCRC8(Config->DataID, Crc\_Length: 1, Crc\_StartValue8: 0xff, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(0, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

Copy 1-byte local variable ComputedCRC on bytes Data[Config- >CRCOffset/8]

<span id="page-173-3"></span>**Figure 6.98: E2E Profile 11 Protect and Forward step "Write CRC"**

dThe step "Increment Counter" in E2E\_P11Protect() and E2E\_P11Forward() shall be-

State->Counter %= 15

<span id="page-173-4"></span>**Figure 6.99: E2E Profile 11 Protect and Forward step "Increment Counter"**

The E2E\_P11Forward() function of E2E Profile 11 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P11Protect(). The function E2E\_P11Forward() performs the steps as specified

dThe function E2E\_P11Forward() shall have the overall behavior as shown in [Figure](#page-174-1)

174 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->Counter++ -

 

 -

 

E2E\_P11Protect()

E2E\_P11Forward()

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

have as shown in [Figure](#page-173-4) [6.99.](#page-173-4)c

E2E\_P11Protect()

E2E\_P11Forward()

<span id="page-173-0"></span>**6.12.2.2 E2E\_P11Forward**

<span id="page-173-2"></span>**[PRS\_E2E\_00630]**

[6.100.](#page-174-1)c

by the following five diagrams in this section.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-173-1"></span>**[PRS\_E2E\_00515]**

E2E\_P11Forward(Config, State, Data, Length,

Verify inputs of the protect function

Write Counter

Write DataIDNibble

[input ok]

Compute CRC

Write CRC

Increment Counter

<span id="page-174-1"></span>return E2E\_E\_OK

**Figure 6.100: E2E Profile 11 Forward**

dThe step "Verify inputs of the forward function" in E2E\_P11Forward() shall behave as

175 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

• "Write CRC" see [\[PRS\\_E2E\\_00514\]](#page-172-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-174-0"></span>**[PRS\_E2E\_00631]**

shown in [Figure](#page-175-1) [6.101.](#page-175-1)c

E2E\_E\_INPUTERR\_NULL

• "Increment Counter" see [\[PRS\\_E2E\\_00515\]](#page-173-1)

Following steps are described in Section in Section [6.12.2.1](#page-169-3)

return

E2E\_E\_INPUTERR\_WRONG

[wrong input]

CheckStatus)

> wrong input

Copy lower 4 bits of second byte of State->DataID to data array at position Config->DataIDNibblerOffset, using little-endian byte-order.

 -

 -

 

(Config != NULL) && (State != NULL) && (Data != NULL) && (ForwardStatus != NULL)

Length == Config->DataLength/8 && (ForwardStatus != E2E\_P\_NONEWDATA)

E2E\_P11Forward()

<span id="page-175-1"></span>no input

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

if ForwardStatus == E2E\_P\_ERROR

E2E\_P11Forward()

<span id="page-175-0"></span>**[PRS\_E2E\_00632]**

[6.102.](#page-175-2)c

input ok

**Figure 6.101: E2E Profile 11 Forward step "Verify inputs of the forward function"**

dThe step "Write DataIDNibble" in E2E\_P11Forward() shall behave as shown in [Figure](#page-175-2)

  

- 

 - 

<span id="page-175-2"></span>**Figure 6.102: E2E Profile 11 Forward step "Write DataIDNibble"**

176 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

! "#)%

  ! "#"\$""% &% ''

 

- 

 

[FALSE]

(

Copy lower 4 bits of second byte of (State->DataID+1) to data array at position Config->DataIDNibblerOffset, using little-endian byte-order.

[TRUE]

[TRUE]

[FALSE]

 

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

[TRUE]

[FALSE] [TRUE] [FALSE]

<span id="page-176-0"></span>**[PRS\_E2E\_00633]**

if ForwardStatus == E2E\_P\_REPEATED

State->Counter - -

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[TRUE]

,-

[6.103.](#page-176-2)c

) - \*+ -

\$ . #/

.  / 0 #\$1+

<span id="page-176-1"></span>**[PRS\_E2E\_00634]**

[6.104.](#page-177-2)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_P11Forward()

[FALSE]

dThe step "Write Counter" in E2E\_P11Forward() shall behave as shown in [Figure](#page-176-2)

else

<span id="page-176-2"></span>**Figure 6.103: E2E Profile 11 Forward step "Write Counter"**

dThe step "Compute CRC" in E2E\_P11Forward() shall behave as shown in [Figure](#page-177-2)

177 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

-

 

 

!

 

 

  

- 

 - 

" #\$%& ''

 

 

 -

 -

" #\$(&

Copy lower 4 bits of State->Counter to data array at position Config- >CounterOffset, using little-endian byte-order.

State->Counter = State- >Counter + Config- >MaxDeltaCounter

[TRUE]

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

[FALSE]

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[1], Crc\_Length: Length-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(DataID, Crc\_Length: 1, Crc\_StartValue8: 0xff, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(0, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

Offset > 0

[TRUE] [FALSE]

CoumptedCRC ^= 0xFF

<span id="page-177-2"></span>**Figure 6.104: E2E Profile 11 Forward step "Compute CRC"**

The function E2E\_P11Check performs the actions as specified by the following six

dThe function E2E\_P11Check() shall have the overall behavior as shown in [Figure](#page-178-1)

178 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

switch Config- >DataIDMode

[case E2E\_P11\_DATAID\_NIBBLE]

DataID = Config- >DataID

[FALSE]

Offset = Config->CRCOffset / 8

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data[0], Crc\_Length: Offset, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

ComputedCRC= Crc\_CalculateCRC8(DataID>>8 & 0xFF, Crc\_Length: 1, Crc\_StartValue8: computedCRC, Crc\_IsFirstCall: FALSE)

uint8 ComputedCRC= Crc\_CalculateCRC8(DataID, Crc\_Length: 1, Crc\_StartValue8: 0xFF, Crc\_IsFirstCall: FALSE)

if ForwardStatus == E2E\_P\_ERROR

[TRUE]

DataID = Config- >DataID+1

[case E2E\_P11\_DATAID\_BOTH]

E2E\_P11Forward()

<span id="page-177-0"></span>**6.12.3 E2E\_P11Check**

diagrams in this section.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-177-1"></span>**[PRS\_E2E\_00516]**

[6.105.](#page-178-1)c

ComputedCRC= Crc\_CalculateCRC8(Crc\_DataPtr:&Data [Offset+1], Crc\_Length: Length-Offset-1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

E2E\_P11Check(Config, State, Data,

input] [input

[wrong

return

E2E\_E\_INPUTERR\_WRONG

Length)

NewDataAvailable == TRUE

Read Counter

Read DataIDNibble

Verify inputs of the check function

ok]

Read CRC

Compute CRC

Do checks

<span id="page-178-1"></span>return E2E\_E\_OK

**Figure 6.105: E2E Profile 11 Check**

dThe step "Verify inputs of the check function" in E2E\_P11Check() shall behave as

179 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-178-0"></span>**[PRS\_E2E\_00517]**

shown in [Figure](#page-179-1) [6.106.](#page-179-1)c

E2E\_E\_INPUTERR\_NULL

[null input]

[FALSE]

wrong input

[FALSE]

[FALSE]

(Config != NULL) && (State != NULL)

Length == Config->DataLength/8

Data != NULL

  -

(Data != NULL && Length != 0) || (Data == NULL && Length == 0)

input ok

**Figure 6.106: E2E Profile 11 Check step "Verify inputs of the check function"**

dThe step "Read DataIDNibble" in E2E\_P11Check() shall behave as shown in [Figure](#page-180-2)

180 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

NewDataAvailable = TRUE

[TRUE]

[TRUE]

[TRUE]

[TRUE]

NewDataAvailable = FALSE

E2E\_P11Check()

- - - 

[FALSE]

<span id="page-179-1"></span>null input

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-179-0"></span>**[PRS\_E2E\_00582]**

[6.107.](#page-180-2)c

 

[FALSE]

 

> -

 " #\$%&& " #\$'

 -

" #\$%&& " #\$'

 -

 

 -

 

!

Copy DataIDNibble from bit-position Config->NibbleOffset in Data in Little Endian order to uint8 local variable ReceivedNibble

Copy nibble from bit-position Config->CounterOffset in Data in Little Endian order to uint8 local variable ReceivedCounter

[TRUE]

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE

<span id="page-180-2"></span>**Figure 6.107: E2E Profile 11 Check step "Read DataIDNibble"**

dThe step "Read Counter" in E2E\_P11Check() shall behave as shown in [Figure](#page-180-3) [6.108.](#page-180-3)c

<span id="page-180-3"></span>**Figure 6.108: E2E Profile 11 Check step "Read Counter"**

dThe step "Read CRC" in E2E\_P11Check() shall behave as shown in [Figure](#page-181-1) [6.109.](#page-181-1)c

181 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

-

-

-

-

 

 

 

  

- 

 - 

!-

 

 ! 

 

 

 

  

- 

 - 

!-

E2E\_P11Check()

[FALSE]

<span id="page-180-0"></span>**[PRS\_E2E\_00518]**

E2E\_P11Check()

<span id="page-180-1"></span>**[PRS\_E2E\_00519]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-181-1"></span>Copy byte Data[Config->CRCOffset/8] to local variable ReceivedCRC

**Figure 6.109: E2E Profile 11 Check step "Read CRC"**

dThe step "Do Checks' in E2E\_P11Check() shall behave as shown in [Figure](#page-182-0) [6.110.](#page-182-0)c

182 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P11Check()

<span id="page-181-0"></span>**[PRS\_E2E\_00521]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

> ReceivedCRC == ComputedCRC

Config->DataIDMode == E2E\_P11\_DATAID\_NIBBLE && (ReceivedNibble != ((Config->DataID>>8) &

TRUE

NewDataAvailable ==

DeltaCounter > 0

>=0)

0x0F))

[FALSE]

Compute local variable DeltaCounter: ReceivedCounter - State->Counter (taking into wrap around 0xE)

[TRUE]

[TRUE]

[TRUE]

[FALSE]

[FALSE]

[FALSE]

[FALSE]

[FALSE]

[TRUE]

[TRUE]

(DeltaCounter <= Config- >MaxDeltaCounter) && (DeltaCounter

DeltaCounter == 1

[TRUE]

State->Status = E2E\_P11STATUS\_OKSOMELOST

State->Counter = ReceivedCounter

State->Status = E2E\_P11STATUS\_OK

State->Status = E2E\_P11STATUS\_ERROR

State->Status = E2E\_P11STATUS\_NONEWDATA

E2E\_P11Check()

State->Status = E2E\_P11STATUS\_REPEATED

<span id="page-182-0"></span>**Figure 6.110: E2E Profile 11 Check step "Do Checks"**

183 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

State->Status = E2E\_P11STATUS\_WRONGSEQUENCE

<span id="page-183-0"></span>**6.12.4 Profile 11 Data Types**

defined in [\[PRS\\_E2E\\_00889\]](#page-183-5).c

<span id="page-183-3"></span>**[PRS\_E2E\_00661]**

<span id="page-183-4"></span>**[PRS\_E2E\_00662]**

[\[PRS\\_E2E\\_00891\]](#page-183-6).c

d

c

d

c

<span id="page-183-1"></span>**6.12.4.1 Profile 11 Protect State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-183-2"></span>**6.12.4.2 Profile 11 Check Status Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-183-5"></span>**[PRS\_E2E\_00889] E2E Profile 11 Protect State Type**

**Name Type Description**

<span id="page-183-6"></span>**[PRS\_E2E\_00891] E2E Profile 11 Check Status Type**

**Member Name Type Description**

dThe E2E\_P11Protect and E2E\_P11Forward functions 'State' shall have the members

Counter Unsigned Integer Counter to be used for protecting the next Data.

dThe E2E\_P11Check functions 'State' shall have the members defined in

Status Enumeration Result of the verification of the Data in this cycle,

184 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

determined by the Check function.

Counter Unsigned Integer Counter of the data in previous cycle.

The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P11Protect() is called, it increments the counter up to 0xFF.

<span id="page-184-0"></span>**6.12.4.3 Profile 11 Check Status Enumeration**

<span id="page-184-2"></span>**[PRS\_E2E\_00892] E2E Profile 11 Check Status Enumeration**

dThe E2E\_P11Check functions 'State->Status' shall consist of the following enumera-

**Type**

E2E\_P11STATUS\_OK OK The checks of the Data in this cycle

E2E\_P11STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P11STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P11STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P11STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P11STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

185 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

which was incremented by 1).

to E2E\_P11STATUS\_REPEATED.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

tion values (see [\[PRS\\_E2E\\_00892\]](#page-184-2)).c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name State**

<span id="page-184-1"></span>**[PRS\_E2E\_00594]**

d

c

ants 1A and 1B, CounterOffset is 8. The offset

order. The offset shall be a multiple of 8. In vari-

querading. There are some constraints on the selection of ID values, described in section "Con-

bytes, alternating, or low byte only of ID in-

ues of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with

ants 11A and 11C, CRCOffset is 0.

figuration constraints on Data IDs".

<span id="page-185-0"></span>**6.12.4.4 Profile 11 Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

have the following members defined in [\[PRS\\_E2E\\_00893\]](#page-185-3).c

<span id="page-185-3"></span>**[PRS\_E2E\_00893] E2E Profile 11 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

**Member Name Type Description**

<span id="page-185-1"></span>**6.12.5 E2E Profile 11 Protocol Examples**

dThe E2E\_P11Protect, E2E\_P11Forward and E2E\_P11Check functions 'Config' shall

CounterOffset Unsigned Integer Bit offset of Counter in MSB first order. In vari-

CRCOffset Unsigned Integer Bit offset of CRC (i.e. since \*Data) in MSB first

DataID Unsigned Integer A unique identifier, for protection against mas-

DataIDNibbleOffset Unsigned Integer Bit offset of the low nibble of the high byte of Data ID. DataIDMode Enumeration Inclusion mode of ID in CRC computation (both

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two counter val-

DataLength Unsigned Integer Length of data, in bits. The value shall be a mul-

The default configuration assumed for the following examples, if not otherwise stated

186 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**E2E\_P11ConfigType field Value** CounterOffset 8 CRCOffset 0 DataID 0x123

cluded).

values 2, 3 or 4.

tiple of 8 and shall be <= 256.

shall be a multiple of 4.

<span id="page-185-2"></span>**[PRS\_E2E\_00663]**

d

c

to be different:

DataIDNibbleOffset 12

DataLength 64 MaxDeltaCounter 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0

**E2E\_P11ProtectStateType field Value** Counter 0

**0**

**1**

**0**

DataIDMode E2E\_P11DATAID\_BOTH

**Table 6.46: E2E Profile 11 protocol example configuration**

**Table 6.47: E2E Profile 11 example state initialization**

**Byte 0 1 2 3 4 5 6 7** 0xcc 0x00 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.48: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 1:

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

Result data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 1:

187 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Byte 0 1 2 3 4 5 6 7** 0x2a 0x10 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.50: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

<span id="page-186-0"></span>**6.12.5.1 DataIDMode set to E2E\_P11DATAID\_NIBBLE**

**Byte 0 1 2 3 4 5 6 7** 0x91 0x01 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.49: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_BOTH, counter**

**Byte 0 1 2 3 4 5 6 7** 0x77 0x11 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.51: E2E Profile 11 protect result DataIDMode = E2E\_P11DATAID\_NIBBLE, counter**

This is a typical use-case for using P11 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. The CRC calculation includes the 8 byte header and then the payload data, excluding the CRC byte itself. "Offset 64" means CRCOffset set to 64, CounterOffset set to 72, DataIDNibbleOffset set to 76. Result

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x7d 0x10 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.52: E2E Profile 11 example protect result with short data and SOME/IP**

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 22 shall provide the following control fields, transmitted at runtime together with

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

188 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

the protected data: Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00894\]](#page-187-3)).c

[RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549](#page-25-0)

*Data*

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3)

<span id="page-187-0"></span>**6.12.5.2 DataIDMode set to E2E\_P11DATAID\_NIBBLE, Offset set to 64**

data of E2E\_P11Protect() with data equals all zeros (0x00), counter = 0:

**Field** *Data (upper header)*

*Nibble |Counter*

<span id="page-187-1"></span>**6.13 Specification of E2E Profile 22**

<span id="page-187-3"></span>**[PRS\_E2E\_00894] E2E Profile 22 mechanisms**

Counter 4 bits. (explicitly sent)

**Control field Description**

**Field** *CRC DataID-*

<span id="page-187-2"></span>**[PRS\_E2E\_00522]**

d

**1**

CRC 8 bits, polynomial in normal form 0x2F (Autosar notation), provided by CRC library. (explicitly sent) Data ID List 16 8 bits values, linked to Counter value. Effectively 16 different

unique system-wide.

The E2E mechanisms can detect the following faults or effects of faults:

Loss, delay, blocking

Data ID + CRC Masquerade and incorrect addressing, insertion

**Placeholder Replacement**

Counter Repetition, loss, insertion, incorrect sequence, blocking

**Table 6.53: Detectable communication faults using Profile 22**

For details of CRC calculation, the usage of start values and XOR values see

P22COUNTER\_LEN 1 (only 4 bits are used, the

P22CALCULATE\_CRC Crc\_CalculateCRC8H2F()

**Table 6.54: Profile 22-specific data**

189 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

15)

maximum counter value is

**E2E Mechanism Detected communication faults**

CRC Corruption, asymmetric information [6](#page-188-1)

The specification of the profile uses the following placeholders:

P22LENGTH\_POS 0 P22LENGTH\_LEN 0 P22COUNTER\_POS 1

P22DATAID\_POS 0 P22DATAID\_LEN 0 P22CRC\_POS 0 P22CRC\_LEN 1

For behavior and flowcharts of E2E Profile 22 see [Section](#page-31-2) [6.3.](#page-31-2)

<span id="page-188-0"></span>Implementation by sender and receiver

<span id="page-188-1"></span>for a set of data protected by same CRC

Transmission on a regular basis and timeout monitoring using E2E-Library [5](#page-188-0)

SWS\_CRCLibrary[\[3\]](#page-15-5).

5

6

c

values, one for each counter value. The Data ID List shall be

<span id="page-189-0"></span>**6.13.1 Header layout**

compatibility to profile 2 bus-layout.

given in bit and a multiple of 8 (full bytes).

header fields - imposed by profile

<span id="page-189-1"></span>**6.13.1.1 Counter**

<span id="page-189-2"></span>**[PRS\_E2E\_00523]**

caller of the E2E Supervision.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

In the E2E Profile 22, the user data layout (of the data to be protected) is not constrained by E2E Profile 22. The total length of transmitted data shall be a multiple of 8 bit (full bytes). Also, as the header only used 12 bit, there are 4 bit unused and

Profile 22 is backward compatible to the bus-layout of profile 2. In addition, the configuration field offset can be used to offset the header fields, then breaking with backward-

<span id="page-189-3"></span>**Figure 6.111: E2E Profile22 header with offset 0**

The [Figure](#page-189-3) [6.111](#page-189-3) above shows Profile 22 with offset configured with 0. Offset is always

<span id="page-189-4"></span>**Figure 6.112: E2E Profile22 header with offset 0 and bit order MSB**

For comparability to the figures of profile 2 in [Figure](#page-189-4) [6.112](#page-189-4) the bit order is added. The

1. Little Endian (least significant byte first) applicable for both implicit and explicit

2. MSB First (most significant bit within byte first) - imposed by Flexray/CAN bus.

In E2E Profile 22, the counter is initialized, incremented, reset and checked by E2E profile check and protect functions. The counter is not manipulated or used by the

dIn E2E Profile 22, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every

190 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E header fields (e.g. CRC) are encoded like in CAN and FlexRay, i.e.:

available for user data in the byte where the 4 bit of the counter are placed.

subsequent send request. When the counter reaches the maximum value (0x0F), then

The above requirements are specified in more details by the UML diagrams in the

The unique Data ID List is used to verify the identity of each transmitted safety-related

dIn the E2E Profile 22, the Data ID shall be implicitly transmitted, by adding the Data

dIn the E2E profiles 2 and 22, the Data ID Lists shall be globally unique within the network of communicating system (made of several ECUs each sending different data.)c

In case of usage of E2E Supervision for protecting data elements (i.e invocation from RTE), due to multiplicity of communication (1:1 or 1:N), a consumer of a data element expects only a specific data element, which is checked by E2E Supervision using Data

In case of usage of E2E Supervision for protecting messages (i.e. invocation from COM), the receiver COM expects at a reception only a specific message, which is

E2E Profile 22 uses an 8-bit CRC, to ensure a sufficient detection rate and sufficient

191 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Hamming Distance. The CRC polynomial is the same as used in profile 2.

Note that the counter value 0x0F is not reserved as a special invalid value.

it shall restart with 0 for the next send request.c

following document sections.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

checked by E2E Supervision using Data ID.

In Profile 22 there is no explicit transmission of the length.

ID after the user data in the CRC calculation.c

<span id="page-190-0"></span>**6.13.1.2 Data ID**

<span id="page-190-3"></span>**[PRS\_E2E\_00524]**

<span id="page-190-4"></span>**[PRS\_E2E\_00525]**

<span id="page-190-1"></span>**6.13.1.3 Length**

<span id="page-190-2"></span>**6.13.1.4 CRC**

ID.

data element.

<span id="page-191-2"></span>**[PRS\_E2E\_00526]**

<span id="page-191-3"></span>**[PRS\_E2E\_00527]**

Data ID from the Data ID List.c

<span id="page-191-0"></span>**6.13.2 Creation of E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-191-1"></span>**6.13.2.1 E2E\_P22Protect**

grams in this section.

<span id="page-191-4"></span>**[PRS\_E2E\_00528]**

[6.113.](#page-192-3)c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539,](#page-22-0) [RS\\_E2E\\_08531](#page-21-0)

dE2E Profile 22 shall use the Crc\_CalculateCRC8H2F() function of the SWS CRC Supervision for calculating the CRC (Polynomial 0x2F, see also SWS\_E2E\_00117)c

dIn E2E Profile 22, the CRC shall be calculated over the entire E2E header (excluding the CRC byte), including the user data extended at the end with the corresponding

The function E2E\_P22Protect() performs the steps as specified by the following dia-

dThe function E2E\_P22Protect() shall have the overall behavior as shown in [Figure](#page-192-3)

E2E\_P22Protect(Config, State, Data,

[wrong input]

return

E2E\_E\_INPUTERR\_WRONG

Length)

Write Counter

Compute offset

[input ok]

Compute CRC

Verify inputs of the protect function

Increment Counter

**Figure 6.113: E2E Profile 22 Protect**

dThe step "Verify inputs of the protect function" in E2E\_P22Protect() shall behave as

dThe step "Compute Offset of the protect function" in E2E\_P22Protect(),

dThe step "Write Counter" in E2E\_P22Protect() and E2E\_P22Forward() shall behave

193 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P22Forward() and E2E\_P22Check() shall behave as shown in [Figure](#page-35-3) [6.4.](#page-35-3)c

Write CRC

Compute CRC - DataID

<span id="page-192-3"></span>return E2E\_E\_OK

return

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-192-0"></span>**[PRS\_E2E\_00529]**

shown in [Figure](#page-35-2) [6.3.](#page-35-2)c

<span id="page-192-1"></span>**[PRS\_E2E\_00530]**

as shown in [Figure](#page-193-4) [6.114.](#page-193-4)c

E2E\_E\_INPUTERR\_NULL

<span id="page-192-2"></span>**[PRS\_E2E\_01253] Compute Offset of Protect Function**

[null input]

> -

 

- 

- 

Copy lower 4 bits of State->Counter to data array at bit position Config- >Offset+8

<span id="page-193-4"></span>**Figure 6.114: E2E Profile 22 Protect step "Write Counter"**

dThe step "Compute CRC" in E2E\_P22Protect(), E2E\_P22Forward() and in

dThe step "Compute CRC - Data ID" in E2E\_P22Protect() and E2E\_P22Check() shall

<span id="page-193-5"></span>**Figure 6.115: E2E Profile 22 Protect and Check step "Compute CRC - Data ID"**

dThe step "Write CRC" in E2E\_P22Protect() and E2E\_P22Forward() shall behave as

dThe step "Increment Counter" in E2E\_P22Protect() and E2E\_P22Forward() shall be-

194 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Counter = State->Counter

ComputedCRC=Crc\_CalculateCRC8H2F(Config->DataIDList [Counter], Crc\_Length:1, Crc\_StartValue8: ComputedCRC, Crc\_isFirstCall: FALSE)

<span id="page-193-3"></span>**[PRS\_E2E\_01254] Compute CRC - Data ID (Protect and Check Function)**

E2E\_P22Protect()

<span id="page-193-0"></span>**[PRS\_E2E\_00531]**

<span id="page-193-1"></span>**[PRS\_E2E\_00532]**

shown in [Figure](#page-38-3) [6.9.](#page-38-3)c

<span id="page-193-2"></span>**[PRS\_E2E\_00533]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

have as shown in [Figure](#page-38-4) [6.10.](#page-38-4)c

behave as shown in [Figure](#page-193-5) [6.115.](#page-193-5)c

E2E\_P22Check shall behave as shown in [Figure](#page-37-2) [6.8.](#page-37-2)c

E2E\_P22Check()

E2E\_P22Protect()

<span id="page-194-0"></span>**6.13.2.2 E2E\_P22Forward**

<span id="page-194-1"></span>**[PRS\_E2E\_00635]**

[6.116.](#page-194-2)c

by the following diagrams in this section.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

return

E2E\_E\_INPUTERR\_NULL

• "Compute Offset" see [\[PRS\\_E2E\\_01253\]](#page-192-2)

• "Compute CRC" see [\[PRS\\_E2E\\_00531\]](#page-193-0)

• "Increment Counter" see [\[PRS\\_E2E\\_00533\]](#page-193-2)

Following steps are described in Section in Section [6.13.2.1](#page-191-1)

[null input]

The E2E\_P22Forward() function of E2E Profile 22 is called by a SW-C in order to protect its application data and forward an received E2E-Status for use cases like translation of signal based to service oriented communication. If the received E2E status equals E2E\_P\_OK the behavior of the function shall be the same like E2E\_P22Protect(). The function E2E\_P22Forward() performs the steps as specified

dThe function E2E\_P22Forward() shall have the overall behavior as shown in [Figure](#page-194-2)

Compute CRC

Write CRC

Compute CRC - DataID

Increment Counter

**Figure 6.116: E2E Profile 22 Forward**

195 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-194-2"></span>return E2E\_E\_OK

return

[wrong input]

E2E\_E\_INPUTERR\_WRONG

Write Counter

Compute offset

[input ok]

Verify inputs of the protect function

E2E\_P22Forward(Config, State, Data,

Length, FowardStatus)

• "Write CRC" see [\[PRS\\_E2E\\_00532\]](#page-193-1)

dThe step "Verify inputs of the forward function" in E2E\_P22Forward() shall behave as

dThe step "Write Counter" in E2E\_P22Forward() shall behave as shown in [Figure](#page-195-3)

if ForwardStatus == E2E\_P\_WRONGSEQUENCE

State->Counter = State->Counter + Config->MaxDeltaCounter

[TRUE]

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_P22Forward()

State->Counter--

[TRUE]

if ForwardStatus == E2E\_P\_REPEATED

-

 

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

[Figure](#page-196-3) [6.118.](#page-196-3)c

-

 -

 

> 

[FALSE] [FALSE]

<span id="page-195-3"></span>Copy lower 4 bits of State->Counter to data array at bit position Config->Offset +8

**Figure 6.117: E2E Profile 22 Forward step "Write Counter"**

dThe step "Compute CRC - Data ID" in E2E\_P22Forward() shall behave as shown in

196 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

-

-

-

 !" -

-

&'"() 

 #\$

 

! 

%

 

<span id="page-195-2"></span>**[PRS\_E2E\_01255] Compute CRC - Data ID (Forward Function)**

<span id="page-195-0"></span>**[PRS\_E2E\_00636]**

shown in [Figure](#page-40-2) [6.12.](#page-40-2)c

<span id="page-195-1"></span>**[PRS\_E2E\_00637]**

[6.117.](#page-195-3)c

if ForwardStatus == E2E\_P\_ERROR

[FALSE] [TRUE]

DataID=Config->DataIDList[Counter] DataID=Config->DataIDList

ComputedCRC=Crc\_CalculateCRC8H2F(DataID, Crc\_Length: 1, Crc\_StartValue8: ComputedCRC, Crc\_IsFirstCall: FALSE)

<span id="page-196-3"></span>**Figure 6.118: E2E Profile 22 Forward step "Compute CRC - Data ID"**

The function E2E\_P22Check performs the actions as specified by the following dia-

dThe function E2E\_P22Check() shall have the overall behavior as shown in [Figure](#page-197-2)

197 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[Counter]+1

E2E\_P22Forward()

<span id="page-196-0"></span>**6.13.3 Evaluation of E2E-Header**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-196-1"></span>**6.13.3.1 E2E\_P22Check**

grams in this section.

<span id="page-196-2"></span>**[PRS\_E2E\_00534]**

[6.119.](#page-197-2)c

Counter = State->Counter

E2E\_P22Check(Config, State, Data,

[wrong input]

Length)

NewDataAvailable == TRUE

Read Counter

Compute offset

Verify inputs of the check function

> [input ok]

Read CRC

Compute CRC

Do checks

Compute CRC - DataID

return

E2E\_E\_INPUTERR\_WRONG

<span id="page-197-2"></span>return E2E\_E\_OK

**Figure 6.119: E2E Profile 22 Check**

dThe step "Verify inputs of the check function" in E2E\_P22Check() shall behave as

dThe step "Read Counter" in E2E\_P22Check() shall behave as shown in [Figure](#page-198-6) [6.120.](#page-198-6)c

198 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

return

<span id="page-197-0"></span>**[PRS\_E2E\_00535]**

shown in [Figure](#page-43-2) [6.16.](#page-43-2)c

<span id="page-197-1"></span>**[PRS\_E2E\_00536]**

E2E\_E\_INPUTERR\_NULL

[null input]

[FALSE]

Following steps are described in Section in Section [6.13.2.1](#page-191-1)

• "Compute CRC - Data ID" see [\[PRS\\_E2E\\_01254\]](#page-193-3)

• "Compute Offset" see [\[PRS\\_E2E\\_01253\]](#page-192-2)

• "Compute CRC" see [\[PRS\\_E2E\\_00531\]](#page-193-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

 ! "

Copy 4 bit counter value from bit-position Config->Offset+8 in Data in Little Endian order to uint8 local variable Counter

-

-

<span id="page-198-6"></span>**Figure 6.120: E2E Profile 22 Check step "Read Counter"**

dThe step "Read CRC" in E2E\_P22Check() shall behave as shown in [Figure](#page-45-3) [6.20.](#page-45-3)c

dThe step "Do Checks' in E2E\_P22Check() shall behave as shown in [Figure](#page-46-4) [6.21.](#page-46-4)c

dThe E2E\_P22Protect, E2E\_P22Forward and E2E\_P22Check functions 'Config' shall

MinDataLength Unsigned Integer Length of Data, in bits. The value shall be a mul-

199 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

DataLength.

 

-

  - 

tiple of 8. It shall be : MinDataLength >= Offset+(2\*8). The value must be the same as Max-

E2E\_P22Check()

<span id="page-198-4"></span>**[PRS\_E2E\_00537]**

<span id="page-198-5"></span>**[PRS\_E2E\_00539]**

<span id="page-198-2"></span>**[PRS\_E2E\_00666]**

d

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-198-1"></span>**6.13.4.1 Profile 22 Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

have the following members defined in [\[PRS\\_E2E\\_00898\]](#page-198-3).c

<span id="page-198-3"></span>**[PRS\_E2E\_00898] E2E Profile 22 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

**Member Name Type Description**

<span id="page-198-0"></span>**6.13.4 Profile 22 Data Types**

0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10

tiple of 8. In Profile 22 the value must be the

An array of appropriately chosen Data IDs for

counter values of two consecutively received

bits. It shall be: 0 <= Offset <= DataLength-(2\*8).

same as MinDataLength.

protection against masquerading.

MaxDataLength Unsigned Integer Length of Data, in bits. The value shall be a mul-

MaxDeltaCounter Unsigned Integer Initial maximum allowed gap between two

Offset Unsigned Integer Offset of the E2E header in the Data[] array in

DataIDList 0x01, 0x02, 0x03, 0x04,

**Table 6.55: E2E Profile 22 protocol example configuration**

**Table 6.56: E2E Profile 22 example state initialization**

Result data of E2E\_P22Protect() with data equals all zeros (0x00), counter starting

 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x1b 0x01 0x00 0x00 0x00 0x00 0x00 0x00 0x98 0x02 0x00 0x00 0x00 0x00 0x00 0x00 0x31 0x03 0x00 0x00 0x00 0x00 0x00 0x00 0x0d 0x04 0x00 0x00 0x00 0x00 0x00 0x00 0x18 0x05 0x00 0x00 0x00 0x00 0x00 0x00 0x9b 0x06 0x00 0x00 0x00 0x00 0x00 0x00 0x65 0x07 0x00 0x00 0x00 0x00 0x00 0x00 5

200 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**0 1 2 3 4 5 6 7**

**E2E\_P22ConfigType field Value** MinDataLength, MaxDataLength, DataLength 64

MaxDeltaCounter 1 MaxNoNewOrRepeatedData 15 SyncCounterInit 0 Offset 0

**E2E\_P22ProtectStateType field Value** Counter 0

**Counter Byte**

valid Data.

DataIDList Unsigned Integer

<span id="page-199-0"></span>**6.13.5 E2E Profile 22 Protocol Examples**

c

with 0:

Array

4

 0x08 0x08 0x00 0x00 0x00 0x00 0x00 0x00 0x1d 0x09 0x00 0x00 0x00 0x00 0x00 0x00 0x9e 0x0a 0x00 0x00 0x00 0x00 0x00 0x00 0x37 0x0b 0x00 0x00 0x00 0x00 0x00 0x00 0x0b 0x0c 0x00 0x00 0x00 0x00 0x00 0x00 0x1e 0x0d 0x00 0x00 0x00 0x00 0x00 0x00 0x9d 0x0e 0x00 0x00 0x00 0x00 0x00 0x00 0xcd 0x0f 0x00 0x00 0x00 0x00 0x00 0x00 **Table 6.57: E2E Profile 22 example protect result**

This is a typical use-case for using P22 with SOME/IP serializer, which puts an 8 byte header in front of the serialized user data. Result data of E2E\_P22Protect() with data

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 8 9 10 11 12 13 14 15 Data** 0x14 0x01 0x00 0x00 0x00 0x00 0x00 0x00

**Table 6.58: E2E Profile 22 example protect result with short data and SOME/IP**

dProfile 44 shall provide the following control fields, transmitted at runtime together with

201 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

the protected data: Length, Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00906\]](#page-200-3)).c

*Data*

**0 1 2 3 4 5 6 7**

**Counter Byte**

<span id="page-200-0"></span>**6.13.5.1 Offset set to 64**

equals all zeros (0x00), counter = 1:

**Field** *CRC DataID*

<span id="page-200-2"></span>**[PRS\_E2E\_00707]**

d

**Field** *Data (upper header)*

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

Length 16 bits, to support dynamic-size data.

*|Counter*

<span id="page-200-1"></span>**6.14 Specification of E2E Profile 44**

<span id="page-200-3"></span>**[PRS\_E2E\_00906] E2E Profile 44 mechanisms**

**Control field Description**

Counter 16-bits.

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-201-0"></span>**6.14.1 Header Layout**

protected is multiple of 1 byte.

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided

For details of CRC calculation, the usage of start values and XOR values see

P44CALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.59: Profile 44-specific data**

In the E2E Profile 44, the user data layout (of the data to be protected) is not constrained by E2E Profile 44 - there is only a requirement that the length of data to be

**Figure 6.121: E2E Profile 44 Header**

The bit numbering shown above represents the order in which bits are transmitted. The

202 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCP/IP.

by CRC library.

Data ID 32-bits, unique system-wide.

The specification of the profile uses the following placeholders:

P44LENGTH\_POS 0 P44LENGTH\_LEN 2 P44COUNTER\_POS 2 P44COUNTER\_LEN 2 P44DATAID\_POS 4 P44DATAID\_LEN 4 P44CRC\_POS 8 P44CRC\_LEN 4

For behavior and flowcharts of E2E Profile 44 see [Section](#page-31-2) [6.3.](#page-31-2)

The header of the E2E Profile 44 has one fixed layout, as follows:

1. Big Endian (most significant byte first) - imposed by profile

E2E header fields (e.g. E2E Counter) are encoded as:

**Placeholder Replacement**

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that DataLength is >= MinDataLength. The value shall be >= 12\*8 and <=

checks that DataLength is <= MaxDataLength. The value shall be <= 65535\*8 and

counter values of two consecutively re-

MaxDataLength

>= MinDataLength.

ceived valid Data.

2. LSB First (least significant bit within byte first) - imposed by TCP/IP bus

the offset of the entire E2E header.

<span id="page-202-2"></span>**[PRS\_E2E\_00735]**

d

c

to be different:

<span id="page-202-0"></span>**6.14.2 Profile 44 Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-202-3"></span>**[PRS\_E2E\_00907] E2E Profile 44 Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-202-1"></span>**6.14.3 E2E Profile 44 Protocol Examples**

**Member Name Type Description**

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P44Protect, E2E\_P44Forward and E2E\_P44Check functions 'Config' shall have the following members defined in [\[PRS\\_E2E\\_00907\]](#page-202-3). The current DataLength

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

The default configuration assumed for the following examples, if not otherwise stated

203 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

shall be a multiple of 8 as well as the MaxDataLength and MinDataLength.c

**E2E\_P44ConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 0000

**E2E\_P44ProtectStateType field Value** Counter 0

**Field** *Length Counter DataID*

**Field** *CRC Data*

**Field** *Length Counter DataID*

**Field** *CRC Data*

(as with SOME/IP header use case), datalength = 24, counter = 0:

**Field** *Data (upper header)*

actual data bytes), offset = 0, counter = 0:

**Table 6.60: E2E Profile 44 protocol example configuration**

**Table 6.61: E2E Profile 44 example state initialization**

Result data of E2E\_P44Protect() with short data length (length 16 bytes, means 4

**Byte 1 2 3 4 5 6 7 8 Data** 0x00 0x10 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 9 10 11 12 13 14 15 16 Data** 0x86 0x2b 0x05 0x56 0x00 0x00 0x00 0x00

**Table 6.62: E2E Profile 44 example short**

Result data of E2E\_P44Protect() with minimum data length (4 data bytes), offset = 64

**Byte 1 2 3 4 5 6 7 8 Data** 0x00 0x00 0x00 0x00 0x00 0x00 0x00 0x00

**Byte 9 10 11 12 13 14 15 16 Data** 0x00 0x18 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 17 18 19 20 21 22 23 24 Data** 0x69 0xd7 0x50 0x2e 0x00 0x00 0x00 0x00

**Table 6.63: E2E Profile 44 example short with SOME/IP use case**

204 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

MinDataLength 96 MaxDataLength 524280 MaxDeltaCounter 1

<span id="page-204-0"></span>**6.15 Specification of E2E Profile 76**

<span id="page-204-2"></span>**[PRS\_E2E\_01318] Profile 76 Mechanisms**

the protected data: Counter, CRC (see [Table](#page-204-3) [6.64\)](#page-204-3).c

<span id="page-204-3"></span>**Control field Description** Counter 5 bits.

and addressing errors can still be detected.

The specification of the profile uses the following placeholders:

P76COUNTER\_POS 0 P76COUNTER\_LEN 1 P76CRC\_POS 1 P76CRC\_LEN 4

and the length of data to be protected is multiple of 1 byte.

**Placeholder Replacement**

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-204-1"></span>**6.15.1 Header Layout**

*Upstream requirements:* [RS\\_E2E\\_08527,](#page-19-2) [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533,](#page-21-3)

dProfile 76 shall provide the following control fields, transmitted at runtime together with

CRC 32 bits, polynomial in normal form 0x6938392D, provided

Data ID This profile does not use Data ID in the profile header and

**Table 6.64: E2E Profile 76 Control Fields**

P76 in the current version does not use an E2E Data ID. The reason is that SAE J1939- 76 currently does not require the CRC to be calculated over the PGN and the source address, which together have the role of a Data ID. But the underlying J1939Fscp module ensures a correct sequence of SHM and SDM, so that most masquerading

For details of CRC calculation, the usage of start values and XOR values see

P76CALCULATE\_CRC Crc\_CalculateCRC32\_J1939()

**Table 6.65: Profile 76 specific data**

In the E2E Profile 76, the data to be protected is between 1 and 8 bytes payload data

205 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

not as input for CRC calculation.

by CRC library.

[RS\\_E2E\\_08543,](#page-24-0) [RS\\_E2E\\_08544,](#page-24-1) [RS\\_E2E\\_08545,](#page-24-2) [RS\\_E2E\\_08546,](#page-24-3) [RS\\_E2E\\_08547,](#page-24-4) [RS\\_E2E\\_08548,](#page-24-5) [RS\\_E2E\\_08549,](#page-25-0) [RS\\_E2E\\_08550](#page-25-1)

> Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCP/IP.

*Status:* DRAFT

The header of the E2E Profile 76 has one fixed layout, as follows:

1. Little Endian (least significant byte first) - imposed by profile

The header is placed upfront of the message.

<span id="page-205-4"></span>**[PRS\_E2E\_01400] Profile 76 Initialization of counter**

In Profile 76 there is no explicit transmission of the length.

<span id="page-205-3"></span>**[PRS\_E2E\_01401] Profile 76 CRC Calculation Algorithm**

culating the CRC (Polynomial: 0X6938392D; Autosar notation).c

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08539](#page-22-0)

<span id="page-205-0"></span>**6.15.1.1 Counter**

<span id="page-205-1"></span>**6.15.1.2 Length**

<span id="page-205-2"></span>**6.15.1.3 CRC**

Hamming Distance.

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

it shall restart with 0 for the next send request.c

**Figure 6.122: E2E Profile 76 Header**

In E2E Profile 76, the counter is initialized, incremented, reset and checked by E2E profile. The counter is not manipulated or used by the caller of the E2E Supervision.

dIn E2E Profile 76, on the sender side, for the first transmission request of a data element the counter shall be initialized with 0 and shall be incremented by 1 for every subsequent send request. When the counter reaches the maximum value (0x1F), then

E2E Profile 76 uses a 32-bit CRC, to ensure a sufficient detection rate and sufficient

dE2E Profile 76 shall use the Crc\_CalculateCRC SAE J1939-76 CRC function for cal-

206 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

2. E2E counter is stored in lower 5 bits. Higher 3 bits of byte are set to 0.

<span id="page-206-2"></span>**[PRS\_E2E\_01402] Profile 76 CRC Calculation over E2E Header**

the CRC bytes), including the user data extended at the end.c

dIn E2E Profile 76, the CRC shall be calculated over the entire E2E header (excluding

The function E2E\_P76Protect() performs the steps as specified by the following dia-

dThe function E2E\_P76Protect() shall have the overall behavior as shown in

E2E\_P76Protect(Config, State, Data,

return

E2E\_E\_INPUTERR\_WRONG

[wrong input]

c

Length)

Write Counter

Verify inputs of the protect function

Compute CRC

Write CRC

Increment Counter

return E2E\_E\_OK

**Figure 6.123: E2E Profile 76 Protect**

207 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

*Upstream requirements:* [RS\\_E2E\\_08539,](#page-22-0) [RS\\_E2E\\_08531](#page-21-0)

*Status:* DRAFT

<span id="page-206-0"></span>**6.15.2 Creation of the E2E-Header**

<span id="page-206-3"></span>**[PRS\_E2E\_01420] Profile 76 Protect Function**

<span id="page-206-1"></span>**6.15.2.1 E2E\_P76Protect**

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01421\]](#page-206-4).c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-206-4"></span>**[PRS\_E2E\_01421] E2E Profile 76 Protect**

[null input]

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

return

E2E\_E\_INPUTERR\_NULL

grams.

d

c

<span id="page-207-0"></span>**[PRS\_E2E\_01422] Profile 76 Verification of Inputs of Protect Function**

<span id="page-207-4"></span>**[PRS\_E2E\_01434] E2E Profile 76 Protect step "Write Counter"**

dThe step "Verify inputs of the protect function" in E2E\_P76Protect() shall behave as

dThe step "Write Counter" in E2E\_P76Protect() shall behave as shown in

Copy parameter State->Counter to bytstring Data.

Set upper 3 bits of byte 0 in data to 0.

**Figure 6.124: E2E Profile 76 Protect step "Write Counter"**

dThe step "Compute CRC" in E2E\_P76Protect() and in E2E\_P76Check shall behave

208 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-207-3"></span>**[PRS\_E2E\_01428] E2E Profile 76 Protect and Check step "Compute CRC"**

*Status:* DRAFT

shown in [\[PRS\\_E2E\\_01210\]](#page-35-0).c

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01434\]](#page-207-4).c

d

d

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_P76Protect()

 -- 

<span id="page-207-2"></span>**[PRS\_E2E\_01427] Profile 76 Compute CRC**

*Status:* DRAFT

as shown in [\[PRS\\_E2E\\_01428\]](#page-207-3).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

 

<span id="page-207-1"></span>**[PRS\_E2E\_01424] Profile 76 Write Counter**

c

ComputedCRC = CrcCalculateCrc\_J1939 (Crc\_DataPtr: &Data[4], Crc\_Length: Length -5, Crc\_StartValue: ComputedCRC, Crc\_IsFirstCall: FALSE)

**Figure 6.125: E2E Profile 76 Protect and Check step "Compute CRC"**

dThe step "Write CRC" in E2E\_P76Protect() shall behave as shown in

dThe step "Increment Counter" in E2E\_P76Protect() shall behave as shown in

209 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-208-2"></span>**[PRS\_E2E\_01431] E2E Profile 76 Protect step "Increment Counter CRC"**

uint32 ComputedCRC = Crc\_CalculateCrc32\_J1939(Crc\_DataPtr: &Data, Crc\_Length: 1, Crc\_StartValue32: 0xFFFF FFFF, Crc\_IsFirstCall: TRUE)

E2E\_P76Protect()

E2E\_P76Check()

<span id="page-208-0"></span>**[PRS\_E2E\_01429] Profile 76 Write CRC**

<span id="page-208-1"></span>**[PRS\_E2E\_01430] Profile 76 Increment Counter**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01216\]](#page-38-1).c

[\[PRS\\_E2E\\_01431\]](#page-208-2).c

d

c

E2E\_P76Protect()

<span id="page-209-0"></span>**6.15.3 Evaluation of the E2E-Header**

<span id="page-209-2"></span>**[PRS\_E2E\_01403] Profile 76 Check function**

<span id="page-209-1"></span>**6.15.3.1 E2E\_P76Check**

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01404\]](#page-209-3).c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-209-3"></span>**[PRS\_E2E\_01404] E2E Profile 76 Check**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

grams.

d

State->Counter++

**Figure 6.126: E2E Profile 76 Protect step "Increment Counter"**

The function E2E\_P76Check() performs the actions as specified by the following dia-

dThe function E2E\_P76Check() shall have the overall behavior as shown in

210 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

- 

 

 

 

c

E2E\_P76Check(Config, State, Data,

[wrong input]

NewDataAvailable ==

return

E2E\_E\_INPUTERR\_WRONG

Length)

TRUE

Read Counter

Verify inputs of the check function

> [input ok]

Read CRC

Compute CRC

Do checks

return E2E\_E\_OK

**Figure 6.127: E2E Profile 76 Check**

dThe step "Verify inputs of the check function" in E2E\_P76Check() shall behave as

dThe step "Read Counter" in E2E\_P76Check() shall behave as shown in

dThe step "Read CRC" in E2E\_P76Check() shall behave as shown in

211 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-210-0"></span>**[PRS\_E2E\_01405] Profile 76 Verification of inputs of Check function**

return

*Status:* DRAFT

shown in [\[PRS\\_E2E\\_01222\]](#page-43-0).c

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01224\]](#page-44-0).c

[\[PRS\\_E2E\\_01226\]](#page-45-0).c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-210-2"></span>**[PRS\_E2E\_01407] Profile 76 Read CRC**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_E\_INPUTERR\_NULL

<span id="page-210-1"></span>**[PRS\_E2E\_01406] Profile 76 Read Counter**

[null input]

[FALSE]

<span id="page-211-1"></span>**[PRS\_E2E\_01433] Profile 76 Compute CRC**

<span id="page-211-0"></span>**[PRS\_E2E\_01408] Profile 76 Perform checks**

dThe step "Compute CRC" in E2E\_P76Check() shall behave as shown in

dThe step "Do Checks' in E2E\_P76Check() shall behave as shown in

212 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01428\]](#page-207-3).c

[\[PRS\\_E2E\\_01436\]](#page-212-0).c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

> ReceivedCRC == ComputedCRC

TRUE

[TRUE]

NewDataAvailable ==

(DeltaCounter <= Config- >MaxDeltaCounter) && (DeltaCounter

> -

"

" -

-

 

\$%&-'!-" -

# -

! --

c

 -!

\$

  
 -!

' 

>=0)

Compute local variable DeltaCounter: ReceivedCounter - State->Counter

[TRUE]

[TRUE]

State->Status = E2E\_P76STATUS\_OK

[TRUE]

[FALSE]

State->Counter = ReceivedCounter

DeltaCounter > 0

DeltaCounter == 1

<span id="page-212-0"></span>**[PRS\_E2E\_01436] E2E Profile 76 Check**

State->Status = E2E\_P76STATUS\_ERROR

> State->Status = E2E\_P76STATUS\_REPEATED

> > State->Status = E2E\_P76STATUS\_OKSOMELOST

**Figure 6.128: E2E Profile 76 Do Checks**

213 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[FALSE]

[FALSE]

State->Status = E2E\_P76STATUS\_WRONGSEQUENCE

[FALSE]

[FALSE]

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Status:* DRAFT

E2E\_P76Check()

State->Status = E2E\_P76STATUS\_NONEWDATA

d

Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P76Protect() is called, it incre-

cycle, determined by the Check function.

ments the counter up to 0x1F.

<span id="page-213-0"></span>**6.15.4 Profile Data Types**

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01410\]](#page-213-4).c

d

c

d

<span id="page-213-1"></span>**6.15.4.1 Profile 76 Protect State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-213-2"></span>**6.15.4.2 Profile 76 Check State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Status:* DRAFT

*Status:* DRAFT

[\[PRS\\_E2E\\_01412\]](#page-213-6).c

<span id="page-213-5"></span>**[PRS\_E2E\_01411] Profile 76 Check Function**

<span id="page-213-6"></span>**[PRS\_E2E\_01412] E2E Profile 76 Check State Type**

**Member Name State Type Description**

<span id="page-213-3"></span>**[PRS\_E2E\_01409] Profile 76 Protect Function**

<span id="page-213-4"></span>**[PRS\_E2E\_01410] E2E Profile 76 Protect State Type**

**Name State Type Description**

dThe E2E\_P76Protect function 'state' shall have the members defined in

Counter Unsigned Integer Counter to be used for protecting the next

dThe E2E\_P76Check functions 'State' shall have the members defined in

Counter Unsigned Integer Counter of the data in previous cycle. Status Enumeration Result of the verification of the Data in this

c

d

c

<span id="page-214-0"></span>**6.15.4.3 Profile 76 Check Status Enumeration**

lowing enumeration values (see [\[PRS\\_E2E\\_01414\]](#page-214-2)).c

<span id="page-214-2"></span>**[PRS\_E2E\_01414] E2E Profile 76 Check Status Enumeration**

dThe E2E\_P76Check functions 'State->Status' enumeration type shall consist the fol-

**Type**

E2E\_P76STATUS\_OK OK The checks of the Data in this cycle

E2E\_P76STATUS\_NONEWDATA Error The Check function has been invoked but

E2E\_P76STATUS\_ERROR Error Error not related to counters occurred (e.g.

E2E\_P76STATUS\_REPEATED Error The checks of the Data in this cycle were

E2E\_P76STATUS\_OKSOMELOST OK The checks of the Data in this cycle

E2E\_P76STATUS\_WRONGSEQUENCE Error The checks of the Data in this cycle were

215 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Description**

wrong Data ID).

configured delta).

lowed delta

tition.

were successful (including counter check,

no new Data is available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar

wrong crc, wrong length, wrong options,

successful, with the exception of the repe-

were successful (including counter check, which was incremented within the allowed

successful, with the exception of counter jump, which changed more than the al-

which was incremented by 1).

to E2E\_P76STATUS\_REPEATED.

<span id="page-214-1"></span>**[PRS\_E2E\_01413] Profile 76 Status**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name State**

*Status:* DRAFT

*Status:* DRAFT

checks that DataLength is >= MinDataLength. The value shall be <= MaxDataL-

checks that DataLength is <= MaxDataLength. The value shall be <= 13\*8 (13 byte) and it shall be >= MinDataLength.

counter values of two consecutively re-

ength and shall be >= 6\*8.

ceived valid Data.

<span id="page-215-0"></span>**6.15.4.4 Profile 76 Configuration Type**

members defined in [\[PRS\\_E2E\\_01416\]](#page-215-3).c

<span id="page-215-1"></span>**6.15.5 E2E Profile 76 Protocol Examples**

*Status:* DRAFT

*Status:* DRAFT

d

c

to be different:

<span id="page-215-2"></span>**[PRS\_E2E\_01415] Profile 76 Configuration**

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537,](#page-22-1) [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537,](#page-22-1) [RS\\_E2E\\_08539](#page-22-0)

**Member Name Type Description**

<span id="page-215-3"></span>**[PRS\_E2E\_01416] E2E Profile 76 Configuration Type**

dThe E2E\_P76Protect and E2E\_P76Check functions 'Config' shall have the following

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.66: E2E Profile 76 protocol example configuration**

**Table 6.67: E2E Profile 76 example state initialization**

216 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**E2E\_P76ConfigType field Value** MinDataLength 48 MaxDataLength 104

**E2E\_P76ProtectStateType field Value** Counter 0

Result data of E2E\_P76Protect() with full data length (length 13 bytes, means 8 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0xC5 0x50 0x53 0x7D 0x00 0x01 0x02

**Byte 8 9 10 11 12 13 14 15**

**Table 6.68: E2E Profile 76 example short with 8 bytes payload**

Result data of E2E\_P76Protect() with full data length (length 13 bytes, means 8 actual

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0xD7 0x71 0x3A 0x27 0x12 0x34 0x56

**Byte 8 9 10 11 12 13 14 15**

**Table 6.69: E2E Profile 76 example short with 8 bytes payload**

dProfile 4m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID, Source ID, Message Type,

CRC 32 bits, polynomial in normal form 0xF4ACFB13, provided

217 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCP/IP.

by CRC library.

**Field** *Counter CRC Payload*

**Field** *Payload unused*

**Field** *Counter CRC Payload*

**Field** *Payload unused*

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

Length 16 bits, to support dynamic-size data.

data bytes, f.e. 0x01 0x02 0x03 .. 0x07 ), counter = 0:

**Data** 0x03 0x04 0x05 0x06 0x07

data bytes, f.e. 0x12 0x34 0x56 ... 0xDE 0xF0), counter = 0:

**Data** 0x87 0x9A 0xBC 0xDE 0xF0

<span id="page-216-0"></span>**6.16 Specification of E2E Profile 4m**

Message Result (see [\[PRS\\_E2E\\_00899\]](#page-216-2)).c

<span id="page-216-2"></span>**[PRS\_E2E\_00899] E2E Profile 4m mechanisms**

**Control field Description**

Counter 16 bits.

<span id="page-216-1"></span>**[PRS\_E2E\_00740]**

d

Data ID 32 bits, unique system-wide.

Source ID 28-bits, unique system-wide.

The specification of the profile uses the following placeholders:

P04MLENGTH\_POS 0 P04MLENGTH\_LEN 2 P04MCOUNTER\_POS 2 P04MCOUNTER\_LEN 2 P04MDATAID\_POS 4 P04MDATAID\_LEN 4 P04MCRC\_POS 8 P04MCRC\_LEN 4 P04MMESSAGE\_POS 12

**Placeholder Replacement**

For behavior and flowcharts of E2E method Profile 4m see [Section](#page-48-0) [6.4.](#page-48-0)

The header of the E2E Profile 4m has one fixed layout, as follows:

**4** E2E Data ID **8** E2E CRC

**12** T R E2E Source ID

**Byte/Bit 0 1 2 3**

**0** E2E Length E2E Counter

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-217-0"></span>**6.16.1 Header Layout**

protected is multiple of 1 byte.

Message Type 2-bits, request (0) vs. response (1).

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message

For details of CRC calculation, the usage of start values and XOR values see

P04MCALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.70: Profile 4m-specific data**

In the E2E Profile 4m, the user data layout (of the data to be protected) is not constrained by E2E Profile 4m - there is only a requirement that the length of data to be

**Table 6.71: E2E Profile 4m Header**

218 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

Type 'request'.

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(16\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that DataLength is >= MinDataLength. The value shall be <= MaxDataL-

checks that DataLength is <= MaxDataLength. The value shall be <= 4096\*8 (4KB) and it shall be >= MinDataLength (see also [\[PRS\\_E2E\\_UC\\_00351\]](#page-264-2)).

counter values of two consecutively re-

ength and shall be >= 16\*8.

ceived valid Data.

Hereby 'T' denotes the E2E Message Type and 'R' denotes the E2E Message Result. The bit numbering shown above represents the order in which bits are transmitted. The

2. LSB First (least significant bit within byte first) - imposed by TCP/IP network

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P04mProtect, E2E\_P04mForward, E2E\_P04mSourceCheck and E2E\_P04mSinkCheck functions "Config" shall have the following members defined in

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

219 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E header fields (e.g. E2E Counter) are encoded as:

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-218-2"></span>**[PRS\_E2E\_00900] E2E Profile 4m Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

**Name Type Description**

the offset of the entire E2E header.

<span id="page-218-1"></span>**[PRS\_E2E\_00852]**

[\[PRS\\_E2E\\_00900\]](#page-218-2).c

d

c

<span id="page-218-0"></span>**6.16.2 Profile 4m Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

<span id="page-219-0"></span>**6.16.3 E2E Profile 4m Protocol Examples**

to be different:

<span id="page-219-1"></span>**6.16.4 Request Example**

<span id="page-219-2"></span>**6.16.5 Response Example**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.72: E2E Profile 4m protocol example configuration**

**Table 6.73: E2E Profile 4m example state initialization**

The result data of an E2E\_P04mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0xae 0x67 0x4c 0xa0 0x00 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.74: E2E Profile 4m example short - request (Message Type =**

The result data of an E2E\_P04mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

220 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

**E2E\_P04mConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 128 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P04mProtectStateType field Value** Counter 0

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.74.](#page-0-0)

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.75.](#page-0-0)

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x85 0x25 0x76 0x19 0x40 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.75: E2E Profile 4m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

The result data of an E2E\_P04mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x23 0x45 0x57 0x0f 0x50 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.76: E2E Profile 4m example short - ERROR reponse (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_ERROR)**

dProfile 7m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID, Source ID, Message Type,

221 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-0-0) [6.76.](#page-0-0)

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

<span id="page-220-1"></span>**6.17 Specification of E2E Profile 7m**

Message Result (see [\[PRS\\_E2E\\_00903\]](#page-221-1)).c

<span id="page-220-2"></span>**[PRS\_E2E\_00783]**

<span id="page-220-0"></span>**6.16.6 Error Response Example**

<span id="page-221-1"></span>**[PRS\_E2E\_00903] E2E Profile 7m mechanisms**

**Control field Description**

Counter 32 bits.

d

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-221-0"></span>**6.17.1 Header Layout**

protected is multiple of 1 byte.

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

Length 32 bits, to support dynamic-size data.

'request'.

The specification of the profile uses the following placeholders:

P07MLENGTH\_POS 8 P07MLENGTH\_LEN 4 P07MCOUNTER\_POS 12 P07MCOUNTER\_LEN 4 P07MDATAID\_POS 16 P07MDATAID\_LEN 4 P07MCRC\_POS 0 P07MCRC\_LEN 8 P07MMESSAGE\_POS 20

**Placeholder Replacement**

P07MCALCULATE\_CRC Crc\_CalculateCRC64()

For behavior and flowcharts of E2E method Profile 7m see [Section](#page-48-0) [6.4.](#page-48-0)

The header of the E2E Profile 7m has one fixed layout, as follows:

**Table 6.77: Profile 8m-specific data**

In the E2E Profile 7m, the user data layout (of the data to be protected) is not constrained by E2E Profile 7m - there is only a requirement that the length of data to be

222 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Data ID 32 bits, unique system-wide. Message Type 2-bits, request (0) vs. response (1).

Source ID 28-bits, unique system-wide.

vided by CRC library.

CRC 64 bits, polynomial in normal form 0x42F0E1EBA9EA3693, pro-

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message Type

For details of CRC calculation, the usage of start values and XOR values see

Note: This CRC polynomial is also known as "CRC-64 (ECMA)".

**Byte/Bit 0 1 2 3**

**0** E2E CRC **4** E2E CRC E2E Length E2E Counter E2E Data ID T R E2E Source ID

E2E header fields (e.g. E2E Counter) are encoded as:

*Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

<span id="page-222-2"></span>**[PRS\_E2E\_00905] E2E Profile 7m Configuration Type** *Upstream requirements:* [RS\\_E2E\\_08528,](#page-19-1) [RS\\_E2E\\_08537](#page-22-1)

**Name Type Description**

the offset of the entire E2E header.

<span id="page-222-1"></span>**[PRS\_E2E\_00851]**

[\[PRS\\_E2E\\_00905\]](#page-222-2).c

d

<span id="page-222-0"></span>**6.17.2 Profile 7m Configuration Type**

1. Big Endian (most significant byte first) - imposed by profile

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

**Table 6.78: E2E Profile 7m Header**

Hereby 'T' denotes the E2E Message Type and 'R' denotes the E2E Message Result. The bit numbering shown above represents the order in which bits are transmitted. The

2. LSB First (least significant bit within byte first) - imposed by TCP/IP network

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P07mProtect, E2E\_P07mForward, E2E\_P07mSourceCheck and E2E\_P07mSinkCheck functions "Config" shall have the following members defined in

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

223 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(24\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

checks that DataLength is >= MinDataLength. The value shall be <= MaxDataL-

checks that DataLength is <= MaxDataLength. The value shall be >= MinDataLength and it should be <= 4194304\*8 (4MB) (see also [\[PRS\\_E2E\\_UC\\_00316\]](#page-265-2)).

counter values of two consecutively re-

ength and it shall be >= 24\*8.

ceived valid Data.

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.79: E2E Profile 7m protocol example configuration**

**Table 6.80: E2E Profile 7m example state initialization**

The result data of an E2E\_P07mProtect() call with short data length (length 28 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

**Byte 0 1 2 3 4 5 6 7 Data** 0xae 0x96 0xa7 0xd0 0xa5 0x01 0x75 0x94

5

224 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**E2E\_P07mConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 192 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P07mProtectStateType field Value** Counter 0

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.81.](#page-0-0)

**Field** *CRC*

c

to be different:

<span id="page-223-1"></span>**6.17.4 Request Example**

<span id="page-223-0"></span>**6.17.3 E2E Profile 7m Protocol Examples**

4

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x1c 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x00 0x12 0x34 0x56 **Field** *DataID Message Type*, *Message Result*, *Source ID*

**Table 6.81: E2E Profile 7m example short - request (Message Type =**

The result data of an E2E\_P07mProtect() call with short data length (length 28 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

**Byte 0 1 2 3 4 5 6 7 Data** 0xa6 0x2d 0x64 0x86 0xe8 0x3f 0x2c 0xaf

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x1c 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x40 0x12 0x34 0x56 **Field** *DataID Message Type*, *Message Result*, *Source ID*

**Table 6.82: E2E Profile 7m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

The result data of an E2E\_P07mProtect() call with short data length (length 28 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID =

225 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Field** *Length Counter*

**Byte 24 25 26 27 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Field** *Length Counter*

**Byte 24 25 26 27 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.82.](#page-0-0)

**Field** *CRC*

<span id="page-224-0"></span>**6.17.5 Response Example**

<span id="page-224-1"></span>**6.17.6 Error Response Example**

0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

**Byte 0 1 2 3 4 5 6 7 Data** 0x09 0xd9 0xe8 0x0c 0x47 0x34 0x32 0x02

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x1c 0x00 0x00 0x00 0x00

**Byte 16 17 18 19 20 21 22 23 Data** 0x0a 0x0b 0x0c 0x0d 0x50 0x12 0x34 0x56 **Field** *DataID Message Type*, *Message Result*, *Source ID*

**Table 6.83: E2E Profile 7m example short - ERROR response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_ERROR)**

dProfile 08m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID (see [\[PRS\\_E2E\\_00908\]](#page-225-1)).c

CRC 32 bits, polynomial in normal form 0x1F4ACFB13, provided by

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message Type

226 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

used by FlexRay, CAN and LIN and TCPIP.

Note: This CRC polynomial is different from the CRC polynomials

**Field** *Length Counter*

**Byte 24 25 26 27 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

Length 32 bits, to support dynamic-size data.

CRC library.

'request'.

Data ID 32 bits, unique system-wide. Message Type 2-bits, request (0) vs. response (1).

Source ID 28-bits, unique system-wide.

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-0-0) [6.83.](#page-0-0)

**Field** *CRC*

<span id="page-225-0"></span>**6.18 Specification of E2E Profile 8m**

<span id="page-225-1"></span>**[PRS\_E2E\_00908] E2E Profile 8m mechanisms**

**Control field Description**

Counter 32 bits.

<span id="page-225-2"></span>**[PRS\_E2E\_01107]**

d

For details of CRC calculation, the usage of start values and XOR values see

P08MCALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.84: Profile 8m-specific data**

In the E2E Profile 8m, the user data layout (of the data to be protected) is not constrained by E2E Profile 8m - there is only a requirement that the length of data to be

**Table 6.85: E2E Profile 8m Header**

The bit numbering shown above represents the order in which bits are transmitted. The

227 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

2. LSB First (least significant bit within byte first) - imposed by TCPIP bus

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

The specification of the profile uses the following placeholders:

P08MLENGTH\_POS 4 P08MLENGTH\_LEN 4 P08MCOUNTER\_POS 8 P08MCOUNTER\_LEN 4 P08MDATAID\_POS 12 P08MDATAID\_LEN 4 P08MCRC\_POS 0 P08MCRC\_LEN 4 P08MMESSAGE\_POS 16

**Placeholder Replacement**

For behavior and flowcharts of E2E method Profile 8m see [Section](#page-48-0) [6.4.](#page-48-0)

The header of the E2E Profile 8m has one fixed layout, as follows:

**0** E2E CRC E2E Length E2E Counter E2E Data ID T R E2E Source ID

E2E header fields (e.g. E2E Counter) are encoded as:

1. Big Endian (most significant byte first) - imposed by profile

**Byte/Bit 0 1 2 3**

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-226-0"></span>**6.18.1 Header Layout**

protected is multiple of 1 byte.

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(20\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte 2 and so on.

checks that DataLength is >= MinDataLength. The value shall be >= 20\*8 and <=

checks that DataLength is <= Max-DataLength. The value shall be <= 536870912\*8 and >= MinDataLength.

counter values of two consecutively re-

MaxDataLength.

ceived valid Data.

For example, the 32 bits of the E2E Counter are transmitted in the following order (higher number meaning higher significance): 24 25 26 27 28 29 30 31 16 17 18 19 20

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P08mProtect, E2E\_P08mForward, and E2E\_P08mCheck functions "Con-

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

228 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

fig" shall have the following members defined in [\[PRS\\_E2E\\_00909\]](#page-227-1).c

<span id="page-227-1"></span>**[PRS\_E2E\_00909] E2E Profile 8m Configuration Type**

**Name Type Description**

21 22 23 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7.

the offset of the entire E2E header.

<span id="page-227-2"></span>**[PRS\_E2E\_01154]**

d

c

<span id="page-227-0"></span>**6.18.2 Profile 8m Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-228-0"></span>**6.18.3 E2E Profile 8m Protocol Examples**

to be different:

<span id="page-228-1"></span>**6.18.4 Request Example**

<span id="page-228-2"></span>**6.18.5 Response Example**

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.86: E2E Profile 8m protocol example configuration**

**Table 6.87: E2E Profile 8m example state initialization**

The result data of an E2E\_P08mProtect() call with short data length (length 24 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

**Byte 0 1 2 3 4 5 6 7 Data** 0x6d 0xf0 0x5e 0xba 0x00 0x00 0x00 0x18

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x00 0x12 0x34 0x56 0x00 0x00 0x00 0x00

**Table 6.88: E2E Profile 8m example short - request (Message Type =**

The result data of an E2E\_P08mProtect() call with short data length (length 24 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

229 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Field** *CRC Length*

**Field** *Counter DataID*

**Field** *Message Type*, *Message Result*, *Source ID Data*

**E2E\_P08mConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 160 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P08mProtectStateType field Value** Counter 0

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.88.](#page-0-0)

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.89.](#page-0-0)

**Byte 0 1 2 3 4 5 6 7 Data** 0x46 0xb2 0x64 0x03 0x00 0x00 0x00 0x18

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x40 0x12 0x34 0x56 0x00 0x00 0x00 0x00

**Table 6.89: E2E Profile 8m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

The result data of an E2E\_P08mProtect() call with short data length (length 24 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

**Byte 0 1 2 3 4 5 6 7 Data** 0xe0 0xd2 0x45 0x15 0x00 0x00 0x00 0x18

**Byte 8 9 10 11 12 13 14 15 Data** 0x00 0x00 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 16 17 18 19 20 21 22 23 Data** 0x50 0x12 0x34 0x56 0x00 0x00 0x00 0x00

**Table 6.90: E2E Profile 8m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

dProfile 44m shall provide the following control fields, transmitted at runtime together with the protected data: Length, Counter, CRC, Data ID, Source ID, Message Type,

230 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Field** *CRC Length*

**Field** *Counter DataID*

**Field** *Message Type*, *Message Result*, *Source ID Data*

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-0-0) [6.90.](#page-0-0)

**Field** *CRC Length*

**Field** *Counter DataID*

**Field** *Message Type*, *Message Result*, *Source ID Data*

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

<span id="page-229-1"></span>**6.19 Specification of E2E Profile 44m**

Message Result (see [\[PRS\\_E2E\\_00910\]](#page-230-1)).c

<span id="page-229-2"></span>**[PRS\_E2E\_01155]**

<span id="page-229-0"></span>**6.18.6 Error Response Example**

<span id="page-230-1"></span>**[PRS\_E2E\_00910] E2E Profile 44m mechanisms**

**Control field Description**

Counter 16 bits.

d

c

SWS\_CRCLibrary[\[3\]](#page-15-5).

<span id="page-230-0"></span>**6.19.1 Header Layout**

protected is multiple of 1 byte.

*Upstream requirements:* [RS\\_E2E\\_08529,](#page-21-1) [RS\\_E2E\\_08530,](#page-21-2) [RS\\_E2E\\_08533](#page-21-3)

Length 16 bits, to support dynamic-size data.

Data ID 32 bits, unique system-wide.

Source ID 28-bits, unique system-wide.

The specification of the profile uses the following placeholders:

P44MLENGTH\_POS 0 P44MLENGTH\_LEN 2 P44MCOUNTER\_POS 2 P44MCOUNTER\_LEN 2 P44MDATAID\_POS 4 P44MDATAID\_LEN 4 P44MCRC\_POS 8 P44MCRC\_LEN 4 P44MMESSAGE\_POS 12

**Placeholder Replacement**

For behavior and flowcharts of E2E method Profile 44m see [Section](#page-48-0) [6.4.](#page-48-0)

Message Type 2-bits, request (0) vs. response (1).

CRC 32 bits, polynomial in normal form 0x1F4ACFB13, provided by CRC library.

Message Result 2-bits, OK (0) vs. error (1) - fixed to OK (0) for Message

For details of CRC calculation, the usage of start values and XOR values see

P44MCALCULATE\_CRC Crc\_CalculateCRC32P4()

**Table 6.91: Profile 44m-specific data**

In the E2E Profile 44m, the user data layout (of the data to be protected) is not constrained by E2E Profile 44m - there is only a requirement that the length of data to be

231 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Type 'request'.

Note: This CRC polynomial is different from the CRCpolynomials used by FlexRay, CAN and LIN and TCP/IP.

The header of the E2E Profile 44m has one fixed layout, as follows:

**4** E2E Data ID **8** E2E CRC

**12** T R E2E Source ID

E2E header fields (e.g. E2E Counter) are encoded as:

the offset of the entire E2E header.

<span id="page-231-2"></span>**[PRS\_E2E\_01202]**

d

<span id="page-231-0"></span>**6.19.2 Profile 44m Configuration Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

1. Big Endian (most significant byte first) - imposed by profile

fig" shall have the following members defined in [\[PRS\\_E2E\\_00911\]](#page-231-1).c

<span id="page-231-1"></span>**[PRS\_E2E\_00911] E2E Profile 44m Configuration Type**

**Name Type Description**

**0** E2E Length E2E Counter

**Byte/Bit 0 1 2 3**

**00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31**

**Table 6.92: E2E Profile 44m Header**

Hereby 'T' denotes the E2E Message Type and 'R' denotes the E2E Message Result. The bit numbering shown above represents the order in which bits are transmitted. The

2. LSB First (least significant bit within byte first) - imposed by TCP/IP network

The header can be placed at a specific location in the protected data, by configuring

dThe E2E\_P44mProtect, E2E\_P44mForward, and E2E\_P44mCheck functions "Con-

DataID Unsigned Integer A system-unique identifier of the Data. Offset Unsigned Integer Bit offset of the first bit of the E2E header

MinDataLength Unsigned Integer Minimal length of Data, in bits. E2E

232 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(16\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written to Byte 2.

checks that DataLength is >= MinDataLength. The value shall be <= MaxDataL-

ength and it shall be >= 16\*8.

checks that DataLength is <= MaxDataLength. The value shall be <= 65536\*8 and

counter values of two consecutively re-

it shall be >= MinDataLength.

ceived valid Data.

MaxDataLength Unsigned Integer Maximal length of Data, in bits. E2E

MaxDeltaCounter Unsigned Integer Maximum allowed gap between two

The default configuration assumed for the following examples, if not otherwise stated

**Table 6.93: E2E Profile 44m protocol example configuration**

**Table 6.94: E2E Profile 44m example state initialization**

The result data of an E2E\_P44mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_REQUEST, Message Result =

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x2e 0x82 0xb4 0x56 0x00 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

5

233 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Field** *Length Counter DataID*

**E2E\_P44mConfigType field Value** DataID 0x0a0b0c0d Offset 0x0000 MinDataLength 128 MaxDataLength 32768 MaxDeltaCounter 1

**E2E\_P44mProtectStateType field Value** Counter 0

STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.95.](#page-0-0)

<span id="page-232-0"></span>**6.19.3 E2E Profile 44m Protocol Examples**

c

to be different:

<span id="page-232-1"></span>**6.19.4 Request Example**

4

**Table 6.95: E2E Profile 44m example short - request (Message Type =**

The result data of an E2E\_P44mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x1c 0xc0 0x8e 0xef 0x40 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID*

**Table 6.96: E2E Profile 44m example short - normal response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_OK)**

The result data of an E2E\_P44mProtect() call with short data length (length 20 bytes, means 4 actual data bytes), offset = 0, counter = 0, Source ID = 0x0123456, Message Type = STD\_MESSAGETYPE\_RESPONSE, Message Result

**Byte 0 1 2 3 4 5 6 7 Data** 0x00 0x14 0x00 0x00 0x0a 0x0b 0x0c 0x0d

**Byte 8 9 10 11 12 13 14 15 Data** 0x83 0xb1 0xed 0x25 0x50 0x12 0x34 0x56 **Field** *CRC Message Type*, *Message Result*, *Source ID* 5

234 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Field** *Length Counter DataID*

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_ERROR is depicted in [Table](#page-0-0) [6.97.](#page-0-0)

**Field** *Length Counter DataID*

**STD\_MESSAGETYPE\_REQUEST; Message Result = STD\_MESSAGERESULT\_OK)**

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

= STD\_MESSAGERESULT\_OK is depicted in [Table](#page-0-0) [6.96.](#page-0-0)

<span id="page-233-0"></span>**6.19.5 Response Example**

<span id="page-233-1"></span>**6.19.6 Error Response Example**

4

**Table 6.97: E2E Profile 44m example short - ERROR response (Message Type = STD\_MESSAGETYPE\_RESPONSE; Message Result = STD\_MESSAGERESULT\_ERROR)**

The E2E Profile check()-function verifies data received in one cycle. This function only determines if data in that cycle are correct or not. In contrary, the state machine builds up a state out of several results of check() function within a reception window, which is then provided to the consuming application via middleware interfaces (e.g. RTE API).

The E2E state machine is applicable for all E2E profiles. It can be configured via parameters (see [\[PRS\\_E2E\\_00923\]](#page-256-2)). The use of the E2E state machine is enabled/dis-

The configuration parameter "disableEndToEndStateMachine" determines if the state machine is used. If this parameter is set to TRUE then no state machine shall be used. In this case the application shall only receive the result of the latest E2E check but not

This chapter gives an overview of the state machine function and contains a simplified representation of the behavior of the state machine. The states and transitions are included in full, but the transition conditions are generalized for better understanding.

The state machine provides the summarized result about the state of the communication channel by the following state information - E2E\_SM\_DEINIT, E2E\_SM\_INIT, E2E\_SM\_NODATA, E2E\_SM\_VALID, E2E\_SM\_INVALID (see [\[PRS\\_E2E\\_00596\]](#page-247-1)).

The state transition depends on the current ProfileStatus of the E2E Profile check()

The state machine can be adjusted with the help of the parameter Config-

dBy Config->transitToInvalidExtended==0 (false): The state machine shall behave according to [Figure](#page-235-1) [6.129.](#page-235-1) There is no direct transition from E2E\_SM\_NODATA to

235 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Byte 16 17 18 19 n/a Data** 0x00 0x00 0x00 0x00 n/a **Field** *Data n/a*

<span id="page-234-0"></span>**6.20 Specification of E2E state machine**

abled by the disableEndToEndStateMachine parameter.

any state information.

>transitToInvalidExtended.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-234-2"></span>**[PRS\_E2E\_00675]**

<span id="page-234-1"></span>**6.20.1 Overview of the state machine**

and the ProfileStatus values of previous checks.

E2E\_SM\_VALID - communication within limits ok to USE data

E2E\_SM\_INVALID - communication not within limits - do NOT use data

[too many ERRORs or too few

OKs]

few OKs)]

[NOT (too many ERRORs or too

E2E\_SM\_INVALID, no transition from E2E\_SM\_INIT to E2E\_SM\_INVALID due to

dBy Config->transitToInvalidExtended==1 (true): The state machine shall behave according to [Figure](#page-236-3) [6.130.](#page-236-3) The direct transition from E2E\_SM\_NODATA to E2E\_SM\_INVALID is covered, transition from E2E\_SM\_INIT to E2E\_SM\_INVALID due

[NOT (too many ERRORs or too

[too many ERRORs]

<span id="page-235-1"></span>**Figure 6.129: E2E state machine overview - [Config->transitToInvalidExtended == 0]**

236 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

few OKs)]

counter-related faults (Autosar R19-11 or former behavior).c

to counter-related faults is covered (state machine extended).c

<span id="page-235-0"></span>**[PRS\_E2E\_00676]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_SM\_INIT - COMMUNICATION INITIALIZATION - for queued reception: do NOT use data. For unqueued reception: configured InitValue might be provided.

1st Data with no ERROR

E2E\_SM\_NODATA - wait for 1st reception - do NOT use data

init

E2E\_SM\_DEINIT

E2E\_SM\_VALID - communication within limits ok to USE data

E2E\_SM\_INVALID - communication not within limits - do NOT use data

[too many ERRORs or too few

OKs]

few OKs)]

[NOT (too many ERRORs or too

E2E\_SM\_DEINIT

[too many ERRORs or WrongSequence or NoNewData

few OKs)]

[NOT (too many ERRORs or too

<span id="page-236-3"></span>**Figure 6.130: E2E state machine overview - [Config->transitToInvalidExtended == 1]**

This chapter contains the detailed description of the behavior of the state machine. All

dThe E2E state machine shall be implemented by the functions E2E\_SMCheck() and

dDepending on the configuration parameter Config->transitToInvalidExtended, the E2E State machine shall exhibit the behavior with respect to the function E2E\_SMCheck()

1. In case of Config->transitToInvalidExtended==0 (false): The E2E\_SMCheck()

2. In case of Config->transitToInvalidExtended==1 (true): The E2E\_SMCheck()

237 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

or Repeated]

E2E\_SM\_INIT - COMMUNICATION INITIALIZATION - for queued reception: do NOT use data. For unqueued reception: configured InitValue might be provided.

1st Data with no ERROR

<span id="page-236-0"></span>**6.20.2 State machine specification**

transition conditions are described in full.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

as shown in [Figure](#page-238-0) [6.131](#page-238-0) or [Figure](#page-239-0) [6.132:](#page-239-0)

shall behave according to [Figure](#page-238-0) [6.131.](#page-238-0)

shall behave according to [Figure](#page-239-0) [6.132.](#page-239-0)

<span id="page-236-2"></span>**[PRS\_E2E\_00354]**

E2E\_SMCheckInit()c

<span id="page-236-1"></span>**[PRS\_E2E\_00345]**

[too many errors or NoNewData]

E2E\_SM\_NODATA - wait for 1st reception - do NOT use data

init

3. The current state (e.g. E2E\_SM\_VALID) is stored in State->SMState.

E2E\_SMClearRemainingStatus() (see [\[PRS\\_E2E\\_00607\]](#page-244-0)).

shown by logical step E2E\_SMAddStatus()).

>SMState.

c

4. At every invocation of E2E\_SMCheck, the ProfileStatus can be processed (as

5. After that, there is an examination of three counters: State->ErrorCount and State->OKCount (continuously used through all different states) and State- >NoDataInitCount (used in E2E\_SM\_NODATA and E2E\_SM\_INIT only). Depending on their values, there is a transition to a new state, stored in State-

6. The transitioning to another state triggers a reset of some values by E2E\_SMClearStatus() (see [\[PRS\\_E2E\\_00467\]](#page-243-0)) or

E2E\_SM\_INIT

E2E\_SMCheck(ProfileStatus, Config, State) /E2E\_SMAddStatus(ProfileStatus, State)

[ProfileStatus != E2E\_P\_ERROR && ProfileStatus !=

E2E\_P\_NONEWDATA] /E2E\_SMClearStatus(State, Config)

[ELSE]

[State->ErrorCount > Config- >MaxErrorStateInit]

[ELSE]

[ELSE]

(State, Config, E2E\_SM\_INVALID)

TRUE]

/E2E\_SMClearRemainingStatus

[Config->clearFromValidToInvalid ==

/E2E\_SMClearStatus(State, Config)

E2E\_SM\_NODATA

 - 

E2E\_SM\_DEINIT

-

E2E\_SMCheck(ProfileStatus, Config, State) /E2E\_SMAddStatus(ProfileStatus, State)

E2E\_SM\_INVALID

[ELSE]

[ELSE]

**Figure 6.131: E2E state machine check - [Config->transitToInvalidExtended == 0]**

239 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[ELSE]

[(State->ErrorCount <= Config- >MaxErrorStateInvalid) && (State- >OkCount >= Config- >MinOkStateInvalid)] /E2E\_SMClearRemainingStatus (State, Config, E2E\_SM\_VALID)

[ProfileStatus == E2E\_P\_ERROR] /E2E\_SMClearStatus(State,

[(State->ErrorCount <= Config- >MaxErrorStateInit) && (State->OkCount >= Config->MinOkStateInit)] /E2E\_SMClearRemainingStatus(State, Config, E2E\_SM\_VALID)

<span id="page-238-0"></span>Config)

E2E\_SM\_VALID

E2E\_SMCheck(ProfileStatus, Config,

[(State->ErrorCount <= Config- >MaxErrorStateValid) && (State- >OkCount >= Config- >MinOkStateValid)]

E2E\_SMCheck(ProfileStatus, Config,

/E2E\_SMAddStatus(ProfileStatus,

/E2E\_SMAddStatus(ProfileStatus,

[ELSE]

[Config->clearFromValidToInvalid == TRUE]] /E2E\_SMClearStatus(State, Config)

State)

State)

[E2E\_SMCheck(ProfileStatus, Config,

[ELSE]

State)

State)

/return E2E\_E\_WRONGSTATE

State)]

!"#

'(

!"# +,

'( /,

E2E\_SM\_VALID

[ELSE]

E2E\_SMCheck(ProfileStatus, Config,

/E2E\_SMAddStatus(ProfileStatus,

[Config->clearFromValidToInvalid == TRUE]] /E2E\_SMClearStatus(State, Config)

E2E\_SMCheck(ProfileStatus, Config,

/E2E\_SMAddStatus(ProfileStatus,

State)

[ELSE]

State)

State)

State)

[ELSE]

-

)\* " -

-- -

-

-

[(State->ErrorCount <= Config- >MaxErrorStateValid) && (State- >OkCount >= Config- >MinOkStateValid)]

[(State->ErrorCount <= Config- >MaxErrorStateInvalid) && (State- >OkCount >= Config- >MinOkStateInvalid)] /E2E\_SMClearRemainingStatus (State, Config, E2E\_SM\_VALID)

\$% &' -

% " 

!"#- -

(0 %

.% &' -

)\*

-

E2E\_SM\_INIT

[ProfileStatus != E2E\_P\_ERROR && ProfileStatus !=

E2E\_P\_NONEWDATA] /E2E\_SMClearStatus(State, Config)

[State->NoDataInitCount >= Config- >WindowSizeInit]

[Config->clearFromValidToInvalid ==

[ELSE]

E2E\_SMCheck(ProfileStatus, Config, State) /E2E\_SMAddStatus(ProfileStatus, State)

/E2E\_SMClearStatus(State, Config)

[ProfileStatus == E2E\_P\_ERROR] /E2E\_SMClearStatus(State,

of the state transitions is added for better understanding.

<span id="page-239-0"></span>Config)

[(State->ErrorCount > Config- >MaxErrorStateInit) || (State->OkCount + (Config->WindowSizeInit - State- >NoDataInitCount) < Config- >MinOkStateInit)]

[ELSE]

[ELSE]

(State, Config, E2E\_SM\_INVALID)

TRUE]

/E2E\_SMClearRemainingStatus

E2E\_SM\_NODATA

State)

State)

[ELSE]

 - 

E2E\_SM\_DEINIT

E2E\_SMCheck(ProfileStatus, Config,

State)]

[E2E\_SMCheck(ProfileStatus, Config,

/return E2E\_E\_WRONGSTATE

/E2E\_SMAddStatus(ProfileStatus,

[ELSE]

-

E2E\_SM\_INVALID

[ELSE]

**Figure 6.132: E2E state machine check - [Config->transitToInvalidExtended == 1]**

The conditions for the transitions between the states are included in the graphical representation in [Figure](#page-238-0) [6.131](#page-238-0) and [Figure](#page-239-0) [6.132.](#page-239-0) However the following textual explanation

240 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[(State->ErrorCount <= Config- >MaxErrorStateInit) && (State->OkCount >= Config->MinOkStateInit)] /E2E\_SMClearRemainingStatus(State, Config, E2E\_SM\_VALID)

Any transition is triggered based on the result of the E2E check function and the current E2E state machine state. The result of the E2E check function can be summarized as

Most transitions are independent of the value set for Config->transitToInvalidExtended. The transitions that are valid only for a specific setting of Config- >transitToInvalidExtended are marked at the end with (if Config-

The transition from E2E\_SM\_NODATA to E2E\_SM\_INIT is triggered whenever the lat-

The State->NoDataInitCount sums up count of invalid data in both states E2E\_SM\_NODATA and E2E\_SM\_INIT. The following behavior in E2E\_SM\_INIT can be adjusted with the help of the parameter Config->combinedNoDataInitCount (see

In case of Config->combinedNoDataInitCount == 0 (false): the value of State- >NoDataInitCount will be reset while transitioning from E2E\_SM\_NODATA to E2E\_SM\_INIT. Therefore, State->NoDataInitCount will not change the behavior of the statemachine compared to R23-11. In case of Config->combinedNoDataInitCount == 1 (true): the value of State->NoDataInitCount will not be reset while transitioning from E2E\_SM\_NODATA to E2E\_SM\_INIT. Therefore, State->NoDataInitCount will change the behavior of the statemachine compared to R23-11. Please see [Section](#page-251-0) [6.20.4](#page-251-0)

The transition from E2E\_SM\_NODATA to E2E\_SM\_INVALID is triggered whenever within an interval of WindowSizeInit message cycles either no new data or corrupted data or a mixture of both have been detected. (if Config->transitToInvalidExtended==1)

The transition from E2E\_SM\_INIT to E2E\_SM\_VALID is triggered whenever within an interval of WindowSizeInit message cycles less than the number of configured corrupted data and more or equal than the number of configured valid data have been

The transition from E2E\_SM\_INIT to E2E\_SM\_INVALID is triggered whenever within an interval of WindowSizeInit message cycles more than the configured number of cor-

241 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

rupted data have been detected. (if Config->transitToInvalidExtended==0)

• valid data - the E2E check gives the value E2E\_P\_OK.

est received data is no corrupted data from E2E point of view.

<span id="page-240-0"></span>**6.20.2.1 Transition from E2E\_SM\_NODATA**

(FTTI and E2E parameters) for more information.

<span id="page-240-1"></span>**6.20.2.2 Transition from E2E\_SM\_INIT**

• corrupted data - the E2E check gives the value E2E\_P\_ERROR.

• no new data - the E2E check gives the value E2E\_P\_NONEWDATA.

>transitToInvalidExtended==1) or (if Config->transitToInvalidExtended==0).

one of the following:

[\[PRS\\_E2E\\_01437\]](#page-243-1)).

detected.

The transition from E2E\_SM\_INIT to E2E\_SM\_INVALID is triggered whenever within an interval of WindowSizeInit message cycles more than the configured number of corrupted data or less than the configured number of valid data have been detected. (if Config->transitToInvalidExtended==1) This behavior can be adjusted with the help of the parameter Config->combinedNoDataInitCount (see [\[PRS\\_E2E\\_01437\]](#page-243-1)). In case of Config->combinedNoDataInitCount ==1 (true): The State->NoDataInitCount sums up the total count of invalid data in both states E2E\_SM\_NODATA and E2E\_SM\_INIT. Therefore, the value of State->NoDataInitCount will not be reset while transitioning from E2E\_SM\_NODATA to E2E\_SM\_INIT and can reach the threshold of the configured number of corrupted data earlier then in statemachine version of R23-11. Please

The transition from E2E\_SM\_VALID to E2E\_SM\_INVALID is triggered whenever within an interval of WindowSizeValid message cycles more than the configured number of corrupted data or less than the configured number of valid data have been detected.

The transition from E2E\_SM\_INVALID to E2E\_SM\_VALID is triggered whenever within an interval of WindowSizeInvalid message cycles less than the number of configured corrupted data and more than the number of configured valid data have been detected.

E2E\_SMAddStatus is just a logical step in the algorithm, it may (but does not have to be) implemented as a separate function. It is not a module API function. The value State->OKCount represents the number of received E2E\_P\_OK status. The value State->Error Counter represents the number of E2E\_P\_ERROR status. The remaining status values represent counter errors, which doo not contribute to State->OKCount ir

242 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

see [Section](#page-251-0) [6.20.4](#page-251-0) (FTTI and E2E parameters) for more information.

<span id="page-241-0"></span>**6.20.2.3 Transition from E2E\_SM\_VALID**

<span id="page-241-1"></span>**6.20.2.4 Transition from E2E\_SM\_INVALID**

A number of functions are used in the state machine:

• E2E\_SMAddStatus()

• E2E\_SMCheckInit()

State->ErrorCount.

• E2E\_SMClearStatus()

• E2E\_SMClearRemainingStatus()

<span id="page-242-1"></span>**[PRS\_E2E\_00466]**

configuration.

<span id="page-242-0"></span>**[PRS\_E2E\_00375]**

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_SMCheckInit() as shown in [Figure](#page-243-2) [6.134.](#page-243-2)c

as shown in [Figure](#page-242-2) [6.133.](#page-242-2)c

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

State->SMState ==

dThe step E2E\_SMAddStatus(ProfileStatus, State) in E2E\_SMCheck() shall behave

E2E\_SMAddStatus(ProfileStatus,

[FALSE]

State->ProfileStatusWindow[State->WindowTopIndex] = ProfileStatus

If State->WindowTopIndex >= WindowSizeValid -1 State- >WindowTopIndex = 0 (wraparound) else State->WindowTopIndex++

> -- -

-- -

-- -

 

 -

-

State->NoDataInitCount++

CurrentWindowSize = WindowSizeValid, WindowSizeInvalid, WindowSizeInit, dependent on State->SMState

[FALSE]

E2E\_SM\_NODATA -

<span id="page-242-2"></span>**Figure 6.133: E2E state machine step E2E\_SMAddStatus**

E2E\_SMCheckInit() is applied to initialize the state machine based on the selected

dThe E2E State machine shall have the behavior with respect to the function

243 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[TRUE]

[TRUE]

In State->ProfileStatusWindow[] count E2E\_P\_OK from State- >WindowTopIndex down to State->WindowTopIndex - CurrentWindowSize + 1 (with wraparound). Store number of E2E\_P\_OK to State->OKCount

In State->ProfileStatusWindow[] count E2E\_P\_ERROR from State- >WindowTopIndex down to State->WindowTopIndex - CurrentWindowSize + 1 (with wraparound). Store number of E2E\_P\_ERROR to State- >ErrorCount

State)

(Config->transitToInvalidExtended == 1) && (State->SMState == E2E\_SM\_NODATA || State->SMState == E2E\_SM\_INIT)

E2E\_SM\_INVALID

[E2E\_SMCheckInit(State,

[E2E\_SMCheckInit(State,

Config)]

Config)]

E2E\_SM\_VALID

E2E\_SM\_DEINIT

[E2E\_SMCheckInit(State,

Config)]

<span id="page-243-2"></span>**Figure 6.134: E2E state machine step E2E\_SMCheckInit**

E2E\_SMClearStatus() initializes the whole monitoring window (ProfileStatusWindow) to start with a cleared window. This clearing is done by setting all entries of ProfileSta-

dThe step E2E\_SMClearStatus(State, Config) in E2E\_SMCheck() shall behave as

dDepending on the configuration parameter Config->combinedNoDataInitCount, the E2E\_SMClearStatus shall exhibit the behavior with respect to the function

244 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-243-1"></span>**[PRS\_E2E\_01437] Parameter Config->combinedNoDataInitCount**

E2E\_SM\_INIT

E2E\_SM\_NODATA /State->NoDataInitCount = 0;

tusWindow to value E2E\_P\_NOTAVAILABLE.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

E2E\_SMCheck() as shown in [Figure](#page-244-1) [6.135.](#page-244-1)c

<span id="page-243-0"></span>**[PRS\_E2E\_00467]**

shown in [Figure](#page-244-1) [6.135.](#page-244-1)c

E2E\_SMClearProfileStatus (ProfileStatus, State)

[E2E\_SMCheckInit(State,

Config)]

State->ProfileStatusWindow[] = E2E\_P\_NOTAVAILABLE

E2E\_SMClearStatus (State,Config)

State->NoDataInitCount = 0

[FALSE]

-

E2E\_P\_NOTAVAILABLE.

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

<span id="page-244-0"></span>**[PRS\_E2E\_00607]**

 - 

 

 
-

State->OKCount = 0

State->ErrorCount = 0

State->WindowTopIndex = 0

[TRUE]

<span id="page-244-1"></span>**Figure 6.135: E2E state machine step E2E\_SMClearStatus**

E2E\_SMClearRemainingStatus() initializes a part of the monitoring window (ProfileStatusWindow) if the WindowSize increases due to a state transition. In this case the additional Window entries at the beginning are cleared by setting them to

dThe step E2E\_SMClearRemainingStatus(Config, State, NextState) in

245 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_SMCheck() shall have the following behavior: [Figure](#page-245-4) [6.136.](#page-245-4)c

Config- >combinedNoDataInitCount == 1

> --

 -

-- 

 

 - 

-

 - ! 

 - - -

 -

 -

 --

 --

 -"- #\$

Set CurrentWindowSize to WindowSizeValid if State->SMState equals E2E\_SM\_VALID or E2E\_SM\_NODATA WindowSizeInvalid if State->SMState equals E2E\_SM\_INVALID WindowSizeInit if State->SMState equals E2E\_SM\_INIT

E2E\_SMClearRemainingStatus(State, Config, NextState)

NextWindowSize = WindowSizeValid or WindowSizeInvalid, dependent on NextState

Set all elements in State->ProfileStatusWindow[] to E2E\_P\_NOTAVAILABLE except the latest n elements, for n = CurrentWindowSize

>clearFromValidToInvalid indicates which function is to be applied:

Config->clearFromValidToInvalid = False: E2E\_SMClearRemainingStatus()

Config->clearFromValidToInvalid = True: E2E\_SMClearStatus()

<span id="page-245-3"></span>**[PRS\_E2E\_00912] E2E State Machine Configuration Type**

**Name Type Description**

<span id="page-245-1"></span>**6.20.3.1 E2E State Machine Configuration Type**

<span id="page-245-0"></span>**6.20.3 State Machine Types**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-245-2"></span>**[PRS\_E2E\_00668]**

[\[PRS\\_E2E\\_00912\]](#page-245-3).c

d

CurrentWindowSize < NextWindowSize

<span id="page-245-4"></span>**Figure 6.136: E2E state machine step E2E\_SMClearRemainingStatus**

E2E\_SMClearStatus() and E2E\_SMClearRemainingStatus() are both applied if a transition to E2E\_SM\_INVALID is triggered. The parameter Config–

dThe E2E State Machines 'Config' object shall have the members as defined in

WindowSizeValid Unsigned Integer Size of the monitoring window for the state ma-

WindowSizeInit Unsigned Integer Size of the monitoring windows for the state

WindowSizeInvalid Unsigned Integer Size of the monitoring window for the state ma-

MaxErrorStateInit Unsigned Integer Maximal number of checks in which Pro-

MinOkStateValid Unsigned Integer Minimal number of checks in which ProfileSta-

MaxErrorStateValid Unsigned Integer Maximal number of checks in which Pro-

MinOkStateInvalid Unsigned Integer Minimum number of checks in which Pro-

MaxErrorStateInvalid Unsigned Integer Maximal number of checks in which Pro-

clearFromValidToInvalid Boolean Clear monitoring window data on transition to

transitToInvalidExtended Boolean E2E State machine behavior concerning tran-

combinedNoDataInitCount Boolean E2E State machine behavior concerning tran-

dThe E2E State Machines 'State' object shall have the members defined in

247 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

c

<span id="page-246-0"></span>**6.20.3.2 E2E State Machine State Type**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

[\[PRS\\_E2E\\_00913\]](#page-247-2).c

<span id="page-246-1"></span>**[PRS\_E2E\_00669] E2E State Machine State Type**

state INVALID.

E2E\_SM\_INVALID.

E2E\_SM\_INVALID.

chine during state VALID.

machine during state INIT.

chine during state INVALID.

(for the state E2E\_SM\_INIT).

(for the state E2E\_SM\_VALID).

change to state E2E\_SM\_VALID.

(for the state E2E\_SM\_INVALID).

state E2E\_SM\_VALID.

fileStatus equals to E2E\_P\_ERROR was determined, within the last WindowSize checks

tus equals to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_SM\_VALID) required to keep in

fileStatus equals to E2E\_P\_ERROR was determined, within the last WindowSize checks

fileStatus equals to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_SM\_INVALID) required to

fileStatus equals to E2E\_P\_ERROR was determined, within the last WindowSize checks

sition E2E\_SM\_NODATA or E2E\_SM\_INIT to

sition E2E\_SM\_NODATA or E2E\_SM\_INIT to

An array in which the ProfileStatus values of the last E2E-checks are stored. The array size shall be WindowSizeValid. This array holds the results of the E2E checks for latest WindowsSize (see table 'E2E State Machine Check Status Enumeration'). To initialize the elements of the array the value E2E\_P\_NOTAVAILABLE is used. Therefore the whole or parts of the array are to be initialized with E2E\_P\_NOTAVAILABLE (see E2E\_SMClearStatus,

The values to be stored in the array are the results of the latest E2E check (see table 'E2E State Machine Check Status Enumeration') and the initialization value E2E\_P\_NOTAVAILABLE. If no results of E2E checks shall be stored (E2E\_SMClearStatus, E2E\_SMClearRemainingStatus) entries shall be initialized with value E2E\_P\_NOTAVAILABLE.

E2E\_P\_OK was determined, within the last Win-

E2E\_P\_ERROR was determined, within the last

or E2E\_SM\_INIT without transitioning to the

is not explicitly used in the pseudocode of the state machine, because it is expressed in UML

E2E\_SMClearRemainingStatus)

WindowTopIndex Unsigned Integer index in the array, at which the next ProfileStatus

OkCount Unsigned Integer Count of checks in which ProfileStatus equal to

ErrorCount Unsigned Integer Count of checks in which ProfileStatus equal to

NoDataInitCount Unsigned Integer Count of checks in the state E2E\_SM\_NODATA

SMState Enumeration The current state in the state machine. The value

dThe E2E State Machine uses the following enumeration values to indicate its current

248 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

is to be written.

dowSize checks.

WindowSize checks.

state E2E\_SM\_VALID.

as UML states.

<span id="page-247-2"></span>**[PRS\_E2E\_00913] E2E State Machine State Type**

**Name Type Description**

Array

<span id="page-247-0"></span>**6.20.3.3 E2E State Machine Status Enumeration**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

status as defined in [\[PRS\\_E2E\\_00914\]](#page-248-2)).c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

ProfileStatusWindow Unsigned Integer

d

c

<span id="page-247-1"></span>**[PRS\_E2E\_00596]**

<span id="page-248-2"></span>**[PRS\_E2E\_00914] E2E State Machine Check Status Enumeration**

E2E\_SM\_VALID Communication functioning properly according to E2E, data can be

E2E\_SM\_INIT There has been some data received since startup, but it is not yet pos-

<span id="page-248-0"></span>**6.20.3.4 Profile specific Check Status to State Machine Check Status Mappings**

This section targets the single mappings between each Profile specific check state to

dThe E2E State Machine uses the following enumeration values as input from the

E2E\_P\_OK Check of the message was successful and no error was

249 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Profile specific check functions as defined in [\[PRS\\_E2E\\_00915\]](#page-248-3)).c

<span id="page-248-3"></span>**[PRS\_E2E\_00915] E2E State Machine Check Status Enumeration**

found E2E\_P\_ERROR An error was detected in the received message.

E2E\_P\_WRONGSEQUENCE The received message contains wrong counter

E2E\_P\_REPEATED A repeated counter was received E2E\_P\_NONEWDATA No new message was received

E2E\_SM\_DEINIT State before E2E\_SMCheckInit() is invoked, data cannot be used. E2E\_SM\_NODATA No data from the sender is available since the initialization, data cannot

sible use it, data cannot be used. E2E\_SM\_INVALID Communication not functioning properly, data cannot be used.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name Description**

used.

be used.

the check states used by the E2E State Machine.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**Name Description**

d

c

d

c

<span id="page-248-1"></span>**[PRS\_E2E\_00597]**

<span id="page-249-0"></span>**[PRS\_E2E\_00598] Mapping Profile 1 to State Machine**

Machine since R4.2 is described in [\[PRS\\_E2E\\_00916\]](#page-249-2)).c

**Profile Specific State State Machine State**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

<span id="page-249-1"></span>**[PRS\_E2E\_00641] Mapping Profile 1 to State Machine**

Machine prior to R4.2 is described in [\[PRS\\_E2E\\_00917\]](#page-249-3).c

**Profile Specific State State Machine State**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

dThe mapping between Profile 1 specific check states to the input for the E2E State

dThe mapping between Profile 1 specific check states to the input for the E2E State

250 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

<span id="page-249-3"></span>**[PRS\_E2E\_00917] E2E Profile 1 specific Check Status Mapping prior to R4.2**

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

<span id="page-249-2"></span>**[PRS\_E2E\_00916] E2E Profile 1 specific Check Status Mapping since R4.2**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

E2E\_P01STATUS\_OKSOMELOST,

E2E\_P01STATUS\_WRONGSEQUENCE

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

E2E\_P01STATUS\_OKSOMELOST,

E2E\_P01STATUS\_WRONGSEQUENCE

E2E\_P01STATUS\_OK,

**E2E\_P01STATUS\_INITIAL**

**E2E\_P01STATUS\_SYNC**

E2E\_P01STATUS\_OK,

**E2E\_P01STATUS\_SYNC**

**E2E\_P01STATUS\_INITIAL**

d

c

d

c

<span id="page-250-0"></span>**[PRS\_E2E\_00599] Mapping Profile 2 to State Machine**

Machine since R4.2 is described in [\[PRS\\_E2E\\_00918\]](#page-250-2)).c

**Profile Specific State State Machine State**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

<span id="page-250-1"></span>**[PRS\_E2E\_00670] Mapping Profile 2 to State Machine**

Machine prior to R4.2 is described in [\[PRS\\_E2E\\_00919\]](#page-250-3).c

**Profile Specific State State Machine State**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

dThe mapping between Profile 2 specific check states to the input for the E2E State

dThe mapping between Profile 2 specific check states to the input for the E2E State

251 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

<span id="page-250-3"></span>**[PRS\_E2E\_00919] E2E Profile 2 specific Check Status Mapping prior to R4.2**

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

<span id="page-250-2"></span>**[PRS\_E2E\_00918] E2E Profile 2 specific Check Status Mapping since R4.2**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

E2E\_P02STATUS\_OKSOMELOST,

E2E\_P02STATUS\_WRONGSEQUENCE,

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

E2E\_P02STATUS\_OKSOMELOST,

E2E\_P02STATUS\_WRONGSEQUENCE,

E2E\_P02STATUS\_OK,

**E2E\_P02STATUS\_INITIAL**

**E2E\_P02STATUS\_SYNC**

E2E\_P02STATUS\_OK,

**E2E\_P02STATUS\_SYNC**

**E2E\_P02STATUS\_INITIAL**

d

c

d

c

<span id="page-251-1"></span>**[PRS\_E2E\_00600] Mapping Profile 4,5,6,7,8,11,22,44,4m,7m,8m,44m to State Ma-**

dThe mapping between Profile 4 specific check states to the input for the E2E State Machine is described in [\[PRS\\_E2E\\_00920\]](#page-251-2) (yy is one of the profiles

E2E\_P\_OK

**chine**

d

c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

E2E\_PyySTATUS\_OKSOMELOST

<span id="page-251-0"></span>**6.20.4 FTTI and E2E Parameters**

MinOkStateInit)\*CycleTime.

tFD/cycleTime.

the fault detection). By neglectable tFR, FTTI=tFD.

E2E\_PyySTATUS\_OK,

04,05,06,07,08,11,22,44,04m,07m,08m,44m).c

<span id="page-251-2"></span>**[PRS\_E2E\_00920] E2E Profile specific Check Status Mapping**

**Profile Specific State State Machine State**

E2E\_PyySTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

The following hints can be considered by determining the E2E parameters:

duration is (WindowSizeValidMinOkStateValid)\*CycleTime.

Considering the suggestion, switching to safe state by INVALID, the E2E state machine parameters can be chosen in such a way that the FTTI of the E2E fault can be fulfilled. Usually, FTTI =tFD+tFR, where tFD is fault detection time (E2E fault-debouncing time), and tFR is fault reaction time (time for SW/HW fault reaction to switch to safe state after

1. WindowSizeInit-1 <= tFD/cycleTime. For example, by state E2E\_SM\_NODATA, the state machine will switch to E2E\_SM\_INVALID if the number of NoNew-Data reaches WindowSizeInit, and the duration is (WindowSizeInit-1)\*CycleTime. By state E2E\_SM\_INIT, the fault detection time is then (WindowSizeInit-

In case of Config->combinedNoDataInitCount ==0(false): By state transition from E2E\_SM\_NODATA to E2E\_SM\_INIT, and then to E2E\_SM\_INVALID (e.g. first NoNewData, then WrongSequence), the total duration might exceed tFD. If this is relevant, then the following calculation can be used: 2 \* WindowSizeInit-2 <=

2. WindowSizeValid-MinOkStateValid <= tFD/cycleTime. For example, by state E2E\_SM\_VALID, the state machine will switch to E2E\_SM\_INVALID, if the number of WrongSequence reaches (WindowSizeValid-MinOkStateValid+1), and the

252 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E\_PyySTATUS\_ERROR E2E\_P\_ERROR E2E\_PyySTATUS\_REPEATED E2E\_P\_REPEATED E2E\_PyySTATUS\_NONEWDATA E2E\_P\_NONEWDATA

<span id="page-252-0"></span>**7 E2E API specification**

<span id="page-252-1"></span>**7.1 API of middleware to applications**

provides an additional output object providing E2E check results.

• middleware\_receive(out dataRecord, out e2eResult)

chapter is split into two parts.

<span id="page-252-4"></span>**[PRS\_E2E\_UC\_00321]**

<span id="page-252-2"></span>**[PRS\_E2E\_00322]**

<span id="page-252-3"></span>**[PRS\_E2E\_00853]**

c

c

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

QUENCE, NONEWDATA.

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

of the communication channel.c

dThe e2eResult shall contain information:

abled (disableEndToEndStateMachine = FALSE).

dThe e2eResult shall contain information:

• middleware\_send(in dataRecord)

This chapter defines an abstract API of E2E supervision. E2E is supposed to be invoked by middleware, but the results of checks are visible to the application, so this

Use case items like [PRS\_E2E\_UC\_xxx] represent general hints on how to use the

The API to the applications is imposed by the middleware (e.g. RTE or ara::com). E2E

dThe middleware should provide, for each exchanged dataRecord, a set of functions:

• e2eStatus: Profile-independent status of the reception on one single Data in one cycle. Possible values are: OK, REPEATED, WRONGCRC, WRONGSE-

• e2eState: Status of the communication channel exchanging the data. Possible values are: VALID, DEINIT, NODATA, INIT, INVALID if the state machine is en-

If the state machine is disabled then e2eResult shall not contain a status information

253 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E protocol. However, they should not be read as requirements or limitation.

<span id="page-253-0"></span>**[PRS\_E2E\_00677]**

d

c

**States**

d

c

<span id="page-253-2"></span>**[PRS\_E2E\_00678]**

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08528](#page-19-1)

01,02,04,05,06,07,08,11,22,44,04m,07m,08m,44m)c

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08528](#page-19-1)

OK E2E\_PyySTATUS\_OK

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08548](#page-24-5)

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08548](#page-24-5)

VALID E2E\_SM\_VALID NODATA E2E\_SM\_NODATA DEINIT E2E\_SM\_DEINIT INIT E2E\_SM\_INIT INVALID E2E\_SM\_INVALID

**Communication channel status Result of E2E\_SMCheck**

be as defined in [\[PRS\\_E2E\\_00922\]](#page-253-3).c

WRONGCRC E2E\_PyySTATUS\_ERROR REPEATED E2E\_PyySTATUS\_REPEATED NONEWDATA E2E\_PyySTATUS\_NONEWDATA

OK E2E\_PyySTATUS\_OKSOMELOST

WRONGSEQUENCE E2E\_PyySTATUS\_WRONGSEQUENCE

dThe mapping between profile independent and profile specific states shall be as described in [\[PRS\\_E2E\\_00921\]](#page-253-1)): (yy is one of the profiles

<span id="page-253-1"></span>**[PRS\_E2E\_00921] Mapping between profile independent and specific states**

**Profile independent result Profile specific result with yy one of profiles**

dThe mapping between communication channel status and state machine states shall

<span id="page-253-3"></span>**[PRS\_E2E\_00922] Mapping between Communication Channel and State Machine**

254 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**(01,02,04,05,06,07,08,11,22,44,04m,07m,08m,44m)**

The E2E interface is independent from any middleware. It is designed with SOME/IP in mind, but it could work for any other middleware or software services, e.g. a database

The interface between the middleware and E2E operates on the serialized data, where:

• dataID is a unique identifier of the exchanged data/information. In case of multiple instantiation, each single instance gets typically a separate dataID, even if the

• serializedData - vector/array of serialized data, where E2E header is located, next

• e2eResult - result of E2E checks, see previous section for the definition.

dFor C/S (method) communication the E2E protocol shall provide the following inter-

• E2E\_check(in dataID, in messageType, in messageResult, in sourceID, in serial-

• E2E\_check(in dataID, in messageType, in messageResult, out sourceID, in seri-

• E2E\_protect(in dataID, in messageType, in messageResult, in sourceID, inout

• E2E\_forward(in dataID, in messageType, in messageResult, in sourceID, inout

255 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E adds E2E header (sender side) and E2E check E2E header (receiver side).

<span id="page-254-0"></span>**7.2 API of E2E**

<span id="page-254-1"></span>**[PRS\_E2E\_00323]**

where:

c

face:

where:

requesting to protect its data.

to serialized data

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

izedData): e2eResult

alizedData): e2eResult

serializedData)

serializedData)

<span id="page-254-2"></span>**[PRS\_E2E\_00828]**

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

dE2E protocol shall provide the following interface:

• E2E\_protect(in dataID, inout serializedData)

• E2E\_forward(in dataID, inout serializedData)

same type of information is transmitted

• E2E\_check(in dataID, inout serializedData): e2eResult

• dataID is a unique identifier of the exchanged data/information. In case of multiple instantiation, each single instance gets typically a separate dataID, even if the

• messageType is used to distinguish between request and response messages

• messageResult is used to distinguish between normal response and error re-

• sourceID is a unique identifier of the source of the exchanged data/information. In case C/S (method) communication, each single client gets a separate sourceID.

• serializedData - vector/array of serialized data, where E2E header is located, next

• e2eResult - result of E2E checks, see previous section for the definition.

E2E header by E2E\_check() and shall be provided to caller.c

and the SourceID of the currently exchanged information.c

the Message Result, and the SourceID together with the data.c

Note that there are two overloads for E2E\_check() that differ w.r.t. the direction of the sourceID. On the source side (i.e., the client side in case of C/S communication) the sourceID shall be provided by the caller to the E2E\_check() in order to have the sourceID in the E2E header verified against the passed one. On the sink side (i.e., the server side in case of C/S communication) the sourceID shall be extracted from the

The middleware is responsible to provide an adaptation to E2E functional interface.

dThe middleware shall determine the DataID, the Message Type, the Message Result,

For example, in case of SOME/IP events, it needs to determine DataID based on ser-

dThe middleware invokes E2E functions providing them the DataID the Message Type,

dOn the receiver side, the middleware shall provide the e2eResult determined by E2E

256 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

same type of information is transmitted

sponse messages

to serialized data

<span id="page-255-0"></span>**[PRS\_E2E\_00318]**

<span id="page-255-1"></span>**[PRS\_E2E\_00319]**

<span id="page-255-2"></span>**[PRS\_E2E\_00320]**

to the receiver.c

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

*Upstream requirements:* [RS\\_E2E\\_08534](#page-21-4)

viceid/eventid/instanceid tuple.

<span id="page-256-0"></span>**8 Configuration Parameters**

channel with E2E communication protection.

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08542](#page-23-0)

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08542](#page-23-0)

disableEndToEndCheck Disables/Enables the E2E check.

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08542](#page-23-0)

6, 7, 8, 11, 44, 4m, 7m, 8m, 44m

disableEndToEndStateMachine Disables/Enables the E2E state machine.

**Parameters Description**

**Parameters Profile Description**

dataID 1, 4, 5,

[\[PRS\\_E2E\\_00923\]](#page-256-2), [\[PRS\\_E2E\\_00924\]](#page-256-3) and [\[PRS\\_E2E\\_00925\]](#page-258-1).c

<span id="page-256-2"></span>**[PRS\_E2E\_00923] Disable/enable configuration parameters**

attribute.

set as well.

<span id="page-256-3"></span>**[PRS\_E2E\_00924] E2E profile specific configuration parameters**

Protection.

profileName all This represents the identification of the concrete E2E profile. Possible profiles: 1

appear only once in the configuration. 5

257 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

(only CP), 2 (only CP), 4, 5, 6, 7, 8, 11, 22, 44, 4m, 7m, 8m, 44m.

This represents a unique numerical identifier. Note: ID is used for protection against masquerading. The details concerning the maximum number of values (this information is specific for each E2E profile) applicable for this attribute are controlled by a semantic constraint that depends on the category of the EndToEnd-

dataId is used as a unique identifier of a configuration object. One dataId can

ration options.

d

c

d

<span id="page-256-1"></span>**[PRS\_E2E\_00324]**

E2E supervision has the following configuration options for each protected data. Note that it is platform-specific how middleware associates a middleware communication

For each DataID, which uniquely represents data exchanged, there is a set of configu-

dThe options for a E2E-protected data shall be available as defined in

The E2Eheader is removed from the payload regardless from the setting of this

The E2E check is applied regardless from the setting of this attribute. In case disableEndToEndCheck is set, then disableEndToEndStateMachine should be

4

For fixed size data: length of data in bits.

dataIdList 2, 22 List of 16 dataID values, where a different value is transmitted depending on

dataIdMode 1, 11 This attribute describes the inclusion mode that is used to include the two-byte Data ID in E2E communication protection.

sourceId can appear only once in the configuration.

For variable size data: minimum length of data in bits.

For variable size data: maximum length of data in bits.

Offset of the E2E header in the Data[] array in bits.

This represents a unique numerical identifier. Note: ID is used for protection against masquerading among different sources producing the same data w.r.t.

sourceId is used as a unique identifier of the source producing certaing data. One

Maximum allowed difference between the counter value of the current message

received valid Data. The maxDeltaCounter is increased on each reception try but only reset when receiving a valid message. This is to compensate for and tolerate

behavior, as before AUTOSAR Classic Platform Release 4.2,True: mapping according to new profiles (profile 4 and newer) interpretation of status, introduced in

1, 2 The maximum amount of missing or repeated Data which the receiver does not

expect to exceed under normal communication conditions.

after exceeding the maxNoNewOrRepeatedData threshold.

sourceID 4m, 7m,

dataLength 1, 2, 5,

minDataLength 4, 6, 7,

maxDataLength 4, 6, 7,

offset 2, 4, 5,

maxDeltaCounter 4, 5, 6,

**Parameters of legacy profiles (Only CP)**

maxNoNewOrRepeated-

Data

c

8m, 44m

11, 22

8, 44, 4m, 7m, 8m, 44m

8, 44, 4m, 7m, 8m, 44m

6, 7, 8, 22, 44, 4m, 7m, 8m, 44m

7, 8, 11, 22, 44, 4m, 7m, 8m, 44m the dataID.

counter value.

counterOffset 1, 11 Offset of the counter in the Data[] array in bits. Fixed for AP to 8. crcOffset 1, 11 Offset of the CRC in the Data[] array in bits. Fixed for AP to 0.

lost messages.

dataIdNibbleOffset 1, 11 Offset of the dataID nibble in the Data[] array in bits. Fixed for AP to 12.

and the previous valid message.

maxDeltaCounterInit 1, 2 Initial maximum allowed gap between two counter values of two consecutively

syncCounterInit 1, 2 The number of messages required for validating the consistency of the counter

profileBehavior 1, 2 Mapping of specific profile status values to unified profileStatus. False: legacy

AUTOSAR Classic Platform Release 4.2.

<span id="page-258-1"></span>**[PRS\_E2E\_00925] E2E state machine configuration parameters**

transitToInvalidExtended E2E State machine behavior concerning transition from

as in Autosar R19-11 or before)

windowSizeValid Size of the monitoring window of state Valid for the E2E state machine. windowSizeInvalid Size of the monitoring window of state Invalid for the E2E state machine. windowSizeInit Size of the monitoring window of state Init for the E2E state machine. clearFromValidToInvalid Clear monitoring window on transition from state Valid to state Invalid.

maxErrorStateInit Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was

maxErrorStateInvalid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was

maxErrorStateValid Maximum number of checks in which ProfileStatus equal to E2E\_P\_ERROR was

minOkStateInit Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

minOkStateInvalid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

minOkStateValid Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined,

This section contains general platform independent constraints. These belong to the

259 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

configuration parameters mentioned in [\[PRS\\_E2E\\_00925\]](#page-258-1).

within the last WindowSizeInit checks, for the state E2E\_SM\_INIT.

within the last WindowSizeInvalid checks, for the state E2E\_SM\_INVALID.

within the last WindowSizeValid checks, for the state E2E\_SM\_VALID.

(state machine extended) combinedNoDataInitCount E2E State machine behavior concerning transition from

E2E\_SM\_NODATA or E2E\_SM\_INIT to E2E\_SM\_INVALID

E2E\_SM\_NODATA or E2E\_SM\_INIT to E2E\_SM\_INVALID

without transitioning to the state E2E\_SM\_INVALID is combined.

Value=0 (false): no direct transition from E2E\_SM\_NODATA to E2E\_SM\_INVALID, no transition from E2E\_SM\_INIT to E2E\_SM\_INVALID due to counter-related faults (behavior

value=1 (true): direct transition from E2E\_SM\_NODATA to E2E\_SM\_INVALID covered, transition from E2E\_SM\_INIT to E2E\_SM\_INVALID due to counter-related faults covered

Value=0 (false) or not defined: Count of E2E checks in state E2E\_SM\_NODATA or E2E\_SM\_INIT without transitioning to the state E2E\_SM\_INVALID is separated per state. See [Section](#page-251-0) [6.20.4](#page-251-0) for hints with respect to FTTI. (Behavior as in AUTOSAR R23-11 or

value=1 (true): Count of E2E checks in the state E2E\_SM\_NODATA or E2E\_SM\_INIT

determined, within the last WindowSizeInit checks, for the state E2E\_SM\_INIT.

determined, within the last WindowSizeInvalid checks, for the state E2E\_SM\_INVALID.

determined, within the last WindowSizeValid checks, for the state E2E\_SM\_VALID.

*Upstream requirements:* [RS\\_E2E\\_08534,](#page-21-4) [RS\\_E2E\\_08542](#page-23-0)

before).

**Parameters Description**

d

c

<span id="page-258-0"></span>**8.1 General Constraints**

<span id="page-259-0"></span>**8.1.1 E2E State Machine Settings**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**StateInit and minOkStateInvalid** *Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

**rorStateInit and windowSizeInit** *Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

dThe following restriction shall be respected:

dThe following restriction shall be respected:

rorStateInvalid >= 0c

**windowSizeValid**

SizeValidc

**dowSizeValid**

Validc

<span id="page-259-1"></span>**[PRS\_E2E\_CONSTR\_03176] Value range of windowSizeValid**

dThe value of the windowSizeValidattribute shall be greater or equal to 1.c

<span id="page-259-5"></span>**[PRS\_E2E\_CONSTR\_06301] Dependency between windowSizeInvalid and**

dThe following restriction shall be respected: windowSizeInvalid <= window-

<span id="page-259-6"></span>**[PRS\_E2E\_CONSTR\_06302] Dependency between windowSizeInit and win-**

dThe following restriction shall be respected: windowSizeInit <= windowSize-

dmaxErrorStateInit and maxErrorStateInvalid The following restriction shall be respected: maxErrorStateValid >= maxErrorStateInit >= maxEr-

<span id="page-259-3"></span>**[PRS\_E2E\_CONSTR\_03178] Dependency between minOkStateValid, minOk-**

<span id="page-259-4"></span>**[PRS\_E2E\_CONSTR\_03179] Dependency between minOkStateInit, maxEr-**

260 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

1 <= minOkStateValid <= minOkStateInit <= minOkStateInvalidc

minOkStateInit + maxErrorStateInit <= windowSizeInitc

<span id="page-259-2"></span>**[PRS\_E2E\_CONSTR\_03177] Dependency between maxErrorStateValid**

<span id="page-260-0"></span>**[PRS\_E2E\_CONSTR\_03180] Dependency between minOkStateValid, maxEr-**

dThe following restriction shall be respected: minOkStateValid + maxErrorStat-

<span id="page-260-1"></span>**[PRS\_E2E\_CONSTR\_03181] Dependency between minOkStateInvalid, max-**

dThe following restriction shall be respected: minOkStateInvalid + maxEr-

261 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**rorStateValid and windowSizeValid**

**ErrorStateInvalid and windowSizeInvalid**

rorStateInvalid <= windowSizeInvalidc

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

eValid <= windowSizeValidc

<span id="page-261-0"></span>**9 Protocol usage and guidelines**

[Chapter](#page-26-0) [6](#page-26-0) also provides several requirements on usages.

<span id="page-261-1"></span>**9.1 E2E and SOME/IP**

limited to fixed length messages.

2. Protocol Version [8 bit]

3. Interface Version [8 bit]

4. Message Type [8 bit]

5. Return Code [8 bit]

<span id="page-261-3"></span>**[PRS\_E2E\_USE\_00741]**

c

6. Payload [variable size]

1. Payload [variable size]

*Upstream requirements:* [RS\\_E2E\\_08540](#page-23-1)

parts of the serialized SOME/IP message.

<span id="page-261-2"></span>**[PRS\_E2E\_UC\_00239]**

This chapter contains requirements on usage of E2E Supervision when designing and implementing safety-related systems, which are depending on E2E communication protection and which are not directly related to some specific functionality. Note that

Use case items like [PRS\_E2E\_UC\_xxx] represent general hints on how to use the

For the combination of E2E communication protection with SOME/IP, there needs to be a common definition of the on-wire protocol. Depending on architecture properties,

In general, all available E2E profiles can be used in combination with SOME/IP. However, they may have limitations, as for the maximum usable length of data, or being

dFor profiles 1, 2, 4, 5, 6, 7, 11, and 22 the E2E CRC should be calculated over the

dFor profiles 4m, 7m, 8m and 44m the E2E CRC shall be calculated over the following

262 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

E2E protocol. However, they should not be read as requirements or limitation.

the implementing components need to be configured and used accordingly.

The size of the E2E Header is dependent on the selected E2E profile.

*Upstream requirements:* [RS\\_E2E\\_08540,](#page-23-1) [RS\\_E2E\\_08541](#page-23-2)

following parts of the serialized SOME/IP message.

1. Request ID (Client ID / Session ID) [32 bit]

c

<span id="page-262-3"></span>**[PRS\_E2E\_UC\_00238]**

<span id="page-262-4"></span>**[PRS\_E2E\_UC\_00606]**

Return Code.c

response.c

**(server)**

**(client)**

1.c

*Upstream requirements:* [RS\\_E2E\\_08540,](#page-23-1) [RS\\_E2E\\_08541](#page-23-2)

<span id="page-262-0"></span>**9.2 Client-Server Communication**

Client-Server communication (see [Section](#page-48-0) [6.4\)](#page-48-0).

the maximum of the value range of the sequence counter.c

case the following has to be considered:

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

of the counter range all possible jumps are valid.

*Upstream requirements:* [RS\\_E2E\\_08541](#page-23-2)

dThe E2E header should be placed after the Return Code depending on the chosen Offset value. The default Offset is 64 bit, which puts the E2E header exactly after the

dWhen a client sends a request to the server, the server should use the received counter as sequence counter for the response, no matter if regular response or error

Some special profile for Client Server communication were created. These profiles are identified by letter "m" in their names. They contain special functionality for the use in

However, all other profiles can also be used for Client-Server communication. In this

<span id="page-262-1"></span>**[PRS\_E2E\_CONSTR\_06300] MaxDeltaCounter for Client-Server Communication**

dFor Client-Server Communication the MaxDeltaCounter on server-side shall be set to

<span id="page-262-2"></span>**[PRS\_E2E\_CONSTR\_06303] MaxDeltaCounter for Client-Server Communication**

dFor Client-Server Communication the MaxDeltaCounter on client-side shall be set to

Due to different send intervals of Clients the used counters will increment in a different rate, therefore counter jumps are inevitable. Due to the usage of the maximum value

Nonetheless the server could receive the same counter from two or more clients, which will raise a E2E\_P\_REPEATED error on the server side. Since the E2E-protection of Client-Server Communication cannot detect counter related errors reliably on the server side, the potentially raised E2E\_P\_REPEATED status code from the check func-

To detect specific communication failure modes e. g. loss a deadline monitoring on client side is required. Since the request and the response counter have to be equal, no deadline monitoring is possible via the E2E Protocol, this has to be implemented by

dThe E2E check function should be invoked at least once within FTTI (FTTI is for the

The E2E Supervision itself does not handle detected communication errors. It only detects such errors for single received data elements and returns this information to the callers (e.g. SW-Cs), which have to react appropriately. A general standardization

dThe user (caller) of E2E Supervision, in particular the receiver, should provide the

The length of the message and the achieved hamming distance for a given CRC are related. To ensure the required diagnostic coverage the maximum length of data elements protected by a CRC needs to be selected appropriately. The E2E profiles are

264 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

intended to protect inter-ECU communication with lengths as listed in [Table](#page-264-4) [9.1](#page-264-4)

error handling mechanisms for the faults detected by the E2E Supervision.c

<span id="page-263-2"></span>**9.5 Maximal lengths of Data, communication buses**

safety goals from which the requirements for this E2E checks are derived).c

of the error handling of an application is usually not possible.

tion can be interpreted as E2E\_P\_OK.

<span id="page-263-0"></span>**9.3 Periodic use of E2E check**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

the E2E Protocol user.

<span id="page-263-4"></span>**[PRS\_E2E\_UC\_00325]**

<span id="page-263-1"></span>**9.4 Error handling**

<span id="page-263-3"></span>**[PRS\_E2E\_UC\_00235]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

All length values stated in this section are based on assumptions on suitable hamming distances for specific scenarios, without explicitly listing those assumptions. As such,

<span id="page-264-4"></span>**E2E Profile Suggested maximum applicable length including control**

**Table 9.1: E2E maximum data length**

In E2E Profiles 1 and 2, the Hamming Distance is 2, up to the given lengths. Due to 8

dIn case of inter-ECU communication over FlexRay, the length of the complete Data (including application data, CRC and counter) protected by E2EProfiles 1, 2, 11, or 22

This requirement only contains a reasonable maximum length evaluated during the design of the E2E profiles. The responsibility to ensure the adequacy of the implemented E2E communication protection using E2E Supervision for a particular system remains

dIn case of inter-ECU communication over FlexRay, CAN, CAN FD, Ethernet suggested max. data length can be adopted (extended or reduced) if it can be justified by an

dIn case of CAN or LIN the length of the complete data ele-ment (including application data, CRC and counter) protected by E2E Profiles 1 or 11 should not exceed 8 bytesc

dThe length of the complete Data (including application data and E2E header) pro-

265 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**fields for inter-ECU communication**

actual suitable values may differ based on the use case scenarios.

E2E Profile 1 and 11 32B E2E Profile 2 and 22 32B E2E Profile 4 and 4m 4 kB E2E Profile 5 4 kB E2E Profile 6 4 kB E2E Profile 7 and 7m 4 MB

<span id="page-264-0"></span>**[PRS\_E2E\_UC\_00051]**

should not exceed 32 bytesc

<span id="page-264-3"></span>**[PRS\_E2E\_UC\_00466]**

<span id="page-264-1"></span>**[PRS\_E2E\_UC\_00061]**

<span id="page-264-2"></span>**[PRS\_E2E\_UC\_00351]**

by the user.

bit CRC, the burst error detection is up to 8 bits.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

analysis of a particular use case or network architecture.c

tected by E2E Profiles 4, 5, 6 or 4m should not exceed 4kB.c

<span id="page-265-2"></span>**[PRS\_E2E\_UC\_00316]**

<span id="page-265-3"></span>**[PRS\_E2E\_UC\_00236]**

tection capability.c

information".

defined for the E2E Profiles.

<span id="page-265-1"></span>**[PRS\_E2E\_UC\_00170]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

error remains undetected by the E2E Supervision.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08539](#page-22-0)

tected by E2E Profile 7 or 7m should not exceed 4MB.c

<span id="page-265-0"></span>**9.6 Functional Safety Requirements**

dThe length of the complete Data (including application data and E2E header) pro-

dWhen using E2E Supervision, the designer of the functional or technical safety concept of a particular system using E2E Supervision should evaluate the maximum permitted length of the protected Data in that system, to ensure an appropriate error de-

Thus, the specific maximum lengths for a particular system may be shorter (or maybe in some rare cases even longer) than the recommended maximum applicable lengths

If the protected data length exceeds the network bus frame limit (or payload limit), the data can be segmented on the sender side after the E2E communication protection, and be assembled on the receiver side before the E2E evaluation. The possible faults happening during segmentation/desegmentation can be considered as "corruption of

dWhen designing the functional or technical safety concept of a particular system any user of E2E should ensure that the transmission of one undetected erroneous data element in a sequence of data elements between sender and receiver, protected with profile 1, 11, 2, 22, will not directly lead to the violation of a safety goal of this system.c

In other words, SW-C shall be able to tolerate the reception of one erroneous data element, whose error was not detected by the E2E Supervision. What is not required is that an SW-C tolerates two consecutive undetected erroneous data elements, because it is enough unlikely that two consecutive Data are wrong AND that for both Data the

When using LIN as the underlying communication network the residual error rate on protocol level is several orders of magnitude higher (compared to FlexRay and CAN) for the same bit error rate on the bus. The LIN checksum compared to the protocol CRC of FlexRay (CRC-24) and CAN (CRC-15) has different properties (e.g. hamming

distance) resulting in a higher number of undetected errors coming from the bus (e.g. due to EMV). In order to achieve a maximum allowed residual error rate on application level, different error detection capabilities of the application CRC may be necessary,

E2E Profile 1 with E2E\_P01DataIDMode = E2E\_P01\_DATAID\_BOTH and E2E Profile 11 with E2E\_P11DataIDMode = E2E\_P11\_DATAID\_BOTH uses an implicit 2-byte Data ID, over which CRC8 is calculated. As a CRC over two different 2-byte numbers may result with the same CRC, some precautions must be taken by the user. See

dAny user of E2E Supervision should ensure, that within one implementation of a communication network every source of safety-related Data, pro-tected by E2E Supervi-

This chapter provides some requirements and recommendations on how safety-related messages shall or should be defined. These recommendations can be also extended

This chapter provides some requirements and recommendation on how safety-related data structures shall or can be defined. They could also be extended to non-safety-

dWhen using E2E Profiles, messages that have length < 8 bits should be allocated to

dWhen using E2E Profiles, messages that have length >= 8 bits should start or finish

267 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

one byte of a message, i.e. they should not span over two bytes.c

SWS\_E2ELibrary items PRS\_E2E\_UC\_00072 and PRS\_E2E\_UC\_00073 [\[4\]](#page-15-6).

depending on the strength of the protection on the bus protocol level.

<span id="page-266-4"></span>**[PRS\_E2E\_UC\_00171]**

<span id="page-266-0"></span>**9.7 Message Layout**

<span id="page-266-2"></span>**[PRS\_E2E\_UC\_00062]**

<span id="page-266-3"></span>**[PRS\_E2E\_UC\_00063]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

to non-safety-related data transmissions.

<span id="page-266-1"></span>**9.7.1 Alignment of signals to byte limits**

related data structures if found adequate.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

at the byte limit of a messagec

sion, has a unique Source ID (E2E Profiles 4m, 7m).c

<span id="page-267-3"></span>**[PRS\_E2E\_UC\_00320]**

8 bits.c

to the Byte limits.

<span id="page-267-0"></span>**9.7.2 Unused bits**

<span id="page-267-2"></span>**[PRS\_E2E\_UC\_00173]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-267-1"></span>**9.7.3 Byte order (Endianness)**

defined default value before calculation of the CRC.

to a default value configured for the message).c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

dWhen using E2E Profiles, the length of the data to be protected should be multiple of

The previous recommendations cause that signals of type uint8, uint16 and uint32 fit exactly to respectively one, two or four byte(s) of a message. These recommendations

Figure [Figure](#page-267-4) [9.1](#page-267-4) is an example of signals (CRC, Alive and Sig1) that are not aligned

<span id="page-267-4"></span>**Figure 9.1: Example for alignment not following recommendations**

It can happen that some bits in a protected data structure are unused. In such a case, the sender does not send signals represented by these bits, and the receiver does not expect to receive signals represented by these bits. In order to have a systematically defined data structure and sender-receiver behavior, the unused bits are set to the

dAny sender, which uses the E2E-Profiles, should fill all unused areas of a messages

For signal based communication of I-PDU's this is defined in the system template parameter ISignalIpdu.unusedBitPattern. The attribute unusedBitPattern is actually an

For each signal that is longer than 1 byte (e.g. uint16, uint32), the bytes of the signal

268 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

8-bit Byte pattern. It can take any value from 0x00 to 0xFF. Often 0xFF is used.

need to be placed in associated endianness. There are two ways to do it:

also cause that for uint8, uint16 and uint32, the bit offsets are a multiple of 8.

1. start with the least significant byte first - the significance of the byte increases with the increasing byte significance. This is called little Endian (i.e. little end

2. start with the most significant byte first - the significance of the byte decreases with the increasing byte significance. This is called big Endian (i.e. big end first).

For signal communication the underlaying COM-stack in contrary is responsible for copying each signal into/from an I-PDU (i.e. for serialization of set of variables into an array). An I-PDU is transmitted over a network without any alteration. Before placing a

2. Sender copies the converted data on I-PDU (serializes the signal), while copying

3. Sender COM delivers unaltered I-PDU to receiver COM (an I-PDU is just a byte

4. Receiver COM converts the Endianness of the signals in the received I-PDU (if

To achieve high level of interoperability, the automotive networks recommend a partic-

**Table 9.2: Networks and their byte order**

The networks that have been initially targeted by E2E, which have been FlexRay, CAN

dAny user of an E2E Profile should place multi-Byte data in the same byte order as the

269 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

signal in an I-PDU, COM can, if needed, change the byte Endianness the value:

1. Sender converts the byte Endianness of the data

5. Receiver COM returns the converted signals.

<span id="page-268-1"></span>ular byte order, which is depicted in table [Table](#page-268-1) [9.2.](#page-268-1)

<span id="page-268-0"></span>**[PRS\_E2E\_UC\_00055]**

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

underlaying communication network.c

array unaltered by lower layers of the network stack),

configured). It may also do the sign extension (if configured),

**Network Byte order** FlexRay Little Endian CAN Little Endian LIN Little Endian TCP/IP Big Endian Byteflight Big Endian MOST Big Endian

and LIN are Little Endian, which results with the following requirement:

only used bits from the signals,

first).

<span id="page-269-0"></span>**9.8 Configuration constraints on Data IDs**

To be able to verify the identity of the data elements or signal groups, none of two are allowed to have the same Data ID (E2E Profiles 1, 4, 5, 6, 7, 11, 4m, 7m) or same

It is recommended that the value of the Data ID be assigned by a central authority rather than by the developer of the software-component. The Data IDs are defined in

dAny user of E2E Protocol should ensure that within one implementation of a communication network every safety-related data element, protected by E2E Protocol, has a unique Data ID (E2E Profiles 1, 4, 5, 6, 7, 11, 4m, 7m) or a unique DataIDList[] (for

Note: For Profile 1 requirement (PRS\_E2E\_UC\_00071) may not be sufficient in some cases, because Data ID is longer than CRC, which results with additional requirements PRS\_E2E\_UC\_00072 and PRS\_E2E\_UC\_00073. In Case of Profile 1 the ID can be encoded in CRC by double Data ID configuration (both bytes of Data ID are included in CRC every time), or in alternating Data ID configuration (high byte or low byte of Data ID are put in CRC alternatively, depending of parity of Counter), there are different

In E2E Profiles 1 and 11, the CRC is 8 bits, whereas Data ID is 16bits. In the double Data ID configuration (both bytes of Data ID are included in CRC every time), like it is in the E2E variant 1A, all 16 bits are always included in the CRC calculation. In consequence, two different 16 bit Data IDs DI1 and DI2 of data elements DE1 and DE2 may have the same 8 bit CRC value. Now, a possible failure mode is for example that a gateway incorrectly routes a safety-related signal DE1 to the receiver of DE2. The receiver of DE2 receives DE1, but because the DI1 and DI2 are identical, the receiver might accept the message (this assumes that by accident the counter was also correct

To resolve this, there are additional requirements limiting the usage of ID space. Data elements with ASIL B and above shall have unique CRC over their Data ID, and signals having ASIL A requirements shall have a unique CRC over their Data IDs for a given

270 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

additional requirements/constraints described in the sections below.

<span id="page-269-2"></span>**9.8.2 Double Data ID configuration of E2E Profile 1 and 11**

and that possibly data length was the same for DE1 and DE2).

Software Component Template, and then realized in E2E\_PXXConfig structures.

DataIDList[] (E2E Profile 2, 22) within one system of communicating ECUs.

<span id="page-269-1"></span>**9.8.1 Data IDs**

<span id="page-269-3"></span>**[PRS\_E2E\_UC\_00071]**

E2EProfile 2, 22).c

data element/signal length.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

<span id="page-270-0"></span>**[PRS\_E2E\_UC\_00072]**

16-bit naming space.

<span id="page-270-1"></span>**[PRS\_E2E\_UC\_00073]**

same lengthas DE1, where

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

configuration), then CRC(DI1) = CRC(DI2) is allowed.

=

c

=

c

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

dAny user of Profile 1 or 11 in Double Data ID configuration should ensure that assuming two data elements DE1 and DE2 on the same system (vehicle): for any data element DE1 having ASIL B, ASIL C or ASIL D requirements with Data ID DI1, there should not exist any other data element DE2 (of any ASIL) with Data ID DI2, where:

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI1),highbyte(DI1)} )

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI2),highbyte(DI2)} ).

The above requirement limits the usage of Data IDs of data having ASIL B, C, D to 255 distinct values in a given ECU, but gives the flexibility to define the Data IDs within the

For data elements having ASIL A requirements, the requirement is weaker - it requires

dAny user of Profile 1 or 11 in Double Data ID configuration should ensure, that assuming two data elements DE1 and DE2, on the same system (vehicle): for any data element DE1 having ASIL A requirements with Data ID DI1, there should not exist any other data element DE2 (having ASIL A requirements) with Data ID DI2 and of the

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI1),highbyte(DI1)} )

Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI2),highbyte(DI2)} ).

The above two requirements PRS\_E2E\_UC\_00072 and PRS\_E2E\_UC\_00073 assume that DE1 and DE2 are on the same system. If DE1 and DE2 are exclusive (i.e. either DE1 or DE2 are used, but never both together in the same system / vehicle configuration, e.g. DI is available in coupe configuration and DI2 in station wagon

271 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

that there are no CRC collisions for the ASIL A signals of the same length:

exist any other data element DE2 (of any ASIL) with Data ID DI2, where:

<span id="page-271-0"></span>**9.8.3 Alternating Data ID configuration of E2E Profile 1 and 11**

receptions to verify the Data ID of received Data.

with a different CRC over the Data ID low byte.

*Upstream requirements:* [RS\\_E2E\\_08528](#page-19-1)

exclude the invalid value 0xF).

*Upstream requirements:* [RS\\_E2E\\_08527](#page-19-2)

<span id="page-271-3"></span>**[PRS\_E2E\_UC\_00308]**

<span id="page-271-2"></span>**[PRS\_E2E\_UC\_00317]**

should be respected:

= 0)

ID.

c

c

<span id="page-271-1"></span>**9.8.4 Nibble configuration of E2E Profile 1 and 11**

1. the high nibble of high byte of Data ID is equal to 0

bus that uses E2E Profile in Double Data ID configuration.

and < 4'096 (0x10'00 - it means they fit to 12 bits).

In the alternating Data ID configuration, either high byte or low byte of Data ID is put in CRC alternatively, depending of parity of Counter. In this configuration, two consecutive Data are needed to verify the data identity. This is not about the reliability of the checksum or software, but really the algorithm constraint, as on every single Data only a single byte of the Data ID is transmitted and therefore it requires two consecutive

In the nibble Data ID configuration of E2E Profile 1 and 11, the low byte is not transmitted, but included in the CRC. Because the low byte has the length of 8 bits, it is the same as the CRC.Therefore, if two Data IDs are different in the low byte, this results

dAny user of Profile 1 or 11 in Nibble Data ID configuration should ensure that:

2. the low nibble of high byte of Data ID is within the range 0x1..0xE (to avoid collisions with other E2E Profile 1 configurations that have 0x0 on this nibble, and to

3. The low byte of Data ID is different to low byte of any Data ID present in the same

dWhen using E2E Profile Variants 1/11A and 1/11C in one bus/system, the following

1. 1/11A data should use IDs that are < 256 (this means high byte shall be always

2. 1/11C data should use IDs that are >= 256 (this means high byte is always != 0)

3. Any low byte of 1/11C data id should be different to any low byte of 1/11A data

Thanks to the Data ID distribution according to the above requirement, addressing errors can be detected: in particular, it can be detected when 1/11C message arrives to 1/11A destination. If 1/11C message receives to a 1/11A destination, then the CRC check will pass if low byte of the sent 1/11C message equals to the expected 1/11A

Example: 1A may use addresses 0 to 199, while 1C may use addresses where low byte is 200 to 255 and high byte is between 1 and 15. This allows to use additional (256-200)\*15 = 840 Data IDs. Once it is known, the corresponding E2E Library CRC

273 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

address - and this is excluded by the above requirement.

routines should be used.

<span id="page-273-0"></span>**A Usage and generation of DataID Lists for E2E**

An appropriate selection of DataIDs for the DataIDList in E2E Profiles 2 and 22 allows increasing the number of messages for which detection of masquerading is possible. The DataID is used when calculating the CRC checksum of a message, whereas the DataID is not part of the transmitted message itself, i.e. the message received by the

Any receiver of the intended message needs to know the DataID a priori. The performed check of the received CRC at the receiver side does only match if and only if the assumed DataID on the receiver side is identical to the DataID used at the sender side. Thus, the DataID allows protecting messages against masquerading. It is important that the used DataID is known solely by the intended sender and the intended

With a constant DataID (independent of the Counter) the maximum number of messages that can be protected independently using E2E Profile 2 is limited by the length of the CRC (i.e. with a CRC length of 8 bits the number of independent DataID is 2 \* 8 = 256, this equates to the maximum number of independent messages for detection of

However, E2E Profiles 2 and 22 uses a method to allow more messages to be protected against masquerading by exploiting the prerequisite that a single erroneously received message content does not violate the safety goal (a basic assumption taken in the

The basic idea in E2E Profiles 2 and 22 is to use a DataIDList with several DataIDs that are selected in a dynamic behavior for the calculation of the CRC checksum. The DataID is determined by selecting one element out of DataIDList, using the value of

The examples given below were selected to show two exemplary use cases. It is

Although the examples take some assumptions on the configuration, the argumentation is valid without loss of generality. For sake of simplicity, these additional constraints are

Consider a network with one or more nodes as sender (messages A to F) and one node as the intended receiver of the safety relevant message (message B). The messages

274 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

are configured to use the DataIDList as shown in [Figure](#page-274-1) [A.1](#page-274-1) and [Figure](#page-274-2) [A.2.](#page-274-2)

Counter as an index (for detailed description see E2E profile 2).

demonstrated how the detection of masquerading is performed.

**profile 2 and 22**

receiver does not contain this information.

design of applications of receiving SW-Cs).

not explained in the following examples.

<span id="page-273-2"></span>**A.1.1 Assumptions**

<span id="page-273-1"></span>**A.1 Example A (persistent routing error)**

receiver.

masquerading).

<span id="page-274-1"></span>**Figure A.1: Example for alignment not following recommendations -> Sender-ECU IDs**

<span id="page-274-2"></span>**Figure A.2: Example for alignment not following recommendations -> Receiver-ECU IDs**

In the example of Figure A.3 it is assumed that a routing error occurs at a specific point in time. All messages are of same length. The routing error persists until it is detected. For instance a bit flip of the routing table in a gateway could lead to such a constant misrouting. It is further assumed that the senders of messages B and E have the same

The receiver should only receive message B and expects therefore the DataIDs of DataIDList of message B. Every time the expected DataID matches with the used DataID in the CRC-protected message, the result of the CRC check will be valid. In any other case the CRC checksum in the message differs from the expected CRC result

As depicted, the first routing error occurs when both senders reach Counter = 6. Since the DataIDList in both senders have DataID = 18 for Counter = 6, the receiver will not detect the erroneously routed message of sender E. However, for any other Counter the values of DataIDs do not match, thus the CRC check in the receiver will be not valid. With this, it is obvious that the misrouting is detected at least for the second

275 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

received misrouted message (even if some messages were not received at all).

sequence counter (worst case situation for detection in the receiver).

and the outcome of the CRC check is not valid.

<span id="page-274-0"></span>**A.1.2 Solution**

**Figure A.3: Example A configuration**

Not every DataIDList is allowed to be used for every message length. A short explana-

Consider a message G with a total length of 8 bytes. Both, sender and receiver are

<span id="page-275-1"></span>**Figure A.4: Example B configuration (forbidden configuration)**

For the defined CRC generator polynomial in profile 2 and 22 the CRC checksums are

276 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Without loss of generality the payload is assumed to be [22,33,44,55,66,77].

<span id="page-275-0"></span>**A.1.3 Example B (forbidden configuration)**

tion to demonstrate this is shown in this example.

as follows:

configured to use the DataIDList depicted in [Figure](#page-275-1) [A.4](#page-275-1)

Counter Data DataID CRC-result

CRC( 0,22,33,44,55,66,77, 73) = 114 CRC( 1,22,33,44,55,66,77,144) = 197 CRC( 2,22,33,44,55,66,77,215) = 66 CRC( 3,22,33,44,55,66,77, 35) = 66 CRC( 4,22,33,44,55,66,77,106) = 207 CRC( 5,22,33,44,55,66,77,177) = 38 CRC( 6,22,33,44,55,66,77,248) = 20 CRC( 7,22,33,44,55,66,77, 68) = 165 CRC( 8,22,33,44,55,66,77,139) = 120 CRC( 9,22,33,44,55,66,77,210) = 44 CRC(10,22,33,44,55,66,77, 30) = 110 CRC(11,22,33,44,55,66,77,101) = 23

CRC(12,22,33,44,55,66,77,172) = 121 CRC(13,22,33,44,55,66,77,243) = 207 CRC(14,22,33,44,55,66,77, 63) = 141 CRC(15,22,33,44,55,66,77,134) = 175

on the bus).

<span id="page-276-0"></span>**A.2 Conclusion**

with a static DataID.

message length.

target network.

<span id="page-276-1"></span>**A.3 DataID List example**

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

<span id="page-285-0"></span>**B Change History**

<span id="page-285-2"></span>**B.1.1 Added Constraints**

[\[PRS\\_E2E\\_CONSTR\\_03176\]](#page-259-1) in

[\[PRS\\_E2E\\_CONSTR\\_03177\]](#page-259-2) in

[\[PRS\\_E2E\\_CONSTR\\_03178\]](#page-259-3) in

[\[PRS\\_E2E\\_CONSTR\\_03179\]](#page-259-4) in

[\[PRS\\_E2E\\_CONSTR\\_03180\]](#page-260-0) in

[\[PRS\\_E2E\\_CONSTR\\_03181\]](#page-260-1) in

[\[PRS\\_E2E\\_CONSTR\\_06300\]](#page-262-1) in

[\[PRS\\_E2E\\_CONSTR\\_06301\]](#page-259-5) in

[\[PRS\\_E2E\\_CONSTR\\_06302\]](#page-259-6) in

<span id="page-285-3"></span>**B.1.2 Changed Constraints**

<span id="page-285-4"></span>**B.1.3 Deleted Constraints**

Constraint

Constraint

Constraint

Constraint

Constraint

Constraint

Constraint

[Section](#page-262-0) [9.2](#page-262-0)

Constraint

Constraint

N/A

N/A

[Section](#page-259-0) [8.1.1](#page-259-0)

[Section](#page-259-0) [8.1.1](#page-259-0)

[Section](#page-259-0) [8.1.1](#page-259-0)

[Section](#page-259-0) [8.1.1](#page-259-0)

[Section](#page-259-0) [8.1.1](#page-259-0)

[Section](#page-259-0) [8.1.1](#page-259-0)

[Section](#page-259-0) [8.1.1](#page-259-0)

[Section](#page-259-0) [8.1.1](#page-259-0)

<span id="page-285-1"></span>**B.1 Constraint History R19-11**

**Number Heading**

Value range of windowSizeValid

and minOkStateInvalid

Valid and windowSizeValid

**Table B.1: added Constraints in R19-11**

286 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

and windowSizeInit

Valid

rorStateInit and maxErrorStateInvalid

rorStateInvalid and windowSizeInvalid

MaxDeltaCounter for Client-Server Communication

Dependency between maxErrorStateValid, maxEr-

Dependency between minOkStateValid, minOkStateInit

Dependency between minOkStateInit, maxErrorStateInit

Dependency between minOkStateValid, maxErrorState-

Dependency between minOkStateInvalid, maxEr-

Dependency between windowSizeInvalid and windowSize-

Dependency between windowSizeInit and windowSizeValid

<span id="page-286-0"></span>**B.1.4 Added Specification Items**

<span id="page-286-1"></span>**B.1.5 Changed Specification Items**

<span id="page-286-2"></span>**B.1.6 Deleted Specification Items**

<span id="page-286-3"></span>**B.2 Change History R20-11**

<span id="page-286-4"></span>**B.2.1 Added Constraints in R20-11**

<span id="page-286-5"></span>**B.2.2 Changed Constraints in R20-11**

<span id="page-286-6"></span>**B.2.3 Deleted Constraints in R20-11**

**Number Heading**

[\[PRS\\_E2E\\_00640\]](#page-86-3)

[\[PRS\\_E2E\\_00644\]](#page-99-3) [\[PRS\\_E2E\\_00645\]](#page-99-4) [\[PRS\\_E2E\\_00646\]](#page-102-1) [\[PRS\\_E2E\\_00647\]](#page-124-4)

<span id="page-286-7"></span>**B.2.4 Added Specification Items in R20-11**

[\[PRS\\_E2E\\_00641\]](#page-249-1) Mapping Profile 1 to State Machine

5

287 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

N/A

N/A

N/A

none

none

none

4

5

288 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00670\]](#page-250-1) Mapping Profile 2 to State Machine

[\[PRS\\_E2E\\_00648\]](#page-124-5) [PRS\_E2E\_00649] [PRS\_E2E\_00650] [\[PRS\\_E2E\\_00651\]](#page-130-2) [\[PRS\\_E2E\\_00652\]](#page-141-2) [\[PRS\\_E2E\\_00653\]](#page-142-3) [\[PRS\\_E2E\\_00654\]](#page-143-1) [\[PRS\\_E2E\\_00655\]](#page-154-2) [\[PRS\\_E2E\\_00656\]](#page-155-3) [\[PRS\\_E2E\\_00657\]](#page-156-1) [PRS\_E2E\_00658] [PRS\_E2E\_00659] [\[PRS\\_E2E\\_00660\]](#page-159-2) [\[PRS\\_E2E\\_00661\]](#page-183-3) [\[PRS\\_E2E\\_00662\]](#page-183-4) [\[PRS\\_E2E\\_00663\]](#page-185-2) [PRS\_E2E\_00664] [PRS\_E2E\_00665] [\[PRS\\_E2E\\_00666\]](#page-198-2) [\[PRS\\_E2E\\_00667\]](#page-127-2) [\[PRS\\_E2E\\_00668\]](#page-245-2) [\[PRS\\_E2E\\_00669\]](#page-246-1)

[\[PRS\\_E2E\\_00673\]](#page-28-4) [\[PRS\\_E2E\\_00675\]](#page-234-2) [\[PRS\\_E2E\\_00676\]](#page-235-0) [\[PRS\\_E2E\\_00677\]](#page-253-0) [\[PRS\\_E2E\\_00678\]](#page-253-2) [PRS\_E2E\_00679] [PRS\_E2E\_00680] [PRS\_E2E\_00681] [PRS\_E2E\_00682] [PRS\_E2E\_00683] [PRS\_E2E\_00684] [PRS\_E2E\_00685] [PRS\_E2E\_00686] [PRS\_E2E\_00687] [PRS\_E2E\_00688] [PRS\_E2E\_00689]

4

5

289 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00690] [PRS\_E2E\_00691] [PRS\_E2E\_00692] [PRS\_E2E\_00693] [PRS\_E2E\_00694] [PRS\_E2E\_00695] [PRS\_E2E\_00696] [PRS\_E2E\_00697] [PRS\_E2E\_00698] [PRS\_E2E\_00699] [PRS\_E2E\_00700] [PRS\_E2E\_00701] [PRS\_E2E\_00702] [PRS\_E2E\_00703] [PRS\_E2E\_00704] [PRS\_E2E\_00705] [\[PRS\\_E2E\\_00706\]](#page-163-2) [\[PRS\\_E2E\\_00707\]](#page-200-2) [PRS\_E2E\_00708] [PRS\_E2E\_00709] [PRS\_E2E\_00710] [PRS\_E2E\_00711] [PRS\_E2E\_00712] [PRS\_E2E\_00713] [PRS\_E2E\_00714] [PRS\_E2E\_00715] [PRS\_E2E\_00716] [PRS\_E2E\_00717] [PRS\_E2E\_00718] [PRS\_E2E\_00719] [PRS\_E2E\_00720] [PRS\_E2E\_00721] [PRS\_E2E\_00722] [PRS\_E2E\_00723] [PRS\_E2E\_00724] [PRS\_E2E\_00725] [PRS\_E2E\_00726] [PRS\_E2E\_00727] [PRS\_E2E\_00728]

4

5

290 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00738] Mapping Profile 44 to State Machine

[PRS\_E2E\_00729] [PRS\_E2E\_00730] [PRS\_E2E\_00731] [PRS\_E2E\_00732] [PRS\_E2E\_00733] [PRS\_E2E\_00734] [\[PRS\\_E2E\\_00735\]](#page-202-2) [\[PRS\\_E2E\\_00736\]](#page-161-1) [PRS\_E2E\_00737]

[\[PRS\\_E2E\\_00739\]](#page-28-5) [\[PRS\\_E2E\\_00740\]](#page-216-1) [PRS\_E2E\_00741] [PRS\_E2E\_00742] [\[PRS\\_E2E\\_00743\]](#page-29-2) [PRS\_E2E\_00744] [PRS\_E2E\_00745] [PRS\_E2E\_00746] [PRS\_E2E\_00747] [PRS\_E2E\_00748] [PRS\_E2E\_00749] [PRS\_E2E\_00750] [PRS\_E2E\_00751] [PRS\_E2E\_00752] [PRS\_E2E\_00753] [PRS\_E2E\_00756] [PRS\_E2E\_00757] [PRS\_E2E\_00758] [PRS\_E2E\_00759] [PRS\_E2E\_00760] [PRS\_E2E\_00761] [PRS\_E2E\_00762] [PRS\_E2E\_00763] [PRS\_E2E\_00764] [PRS\_E2E\_00765] [PRS\_E2E\_00766] [PRS\_E2E\_00767]

[PRS\_E2E\_00768] Draft [PRS\_E2E\_00769] Draft

4

5

291 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading** [PRS\_E2E\_00770] Draft [PRS\_E2E\_00771] Draft

[PRS\_E2E\_00811] Draft [PRS\_E2E\_00812] Draft

[PRS\_E2E\_00772] [PRS\_E2E\_00773] [PRS\_E2E\_00774] [PRS\_E2E\_00775] [PRS\_E2E\_00776] [PRS\_E2E\_00777] [PRS\_E2E\_00778] [PRS\_E2E\_00779] [PRS\_E2E\_00780] [PRS\_E2E\_00781] [\[PRS\\_E2E\\_00783\]](#page-220-2) [PRS\_E2E\_00784] [PRS\_E2E\_00785] [PRS\_E2E\_00787] [PRS\_E2E\_00788] [PRS\_E2E\_00789] [PRS\_E2E\_00790] [PRS\_E2E\_00791] [PRS\_E2E\_00792] [PRS\_E2E\_00793] [PRS\_E2E\_00794] [PRS\_E2E\_00795] [PRS\_E2E\_00796] [PRS\_E2E\_00799] [PRS\_E2E\_00800] [PRS\_E2E\_00801] [PRS\_E2E\_00802] [PRS\_E2E\_00803] [PRS\_E2E\_00804] [PRS\_E2E\_00805] [PRS\_E2E\_00806] [PRS\_E2E\_00807] [PRS\_E2E\_00808] [PRS\_E2E\_00809] [PRS\_E2E\_00810]

4

**Number Heading** [PRS\_E2E\_00813] Draft [PRS\_E2E\_00814] Draft

[PRS\_E2E\_00826] Mapping Profile 4m to State-Machine [PRS\_E2E\_00827] Mapping Profile 7m to State-Machine

[PRS\_E2E\_00850] Mapping Profile 8 to State Machine

5

292 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[PRS\_E2E\_00815] [PRS\_E2E\_00816] [PRS\_E2E\_00817] [PRS\_E2E\_00818] [PRS\_E2E\_00819] [PRS\_E2E\_00820] [PRS\_E2E\_00821] [PRS\_E2E\_00822] [PRS\_E2E\_00823] [PRS\_E2E\_00824] [PRS\_E2E\_00825]

[\[PRS\\_E2E\\_00828\]](#page-254-2) [PRS\_E2E\_00829] [PRS\_E2E\_00830] [PRS\_E2E\_00831] [PRS\_E2E\_00832] [PRS\_E2E\_00834] [PRS\_E2E\_00835] [PRS\_E2E\_00836] [PRS\_E2E\_00837] [PRS\_E2E\_00840] [PRS\_E2E\_00841] [PRS\_E2E\_00842] [PRS\_E2E\_00843] [PRS\_E2E\_00844] [PRS\_E2E\_00848] [PRS\_E2E\_00849]

[\[PRS\\_E2E\\_UC\\_-](#page-268-0)

[\[PRS\\_E2E\\_UC\\_-](#page-266-2)

[\[PRS\\_E2E\\_UC\\_-](#page-266-3)

[\[PRS\\_E2E\\_UC\\_-](#page-269-3)

[00055\]](#page-268-0)

[00062\]](#page-266-2)

[00063\]](#page-266-3)

[00071\]](#page-269-3)

4

**Table B.2: Added Specification Items in R20-11**

293 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_UC\\_-](#page-270-0)

[\[PRS\\_E2E\\_UC\\_-](#page-270-1)

[\[PRS\\_E2E\\_UC\\_-](#page-266-4)

[\[PRS\\_E2E\\_UC\\_-](#page-267-2)

[\[PRS\\_E2E\\_UC\\_-](#page-263-3)

[\[PRS\\_E2E\\_UC\\_-](#page-262-3)

[\[PRS\\_E2E\\_UC\\_-](#page-261-2)

[\[PRS\\_E2E\\_UC\\_-](#page-271-3)

[\[PRS\\_E2E\\_UC\\_-](#page-271-2)

[\[PRS\\_E2E\\_UC\\_-](#page-267-3)

[\[PRS\\_E2E\\_UC\\_-](#page-252-4)

[\[PRS\\_E2E\\_UC\\_-](#page-263-4)

[PRS\_E2E\_UC\_-

[\[PRS\\_E2E\\_UC\\_-](#page-262-4)

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[\[PRS\\_E2E\\_USE\\_-](#page-261-3)

[00072\]](#page-270-0)

[00073\]](#page-270-1)

[00171\]](#page-266-4)

[00173\]](#page-267-2)

[00235\]](#page-263-3)

[00238\]](#page-262-3)

[00239\]](#page-261-2)

[00308\]](#page-271-3)

[00317\]](#page-271-2)

[00320\]](#page-267-3)

[00321\]](#page-252-4)

[00325\]](#page-263-4)

00328]

[00606\]](#page-262-4)

00743]

00754]

00786]

00797]

[00741\]](#page-261-3)

<span id="page-293-0"></span>**B.2.5 Changed Specification Items in R20-11**

5

294 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00070\]](#page-84-2) [\[PRS\\_E2E\\_00082\]](#page-85-0) [\[PRS\\_E2E\\_00117\]](#page-108-1) [\[PRS\\_E2E\\_00118\]](#page-108-2) [\[PRS\\_E2E\\_00119\]](#page-107-3) [\[PRS\\_E2E\\_00120\]](#page-108-3) [\[PRS\\_E2E\\_00125\]](#page-113-2) [\[PRS\\_E2E\\_00126\]](#page-109-4) [\[PRS\\_E2E\\_00134\]](#page-113-3) [\[PRS\\_E2E\\_00150\]](#page-123-0) [\[PRS\\_E2E\\_00195\]](#page-86-2) [\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00299\]](#page-122-2) [\[PRS\\_E2E\\_00318\]](#page-255-0) [\[PRS\\_E2E\\_00319\]](#page-255-1) [\[PRS\\_E2E\\_00322\]](#page-252-2) [\[PRS\\_E2E\\_00323\]](#page-254-1) [\[PRS\\_E2E\\_00324\]](#page-256-1) [PRS\_E2E\_00330] [\[PRS\\_E2E\\_00345\]](#page-236-1) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00401\]](#page-135-5) [\[PRS\\_E2E\\_00421\]](#page-148-4) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [PRS\_E2E\_00484] [PRS\_E2E\_00485] [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00527\]](#page-191-3) [\[PRS\\_E2E\\_00588\]](#page-100-1) [\[PRS\\_E2E\\_00589\]](#page-125-1) [PRS\_E2E\_00590] [\[PRS\\_E2E\\_00591\]](#page-142-2)

4

5

295 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00598\]](#page-249-0) Mapping Profile 1 to State Machine [\[PRS\\_E2E\\_00599\]](#page-250-0) Mapping Profile 2 to State Machine [\[PRS\\_E2E\\_00600\]](#page-251-1) Mapping Profile 4 to State Machine [PRS\_E2E\_00601] Mapping Profile 5 to State Machine [PRS\_E2E\_00602] Mapping Profile 6 to State Machine [PRS\_E2E\_00603] Mapping Profile 7 to State Machine [PRS\_E2E\_00604] Mapping Profile 11 to State Machine [PRS\_E2E\_00605] Mapping Profile 22 to State Machine

[\[PRS\\_E2E\\_00592\]](#page-155-2) [PRS\_E2E\_00593] [\[PRS\\_E2E\\_00594\]](#page-184-1) [PRS\_E2E\_00595]

[\[PRS\\_E2E\\_00608\]](#page-90-1) [\[PRS\\_E2E\\_00609\]](#page-90-2) [\[PRS\\_E2E\\_00610\]](#page-90-3) [\[PRS\\_E2E\\_00611\]](#page-91-0) [\[PRS\\_E2E\\_00612\]](#page-91-1) [\[PRS\\_E2E\\_00613\]](#page-111-3) [\[PRS\\_E2E\\_00614\]](#page-112-0) [PRS\_E2E\_00615] [PRS\_E2E\_00616] [PRS\_E2E\_00617] [PRS\_E2E\_00618] [\[PRS\\_E2E\\_00619\]](#page-139-0) [\[PRS\\_E2E\\_00620\]](#page-139-1) [\[PRS\\_E2E\\_00621\]](#page-139-2) [\[PRS\\_E2E\\_00622\]](#page-151-1) [\[PRS\\_E2E\\_00623\]](#page-152-0) [\[PRS\\_E2E\\_00624\]](#page-152-1) [\[PRS\\_E2E\\_00625\]](#page-152-2) [PRS\_E2E\_00626] [PRS\_E2E\_00627] [PRS\_E2E\_00628] [PRS\_E2E\_00629] [\[PRS\\_E2E\\_00630\]](#page-173-2) [\[PRS\\_E2E\\_00631\]](#page-174-0) [\[PRS\\_E2E\\_00632\]](#page-175-0) [\[PRS\\_E2E\\_00633\]](#page-176-0) [\[PRS\\_E2E\\_00634\]](#page-176-1)

4

**Table B.3: Changed Specification Items in R20-11**

5

296 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00635\]](#page-194-1) [\[PRS\\_E2E\\_00636\]](#page-195-0) [\[PRS\\_E2E\\_00637\]](#page-195-1) [PRS\_E2E\_00638] [\[PRS\\_E2E\\_00639\]](#page-138-1) [\[PRS\\_E2E\\_UC\\_-](#page-264-0)

[\[PRS\\_E2E\\_UC\\_-](#page-264-1)

[\[PRS\\_E2E\\_UC\\_-](#page-265-1)

[\[PRS\\_E2E\\_UC\\_-](#page-265-2)

[\[PRS\\_E2E\\_UC\\_-](#page-264-2)

[\[PRS\\_E2E\\_UC\\_-](#page-264-3)

[PRS\_E2E\_00217] [PRS\_E2E\_00221] [PRS\_E2E\_00227] [PRS\_E2E\_00228] [PRS\_E2E\_00307] [PRS\_E2E\_00584] [PRS\_E2E\_00585] [PRS\_E2E\_00586] [PRS\_E2E\_00587] [PRS\_E2E\_UC\_-

<span id="page-295-0"></span>**B.2.6 Deleted Specification Items in R20-11**

**Number Heading**

[00051\]](#page-264-0)

[00061\]](#page-264-1)

[00170\]](#page-265-1)

[00316\]](#page-265-2)

[00351\]](#page-264-2)

[00466\]](#page-264-3)

00237]

00235]

00236]

00237]

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

4

**Table B.4: Deleted Specification Items in R20-11**

[constr\_3177] Dependency between maxErrorStateValid, maxErrorStateInit and

[constr\_3178] Dependency between minOkStateValid, minOkStateInit and

[constr\_3179] Dependency between minOkStateInit, maxErrorStateInit and

[constr\_3180] Dependency between minOkStateValid, maxErrorStateValid and

[constr\_6301] Dependency between windowSizeInvalid and windowSizeValid [constr\_6302] Dependency between windowSizeInit and windowSizeValid

[constr\_3181] Dependency between minOkStateInvalid, maxErrorStateInvalid and

**Table B.5: Deleted Constraints in R21-11**

297 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

<span id="page-296-0"></span>**B.3 Change History R21-11**

<span id="page-296-1"></span>**B.3.1 Added Constraints in R21-11**

<span id="page-296-2"></span>**B.3.2 Changed Constraints in R21-11**

<span id="page-296-3"></span>**B.3.3 Deleted Constraints in R21-11**

[constr\_3176] Value range of windowSizeValid

maxErrorStateInvalid

minOkStateInvalid

windowSizeValid

windowSizeValid

windowSizeValid

[constr\_6300] MaxDeltaCounter for Client-Server Communication

**Number Heading**

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

[PRS\_E2E\_USE\_-

00321]

00325]

00606]

none

none

<span id="page-297-0"></span>**B.3.4 Added Specification Items in R21-11**

**Number Heading**

[\[PRS\\_E2E\\_01181\]](#page-60-2) Draft [\[PRS\\_E2E\\_01182\]](#page-62-0) Draft [\[PRS\\_E2E\\_01183\]](#page-62-1) Draft [\[PRS\\_E2E\\_01184\]](#page-63-0) Draft

5

298 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[\[PRS\\_E2E\\_01185\]](#page-64-2) [\[PRS\\_E2E\\_01186\]](#page-65-0) [\[PRS\\_E2E\\_01187\]](#page-66-0) [\[PRS\\_E2E\\_01188\]](#page-67-0) [\[PRS\\_E2E\\_01189\]](#page-67-1)

[\[PRS\\_E2E\\_00507\]](#page-168-1) [\[PRS\\_E2E\\_01107\]](#page-225-2) [\[PRS\\_E2E\\_01154\]](#page-227-2) [\[PRS\\_E2E\\_01155\]](#page-229-2) [\[PRS\\_E2E\\_01156\]](#page-49-1) [\[PRS\\_E2E\\_01157\]](#page-50-2) [\[PRS\\_E2E\\_01159\]](#page-51-2) [\[PRS\\_E2E\\_01160\]](#page-51-3) [\[PRS\\_E2E\\_01161\]](#page-51-4) [\[PRS\\_E2E\\_01162\]](#page-51-5) [\[PRS\\_E2E\\_01163\]](#page-51-6) [\[PRS\\_E2E\\_01164\]](#page-52-2) [\[PRS\\_E2E\\_01165\]](#page-52-3) [\[PRS\\_E2E\\_01166\]](#page-52-4) [\[PRS\\_E2E\\_01167\]](#page-52-6) [\[PRS\\_E2E\\_01169\]](#page-53-3) [\[PRS\\_E2E\\_01170\]](#page-54-0) [\[PRS\\_E2E\\_01171\]](#page-55-0) [\[PRS\\_E2E\\_01172\]](#page-56-0) [\[PRS\\_E2E\\_01173\]](#page-56-1) [\[PRS\\_E2E\\_01174\]](#page-56-2) [\[PRS\\_E2E\\_01175\]](#page-57-0) [\[PRS\\_E2E\\_01176\]](#page-57-1) [\[PRS\\_E2E\\_01177\]](#page-58-0) [\[PRS\\_E2E\\_01178\]](#page-58-1) [\[PRS\\_E2E\\_01179\]](#page-59-0) [\[PRS\\_E2E\\_01180\]](#page-60-1)

4

Value range of windowSizeValid

minOkStateInvalid

Dependency between maxErrorStateValid

5

299 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Dependency between minOkStateValid, minOkStateInit and

**Number Heading**

[\[PRS\\_E2E\\_01190\]](#page-68-0) [\[PRS\\_E2E\\_01191\]](#page-68-1) [\[PRS\\_E2E\\_01192\]](#page-69-0) [\[PRS\\_E2E\\_01193\]](#page-69-1) [\[PRS\\_E2E\\_01194\]](#page-70-0) [\[PRS\\_E2E\\_01195\]](#page-72-1) [\[PRS\\_E2E\\_01196\]](#page-74-0) [\[PRS\\_E2E\\_01197\]](#page-75-0) [\[PRS\\_E2E\\_01198\]](#page-76-0) [\[PRS\\_E2E\\_01199\]](#page-78-5) [\[PRS\\_E2E\\_01200\]](#page-78-6) [\[PRS\\_E2E\\_01201\]](#page-79-2) [\[PRS\\_E2E\\_01202\]](#page-231-2) [\[PRS\\_E2E\\_01203\]](#page-52-5) [PRS\_E2E\_02355] [PRS\_E2E\_02356] [PRS\_E2E\_02357] [PRS\_E2E\_02358] [PRS\_E2E\_02359] [PRS\_E2E\_02360] [PRS\_E2E\_02361] [PRS\_E2E\_02362] [PRS\_E2E\_02363] [PRS\_E2E\_02364] [PRS\_E2E\_02365] [PRS\_E2E\_02366] [PRS\_E2E\_02367] [PRS\_E2E\_02368] [PRS\_E2E\_02369] [PRS\_E2E\_02376] [PRS\_E2E\_02615] [PRS\_E2E\_02616] [PRS\_E2E\_02617] [PRS\_E2E\_02618]

[\[PRS\\_E2E\\_-](#page-259-1) [CONSTR\\_03176\]](#page-259-1)

[\[PRS\\_E2E\\_-](#page-259-2) [CONSTR\\_03177\]](#page-259-2)

[\[PRS\\_E2E\\_-](#page-259-3) [CONSTR\\_03178\]](#page-259-3)

4

MaxDeltaCounter for Client-Server Communication

**Table B.6: Added Specification Items in R21-11**

5

300 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

windowSizeInit

windowSizeValid

<span id="page-299-0"></span>**B.3.5 Changed Specification Items in R21-11**

**Number Heading**

and windowSizeInvalid

Dependency between minOkStateInit, maxErrorStateInit and

Dependency between minOkStateValid, maxErrorStateValid and

Dependency between minOkStateInvalid, maxErrorStateInvalid

Dependency between windowSizeInvalid and windowSizeValid

Dependency between windowSizeInit and windowSizeValid

**Number Heading**

[\[PRS\\_E2E\\_-](#page-259-4) [CONSTR\\_03179\]](#page-259-4)

[\[PRS\\_E2E\\_-](#page-260-0) [CONSTR\\_03180\]](#page-260-0)

[\[PRS\\_E2E\\_-](#page-260-1) [CONSTR\\_03181\]](#page-260-1)

[\[PRS\\_E2E\\_-](#page-262-1) [CONSTR\\_06300\]](#page-262-1)

[\[PRS\\_E2E\\_-](#page-259-5) [CONSTR\\_06301\]](#page-259-5)

[\[PRS\\_E2E\\_-](#page-259-6) [CONSTR\\_06302\]](#page-259-6)

[01158\]](#page-50-3)

[01168\]](#page-52-7)

[\[PRS\\_E2E\\_UC\\_-](#page-50-3)

[\[PRS\\_E2E\\_UC\\_-](#page-52-7)

[PRS\_E2E\_00329] [PRS\_E2E\_00355] [PRS\_E2E\_00356] [PRS\_E2E\_00357] [PRS\_E2E\_00358] [PRS\_E2E\_00359] [PRS\_E2E\_00360] [PRS\_E2E\_00361] [PRS\_E2E\_00362] [PRS\_E2E\_00363] [PRS\_E2E\_00364] [PRS\_E2E\_00365] [PRS\_E2E\_00366] [PRS\_E2E\_00367] [PRS\_E2E\_00368] [PRS\_E2E\_00369] [\[PRS\\_E2E\\_00372\]](#page-129-1)

4

5

301 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00376] [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00404\]](#page-136-0) [\[PRS\\_E2E\\_00405\]](#page-136-1) [\[PRS\\_E2E\\_00407\]](#page-137-1) [\[PRS\\_E2E\\_00409\]](#page-137-2) [\[PRS\\_E2E\\_00412\]](#page-140-3) [\[PRS\\_E2E\\_00413\]](#page-141-4) [\[PRS\\_E2E\\_00414\]](#page-141-5) [\[PRS\\_E2E\\_00416\]](#page-141-6) [\[PRS\\_E2E\\_00424\]](#page-149-0) [\[PRS\\_E2E\\_00425\]](#page-149-1) [\[PRS\\_E2E\\_00426\]](#page-150-0) [\[PRS\\_E2E\\_00428\]](#page-150-2) [\[PRS\\_E2E\\_00429\]](#page-150-3) [\[PRS\\_E2E\\_00431\]](#page-153-3) [\[PRS\\_E2E\\_00432\]](#page-154-4) [\[PRS\\_E2E\\_00433\]](#page-154-5) [\[PRS\\_E2E\\_00434\]](#page-154-6) [\[PRS\\_E2E\\_00436\]](#page-154-7) [\[PRS\\_E2E\\_00469\]](#page-136-2) [\[PRS\\_E2E\\_00470\]](#page-149-2) [\[PRS\\_E2E\\_00479\]](#page-145-1) [PRS\_E2E\_00486] [PRS\_E2E\_00487] [PRS\_E2E\_00488] [PRS\_E2E\_00489] [PRS\_E2E\_00490] [PRS\_E2E\_00491] [PRS\_E2E\_00492] [PRS\_E2E\_00493] [PRS\_E2E\_00494] [PRS\_E2E\_00495] [PRS\_E2E\_00496] [PRS\_E2E\_00497] [PRS\_E2E\_00498] [PRS\_E2E\_00499] [PRS\_E2E\_00500] [PRS\_E2E\_00501]

4

5

302 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [PRS\_E2E\_00615] [PRS\_E2E\_00616] [PRS\_E2E\_00617] [PRS\_E2E\_00618] [\[PRS\\_E2E\\_00619\]](#page-139-0) [\[PRS\\_E2E\\_00620\]](#page-139-1) [\[PRS\\_E2E\\_00623\]](#page-152-0) [\[PRS\\_E2E\\_00624\]](#page-152-1) [PRS\_E2E\_00626] [PRS\_E2E\_00627] [PRS\_E2E\_00628] [PRS\_E2E\_00629] [\[PRS\\_E2E\\_00646\]](#page-102-1) [\[PRS\\_E2E\\_00648\]](#page-124-5) [\[PRS\\_E2E\\_00651\]](#page-130-2) [\[PRS\\_E2E\\_00654\]](#page-143-1) [\[PRS\\_E2E\\_00657\]](#page-156-1) [\[PRS\\_E2E\\_00660\]](#page-159-2) [\[PRS\\_E2E\\_00663\]](#page-185-2) [\[PRS\\_E2E\\_00666\]](#page-198-2) [PRS\_E2E\_00683] [PRS\_E2E\_00684] [PRS\_E2E\_00685] [PRS\_E2E\_00686] [PRS\_E2E\_00687] [PRS\_E2E\_00688] [PRS\_E2E\_00689] [PRS\_E2E\_00690] [PRS\_E2E\_00691] [PRS\_E2E\_00692] [PRS\_E2E\_00693] [PRS\_E2E\_00694] [PRS\_E2E\_00695] [PRS\_E2E\_00696] [PRS\_E2E\_00697] [PRS\_E2E\_00698] [PRS\_E2E\_00699]

4

5

303 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00700] [PRS\_E2E\_00701] [PRS\_E2E\_00702] [\[PRS\\_E2E\\_00706\]](#page-163-2) [PRS\_E2E\_00712] [PRS\_E2E\_00713] [PRS\_E2E\_00714] [PRS\_E2E\_00715] [PRS\_E2E\_00716] [PRS\_E2E\_00717] [PRS\_E2E\_00718] [PRS\_E2E\_00719] [PRS\_E2E\_00720] [PRS\_E2E\_00721] [PRS\_E2E\_00722] [PRS\_E2E\_00723] [PRS\_E2E\_00724] [PRS\_E2E\_00725] [PRS\_E2E\_00726] [PRS\_E2E\_00727] [PRS\_E2E\_00728] [PRS\_E2E\_00729] [PRS\_E2E\_00730] [PRS\_E2E\_00731] [\[PRS\\_E2E\\_00735\]](#page-202-2) [\[PRS\\_E2E\\_00736\]](#page-161-1) [PRS\_E2E\_00824] [PRS\_E2E\_00831] [PRS\_E2E\_00836] [PRS\_E2E\_00840] [\[PRS\\_E2E\\_UC\\_-](#page-268-0)

[00055\]](#page-268-0)

[00071\]](#page-269-3)

[00072\]](#page-270-0)

[00073\]](#page-270-1)

[00170\]](#page-265-1)

[\[PRS\\_E2E\\_UC\\_-](#page-269-3)

[\[PRS\\_E2E\\_UC\\_-](#page-270-0)

[\[PRS\\_E2E\\_UC\\_-](#page-270-1)

[\[PRS\\_E2E\\_UC\\_-](#page-265-1)

4

5

304 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_UC\\_-](#page-266-4)

[\[PRS\\_E2E\\_UC\\_-](#page-267-2)

[\[PRS\\_E2E\\_UC\\_-](#page-263-3)

[\[PRS\\_E2E\\_UC\\_-](#page-265-3)

[\[PRS\\_E2E\\_UC\\_-](#page-262-3)

[\[PRS\\_E2E\\_UC\\_-](#page-261-2)

[\[PRS\\_E2E\\_UC\\_-](#page-271-3)

[\[PRS\\_E2E\\_UC\\_-](#page-265-2)

[\[PRS\\_E2E\\_UC\\_-](#page-271-2)

[\[PRS\\_E2E\\_UC\\_-](#page-267-3)

[\[PRS\\_E2E\\_UC\\_-](#page-252-4)

[\[PRS\\_E2E\\_UC\\_-](#page-263-4)

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[\[PRS\\_E2E\\_UC\\_-](#page-264-2)

[\[PRS\\_E2E\\_UC\\_-](#page-134-4)

[\[PRS\\_E2E\\_UC\\_-](#page-147-3)

[\[PRS\\_E2E\\_UC\\_-](#page-262-4)

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[00171\]](#page-266-4)

[00173\]](#page-267-2)

[00235\]](#page-263-3)

[00236\]](#page-265-3)

[00238\]](#page-262-3)

[00239\]](#page-261-2)

[00308\]](#page-271-3)

[00316\]](#page-265-2)

[00317\]](#page-271-2)

[00320\]](#page-267-3)

[00321\]](#page-252-4)

[00325\]](#page-263-4)

00327]

00328]

[00351\]](#page-264-2)

[00463\]](#page-134-4)

[00464\]](#page-147-3)

[00606\]](#page-262-4)

00743]

00754]

00786]

00797]

4

**Table B.7: Changed Specification Items in R21-11**

**Table B.8: Deleted Specification Items in R21-11**

5

305 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

**Number Heading**

<span id="page-304-1"></span>**B.4 Change History R22-11**

<span id="page-304-2"></span>**B.4.1 Added Constraints in R22-11**

<span id="page-304-3"></span>**B.4.2 Changed Constraints in R22-11**

<span id="page-304-4"></span>**B.4.3 Deleted Constraints in R22-11**

**Number Heading**

[\[PRS\\_E2E\\_00851\]](#page-222-1) [\[PRS\\_E2E\\_00852\]](#page-218-1) [\[PRS\\_E2E\\_01205\]](#page-32-2) [\[PRS\\_E2E\\_01206\]](#page-33-3) [\[PRS\\_E2E\\_01207\]](#page-33-4)

<span id="page-304-5"></span>**B.4.4 Added Specification Items in R22-11**

<span id="page-304-0"></span>**B.3.6 Deleted Specification Items in R21-11**

[\[PRS\\_E2E\\_USE\\_-](#page-261-3)

[PRS\_E2E\_0507]

none

none

none

[00741\]](#page-261-3)

4

MaxDeltaCounter for Client-Server Communication (client)

**Table B.9: Added Specification Items in R22-11**

5

306 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_01209\]](#page-34-2) [\[PRS\\_E2E\\_01210\]](#page-35-0) [\[PRS\\_E2E\\_01211\]](#page-35-1) [\[PRS\\_E2E\\_01212\]](#page-36-0) [\[PRS\\_E2E\\_01213\]](#page-36-1) [\[PRS\\_E2E\\_01214\]](#page-36-2) [\[PRS\\_E2E\\_01215\]](#page-37-0) [\[PRS\\_E2E\\_01216\]](#page-38-1) [\[PRS\\_E2E\\_01217\]](#page-38-2) [\[PRS\\_E2E\\_01218\]](#page-39-0) [\[PRS\\_E2E\\_01219\]](#page-40-0) [\[PRS\\_E2E\\_01220\]](#page-41-0) [\[PRS\\_E2E\\_01221\]](#page-42-2) [\[PRS\\_E2E\\_01222\]](#page-43-0) [\[PRS\\_E2E\\_01223\]](#page-43-1) [\[PRS\\_E2E\\_01224\]](#page-44-0) [\[PRS\\_E2E\\_01225\]](#page-44-1) [\[PRS\\_E2E\\_01226\]](#page-45-0) [\[PRS\\_E2E\\_01227\]](#page-45-1) [\[PRS\\_E2E\\_01228\]](#page-40-1) [\[PRS\\_E2E\\_01250\]](#page-46-3) [\[PRS\\_E2E\\_01251\]](#page-47-3) [\[PRS\\_E2E\\_01252\]](#page-47-4)

[\[PRS\\_E2E\\_-](#page-262-2) [CONSTR\\_06303\]](#page-262-2)

[01204\]](#page-32-3)

[\[PRS\\_E2E\\_UC\\_-](#page-32-3)

[\[PRS\\_E2E\\_00404\]](#page-136-0) [\[PRS\\_E2E\\_00405\]](#page-136-1) [\[PRS\\_E2E\\_00407\]](#page-137-1) [\[PRS\\_E2E\\_00409\]](#page-137-2)

<span id="page-305-0"></span>**B.4.5 Changed Specification Items in R22-11**

**Number Heading**

4

MaxDeltaCounter for Client-Server Communication (server)

**Table B.10: Changed Specification Items in R22-11**

307 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00412\]](#page-140-3) [\[PRS\\_E2E\\_00413\]](#page-141-4) [\[PRS\\_E2E\\_00414\]](#page-141-5) [\[PRS\\_E2E\\_00416\]](#page-141-6) [\[PRS\\_E2E\\_00424\]](#page-149-0) [\[PRS\\_E2E\\_00425\]](#page-149-1) [\[PRS\\_E2E\\_00426\]](#page-150-0) [\[PRS\\_E2E\\_00428\]](#page-150-2) [\[PRS\\_E2E\\_00429\]](#page-150-3) [\[PRS\\_E2E\\_00431\]](#page-153-3) [\[PRS\\_E2E\\_00432\]](#page-154-4) [\[PRS\\_E2E\\_00433\]](#page-154-5) [\[PRS\\_E2E\\_00434\]](#page-154-6) [\[PRS\\_E2E\\_00436\]](#page-154-7) [\[PRS\\_E2E\\_00469\]](#page-136-2) [\[PRS\\_E2E\\_00470\]](#page-149-2) [\[PRS\\_E2E\\_01171\]](#page-55-0) [\[PRS\\_E2E\\_01178\]](#page-58-1) [\[PRS\\_E2E\\_01185\]](#page-64-2) [\[PRS\\_E2E\\_01186\]](#page-65-0) [\[PRS\\_E2E\\_01187\]](#page-66-0) [\[PRS\\_E2E\\_01188\]](#page-67-0) [\[PRS\\_E2E\\_01189\]](#page-67-1) [\[PRS\\_E2E\\_01190\]](#page-68-0) [\[PRS\\_E2E\\_01191\]](#page-68-1) [\[PRS\\_E2E\\_01192\]](#page-69-0) [\[PRS\\_E2E\\_01193\]](#page-69-1) [\[PRS\\_E2E\\_01194\]](#page-70-0) [\[PRS\\_E2E\\_01195\]](#page-72-1) [\[PRS\\_E2E\\_01196\]](#page-74-0) [\[PRS\\_E2E\\_01197\]](#page-75-0) [\[PRS\\_E2E\\_01198\]](#page-76-0) [\[PRS\\_E2E\\_01200\]](#page-78-6) [\[PRS\\_E2E\\_01201\]](#page-79-2)

[\[PRS\\_E2E\\_-](#page-262-1) [CONSTR\\_06300\]](#page-262-1)

<span id="page-307-0"></span>**B.4.6 Deleted Specification Items in R22-11**

5

308 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00326] [PRS\_E2E\_00329] [PRS\_E2E\_00330] [PRS\_E2E\_00355] [PRS\_E2E\_00356] [PRS\_E2E\_00357] [PRS\_E2E\_00358] [PRS\_E2E\_00359] [PRS\_E2E\_00360] [PRS\_E2E\_00361] [PRS\_E2E\_00362] [PRS\_E2E\_00363] [PRS\_E2E\_00364] [PRS\_E2E\_00365] [PRS\_E2E\_00366] [PRS\_E2E\_00367] [PRS\_E2E\_00368] [PRS\_E2E\_00369] [PRS\_E2E\_00376] [PRS\_E2E\_00478] [PRS\_E2E\_00481] [PRS\_E2E\_00482] [PRS\_E2E\_00483] [PRS\_E2E\_00484] [PRS\_E2E\_00485] [PRS\_E2E\_00486] [PRS\_E2E\_00487] [PRS\_E2E\_00488] [PRS\_E2E\_00489] [PRS\_E2E\_00490] [PRS\_E2E\_00491] [PRS\_E2E\_00492] [PRS\_E2E\_00493] [PRS\_E2E\_00494] [PRS\_E2E\_00495] [PRS\_E2E\_00496]

4

5

309 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00497] [PRS\_E2E\_00498] [PRS\_E2E\_00499] [PRS\_E2E\_00500] [PRS\_E2E\_00501] [PRS\_E2E\_00590] [PRS\_E2E\_00593] [PRS\_E2E\_00615] [PRS\_E2E\_00616] [PRS\_E2E\_00617] [PRS\_E2E\_00618] [PRS\_E2E\_00626] [PRS\_E2E\_00627] [PRS\_E2E\_00628] [PRS\_E2E\_00629] [PRS\_E2E\_00649] [PRS\_E2E\_00650] [PRS\_E2E\_00658] [PRS\_E2E\_00659] [PRS\_E2E\_00679] [PRS\_E2E\_00680] [PRS\_E2E\_00681] [PRS\_E2E\_00682] [PRS\_E2E\_00683] [PRS\_E2E\_00684] [PRS\_E2E\_00685] [PRS\_E2E\_00686] [PRS\_E2E\_00687] [PRS\_E2E\_00688] [PRS\_E2E\_00689] [PRS\_E2E\_00690] [PRS\_E2E\_00691] [PRS\_E2E\_00692] [PRS\_E2E\_00693] [PRS\_E2E\_00694] [PRS\_E2E\_00695] [PRS\_E2E\_00696] [PRS\_E2E\_00697] [PRS\_E2E\_00698]

4

5

310 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00699] [PRS\_E2E\_00700] [PRS\_E2E\_00701] [PRS\_E2E\_00702] [PRS\_E2E\_00703] [PRS\_E2E\_00704] [PRS\_E2E\_00705] [PRS\_E2E\_00708] [PRS\_E2E\_00709] [PRS\_E2E\_00710] [PRS\_E2E\_00711] [PRS\_E2E\_00712] [PRS\_E2E\_00713] [PRS\_E2E\_00714] [PRS\_E2E\_00715] [PRS\_E2E\_00716] [PRS\_E2E\_00717] [PRS\_E2E\_00718] [PRS\_E2E\_00719] [PRS\_E2E\_00720] [PRS\_E2E\_00721] [PRS\_E2E\_00722] [PRS\_E2E\_00723] [PRS\_E2E\_00724] [PRS\_E2E\_00725] [PRS\_E2E\_00726] [PRS\_E2E\_00727] [PRS\_E2E\_00728] [PRS\_E2E\_00729] [PRS\_E2E\_00730] [PRS\_E2E\_00731] [PRS\_E2E\_00732] [PRS\_E2E\_00733] [PRS\_E2E\_00734] [PRS\_E2E\_00737] [PRS\_E2E\_00741] [PRS\_E2E\_00742] [PRS\_E2E\_00744] [PRS\_E2E\_00745]

4

5

311 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00768] Draft [PRS\_E2E\_00769] Draft [PRS\_E2E\_00770] Draft [PRS\_E2E\_00771] Draft

[PRS\_E2E\_00772] [PRS\_E2E\_00773] [PRS\_E2E\_00774] [PRS\_E2E\_00775] [PRS\_E2E\_00776] [PRS\_E2E\_00777] [PRS\_E2E\_00778] [PRS\_E2E\_00779] [PRS\_E2E\_00780] [PRS\_E2E\_00781] [PRS\_E2E\_00784] [PRS\_E2E\_00785] [PRS\_E2E\_00787] [PRS\_E2E\_00788] [PRS\_E2E\_00789]

[PRS\_E2E\_00746] [PRS\_E2E\_00747] [PRS\_E2E\_00748] [PRS\_E2E\_00749] [PRS\_E2E\_00750] [PRS\_E2E\_00751] [PRS\_E2E\_00752] [PRS\_E2E\_00753] [PRS\_E2E\_00756] [PRS\_E2E\_00757] [PRS\_E2E\_00758] [PRS\_E2E\_00759] [PRS\_E2E\_00760] [PRS\_E2E\_00761] [PRS\_E2E\_00762] [PRS\_E2E\_00763] [PRS\_E2E\_00764] [PRS\_E2E\_00765] [PRS\_E2E\_00766] [PRS\_E2E\_00767]

4

5

312 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00811] Draft [PRS\_E2E\_00812] Draft [PRS\_E2E\_00813] Draft [PRS\_E2E\_00814] Draft

[PRS\_E2E\_00815] [PRS\_E2E\_00816] [PRS\_E2E\_00817] [PRS\_E2E\_00818] [PRS\_E2E\_00819] [PRS\_E2E\_00820] [PRS\_E2E\_00821] [PRS\_E2E\_00822] [PRS\_E2E\_00823] [PRS\_E2E\_00824] [PRS\_E2E\_00825] [PRS\_E2E\_00829] [PRS\_E2E\_00830] [PRS\_E2E\_00831] [PRS\_E2E\_00832] [PRS\_E2E\_00834]

[PRS\_E2E\_00790] [PRS\_E2E\_00791] [PRS\_E2E\_00792] [PRS\_E2E\_00793] [PRS\_E2E\_00794] [PRS\_E2E\_00795] [PRS\_E2E\_00796] [PRS\_E2E\_00799] [PRS\_E2E\_00800] [PRS\_E2E\_00801] [PRS\_E2E\_00802] [PRS\_E2E\_00803] [PRS\_E2E\_00804] [PRS\_E2E\_00805] [PRS\_E2E\_00806] [PRS\_E2E\_00807] [PRS\_E2E\_00808] [PRS\_E2E\_00809] [PRS\_E2E\_00810]

4

5

313 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00835] [PRS\_E2E\_00836] [PRS\_E2E\_00837] [PRS\_E2E\_00840] [PRS\_E2E\_00841] [PRS\_E2E\_00842] [PRS\_E2E\_00843] [PRS\_E2E\_00844] [PRS\_E2E\_00848] [PRS\_E2E\_00849] [PRS\_E2E\_02355] [PRS\_E2E\_02356] [PRS\_E2E\_02357] [PRS\_E2E\_02358] [PRS\_E2E\_02359] [PRS\_E2E\_02360] [PRS\_E2E\_02361] [PRS\_E2E\_02362] [PRS\_E2E\_02363] [PRS\_E2E\_02364] [PRS\_E2E\_02365] [PRS\_E2E\_02366] [PRS\_E2E\_02367] [PRS\_E2E\_02368] [PRS\_E2E\_02369] [PRS\_E2E\_02376] [PRS\_E2E\_02615] [PRS\_E2E\_02616] [PRS\_E2E\_02617] [PRS\_E2E\_02618] [PRS\_E2E\_UC\_-

00327]

00328]

00743]

00754]

00786]

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

[PRS\_E2E\_UC\_-

4

**Table B.11: Deleted Specification Items in R22-11**

Dependency between minOkStateInit, maxErrorStateInit and

Dependency between windowSizeInvalid and windowSizeValid

Dependency between windowSizeInit and windowSizeValid

**Table B.12: Changed Constraints in R23-11**

**Table B.13: Added Specification Items in R23-11**

314 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

Dependency between minOkStateInvalid, maxErrorStateInvalid and

**Number Heading**

<span id="page-313-0"></span>**B.5 Change History R23-11**

<span id="page-313-1"></span>**B.5.1 Added Constraints in R23-11**

<span id="page-313-2"></span>**B.5.2 Changed Constraints in R23-11**

<span id="page-313-3"></span>**B.5.3 Deleted Constraints in R23-11**

**Number Heading**

[\[PRS\\_E2E\\_00853\]](#page-252-3)

<span id="page-313-4"></span>**B.5.4 Added Specification Items in R23-11**

windowSizeInit

windowSizeInvalid

**Number Heading**

[\[PRS\\_E2E\\_-](#page-259-4) [CONSTR\\_-](#page-259-4) [03179\]](#page-259-4)

[\[PRS\\_E2E\\_-](#page-260-1) [CONSTR\\_-](#page-260-1) [03181\]](#page-260-1)

[\[PRS\\_E2E\\_-](#page-259-5) [CONSTR\\_-](#page-259-5) [06301\]](#page-259-5)

[\[PRS\\_E2E\\_-](#page-259-6) [CONSTR\\_-](#page-259-6) [06302\]](#page-259-6)

none

[PRS\_E2E\_UC\_-

00797]

none

<span id="page-314-0"></span>**B.5.5 Changed Specification Items in R23-11**

<span id="page-314-1"></span>**B.5.6 Deleted Specification Items in R23-11**

[PRS\_E2E\_00601] Mapping Profile 5 to State Machine [PRS\_E2E\_00602] Mapping Profile 6 to State Machine [PRS\_E2E\_00603] Mapping Profile 7 to State Machine [PRS\_E2E\_00604] Mapping Profile 11 to State Machine [PRS\_E2E\_00605] Mapping Profile 22 to State Machine [PRS\_E2E\_00738] Mapping Profile 44 to State Machine [PRS\_E2E\_00826] Mapping Profile 4m to State-Machine [PRS\_E2E\_00827] Mapping Profile 7m to State-Machine [PRS\_E2E\_00850] Mapping Profile 8 to State Machine

**Number Heading**

<span id="page-314-2"></span>**B.6 Change History R24-11**

<span id="page-314-3"></span>**B.6.1 Added Constraints in R24-11**

none

[\[PRS\\_E2E\\_00600\]](#page-251-1) Mapping Profile 4,5,6,7,8,11,22,44,4m,7m,8m,44m to State Machine

**Table B.14: Changed Specification Items in R23-11**

**Table B.15: Deleted Specification Items in R23-11**

315 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00121\]](#page-107-4) [\[PRS\\_E2E\\_00322\]](#page-252-2) [\[PRS\\_E2E\\_00324\]](#page-256-1) [\[PRS\\_E2E\\_00345\]](#page-236-1) [\[PRS\\_E2E\\_00480\]](#page-158-1)

[\[PRS\\_E2E\\_00607\]](#page-244-0) [\[PRS\\_E2E\\_00675\]](#page-234-2) [\[PRS\\_E2E\\_00676\]](#page-235-0) [\[PRS\\_E2E\\_00677\]](#page-253-0)

<span id="page-315-0"></span>**B.6.2 Changed Constraints in R24-11**

<span id="page-315-1"></span>**B.6.3 Deleted Constraints in R24-11**

**Number Heading** [\[PRS\\_E2E\\_00855\]](#page-28-6) Error Codes

<span id="page-315-2"></span>**B.6.4 Added Specification Items in R24-11**

[\[PRS\\_E2E\\_00858\]](#page-46-2) E2E Profile Protect State Type [\[PRS\\_E2E\\_00859\]](#page-47-2) E2E Profile XX Check State Type

[\[PRS\\_E2E\\_00865\]](#page-80-2) E2E Profile 1 mechanisms [\[PRS\\_E2E\\_00866\]](#page-99-5) Profile 1 Protect State Type

[\[PRS\\_E2E\\_00870\]](#page-105-3) E2E Profile 2 mechanisms [\[PRS\\_E2E\\_00871\]](#page-124-6) E2E Profile 2 Protect State Type [\[PRS\\_E2E\\_00872\]](#page-124-7) E2E Profile 2 Check Status Type

[\[PRS\\_E2E\\_00875\]](#page-129-2) E2E Profile 4 mechanisms

[\[PRS\\_E2E\\_00877\]](#page-132-2) E2E Profile 5 mechanisms

[\[PRS\\_E2E\\_00882\]](#page-145-2) E2E Profile 6 mechanisms

[\[PRS\\_E2E\\_00869\]](#page-102-2) E2E Profile 1 Configuration Type

[\[PRS\\_E2E\\_00874\]](#page-127-3) E2E Profile 2 Configuration Type

[\[PRS\\_E2E\\_00876\]](#page-130-3) E2E Profile 4 Configuration Type

[\[PRS\\_E2E\\_00878\]](#page-141-3) E2E Profile 5 Protect State Type [\[PRS\\_E2E\\_00879\]](#page-142-4) E2E Profile 5 Check Status Type

[\[PRS\\_E2E\\_00881\]](#page-143-2) E2E Profile 5 Configuration Type

[\[PRS\\_E2E\\_00883\]](#page-154-3) E2E Profile 6 Protect State Type

[\[PRS\\_E2E\\_00856\]](#page-29-3) E2E Profile Xm Message Type Enumeration [\[PRS\\_E2E\\_00857\]](#page-29-4) E2E Profile Xm Message Result Enumeration

[\[PRS\\_E2E\\_00860\]](#page-48-1) E2E Profile Check Status Enumeration [\[PRS\\_E2E\\_00862\]](#page-78-3) E2E Profile XXm Protect State Type [\[PRS\\_E2E\\_00863\]](#page-78-4) E2E Profile XXm Check State Type

[\[PRS\\_E2E\\_00864\]](#page-79-1) E2E Profile XXm Check Status Enumeration

[\[PRS\\_E2E\\_00867\]](#page-99-6) E2E Profile 1 Check Status Type Members [\[PRS\\_E2E\\_00868\]](#page-100-2) E2E Profile 1 Check Status Enumeration

[\[PRS\\_E2E\\_00873\]](#page-125-2) E2E Profile 2 Check Status Enumeration

[\[PRS\\_E2E\\_00880\]](#page-142-5) E2E Profile 5 Check Status Enumeration

5

316 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

none

none

4

**Number Heading**

[\[PRS\\_E2E\\_00884\]](#page-155-4) E2E Profile 6 Check Status Type

[\[PRS\\_E2E\\_00886\]](#page-156-2) E2E Profile 6 Configuration Type [\[PRS\\_E2E\\_00887\]](#page-159-3) E2E Profile 7 Configuration Type [\[PRS\\_E2E\\_00888\]](#page-165-2) E2E Profile 11 mechanisms [\[PRS\\_E2E\\_00889\]](#page-183-5) E2E Profile 11 Protect State Type [\[PRS\\_E2E\\_00891\]](#page-183-6) E2E Profile 11 Check Status Type

[\[PRS\\_E2E\\_00885\]](#page-155-5) E2E Profile 6 Check Status Enumeration

[\[PRS\\_E2E\\_00892\]](#page-184-2) E2E Profile 11 Check Status Enumeration

[\[PRS\\_E2E\\_00893\]](#page-185-3) E2E Profile 11 Configuration Type

[\[PRS\\_E2E\\_00898\]](#page-198-3) E2E Profile 22 Configuration Type

[\[PRS\\_E2E\\_00900\]](#page-218-2) E2E Profile 4m Configuration Type

[\[PRS\\_E2E\\_00902\]](#page-163-3) E2E Profile 8 Configuration Type [\[PRS\\_E2E\\_00903\]](#page-221-1) E2E Profile 7m mechanisms [\[PRS\\_E2E\\_00904\]](#page-158-2) E2E Profile 7 mechanisms

[\[PRS\\_E2E\\_00905\]](#page-222-2) E2E Profile 7m Configuration Type

[\[PRS\\_E2E\\_00907\]](#page-202-3) E2E Profile 44 Configuration Type

[\[PRS\\_E2E\\_00909\]](#page-227-1) E2E Profile 8m Configuration Type [\[PRS\\_E2E\\_00910\]](#page-230-1) E2E Profile 44m mechanisms

[\[PRS\\_E2E\\_00911\]](#page-231-1) E2E Profile 44m Configuration Type [\[PRS\\_E2E\\_00912\]](#page-245-3) E2E State Machine Configuration Type

[\[PRS\\_E2E\\_00914\]](#page-248-2) E2E State Machine Check Status Enumeration [\[PRS\\_E2E\\_00915\]](#page-248-3) E2E State Machine Check Status Enumeration

[\[PRS\\_E2E\\_00920\]](#page-251-2) E2E Profile specific Check Status Mapping

[\[PRS\\_E2E\\_00923\]](#page-256-2) Disable/enable configuration parameters [\[PRS\\_E2E\\_00924\]](#page-256-3) E2E profile specific configuration parameters [\[PRS\\_E2E\\_00925\]](#page-258-1) E2E state machine configuration parameters

[\[PRS\\_E2E\\_00916\]](#page-249-2) E2E Profile 1 specific Check Status Mapping since R4.2 [\[PRS\\_E2E\\_00917\]](#page-249-3) E2E Profile 1 specific Check Status Mapping prior to R4.2 [\[PRS\\_E2E\\_00918\]](#page-250-2) E2E Profile 2 specific Check Status Mapping since R4.2 [\[PRS\\_E2E\\_00919\]](#page-250-3) E2E Profile 2 specific Check Status Mapping prior to R4.2

[\[PRS\\_E2E\\_00921\]](#page-253-1) Mapping between profile independent and specific states

[\[PRS\\_E2E\\_00922\]](#page-253-3) Mapping between Communication Channel and State Machine States

5

317 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[\[PRS\\_E2E\\_00913\]](#page-247-2) E2E State Machine State Type

[\[PRS\\_E2E\\_00906\]](#page-200-3) E2E Profile 44 mechanisms

[\[PRS\\_E2E\\_00908\]](#page-225-1) E2E Profile 8m mechanisms

[\[PRS\\_E2E\\_00894\]](#page-187-3) E2E Profile 22 mechanisms

[\[PRS\\_E2E\\_00899\]](#page-216-2) E2E Profile 4m mechanisms

[\[PRS\\_E2E\\_00901\]](#page-161-2) E2E Profile 8 mechanisms

4

**Number Heading**

[\[PRS\\_E2E\\_01253\]](#page-192-2) Compute Offset of Protect Function

[\[PRS\\_E2E\\_01400\]](#page-205-4) Profile 76 Initialization of counter [\[PRS\\_E2E\\_01401\]](#page-205-3) Profile 76 CRC Calculation Algorithm

[\[PRS\\_E2E\\_01318\]](#page-204-2) Profile 76 Mechanisms

[\[PRS\\_E2E\\_01403\]](#page-209-2) Profile 76 Check function [\[PRS\\_E2E\\_01404\]](#page-209-3) E2E Profile 76 Check

[\[PRS\\_E2E\\_01406\]](#page-210-1) Profile 76 Read Counter [\[PRS\\_E2E\\_01407\]](#page-210-2) Profile 76 Read CRC [\[PRS\\_E2E\\_01408\]](#page-211-0) Profile 76 Perform checks [\[PRS\\_E2E\\_01409\]](#page-213-3) Profile 76 Protect Function

[\[PRS\\_E2E\\_01411\]](#page-213-5) Profile 76 Check Function

[\[PRS\\_E2E\\_01415\]](#page-215-2) Profile 76 Configuration

[\[PRS\\_E2E\\_01420\]](#page-206-3) Profile 76 Protect Function [\[PRS\\_E2E\\_01421\]](#page-206-4) E2E Profile 76 Protect

[\[PRS\\_E2E\\_01424\]](#page-207-1) Profile 76 Write Counter [\[PRS\\_E2E\\_01427\]](#page-207-2) Profile 76 Compute CRC

[\[PRS\\_E2E\\_01429\]](#page-208-0) Profile 76 Write CRC

[\[PRS\\_E2E\\_01430\]](#page-208-1) Profile 76 Increment Counter

[\[PRS\\_E2E\\_01433\]](#page-211-1) Profile 76 Compute CRC

[\[PRS\\_E2E\\_01436\]](#page-212-0) E2E Profile 76 Check

[\[PRS\\_E2E\\_01413\]](#page-214-1) Profile 76 Status

[\[PRS\\_E2E\\_01410\]](#page-213-4) E2E Profile 76 Protect State Type

[\[PRS\\_E2E\\_01412\]](#page-213-6) E2E Profile 76 Check State Type

[\[PRS\\_E2E\\_01416\]](#page-215-3) E2E Profile 76 Configuration Type

[\[PRS\\_E2E\\_01414\]](#page-214-2) E2E Profile 76 Check Status Enumeration

[\[PRS\\_E2E\\_01422\]](#page-207-0) Profile 76 Verification of Inputs of Protect Function

[\[PRS\\_E2E\\_01428\]](#page-207-3) E2E Profile 76 Protect and Check step "Compute CRC"

[\[PRS\\_E2E\\_01431\]](#page-208-2) E2E Profile 76 Protect step "Increment Counter CRC"

**Table B.16: Added Specification Items in R24-11**

318 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

[\[PRS\\_E2E\\_01434\]](#page-207-4) E2E Profile 76 Protect step "Write Counter"

[\[PRS\\_E2E\\_01437\]](#page-243-1) Parameter Config->combinedNoDataInitCount

[\[PRS\\_E2E\\_01255\]](#page-195-2) Compute CRC - Data ID (Forward Function)

[\[PRS\\_E2E\\_01402\]](#page-206-2) Profile 76 CRC Calculation over E2E Header

[\[PRS\\_E2E\\_01405\]](#page-210-0) Profile 76 Verification of inputs of Check function

[\[PRS\\_E2E\\_01254\]](#page-193-3) Compute CRC - Data ID (Protect and Check Function)

<span id="page-318-0"></span>**B.6.5 Changed Specification Items in R24-11**

[\[PRS\\_E2E\\_00598\]](#page-249-0) Mapping Profile 1 to State Machine [\[PRS\\_E2E\\_00599\]](#page-250-0) Mapping Profile 2 to State Machine

[\[PRS\\_E2E\\_00641\]](#page-249-1) Mapping Profile 1 to State Machine

[\[PRS\\_E2E\\_00600\]](#page-251-1) Mapping Profile 4,5,6,7,8,11,22,44,4m,7m,8m,44m to State Machine

5

319 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00218\]](#page-80-1) [\[PRS\\_E2E\\_00219\]](#page-105-2) [\[PRS\\_E2E\\_00322\]](#page-252-2) [\[PRS\\_E2E\\_00324\]](#page-256-1) [\[PRS\\_E2E\\_00345\]](#page-236-1) [\[PRS\\_E2E\\_00372\]](#page-129-1) [\[PRS\\_E2E\\_00394\]](#page-132-1) [\[PRS\\_E2E\\_00479\]](#page-145-1) [\[PRS\\_E2E\\_00480\]](#page-158-1) [\[PRS\\_E2E\\_00503\]](#page-165-1) [\[PRS\\_E2E\\_00522\]](#page-187-2) [\[PRS\\_E2E\\_00531\]](#page-193-0) [\[PRS\\_E2E\\_00533\]](#page-193-2) [\[PRS\\_E2E\\_00588\]](#page-100-1) [\[PRS\\_E2E\\_00589\]](#page-125-1) [\[PRS\\_E2E\\_00591\]](#page-142-2) [\[PRS\\_E2E\\_00592\]](#page-155-2) [\[PRS\\_E2E\\_00594\]](#page-184-1) [\[PRS\\_E2E\\_00596\]](#page-247-1) [\[PRS\\_E2E\\_00597\]](#page-248-1)

[\[PRS\\_E2E\\_00637\]](#page-195-1)

[\[PRS\\_E2E\\_00644\]](#page-99-3) [\[PRS\\_E2E\\_00645\]](#page-99-4) [\[PRS\\_E2E\\_00646\]](#page-102-1) [\[PRS\\_E2E\\_00647\]](#page-124-4) [\[PRS\\_E2E\\_00648\]](#page-124-5) [\[PRS\\_E2E\\_00651\]](#page-130-2) [\[PRS\\_E2E\\_00652\]](#page-141-2) [\[PRS\\_E2E\\_00653\]](#page-142-3) [\[PRS\\_E2E\\_00654\]](#page-143-1) [\[PRS\\_E2E\\_00655\]](#page-154-2) [\[PRS\\_E2E\\_00656\]](#page-155-3)

4

**Table B.17: Changed Specification Items in R24-11**

320 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[\[PRS\\_E2E\\_00669\]](#page-246-1) E2E State Machine State Type [\[PRS\\_E2E\\_00670\]](#page-250-1) Mapping Profile 2 to State Machine

[\[PRS\\_E2E\\_00657\]](#page-156-1) [\[PRS\\_E2E\\_00660\]](#page-159-2) [\[PRS\\_E2E\\_00661\]](#page-183-3) [\[PRS\\_E2E\\_00662\]](#page-183-4) [\[PRS\\_E2E\\_00663\]](#page-185-2) [\[PRS\\_E2E\\_00666\]](#page-198-2) [\[PRS\\_E2E\\_00667\]](#page-127-2) [\[PRS\\_E2E\\_00668\]](#page-245-2)

[\[PRS\\_E2E\\_00673\]](#page-28-4) [\[PRS\\_E2E\\_00675\]](#page-234-2) [\[PRS\\_E2E\\_00676\]](#page-235-0) [\[PRS\\_E2E\\_00677\]](#page-253-0) [\[PRS\\_E2E\\_00678\]](#page-253-2) [\[PRS\\_E2E\\_00706\]](#page-163-2) [\[PRS\\_E2E\\_00707\]](#page-200-2) [\[PRS\\_E2E\\_00735\]](#page-202-2) [\[PRS\\_E2E\\_00736\]](#page-161-1) [\[PRS\\_E2E\\_00739\]](#page-28-5) [\[PRS\\_E2E\\_00740\]](#page-216-1) [\[PRS\\_E2E\\_00743\]](#page-29-2) [\[PRS\\_E2E\\_00783\]](#page-220-2) [\[PRS\\_E2E\\_00851\]](#page-222-1) [\[PRS\\_E2E\\_00852\]](#page-218-1) [\[PRS\\_E2E\\_01107\]](#page-225-2) [\[PRS\\_E2E\\_01154\]](#page-227-2) [\[PRS\\_E2E\\_01155\]](#page-229-2) [\[PRS\\_E2E\\_01199\]](#page-78-5) [\[PRS\\_E2E\\_01200\]](#page-78-6) [\[PRS\\_E2E\\_01201\]](#page-79-2) [\[PRS\\_E2E\\_01202\]](#page-231-2) [\[PRS\\_E2E\\_01250\]](#page-46-3) [\[PRS\\_E2E\\_01251\]](#page-47-3) [\[PRS\\_E2E\\_01252\]](#page-47-4)

<span id="page-320-0"></span>**B.6.6 Deleted Specification Items in R24-11**

**Table B.18: Deleted Specification Items in R24-11**

321 of 321 Document ID 849: AUTOSAR\_FO\_PRS\_E2EProtocol

**Number Heading**

[PRS\_E2E\_00595] [PRS\_E2E\_00638] [PRS\_E2E\_00664] [PRS\_E2E\_00665]