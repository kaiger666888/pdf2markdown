• Restrict SOME/IP session handling

maximum number of array elements

• Removed chapter "Header file structure"

• Clarification on byte order for SOME/IP Header fields, additional fields in the payload and parameters in payload

• Reworked [\[SWS\\_SomeIpXf\\_00054\]](#page-35-0) with

• Clarified byte order of length fields within

• Extended [\[SWS\\_SomeIpXf\\_00300\]](#page-47-0) to

[\[SWS\\_SomeIpXf\\_00200\]](#page-51-0) use of error messages with Messade ID ERROR not

5

clearly distinguished from use of autonoumous error responses

[\[SWS\\_SomeIpXf\\_00244\]](#page-37-0) and [\[SWS\\_SomeIpXf\\_00303\]](#page-61-0)

• implementsSOMEIPStringHandling ([\[SWS\\_SomeIpXf\\_00239\]](#page-36-0) set to

OSOLETE)

regards to UTF-8

SOME/IP payload

support uint64

• Distinguished in

• Bugs resolved within

5

1 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• Added information about use of

**Document Title** Specification of SOME/IP

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 660

Transformer

**Document Change History**

4

• Resolved mismatch in the size of

SWS\_SOMEIPTransformer and PRS\_SOMEIPProtocol. Removed chapters 7.2.3.1 "Message ID [32 bit]", 7.2.3.2 "Length [32 bit], 7.1 "Definition of

Identifiers" and 7.4 "Reserved and special identifiers for SOME/IP and

• Clarification on network representation

• SOME/IP Header encoded in network

SOMEIPLegacyStringSerialization

• Optional method arguments not

• Clarification on Interface Version

• Clarification on processing order of header fields in AUTOSAR CP

SOMEIPXF\_E\_UNKNOWN\_SERVICE

SOMEIPXF\_E\_UNKNOWN\_METHOD

• Introduction on External Trigger Events

• Clarification on ISignal length of external

Method-ID on

SOME/IP-SD"

byte order

supported

• Removed

trigger event

• Editorial Changes

and

5

2 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• Clarification on

• Editorial Changes

4

2021-11-25 R21-11

AUTOSAR Release Management

• Added call/response context to Client

• Constraint added for data type of length

• Requirement added in case unvailability of optional member in the received

• sizeOfStringLengthField introduced for the size of the length field for dynamic

• sizeOfArrayLengthField introduced for the size of the length field for variable

communication protection for methods

tag/length/value encoding set to valid

implementsSOMEIPStringHandling (in

SOMEIPTransformationSignalProps)

implementsLegacyStringSerialization

• Changed Document Status from Final to

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Added E\_E2E Error to Table 7.11:

Server requirements

field of variable Strings

serialized byte stream

protection for methods

• Reworked E2E communication

• Fixed design issues with E2E

• Extended Serialization for Data Structures in SOME/IP with

• Removed \*\_ACK message types

Return Codes

length strings

size arrays

• replaced

class

with

published

5

3 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• Editorial Changes

4

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

• Checking for length of received dynamic

• Extended Serialization for Data Structures in SOME/IP with tag/length/value encoding

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

independently from each other

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Size of length fields is configurable

communciated as fire-and-forget

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Autonomous error reactions of SOME/IP

• Support of union data types

• External trigger events are

methods

transformer

• Initial Release

4 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

data with variable size

• Signatures improved

• Bugfixes in serialization of strings and

• Sizes of length fields can be configured

4

length strings

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-17-0) 18

[7.1 Specification of the SOME/IP on-wire format](#page-21-0) . . . . . . . . . . . . . . . 22 [7.1.1 Message Length Limitations](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [7.1.2 Endianess](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3 Message format](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3.1 Request ID \[32 bit\]](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [7.1.3.2 Protocol Version \[8 bit\]](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.1.3.3 Interface Version \[8 bit\]](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.1.3.4 Message Type \[8 bit\]](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [7.1.3.5 Return Code \[8 bit\]](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [7.1.3.6 Payload \[variable size\]](#page-25-0) . . . . . . . . . . . . . . . . . 26 [7.1.4 Serialization of Parameters and Data Structures](#page-25-1) . . . . . . . 26 [7.1.4.1 Basic Datatypes](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [7.1.4.2 Structured Datatypes \(structs\)](#page-28-0) . . . . . . . . . . . . . 29

[7.1.4.3 Structured Datatypes and Arguments with Identifier](#page-30-0)

[7.2 Protocol specification](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.2.1 Client/Server Communication](#page-50-1) . . . . . . . . . . . . . . . . . . 51 [7.2.2 Sender/Receiver Communication](#page-52-0) . . . . . . . . . . . . . . . . 53 [7.2.3 External Trigger Events](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54

6 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

[7.1.4.4 Strings](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.4.5 Arrays \(fixed length\)](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [7.1.4.6 Optional Parameters / Optional Elements](#page-43-0) . . . . . . 44 [7.1.4.7 Dynamic Length Arrays / Variable Size Arrays](#page-43-1) . . . . 44 [7.1.4.8 Bitfield](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.4.9 Union / Variant](#page-47-2) . . . . . . . . . . . . . . . . . . . . . 48

[and optional Members](#page-30-0) . . . . . . . . . . . . . . . . . 31

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 File structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code file structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Related standards and norms](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Related specification](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.2.4 Error Handling](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.2.4.1 Return Code](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . 55

[7.2.4.2 Communication Errors and Handling of Communica-](#page-56-0)

[7.3 Error Classification](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.3.1 Development Errors](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . 59 [7.3.2 Runtime Errors](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.3.3 Transient Faults](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.3.4 Production Errors](#page-58-4) . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.3.5 Extended Production Errors](#page-58-5) . . . . . . . . . . . . . . . . . . . 59

[8 API specification](#page-59-0) 60

[9 Sequence diagrams](#page-73-0) 74

[10 Configuration specification](#page-74-0) 75

[A History of Requirements](#page-75-0) 76

[lease R22-11](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [A.1.1 Added Specification Items in R22-11](#page-75-2) . . . . . . . . . . . . . . 76 [A.1.2 Changed Specification Items in R22-11](#page-75-3) . . . . . . . . . . . . 76 [A.1.3 Deleted Specification Items in R22-11](#page-75-4) . . . . . . . . . . . . . 76

[lease R23-11](#page-75-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [A.2.1 Added Specification Items in R23-11](#page-75-6) . . . . . . . . . . . . . . 76 [A.2.2 Changed Specification Items in R23-11](#page-76-0) . . . . . . . . . . . . 77 [A.2.3 Deleted Specification Items in R23-11](#page-76-1) . . . . . . . . . . . . . 77 [A.2.4 Added Constraints in R23-11](#page-76-2) . . . . . . . . . . . . . . . . . . 77 [A.2.5 Changed Constraints in R23-11](#page-76-3) . . . . . . . . . . . . . . . . 77 [A.2.6 Deleted Constraints in R23-11](#page-76-4) . . . . . . . . . . . . . . . . . 77

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-75-1)

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-75-5)

[B Referenced Meta Classes](#page-77-0) 78

[C Features of SOME/IP not supported by AUTOSAR SOME/IP transformer](#page-100-0) 101

7 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

[8.1 Imported types](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2 Type definitions](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3 Function definitions](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.1 SomeIpXf\\_ExtractProtocolHeaderFields](#page-60-0) . . . . . . . . . . . . 61 [8.3.2 SomeIpXf\\_<transformerId>](#page-61-1) . . . . . . . . . . . . . . . . . . . 62 [8.3.3 SomeIpXf\\_Inv\\_<transformerId>](#page-66-0) . . . . . . . . . . . . . . . . 67 [8.3.4 SomeIpXf\\_Init](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.5 SomeIpXf\\_DeInit](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.6 SomeIpXf\\_GetVersionInfo](#page-71-1) . . . . . . . . . . . . . . . . . . . 72 [8.4 Callback notifications](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.5 Scheduled functions](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.6 Expected interfaces](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73

[tion Errors](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57

[D Examples](#page-101-0) 102

8 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

[D.1 Serialization of a Client/Server Operation](#page-101-1) . . . . . . . . . . . . . . . . . 102 [D.1.1 Client](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [D.1.2 Server](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

<span id="page-8-0"></span>**1 Introduction and functional overview**

• Provides the features required by automotive use-cases

OSEK) and even embedded devices without operating system

• Is scalable from tiny to large platforms

t/Server communication.

and shall not be used.

nology that:

world

ble

This document specifies the **Scalable service-Oriented MiddlewarE over IP (SOME/IP) Transformer**. This is a transformer which linearizes data with the SOME/IP on-the-wire format and specifies an automotive/embedded mechanism for Clien-

The only valid abbreviation is SOME/IP. Other abbreviations (e.g. Some/IP) are wrong

The basic motivation to specify "yet another Client/Server and Sender/Receiver mechanism" instead of using an existing infrastructure/technology is the goal to have a tech-

• Fulfills the hard requirements regarding resource consumption in an embedded

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

9 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

The configuration and required data of a service instance another ECU offers shall be called Client-Service-Instance-Entry at the

a logical combination of zero or more methods, zero or more events, and zero or more fields (empty service is allowed, e.g.

more than once in the vehicle and more than once on an ECU

for announcing non-SOME/IP services in SOME/IP-SD)

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Client-Service-Instance-Entry

Service

Transformer that are not included in the [\[1,](#page-10-2) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

ECU using this service (Client). Field a field represents a status and thus has a valid value at all times

Finding a service instance to send a SOME/IP-SD message in order to find a needed ser-

Method a method, procedure, function, or subroutine that is called/in-

Notifier sends out event message with a new value on change of the

Response a message of the server to the client transporting results of a

Service Instance software implementation of the service interface, which can exist

Service Interface the formal specification of the service including its methods,

10 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Getter a Request/Response call that allows read access to a field.

vice instance.

value of the field. Request a message of the client to the server invoking a method

method invocation

events, and fields Setter a Request/Response call that allows write access to a field.

SOME/IP Scalable service-Oriented MiddlewarE over IP

voked

SD Service Discovery (see[\[2\]](#page-10-3))

on which getter, setter and notfier act upon.

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-3"></span>[2] Specification of Service Discovery

<span id="page-10-5"></span>[4] Specification of Socket Adaptor

<span id="page-10-6"></span>[5] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-10-8"></span>[7] System Template

<span id="page-10-4"></span>[3] General Specification of Transformers

AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-10-7"></span>[6] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_PlatformTypes

AUTOSAR\_CP\_SRS\_Transformer

http://www.ietf.org/rfc/rfc3629.txt

<span id="page-10-13"></span>[12] UTF-16, an encoding of ISO 10646 http://www.ietf.org/rfc/rfc2781.txt

<span id="page-10-14"></span>[13] SOME/IP Protocol Specification

<span id="page-10-12"></span>[11] UTF-8, a transformation format of ISO 10646

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-10-15"></span>[14] General Specification of Basic Software Modules

<span id="page-10-16"></span>[15] General Requirements on Basic Software Modules

11 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-10-10"></span>[9] Software Component Template

<span id="page-10-11"></span>[10] Requirements on Transformer

<span id="page-10-9"></span>[8] Specification of Platform Types for Classic Platform

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_SWS\_ServiceDiscovery

AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-10-1"></span>**3.1 Input documents**

<span id="page-10-2"></span>[1] Glossary

<span id="page-11-0"></span>**3.2 Related standards and norms**

General], which is also valid for SOME/IP Transformer.

and required specification for SOME/IP Transformer.

AUTOSAR provides a General Specification on Transformers [\[3,](#page-10-4) ASWS Transformer

Thus, the specification SWS Transformer General shall be considered as additional

12 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-11-1"></span>**3.3 Related specification**

Not applicable.

<span id="page-12-0"></span>**4 Constraints and assumptions**

For the SOME/IP Transformer all general transformer limitations (see [\[3,](#page-10-4) ASWS Trans-

• a part is currently not implemented in AUTOSAR. This is documented in Ap-

• The processing order of header fields in AUTOSAR CP deviates from the processing order defined in [PRS\_SOMEIP\_00195] (also Figure 4.21: Message Validation and Error Handling in SOME/IP). This deviation is caused by the layered

<span id="page-12-3"></span>**[SWS\_SomeIpXf\_CONSTR\_00001]** dIn accordance with [\[SWS\\_SomeIpXf\\_00245\]](#page-39-0), 2ˆ(8\*sizeof(data type of length field)) shall be larger than the number of elements given by the size indicator multiplied by the size in bytes of each element (i.e., 1 for UTF-8 and 2 for UTF-16) and increased by the size in bytes required by the BOM.c*[\(SRS\\_-](#page-15-0)*

<span id="page-12-4"></span>**[SWS\_SomeIpXf\_CONSTR\_00002]** dSerialization based on the network representation according to [TPS\_SYST\_02136] is currently not supported in combination with structured datatypes and arguments with identifier and optional members, strings, dynamic length arrays / variable size arrays, and unions / variants and shall therefore not

Optional members according to section [7.1.4.3,](#page-30-0) Strings according to section [7.1.4.4.1](#page-36-1) and [7.1.4.4.2,](#page-38-0) Dynamic Length Arrays / Variable Size Arrays according to section

The SOME/IP Transformer can be used for all domain applications when SOME/IP

13 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

The SOME/IP transformer doesn't implement the whole SOME/IP protocol:

• a part is implemented by [\[2,](#page-10-3) SWS Service Discovery]

• a part is implemented by [\[4,](#page-10-5) SWS Socket Adaptor]

<span id="page-12-1"></span>**4.1 Limitations**

former General]) apply.

pendix [C](#page-100-0)

*[Xfrm\\_00101\)](#page-15-0)*

**Note:**

architecture of AUTOSAR CP.

be used in those combinations.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

<span id="page-12-2"></span>**4.2 Applicability to car domains**

[7.1.4.7](#page-43-1) and Unions / Variants according to section [7.1.4.9.](#page-47-2)

Sender/Receiver or Client/Server communication is used.

<span id="page-13-0"></span>**5 Dependencies to other modules**

<span id="page-13-1"></span>**5.1 File structure**

<span id="page-13-2"></span>**5.1.1 Code file structure**

The AUTOSAR RTE [\[5,](#page-10-6) SWS RTE] has to exist to execute the transformer.

The source code file structure is defined in the [\[3,](#page-10-4) ASWS Transformer General].

14 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-10"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-14-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-14-9"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-14-4"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-14-6"></span>**[SRS\_Xfrm\_00001]** A transformer shall work on data

<span id="page-14-5"></span>**[SRS\_Xfrm\_00002]** A transformer shall provide fixed interfaces

<span id="page-14-7"></span>**[SRS\_Xfrm\_00004]** A transformer shall support error handling

<span id="page-14-1"></span>**[SRS\_Xfrm\_00008]** A transformer shall specify its output format

<span id="page-14-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

configuration

implementation

given by the Rte

**Requirement Description Satisfied by**

post-build configuration

function to read out the version information of a dedicated module

Software shall support a tool based

<span id="page-14-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_SomeIPxf\\_00184\]](#page-58-6)

Modules shall apply a naming rule for enabling/disabling the existence of

of these.

The following table references the features specified in [\[6\]](#page-10-7) and links to the fulfillments

5

15 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

[\[SWS\\_SomeIpXf\\_00185\]](#page-74-1)

[\[SWS\\_SomeIpXf\\_00183\]](#page-59-4)

[\[SWS\\_SomeIpXf\\_00182\]](#page-71-4)

[\[SWS\\_SomeIpXf\\_00182\]](#page-71-4)

[\[SWS\\_SomeIpXf\\_00183\]](#page-59-4)

[\[SWS\\_SomeIpXf\\_00266\]](#page-70-2)

[\[SWS\\_SomeIpXf\\_00266\]](#page-70-2)

[\[SWS\\_SomeIpXf\\_00180\]](#page-71-3) [\[SWS\\_SomeIpXf\\_00181\]](#page-70-1)

[\[SWS\\_SomeIpXf\\_00180\]](#page-71-3) [\[SWS\\_SomeIpXf\\_00181\]](#page-70-1)

[\[SWS\\_SomeIpXf\\_00264\]](#page-67-0) [\[SWS\\_SomeIpXf\\_00265\]](#page-69-0)

[\[SWS\\_SomeIpXf\\_00206\]](#page-65-0) [\[SWS\\_SomeIpXf\\_00207\]](#page-65-1) [\[SWS\\_SomeIpXf\\_00208\]](#page-65-2) [\[SWS\\_SomeIpXf\\_00209\]](#page-69-1) [\[SWS\\_SomeIpXf\\_00210\]](#page-70-3) [\[SWS\\_SomeIpXf\\_00211\]](#page-70-4) [\[SWS\\_SomeIpXf\\_00296\]](#page-60-1) [\[SWS\\_SomeIpXf\\_00297\]](#page-60-2) [\[SWS\\_SomeIpXf\\_00298\]](#page-60-3) [\[SWS\\_SomeIpXf\\_00299\]](#page-61-2) [\[SWS\\_SomeIpXf\\_00301\]](#page-61-3) [\[SWS\\_SomeIpXf\\_00302\]](#page-61-4) [\[SWS\\_SomeIpXf\\_00303\]](#page-61-0) [\[SWS\\_SomeIpXf\\_00304\]](#page-61-5) [\[SWS\\_SomeIpXf\\_00305\]](#page-61-6) [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4)

[\[SWS\\_SomeIpXf\\_00264\]](#page-67-0) [\[SWS\\_SomeIpXf\\_00265\]](#page-69-0)

[\[SWS\\_SomeIpXf\\_00015\]](#page-22-1) [\[SWS\\_SomeIpXf\\_00024\]](#page-22-2) [\[SWS\\_SomeIpXf\\_00025\]](#page-23-2) [\[SWS\\_SomeIpXf\\_00026\]](#page-23-3) [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4) [\[SWS\\_SomeIpXf\\_00030\]](#page-23-5) [\[SWS\\_SomeIpXf\\_00031\]](#page-24-2) [\[SWS\\_SomeIpXf\\_00033\]](#page-25-2) [\[SWS\\_SomeIpXf\\_00152\]](#page-21-4) [\[SWS\\_SomeIpXf\\_00154\]](#page-22-3) [\[SWS\\_SomeIpXf\\_00155\]](#page-23-6) [\[SWS\\_SomeIpXf\\_00156\]](#page-23-7) [\[SWS\\_SomeIpXf\\_00160\]](#page-23-8) [\[SWS\\_SomeIpXf\\_00161\]](#page-24-3) [\[SWS\\_SomeIpXf\\_00163\]](#page-24-4) [\[SWS\\_SomeIpXf\\_00164\]](#page-24-5) [\[SWS\\_SomeIpXf\\_00165\]](#page-25-3) [\[SWS\\_SomeIpXf\\_00166\]](#page-25-4) [\[SWS\\_SomeIpXf\\_00168\]](#page-25-5) [\[SWS\\_SomeIpXf\\_00172\]](#page-21-5) [\[SWS\\_SomeIpXf\\_00212\]](#page-52-1) [\[SWS\\_SomeIpXf\\_00213\]](#page-52-2) [\[SWS\\_SomeIpXf\\_00234\]](#page-44-0) [\[SWS\\_SomeIpXf\\_00235\]](#page-45-0) [\[SWS\\_SomeIpXf\\_00236\]](#page-46-0) [\[SWS\\_SomeIpXf\\_00237\]](#page-46-1) [\[SWS\\_SomeIpXf\\_00238\]](#page-46-2) [\[SWS\\_SomeIpXf\\_00309\]](#page-46-3)

[\[SWS\\_SomeIpXf\\_00016\]](#page-26-0) [\[SWS\\_SomeIpXf\\_00017\]](#page-26-1) [\[SWS\\_SomeIpXf\\_00034\]](#page-25-6) [\[SWS\\_SomeIpXf\\_00036\]](#page-27-1) [\[SWS\\_SomeIpXf\\_00037\]](#page-26-2) [\[SWS\\_SomeIpXf\\_00042\]](#page-28-1) [\[SWS\\_SomeIpXf\\_00053\]](#page-35-2) [\[SWS\\_SomeIpXf\\_00054\]](#page-35-0) [\[SWS\\_SomeIpXf\\_00055\]](#page-35-3) [\[SWS\\_SomeIpXf\\_00056\]](#page-36-2) [\[SWS\\_SomeIpXf\\_00057\]](#page-36-3) [\[SWS\\_SomeIpXf\\_00058\]](#page-36-4) [\[SWS\\_SomeIpXf\\_00059\]](#page-36-5) [\[SWS\\_SomeIpXf\\_00060\]](#page-36-6) [\[SWS\\_SomeIpXf\\_00069\]](#page-40-1) [\[SWS\\_SomeIpXf\\_00070\]](#page-42-0) [\[SWS\\_SomeIpXf\\_00072\]](#page-42-1) [\[SWS\\_SomeIpXf\\_00076\]](#page-43-2) [\[SWS\\_SomeIpXf\\_00088\]](#page-47-3) [\[SWS\\_SomeIpXf\\_00098\]](#page-49-0) [\[SWS\\_SomeIpXf\\_00099\]](#page-49-1) [\[SWS\\_SomeIpXf\\_00151\]](#page-20-0) [\[SWS\\_SomeIpXf\\_00169\]](#page-25-7) [\[SWS\\_SomeIpXf\\_00216\]](#page-28-2) [\[SWS\\_SomeIpXf\\_00217\]](#page-29-0) [\[SWS\\_SomeIpXf\\_00218\]](#page-29-1) [\[SWS\\_SomeIpXf\\_00219\]](#page-29-2) [\[SWS\\_SomeIpXf\\_00220\]](#page-41-0) [\[SWS\\_SomeIpXf\\_00221\]](#page-41-1) [\[SWS\\_SomeIpXf\\_00222\]](#page-42-2) [\[SWS\\_SomeIpXf\\_00223\]](#page-42-3) [\[SWS\\_SomeIpXf\\_00224\]](#page-48-0) [\[SWS\\_SomeIpXf\\_00225\]](#page-48-1) [\[SWS\\_SomeIpXf\\_00226\]](#page-48-2) [\[SWS\\_SomeIpXf\\_00227\]](#page-49-2) [\[SWS\\_SomeIpXf\\_00234\]](#page-44-0) [\[SWS\\_SomeIpXf\\_00235\]](#page-45-0) [\[SWS\\_SomeIpXf\\_00236\]](#page-46-0) [\[SWS\\_SomeIpXf\\_00237\]](#page-46-1) [\[SWS\\_SomeIpXf\\_00238\]](#page-46-2) [\[SWS\\_SomeIpXf\\_00239\]](#page-36-0) [\[SWS\\_SomeIpXf\\_00240\]](#page-36-7) [\[SWS\\_SomeIpXf\\_00241\]](#page-37-1) [\[SWS\\_SomeIpXf\\_00242\]](#page-38-1) [\[SWS\\_SomeIpXf\\_00243\]](#page-39-1) [\[SWS\\_SomeIpXf\\_00244\]](#page-37-0) [\[SWS\\_SomeIpXf\\_00245\]](#page-39-0) [\[SWS\\_SomeIpXf\\_00246\]](#page-38-2) [\[SWS\\_SomeIpXf\\_00247\]](#page-40-2) [\[SWS\\_SomeIpXf\\_00248\]](#page-36-8) [\[SWS\\_SomeIpXf\\_00249\]](#page-47-4) [\[SWS\\_SomeIpXf\\_00250\]](#page-49-3) [\[SWS\\_SomeIpXf\\_00251\]](#page-49-4) [\[SWS\\_SomeIpXf\\_00252\]](#page-28-3) [\[SWS\\_SomeIpXf\\_00253\]](#page-29-3) [\[SWS\\_SomeIpXf\\_00254\]](#page-48-3) [\[SWS\\_SomeIpXf\\_00256\]](#page-41-2) [\[SWS\\_SomeIpXf\\_00257\]](#page-41-3) [\[SWS\\_SomeIpXf\\_00258\]](#page-48-4) [\[SWS\\_SomeIpXf\\_00259\]](#page-25-8) [\[SWS\\_SomeIpXf\\_00260\]](#page-26-3) [\[SWS\\_SomeIpXf\\_00262\]](#page-26-4) [\[SWS\\_SomeIpXf\\_00263\]](#page-26-5) [\[SWS\\_SomeIpXf\\_00306\]](#page-27-2) [\[SWS\\_SomeIpXf\\_00307\]](#page-27-3) [\[SWS\\_SomeIpXf\\_00309\]](#page-46-3)

[\[SWS\\_SomeIpXf\\_CONSTR\\_00001\]](#page-12-3) [\[SWS\\_SomeIpXf\\_CONSTR\\_00002\]](#page-12-4)

[\[SWS\\_SomeIpXf\\_00111\]](#page-54-2)

[\[SWS\\_SomeIpXf\\_00203\]](#page-64-0)

[\[SWS\\_SomeIpXf\\_00106\]](#page-50-2) [\[SWS\\_SomeIpXf\\_00107\]](#page-51-1) [\[SWS\\_SomeIpXf\\_00108\]](#page-52-3) [\[SWS\\_SomeIpXf\\_00111\]](#page-54-2) [\[SWS\\_SomeIpXf\\_00112\]](#page-54-3) [\[SWS\\_SomeIpXf\\_00113\]](#page-54-4) [\[SWS\\_SomeIpXf\\_00115\]](#page-55-0) [\[SWS\\_SomeIpXf\\_00120\]](#page-50-3) [\[SWS\\_SomeIpXf\\_00121\]](#page-51-2) [\[SWS\\_SomeIpXf\\_00170\]](#page-55-1) [\[SWS\\_SomeIpXf\\_00176\]](#page-53-1) [\[SWS\\_SomeIpXf\\_00200\]](#page-51-0) [\[SWS\\_SomeIpXf\\_00201\]](#page-51-3) [\[SWS\\_SomeIpXf\\_00202\]](#page-52-4) [\[SWS\\_SomeIpXf\\_00204\]](#page-53-2) [\[SWS\\_SomeIpXf\\_00205\]](#page-54-5)

4

**Requirement Description Satisfied by**

define the serialization of atomic and structured data elements into linear

<span id="page-15-0"></span>**[SRS\_Xfrm\_00101]** The SOME/IP Transformer shall

arrays

<span id="page-15-1"></span>**[SRS\_Xfrm\_00102]** The SOME/IP Transformer shall

<span id="page-15-2"></span>**[SRS\_Xfrm\_00103]** The SOME/IP Transformer shall

<span id="page-15-3"></span>**[SRS\_Xfrm\_00105]** The SOME/IP Transformer shall

applications

communication

define a protocol for inter-ECU Client/

support exception notification of

support autonomous error reactions on the server side for client/server

5

16 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Server communication

[\[SWS\\_SomeIpXf\\_00267\]](#page-31-0) [\[SWS\\_SomeIpXf\\_00268\]](#page-31-1) [\[SWS\\_SomeIpXf\\_00269\]](#page-31-2) [\[SWS\\_SomeIpXf\\_00270\]](#page-31-3) [\[SWS\\_SomeIpXf\\_00271\]](#page-32-0) [\[SWS\\_SomeIpXf\\_00272\]](#page-32-1) [\[SWS\\_SomeIpXf\\_00273\]](#page-32-2) [\[SWS\\_SomeIpXf\\_00274\]](#page-32-3) [\[SWS\\_SomeIpXf\\_00275\]](#page-32-4) [\[SWS\\_SomeIpXf\\_00276\]](#page-33-0) [\[SWS\\_SomeIpXf\\_00277\]](#page-33-1) [\[SWS\\_SomeIpXf\\_00278\]](#page-33-2) [\[SWS\\_SomeIpXf\\_00279\]](#page-33-3) [\[SWS\\_SomeIpXf\\_00280\]](#page-33-4) [\[SWS\\_SomeIpXf\\_00281\]](#page-33-5) [\[SWS\\_SomeIpXf\\_00282\]](#page-33-6) [\[SWS\\_SomeIpXf\\_00283\]](#page-33-7) [\[SWS\\_SomeIpXf\\_00284\]](#page-33-8) [\[SWS\\_SomeIpXf\\_00285\]](#page-33-9) [\[SWS\\_SomeIpXf\\_00286\]](#page-34-0) [\[SWS\\_SomeIpXf\\_00287\]](#page-34-1) [\[SWS\\_SomeIpXf\\_00288\]](#page-34-2) [\[SWS\\_SomeIpXf\\_00289\]](#page-34-3) [\[SWS\\_SomeIpXf\\_00290\]](#page-34-4) [\[SWS\\_SomeIpXf\\_00291\]](#page-34-5) [\[SWS\\_SomeIpXf\\_00292\]](#page-34-6) [\[SWS\\_SomeIpXf\\_00293\]](#page-35-4) [\[SWS\\_SomeIpXf\\_00294\]](#page-35-5)

[\[SWS\\_SomeIpXf\\_00295\]](#page-35-6)

4

**Table 6.1: RequirementsTracing**

17 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

**Requirement Description Satisfied by**

support serialization of extensible data structs and methods

<span id="page-16-0"></span>**[SRS\_Xfrm\_00106]** The SOME/IP Transformer shall

SOME/IP Deserializer

<span id="page-17-0"></span>**7 Functional specification**

SOME/IP Serializer

SWC.

not.

ECU 1 Sending Application ECU 2 SWC

RTE

**Com**

supports only out-of-place buffer handling.

**Figure 7.1: Overview of SOME/IP Transformer**

When a SWC initiates an inter-ECU communication which is configured to be transformed, the SWC hands the data over to the RTE. The RTE executes the configured transformer chain which contains the SOME/IP Transformer (A transformer chain may

The SOME/IP Transformer on the sender side serializes the data of the SWC and brings them into an linear form. The serialized data are sent via the communication stack over the bus to the receiver(s). The RTE of the receiver executes the transformer chain in the reverse order. The SOME/IP transformer of the receiver deserializes the linear data back into the original data structure. These are handed over to the receiving

From the SWC's point of view it is totally transparent whether data are transformed or

The SOME/IP transformer is a transformer of the class **Serializer**. It serializes structured data into a linear form. Therefore it can only be used as the first transformer on the sending side and the last transformer on the receiving side (in execution order). Furthermore it provides the transformer errors specified for this transformer class and

18 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

contain also other transformers but this is omitted in this overview for simplicity).

AUTOSAR CP R23-11

Receiving Application SWC

RTE

**Com**

The SOME/IP Transformer has no module specific EcuC because its whole configuration is based on the [SOMEIPTransformationDescription](#page-18-0) and [SOMEIPTrans-](#page-19-0)

> + hasInternalState: Boolean [0..1] + needsOriginalData: Boolean [0..1] + protocol: String [0..1]

> > +transformer 0..1

+ version: String [0..1]

+ transformerClass: TransformerClassEnum [0..1]

Describable

**Figure 7.2: SOME/IP specific configuration**

*Note* The SOMEIPTransformationDescription is used to specify SOME/IP transformer specific attributes.

<span id="page-18-3"></span>alignment PositiveInteger 0..1 attr Defines the padding for alignment purposes that will be

<span id="page-18-2"></span>interfaceVersion PositiveInteger 0..1 attr The interface version the SOME/IP transformer shall use. **Table 7.1: SOMEIPTransformationDescription**

19 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-18-1"></span>byteOrder [ByteOrderEnum](#page-19-1) 0..1 attr Defines which byte order shall be serialized by the

FibexElement UploadableDesignElement

> «enumeration» ByteOrderEnum

Attributes + mostSignificantByteFirst + mostSignificantByteLast

«atpVariation» TransformationISignalProps + csErrorReaction: CSTransformerErrorReactionEnum [0..1]

«atpSplitable»

ISignal + dataTypePolicy: DataTypePolicyEnum [0..1] + iSignalType: ISignalTypeEnum [0..1] + length: UnlimitedInteger [0..1]

SOMEIPTransformationISignalProps

+ implementsLegacyStringSerialization: Boolean [0..1]

+ interfaceVersion: PositiveInteger [0..1] + isDynamicLengthFieldSize: Boolean [0..1] + messageType: SOMEIPMessageTypeEnum [0..1] + sizeOfArrayLengthFields: PositiveInteger [0..1] + sizeOfStringLengthFields: PositiveInteger [0..1] + sizeOfStructLengthFields: PositiveInteger [0..1] + sizeOfUnionLengthFields: PositiveInteger [0..1]

*Class* **SOMEIPTransformationDescription**

+transformationISignalProps 0..\*

«enumeration» SOMEIPMessageTypeEnum

Attributes + request + requestNoReturn + notification + response

<span id="page-18-0"></span>+ opaque

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Describable*, *TransformationDescription Aggregated by* [TransformationTechnology.](#page-98-0)[transformationDescription](#page-99-0) *Attribute Type Mult. Kind Note*

[formationISignalProps](#page-19-0).

AUTOSAR CP R23-11

Describable

Identifiable

TransformationDescription

«atpVariation,atpSplitable»

SOMEIPTransformationDescription + alignment: PositiveInteger [0..1] + byteOrder: ByteOrderEnum [0..1] + interfaceVersion: PositiveInteger [0..1]

> «enumeration» CSTransformerErrorReactionEnum

added by the SOME/IP transformer after the serialized data of the variable data length data element. The

alignment shall be specified in Bits.

SOME/IP transformer

 autonomous applicationOnly

+transformationDescription 0..1

TransformationTechnology

<span id="page-19-0"></span>message shall NOT be serialized according to the SOME/

If this attribute is set to true, BOM and null-termination shall NOT be added in the serialization for Strings in the payload. If this attribute is set to false (or not set) BOM and null-termination shall be added in the serialization for Strings in the payload according to the SOME/IP

NOTE! This attribute is not future safe, and will be removed in an upcoming AUTOSAR release!"

or dynamic size arrays in the SOME/IP message. This attribute is valid for all available occurrences of fixed-size arrays or dynamic size arrays in the SOME/IP message.

strings in the SOME/IP message. This attribute is valid for all available occurrences of strings in the SOME/IP

SOME/IP message. This attribute is valid for all available occurrences of structures in the SOME/IP message. For a more fine granular modeling on the level of Data Prototypes the DataPrototypeTransformationProps shall

SOME/IP message. This attribute is valid for all available occurrences of Unions in the SOME/IP message. For a more fine granular modeling on the level of Data Prototypes the DataPrototypeTransformationProps shall

for the enclosing SOMEIPTransformationISignalProps

*Class* <<atpVariation>> **SOMEIPTransformationISignalProps** *Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

SOME/IP transformer attributes. *Base ARObject*, *Describable*, *[TransformationISignalProps](#page-98-1)*

*Attribute Type Mult. Kind Note*

implements LegacyString Serialization

isDynamic LengthFieldSize

sizeOfArray LengthFields

sizeOfString LengthFields

sizeOfStruct LengthFields

sizeOfUnion LengthFields

tlvDataId Definition

messageType [SOMEIPMessageType](#page-20-1) [Enum](#page-20-1)

*Enumeration* **ByteOrderEnum**

*Note* The class SOMEIPTransformationISignalProps specifies ISignal specific configuration properties for

interfaceVersion PositiveInteger 0..1 attr The interface version the SOME/IP transformer shall use.

<span id="page-19-5"></span><span id="page-19-3"></span><span id="page-19-2"></span>Boolean 0..1 attr This attribute shall be used to determine the wire type in

IP header.

<span id="page-19-6"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of fixed-size arrays

<span id="page-19-9"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of dynamic length

message.

be used.

be used.

<span id="page-19-1"></span>**Table 7.2: SOMEIPTransformationISignalProps**

*Note* When more than one byte is stored in the memory the order of those bytes may differ depending on

20 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

ByteOrder is very important in case of communication between different PUs or ECUs. 5

architecture is called little endian and otherwise it is called big endian.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

TlvDataIdDefinitionSet \* ref This reference identifies the TlvDataIdDefinitions relevant

the architecture of the processing unit. If the least significant byte is stored at the lowest address, this

<span id="page-19-7"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of unions in the

<span id="page-19-4"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of structs in the

<span id="page-19-8"></span>Boolean 0..1 attr This attribute indicates that Strings in the SOME/IP

IP specification for Strings.

specification for Strings.

**Tags:** atp.Status=obsolete

the context of using the TLV encoding.

0..1 attr The Message Type which shall be placed into the SOME/

*Aggregated by* [ISignal](#page-83-0)[.transformationISignalProps,](#page-85-0) ISignalGroup.transformationISignalProps

4

*Aggregated by* ApSomeipTransformationProps.byteOrder, [BaseTypeDirectDefinition.](#page-79-0)[byteOrder,](#page-79-1) DiagnosticCommon

[TransformationDescription.](#page-18-0)[byteOrder,](#page-18-1) System.containerIPduHeaderByteOrder

opaque For opaque data endianness conversion has to be configured to Opaque. See AUTOSAR COM

<span id="page-20-1"></span>**Table 7.3: ByteOrderEnum**

*Note* Depending on the style of the communication different message types shall be set in the header of a

**Table 7.4: SOMEIPMessageTypeEnum**

<span id="page-20-0"></span>**[SWS\_SomeIpXf\_00151]** dThe SOME/IP transformer defined in this document shall

• and the attribute version of the [TransformationTechnology](#page-98-0) is set to 1

21 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• the attribute protocol of the [TransformationTechnology](#page-98-0) is set to SOMEIP

• and the attribute transformerClass of the [TransformationTechnology](#page-98-0) is

Most significant byte shall come at the lowest address (also known as BigEndian or as

Props.defaultEndianness, ISignalToIPduMapping.packingByteOrder, MultiplexedIPdu.selectorField ByteOrder, PduToFrameMapping.packingByteOrder, SegmentPosition.segmentByteOrder, [SOMEIP](#page-18-0)

Most significant byte shall come highest address (also known as LittleEndian or as Intel-Format)

*Enumeration* **ByteOrderEnum**

*Literal Description*

Motorola-Format)

*Enumeration* **SOMEIPMessageTypeEnum**

request A request expecting a response.

requestNoReturn A fire&forget request.

response The response message.

be used as a transformer if

set to serializer

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

*Literal Description*

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

Specification for more details. **Tags:** atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

SOME/IP message. *Aggregated by* [SOMEIPTransformationISignalProps](#page-19-0)[.messageType](#page-19-2)

notification A request of a notification expecting no response.

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

**Tags:** atp.EnumerationLiteralIndex=4

mostSignificantByte

mostSignificantByte

First

Last

<span id="page-21-0"></span>**7.1 Specification of the SOME/IP on-wire format**

including the SOME/IP header shall not exceed 4095 Bytes.

ported over an automotive in-vehicle network.

<span id="page-21-1"></span>**7.1.1 Message Length Limitations**

<span id="page-21-2"></span>**7.1.2 Endianess**

[PRS\_SOMEIP\_00368].

<span id="page-21-3"></span>**7.1.3 Message format**

2. Length [32 bit]

3. Additional information:

(a) Protocol Version [8 bit]

(b) Interface Version [8 bit]

(c) Message Type [8 bit]

(d) Return Code [8 bit]

being described.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

4. Payload [variable size]

order by [PRS\_SOMEIP\_00759].

[mationDescription](#page-18-0).c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

1. Message ID (Service ID / Method ID) [32 bit]

Serialization describes the way data is represented in protocol data units (PDUs) trans-

The usage of TCP allows for larger streams of data to transport SOME/IP header and payload. However, current transport protocols for CAN and FlexRay limit messages to 4095 Bytes. When compatibility to those has to be achieved, SOME/IP messages

The byte order of the SOME/IP header fields is defined as network byte order by

The byte order of additional fields in the SOME/IP payload is defined as network byte

<span id="page-21-5"></span>**[SWS\_SomeIpXf\_00172]** dThe byte order of the parameters inside the payload shall be defined according to [PRS\_SOMEIP\_00369] by [byteOrder](#page-18-1) of [SOMEIPTransfor-](#page-18-0)

<span id="page-21-4"></span>**[SWS\_SomeIpXf\_00152]** dFor interoperability reasons the message format layout shall be identical for all implementations of SOME/IP and is described as follows:

The fields are presented in transmission order; i.e. the fields on the top are transmitted first. In the following sections the different message format fields and their usage is

22 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

**Note:**

Rationale:

*[00008\)](#page-14-1)*

tor header mode to work.

<span id="page-22-0"></span>**7.1.3.1 Request ID [32 bit]**

c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

Layout is also shown in Figure [7.3.](#page-22-4)

Protocol Version [8 bit] Interface Version [8 bit] Message Type [8 bit] Return Code [8 bit]

<span id="page-22-4"></span>Payload [variable size]

only implements the lower part (all except Message ID and Length).

header except Message ID and Length.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

tained in Figure [7.3](#page-22-4) to show the whole on-wire-format.

**Figure 7.3: SOME/IP Message Format**

Figure [7.3](#page-22-4) shows the **complete** SOME/IP message format. The SOME/IP transformer

<span id="page-22-1"></span>**[SWS\_SomeIpXf\_00015]** dThe SOME/IP transformer shall implement all fields of the

Message-ID and Length are not covered since this allows the AUTOSAR Socket Adap-

These are added by other modules in the AUTOSAR BSW. Nonetheless they are con-

<span id="page-22-3"></span>**[SWS\_SomeIpXf\_00154]** dThe Request ID field shall be 32 bit long.c*[\(SRS\\_Xfrm\\_-](#page-14-1)*

The Request ID shall be the unique identifier for the calling client inside the ECU. Its

<span id="page-22-2"></span>**[SWS\_SomeIpXf\_00024] Request ID construction by Client ID and Session ID** d

**Table 7.5: Construction of Request ID**

23 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

values are chosen by the RTE and handed over to the SOME/IP transformer.

Client ID [16 bits] Session ID [16 bits]

Request ID (Client ID / Session ID) [32 bit]

Length [32 bit]

Message ID (Service ID / Method ID) [32 bit]

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

AUTOSAR CP R23-11

Covered by Length

Both are chosen by RTE and handed over to the transformer as

<span id="page-23-2"></span>**[SWS\_SomeIpXf\_00025]** dThe clientId inside the Rte\_Cs\_TransactionHandleType handed over from RTE shall be used for

<span id="page-23-3"></span>**[SWS\_SomeIpXf\_00026]** dThe sequenceCounter inside the Rte\_Cs\_TransactionHandleType handed over from RTE shall be used for

The Request ID allows a client to differentiate multiple calls to the same method. Therefore, the Request ID has to be unique for a single client and server combination only. When generating a response message, the server has to copy the Request ID from the request to the response message. This allows the client to map a response to the

Request IDs may be reused as soon as the response arrived or is not expected to

<span id="page-23-6"></span>**[SWS\_SomeIpXf\_00155]** dThe Protocol Version field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-14-1)*

<span id="page-23-7"></span>**[SWS\_SomeIpXf\_00156]** dThe Protocol Version field shall contain the SOME/IP pro-

<span id="page-23-4"></span>**[SWS\_SomeIpXf\_00029]** dThe Protocol Version shall be set to 0x01.c*[\(SRS\\_Xfrm\\_-](#page-14-1)*

<span id="page-23-5"></span>**[SWS\_SomeIpXf\_00030]** dThe Interface Version field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-14-1)*

<span id="page-23-8"></span>**[SWS\_SomeIpXf\_00160]** dThe Interface Version field shall contain the Version of the

Rationale: This is required to catch mismatches in Service definitions and allows de-

The Version of the corresponding Service Discovery service has to match the version of the Service Interface, i.e. SdServerServiceMajorVersion and/or [S](#page-18-0)dClientServiceMajorVersion has to match the used [SOMEIPTransforma-](#page-18-0)

24 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

bugging tools to identify the Service Interface used, if version is used.

For details of Rte\_Cs\_TransactionHandleType see [SWS\_Rte\_08732].

Rte\_Cs\_TransactionHandleType.

arrive anymore (timeout).

*[00008\)](#page-14-1)*

*[00008\)](#page-14-1)*

*[00008\)](#page-14-1)*

**Note:**

<span id="page-23-0"></span>**7.1.3.2 Protocol Version [8 bit]**

tocol version.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

<span id="page-23-1"></span>**7.1.3.3 Interface Version [8 bit]**

Service Interface.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

the value of the Client ID.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

the value of the Session ID.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

issued request even with more than one request outstanding.

[tionDescription](#page-18-0).[interfaceVersion](#page-18-2) and/or [SOMEIPTransformationISig-](#page-19-0)

<span id="page-24-3"></span>**[SWS\_SomeIpXf\_00161]** dThe Message Type field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-14-1)*

0x00 REQUEST A request expecting a response (even

0x02 NOTIFICATION A request of a notification expecting no

**Table 7.6: Message Types**

A regular client request (message type 0x00) is answered by a server response (message type 0x80), when no error occurred. If errors occur an error message (message

For updating values through notification a callback interface exists (message type

It is possible to send a request that does not have a response message (message type

<span id="page-24-4"></span>**[SWS\_SomeIpXf\_00163]** dThe Return Code field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-14-1)*

<span id="page-24-5"></span>**[SWS\_SomeIpXf\_00164]** dThe Return Code field shall be used to signal whether a

For simplification of the header layout, every message transports the field Return Code.

25 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

void)

response

The Message Type field is used to differentiate different types of messages.

[nalProps](#page-19-0).[interfaceVersion](#page-19-3) (see [TPS\_SYST\_02377]).

<span id="page-24-2"></span>**[SWS\_SomeIpXf\_00031] Message TYPE field values** d

**Number Value Description**

0x01 REQUEST\_NO\_RETURN A fire&forget request

0x80 RESPONSE The response message

0x01) to use SOME/IP for AUTOSAR Sender/Receiver communication.

request has been successfully processed.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

The Return Codes are specified in detail in [\[SWS\\_SomeIpXf\\_00115\]](#page-55-0).

0x81 ERROR The response containing an error

<span id="page-24-0"></span>**7.1.3.4 Message Type [8 bit]**

c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

type 0x81) will be sent.

<span id="page-24-1"></span>**7.1.3.5 Return Code [8 bit]**

0x02).

*[00008\)](#page-14-1)*

*[00008\)](#page-14-1)*

<span id="page-25-5"></span><span id="page-25-2"></span>**[SWS\_SomeIpXf\_00033]** dMessages of Type REQUEST, REQUEST\_NO\_RETURN, and Notification have to set the Return Code to 0x00 (E\_OK).c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)* **[SWS\_SomeIpXf\_00168] Allowed Return Codes for specific message types** d

**Table 7.7: Return Codes**

<span id="page-25-3"></span>**[SWS\_SomeIpXf\_00165]** dThe Payload field shall have variable size.c*[\(SRS\\_Xfrm\\_-](#page-14-1)*

<span id="page-25-4"></span>**[SWS\_SomeIpXf\_00166]** dThe Payload field shall contain the transported data.c

<span id="page-25-6"></span>**[SWS\_SomeIpXf\_00034]** dThe serialization shall be based on the [Sender-](#page-92-0)[ReceiverInterface](#page-92-0) or [ClientServerInterface](#page-80-0) of the data.c*[\(SRS\\_Xfrm\\_-](#page-15-0)*

<span id="page-25-7"></span>**[SWS\_SomeIpXf\_00169]** dTo allow migration the deserialization shall ignore parame-

This means: Parameters that were not defined in the [ClientServerInterface](#page-80-0) or [SenderReceiverInterface](#page-92-0) used to generate or parameterize the deserialization

<span id="page-25-8"></span>**[SWS\_SomeIpXf\_00259]** dAfter the serialized data of a variable data length [Dat](#page-81-0)[aPrototype](#page-81-0) a padding for alignment purposes shall be added for the configured alignment (see [\[SWS\\_SomeIpXf\\_00260\]](#page-26-3) and [\[SWS\\_SomeIpXf\\_00262\]](#page-26-4)) if the variable data length [DataPrototype](#page-81-0) is not the last element in the serialized data stream. This requirement does not apply for the serialization of extensible structs and methods.c

26 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

ters attached to the end of previously known parameter list.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

code at the end of the serialized data will be ignored by the deserialization.

The serialization of the data will be specified in the following section.

<span id="page-25-1"></span>**7.1.4 Serialization of Parameters and Data Structures**

RESPONSE See Return Codes in [\[SWS\\_SomeIpXf\\_00115\]](#page-55-0).

**Message Type Allowed Return Codes** REQUEST N/A, set to 0x00 (E\_OK) REQUEST\_NO\_RETURN N/A, set to 0x00 (E\_OK) NOTIFICATION N/A, set to 0x00 (E\_OK)

c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

See also chapter [7.1.4.3.](#page-30-0)

**Note:**

*[00008\)](#page-14-1)*

*[00101\)](#page-15-0)*

<span id="page-25-0"></span>**7.1.3.6 Payload [variable size]**

<span id="page-26-3"></span>**[SWS\_SomeIpXf\_00260]** dIf [SOMEIPTransformationProps](#page-91-0).[alignment](#page-91-1) is set for a variable data length data element, the value of [SOMEIPTransformationProps](#page-91-0)[.](#page-91-1) [alignment](#page-91-1) defines the alignment. This requirement does not apply for the serializa-

<span id="page-26-4"></span>**[SWS\_SomeIpXf\_00262]** dIf [SOMEIPTransformationProps](#page-91-0).[alignment](#page-91-1) is not set for a variable data length data element, the value of [SOMEIPTransformationDe](#page-18-0)[scription](#page-18-0).[alignment](#page-18-3) defines the alignment. This requirement does not apply for

<span id="page-26-5"></span>**[SWS\_SomeIpXf\_00263]** dAfter serialized fixed data length data elements, the SOME/IP transformer shall never add automatically a padding for alignment.c*[\(SRS\\_-](#page-15-0)*

If the following data element shall be aligned, a padding element of according size needs to be explicitly inserted into the [ImplementationDataType](#page-87-0) (in case of serialization based on [ImplementationDataType](#page-87-0)s according to [\[SWS\\_SomeIpXf\\_00307\]](#page-27-3)) or into the [AutosarDataType](#page-78-0) (in case of serialization

<span id="page-26-2"></span>**[SWS\_SomeIpXf\_00037]** dAlignment shall always be calculated from start of SOME/IP

This attribute defines the memory alignment. The SOME/IP Transformer does not try to automatically align parameters but aligns as specified. The alignment is currently

SOME/IP payload should be placed in memory so that the SOME/IP payload is suitable aligned. For infotainment ECUs an alignment of 8 Bytes (i.e. 64 bits) should be achieved, for all ECU at least an alignment of 4 Bytes should be achieved. An efficient

<span id="page-26-0"></span>**[SWS\_SomeIpXf\_00016]** dIf more data than expected are handed over to the SOME/IP transformer during deserialization of data, the unexpected data shall be dis-

<span id="page-26-1"></span>**[SWS\_SomeIpXf\_00017]** dIf less data than expected are handed over to the SOME/IP

• if for the corresponding [ISignal](#page-83-0) an initial value is specified (in serialized form) use the value to fill the missing elements at the end of the serialized stream.

• if no initial value is available abort deserialization with

27 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

carded. The known fraction shall be considered.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

transformer during deserialization of data, the following shall happen:

the serialization of extensible structs and methods.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

based on NetworkRepresentation according to [\[SWS\\_SomeIpXf\\_00306\]](#page-27-2)).

constraint to multiple of 1 Byte to simplify code generators.

tion of extensible structs and methods .c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

**Note:**

**Note:**

**Note:**

*[Xfrm\\_00101\)](#page-15-0)*

See also chapter [7.1.4.3.](#page-30-0)

See also chapter [7.1.4.3.](#page-30-0)

message.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

alignment is highly hardware dependent.

E\_SER\_MALFORMED\_MESSAGE.

Missing data can only be recognized by comparing the length of received serialized data with the expected length of the data. [\[SWS\\_SomeIpXf\\_00017\]](#page-26-1) enables extensions of data by adding elements to the end and achieve backward compatibility of an ECU

<span id="page-27-2"></span>**[SWS\_SomeIpXf\_00306] Serialization based on NetworkRepresentation** dIf a [networkRepresentationProps](#page-84-0) is defined according to [TPS\_SYST\_02136] on the [ISignal](#page-83-0), then the SOME/IP serialization shall be based on the [networkRepresen-](#page-84-0)

<span id="page-27-3"></span>**[SWS\_SomeIpXf\_00307] Serialization based on ImplementationDataTypes** dIf no [networkRepresentationProps](#page-84-0) is defined on the [ISignal](#page-83-0), then (according to [TPS\_SYST\_02137]) the SOME/IP serialization shall be based on the [Implementa-](#page-87-0)

<span id="page-27-1"></span>**[SWS\_SomeIpXf\_00036] Supported [SwBaseType](#page-93-0)s for serialization** d

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 7.8: [SwBaseType](#page-93-0)s supported for serialization**

Note: The [SwBaseType](#page-93-0)s are defined in [\[8\]](#page-10-9) and according to [TPS\_STDT\_- 00067] placed in the package /AUTOSAR\_Platform/BaseTypes (e.g., /AU-

28 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

sion)

sion)

**Type Description Size [bit] Remark**

with older boardnet layouts that are missing those data.

For details refer to chapter Network Representation in [\[7\]](#page-10-8).

[tationProps](#page-84-0).c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

[tionDataType](#page-87-0)s.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

TOSAR\_Platform/BaseTypes/uint32).

<span id="page-27-0"></span>**7.1.4.1 Basic Datatypes**

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

In the following the serialization of different parameters is specified.

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

**Note:**

The Byte Order is specified common for all parameters by [byteOrder](#page-18-1) of [SOMEIP-](#page-18-0)

<span id="page-28-1"></span>**[SWS\_SomeIpXf\_00042]** dA struct shall be serialized in order of depth-first traversal.c

Insert reserved/padding elements into the AUTOSAR data type if needed for alignment,

So if for example a struct includes a uint8 and a uint32, they are just written sequentially into the buffer. This means that there is no padding between the uint8 and the first byte of the uint32; therefore, the uint32 might not be aligned. So the system designer has to consider to add padding elements to the data type to achieve the required alignment

Warning about unaligned structs or similar shall not be done in the implementation but

Messages of legacy busses like CAN and FlexRay are usually not aligned. Warnings

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of structs. The length field of a struct describes the number of bytes of the struct. This allows for extensible

<span id="page-28-2"></span>**[SWS\_SomeIpXf\_00216]** dIf attribute [sizeOfStructLengthFields](#page-19-4) of [SOMEIP-](#page-19-0)[TransformationISignalProps](#page-19-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00216\]](#page-28-2) also applies to nested structs which means that additionally every nested struct has its own length field. Furthermore, in an array of structs where all structs have the same length, the length field is inserted in front of every struct inside

<span id="page-28-3"></span>**[SWS\_SomeIpXf\_00252]** dIf attribute [sizeOfStructLengthField](#page-92-1) of [SOMEIP-](#page-91-0)[TransformationProps](#page-91-0) is set to a value greater 0, a length field shall be inserted in front of the serialized struct for which the [SOMEIPTransformationProps](#page-91-0) is de-

[\[SWS\\_SomeIpXf\\_00252\]](#page-28-3) applies if the length fields of the struct and all nested structs contained within the root struct are configured to different values for the lengths of the

29 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

The SOME/IP transformer does not automatically insert dummy/padding elements.

since the SOME/IP implementation shall not automatically add such padding.

[TransformationDescription](#page-18-0). See chapter [7.1.2.](#page-21-2)

The transformer doesn't automatically align parameters of a struct.

only in the tool chain used to generate the implementation.

inserted in front of every serialized struct.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

fined. (See [TPS\_SYST\_02121])c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

length fields via [SOMEIPTransformationProps](#page-91-0).

can be turned off or be ignored in such cases.

structs which allow better migration of interfaces.

<span id="page-28-0"></span>**7.1.4.2 Structured Datatypes (structs)**

*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

or set it globally.

**Note:**

the array.

**Note:**

<span id="page-29-0"></span>**[SWS\_SomeIpXf\_00217]** dThe data type of the length field of the struct and all nested structs within the struct shall be the same and shall be determined by the value of [SOMEIPTransformationISignalProps](#page-19-0).[sizeOfStructLengthFields](#page-19-4) of the

<span id="page-29-3"></span>**[SWS\_SomeIpXf\_00253]** dIf [SOMEIPTransformationProps](#page-91-0).[sizeOf-](#page-92-1)[StructLengthField](#page-92-1) is present for a struct the data type for the length field of the struct shall be determined by the value of [SOMEIPTransformationProps](#page-91-0)[.](#page-92-1)

<span id="page-29-1"></span>**[SWS\_SomeIpXf\_00218]** dThe serializing SOME/IP transformer shall write the size (in bytes) of the serialized struct (without the size of the length field) into the length field of

<span id="page-29-2"></span>**[SWS\_SomeIpXf\_00219]** dIf the length is greater than the expected length of a struct (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

30 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

interpret the expected data and skip the unexpected.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

the SOME/IP transformer can use the supplied length information.

• *uint8* if [sizeOfStructLengthFields](#page-19-4) equals 1

• *uint16* if [sizeOfStructLengthFields](#page-19-4) equals 2

• *uint32* if [sizeOfStructLengthFields](#page-19-4) equals 4

• *uint8* if [sizeOfStructLengthField](#page-92-1) equals 1

• *uint16* if [sizeOfStructLengthField](#page-92-1) equals 2

• *uint32* if [sizeOfStructLengthField](#page-92-1) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00217\]](#page-29-0) applies.

serialized [ISignal](#page-83-0):

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

[sizeOfStructLengthField](#page-92-1):

the struct.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

serialization

serialization

Struct\_1

Struct\_1

uint32 a

**bers**

serialized byte stream.

float32 b[2]

Struct\_2 c Struct\_2

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

uint32 d

float32 e[2]

**Figure 7.4: Serialization of Structs without Length Fields (Example)**

Struct\_3 f

uint32 d

float32 e[2]

**Figure 7.5: Serialization of Structs with Length Fields (Example)**

<span id="page-30-0"></span>**7.1.4.3 Structured Datatypes and Arguments with Identifier and optional Mem-**

To achieve enhanced forward and backward compatibility, an additional Data ID can be added in front of struct members or method arguments. The receiver then can skip unknown members/arguments, i.e. where the Data ID is unknown. New members/arguments can be added at arbitrary positions when Data IDs are transferred in the

31 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Struct\_3 f

Please note that the content of this chapter has draft character

AUTOSAR CP R23-11

uint32 a

uint32 d

…

float32 b\_1

float32 b\_2

float32 e\_1

float32 e\_2

uint16 lf1

uint32 a

float32 b\_1

float32 b\_2

float32 e\_1

float32 e\_2

uint16 lf3

uint32 d

uint16 lf2

…

Structs are modeled in the Software Component Template using an [Implementa](#page-87-0)[tionDataType](#page-87-0) of category STRUCTURE and members are represented by [Imple](#page-88-0)[mentationDataTypeElement](#page-88-0)s. Method arguments are represented by Argument-

The assignment of Data IDs is modeled in the System Template in the context of

Moreover, the usage of Data IDs allows describing structs with optional members. To serialize data with optional members, the transformer has to know which optional members are available or not. This is stored in a bitfield which is contained inside the Im-

Whether an optional member is actually present in the struct or not, must be deter-

In addition to the Data ID, a wire type encodes the datatype of the following member.

<span id="page-31-0"></span>**[SWS\_SomeIpXf\_00267]** dThe length of a tag shall be two bytes.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

Bit 7 is the highest significant bit of a byte, bit 0 is the lowest significant bit of a byte.c

Refer to Figure [7.6](#page-31-4) for the layout of the tag.

<span id="page-31-4"></span>**Figure 7.6: SOME/IP Struct Tag Layout**

<span id="page-31-2"></span>**[SWS\_SomeIpXf\_00269]** dThe lower significant part of the Data ID of the member shall be encoded in bits 7-0 of the second byte of the tag. The higher significant part of the Data ID of the member shall be encoded in bits 3-0 of the first byte.c*[\(SRS\\_Xfrm\\_-](#page-16-0)*

Example: The Data ID of the member is 1266 (dec). Then bits 3-0 of the first byte are

32 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Byte n Byte n + 1 Byte n + 2 ...

<span id="page-31-3"></span>**[SWS\_SomeIpXf\_00270] Wire type values determening types of data** d

7 0 7 0 7/15/31 0

**Sig. Part) Data ID (Lower Sig. Part) Length Field (8/16/32 bit) Member Data ...**

[SOMEIPTransformationISignalProps](#page-19-0). Refer to [\[7\]](#page-10-8) for more details.

plementationDataType. This availabilityBitfield is realized as array of uint8.

• Data ID (Bit 3-0 of the first byte and bit 7-0 of the second byte)

DataPrototypes. Refer to [\[9\]](#page-10-10) for more details.

Data ID and wire type are encoded in a so-called tag.

<span id="page-31-1"></span>**[SWS\_SomeIpXf\_00268]** dThe tag shall consist of

• reserved (Bit 7 of the first byte)

• wire type (Bit 6-4 of the first byte)

set to 0x4. The second byte is set to 0xF2.

**Wire Type Value**

mined during runtime.

*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

**Wire Type Data ID (Higher**

**Note:**

**reserved**

*[00106\)](#page-16-0)*

 8 Bit Data Base data type 16 Bit Data Base data type 32 Bit Data Base data type 64 Bit Data Base data type

c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

[Fields](#page-19-7).c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

wire type.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

**Note:**

[isDynamicLengthFieldSize](#page-19-5)c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

regarding existence of Data IDs, refer to [\[7\]](#page-10-8).

**Note:**

stream.

4 Complex Data Type: Array, Struct, String, Union with length field of static size (configured in data definition) 5 Complex Data Type: Array, Struct, String, Union with length field size 1 byte (ignore static definition) 6 Complex Data Type: Array, Struct, String, Union with length field size 2 byte (ignore static definition) 7 Complex Data Type: Array, Struct, String, Union with length field size 4 byte (ignore static definition)

**Table 7.9: Message Types**

Wire type 4 ensures the compatibility with the current approach where the size of length fields is statically configured. This approach has the drawback that changing the size of the length field during evolution of interfaces is always incompatible. Thus, wire types 5, 6 and 7 allow to encode the size of the used length field in the transferred byte

<span id="page-32-0"></span>**[SWS\_SomeIpXf\_00271]** dIf [SOMEIPTransformationISignalProps](#page-19-0).[isDynami](#page-19-5)[cLengthFieldSize](#page-19-5) is set to false or is not defined, the transformer shall use wire type 4 for serializing complex types and shall use the fixed size length fields. The size of the length fields is defined in [SOMEIPTransformationISignalProps](#page-19-0).[sizeOfAr](#page-19-6)[rayLengthFields](#page-19-6), [sizeOfStructLengthFields](#page-19-4) and [sizeOfUnionLength-](#page-19-7)

<span id="page-32-1"></span>**[SWS\_SomeIpXf\_00272]** d[SOMEIPTransformationISignalProps](#page-19-0).[isDynami](#page-19-5)[cLengthFieldSize](#page-19-5) is set to true, the transformer shall use wire types 5,6,7 for serializing complex types and shall chose the size of the length field according to this

<span id="page-32-2"></span>**[SWS\_SomeIpXf\_00273]** dA deserializer shall always be able to handle the wire types 4, 5, 6 and 7 independent of the setting of [SOMEIPTransformationISignalProps](#page-19-0)[.](#page-19-5)

<span id="page-32-3"></span>**[SWS\_SomeIpXf\_00274]** dIf a Data ID is defined for an [ArgumentDataPrototype](#page-78-1) or [ImplementationDataTypeElement](#page-88-0) by means of [SOMEIPTransformation-](#page-19-0)[ISignalProps](#page-19-0).tlvDataId.id, a tag shall be inserted in the serialized byte stream.c

<span id="page-32-4"></span>**[SWS\_SomeIpXf\_00275]** dIf the datatype of the serialized member / argument is a basic datatype (wire types 0-3) and a Data ID is configured, the tag shall be inserted

33 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

directly in front of the member/argument. No length field shall be inserted into the

<span id="page-33-0"></span>**[SWS\_SomeIpXf\_00276]** dIf the datatype of the serialized member/argument is not a basic datatype (wire type 4-7) and a Data ID is configured, the tag shall be inserted in

<span id="page-33-1"></span>**[SWS\_SomeIpXf\_00277]** dIf the datatype of the serialized member/argument is not a basic datatype and a Data ID is configured, a length field shall always be inserted in

Rationale: The length field is required to skip unknown members/arguments during

<span id="page-33-2"></span>**[SWS\_SomeIpXf\_00278]** dThe length field shall always contain the length up to the next tag of the struct, but does not include the tag size and length field size itself.c

<span id="page-33-3"></span>**[SWS\_SomeIpXf\_00279]** dIf the member itself is of type struct, there shall be exactly

<span id="page-33-4"></span>**[SWS\_SomeIpXf\_00280]** dIf the member itself is of type dynamic length string, there

<span id="page-33-5"></span>**[SWS\_SomeIpXf\_00281]** dIf the member itself is of type fixed length string, there shall be exactly one length field corresponding to dynamic length strings.c*[\(SRS\\_Xfrm\\_-](#page-16-0)*

When serialized without tag, fixed length strings do not have a length field. For the serialization with tag, a length field is also required for fixed length strings in the same

<span id="page-33-6"></span>**[SWS\_SomeIpXf\_00282]**{DRAFT} dIf the member itself is of type dynamic length ar-

<span id="page-33-7"></span>**[SWS\_SomeIpXf\_00283]** dIf the member itself is of type fixed length array, there shall

<span id="page-33-8"></span>**[SWS\_SomeIpXf\_00284]** dIf the member itself is of type union, there shall be exactly

<span id="page-33-9"></span>**[SWS\_SomeIpXf\_00285]** dFor the serialization of extensible structs and methods the length field shall cover the size of the type field, data and padding bytes if the member

For the serialization without tags, the length field of unions does not cover the type field (see [\[SWS\\_SomeIpXf\\_00226\]](#page-48-2)). For the serialization with tags, it is required that

34 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

the complete content of the serialized union is covered by the length field.

serialized stream.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

way as for dynamic length strings.

one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

itself is of type union.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

deserialization.

*[00106\)](#page-16-0)*

**Note:**

**Note:**

*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

front of the length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

front of the member/argument.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

shall be exactly one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

ray, there shall be exactly one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

be exactly one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

<span id="page-34-0"></span>**[SWS\_SomeIpXf\_00286]** dA member of a non-extensible (standard) struct which is of type extensible struct, shall be serialized according to the requirements for extensible

<span id="page-34-1"></span>**[SWS\_SomeIpXf\_00287]** dA member of an extensible struct which is of type nonextensible (standard) struct, shall be serialized according to the requirements for stan-

<span id="page-34-2"></span>**[SWS\_SomeIpXf\_00288]** dFor the serialization of extensible structs and methods no

Rationale: When alignment greater 8 bits is used, the serializer may add padding bytes after variable length data. The padding bytes are not covered by the length field. If the receiver does not know the Data ID of the member, it also does not know that it is

<span id="page-34-3"></span>**[SWS\_SomeIpXf\_00289]** dIf the attribute [isStructWithOptionalElement](#page-87-1) of the [ImplementationDataType](#page-87-0) representing the extensible struct is set to true, the transformer shall ignore the first ImplementationDataTypeElement and shall not se-

Rationale: the first [ImplementationDataTypeElement](#page-88-0) represents the availability

<span id="page-34-4"></span>**[SWS\_SomeIpXf\_00290]** dThe transformer shall only serialize an optional member of

<span id="page-34-5"></span>**[SWS\_SomeIpXf\_00291]** dIf an optional member is available in the serialized byte stream, the transformer shall set the corresponding bit in the availability bitfield as

<span id="page-34-6"></span>**[SWS\_SomeIpXf\_00292]** dIf an optional member is not available in the serialized byte stream, the transformer shall clear the corresponding bit in the availability bitfield as

In the requirements [\[SWS\\_SomeIpXf\\_00288\]](#page-34-2), [\[SWS\\_SomeIpXf\\_00289\]](#page-34-3) and [\[SWS\\_-](#page-34-4) [SomeIpXf\\_00290\]](#page-34-4) pos is the position of the optional [ImplementationDataType-](#page-88-0)[Element](#page-88-0) among all optional [ImplementationDataTypeElement](#page-88-0)s within the [Im-](#page-87-0)

Non-optional [ImplementationDataTypeElement](#page-88-0)s do not count since they do not

35 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

availabilityBitfield[(pos/8)] = availabilityBitfield[(pos/8)] | (1<<(pos mod 8))

availabilityBitfield[(pos/8)] = availabilityBitfield[(pos/8)] & ~(1<<(pos mod 8))

a struct if the corresponding bit in the availability bitfield is set as follows:

(availabilityBitfield[(pos/8)] & (1<<(pos mod 8))) != 0

structs.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

dard structs.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

alignment shall be applied.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

rialize or deserialize it.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

bitfield which is not transferred on the wire.

[plementationDataType](#page-87-0) starting with pos = 0.

c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

follows:

follows:

**Note:**

variable length data and that there might be padding bytes.

need a bit in the availabilityBitfield. So the bit position within the availabilityBitfield is determined by the order of the optional [ImplementationDataTypeElement](#page-88-0)s.

<span id="page-35-6"></span>**[SWS\_SomeIpXf\_00295]** dIf an optional member is not available in the received serialized byte stream, the transformer shall keep the memory section occupied by this

<span id="page-35-4"></span>**[SWS\_SomeIpXf\_00293]** dIf the transformer reads an unknown Data ID (i.e. not contained in its data definition), it shall skip the unknown member/argument by using the

<span id="page-35-5"></span>**[SWS\_SomeIpXf\_00294]** dIf the transformer cannot find a required (i.e. non-optional) member defined in its data definition in the serialized byte stream, the deserialization shall be aborted with E\_SER\_MALFORMED\_MESSAGE. For examples, please refer to

<span id="page-35-2"></span>**[SWS\_SomeIpXf\_00053]** dStrings shall be encoded using Unicode and terminated

for both fixed-length and dynamic-length strings. Unused space shall be filled using

<span id="page-35-0"></span>**[SWS\_SomeIpXf\_00054]** dDifferent Unicode encoding shall be supported including UTF-8, UTF-16BE, and UTF-16LE. Since these encoding have a dynamic length of bytes per character, the maximum length in bytes is up to three times the length of characters in UTF-8 plus 1 Byte for the termination with a "\0" or two times the length of the characters in UTF-16 plus 2 Bytes for a "\0". UTF-8 character can be up to 4

<span id="page-35-3"></span>**[SWS\_SomeIpXf\_00055]** dUTF-16LE and UTF-16BE strings shall be zero terminated

36 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

. This means they shall end with (at least) two 0x00 Bytes.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

bytes and an UTF-16 character can be up to 4 bytes.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

• 1st optional ImplementationDataTypeElement (pos=0):

• 8th optional ImplementationDataTypeElement (pos=7):

• 9th optional ImplementationDataTypeElement (pos=8):

(availabilityBitfield[0] & 0x01) != 0

(availabilityBitfield[0] & 0x80) != 0

(availabilityBitfield[1] & 0x01) != 0

optional element without modification.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

information of the wire type and length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

Examples:

[\[10\]](#page-10-11).c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

"\textbackslash0"-character

"\textbackslash0"-character

"\0".c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

<span id="page-35-1"></span>**7.1.4.4 Strings**

with a

with a

<span id="page-36-2"></span>**[SWS\_SomeIpXf\_00056]** dUTF-16LE and UTF-16BE strings shall have an even

<span id="page-36-3"></span>**[SWS\_SomeIpXf\_00057]** dFor UTF-16LE and UTF-16BE strings having an odd length the last byte shall be silently removed by the receiving SOME/IP transformer.c*[\(SRS\\_-](#page-15-0)*

<span id="page-36-8"></span>**[SWS\_SomeIpXf\_00248]** dIn case of UTF-16LE and UTF-16BE strings having an odd length, after removal of the last byte, the two bytes before shall be 0x00 bytes (termi-

<span id="page-36-4"></span>**[SWS\_SomeIpXf\_00058]** dAll strings shall always start with a Byte Order Mark (BOM). The BOM shall be included in fixed-length-strings as well as dynamic-length strings.c

For the specification of BOM, see [\[11\]](#page-10-12) and [\[12\]](#page-10-13). Please note that the BOM is used in

<span id="page-36-0"></span>**[SWS\_SomeIpXf\_00239]**{OBSOLETE} dThe String specific serialization will only be triggered if an Unicode String is detected and [implementsLegacyStringSerial-](#page-19-8)

For the details of the recognition and serialization of fixed- and dynamic-length strings

<span id="page-36-5"></span>**[SWS\_SomeIpXf\_00059]** dThe receiving SOME/IP transformer implementation shall check the BOM and handle a missing BOM or a malformed BOM as an error.c*[\(SRS\\_-](#page-15-0)*

<span id="page-36-6"></span>**[SWS\_SomeIpXf\_00060]** dThe BOM shall be added by the SOME/IP sending trans-

The length of the string (this includes the "\0") in Bytes is specified in the data type

<span id="page-36-7"></span>**[SWS\_SomeIpXf\_00240] Recognition of UTF-8 Fixed Length Strings** dAn UTF-8 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-77-1) and

**–** [ApplicationPrimitiveDataType](#page-77-1).[swDataDefProps](#page-78-2).[swTextProps](#page-96-0)[.](#page-97-0) [baseType](#page-97-0) refers to a [BaseType](#page-79-2) with [baseTypeDefinition](#page-79-3).[baseType-](#page-79-4)

37 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

an [ImplementationDataType](#page-87-0) with the following pattern are used:

length.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

nation) for a string to be valid.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

[ization](#page-19-8) is false.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

see chapter [7.1.4.4.1](#page-36-1) and chapter [7.1.4.4.2.](#page-38-0)

former implementation.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

• [ApplicationPrimitiveDataType](#page-77-1)

[Encoding](#page-79-4) equal to UTF-8

• [ImplementationDataType](#page-87-0)

**–** with [category](#page-86-0) equal to STRING

<span id="page-36-1"></span>**7.1.4.4.1 Strings (fixed length)**

the serialized strings to achieve compatibility with Unicode.

*[Xfrm\\_00101\)](#page-15-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

*[Xfrm\\_00101\)](#page-15-0)*

definition.

**–** that contains exactly one [ImplementationDataTypeElement](#page-88-0) that boils

∗ [ImplementationDataTypeElement](#page-88-0).[arraySize](#page-88-1) is set to a value

<span id="page-37-1"></span>**[SWS\_SomeIpXf\_00241] Recognition of UTF-16 Fixed Length Strings** dAn UTF-16 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-77-1) and

**–** [ApplicationPrimitiveDataType](#page-77-1).[swDataDefProps](#page-78-2).[swTextProps](#page-96-0)[.](#page-97-0) [baseType](#page-97-0) refers to a [BaseType](#page-79-2) with [baseTypeDefinition](#page-79-3).[baseType-](#page-79-4)

**–** that contains exactly one [ImplementationDataTypeElement](#page-88-0) that boils

∗ [ImplementationDataTypeElement](#page-88-0).[arraySize](#page-88-1) is set to a value

<span id="page-37-0"></span>**[SWS\_SomeIpXf\_00244] Serialization of fixed length strings** dSerialization of fixed

1. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

2. Append BOM at the beginning of the output buffer in the first three (UTF-8) or two

3. Copying the string data (the number of bytes according to the string's fixed length) from the array into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between ECU and network byte order if [BaseTypeDi](#page-79-0)[rectDefinition](#page-79-0).[byteOrder](#page-79-1) and [SOMEIPTransformationDescription](#page-18-0)[.](#page-18-1)

38 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

∗ [ImplementationDataTypeElement](#page-88-0).[arraySizeSemantics](#page-88-2) is set

∗ [ImplementationDataTypeElement](#page-88-0).[arraySizeSemantics](#page-88-2) is set

down to a uint8 [ImplementationDataType](#page-87-0):

an [ImplementationDataType](#page-87-0) with the following pattern are used:

down to a uint16 [ImplementationDataType](#page-87-0):

not, a E\_SER\_GENERIC\_ERROR error shall be issued.

(UTF-16) bytes of the to be serialized array containing the string.

**–** with [category](#page-86-0) ARRAY

to [fixedSize](#page-78-3)

• [ApplicationPrimitiveDataType](#page-77-1)

**–** with [category](#page-86-0) equal to STRING

[Encoding](#page-79-4) equal to UTF-16

• [ImplementationDataType](#page-87-0)

**–** with [category](#page-86-0) ARRAY

to [fixedSize](#page-78-3)

length strings shall consist of the following steps:

[byteOrder](#page-18-1) have different values

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

<span id="page-38-2"></span>**[SWS\_SomeIpXf\_00246] Deserialization of fixed length strings** dDeserialization of

1. Check whether the string starts with a BOM. If not, a MALFORMED\_MESSAGE error

2. Check whether BOM has the same value as [SOMEIPTransformationDe](#page-18-0)[scription](#page-18-0).[byteOrder](#page-18-1). If not, a MALFORMED\_MESSAGE error shall be issued

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

6. Copy the string data (the number of bytes according to the string's fixed length) from the input buffer into the array, optionally performing a conversion between UTF-16LE and UTF-16BE between network and ECU byte order if [BaseTypeDi](#page-79-0)[rectDefinition](#page-79-0).[byteOrder](#page-79-1) and [SOMEIPTransformationDescription](#page-18-0)[.](#page-18-1)

Strings with dynamic length can be realized in an AUTOSAR system as an array with

<span id="page-38-1"></span>**[SWS\_SomeIpXf\_00242] Recognition of UTF-8 Variable Length Strings** dAn UTF-8 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-77-1) and

**–** [ApplicationPrimitiveDataType](#page-77-1).[swDataDefProps](#page-78-2).[swTextProps](#page-96-0)[.](#page-97-0) [baseType](#page-97-0) refers to a [BaseType](#page-79-2) with [baseTypeDefinition](#page-79-3).[baseType-](#page-79-4)

The [ImplementationDataType](#page-87-0) shall be defined according to [TPS\_SWCT\_- 01650] as a STRUCTURE that contains exactly two [Implementation-](#page-88-0)

**–** one [ImplementationDataTypeElement](#page-88-0) represents the Size Indicator and has the [category](#page-86-0) equal to TYPE\_REFERENCE which points to a

[DataTypeElement](#page-88-0)s and shall follow the rules defined by [constr\_1318]:

39 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

uint8, uint16 or uint32 [ImplementationDataType](#page-87-0)

an [ImplementationDataType](#page-87-0) with the following pattern are used:

fixed length strings shall consist of the following steps:

not, a MALFORMED\_MESSAGE error shall be issued

[byteOrder](#page-18-1) have different values.

dynamic length that transports the single characters.

• [ApplicationPrimitiveDataType](#page-77-1)

[Encoding](#page-79-4) equal to UTF-8

• [ImplementationDataType](#page-87-0)

**–** with [category](#page-86-0) equal to STRING

<span id="page-38-0"></span>**7.1.4.4.2 Strings (dynamic length)**

shall be issued

3. Remove the BOM

length

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

**–** one [ImplementationDataTypeElement](#page-88-0) has the [category](#page-86-0) equal to ARRAY and contains exactly one [ImplementationDataTypeElement](#page-88-0)

that boils down to a uint8 [ImplementationDataType](#page-87-0)

<span id="page-39-1"></span>**[SWS\_SomeIpXf\_00243] Recognition of UTF-16 Variable Length Strings** dAn UTF-16 Fixed Length String shall be detected if an [ApplicationPrimitive-](#page-77-1)[DataType](#page-77-1) and an [ImplementationDataType](#page-87-0) with the following pattern are used:

**–** [ApplicationPrimitiveDataType](#page-77-1).[swDataDefProps](#page-78-2).[swTextProps](#page-96-0)[.](#page-97-0) [baseType](#page-97-0) refers to a [BaseType](#page-79-2) with [baseTypeDefinition](#page-79-3).[baseType-](#page-79-4)

The [ImplementationDataType](#page-87-0) shall be defined according to [TPS\_SWCT\_- 01650] as a STRUCTURE that contains exactly two [Implementation-](#page-88-0)

**–** one [ImplementationDataTypeElement](#page-88-0) represents the Size Indicator and has the [category](#page-86-0) equal to TYPE\_REFERENCE which points to a

**–** one [ImplementationDataTypeElement](#page-88-0) has the [category](#page-86-0) equal to ARRAY and contains exactly one [ImplementationDataTypeElement](#page-88-0)

[DataTypeElement](#page-88-0)s and shall follow the rules defined by [constr\_1318]:

uint8, uint16 or uint32 [ImplementationDataType](#page-87-0)

dynamic length strings shall consist of the followign steps:

[\[SWS\\_SomeIpXf\\_CONSTR\\_00001\]](#page-12-3).

not, a E\_SER\_GENERIC\_ERROR error shall be issued.

that boils down to a uint16 [ImplementationDataType](#page-87-0)

<span id="page-39-0"></span>**[SWS\_SomeIpXf\_00245] Serialization of dynamic length strings** dSerialization of

1. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

2. Add the Length Field - The value of the length field shall be computed by multiplying the number of elements given by the size indicator with the size in bytes of each element (i.e., 1 for UTF-8 and 2 for UTF-16) increased by the size in bytes required by the BOM. The data type of the length field shall be determined from the [sizeOfStringLengthFields](#page-19-9). If the attribute [sizeOfStringLength-](#page-19-9)[Fields](#page-19-9) is not configured then the default value of 32 bit shall be used as defined by [PRS\_SOMEIP\_00094]. The value of the length field shall comply with

3. Appending BOM at the beginning, if BOM is not already available in the first 3 (UTF-8) or 2 (UTF-16) bytes of the to be serialized array containing the string. If

the BOM is already present, simply copy the BOM into the output buffer

40 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

• [ApplicationPrimitiveDataType](#page-77-1)

**–** with [category](#page-86-0) equal to STRING

[Encoding](#page-79-4) equal to UTF-16

• [ImplementationDataType](#page-87-0)

4. Copying the string data (copy the the number of bytes according to the string's size indicator and the size of bytes of each element) from the array into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between ECU and network byte order [BaseTypeDirectDefinition](#page-79-0).[byte-](#page-79-1)[Order](#page-79-1) and [SOMEIPTransformationDescription](#page-18-0).[byteOrder](#page-18-1) have differ-

<span id="page-40-2"></span>**[SWS\_SomeIpXf\_00247] Deserialization of dynamic length strings**

1. Check whether the string starts with a BOM. If not, a MALFORMED\_MESSAGE error

2. Check whether BOM has the same value as [SOMEIPTransformationDe](#page-18-0)[scription](#page-18-0).[byteOrder](#page-18-1). If not, a MALFORMED\_MESSAGE error shall be issued

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

6. Check whether the length of the received dynamic length string is less or equal than the specified maximum length of the string (ApplicationPrimitive-DataType.swTextProps.swMaxTextSize or arraySize of ImplementationDataType-Element of category ARRAY). If not, a MALFORMED\_MESSAGE error shall be

7. Copy the string data (copy the number of bytes according to the string's reduced value of the length field) from the input buffer into the array, optionally performing a conversion between (UTF-16LE) and (UTF-16BE) between ECU and bus if [BaseTypeDirectDefinition](#page-79-0).[byteOrder](#page-79-1) and [SOMEIPTransformation-](#page-18-0)

Instead of transferring application strings as SOME/IP strings with BOM and "\0" termination, strings can also be transported as plain dynamic length arrays without BOM

<span id="page-40-1"></span>**[SWS\_SomeIpXf\_00069]** dThe length of fixed length arrays is defined by the datatype

41 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

dDeserialization of dynamic length strings shall consist of the following steps:

3. Remove the BOM and reduce the value of the length field accordingly

length (according to the reduced value of the length field)

not, a MALFORMED\_MESSAGE error shall be issued

[Description](#page-18-0).[byteOrder](#page-18-1) have different values.

and "\0" termination (see chapter *Dynamic Length Arrays* of [\[13\]](#page-10-14)).

ent values

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

shall be issued

issued.

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

<span id="page-40-0"></span>**7.1.4.5 Arrays (fixed length)**

definition.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

They can be seen as repeated elements. In chapter [7.1.4.7](#page-43-1) dynamic length arrays are shown, which can be also used. Fixed length arrays are easier for use in very small devices. Dynamic length arrays might need more resources on the ECU using them.

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of arrays. The length field of an array describes the number of bytes of the array. This allows extensible arrays

<span id="page-41-0"></span>**[SWS\_SomeIpXf\_00220]** dIf attribute [sizeOfArrayLengthFields](#page-19-6) of [SOMEIP-](#page-19-0)[TransformationISignalProps](#page-19-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00220\]](#page-41-0) also applies to nested arrays which means that additionally

<span id="page-41-2"></span>**[SWS\_SomeIpXf\_00256]** dIf attribute [sizeOfArrayLengthField](#page-91-2) of [SOMEIP-](#page-91-0)[TransformationProps](#page-91-0) is set to a value greater 0, a length field shall be inserted in front of the serialized array for which the [SOMEIPTransformationProps](#page-91-0) is de-

[\[SWS\\_SomeIpXf\\_00256\]](#page-41-2) applies if the length fields of the array and all nested arrays contained are configured to different values for the lengths of the length fields

<span id="page-41-3"></span>**[SWS\_SomeIpXf\_00257]** dIf [SOMEIPTransformationProps](#page-91-0).[sizeOfAr](#page-91-2)[rayLengthField](#page-91-2) is present for a static size array the data type for the length field of the array shall be determined by the value of [SOMEIPTransformation-](#page-91-0)

<span id="page-41-1"></span>**[SWS\_SomeIpXf\_00221]** dThe data type of the length field for an array shall be determined by the value of [SOMEIPTransformationISignalProps](#page-19-0).[sizeOfAr-](#page-19-6)

42 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

which allow better migration of interfaces.

**Note:**

**Note:**

inserted in front of every serialized array.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

every nested fixed-size array has its own length field.

fined. (See [TPS\_SYST\_02121])c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

• *uint8* if [sizeOfArrayLengthField](#page-91-2) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-91-2) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-91-2) equals 4

• *uint8* if [sizeOfArrayLengthFields](#page-19-6) equals 1

• *uint16* if [sizeOfArrayLengthFields](#page-19-6) equals 2

• *uint32* if [sizeOfArrayLengthFields](#page-19-6) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00221\]](#page-41-1) applies.

[rayLengthFields](#page-19-6) of the serialized [ISignal](#page-83-0):

via SOMEIPTransformationProps

[Props](#page-91-0).[sizeOfArrayLengthField](#page-91-2):

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

**…**

<span id="page-42-2"></span>**[SWS\_SomeIpXf\_00222]** dThe serializing SOME/IP transformer shall write the size (in bytes) of the serialized array (without the size of the length field) into the length field of

<span id="page-42-3"></span>**[SWS\_SomeIpXf\_00223]** dIf the length is greater than the expected length of an array (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

The one-dimensional arrays with fixed length n carry exactly n elements of the same

<span id="page-42-0"></span>**[SWS\_SomeIpXf\_00070]** dA one-dimensional array with fixed length shall be serial-

Element\_1 Element\_2 Element\_3 Element\_n

<span id="page-42-4"></span>n \* e

**Figure 7.7: One-dimensional array (fixed length)**

<span id="page-42-1"></span>**[SWS\_SomeIpXf\_00072]** dThe serialization of multidimensional arrays shall happen in row-major order(in-memory layout of multidimensional arrays in the C programming

43 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

interpret the expected data and skip the unexpected.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

the SOME/IP transformer can use the supplied length information.

ized by concatenating the array elements in order.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

the array.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

**7.1.4.5.1 One-dimensional**

Static Array a[n]

element size e [byte]

**7.1.4.5.2 Multidimensional**

language)c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

type. The layout is shown in Figure [7.7.](#page-42-4)

**…**

Element\_1 Element\_2 Element\_n

n \* ( m \* e )

**Figure 7.8: Multidimensional array (fixed length)**

Optional Elements can be encoded as array with 0 to 1 elements. For the serialization

Variable size arrays are implemented in AUTOSAR as structs with two members

• a size indicator which is an integer and holds the number of valid elements in the

In SOME/IP variable size arrays are implemented in a similar manner. Only the size

In AUTOSAR also so called "old-world" variable-size array data types exist which don't have a size indicator. These are not supported by data transformation in general and hence also not supported by the SOME/IP transformer. For details, refer to [constr\_- 1387] ([\[7,](#page-10-8) System Template]), [TPS\_SWCT\_01644], [TPS\_SWCT\_01645] and [TPS\_-

<span id="page-43-2"></span>**[SWS\_SomeIpXf\_00076]** dA variable size array embedded in a structure which also contains a size indicator shall be serialized as the concatenation of the following ele-

44 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• the array which contains the valid elements of the variable size array

• a length indicator which is an integer and holds the length (in bytes) of the follow-

Static Array a[n][m]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

m \* e

E1,m

Consult AUTOSAR SWS RTE chapter 5.3.4.4 for Arrays.

<span id="page-43-0"></span>**7.1.4.6 Optional Parameters / Optional Elements**

of arrays with dynamic length see Chapter [7.1.4.7.](#page-43-1)

<span id="page-43-1"></span>**7.1.4.7 Dynamic Length Arrays / Variable Size Arrays**

e

array

SWCT\_01642].

ments:

• the array with variable size

ing variable size array

indicator is replaced by a length indicator.

• the length indicator which holds the length (in bytes) of the following variable size

• the data type of the length field shall be determined as specified in

• the array shall be serialized like a static size array but does only contain the valid elements. The number of elements to serializer shall be taken from the size

<span id="page-44-0"></span>**[SWS\_SomeIpXf\_00234]** dA variable size array is represented in AUTOSAR by an [ImplementationDataType](#page-87-0) with the category STRUCTURE and two sub-elements (namely *payload* and *size indicator*). The data type of the length fields for the SOME/IP message for an variable size array shall be determined from the [sizeOfAr](#page-19-6)[rayLengthFields](#page-19-6). If the attribute [sizeOfArrayLengthFields](#page-19-6) is not configured then the default value of 32 bit shall be used as defined by [PRS\_SOMEIP\_00945].

In case of nested variable size arrays, AUTOSAR allows to use profiles to specify size indicators which apply to more than one variable size array nested within the same [ImplementationDataType](#page-87-0). Depending on the specific profile ([dynamicArray-](#page-87-2)[SizeProfile](#page-87-2)), the data type of the of the length fields inside the SOME/IP message

The data type of the SOME/IP length field shall be determined from the single [sizeOfArrayLengthFields](#page-19-6). If the attribute [sizeOfArrayLengthFields](#page-19-6) is not configured then the default value of 32 bit shall be used as defined by [PRS\_-

All data type of the SOME/IP length fields shall be determined from the single [sizeOfArrayLengthFields](#page-19-6). If the attribute [sizeOfArrayLengthFields](#page-19-6) is not configured then the default value of 32 bit shall be used as defined by [PRS\_-

The data type of all SOME/IP length fields for all dimensions (nesting level) shall be determined from the single [sizeOfArrayLengthFields](#page-19-6). If the attribute [sizeOfArrayLengthFields](#page-19-6) is not configured then the default value of 32 bit

The data type of all SOME/IP length fields for all variable size arrays shall be determined from the single [sizeOfArrayLengthFields](#page-19-6). If the attribute [sizeO-](#page-19-6)

45 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

shall be used as defined by [PRS\_SOMEIP\_00945].

• the array which contains the valid elements of the variable size array

array

indicator.

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

shall be determined differently:

SOMEIP\_00945].

SOMEIP\_00945].

• VSA\_RECTANGULAR

• VSA\_FULLY\_FLEXIBLE

• VSA\_LINEAR

• VSA\_SQUARE

[\[SWS\\_SomeIpXf\\_00234\]](#page-44-0)

where

**…**

Element\_2 Element\_3 Element\_n

Element\_a[2][j…k\_2]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

L\_2 **…**

L\_2 [byte]

E1,k\_2

[fArrayLengthFields](#page-19-6) is not configured then the default value of 32 bit shall be

This means only the first m elements of the variable size array are serialized where m is

The layout of dynamic arrays is shown in [7.9](#page-45-1) and Figure [7.10](#page-45-2) where L\_1 and L\_2

**Figure 7.9: One-dimensional array (dynamic length) (Example)**

In the one-dimensional array one length field is used, which carries the size in bytes of

<span id="page-45-0"></span>**[SWS\_SomeIpXf\_00235]** dIf the value of [dynamicArraySizeProfile](#page-77-2) equals VSA\_LINEAR, the value of the length field of the serialized variable size array shall be calculated based on the value of the size indicator of the AUTOSAR data type.c

The number of static length elements can be easily calculated by dividing the array

In the case of dynamical length elements the number of elements cannot be calculated

E1,k\_1

**Figure 7.10: Multidimensional array (dynamic length) (Example)**

In case of multidimensional variable size arrays, each variable size array needs to have its own length field, independent of the way how the variable size array is de[s](#page-77-2)igned in the AUTOSAR data type (i.e. independent from the value of [dynamicAr-](#page-77-2)

46 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

n [byte]

<span id="page-45-2"></span>L\_1 [byte]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

n [byte]

used as defined by [PRS\_SOMEIP\_00945].

c*[\(SRS\\_Xfrm\\_00101,](#page-15-0) [SRS\\_Xfrm\\_00008\)](#page-14-1)*

Element\_1

<span id="page-45-1"></span>element size e

the value of the size indicator.

the valid elements in the array.

*[\(SRS\\_Xfrm\\_00101,](#page-15-0) [SRS\\_Xfrm\\_00008\)](#page-14-1)*

length n by the Byte size of an element.

L\_1

but the elements must be parsed sequentially.

Element\_a[1][j…k\_1]

denote the length in bytes.

Length n

8,16 or 32 bit

Length n

8,16 or 32 bit

[raySizeProfile](#page-77-2)) as specified in [\[SWS\\_SomeIpXf\\_00234\]](#page-44-0). Hence it is supported to have different length columns and different length rows in the same dimension. See

<span id="page-46-0"></span>**[SWS\_SomeIpXf\_00236]** dIf the value of [dynamicArraySizeProfile](#page-77-2) of a multidimensional variable size array equals VSA\_SQUARE, the value of all length fields of the nested serialized variable size arrays that belong to this multi-dimensional variable size arrays shall be calculated based on the value of the single size indicator of the

In case of VSA\_SQUARE, the AUTOSAR data type only has one size indicator. The value of this size indicator will be used as base for the calculation for the value of all

<span id="page-46-1"></span>**[SWS\_SomeIpXf\_00237]** dIf the value of [dynamicArraySizeProfile](#page-77-2) of a multidimensional variable size array equals VSA\_RECTANGULAR, the values of all length fields of the nested serialized variable size arrays of the same nesting level (i.e. the same dimension) that belong to this multi-dimensional variable size array shall be calculated based on the values of the size indicators of the AUTOSAR data type for this

In case of VSA\_RECTANGULAR, the AUTOSAR data type has exactly one size indicator for each dimension of the the multi-dimensional variable size array. For all variable size arrays in one dimension, the value of the according size indicator of this dimension will be used as base for the calculation of the values of all length fields of this dimension.

<span id="page-46-2"></span>**[SWS\_SomeIpXf\_00238]** dIf the value of [dynamicArraySizeProfile](#page-77-2) of a multidimensional variable size array equals VSA\_FULLY\_FLEXIBLE, the values of all length fields of the nested serialized variable size arrays that belong to this multi-dimensional variable size arrays shall be calculated based on the value of the size indicator of the corresponding variable size array that is contained in the AUTOSAR data type.c*[\(SRS\\_-](#page-15-0)*

In case of VSA\_FULLY\_FLEXIBLE, in the AUTOSAR data type the outer variable size array and each nested variable size arrays has its own size indicator. For the calculation of the values of the length fields both of the outer and all nested variable size arrays the according values of the size indicators of the AUTOSAR data type will be used as

The RTE provides a buffer where serialization result will be written into by the SOME/IP transformer which is large enough to keep the length field and a fully filled dynamic

<span id="page-46-3"></span>**[SWS\_SomeIpXf\_00309] Maximum number of array elements** dThe maximum number of variable size array elements shall be defined by the [Implementa](#page-88-0)[tionDataTypeElement](#page-88-0).[arraySize](#page-88-1) attribute of the respective [Implementation-](#page-88-0)[DataTypeElement](#page-88-0) depending on the [ImplementationDataType](#page-87-0).[dynamicAr](#page-87-2)[raySizeProfile](#page-87-2) (see [constr\_1318], [constr\_1319], [constr\_1320], and [constr\_-

47 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

AUTOSAR data type.c*[\(SRS\\_Xfrm\\_00101,](#page-15-0) [SRS\\_Xfrm\\_00008\)](#page-14-1)*

length fields of such a multi-dimensional variable size array.

respective nesting level.c*[\(SRS\\_Xfrm\\_00101,](#page-15-0) [SRS\\_Xfrm\\_00008\)](#page-14-1)*

k\_1 and k\_2 in Figure [7.10.](#page-45-2)

*[Xfrm\\_00101,](#page-15-0) [SRS\\_Xfrm\\_00008\)](#page-14-1)*

1321]).c*[\(SRS\\_Xfrm\\_00101,](#page-15-0) [SRS\\_Xfrm\\_00008\)](#page-14-1)*

base.

array.

<span id="page-47-0"></span>**[SWS\_SomeIpXf\_00300]** dBitfields shall be transported as-is based on the underlying [SwBaseType](#page-93-0) uint8/uint16/uint32/uint64 according to [\[SWS\\_SomeIpXf\\_00036\]](#page-27-1). No further modification or interpretation shall be done by the SOME/IP transformer.c*()*

A union (also called variant) is a parameter that can contain different types of elements. For example, if one defines a union of type uint8 and type uint16, the union shall carry

The union serialization will only be triggered if the pattern defined in

<span id="page-47-4"></span>**[SWS\_SomeIpXf\_00249]** dA union shall be detected if an [Implementation-](#page-87-0)[DataType](#page-87-0) with the following pattern (named wrapped union data type) is used: [Im](#page-87-0)[plementationDataType](#page-87-0) with category STRUCTURE that contains exactly two [Im-](#page-88-0)

• memberSelector: [ImplementationDataTypeElement](#page-88-0) which represents the type field that boils down to a uint8, uint16 or uint32 [Implementation-](#page-87-0)

• payload: [ImplementationDataTypeElement](#page-88-0) of category UNION which rep-

When using different types of elements the alignment of subsequent parameters may

**Table 7.10: Default serialization layout of unions**

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of unions. The length

This allows the deserializer to quickly calculate the position where the data after the union begin in the serialized data stream. This gets necessary if the union contains data which are larger than expected, for example if a struct was extended with appended new members and only the first "old" members are deserialized by the

48 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-47-3"></span>**[SWS\_SomeIpXf\_00088] Default serialization layout of unions in SOME/IP** d

Element including padding [sizeof(padding) = length - sizeof(element)]

field of a union describes the number of bytes in the union.

<span id="page-47-1"></span>**7.1.4.8 Bitfield**

<span id="page-47-2"></span>**7.1.4.9 Union / Variant**

an element of uint8 or uint16.

[DataType](#page-87-0)

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

Length field (optional)

Type field

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

SOME/IP transformer.

[\[SWS\\_SomeIpXf\\_00249\]](#page-47-4) applies.

[plementationDataTypeElement](#page-88-0)s:

resents the actual union

be distorted. To resolve this, padding might be needed.

<span id="page-48-0"></span>**[SWS\_SomeIpXf\_00224]** dIf attribute [sizeOfUnionLengthFields](#page-19-7) of [SOMEIP-](#page-19-0)[TransformationISignalProps](#page-19-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00224\]](#page-48-0) also applies to nested unions which means that additionally

<span id="page-48-3"></span>**[SWS\_SomeIpXf\_00254]** dIf attribute [sizeOfUnionLengthField](#page-92-2) of [SOMEIP-](#page-91-0)[TransformationProps](#page-91-0) is set to a value greater 0, a length field shall be inserted in front of the serialized union for which the [SOMEIPTransformationProps](#page-91-0) is de-

[\[SWS\\_SomeIpXf\\_00254\]](#page-48-3) applies if the length fields of the union and all nested unions contained within the root union are configured to different values for the lengths of the

<span id="page-48-1"></span>**[SWS\_SomeIpXf\_00225]** dThe data type of the length field of the union and all nested unions within the union shall be determined by the value of [SOMEIPTransforma](#page-19-0)[tionISignalProps](#page-19-0).[sizeOfUnionLengthFields](#page-19-7) of the serialized [ISignal](#page-83-0):

<span id="page-48-4"></span>**[SWS\_SomeIpXf\_00258]** dIf [SOMEIPTransformationProps](#page-91-0).[sizeOfUnion-](#page-92-2)[LengthField](#page-92-2) is present for a union the data type of the length field for the union shall be determined by the value of [SOMEIPTransformationProps](#page-91-0).[sizeOfU-](#page-92-2)

<span id="page-48-2"></span>**[SWS\_SomeIpXf\_00226]** dThe serializing SOME/IP transformer shall write the size (in bytes) of the serialized union (including padding bytes but without the size of the length field and type field) into the length field of the union. This requirement does not apply

49 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

for the serialization of extensible structs and methods.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

inserted in front of every serialized union.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

every nested union has its own length field.

fined. (See [TPS\_SYST\_02121]).c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

length fields via [SOMEIPTransformationProps](#page-91-0).

• *uint8* if [sizeOfUnionLengthFields](#page-19-7) equals 1

• *uint16* if [sizeOfUnionLengthFields](#page-19-7) equals 2

• *uint32* if [sizeOfUnionLengthFields](#page-19-7) equals 4

• *uint8* if [sizeOfUnionLengthFields](#page-19-7) equals 1

• *uint16* if [sizeOfUnionLengthFields](#page-19-7) equals 2

• *uint32* if [sizeOfUnionLengthFields](#page-19-7) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00225\]](#page-48-1) applies.

**Note:**

**Note:**

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

[nionLengthField](#page-92-2):

c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

See also chapter [7.1.4.3.](#page-30-0)

**Note:**

<span id="page-49-2"></span>**[SWS\_SomeIpXf\_00227]** dIf the length is greater than the expected length of a union (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

<span id="page-49-3"></span>**[SWS\_SomeIpXf\_00250]** dThe data type of the type field of the union shall be determined from the [ImplementationDataType](#page-87-0) of the first [Implementation-](#page-88-0)[DataTypeElement](#page-88-0) (memberSelector) in the wrapped union data type defined in

<span id="page-49-0"></span>**[SWS\_SomeIpXf\_00098]** dPossible values of the type field are defined by the data type specification of the union. The types are encoded as in the data type in ascending order starting with 1. The 0 is reserved for the NULL type - i.e. an empty union.c

<span id="page-49-4"></span>**[SWS\_SomeIpXf\_00251]** dThe value of the type field shall be set to the value defined by the first [ImplementationDataTypeElement](#page-88-0) (memberSelector) in the wrapped

<span id="page-49-1"></span>**[SWS\_SomeIpXf\_00099]** dThe element is serialized depending on the type in the type field. This also defines the length of the data. All bytes behind the data that are covered by the length, are padding. The deserializer shall skip the padding bytes by calculating the required number according to the formula given in [\[SWS\\_SomeIpXf\\_00088\]](#page-47-3).c

By using a struct in the data type definition, different padding layouts can be achieved.

In this example a length of the length field is specified as 32 bits. The union shall support a uint8 and a uint16 as elements. Both are padded to the 32 bit boundary

uint8 Padding 0x00 Padding 0x00 Padding 0x00

50 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

union data type defined in [\[SWS\\_SomeIpXf\\_00249\]](#page-47-4).c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

**7.1.4.9.1 Example: Union of uint8/uint16 both padded to 32 bit**

interpret the expected data and skip the unexpected.c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

the SOME/IP transformer can use the supplied length information.

The length of the type field shall be 32, 16, 8 or 0 bits.

The type field describes the type of the element.

[\[SWS\\_SomeIpXf\\_00249\]](#page-47-4).c*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-15-0)*

(length=4 Bytes).

Type = 1

A uint8 will be serialized like this:

A uint16 will be serialized like this:

Length = 4 Bytes

Type = 2

Length = 4 Bytes

uint16 Padding 0x00 Padding 0x00

This chapter describes the protocol of SOME/IP for Client/Server and Sender/Receiver

<span id="page-50-2"></span>**[SWS\_SomeIpXf\_00106]** dFor the SOME/IP request message, the SOME/IP trans-

• Optionally set the Request ID to a unique number (shall be unique for client only)

• Set the Interface Version. If [interfaceVersion](#page-19-3) of [SOMEIPTransforma](#page-19-0)[tionISignalProps](#page-19-0) is set, this shall be used. Otherwise [interfaceVersion](#page-18-2)

<span id="page-50-3"></span>**[SWS\_SomeIpXf\_00120]** dTo construct the payload of a request message all [argu](#page-80-1)[ment](#page-80-1)s of the [ClientServerOperation](#page-80-2) which have [direction](#page-78-4) IN or INOUT shall be serialized according to the order of the [ArgumentDataPrototype](#page-78-1)s within the

**Figure 7.11: Example for serialization of a Client/Server Request**

51 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

SOME/IP Header

Payload

argument1

argumentN

…

former on the client-ECU has to do the following for payload and header:

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4)

of [SOMEIPTransformationDescription](#page-18-0) shall be used.

• Set the Message Type to Request (i.e. 0x00)

[ClientServerOperation](#page-80-2).c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

SomeIpXf\_<XfId> (

\*bufferLength, IN/INOUT argument1,

\*transactionHandle,

<span id="page-50-4"></span>IN/INOUT argumentN

This can be seen graphically in Figure [7.11.](#page-50-4)

\*buffer,

…,

)

<span id="page-50-0"></span>**7.2 Protocol specification**

<span id="page-50-1"></span>**7.2.1 Client/Server Communication**

• Set the Return Code to 0x00

c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

• Construct the payload

communication.

<span id="page-51-0"></span>**[SWS\_SomeIpXf\_00200]** dIf [csErrorReaction](#page-98-2) of [TransformationISignal-](#page-98-1)[Props](#page-98-1) is set to autonomous and the returnValue parameter handed over from RTE is greater or equal to 0x80, the SOME/IP transformer for a response of a client/server communication shall generate an error message according to [\[SWS\\_SomeIpXf\\_00201\]](#page-51-3). If [csErrorReaction](#page-98-2) of [TransformationISignal-](#page-98-1)[Props](#page-98-1) is set to autonomous and the returnValue parameter handed over from RTE is lesser than 0x80,the SOME/IP transformer shall generate a normal response accord-

<span id="page-51-1"></span>**[SWS\_SomeIpXf\_00107]** dThe SOME/IP transformer on the server-ECU builds its header for the server response based on the header of the client's request and does in

• If the [ClientServerOperation](#page-80-2) has at least one [possibleError](#page-81-1) defined, place the return value of the executed [ClientServerOperation](#page-80-2) into the Return Code field and add 0x1F to adapt the number ranges in case the original

<span id="page-51-2"></span>**[SWS\_SomeIpXf\_00121]** dTo construct the payload of a response message all [argu](#page-80-1)[ment](#page-80-1)s of the [ClientServerOperation](#page-80-2) which have [direction](#page-78-4) INOUT or OUT shall

The [ArgumentDataPrototype](#page-78-1)s with a direction of INOUT or OUT shall be serialized according to the order of the [ArgumentDataPrototype](#page-78-1)s within the [ClientServer-](#page-80-2)

**Figure 7.12: Example for serialization of a Client/Server Response**

<span id="page-51-3"></span>**[SWS\_SomeIpXf\_00201]** dThe SOME/IP transformer on the server-ECU builds its header for an autonomous error response based on the header of the client's request

52 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

SOME/IP Header

Payload

argument1

argumentN

…

ing to [\[SWS\\_SomeIpXf\\_00107\]](#page-51-1).c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

• Set the Message Type to RESPONSE (i.e. 0x80)

return value was different from 0x00.

addition:

• Construct the payload

**Note:** See also chapter [7.1.3.5.](#page-24-1)

be serialized in the following order:

[Operation](#page-80-2).c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

…,

)

and does in addition:

This can be seen graphically in Figure [7.12.](#page-51-4)

\*buffer,

SomeIpXf\_<XfId> (

\*bufferLength, returnValue,

\*transactionHandle,

INOUT/OUT argument1,

<span id="page-51-4"></span>INOUT/OUT argumentN

c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

• Construct no payload (the payload shall be empty)

(calculation: adaptedReturnV alue = returnV alue − 0x80)

• Place the adaptedReturnValue into the Return Code field.

• Adapt the return value by subtracting 0x80 from the parameter returnValue

This leads to an output of the SOME/IP transformer which is exactly as long as the

Error messages can only be sent as a response for client/server requests, not for

<span id="page-52-4"></span>**[SWS\_SomeIpXf\_00202]** dA SOME/IP transformer on the server-ECU that builds an autonomous error response shall return with a return value equal to E\_OK (See

If the SOME/IP transformer would return with a return code different from E\_OK this would issue a hard error that prevents the RTE from sending the autonomous error

Session Handling ID counter is used to set the correct Request ID in the SOME/IP header in case of Sender/Receiver communication where session handling is acti-

<span id="page-52-1"></span>**[SWS\_SomeIpXf\_00212]** dOne Session Handling ID counter (16 Bit) has to be maintained per transformer function for Sender/Receiver communication if the transmission

<span id="page-52-2"></span>**[SWS\_SomeIpXf\_00213]** dAll Session Handling ID counters shall be initialized with

<span id="page-52-3"></span>**[SWS\_SomeIpXf\_00108]** dThe SOME/IP transformer on the sender side of transformed Sender/Receiver communication shall construct header and payload in the fol-

**–** to 0x00 if the transmission path does not include SomeIpTp

**–** the current value of the Session Handling ID counter otherwise

53 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• Set the Message Type to RESPONSE (i.e. 0x80)

Sender/Receiver communication or error messages.

[\[SWS\\_SomeIpXf\\_00141\]](#page-63-0)).c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

<span id="page-52-0"></span>**7.2.2 Sender/Receiver Communication**

path includes SomeIpTp.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

0x0001.c*[\(SRS\\_Xfrm\\_00008\)](#page-14-1)*

• Construct the payload

• Set the Request ID

c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

SOME/IP header.

**Note:**

response.

vated.

lowing way:

**Note:** See also chapter [7.1.3.5.](#page-24-1)

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4)

of [SOMEIPTransformationDescription](#page-18-0) shall be used.

[sageType](#page-19-2) is set to notification

[sageType](#page-19-2) is set to requestNoReturn

[tionISignalProps](#page-19-0):

• Set the Return Code to 0x00

<span id="page-53-0"></span>**7.2.3 External Trigger Events**

• Set the Request ID

nication to ignore session IDs on receiver side.

SOME/IP as fire-and-forget methods without arguments

c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

*[00102\)](#page-15-1)*

needed.

• Set the Interface Version. If [interfaceVersion](#page-19-3) of [SOMEIPTransforma](#page-19-0)[tionISignalProps](#page-19-0) is set, this shall be used. Otherwise [interfaceVersion](#page-18-2)

• Set the Message Type according to [messageType](#page-19-2) of [SOMEIPTransforma-](#page-19-0)

**–** NOTIFICATION (0x02) shall be used in the header if attribute [mes-](#page-19-2)

**–** REQUEST\_NO\_RETURN (0x01) shall be used in the header if attribute [mes-](#page-19-2)

In [\[SWS\\_SomeIpXf\\_00108\]](#page-52-3) it is specified when session handling is considered for messages which are sent. The SOME/IP transformer never checks the session ID on receiver side because the default behaviour of SOME/IP is for sender/receiver commu-

<span id="page-53-1"></span>**[SWS\_SomeIpXf\_00176]** dThe payload of a message for Sender/Receiver communication shall consists of the serialized data element that is transported.c*[\(SRS\\_Xfrm\\_-](#page-15-1)*

Error handling and return codes have to be implemented by the application when

External trigger events are used to trigger RPCs without any IN, INOUT or OUT arguments or to represent a special kind of an event without any parameters that is transmitted from a server to one or more client(s) and at which occurrence the Service Consumer shall react in a particular manner. External trigger events are realized by

<span id="page-53-2"></span>**[SWS\_SomeIpXf\_00204]** dThe SOME/IP transformer on the trigger source side of

transformed external trigger events shall construct header in the following way:

**–** to 0x00 if the transmission path does not include SomeIpTp

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4)

**–** the current value of the Session Handling ID counter otherwise

54 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• Set the Interface Version. If [interfaceVersion](#page-19-3) of [SOMEIPTransforma](#page-19-0)[tionISignalProps](#page-19-0) is set, this shall be used. Otherwise [interfaceVersion](#page-18-2)

<span id="page-54-5"></span>**[SWS\_SomeIpXf\_00205]** dThe payload of a message for external trigger event com-

Error handling and return codes have to be implemented by the application when

The error handling will be done solely in the application. SOME/IP only transports the

Two different mechanisms for error transportation are supported: Return Code and

<span id="page-54-2"></span>**[SWS\_SomeIpXf\_00111]** dThe SOME/IP transformer shall use the Return Code error

Exceptions are specified in SOME/IP but not yet supported by this version of the

This can be used to handle all different application errors that might occur in the server. In addition, problems with the communication medium or intermediate components (e.g. switches) may occur, which have to be handled e.g. by means of reliable trans-

All messages have a return code field to carry the return code. However, only responses (Message Types 0x80 and 0x81) use this field to carry a return code to the request (Message Type 0x00) they answer. All other messages set this field to 0x00 (see Chapter [7.1.3.4\)](#page-24-0). For more detailed errors the layout of the Error Message (Message Type 0x81) can carry specific fields for error handling, e.g. an Exception String.

<span id="page-54-3"></span>**[SWS\_SomeIpXf\_00112]** dThe Error Handling via Return Code shall be based on the

<span id="page-54-4"></span>**[SWS\_SomeIpXf\_00113]** dThe Return Codes shall only be used for Client/Server

55 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

of [SOMEIPTransformationDescription](#page-18-0) shall be used.

• Set the Message Type to REQUEST\_NO\_RETURN (i.e. 0x01)

• Set the Return Code to 0x00

munication shall be empty.c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

handling.c*[\(SRS\\_Xfrm\\_00102,](#page-15-1) [SRS\\_Xfrm\\_00103\)](#page-15-2)*

Error Messages are sent instead of Response Messages.

c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

<span id="page-54-0"></span>**7.2.4 Error Handling**

SOME/IP transformer.

<span id="page-54-1"></span>**7.2.4.1 Return Code**

Std\_ReturnType.c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

communicationc*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

needed.

errors.

port.

Error Message

System running the service is not reachable (inter-

Deserialization error, so that payload cannot be de-

An unexpected message type was received (e.g. REQUEST\_NO\_RETURN for a method defined as

will be specified in future versions of this document.

[ClientServerOperation](#page-80-2)s. These errors are the application errors specified by the [ClientServer-](#page-80-0)

As the range of [ApplicationError](#page-77-3)s of the [ClientServerInterface](#page-80-0) is 0x01-0x3F, the value of an [ApplicationError](#page-77-3) has to be adapted for transport over SOME/IP by adding 0x1F.

Version of SOME/IP protocol not supported

<span id="page-55-1"></span>**[SWS\_SomeIpXf\_00170]** dIn case of Client/Server communication the Return Code shall transport the [ApplicationError](#page-77-3)s of the executed [ClientServerOperation](#page-80-2)

This means: If a SOME/IP error occurred, this error is contained in the Return Code. If no SOME/IP error occurred, the Return Code contains the error (or success) code of

If an error occurs in case of client/server communication the server can be configured to create an autonomous error reaction which will be sent back to the client. In that response, the SOME/IP header fields RequestId and Interface Version shall

This is realized by [\[SWS\\_SomeIpXf\\_00201\]](#page-51-3) which fills the header fields accordingly: RequestId is handed over from RTE and InterfaceVersion is consistent to the request as the configuration of the SOME/IP transformer only allows the same inter-

0x04 SOMEIPXF\_E\_NOT\_READY Service ID and Method ID are known. Application

0x06 SOMEIPXF\_E\_TIMEOUT A timeout occurred (internal error code only).

not running.

serialized.

REQUEST.)

RESERVED Reserved for generic SOME/IP errors. These errors

[Interface](#page-80-0).

- Specific [ApplicationError](#page-77-3)s of

**Table 7.11: Return Codes**

56 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

nal error code only).

Interface version mismatch

if no SOME/IP error occurred.c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

be equal to the values in the header of the request message.

**ID Name Description** 0x00 E\_OK No error occurred

0x01 E\_NOT\_OK An unspecified error occurred

0x0b E\_E2E Not further specified E2E error

the executed server runnable.

faceVersion for request and response.

0x05 SOMEIPXF\_E\_NOT\_ REACHABLE

0x07 SOMEIPXF\_E\_WRONG\_ PROTOCOL\_ VERSION

0x08 SOMEIPXF\_E\_WRONG\_ INTERFACE\_ VERSION

MALFORMED\_MESSAGE

WRONG\_MESSAGE\_TYPE

0x09 SOMEIPXF\_E\_

0x0a SOMEIPXF\_E\_

0x0c - 0x1f

0x20 - 0x5e

<span id="page-55-0"></span>**[SWS\_SomeIpXf\_00115] Return Codes** d

**Error: SOMEIPXF\_E\_TIMEOUT**

Response Received

/Send Response

c*[\(SRS\\_Xfrm\\_00102\)](#page-15-1)*

tics exist:

Client

Server

<span id="page-56-0"></span>**7.2.4.2 Communication Errors and Handling of Communication Errors**

• Maybe — the message might reach the communication partner

both messages (i.e. call and response or error).

modules. Further error handling is left to the application.

signal SOMEIPXF\_E\_TIMEOUT to the client application.

/Send Request

Request Received

When considering the transport of Client/Server messages different reliability seman-

• At least once — the message reaches the communication partner at least once

• Exactly once — the message reaches the communication partner exactly once

When using these terms in regard to client/server communication the term applies to

While different implementations may implement different approaches, SOME/IP transformer currently achieves "maybe" reliability when using the UDP binding and "exactly once" reliability when using the TCP binding by a suitable configuration of the Ethernet

For "maybe" reliability, only a single timeout is needed, when using client/server communication in combination with UDP as transport protocol. Figure [7.13](#page-56-1) shows the state machines for "maybe" reliability. The client's SOME/IP implementation has to wait for the response for a specified timeout. If the timeout occurs SOME/IP shall

Response Timeout

**WaitingForResponse**

<span id="page-56-1"></span>**processing**

**Figure 7.13: State Machines for Reliability "Maybe"**

57 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

**Error: SOMEIPXF\_E\_TIMEOUT**

Response Received

/Send Response

For "exactly once" reliability the TCP binding may be used, since TCP was defined to

Additional mechanisms to reach higher reliability may be implemented in the application or in a SOME/IP implementation. Keep in mind that the communication does not have to implement these features. Chapter [7.2.4.2.1](#page-57-0) describes such optional reliability

The application can easily implement "at least once" reliability by using idempotent operations (i.e. operation that can be executed multiple times without side effects) and using a simple timeout mechanism. Figure [7.14](#page-57-1) shows the state machines for "at least once" reliability using implicit acknowledgements. When the client sends out the request it starts a timer with the timeout specified for the specific method. If no response is received before the timer expires (round transition at the top), the client will retry the operation. A Typical number of retries would be 2, so that 3 requests are

The number of retries, the timeout values, and the timeout behavior (constant or expo-

TimeoutCounter == n, (No Response received)

**WaitingForResponse**

No Response Received /TimeoutCounter++

**processing**

**Figure 7.14: State Machines for Reliability "At least once" (idempotent operations)**

58 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

allow for reliable communication.

<span id="page-57-0"></span>**7.2.4.2.1 Application based Error Handling**

nential back off) are outside of the SOME/IP specification.

mechanisms.

sent.

Client

Server

<span id="page-57-1"></span>Request Received

/Send Request, set TimeoutCounter = 0

Section [7.3](#page-58-0) "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-58-6"></span>**[SWS\_SomeIPxf\_00184] Definiton of development errors in module SomeIpXf** d

SOMEIPXF\_E\_UNINIT 0x01

SOMEIPXF\_E\_INIT\_FAILED 0x02

*Type of error Related error code Error value*

API service called with wrong parameter SOMEIPXF\_E\_PARAM 0x03 API service called with invalid pointer SOMEIPXF\_E\_PARAM\_POINTER 0x04

All Extended Production Errors valid for SOME/IP Transformer are specified in [\[3,](#page-10-4)

59 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-58-0"></span>**7.3 Error Classification**

[\[14,](#page-10-15) SWS BSW General] modules.

the respective subsections below.

Error code if any other API service, except Get VersionInfo is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

c*[\(SRS\\_BSW\\_00337\)](#page-14-2)*

<span id="page-58-2"></span>**7.3.2 Runtime Errors**

<span id="page-58-3"></span>**7.3.3 Transient Faults**

There are no transient faults.

<span id="page-58-4"></span>**7.3.4 Production Errors**

There are no production errors.

ASWS Transformer General].

<span id="page-58-5"></span>**7.3.5 Extended Production Errors**

There are no runtime errors

Init

selected

<span id="page-58-1"></span>**7.3.1 Development Errors**

There are no imported types from other modules beyond those specified in [\[3,](#page-10-4) ASWS

In the Module Interlink Headers file which is imported by the SOME/IP Transformer, all [ImplementationDataType](#page-87-0)s known to the RTE are included. Using this mechanism, the SOME/IP Transformer knows all data types of data which shall be transformed.

<span id="page-59-4"></span>**[SWS\_SomeIpXf\_00183] Definition of datatype SomeIpXf\_ConfigType** d

*Description* This is the type of the data structure containing the initialization data for the transformer.

The SOME/IP transformer provides the specific interfaces generally required by [\[3,](#page-10-4)

**[SWS\_SomeIpXf\_00150]** dThe SOME/IP Transformer shall only provide functions for transformers where the [TransformationTechnology](#page-98-0) is referenced as the first reference in the list of ordered references transformer from a [DataTransformation](#page-82-0)

That means, only the first transformer in a transformer chain can be a SOME/IP Transformer because serializer transformer are in general only allowed to be the first trans-

60 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-59-0"></span>**8 API specification**

<span id="page-59-1"></span>**8.1 Imported types**

<span id="page-59-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* SomeIpXf.h

<span id="page-59-3"></span>**8.3 Function definitions**

ASWS Transformer General].

former in a chain.

*Elements*

*Name* SomeIpXf\_ConfigType

c*[\(SRS\\_BSW\\_00404,](#page-14-3) [SRS\\_BSW\\_00441\)](#page-14-4)*

to a [TransformationTechnology](#page-98-0).c*()*

<span id="page-59-5"></span>implementation specific *Type* –

*Comment* –

Transformer General].

<span id="page-60-0"></span>**8.3.1 SomeIpXf\_ExtractProtocolHeaderFields**

*Service Name* SomeIpXf\_ExtractProtocolHeaderFields

)

**HeaderFields** d

*Parameters (in)*

*Parameters (out)*

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* SomeIpXf.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-60-4"></span>**[SWS\_SomeIpXf\_91001] Definition of API function SomeIpXf\_ExtractProtocol**

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer.

<span id="page-60-7"></span>messageType Canonical representation of the message type (extracted from the transformers protocol header).

<span id="page-60-8"></span>messageResult Canonical representation of the message result type (extracted from the transformers protocol header).

the message result. - At the time being, this is limited to the types used for C/S communication

E\_NOT\_OK: An error occurred during parsing of the SOME/IP protocol header (e.g., incorrect protocol version or insufficient buffer length (bufferLength smaller than minimal SOME/IPheader

*Syntax* Std\_ReturnType SomeIpXf\_ExtractProtocolHeaderFields ( const uint8\* buffer, uint32 bufferLength,

> <span id="page-60-5"></span>Std\_MessageTypeType\* messageType, Std\_MessageResultType\* messageResult

<span id="page-60-6"></span>bufferLength Length of the buffer

*Return value* Std\_ReturnType E\_OK: Relevant protocol header fields have been extracted

(i.e., REQUEST and RESPONSE and OK and ERROR).

successfully.

length)) *Description* Function to extract the relevant SOME/IP protocol header fields of the message and the type of

<span id="page-60-1"></span>**[SWS\_SomeIpXf\_00296]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-60-5)[Fields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall extract the type of a message and the type of the message result from the SOME/IP protocol header and provide this information in a canonical representation via its output arguments.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

<span id="page-60-2"></span>**[SWS\_SomeIpXf\_00297]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-60-5)[Fields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall check whether the provided [bufferLength](#page-60-6) is larger or equal than the size of the protocol header processed by the SOME/IP transformer (i.e., 8 bytes). – If this is not the case, E\_NOT\_OK shall be returned. Neither [messageType](#page-60-7) nor [messageResult](#page-60-8) shall be modified in this case.c

<span id="page-60-3"></span>**[SWS\_SomeIpXf\_00298]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-60-5)[Fields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall check whether the value of the Protocol Version field (see [PRS\_SOMEIP\_00052]) is equal to the value defined by [PRS\_SOMEIP\_00051]. – If this is not the case, E\_NOT\_OK shall be returned. Nei-

61 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

ther [messageType](#page-60-7) nor [messageResult](#page-60-8) shall be modified in this case.c*[\(SRS\\_Xfrm\\_-](#page-14-5)*

<span id="page-61-2"></span>**[SWS\_SomeIpXf\_00299]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-60-5)[Fields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall check whether the value of the Message Type field (see [PRS\_SOMEIP\_00055]) is equal REQUEST, RESPONSE, or ERROR. – If this is not the case, E\_NOT\_OK shall be returned. Neither [messageType](#page-60-7)

<span id="page-61-3"></span>**[SWS\_SomeIpXf\_00301]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-60-5)[Fields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall return E\_OK in all other cases.c

<span id="page-61-4"></span>**[SWS\_SomeIpXf\_00302]** dThe function [SomeIpXf\\_ExtractProtocolHead](#page-60-5)[erFields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall set [messageType](#page-60-7) to STD\_MESSAGETYPE\_REQUEST in case the value of the Message Type field (see

<span id="page-61-0"></span>**[SWS\_SomeIpXf\_00303]** dThe function [SomeIpXf\\_ExtractProtocolHead](#page-60-5)[erFields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall set [messageType](#page-60-7) to STD\_MESSAGETYPE\_RESPONSE in case the value of the Message Type field

<span id="page-61-5"></span>**[SWS\_SomeIpXf\_00304]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-60-5)[Fields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall set [messageResult](#page-60-8) to STD\_MESSAGERESULT\_ERROR in case the value of the Message Type field (see [PRS\_SOMEIP\_00055]) is equal to ERROR or if the value of the Return Code field

<span id="page-61-6"></span>**[SWS\_SomeIpXf\_00305]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-60-5)[Fields](#page-60-5) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-60-4) shall set [messageResult](#page-60-8) to STD\_MESSAGERESULT\_OK otherwise (i.e., in case the value of the Message Type field (see [PRS\_SOMEIP\_00055]) is different from ERROR and if the value of the Return

<span id="page-61-7"></span>**[SWS\_SomeIpXf\_00138] Definition of API function SomeIpXf\_<transformerId>** d

5

62 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

(see [PRS\_SOMEIP\_00055]) is equal RESULT or ERROR.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

(see [PRS\_SOMEIP\_00058]) is different from 0.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

Code field (see [PRS\_SOMEIP\_00058]) is 0.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

<span id="page-61-1"></span>**8.3.2 SomeIpXf\_<transformerId>**

*Service Name* SomeIpXf\_<transformerId>

)

*Service ID [hex]* 0x03

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* uint8 SomeIpXf\_<transformerId> (

uint8\* buffer, uint32\* bufferLength, <paramtype> dataElement

nor [messageResult](#page-60-8) shall be modified in this case.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

[PRS\_SOMEIP\_00055]) is equal REQUEST.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

*[00002\)](#page-14-5)*

*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

4

*Description* This function transforms a Sender/Receiver communication using the serialization of SOME/IP.

<span id="page-62-0"></span>**[SWS\_SomeIpXf\_00228]** dIn function SomeIpXf\_<transformerId> defined in

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[15,](#page-10-16) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[14,](#page-10-15) SWS BSW General] (see [SWS\_-

• type shall be the data type of the data element after all data conversion activities

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-61-7) exists for each transformed

**[SWS\_SomeIpXf\_00139]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-61-7) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-82-0) to a [TransformationTech](#page-98-0)[nology](#page-98-0) if the [DataTransformation](#page-82-0) is referenced by an [ISignal](#page-83-0) in the role [data-](#page-83-1)[Transformation](#page-83-1) where the [ISignal](#page-83-0) references a [SystemSignal](#page-97-1) which is refer-

**[SWS\_SomeIpXf\_00140]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-61-7) shall serialize primitive or complex data elements of Sender/Receiver communication into a linear byte array representation using the

<span id="page-62-1"></span>**[SWS\_SomeIpXf\_00214]** dAfter serialization of the data, the function SomeIpXf\_<transformerId> specified in [[\[SWS\\_SomeIpXf\\_00138\]](#page-61-7) shall increment the Session Handling ID counter assigned to <transformerId> if transmission

63 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

bufferLength Used length of the buffer

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

It takes the data element as input and outputs a uint8 array containing the serialized data. The length of the serialized data shall be calculated by the transformer during runtime and returned in the OUT-parameter bufferLength. It may be smaller than the maximum buffer size

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

*Parameters (in)* dataElement Data element which shall be transformed

*Return value* uint8 0x00 (E\_OK): Serialization successful

used by the RTE for buffer allocation.

[SWS\_Xfrm\_00062] ([\[3,](#page-10-4) ASWS Transformer General])

enced by [SenderReceiverToSignalMapping](#page-92-3).c*()*

Sender/Receiver communication which uses the SOME/IP serialization.

*Parameters (inout)* None

*Available via* SomeIpXf.h

[\[SWS\\_SomeIpXf\\_00138\]](#page-61-7)

BSW\_00186]).

of the RTE

SOME/IP serialization.c*()*

path includes SomeIpTp.c*()*

*Parameters (out)*

c*()*

c*()*

<span id="page-63-2"></span>**[SWS\_SomeIpXf\_00215]** dWhen the Session Handling ID counter assigned to <transformerId> is 0xFFFF and gets incremented, it shall roll-over to 0x0001 (in-

<span id="page-63-0"></span>**[SWS\_SomeIpXf\_00141] Definition of API function SomeIpXf\_<transformerId>** d

const Rte\_Cs\_TransactionHandleType\* TransactionHandle,

requests.

defined or

TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

returnValue Return value from server side for transmission to the calling

sequenceCounter) needed to differentiate between multiple

client. This argument is only available for serializers of the

• the ClientServerOperation has at least one PossibleError

response of a Client/Server communication if

• autonomous error reaction is activated data\_1 Client/Server operation argument which shall be transformed (in

data\_n Client/Server operation argument which shall be transformed (in

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

takes the operation arguments and optionally the return value as input and outputs a uint8 array

The length of the serialized data shall be calculated by the transformer during runtime and returned in the OUT-parameter bufferLength. It may be smaller than the maximum buffer size

the same order as in the corresponding interface)

the same order as in the corresponding interface)

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

stead of 0x0000) if transmission path includes SomeIpTp.c*()*

uint8\* buffer, uint32\* bufferLength,

... ...

*Return value* uint8 0x00 (E\_OK): Serialization successful

used by the RTE for buffer allocation.

containing the serialized data.

bufferLength Used length of the buffer

*Description* This function transforms a Client/Server communication using the serialization of SOME/IP. It

<span id="page-63-1"></span>**[SWS\_SomeIpXf\_00229]** dIn function SomeIpXf\_<transformerId> defined in

64 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[15,](#page-10-16) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[14,](#page-10-15) SWS BSW General] (see [SWS\_-

[Std\_ReturnType returnValue], <paramtype> data\_1, ... <paramtype> data\_n

*Service Name* SomeIpXf\_<transformerId>

)

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* SomeIpXf.h

[\[SWS\\_SomeIpXf\\_00141\]](#page-63-0)

BSW\_00186]).

*Parameters (out)*

c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* uint8 SomeIpXf\_<transformerId> (

• type shall be the data type of the data element after all data conversion activities

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-63-0) exists for the server and each client of each transformed Client/Server communication which uses the SOME/IP serializa-

On the client it serializes the request of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *IN* and *INOUT* arguments of the

On the server it serializes the response of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *INOUT* and *OUT* arguments of the [ClientServerOperation](#page-80-2). The argument returnValue exists here if at least one PossibleError is defined for the [ClientServerOperation](#page-80-2) because the return

<span id="page-64-1"></span>**[SWS\_SomeIpXf\_00142]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-63-0) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-82-0) to a [TransformationTech](#page-98-0)[nology](#page-98-0) if the [DataTransformation](#page-82-0) is referenced by an [ISignal](#page-83-0) in the role [dataTransformation](#page-83-1) where the [ISignal](#page-83-0) references a [SystemSignal](#page-97-1) which is referenced by [ClientServerToSignalMapping](#page-81-2) in the [callSignal](#page-81-3) or [re-](#page-81-4)

Due to [\[SWS\\_SomeIpXf\\_00142\]](#page-64-1), the API of [\[SWS\\_SomeIpXf\\_00141\]](#page-63-0) exists both on

[\_<symbolSuffix>] specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-63-0) shall serialize all primitive or complex operation arguments and the return value (if executed on server side) of Client/Server communication into a linear byte array representation using the SOME/IP

[\_<symbolSuffix>] specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-63-0) shall ignore all arguments data\_1, ..., data\_n if the return code is greater or equal to 0x80 because

65 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

**[SWS\_SomeIpXf\_00143]** dThe function SomeIpXf\_<transformerId>

<span id="page-64-0"></span>**[SWS\_SomeIpXf\_00203]** dThe function SomeIpXf\_<transformerId>

they are not filled with meaningful values.c*[\(SRS\\_Xfrm\\_00105\)](#page-15-3)*

[SWS\_Xfrm\_00062] ([\[3,](#page-10-4) ASWS Transformer General]).

It exists on both the Client and the Server but the arguments are different.

[ClientServerOperation](#page-80-2). The argument returnValue doesn't exist.

code of the operation has to be transmitted.

of the RTE

c*()*

tion.

[turnSignal](#page-81-4).c*()*

client and server.

serialization.c*()*

<span id="page-65-0"></span>**[SWS\_SomeIpXf\_00206] Definition of API function SomeIpXf\_<transformerId>** d

bufferLength Used length of the buffer

*Description* This function transforms an external trigger event using the serialization of SOME/IP. It takes

**[SWS\_SomeIpXf\_00230]** dIn function SomeIpXf\_<transformerId> defined in

This function specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-65-0) exists on the trigger source side for

<span id="page-65-1"></span>**[SWS\_SomeIpXf\_00207]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-65-0) shall exist for the first referenced [TransformationTech](#page-98-0)[nology](#page-98-0) in the ordered [transformerChain](#page-82-1) of a [DataTransformation](#page-82-0) if the [DataTransformation](#page-82-0) is referenced by an [ISignal](#page-83-0) in the role [dataTransfor](#page-83-1)[mation](#page-83-1) where the [ISignal](#page-83-0) references a [SystemSignal](#page-97-1) which is referenced by a

<span id="page-65-2"></span>**[SWS\_SomeIpXf\_00208]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-65-0) shall serialize an external trigger event into a linear byte array

As an external trigger event consists of an [ISignal](#page-83-0) with length equal to zero, the

66 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

each transformed external trigger event which uses SOME/IP transformation.

• transformerId shall be the name pattern for the transformer specified in

*Return value* uint8 0x00 (E\_OK): Serialization successful

trigger as input and outputs a uint8 array.

used by the RTE for buffer allocation.

[SWS\_Xfrm\_00062] ([\[3,](#page-10-4) ASWS Transformer General]).

representation using the SOME/IP serialization.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

serialized SOME/IP message only contains a header but no payload.

[TriggerToSignalMapping](#page-99-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

*Service Name* SomeIpXf\_<transformerId>

)

*Service ID [hex]* 0x03

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* SomeIpXf.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

c*()*

[\[SWS\\_SomeIpXf\\_00206\]](#page-65-0)

*Syntax* uint8 SomeIpXf\_<transformerId> (

uint8\* buffer, uint32\* bufferLength

<span id="page-66-0"></span>**8.3.3 SomeIpXf\_Inv\_<transformerId>**

*Service Name* SomeIpXf\_Inv\_<transformerId>

)

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* SomeIpXf.h

in [\[SWS\\_SomeIpXf\\_00144\]](#page-66-1)

ties of the RTE

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 SomeIpXf\_Inv\_<transformerId> (

const uint8\* buffer, uint32 bufferLength, <type>\* dataElement

**Id>** d

<span id="page-66-1"></span>**[SWS\_SomeIpXf\_00144] Definition of API function SomeIpXf\_Inv\_<transformer**

buffer Buffer allocated by the RTE, where the still serialized data are

contains the deserialized data element

of serialized data is not supported.

SOME/IP. It takes the uint8 array containing the serialized data as input and outputs the original

type was not expected.

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred 0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't match the sending transformer. 0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface version

0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is not able to produce an output. 0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The received message

stored by the Rte

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Deserialization successful

*Parameters (out)* dataElement Data element which is the result of the transformation and

*Description* This function deserializes a Sender/Receiver communication using the deserialization of

**[SWS\_SomeIpXf\_00231]** dIn function SomeIpXf\_Inv\_<transformerId> defined

• type shall be the data type of the data element before all data conversion activi-

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-66-1) exists for each transformed

**[SWS\_SomeIpXf\_00146]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-66-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-82-0) to a [Transformation-](#page-98-0)[Technology](#page-98-0) if the [DataTransformation](#page-82-0) is referenced by an [ISignal](#page-83-0) in the role

67 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

data element which will be passed to the RTE.

[SWS\_Xfrm\_00062] ([\[3,](#page-10-4) ASWS Transformer General]).

Sender/Receiver communication which uses the SOME/IP serialization.

[dataTransformation](#page-83-1) where the [ISignal](#page-83-0) references a [SystemSignal](#page-97-1) which is

**[SWS\_SomeIpXf\_00147]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-66-1) shall deserialize a linear byte array to primitive or complex data elements of Sender/Receiver communication using the SOME/IP dese-

<span id="page-67-0"></span>**[SWS\_SomeIpXf\_00264]** dIf SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-66-1) is called with buffer equal to NULL\_PTR and buffer-Length equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_-](#page-14-6)*

<span id="page-67-1"></span>**[SWS\_SomeIpXf\_00145] Definition of API function SomeIpXf\_Inv\_<transformer**

Rte\_Cs\_TransactionHandleType\* TransactionHandle,

buffer Buffer allocated by the RTE, where the still serialized data are

TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

returnValue Return value from server side for transmission to the calling

sequenceCounter) needed to differentiate between multiple

client. This argument is only available for serializers of the

• the ClientServerOperation has at least one PossibleError

response of a Client/Server communication if

• autonomous error reaction is activated

the same order as in the corresponding interface)

data Client/Server operation argument which shall be transformed (in

stored by the Rte

requests.

defined or

5

68 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

referenced by [SenderReceiverToSignalMapping](#page-92-3).c*()*

rialization.c*()*

**Id>** d

*[00001,](#page-14-6) [SRS\\_Xfrm\\_00004\)](#page-14-7)*

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* SomeIpXf\_Inv\_<transformerId>

)

*Syntax* uint8 SomeIpXf\_Inv\_<transformerId> (

const uint8\* buffer, uint32 bufferLength,

[<paramtype> data]

[Std\_ReturnType\* returnValue],

bufferLength Used length of the buffer

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred 0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't match the sending transformer. 0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface version

0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is not able to produce an output. 0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The received message

of serialized data is not supported.

It takes the uint8 array containing the serialized data as input and outputs the return value of the server runnable and the operation arguments which have to be passed from the server to

type was not expected.

4

*Description* This function deserializes a Client/Server communication using the deserialization of SOME/IP.

<span id="page-68-1"></span>**[SWS\_SomeIpXf\_00232]** dIn function SomeIpXf\_Inv\_<transformerId> defined

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[15,](#page-10-16) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[14,](#page-10-15) SWS BSW General] (see [SWS\_-

• type shall be the data type of the data element before all data conversion activi-

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1) exists for the server and each client of each transformed Client/Server communication which uses the SOME/IP serializa-

On the server it deserializes the request of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *IN* and *INOUT* arguments of the

On the client it deserializes the response of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *INOUT* and *OUT* arguments of the [ClientServerOperation](#page-80-2). The argument returnValue exists here if at least one PossibleError is defined for the [ClientServerOperation](#page-80-2) because the return

The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1) shall exist for the first reference in the list of ordered

69 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

[SWS\_Xfrm\_00062] ([\[3,](#page-10-4) ASWS Transformer General]).

It exists on both the Client and the Server but the arguments are different.

[ClientServerOperation](#page-80-2). The argument returnValue doesn't exist.

code of the operation has to be transmitted

<span id="page-68-0"></span>**[SWS\_SomeIpXf\_00148]** d

*Return value* uint8 0x00 (E\_OK): Deserialization successful

the client.

*Available via* SomeIpXf.h

in [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1)

BSW\_00186]).

ties of the RTE

c*()*

c*()*

tion.

references transformer from a [DataTransformation](#page-82-0) to a [Transformation-](#page-98-0)[Technology](#page-98-0) if the [DataTransformation](#page-82-0) is referenced by an [ISignal](#page-83-0) in the role [dataTransformation](#page-83-1) where the [ISignal](#page-83-0) references a [SystemSignal](#page-97-1) which is referenced by [ClientServerToSignalMapping](#page-81-2) in the [callSignal](#page-81-3) or

Due to [\[SWS\\_SomeIpXf\\_00148\]](#page-68-0), the API of [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1) exists both on

**[SWS\_SomeIpXf\_00149]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1) shall deserialize a linear byte array which contains primitive or complex operation arguments and the return value (if executed on client

<span id="page-69-0"></span>**[SWS\_SomeIpXf\_00265]** dIf SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1) is called with buffer equal to NULL\_PTR and buffer-Length equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_-](#page-14-6)*

<span id="page-69-1"></span>**[SWS\_SomeIpXf\_00209] Definition of API function SomeIpXf\_Inv\_<transformer**

buffer Buffer allocated by the RTE, where the still serialized data are

of serialized data is not supported.

type was not expected.

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred 0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't match the sending transformer. 0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface version

0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is not able to produce an output. 0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The received message

stored by the Rte

bufferLength Used length of the buffer

*Description* This function deserializes an external trigger event using the deserialization of SOME/IP.

**[SWS\_SomeIpXf\_00233]** dIn function SomeIpXf\_Inv\_<transformerId> defined

70 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

*Return value* uint8 0x00 (E\_OK): Deserialization successful

side) of Client/Server communication using the SOME/IP deserialization.c*()*

[returnSignal](#page-81-4).c*()*

client and server.

*[00001,](#page-14-6) [SRS\\_Xfrm\\_00004\)](#page-14-7)*

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* SomeIpXf.h

in [\[SWS\\_SomeIpXf\\_00209\]](#page-69-1)

c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* SomeIpXf\_Inv\_<transformerId>

)

*Syntax* uint8 SomeIpXf\_Inv\_<transformerId> (

const uint8\* buffer, uint32 bufferLength

**Id>** d

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-69-1) exists on the trigger sink side for

<span id="page-70-3"></span>**[SWS\_SomeIpXf\_00210]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-69-1) shall exist for the first referenced [Transformation-](#page-98-0)[Technology](#page-98-0) in the ordered [transformerChain](#page-82-1) of a [DataTransformation](#page-82-0) if the [DataTransformation](#page-82-0) is referenced by an [ISignal](#page-83-0) in the role [dataTransfor](#page-83-1)[mation](#page-83-1) where the [ISignal](#page-83-0) references a [SystemSignal](#page-97-1) which is referenced by a

<span id="page-70-4"></span>**[SWS\_SomeIpXf\_00211]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-69-1) shall deserialize a linear byte array to an external

<span id="page-70-2"></span>**[SWS\_SomeIpXf\_00266]** dIf SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-69-1) is called with buffer equal to NULL\_PTR and buffer-Length equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_-](#page-14-6)*

As an external trigger event consists of an [ISignal](#page-83-0) with length = 64 Bit, the serialized

each transformed external trigger event which uses SOME/IP transformation.

[SWS\_Xfrm\_00062] ([\[3,](#page-10-4) ASWS Transformer General]).

trigger event using the SOME/IP deserialization.c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

<span id="page-70-1"></span>**[SWS\_SomeIpXf\_00181] Definition of API function SomeIpXf\_Init** d

[const SomeIpXf\\_ConfigType\\*](#page-59-5) config

*Parameters (in)* config Pointer to the transformer's configuration data.

71 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

*Description* This service initializes the transformer for the further processing.

SOME/IP message only contains a header but no payload.

[TriggerToSignalMapping](#page-99-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-14-5)*

*[00001,](#page-14-6) [SRS\\_Xfrm\\_00004\)](#page-14-7)*

<span id="page-70-0"></span>**8.3.4 SomeIpXf\_Init**

*Service Name* SomeIpXf\_Init

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* SomeIpXf.h

c*[\(SRS\\_BSW\\_00407,](#page-14-8) [SRS\\_BSW\\_00411\)](#page-14-9)*

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void SomeIpXf\_Init (

)

c*()*

<span id="page-71-0"></span>**8.3.5 SomeIpXf\_DeInit**

*Service ID [hex]* 0x02

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SomeIpXf.h

*Service Name* SomeIpXf\_DeInit

*Syntax* void SomeIpXf\_DeInit (

void )

*Description* This service deinitializes the transformer.

c*[\(SRS\\_BSW\\_00407,](#page-14-8) [SRS\\_BSW\\_00411\)](#page-14-9)*

<span id="page-71-1"></span>**8.3.6 SomeIpXf\_GetVersionInfo**

*Service ID [hex]* 0x00

*Return value* None

*Available via* SomeIpXf.h

<span id="page-71-2"></span>**8.4 Callback notifications**

There are no callback notifications.

c*[\(SRS\\_BSW\\_00407,](#page-14-8) [SRS\\_BSW\\_00411\)](#page-14-9)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* SomeIpXf\_GetVersionInfo

)

*Syntax* void SomeIpXf\_GetVersionInfo (

<span id="page-71-4"></span>**[SWS\_SomeIpXf\_00182] Definition of API function SomeIpXf\_DeInit** d

<span id="page-71-3"></span>**[SWS\_SomeIpXf\_00180] Definition of API function SomeIpXf\_GetVersionInfo** d

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

72 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Std\_VersionInfoType\* VersionInfo

*Description* This service returns the version information of the called transformer module.

<span id="page-72-0"></span>**8.5 Scheduled functions**

<span id="page-72-1"></span>**8.6 Expected interfaces**

There are no expected interfaces.

SOME/IP Transformer has no scheduled functions

73 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-73-0"></span>**9 Sequence diagrams**

There are no sequence diagrams applicable to SOME/IP Transformer.

74 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-74-0"></span>**10 Configuration specification**

EcuC shall be set to SomeIpXf.c*[\(SRS\\_BSW\\_00159\)](#page-14-10)*

EcuC defined in [\[3,](#page-10-4) ASWS Transformer General] shall be used.

There is no module specific configuration available to the SOME/IP Transformer. The

<span id="page-74-1"></span>**[SWS\_SomeIpXf\_00185]** dThe [apiServicePrefix](#page-82-2) of the SOME/IP transformer's

75 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-75-0"></span>**A History of Requirements**

**AUTOSAR Release R22-11**

<span id="page-75-2"></span>**A.1.1 Added Specification Items in R22-11**

<span id="page-75-3"></span>**A.1.2 Changed Specification Items in R22-11**

<span id="page-75-4"></span>**A.1.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-75-6"></span>**A.2.1 Added Specification Items in R23-11**

as hyperlinks in the document.

none

[SomeIpXf\\_91001\]](#page-60-4)

SomeIpXf\_00134]

[\[SWS\\_SomeIpXf\\_00309\]](#page-46-3)

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-75-1"></span>**A.1 Requirement History of this Document According to**

[\[SWS\\_SomeIPxf\\_00184\]](#page-58-6) [\[SWS\\_SomeIpXf\\_00054\]](#page-35-0) [\[SWS\\_SomeIpXf\\_00138\]](#page-61-7) [\[SWS\\_-](#page-63-0) [SomeIpXf\\_00141\]](#page-63-0) [\[SWS\\_SomeIpXf\\_00144\]](#page-66-1) [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1) [\[SWS\\_-](#page-21-4) [SomeIpXf\\_00152\]](#page-21-4) [\[SWS\\_SomeIpXf\\_00180\]](#page-71-3) [\[SWS\\_SomeIpXf\\_00181\]](#page-70-1) [\[SWS\\_-](#page-71-4) [SomeIpXf\\_00182\]](#page-71-4) [\[SWS\\_SomeIpXf\\_00183\]](#page-59-4) [\[SWS\\_SomeIpXf\\_00200\]](#page-51-0) [\[SWS\\_-](#page-65-0) [SomeIpXf\\_00206\]](#page-65-0) [\[SWS\\_SomeIpXf\\_00209\]](#page-69-1) [\[SWS\\_SomeIpXf\\_00228\]](#page-62-0) [\[SWS\\_-](#page-63-1) [SomeIpXf\\_00229\]](#page-63-1) [\[SWS\\_SomeIpXf\\_00232\]](#page-68-1) [\[SWS\\_SomeIpXf\\_00239\]](#page-36-0) [\[SWS\\_-](#page-37-0) [SomeIpXf\\_00244\]](#page-37-0) [\[SWS\\_SomeIpXf\\_00300\]](#page-47-0) [\[SWS\\_SomeIpXf\\_00303\]](#page-61-0) [\[SWS\\_-](#page-60-4)

[SWS\_SomeIpXf\_00001] [SWS\_SomeIpXf\_00002] [SWS\_SomeIpXf\_00005] [SWS\_- SomeIpXf\_00006] [SWS\_SomeIpXf\_00007] [SWS\_SomeIpXf\_00009] [SWS\_- SomeIpXf\_00010] [SWS\_SomeIpXf\_00011] [SWS\_SomeIpXf\_00130] [SWS\_- SomeIpXf\_00131] [SWS\_SomeIpXf\_00132] [SWS\_SomeIpXf\_00133] [SWS\_-

<span id="page-75-5"></span>**A.2 Requirement History of this Document According to**

76 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-76-0"></span>**A.2.2 Changed Specification Items in R23-11**

[SomeIpXf\\_00215\]](#page-63-2) [\[SWS\\_SomeIpXf\\_00270\]](#page-31-3)

<span id="page-76-2"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-76-3"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-76-4"></span>**A.2.6 Deleted Constraints in R23-11**

none

<span id="page-76-1"></span>**A.2.3 Deleted Specification Items in R23-11**

[SWS\_SomeIpXf\_00013] [SWS\_SomeIpXf\_00136]

[\[SWS\\_SomeIpXf\\_CONSTR\\_00001\]](#page-12-3) [\[SWS\\_SomeIpXf\\_CONSTR\\_00002\]](#page-12-4)

[SWS\_SomeIpXf\_CONSTR\_0001] [SWS\_SomeIpXf\_CONSTR\_0002]

77 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

[\[SWS\\_SomeIpXf\\_00024\]](#page-22-2) [\[SWS\\_SomeIpXf\\_00031\]](#page-24-2) [\[SWS\\_SomeIpXf\\_00036\]](#page-27-1) [\[SWS\\_-](#page-47-3) [SomeIpXf\\_00088\]](#page-47-3) [\[SWS\\_SomeIpXf\\_00108\]](#page-52-3) [\[SWS\\_SomeIpXf\\_00115\]](#page-55-0) [\[SWS\\_-](#page-25-5) [SomeIpXf\\_00168\]](#page-25-5) [\[SWS\\_SomeIpXf\\_00172\]](#page-21-5) [\[SWS\\_SomeIpXf\\_00183\]](#page-59-4) [\[SWS\\_-](#page-53-2) [SomeIpXf\\_00204\]](#page-53-2) [\[SWS\\_SomeIpXf\\_00212\]](#page-52-1) [\[SWS\\_SomeIpXf\\_00214\]](#page-62-1) [\[SWS\\_-](#page-63-2)

<span id="page-77-0"></span>**B Referenced Meta Classes**

*Class* **ApplicationArrayDataType**

*Aggregated by* ARPackage.element

element ApplicationArray

*Class* **ApplicationError**

Element

*Aggregated by* [ClientServerInterface.](#page-80-0)[possibleError](#page-80-3)

*Class* **ApplicationPrimitiveDataType**

*Referrable*

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* An application data type which is an array, each element is of the same application data type.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *ApplicationDataType*, *AtpBlueprint*, *Atp*

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-78-0)*, *CollectableElement*, *[Identifiable](#page-85-1)*, *Multilanguage*

<span id="page-77-2"></span>String 0..1 attr Specifies the profile which the array will follow if it is a

<span id="page-77-3"></span>**Table B.1: ApplicationArrayDataType**

*Note* This is a user-defined error that is associated with an element of an AUTOSAR interface. It is specific for the particular functionality or service provided by the AUTOSAR software component.

errorCode Integer 0..1 attr The RTE generator is forced to assign this value to the

<span id="page-77-1"></span>**Table B.2: ApplicationError**

*Base ARElement*, *ARObject*, *ApplicationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table B.3: ApplicationPrimitiveDataType**

78 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

*[AutosarDataType](#page-78-0)*, *CollectableElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *PackageableElement*,

variable size array.

an interpolation routine.

0..1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

corresponding error symbol. Note that for error codes certain ranges are predefined (see RTE specification).

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base ARObject*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

0..1 attr This attribute specifies the direction of the argument

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

prototype.

*Class* **ArgumentDataPrototype**

<span id="page-78-4"></span>direction ArgumentDirection Enum

serverArgument ImplPolicy

*Referrable*, *Referrable*

ServerArgumentImpl PolicyEnum

*Enumeration* **ArraySizeSemanticsEnum**

*Class AutosarDataType* (abstract)

*Aggregated by* ARPackage.element

<span id="page-78-2"></span>swDataDef Props

*Literal Description*

is to be interpreted.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-78-1"></span>owned by a particular ClientServerOperation.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

*Referrable*, *PackageableElement*, *Referrable*

*Subclasses AbstractImplementationDataType*, *ApplicationDataType*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Aggregated by AtpClassifier*.atpFeature, [ClientServerOperation](#page-80-2)[.argument](#page-80-1) *Attribute Type Mult. Kind Note*

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *[DataPrototype](#page-81-0)*, *[Identifiable](#page-85-1)*, *Multilanguage*

<span id="page-78-5"></span>**Table B.4: ArgumentDataPrototype**

*Note* This type controls how the information about the number of elements in an ApplicationArrayDataType

[ImplementationDataTypeElement](#page-88-0)[.arraySizeSemantics,](#page-88-2) [SwTextProps.](#page-97-2)[arraySizeSemantics](#page-97-3)

run-time. The value of arraySize represents the maximum number of elements in the array.

*Aggregated by* ApplicationArrayElement.arraySizeSemantics, DiagnosticDataElement.arraySizeSemantics,

<span id="page-78-3"></span>fixedSize This means that the ApplicationArrayDataType will always have a fixed number of elements.

variableSize This implies that the actual number of elements in the ApplicationArrayDataType might vary at

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-85-1)*, *Multilanguage*

<span id="page-78-0"></span>**Table B.5: ArraySizeSemanticsEnum**

[SwDataDefProps](#page-93-1) 0..1 aggr The properties of this AutosarDataType.

**Table B.6: AutosarDataType**

79 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

*Class BaseType* (abstract)

*Subclasses* [SwBaseType](#page-93-0) *Aggregated by* ARPackage.element

<span id="page-79-3"></span>baseType Definition

<span id="page-79-4"></span>baseType Encoding

native Declaration

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by [BaseType](#page-79-2)*[.baseTypeDefinition](#page-79-3)

String

BaseTypeEncoding

<span id="page-79-2"></span>*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

*Note* This abstract meta-class represents the ability to specify a platform dependent base type. *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Packageable*

BaseTypeDefinition 1 aggr This is the actual definition of the base type.

<span id="page-79-0"></span>**Table B.7: BaseType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

<span id="page-79-1"></span>byteOrder [ByteOrderEnum](#page-19-1) 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

typedef unsigned short MyUnsignedInt;

container in bits.

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

5

80 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

5

BaseType with shortName: "MyUnsignedInt" native

4 This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

4

<span id="page-80-0"></span>**Table B.8: BaseTypeDirectDefinition**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

<span id="page-80-4"></span>operation [ClientServerOperation](#page-80-2) \* aggr ClientServerOperation(s) of this ClientServerInterface.

<span id="page-80-3"></span>possibleError [ApplicationError](#page-77-3) \* aggr Application errors that are defined as part of this interface. **Table B.9: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, [ClientServerInterface.](#page-80-0)[operation,](#page-80-4) Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

[ArgumentDataPrototype](#page-78-1) \* aggr An argument of this ClientServerOperation

5

81 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

**Tags:**

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

Point.shortLabel

MCM systems.

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=operation.shortName, operation.variation

vh.latestBindingTime=blueprintDerivationTime

*Class* **BaseTypeDirectDefinition**

*Class* **ClientServerInterface**

*Aggregated by* ARPackage.element

*Class* **ClientServerOperation**

<span id="page-80-1"></span>argument (ordered)

<span id="page-80-2"></span>*Referrable*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

4

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

<span id="page-81-1"></span>possibleError [ApplicationError](#page-77-3) \* ref Possible errors that may by raised by the referring

<span id="page-81-2"></span>**Table B.10: ClientServerOperation**

<span id="page-81-3"></span>callSignal [SystemSignal](#page-97-1) 0..1 ref Reference to the callSignal to which the IN and INOUT

<span id="page-81-4"></span>returnSignal [SystemSignal](#page-97-1) 0..1 ref Reference to the returnSignal to which the OUT and

<span id="page-81-0"></span>**Table B.11: ClientServerToSignalMapping**

**Table B.12: DataPrototype**

82 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

shared buffer.

ArgumentDataPrototypes are mapped.

to a call SystemSignal and a return SystemSignal. **InstanceRef implemented by:** OperationInSystem

INOUT ArgumentDataPrototypes are mapped.

operation.

[ClientServerOperation](#page-80-2) 0..1 iref Reference to a ClientServerOperation, which is mapped

InstanceRef

[SwDataDefProps](#page-93-1) 0..1 aggr This property allows to specify data definition properties

which apply on data prototype level.

**Tags:** atp.Splitkey=swDataDefProps

**Stereotypes:** atpSplitable

*Class* **ClientServerOperation**

*Class* **ClientServerToSignalMapping**

*Base ARObject*, *DataMapping Aggregated by* SystemMapping.dataMapping

*Class DataPrototype* (abstract)

*Aggregated by AtpClassifier*.atpFeature

clientServer Operation

<span id="page-81-5"></span>swDataDef Props

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mult. Kind Note*

*Note* This element maps the ClientServerOperation to call- and return-SystemSignals.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *AutosarDataPrototype*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Referrable*

<span id="page-82-0"></span>0..1 attr This attribute controls the kind of DataTransformation to

if no input data are available.

\* ref This attribute represents the definition of a chain of

<span id="page-82-4"></span>transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

be defined the apiServicePrefix defines the API namespace of the derived instances, e.g. Cdd, Xfrm

(ComXf, SomeIpXf, E2EXf).

specific module definition. **Stereotypes:** atpSplitable

atp.Splitkey=container.shortName xml.sequenceOffset=11

**Tags:**

be applied.

Boolean 0..1 attr Specifies whether the transformer chain is executed even

**Table B.13: DataTransformation**

<span id="page-82-3"></span>**Table B.14: DataTransformationErrorHandlingEnum**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

apiServicePrefix CIdentifier 0..1 attr For modules where several instances of the VSMD can

container EcucContainerDef \* aggr Aggregates the top-level container definitions of this

5

83 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-82-2"></span>*DefinitionElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *Ecuc*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions *Note* This enumeration defines different ways how a RunnableEntity shall handle transformer errors.

The runnable implements the handling of transformer errors.

A runnable does not handle transformer errors.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.recommendedPackage=EcucModuleDefs

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

*Class* **DataTransformation**

Enum

[Transformation](#page-98-0) [Technology](#page-98-0)

*Aggregated by* [PortAPIOption](#page-90-0)[.errorHandling](#page-90-1)

*Literal Description*

*Class* **EcucModuleDef**

*Aggregated by* ARPackage.element

noTransformerError

<span id="page-82-5"></span>transformerError Handling

<span id="page-82-6"></span>Handling

data

Kind

Data Unavailability

Transformation

executeDespite

<span id="page-82-1"></span>transformer Chain (ordered)

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* DataTransformationSet.dataTransformation

DataTransformationKind

*Enumeration* **DataTransformationErrorHandlingEnum**

*Attribute Type Mult. Kind Note*

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataTransformation.dataTransformation, dataTransformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category

\* attr Specifies which ConfigurationVariants are supported by

4

**Table B.15: EcucModuleDef**

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*,

*PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-83-1"></span>[DataTransformation](#page-82-0) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

5

84 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-83-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:** atp.recommendedPackage=ISignals

*Attribute Type Mult. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

Boolean 0..1 attr Indicates if a module supports different post-build variants

**Stereotypes:** atpUriDef

[EcucModuleDef](#page-82-3) 0..1 ref Optional reference from the Vendor Specific Module

*Class* **EcucModuleDef**

EcucConfiguration VariantEnum

SystemSignalGroup.

*Aggregated by* ARPackage.element

postBuildVariant Support

refinedModule

supported ConfigVariant

data

Transformation

*Class* **ISignal**

Def

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender ComSpec and ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

the network representation of the ComSpec. If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

In case that the System Description doesn't use a complete Software Component Description (VFB View) 5

as subsequent integrity checks.

inclusion of legacy system signals.

chosen.

Value".

in different files.

signals.

[SwDataDefProps](#page-93-1) 0..1 aggr Specification of the actual network representation. The

shall not be used.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

4

dataTypePolicy DataTypePolicyEnum 0..1 attr With the aggregation of SwDataDefProps an ISignal

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length UnlimitedInteger 0..1 attr Size of the signal in bits. The size needs to be derived

5

85 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

*Class* **ISignal**

<span id="page-84-0"></span>network Representation Props

4 this element is used to configure "ComSignalDataInvalid

**Tags:** atp.Splitkey=networkRepresentationProps

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

**Tags:** atp.Splitkey=transformationISignalProps

Value" and the Data Semantics. **Stereotypes:** atpSplitable

\* aggr A transformer chain consists of an ordered list of

**Stereotypes:** atpSplitable

transmitted in the ISignal.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

4

systemSignal [SystemSignal](#page-97-1) 0..1 ref Reference to the System Signal that is supposed to be

**Table B.16: ISignal**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-85-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, [ApplicationError,](#page-77-3) ApplicationPartitionToEcuPartition Mapping, AppliedStandard, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifest AddressableObject*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResource Definition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, Build ActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, [ClientServerOperation,](#page-80-2) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, *CouplingElementAbstractDetails*, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplication PartitionMapping, CpSoftwareClusterToApplicationPartitionMapping, CpSoftwareClusterToEcuInstance Mapping, CpSoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, [Data](#page-82-0) [Transformation,](#page-82-0) DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnected Indicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibit Source, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, Dlt LogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *EOC*

*ExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, Ecuc DestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, EndToEnd Protection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttribute Def, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSec Rule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, Lin ScheduleTable, LinTpNode, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, 5

5

86 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Class* **ISignal**

timeout Substitution Value

transformation ISignalProps

[TransformationISignal](#page-98-1)

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

<span id="page-85-0"></span>[Props](#page-98-1)

*Class Identifiable* (abstract)

4

4 MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *Nm Cluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RteEventIn CompositionSeparation, RteEventInCompositionToOsTaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, Secure CommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContext Props, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalServiceTranslation

EventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElement*

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-86-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

87 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

*Reference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwService Arg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImpl Mapping, SwitchAsynchronousTrafficShaperGroupEntry, SwitchFlowMeteringEntry, SwitchStreamFilter ActionDestPortModification, SwitchStreamFilterEntry, SwitchStreamFilterRule, SwitchStreamGateEntry, SwitchStreamIdentification, SystemMapping, SystemSignalGroupToCommunicationResourceMapping, SystemSignalToCommunicationResourceMapping, TDCpSoftwareClusterMapping, TDCpSoftware ClusterResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSyncAccuracy, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls CryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, [TransformationTechnology,](#page-98-0) Trigger, VariableAccess, VariationPoint

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

Proxy, ViewMap, VlanConfig, WaitPoint *Attribute Type Mult. Kind Note*

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

<span id="page-87-0"></span>**Table B.17: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *[AutosarDataType](#page-78-0)*, *CollectableElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Packageable*

<span id="page-87-2"></span>String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

5

88 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

<span id="page-87-1"></span>isStructWith Optional Element

subElement (ordered)

*Element*, *Referrable*

<span id="page-87-3"></span>[ImplementationData](#page-88-0) [TypeElement](#page-88-0)

*Attribute Type Mult. Kind Note*

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table B.18: ImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

• It can represent the elements of an array, defining the element type and array size

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

*Aggregated by AtpClassifier*.atpFeature, [ImplementationDataType.](#page-87-0)[subElement,](#page-87-3) [ImplementationDataTypeElement.](#page-88-0)[sub](#page-89-0)

arrayImplPolicy ArrayImplPolicyEnum 0..1 attr This attribute controls the implementation of the payload

<span id="page-88-1"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0) defines

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

5

89 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

array element.

variable size array.

therefore be ignored.

validity at the receiving end.

array size.

**Stereotypes:** atpVariation

This element either consists of further subElements or it is further defined via its swDataDefProps. There are several use cases within the system of ImplementationDataTypes fur such a local declaration:

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

• It can represent an element of a struct, defining its type • It can be the local declaration of a debug element.

*[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

DataType.

<span id="page-88-0"></span>definitions.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

of an array. It shall only be used if the enclosing ImplementationDataType constitutes an array.

**Tags:** vh.latestBindingTime=preCompileTime

0..1 attr The way how the size of the array is handled in case of a

0..1 attr This attribute controls the meaning of the value of the

the size of an array and declares that this Implementation DataTypeElement represents the type of each single

enclosing ImplementationDataTypeElement as optional. This means that, at runtime, the ImplementationDataType Element may or may not have a valid value and shall

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

*Class* **ImplementationDataType**

*Class* **ImplementationDataTypeElement**

[Element](#page-89-0)

ArraySizeHandling

[ArraySizeSemantics](#page-78-5)

Enum

<span id="page-88-2"></span>[Enum](#page-78-5)

arraySize Handling

arraySize Semantics where it is aggregated.

\* aggr Element of an array, struct, or union in case of a nested declaration (i.e. without using "typedefs").

> DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

\* aggr Describes a read only memory object containing

characteristic value(s) implemented by this Internal

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between Sw ComponentPrototypes of the same SwComponentType. The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=constantMemory.shortName, constant

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Tags:** atp.Splitkey=constantValueMapping

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

4

<span id="page-89-2"></span>**Table B.19: ImplementationDataTypeElement**

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*,

**Tags:**

[SwDataDefProps](#page-93-1) 0..1 aggr The properties of this ImplementationDataTypeElement.

Behavior.

**Tags:**

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

5

90 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

*Class* **ImplementationDataTypeElement**

*Class InternalBehavior* (abstract)

*Referrable*

ParameterData Prototype

*Aggregated by AtpClassifier*.atpFeature

modules/clusters.

*Subclasses* BswInternalBehavior, SwcInternalBehavior

ConstantSpecification MappingSet

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

<span id="page-89-0"></span>[ImplementationData](#page-88-0) [TypeElement](#page-88-0)

subElement (ordered)

<span id="page-89-1"></span>swDataDef Props

constant Memory

constantValue Mapping

dataType Mapping

The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

atp.Splitkey=exclusiveArea.shortName, exclusive

atp.Splitkey=exclusiveAreaNestingOrder.shortName, exclusiveAreaNestingOrder.variationPoint.shortLabel

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=staticMemory.shortName, static

API reference for deriving a pointer to an object.

Prototype that is referenced by this PortAPIOption shall

0..1 attr This specifies whether a RunnableEntity accessing a Port

specifically handle transformer errors or not.

**Stereotypes:** atpSplitable; atpVariation

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Area.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

BswModuleEntities.

**Tags:**

**Tags:**

**Tags:**

communicate over a PortPrototype (for calls into a RunnableEntity as well as for calls from a Runnable

Boolean 0..1 attr If set to true, the software-component is able to use the

<span id="page-90-0"></span>**Table B.20: InternalBehavior**

5

91 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions *Note* Options how to generate the signatures of calls for an AtomicSwComponentType in order to

staticMemory VariableDataPrototype \* aggr Describes a read and writeable static memory object

4

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

*Class InternalBehavior* (abstract)

ExclusiveAreaNesting

Order

*Class* **PortAPIOption**

*Base ARObject*

errorHandling [DataTransformation](#page-82-4)

enableTake Address

Entity to the PortPrototype).

*Attribute Type Mult. Kind Note*

*Aggregated by* SwcInternalBehavior.portAPIOption

<span id="page-90-1"></span>[ErrorHandlingEnum](#page-82-4)

exclusiveArea NestingOrder

generated for the associated port which means that the software-component is able to access the actions on a port via a pointer to an object representing a port. This allows e.g. iterating over ports in a loop. This option has no effect for PPortPrototypes of client/server interfaces.

the RunnableEntitys which access a PortPrototype that it

accessing a PortPrototype that is referenced by this Port APIOption shall be able to forward a status code to the

communication over this port

referenced by this PortAPIOption.

0..1 tref The implementation type of this argument value. It should not be composite type or a pointer.

> added by the SOME/IP transformer after the serialized data of the variable data length data element. The

Bytes) that will be put in front of the referenced Array in

Bytes) that will be put in front of the referenced String in

alignment shall be specified in Bits.

the SOME/IP message.

the SOME/IP message.

**Stereotypes:** isOfType

0..1 attr This attribute specifies whether a RunnableEntity

\* aggr An argument value defined by this port.

transformer chain.

SwcSupportedFeature \* aggr This collection specifies which features are supported by

4

indirectAPI Boolean 0..1 attr If set to true this attribute specifies an "indirect API" to be

port PortPrototype 0..1 ref The option is valid for generated functions related to

<span id="page-91-3"></span>**Table B.21: PortAPIOption**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the ClientServerOperations

<span id="page-91-0"></span>**Table B.22: PortDefinedArgumentValue**

*Note* The class SOMEIPTransformationProps specifies SOME/IP specific configuration properties.

<span id="page-91-1"></span>alignment PositiveInteger 0..1 attr Defines the padding for alignment purposes that will be

5

92 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-91-2"></span>PositiveInteger 0..1 attr This attribute describes the size of the length field (in

PositiveInteger 0..1 attr This attribute describes the size of the length field (in

*Base ARObject*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Referrable*, *TransformationProps*

provided by a given PortPrototype. Note that this is restricted to PPortPrototypes of a ClientServer

*Class* **PortAPIOption**

<span id="page-91-4"></span>[PortDefinedArgument](#page-91-3)

DataTransformation StatusForwardingEnum

[Value](#page-91-3)

*Class* **PortDefinedArgumentValue**

Interface.

*Aggregated by* [PortAPIOption.](#page-90-0)[portArgValue](#page-91-4)

*Class* **SOMEIPTransformationProps**

valueType [ImplementationData](#page-87-0) [Type](#page-87-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Aggregated by* TransformationPropsSet.transformationProps *Attribute Type Mult. Kind Note*

value ValueSpecification 0..1 aggr Specifies the actual value.

*Base ARObject*

portArgValue (ordered)

supported Feature

transformer Status Forwarding

sizeOfArray LengthField

sizeOfString LengthField

Bytes) that will be put in front of a Structure in the SOME/

Bytes) that will be put in front of a Union in the SOME/IP

associated with dataElements of the enclosing Sender

**InstanceRef implemented by:** VariableDataPrototypeIn

the sending DataPrototype that is defined in the Port Prototype and the physicalProps defined for the System

the physicalProps defined for the SystemSignal and a receiving DataPrototype that is defined in the Port

4

<span id="page-92-0"></span>**Table B.23: SOMEIPTransformationProps**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement VariableDataPrototype \* aggr The data elements of this SenderReceiverInterface.

<span id="page-92-1"></span>PositiveInteger 0..1 attr This attribute describes the size of the length field (in

<span id="page-92-2"></span>PositiveInteger 0..1 attr This attribute describes the size of the length field (in

*DataInterface*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

<span id="page-92-3"></span>ReceiverInterface

SystemInstanceRef

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

Prototype.

element.

systemSignal [SystemSignal](#page-97-1) 0..1 ref Reference to the system signal used to carry the data

**Table B.25: SenderReceiverToSignalMapping**

93 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Signal.

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table B.24: SenderReceiverInterface**

message.

IP message.

*Class* **SOMEIPTransformationProps**

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* Mapping of a sender receiver communication data element to a signal.

dataElement VariableDataPrototype 0..1 iref Reference to the data element.

*Class* **SenderReceiverToSignalMapping**

*Base ARObject*, *DataMapping Aggregated by* SystemMapping.dataMapping

**Tags:** atp.recommendedPackage=PortInterfaces

sizeOfStruct LengthField

sizeOfUnion LengthField

invalidation Policy

Set

metaDataItem

senderToSignal TextTable Mapping

signalTo ReceiverText TableMapping

*Class* **SwBaseType**

*Aggregated by* ARPackage.element

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

*Attribute Type Mult. Kind Note*

Value

*Base ARObject*

additionalNative TypeQualifier

SwDataDefProps covers various aspects:

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-93-0"></span>*MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *[BaseType](#page-79-2)*, *CollectableElement*, *[Identifiable](#page-85-1)*,

<span id="page-93-1"></span>**Table B.26: SwBaseType**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Aggregated by [AutosarDataType](#page-78-0)*[.swDataDefProps,](#page-78-2) CompositeNetworkRepresentation.networkRepresentation, *[Data](#page-81-0)*

*[Prototype](#page-81-0)*[.swDataDefProps,](#page-81-5) DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, Dlt Argument.networkRepresentation, FlatInstanceDescriptor.swDataDefProps, [ImplementationDataType](#page-88-0) [Element](#page-88-0)[.swDataDefProps,](#page-89-1) InstantiationDataDefProps.swDataDefProps, [ISignal.](#page-83-0)[networkRepresentation](#page-84-0) [Props,](#page-84-0) McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTargetProps.swDataDef Props, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, [SystemSignal](#page-97-1)[.physicalProps](#page-98-3)

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

5

94 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

be put into one string.

**Tags:** xml.sequenceOffset=235

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

objects of all classes in which SwDataDefProps is aggregated.

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

...) related to the current data object.

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

type directly

element.

section itself.

a base type directly **Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType [SwBaseType](#page-93-0) 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

5

95 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

dataConstr DataConstr 0..1 ref Data constraint for this data object.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

*Class* <<atpVariation>> **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

display Presentation

implementation DataType

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

4

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

5

96 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

swIntendedResolution.

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

*Class* <<atpVariation>> **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

swInterpolation Method

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

Note: This atpSplitable property has no atp.Splitkey due

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

have a swDataDependency . **Tags:** xml.sequenceOffset=260

to atpVariation (PropertySetPattern).

another data object.

**Stereotypes:** atpSplitable **Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

4

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps [SwTextProps](#page-97-2) 0..1 aggr the specific properties if the data object is a text object.

<span id="page-96-0"></span>Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table B.27: SwDataDefProps**

97 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Numerical \* attr This attribute is used to specify the dimensions of a value

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

*Class* <<atpVariation>> **SwDataDefProps**

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

valueAxisData Type

[ApplicationPrimitive](#page-77-1)

[DataType](#page-77-1)

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

size in bytes depends on the encoding in the

run-time. Only a maximum length of such a signal is specified in the configuration (attribute length in ISignal

vh.latestBindingTime=preCompileTime

maximum length swMaxTextSize.

DataType.

SAE J1939.

filler character.

Semantics.

**Tags:**

components which reside on different ECUs. The system signals allow to represent this communication in a flattened structure, with exactly one system signal defined for each data element prototype sent and

element).

Type.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

*Class* **SwTextProps**

*Base ARObject*

*Class* **SystemSignal**

*Aggregated by* ARPackage.element

arraySize Semantics

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

<span id="page-97-2"></span>parameters.

*Aggregated by* [SwDataDefProps.](#page-93-1)[swTextProps](#page-96-0)

<span id="page-97-3"></span>[Enum](#page-78-5)

[ArraySizeSemantics](#page-78-5)

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

<span id="page-97-0"></span>baseType [SwBaseType](#page-93-0) 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

<span id="page-97-1"></span>**Table B.28: SwTextProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

received by connected SW component instances. **Tags:** atp.recommendedPackage=SystemSignals

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* The system signal represents the communication system's view of data exchanged between SW

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Packageable*

dynamicLength Boolean 0..1 attr The length of dynamic length signals is variable in

5

98 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

4

**Table B.29: SystemSignal**

*Note* TransformationISignalProps holds all the attributes for the different TransformationTechnologies that are

*Subclasses* EndToEndTransformationISignalProps, [SOMEIPTransformationISignalProps,](#page-19-0) UserDefinedTransformation

<span id="page-98-0"></span>**Table B.30: TransformationISignalProps**

<span id="page-98-1"></span>**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=physicalProps

0..1 attr Defines whether the transformer chain of client/server

\* aggr Fine granular modeling of TransfromationProps on the

to atpVariation (PropertySetPattern).

0..1 ref Reference to the TransformationTechnology description that contains transformer specific and ISignal independent configuration properties.

responsibility of the application.

level of DataPrototypes.

**Stereotypes:** atpSplitable

communication coordinates an autonomous error reaction together with the RTE or whether any error reaction is the

Note: This atpSplitable property has no atp.Splitkey due

<span id="page-98-3"></span>physicalProps [SwDataDefProps](#page-93-1) 0..1 aggr Specification of the physical representation.

*Class* <<atpVariation>> *TransformationISignalProps* (abstract) *Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

**Tags:** vh.latestBindingTime=postBuild

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *[Identifiable](#page-85-1)*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* DataTransformationSet.transformationTechnology *Attribute Type Mult. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

**Tags:** xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties BufferProperties 0..1 aggr Aggregation of the mandatory BufferProperties.

protocol String 0..1 attr Specifies the protocol that is implemented by this

5

99 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Boolean 0..1 attr This attribute defines whether the Transformer has an

Boolean 0..1 attr Specifies whether this transformer gets access to the

transformer.

internal state or not.

SWC's original data.

*Aggregated by* [ISignal](#page-83-0)[.transformationISignalProps,](#page-85-0) ISignalGroup.transformationISignalProps

ISignal specific.

ISignalProps

<span id="page-98-2"></span>ReactionEnum

DataPrototype TransformationProps

[Technology](#page-98-0)

*Class* **TransformationTechnology**

*Base ARObject*, *Describable*

csErrorReaction CSTransformerError

transformer [Transformation](#page-98-0)

dataPrototype Transformation Props

hasInternal State

needsOriginal Data

*Class* **SystemSignal**

0..1 aggr A transformer can be configured with transformer specific

**Stereotypes:** atpSplitable; atpVariation

Description.variationPoint.shortLabel vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

atp.Splitkey=transformationDescription, transformation

4

<span id="page-99-1"></span>**Table B.31: TransformationTechnology**

*Note* This meta-class represents the ability to map a trigger to a SystemSignal of size 0. The Trigger does not

systemSignal [SystemSignal](#page-97-1) 0..1 ref This is the SystemSignal taken to transport the Trigger

trigger Trigger 0..1 iref This represents the Trigger that shall be used to trigger

**Table B.32: TriggerToSignalMapping**

100 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

transport any other information than its existence, therefore the limitation in terms of signal length.

Ref

over the network.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

RunnableEntities deployed to a remote ECU.

**InstanceRef implemented by:** TriggerInSystemInstance

version String 0..1 attr Version of the implemented protocol.

Description.

**Tags:**

TransformerClassEnum 0..1 attr Specifies to which transformer class this transformer belongs.

*Class* **TransformationTechnology**

*Class* **TriggerToSignalMapping**

*Base ARObject*, *DataMapping Aggregated by* SystemMapping.dataMapping

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

<span id="page-99-0"></span>Transformation Description

transformation Description

transformer Class

<span id="page-100-0"></span>**C Features of SOME/IP not supported by AUTOSAR**

The following features of SOME/IP are currently not supported by the SOME/IP trans-

• Tunneling of SOME/IP messages through CAN and Flexray leads to SOME/IP messages without parts of the header inserted by [\[4,](#page-10-5) SWS Socket Adaptor]

• Queued Fire&Forget methods without parameters are not supported by AUTOSAR at all. (Unqueued Fire&Forget methods without parameters and

• The SOME/IP transformer doesn't check whether variable size arrays contain a minimal number of elements (reason: this is supported by SOME/IP protocol but

• Optional method arguments: AUTOSAR Classic platform does not support the

101 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

• Exceptions and exception-specific error data structures

queued Fire&Forget methods with parameters are supported)

**SOME/IP transformer**

not by AUTOSAR)

existence of optional method arguments.

former:

This appendix contains examples which are suitable to help understanding details of

As the serialization of inter-ECU Client/Server communication is the most complex scenario, this example will show the resulting APIs which exist in RTE and Transformer both on the Client and the Server as well an overview of the resulting serialized data

The example deals with two SWCs which are distributed to two ECUs which are connected over some kind of network. The SOME/IP Transformer shall be used to serialize the inter-ECU communication. The client calls a [ClientServerOperation](#page-80-2) which is provided by the server. For the server, there are two [PortDefinedAr](#page-91-3)[gumentValue](#page-91-3)s defined which are applied to the runnable which implements the [ClientServerOperation](#page-80-2). These [PortDefinedArgumentValue](#page-91-3)s are only visible within the [InternalBehavior](#page-89-2) of the server. They are not visible to the outside world ([ClientServerInterface](#page-80-0)) - neither to the client nor in the data on the network.

The following tables define the example [ClientServerInterface](#page-80-0) used here.

1 E\_DATA\_INCONSISTENT 2 E\_UNKNOWN\_ERROR

*Comments* The ClientServerOperation which is used to demonstrate how the SOME/IP serialization for Client/Sever communication works

102 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

Type uint8 Variation – Direction IN

inputParam2

**Table D.1: ClientServerInterface SomeCSInterface**

Comment A parameter which is handed over from the Client to the Server

serialization of ClientServerOperations by SOME/IP Transformer.

*Comment* A ClientServerInterface which contains anything needed to show

<span id="page-101-1"></span>**D.1 Serialization of a Client/Server Operation**

<span id="page-101-0"></span>**D Examples**

on the network.

the SOME/IP Transformer.

*Name* SomeCSInterface

*Name* SomeCSOperation

*Parameters* inputParam1

*Possible Errors* 0 E\_OK

*IsService* false *Variation* –

*Variation* –

Operations

Client to the Server, modified by the Server

and handed back to the Client

Comment A parameter which is handed over from the Client to the Server

Comment A parameter which is handed over from the

Comment A parameter which is handed over from the Server to the Client

Comment A parameter which is handed over from the Server to the Client

Data are inconsistent

E\_UNKNOWN\_ERROR An unknown error occured

On the client side, the following RTE-API is generated according to [SWS\_Rte\_01102] based on the [ClientServerInterface](#page-80-0) which is specified above and the attribute

For this signature the attribute [errorHandling](#page-90-1) of [PortAPIOption](#page-90-0) is set to [trans](#page-82-5)[formerErrorHandling](#page-82-5). If it would be set to [noTransformerErrorHandling](#page-82-6), the parameter Rte\_TransformerError \*transformerError would not be included

103 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

**Table D.2: Operation SomeCSOperation**

Type uint16 Variation – Direction IN

Type someStruct

Variation – Direction INOUT

Type uint16 Variation – Direction OUT

Type uint32 Variation – Direction OUT

*Possible Errors* E\_OK Operation successful

Std\_ReturnType Rte\_Call\_ClientPort\_SomeCSOperation

Rte\_TransformerError \*transformerError)

biDirectionalParam

outputParam1

outputParam2

E\_DATA\_

[errorHandling](#page-90-1) of [PortAPIOption](#page-90-0):

someStruct \*biDirectionalParam,

(uint8 inputParam1, uint16 inputParam2,

uint16 \*outputParam1, uint32 \*outputParam2,

in the signature above.

<span id="page-102-0"></span>**D.1.1 Client**

INCONSISTENT

The signature above reflects an synchronous server call. For an asynchronous server call all OUT parameters would be missing for Rte\_Call but an Rte\_Result would be necessary instead. The examples for signatures and parameters shown here can

This is the API used in the runnable of the client to call the remote server operation.

(const Rte\_Cs\_TransactionHandleType \*TransactionHandle,

the following API which is specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-63-0):

The RTE executes for the serialization of the request the SOME/IP Transformer with

This function will serialize the TransactionHandle and all IN/INOUT parameters for

**Figure D.1: Example for serialized data of the Client/Server Request**

The SOME/IP Header contains the TransactionHandle (see [\[SWS\\_SomeIpXf\\_00025\]](#page-23-2)

To deserialize the response that is received by the client after execution of the [ClientServerOperation](#page-80-2) on the server the API (according to

On the server side the [ClientServerOperation](#page-80-2) is implemented by a runnable with the following signature which now contains the [PortDefinedArgumentValue](#page-91-3)s (see

104 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

(Rte\_Cs\_TransactionHandleType \*TransactionHandle,

Param1 inputParam2 biDirectionalParam

be transferred analogously to Rte\_Result.

uint8 SomeIpXf\_CSOpSerializer

uint16 \*bufferLength, uint8 inputParam1, uint16 inputParam2,

the request into the following format:

and [\[SWS\\_SomeIpXf\\_00026\]](#page-23-3)).

[\[SWS\\_SomeIpXf\\_00145\]](#page-67-1)) is used:

const uint8 \*buffer, uint16 bufferLength,

uint16 \*outputParam1, uint32 \*outputParam2)

Std\_ReturnType SomeCSOperation (uint8 portDefArg1,

<span id="page-103-0"></span>**D.1.2 Server**

[SWS\_Rte\_01166]):

uint8 SomeIpXf\_Inv\_CSOpSerializer

Std\_ReturnType \*returnValue, someStruct \*biDirectionalParam,

someStruct biDirectionalParam)

SOME/IP Header input

uint8 \*buffer,

uint8 portDefArg2, uint8 inputParam1, uint16 inputParam2,

uint16 \*outputParam1, uint32 \*outputParam2)

uint8 SomeIpXf\_Inv\_CSOpSerializer

const uint8 \*buffer, uint16 bufferLength, uint8 \*inputParam1, uint16 \*inputParam2,

uint8 SomeIpXf\_CSOpSerializer

uint16 \*bufferLength,

uint16 outputParam1, uint32 outputParam2)

Std\_ReturnType returnValue, someStruct biDirectionalParam,

uint8 \*buffer,

someStruct \*biDirectionalParam,

someStruct \*biDirectionalParam)

side, provides according to [\[SWS\\_SomeIpXf\\_00141\]](#page-63-0) this C-API:

OUT/OUT parameters for the response into the following format:

(Rte\_Cs\_TransactionHandleType \*TransactionHandle,

For the deserialization of the received request, the SOME/IP Transformer on the server

The function for serialization of the response is specified by [\[SWS\\_SomeIpXf\\_00145\]](#page-67-1):

This function will serialize the TransactionHandle, the returnValue and all IN-

**Figure D.2: Example for serialized data of the Client/Server Response**

The SOME/IP Header contains the TransactionHandle and returnValue (see [\[SWS\\_SomeIpXf\\_00025\]](#page-23-2), [\[SWS\\_SomeIpXf\\_00026\]](#page-23-3) and [\[SWS\\_SomeIpXf\\_00115\]](#page-55-0)).

105 of 105 Document ID 660: AUTOSAR\_CP\_SWS\_SOMEIPTransformer

SOME/IP Header biDirectionalParam outputParam1 outputParam2

(const Rte\_Cs\_TransactionHandleType \*TransactionHandle,