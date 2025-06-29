• Added API for IEEE 1722 Audio Video

Transport Protocol streams

• Editorial changes and bugfixes

• Initial release

<span id="page-0-0"></span>**Document Title** Specification of Raw Data Stream

**Document Change History**

1 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1098

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other Functional Clusters](#page-15-0) 16

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-21-0) 22

3 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[7.1 Raw Data Streaming using IP based protocols \(network layer\)](#page-21-1) . . . . . 22 [7.1.1 Raw Data Streaming Interface](#page-21-2) . . . . . . . . . . . . . . . . . 22 [7.1.1.1 Use cases](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.2 Raw Data Streaming](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.3 Security](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.3.1 Access Control via IAM](#page-25-1) . . . . . . . . . . . . . . . . 26 [7.1.4 Raw Data Stream Interfaces](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [7.1.4.1 Creation of a RawDataStream](#page-28-0) . . . . . . . . . . . . . 29

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Further applicable specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Known limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 Provided Interfaces](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 Required Interfaces](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Definitions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.1.1 MAC unicast socket connection](#page-8-2) . . . . . . . . . . . . . . . . 9 [2.1.2 MAC multicast socket connection](#page-8-3) . . . . . . . . . . . . . . . 9 [2.1.3 AVTPDU-common-header](#page-8-4) . . . . . . . . . . . . . . . . . . . 9 [2.1.4 AVTPDU-common-stream-header](#page-9-0) . . . . . . . . . . . . . . . 10 [2.1.5 AVTPDU-common-control-header](#page-9-1) . . . . . . . . . . . . . . . 10 [2.1.6 AVTPDU-alternative-header](#page-9-2) . . . . . . . . . . . . . . . . . . 10 [2.1.7 AVTPDU-payload](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.8 Stream data producer](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.9 Stream data consumer](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11 [2.1.10 AVTP presentation time](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11 [2.1.11 Max transit time](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.1.12 Media clock](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.1.13 Media clock provider](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . 11 [2.1.14 Media clock consumer](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.15 ACF-stream](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.16 ACF-message](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.17 ACF-message-header](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.18 ACF-message-payload](#page-11-4) . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.1.4.2 Set up a RawDataStream connection](#page-29-0) . . . . . . . . . 30 [7.1.4.3 Shutdown of a RawDataStream connection](#page-29-1) . . . . . 30 [7.1.4.4 Read data from a RawDataStream connection](#page-30-0) . . . 31 [7.1.4.5 Write data to a RawDataStream connection](#page-30-1) . . . . . 31

[7.2 Raw Data Streaming using IEEE1722 protocol \(data link layer\)](#page-31-0) . . . . 32 [7.2.1 Raw Data Streaming Interface](#page-31-1) . . . . . . . . . . . . . . . . . 32 [7.2.1.1 Use cases](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.2.2 Raw Data Streaming](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [7.2.3 Security](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.3.1 Access Control via IAM](#page-40-1) . . . . . . . . . . . . . . . . 41 [7.2.3.2 Secure Communication](#page-41-0) . . . . . . . . . . . . . . . . 42 [7.2.4 Raw Data Streaming Interfaces](#page-41-1) . . . . . . . . . . . . . . . . 42 [7.2.4.1 Consume IEEE1722 stream data](#page-41-2) . . . . . . . . . . . 42 [7.2.4.2 Produce IEEE1722 stream data](#page-43-0) . . . . . . . . . . . . 44

[7.2.4.3 Error handling for consuming or producing IEEE1722](#page-59-0)

[7.3 Functional cluster lifecycle](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.3.1 Startup](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.3.2 Shutdown](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.4 Reporting](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.4.1 Security Events](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.4.2 Log Messages](#page-60-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.4.3 Violation Messages](#page-60-4) . . . . . . . . . . . . . . . . . . . . . . . 61 [7.4.4 Production Errrors](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62

[8 API specification](#page-62-0) 63

[8.1 Header: ara/rds/raw\\_data\\_stream.h](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [8.1.1 Class: RawDataStreamClient](#page-63-1) . . . . . . . . . . . . . . . . . . 64 [8.1.1.1 Public Member Functions](#page-63-2) . . . . . . . . . . . . . . . 64 [8.1.2 Class: RawDataStreamServer](#page-72-0) . . . . . . . . . . . . . . . . . 73 [8.1.2.1 Public Member Functions](#page-73-0) . . . . . . . . . . . . . . . 74 [8.1.3 Struct: ReadDataResult](#page-81-0) . . . . . . . . . . . . . . . . . . . . . 82 [8.1.3.1 Public Member Variables](#page-82-0) . . . . . . . . . . . . . . . . 83

[8.2 Header: ara/rds/raw\\_data\\_stream\\_IEEE1722.h](#page-83-0) . . . . . . . . . . . . . 84 [8.2.1 Class: IEEE1722Datagram](#page-83-1) . . . . . . . . . . . . . . . . . . . 84 [8.2.1.1 Protected Member Variables](#page-83-2) . . . . . . . . . . . . . 84 [8.2.1.2 Public Member Functions](#page-84-0) . . . . . . . . . . . . . . . 85 [8.2.2 Class: IEEE1722Datagram61883\\_IIDC](#page-85-0) . . . . . . . . . . . . 86 [8.2.2.1 Protected Member Variables](#page-86-0) . . . . . . . . . . . . . 87 [8.2.2.2 Public Member Functions](#page-96-0) . . . . . . . . . . . . . . . 97 [8.2.3 Class: IEEE1722DatagramAAF](#page-97-0) . . . . . . . . . . . . . . . . 98 [8.2.3.1 Protected Member Variables](#page-98-0) . . . . . . . . . . . . . 99 [8.2.3.2 Public Member Functions](#page-105-0) . . . . . . . . . . . . . . . 106 [8.2.4 Class: IEEE1722DatagramAVTPDUCommonHeaderFields](#page-106-0) . 107 [8.2.4.1 Protected Member Variables](#page-106-1) . . . . . . . . . . . . . 107 [8.2.4.2 Public Member Functions](#page-108-0) . . . . . . . . . . . . . . . 109

4 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[stream data](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60

[8.2.5 Class: IEEE1722DatagramAVTPDUCommonStreamHeader](#page-109-0)

[8.3 Header: ara/rds/raw\\_error\\_domain.h](#page-153-0) . . . . . . . . . . . . . . . . . . . 154 [8.3.1 Non-Member Types](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . . 154 [8.3.1.1 Enumeration: RawErrc](#page-153-2) . . . . . . . . . . . . . . . . . 154 [8.3.2 Non-Member Functions](#page-154-0) . . . . . . . . . . . . . . . . . . . . . 155 [8.3.2.1 Other](#page-154-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [8.3.3 Class: RawErrorDomain](#page-155-0) . . . . . . . . . . . . . . . . . . . . 156 [8.3.3.1 Public Member Types](#page-156-0) . . . . . . . . . . . . . . . . . 157 [8.3.3.2 Public Member Functions](#page-157-0) . . . . . . . . . . . . . . . 158 [8.3.4 Class: RawException](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . 160 [8.3.4.1 Public Member Functions](#page-159-1) . . . . . . . . . . . . . . . 160

[9 Service Interfaces](#page-160-0) 161

[10 Configuration](#page-161-0) 162

[A Mentioned Manifest Elements](#page-165-0) 166

[B Demands and constraints on Base Software \(normative\)](#page-180-0) 181

[C Platform Extension Interfaces \(normative\)](#page-181-0) 182

[D Not implemented requirements](#page-182-0) 183

[E History of Constraints and Specification Items](#page-183-0) 184

5 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[lease R23-11 and R24-11](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . 184

[E.1 Constraint and Specification Item Changes between AUTOSAR Re-](#page-183-1)

[10.1 Default Values](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.2 Semantic Constraints](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164

[Fields](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110

[8.2.5.1 Protected Member Variables](#page-109-1) . . . . . . . . . . . . . 110 [8.2.5.2 Public Member Functions](#page-114-0) . . . . . . . . . . . . . . . 115 [8.2.6 Class: IEEE1722DatagramCRF](#page-115-0) . . . . . . . . . . . . . . . . 116 [8.2.6.1 Protected Member Variables](#page-115-1) . . . . . . . . . . . . . 116 [8.2.6.2 Public Member Functions](#page-122-0) . . . . . . . . . . . . . . . 123 [8.2.7 Class: IEEE1722DatagramNTSCF](#page-123-0) . . . . . . . . . . . . . . . 124 [8.2.7.1 Protected Member Variables](#page-123-1) . . . . . . . . . . . . . 124 [8.2.7.2 Public Member Functions](#page-126-0) . . . . . . . . . . . . . . . 127 [8.2.8 Class: IEEE1722DatagramRVF](#page-127-0) . . . . . . . . . . . . . . . . 128 [8.2.8.1 Protected Member Variables](#page-127-1) . . . . . . . . . . . . . 128 [8.2.8.2 Public Member Functions](#page-137-0) . . . . . . . . . . . . . . . 138 [8.2.9 Class: IEEE1722DatagramTSCF](#page-138-0) . . . . . . . . . . . . . . . . 139 [8.2.9.1 Public Member Functions](#page-139-0) . . . . . . . . . . . . . . . 140 [8.2.10 Class: IEEE1722RawDataStreamConsumer](#page-139-1) . . . . . . . . . 140 [8.2.10.1 Public Member Functions](#page-140-0) . . . . . . . . . . . . . . . 141 [8.2.11 Class: IEEE1722RawDataStreamProducer](#page-146-0) . . . . . . . . . . 147 [8.2.11.1 Public Member Functions](#page-147-0) . . . . . . . . . . . . . . . 148

[E.1.1 Added Specification Items in R24-11](#page-183-2) . . . . . . . . . . . . . . 184 [E.1.2 Changed Specification Items in R24-11](#page-189-0) . . . . . . . . . . . . 190 [E.1.3 Deleted Specification Items in R24-11](#page-190-0) . . . . . . . . . . . . . 191 [E.1.4 Added Constraints in R24-11](#page-190-1) . . . . . . . . . . . . . . . . . . 191 [E.1.5 Changed Constraints in R24-11](#page-191-0) . . . . . . . . . . . . . . . . 192 [E.1.6 Deleted Constraints in R24-11](#page-191-1) . . . . . . . . . . . . . . . . . 192 [E.1.7 Added Specification Items in R23-11](#page-191-2) . . . . . . . . . . . . . . 192 [E.1.8 Changed Specification Items in R23-11](#page-193-0) . . . . . . . . . . . . 194 [E.1.9 Deleted Specification Items in R23-11](#page-193-1) . . . . . . . . . . . . . 194

6 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-6-0"></span>**1 Introduction and functional overview**

raw binary data (datagram stream).

following network protocols:

for the application.

using IP based protocols.

[Stream](#page-6-1)s using IP based protocols.

data stream.

This specification describes the functionality, API and the configuration for the functional cluster Raw Data Stream for the AUTOSAR Adaptive Platform. Sometimes it could be necessary for the application software to be able to process raw binary data streams sent over a communication channel. In some cases a raw binary data stream is handled as a continuing sequence of bytes where the data is not typed (byte stream). So serialization of the data is not necessary. In some other cases one received Ethernet frame (datagram) is processed as an atomic unit of a stream, where parts of the header information need to be forwarded as typed data, and the according payload as

<span id="page-6-1"></span>This functional cluster specifies an interface to support processing of raw binary data streams. Generally, the term [Raw Data Stream](#page-6-1) is used to represent a raw binary

A Raw Data Streaming interface is statically defined and dependent on the underlying network protocol. The modeling for the Raw Data Streaming Interface supports the

• Raw Data Streaming over Ethernet using IP based protocols (network layer)

• Raw Data Streaming over Ethernet using IEEE1722 protocol (data link layer)

[Raw Data Stream](#page-6-1)s using IP based protocols use TCP/IP sockets as transport layer. Both unicast and multicast socket connections shall be supported. The TCP/IP sockets can use both TCP or UDP as transport protocol. TCP is the natural choice for [Raw Data Stream](#page-6-1)s using IP protocol, since it is a reliable stream oriented protocol. However, UDP shall also be supported when an unreliable connection is acceptable

The integration of the Raw Data Streaming Interface and Adaptive Applications is done in the deployment phase, by specifying various attributes and parameters for the TCP/IP socket connections that shall be used for the [Raw Data Stream](#page-6-1) which is

Secure communication can be achieved by applying TLS or IPSec protocols in the middleware. Also access control imposed by the IAM can be applied for [Raw Data](#page-6-1)

**Raw Data Streaming over Ethernet using IEEE1722 protocol (data link layer)**

[Raw Data Stream](#page-6-1)s using IEEE1722 protocol use data link sockets (ISO OSI layer 2) as transport layer. Both MAC unicast and MAC multicast socket connections shall be

7 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**Raw Data Streaming over Ethernet using IP based protocols (network layer)**

supported. The data link sockets can use the following IEEE1722 subtypes (specified by [\[1,](#page-12-3) IEEE1722]) as transport protocol: [AAF](#page-8-5), [61883\\_IIDC](#page-8-6), [RVF](#page-8-7), [CRF](#page-8-8), [TSCF](#page-8-9) and

The integration of the Raw Data Streaming Interface and Adaptive Applications is done in the deployment phase, by specifying various attributes and parameters for the data link socket connections that shall be used for the [Raw Data Stream](#page-6-1) which is using IEEE1722 protocol. A datagram is interchanged between the [Raw Data Stream](#page-6-1) and an application, where the IEEE1722 header information is handled as typed data types

Secure communication can be achieved by using MACSec protocol in the middleware. Also access control imposed by the IAM can be applied for [Raw Data Stream](#page-6-1)s using

8 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[NTSCF](#page-8-10)

IEEE1722 protocol.

and the payload as raw binary data bytes.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

IP Internet Protocol

<span id="page-8-2"></span>**2.1.1 MAC unicast socket connection**

<span id="page-8-3"></span>**2.1.2 MAC multicast socket connection**

<span id="page-8-4"></span>**2.1.3 AVTPDU-common-header**

<span id="page-8-1"></span>**2.1 Definitions**

TCP Transmission Control Protocol UDP User Datagram Protocol

TLS Transport Layer Security

E2E End-to-end communication protection

DTLS Datagram Transport Layer Security

one counter communication partner can be reached (unicast).

more counter communication partner can be reached (multicast).

The glossary below includes acronyms and abbreviations that are only relevant within

MAC address Medium access control address (MAC addresses are used in the

medium access control protocol sublayer of the data link layer

this specification. A general list of acronyms and abbreviations is available in [\[2\]](#page-12-4).

(ISO OSI layer 2))

<span id="page-8-6"></span><span id="page-8-5"></span>61883\_IIDC IEC 61883/IIDC format as defined by [\[1,](#page-12-3) IEEE1722] AAF AVTP Audio Format as defined by [\[1,](#page-12-3) IEEE1722] RVF Raw Video Format as defined by [\[1,](#page-12-3) IEEE1722]

<span id="page-8-10"></span><span id="page-8-9"></span><span id="page-8-8"></span><span id="page-8-7"></span>CRF Control Reference Format as defined by [\[1,](#page-12-3) IEEE1722] TSCF Time Sensitive Control Format as defined by [\[1,](#page-12-3) IEEE1722] NTSCF None Time Sensitive Control Format as defined by [\[1,](#page-12-3) IEEE1722]

**Definition:** A "MAC unicast socket connection" is a communication via a socket (provided by the operation system) that is bound to a data link layer (ISO OSI layer 2), where the used address is a media access control address. Via this address exactly

**Definition:** A "MAC multicast socket connection" is a communication via a socket (provided by the operation system) that is bound to a data link layer (ISO OSI layer 2), where the used address is a media access control address. Via this address one or

**Definition:** An "AVTPDU-common-header" is defined by [\[1,](#page-12-3) IEEE1722] and represents the first 12 bits (subtype (8 bits), header specific (1 bit), version (3 bits) of a

9 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

SOME/IP Scalable service-Oriented MiddlewarE over IP

AVTPDU-header. The AVTPDU-common-header contains the basic fields that all for-

**Definition:** An "AVTPDU-common-stream-header" is defined by [\[1,](#page-12-3) IEEE1722] and expands the AVTPDU-common-header used by a subset of AVTP stream data sub-

**Definition:** An "AVTPDU-common-stream-header" is defined by [\[1,](#page-12-3) IEEE1722] and expands the AVTPDU-common-header used by a subset of AVTP stream data sub-

**Definition:** An "AVTPDU-alternative-header" is defined by [\[1,](#page-12-3) IEEE1722] and used for AVTP stream data subtypes that do not exhibit the commonalities shared between formats that use the AVTPDU-common-stream-header or AVTPDU-common-controlheaders. For example, CRF and NTSCF subtypes uses the AVTPDU-alternative-

**Definition:** An "AVTPDU-payload" is defined by [\[1,](#page-12-3) IEEE1722] and represents the second part of an AVTPDU. The AVTPDU-payload carry data of subtype encoded in the AVTPDU-header. For example, an AAF-payload carry audio data (i.e. audio sam-

**Definition:** A "stream data producer" represent an end node in an Ethernet network which produces (continously) data. The data is transmitted via a stream and received

10 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

mats of AVTP stream data subtypes share.

<span id="page-9-0"></span>**2.1.4 AVTPDU-common-stream-header**

types (e.g. 61883\_IIDC, AAF, TSCF, RVF)

<span id="page-9-1"></span>**2.1.5 AVTPDU-common-control-header**

<span id="page-9-2"></span>**2.1.6 AVTPDU-alternative-header**

<span id="page-9-3"></span>**2.1.7 AVTPDU-payload**

<span id="page-9-4"></span>**2.1.8 Stream data producer**

by 1 or multiple end nodes (stream data consumer).

**Note:** The term "talker" is synonymous with "stream data producer".

types (e.g. ADP)

header.

ples).

<span id="page-10-0"></span>**2.1.9 Stream data consumer**

<span id="page-10-1"></span>**2.1.10 AVTP presentation time**

Reference Planes").

<span id="page-10-2"></span>**2.1.11 Max transit time**

<span id="page-10-3"></span>**2.1.12 Media clock**

clock rate.

<span id="page-10-4"></span>**2.1.13 Media clock provider**

media clock is hosted by the media clock provider.

**Definition:** A "stream data consumer" represent an end node in an Ethernet network

**Definition:** The "AVTP presentation time" is defined by [\[1,](#page-12-3) IEEE1722] and represents the gPTP time at which designated data within an AVTPDU payload is transferred to a time-sensitive application of an stream data consumer. An AVTPDU-header of header format AVTPDU-common-stream-header carries the presentation time as "avtp\_timestamp" according to [\[1,](#page-12-3) IEEE1722]. AVTP presentation time is calculated as "TavtpPresentationTime" = "TcurrentGlobalTime" + "TmaxTransitTime". Please note: presentation time does not cover format conversion time and processing time of the receiving time-sensitive application (see [\[1,](#page-12-3) IEEE1722] figure 6 "Figure 6 - AVTP Timing

**Definition:** "Max transit time" is defined by [\[1,](#page-12-3) IEEE1722]. The basic method to calculate an appropriate "Max Transit Time" is to take the worst-case transit time from the stream data producer (talker) to a stream data consumer (listener) and choose a max transit time that is greater than or equal to the largest worst-case transit time.

**Definition:** "Media clock" is defined by [\[1,](#page-12-3) IEEE1722] and represents an entity which generate a rate (e.g. precise hardware clock with an constant rate (e.g. 48kHz). The

**Definition:** A "media clock provider" is an end node in the network which hosts an media clock. The media clock provider transmit an IEEE1722 stream to 1 or multiple media clock consumer. The IEEE1722 stream is of subtype CRF (clock reference format) and contain several presentation timestamps which correlates to the media

11 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

which consumes (continously) data. The data is received via a stream. **Note:** The term "listener" is synonymous with "stream data consumer".

<span id="page-11-0"></span>**2.1.14 Media clock consumer**

its AVTPDU-payload (ACF-payload).

transported within the same ACF-stream.

the lenght of the subsequential ACF-message-payload.

<span id="page-11-3"></span>**2.1.17 ACF-message-header**

<span id="page-11-4"></span>**2.1.18 ACF-message-payload**

payload carry an CAN2.0 frame.

<span id="page-11-1"></span>**2.1.15 ACF-stream**

<span id="page-11-2"></span>**2.1.16 ACF-message**

**Definition:** A "media clock consumer" is an end node in the network which receive a IEEE1722 stream of subtype CRF (clock reference format) from a media clock provider. The media clock consumer perform a recovery of its media clock (e.g. PLL) based on

**Definition:** An "ACF-stream" represents an IEEE1722 stream of subtype TSCF (time-synchronous control format) or NTSCF(non-time-synchronous control format) which transport encapsulated bus frames as ACF-messages (e.g. ACF\_CAN) within

**Definition:** An "ACF-message" is defined by [\[1,](#page-12-3) IEEE1722]) and represents an encapsulated bus frame of a certain kind of bus type (e.g. CAN). The bus frame is encapsulate with an corresponding ACF-message type (e.g. ACF\_CAN). The ACFmessage consist of an ACF-message-header and an ACF-message-payload. Multipe ACF-messages of different ACF-message types could form an ACF-payload which is

**Definition:** An "ACF-message-header" represents the first part of an ACF-message. The first 7 bits represents the ACF-message type. Several ACF-message types are specified by [\[1,](#page-12-3) IEEE1722] (e.g. ACF\_CAN, ACF\_LIN). The following 9 bits represents

**Definition:** An "ACF-message-payload" is defined by [\[1,](#page-12-3) IEEE1722] and represents the second part of an ACF-message. The ACF-message-payload carry data of ACFmessage type encoded in the ACF-message-header. For example, an ACF\_CAN-

12 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

the received encapsulated data from the media clock provider.

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_RS\_General

<span id="page-12-10"></span>[8] Requirements on IEEE1722

<span id="page-12-11"></span>[9] Specification of Manifest

Data Stream functional cluster.

cluster.

AUTOSAR\_FO\_RS\_IEEE1722

<span id="page-12-5"></span>[3] Specification of Adaptive Platform Core

<span id="page-12-4"></span>[2] Glossary

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

Sensitive Applications in Bridged Local Area Networks

<span id="page-12-6"></span>[4] General Requirements specific to Adaptive Platform

AUTOSAR\_AP\_RS\_CommunicationManagement

<span id="page-12-9"></span>[7] Requirements on Identity and Access Management AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_SWS\_ExecutionManagement

AUTOSAR\_AP\_SWS\_CommunicationManagement

AUTOSAR provides a core specification [\[3\]](#page-12-5) which is also applicable for this functional cluster. The chapter "General requirements for all Functional Clusters" of [\[3\]](#page-12-5) shall be considered an additional and required specification for implementing this functional

AUTOSAR provides a general specification [\[4,](#page-12-6) RS General] which is also applicable for the Raw Data Stream functional cluster. The specification SWS General shall be considered as additional and required specification for implementation of the Raw

13 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-12-12"></span>[10] Specification of Communication Management

<span id="page-12-13"></span>[11] Specification of Execution Management

<span id="page-12-2"></span>**3.2 Further applicable specification**

<span id="page-12-8"></span>[6] Explanation of Adaptive Platform Software Architecture

<span id="page-12-7"></span>[5] Requirements on Communication Management

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-12-3"></span>[1] IEEE Standard 1722-2016 - IEEE Standard for a Transport Protocol for Time-

Currently, the specific requirements for the Raw Data Stream functional cluster are

14 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

part of [\[5,](#page-12-7) RS Communication Management].

<span id="page-14-0"></span>**4 Constraints and assumptions**

i.e. multiple clients to one server is not supported.

The current solution does not support any runtime variance in terms of network topology, such as service discovery functionality, which means that the RawDataStreams has to be configured statically on the same ECU as the application. Dynamic configu-

[Raw Data Stream](#page-6-1)s do not provide handling of safety protection. Safety communica-

The multicast support for [Raw Data Stream](#page-6-1)s using IP based protocols is limited to one-to-many, i.e. a server can send data to multiple clients using multicast IP address, but only receive data from one client, using the unicast IP address. Also multicast shall only be used with UDP. For TCP connections, only 1-to-1 connections are supported,

**Raw Data Streams over Ethernet using IP based protocols (network layer)**

**Raw Data Streams over Ethernet using IEEE1722 protocol (data link layer)**

A [Raw Data Stream](#page-6-1)s using IEEE1722 protocol support the following IEEE1722 subtypes (specified by [\[1,](#page-12-3) IEEE1722]) as transport protocol: [AAF](#page-8-5), [61883\\_IIDC](#page-8-6), [RVF](#page-8-7), [CRF](#page-8-8), [TSCF](#page-8-9) and [NTSCF](#page-8-10). Support of other subtypes specified by [\[1,](#page-12-3) IEEE1722] may be added

15 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

ration and runtime functionality will be added in future releases if needed.

tion mechanisms like E2E has to be applied on application level.

<span id="page-14-1"></span>**4.1 Known limitations**

in future.

<span id="page-15-0"></span>**5 Dependencies to other Functional Clusters**

of the overall AUTOSAR Adaptive Platform is provided in [\[6\]](#page-12-8).

<span id="page-15-1"></span>**5.1 Provided Interfaces**

<span id="page-15-2"></span>**5.2 Required Interfaces**

cluster from other functional clusters.

No provided interfaces

cluster towards other functional clusters.

*Interface Functional Cluster Purpose*

This chapter defines the dependencies of this functional cluster to other functional clusters. AUTOSAR decided not to standardize interfaces which are exclusively used between functional clusters to allow efficient implementations which might depend e.g., on the used operating system. The goal of this chapter is to provide an informative guideline for the interactions between functional clusters without specifying syntactical details. This ensures compatibility between documents specifying different functional clusters and supports parallel implementation of different functional clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters, and return values can be added. A detailed technical architecture documentation

This section provides an overview of the public interfaces provided by this functional

**Table 5.1: Interfaces provided to other Functional Clusters**

This section provides an overview of the public interfaces required by this functional

16 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

synchronized global time for IEEE1722-based

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

daemon-based

connections.

messages.

communication.

**Figure 5.1: Interfaces required by Raw Data Stream from other Functional Clusters**

Figure [5.1](#page-16-0) shows interfaces required by Raw Data Stream functional cluster from other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.2](#page-0-0) provides a complete list of required interfaces from other Functional Clusters within the AUTOSAR

Cryptography CryptoStack This interface may be used to establish encrypted

Time Synchronization SynchronizedTimeBaseConsumer This interface is used to determine the current

Log and Trace Logger Raw Data Stream uses this interface to log standardized

**Table 5.2: Interfaces required from other Functional Clusters**

17 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-16-0"></span>«aapFunctionalClust... Log and Trace

*Functional Cluster Interface Purpose*

Adaptive Platform.

«aapFunctionalClust... Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

«use» «use» «use»

«aapFunctionalCluster» Raw Data Stream

«aapAPI,aapNativeInterf... Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

[\[SWS\\_RDS\\_10542\]](#page-42-0) [\[SWS\\_RDS\\_10543\]](#page-42-1)

[\[SWS\\_RDS\\_90326\]](#page-149-0) [\[SWS\\_RDS\\_90328\]](#page-148-0)

[\[SWS\\_RDS\\_11295\]](#page-158-0) [\[SWS\\_RDS\\_11296\]](#page-157-2) [\[SWS\\_RDS\\_11297\]](#page-158-1) [\[SWS\\_RDS\\_11298\]](#page-154-2) [\[SWS\\_RDS\\_11299\]](#page-155-1) [\[SWS\\_RDS\\_11326\]](#page-156-1) [\[SWS\\_RDS\\_11327\]](#page-156-2) [\[SWS\\_RDS\\_90313\]](#page-140-1) [\[SWS\\_RDS\\_90314\]](#page-141-1) [\[SWS\\_RDS\\_90315\]](#page-142-0) [\[SWS\\_RDS\\_90316\]](#page-140-2) [\[SWS\\_RDS\\_90317\]](#page-141-0) [\[SWS\\_RDS\\_90324\]](#page-147-1) [\[SWS\\_RDS\\_90325\]](#page-148-1) [\[SWS\\_RDS\\_90326\]](#page-149-0) [\[SWS\\_RDS\\_90327\]](#page-147-2)

[\[SWS\\_RDS\\_11297\]](#page-158-1) [\[SWS\\_RDS\\_11299\]](#page-155-1) [\[SWS\\_RDS\\_90314\]](#page-141-1) [\[SWS\\_RDS\\_90315\]](#page-142-0) [\[SWS\\_RDS\\_90325\]](#page-148-1) [\[SWS\\_RDS\\_90326\]](#page-149-0)

[\[SWS\\_RDS\\_90313\]](#page-140-1) [\[SWS\\_RDS\\_90314\]](#page-141-1) [\[SWS\\_RDS\\_90324\]](#page-147-1) [\[SWS\\_RDS\\_90325\]](#page-148-1)

[\[SWS\\_RDS\\_11291\]](#page-159-3) [\[SWS\\_RDS\\_11292\]](#page-159-2) [\[SWS\\_RDS\\_11293\]](#page-155-2) [\[SWS\\_RDS\\_11294\]](#page-157-1) [\[SWS\\_RDS\\_11295\]](#page-158-0) [\[SWS\\_RDS\\_11296\]](#page-157-2) [\[SWS\\_RDS\\_11297\]](#page-158-1) [\[SWS\\_RDS\\_11298\]](#page-154-2) [\[SWS\\_RDS\\_11299\]](#page-155-1) [\[SWS\\_RDS\\_11326\]](#page-156-1) [\[SWS\\_RDS\\_11327\]](#page-156-2) [\[SWS\\_RDS\\_12367\]](#page-153-3)

[\[SWS\\_RDS\\_11296\]](#page-157-2) [\[SWS\\_RDS\\_11298\]](#page-154-2) [\[SWS\\_RDS\\_11299\]](#page-155-1) [\[SWS\\_RDS\\_11327\]](#page-156-2) [\[SWS\\_RDS\\_90314\]](#page-141-1) [\[SWS\\_RDS\\_90315\]](#page-142-0) [\[SWS\\_RDS\\_90325\]](#page-148-1) [\[SWS\\_RDS\\_90326\]](#page-149-0)

[\[SWS\\_RDS\\_10544\]](#page-43-1)

[\[SWS\\_RDS\\_90328\]](#page-148-0)

[\[SWS\\_RDS\\_12367\]](#page-153-3)

[\[SWS\\_RDS\\_12367\]](#page-153-3)

<span id="page-17-0"></span>**6 Requirements Tracing**

ment is not fulfilled by this document.

<span id="page-17-1"></span>**[FO\_RS\_IEEE1722\_-**

**00002]**

**Requirement Description Satisfied by**

IEEE1722 streams

<span id="page-17-3"></span>**[RS\_AP\_00129]** Public types defined by functional

<span id="page-17-7"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

memory allocation

IEEE1722Tp module handling of

<span id="page-17-6"></span>**[RS\_AP\_00119]** Return values / application errors [\[SWS\\_RDS\\_90315\]](#page-142-0) [\[SWS\\_RDS\\_90317\]](#page-141-0)

<span id="page-17-2"></span>**[RS\_AP\_00120]** Method and Function names [\[SWS\\_RDS\\_11292\]](#page-159-2) [\[SWS\\_RDS\\_11294\]](#page-157-1)

<span id="page-17-4"></span>**[RS\_AP\_00121]** Parameter names [\[SWS\\_RDS\\_11292\]](#page-159-2) [\[SWS\\_RDS\\_11296\]](#page-157-2)

<span id="page-17-8"></span>**[RS\_AP\_00122]** Type names [\[SWS\\_RDS\\_11291\]](#page-159-3) [\[SWS\\_RDS\\_11293\]](#page-155-2)

<span id="page-17-9"></span>**[RS\_AP\_00127]** Usage of ara::core types [\[SWS\\_RDS\\_11291\]](#page-159-3) [\[SWS\\_RDS\\_11293\]](#page-155-2)

<span id="page-17-5"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_RDS\\_11292\]](#page-159-2) [\[SWS\\_RDS\\_11295\]](#page-158-0)

5

18 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

clusters shall be designed to allow implementation without dynamic

represent a rich and modern programming environment

The following tables reference the requirements specified in the Requirements on Communication Management document [\[5\]](#page-12-7), the General Requirements specific to Adaptive Platform [\[4\]](#page-12-6), the Requirements on Identity and Access Management [\[7\]](#page-12-9), and the Requirements on IEEE1722 [\[8\]](#page-12-10), and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this require-

[\[SWS\\_RDS\\_10482\]](#page-68-0) [\[SWS\\_RDS\\_10483\]](#page-65-0) [\[SWS\\_RDS\\_10512\]](#page-28-1) [\[SWS\\_RDS\\_11303\]](#page-63-3) [\[SWS\\_RDS\\_11304\]](#page-64-0) [\[SWS\\_RDS\\_11305\]](#page-64-1) [\[SWS\\_RDS\\_11306\]](#page-65-1) [\[SWS\\_RDS\\_11312\]](#page-75-0) [\[SWS\\_RDS\\_11313\]](#page-75-1) [\[SWS\\_RDS\\_11314\]](#page-73-1) [\[SWS\\_RDS\\_11315\]](#page-74-0) [\[SWS\\_RDS\\_11316\]](#page-73-2) [\[SWS\\_RDS\\_11317\]](#page-74-1) [\[SWS\\_RDS\\_90314\]](#page-141-1) [\[SWS\\_RDS\\_90315\]](#page-142-0) [\[SWS\\_RDS\\_90316\]](#page-140-2) [\[SWS\\_RDS\\_90317\]](#page-141-0) [\[SWS\\_RDS\\_90325\]](#page-148-1) [\[SWS\\_RDS\\_90326\]](#page-149-0) [\[SWS\\_RDS\\_90327\]](#page-147-2)

[\[SWS\\_RDS\\_11294\]](#page-157-1) [\[SWS\\_RDS\\_90313\]](#page-140-1)

[\[SWS\\_RDS\\_11303\]](#page-63-3) [\[SWS\\_RDS\\_11304\]](#page-64-0) [\[SWS\\_RDS\\_11305\]](#page-64-1) [\[SWS\\_RDS\\_11306\]](#page-65-1) [\[SWS\\_RDS\\_11316\]](#page-73-2) [\[SWS\\_RDS\\_11317\]](#page-74-1)

[\[SWS\\_RDS\\_10476\]](#page-24-1) [\[SWS\\_RDS\\_10477\]](#page-24-2) [\[SWS\\_RDS\\_10478\]](#page-24-3) [\[SWS\\_RDS\\_10479\]](#page-25-2) [\[SWS\\_RDS\\_10480\]](#page-25-3) [\[SWS\\_RDS\\_10481\]](#page-63-4) [\[SWS\\_RDS\\_10482\]](#page-68-0) [\[SWS\\_RDS\\_10483\]](#page-65-0) [\[SWS\\_RDS\\_10484\]](#page-66-0) [\[SWS\\_RDS\\_10485\]](#page-70-0) [\[SWS\\_RDS\\_10486\]](#page-69-0) [\[SWS\\_RDS\\_10487\]](#page-71-0) [\[SWS\\_RDS\\_10508\]](#page-24-4) [\[SWS\\_RDS\\_10511\]](#page-28-2) [\[SWS\\_RDS\\_10512\]](#page-28-1) [\[SWS\\_RDS\\_10513\]](#page-29-2) [\[SWS\\_RDS\\_10514\]](#page-29-3) [\[SWS\\_RDS\\_10515\]](#page-29-4) [\[SWS\\_RDS\\_10516\]](#page-29-5) [\[SWS\\_RDS\\_10517\]](#page-30-2) [\[SWS\\_RDS\\_10518\]](#page-30-3) [\[SWS\\_RDS\\_10519\]](#page-30-4) [\[SWS\\_RDS\\_10520\]](#page-31-2) [\[SWS\\_RDS\\_11300\]](#page-81-1) [\[SWS\\_RDS\\_11301\]](#page-82-1) [\[SWS\\_RDS\\_11302\]](#page-82-2) [\[SWS\\_RDS\\_11303\]](#page-63-3) [\[SWS\\_RDS\\_11304\]](#page-64-0) [\[SWS\\_RDS\\_11305\]](#page-64-1) [\[SWS\\_RDS\\_11306\]](#page-65-1) [\[SWS\\_RDS\\_11307\]](#page-67-0) [\[SWS\\_RDS\\_11309\]](#page-69-1) [\[SWS\\_RDS\\_11310\]](#page-71-1) [\[SWS\\_RDS\\_11311\]](#page-72-1) [\[SWS\\_RDS\\_11312\]](#page-75-0) [\[SWS\\_RDS\\_11313\]](#page-75-1) [\[SWS\\_RDS\\_11314\]](#page-73-1) [\[SWS\\_RDS\\_11315\]](#page-74-0) [\[SWS\\_RDS\\_11316\]](#page-73-2) [\[SWS\\_RDS\\_11317\]](#page-74-1) [\[SWS\\_RDS\\_11318\]](#page-79-0) [\[SWS\\_RDS\\_11319\]](#page-78-0) [\[SWS\\_RDS\\_11320\]](#page-78-1) [\[SWS\\_RDS\\_11322\]](#page-77-0) [\[SWS\\_RDS\\_11323\]](#page-76-0) [\[SWS\\_RDS\\_11324\]](#page-80-0) [\[SWS\\_RDS\\_11325\]](#page-80-1) [\[SWS\\_RDS\\_90216\]](#page-163-2) [\[SWS\\_RDS\\_90217\]](#page-163-3) [\[SWS\\_RDS\\_90311\]](#page-139-2) [\[SWS\\_RDS\\_90321\]](#page-145-0) [\[SWS\\_RDS\\_99004\]](#page-161-1)

[\[SWS\\_RDS\\_90328\]](#page-148-0)

[\[SWS\\_RDS\\_90324\]](#page-147-1)

[\[SWS\\_RDS\\_99006\]](#page-25-4)

[\[SWS\\_RDS\\_10476\]](#page-24-1) [\[SWS\\_RDS\\_10477\]](#page-24-2) [\[SWS\\_RDS\\_10478\]](#page-24-3) [\[SWS\\_RDS\\_10479\]](#page-25-2) [\[SWS\\_RDS\\_10480\]](#page-25-3) [\[SWS\\_RDS\\_10481\]](#page-63-4) [\[SWS\\_RDS\\_10482\]](#page-68-0) [\[SWS\\_RDS\\_10483\]](#page-65-0) [\[SWS\\_RDS\\_10484\]](#page-66-0) [\[SWS\\_RDS\\_10485\]](#page-70-0) [\[SWS\\_RDS\\_10486\]](#page-69-0) [\[SWS\\_RDS\\_10487\]](#page-71-0) [\[SWS\\_RDS\\_10508\]](#page-24-4) [\[SWS\\_RDS\\_10511\]](#page-28-2) [\[SWS\\_RDS\\_10512\]](#page-28-1) [\[SWS\\_RDS\\_10513\]](#page-29-2) [\[SWS\\_RDS\\_10514\]](#page-29-3) [\[SWS\\_RDS\\_10515\]](#page-29-4) [\[SWS\\_RDS\\_10516\]](#page-29-5) [\[SWS\\_RDS\\_10517\]](#page-30-2) [\[SWS\\_RDS\\_10518\]](#page-30-3) [\[SWS\\_RDS\\_10519\]](#page-30-4) [\[SWS\\_RDS\\_10520\]](#page-31-2) [\[SWS\\_RDS\\_11300\]](#page-81-1) [\[SWS\\_RDS\\_11301\]](#page-82-1) [\[SWS\\_RDS\\_11302\]](#page-82-2) [\[SWS\\_RDS\\_11303\]](#page-63-3) [\[SWS\\_RDS\\_11304\]](#page-64-0) [\[SWS\\_RDS\\_11305\]](#page-64-1) [\[SWS\\_RDS\\_11306\]](#page-65-1) [\[SWS\\_RDS\\_11307\]](#page-67-0) [\[SWS\\_RDS\\_11309\]](#page-69-1) [\[SWS\\_RDS\\_11310\]](#page-71-1) [\[SWS\\_RDS\\_11311\]](#page-72-1) [\[SWS\\_RDS\\_11312\]](#page-75-0) [\[SWS\\_RDS\\_11313\]](#page-75-1)

5

4

**Requirement Description Satisfied by**

interaction by the ARA framework

shall provide an API to support reading and writing raw data streams that has no datatype information

InstanceSpecifier as an argument are not copyable, but at most movable.

<span id="page-18-2"></span>**[RS\_AP\_00145]** Availability of special member functions

<span id="page-18-4"></span>**[RS\_AP\_00146]** Classes whose construction requires

<span id="page-18-3"></span>**[RS\_AP\_00147]** Classes that are created with an

<span id="page-18-0"></span>**[RS\_CM\_00410]** The Communication Management

<span id="page-18-1"></span>**[RS\_CM\_00411]** Application developers shall be able

to send and receive raw binary data streams independent of the underlying network protocol

5

19 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

4

[\[SWS\\_RDS\\_11314\]](#page-73-1) [\[SWS\\_RDS\\_11315\]](#page-74-0) [\[SWS\\_RDS\\_11316\]](#page-73-2) [\[SWS\\_RDS\\_11317\]](#page-74-1) [\[SWS\\_RDS\\_11318\]](#page-79-0) [\[SWS\\_RDS\\_11319\]](#page-78-0) [\[SWS\\_RDS\\_11320\]](#page-78-1) [\[SWS\\_RDS\\_11322\]](#page-77-0) [\[SWS\\_RDS\\_11323\]](#page-76-0) [\[SWS\\_RDS\\_11324\]](#page-80-0) [\[SWS\\_RDS\\_11325\]](#page-80-1) [\[SWS\\_RDS\\_90216\]](#page-163-2) [\[SWS\\_RDS\\_90217\]](#page-163-3) [\[SWS\\_RDS\\_90311\]](#page-139-2) [\[SWS\\_RDS\\_90321\]](#page-145-0) [\[SWS\\_RDS\\_99004\]](#page-161-1) [\[SWS\\_RDS\\_99005\]](#page-24-5) [\[SWS\\_RDS\\_99006\]](#page-25-4)

[\[SWS\\_RDS\\_10476\]](#page-24-1) [\[SWS\\_RDS\\_10477\]](#page-24-2) [\[SWS\\_RDS\\_10478\]](#page-24-3) [\[SWS\\_RDS\\_10479\]](#page-25-2) [\[SWS\\_RDS\\_10480\]](#page-25-3) [\[SWS\\_RDS\\_10482\]](#page-68-0) [\[SWS\\_RDS\\_10483\]](#page-65-0) [\[SWS\\_RDS\\_10484\]](#page-66-0) [\[SWS\\_RDS\\_10485\]](#page-70-0) [\[SWS\\_RDS\\_10486\]](#page-69-0) [\[SWS\\_RDS\\_10487\]](#page-71-0) [\[SWS\\_RDS\\_10508\]](#page-24-4) [\[SWS\\_RDS\\_10511\]](#page-28-2) [\[SWS\\_RDS\\_10512\]](#page-28-1) [\[SWS\\_RDS\\_10513\]](#page-29-2) [\[SWS\\_RDS\\_10514\]](#page-29-3) [\[SWS\\_RDS\\_10515\]](#page-29-4) [\[SWS\\_RDS\\_10516\]](#page-29-5) [\[SWS\\_RDS\\_10517\]](#page-30-2) [\[SWS\\_RDS\\_10518\]](#page-30-3) [\[SWS\\_RDS\\_10519\]](#page-30-4) [\[SWS\\_RDS\\_10520\]](#page-31-2) [\[SWS\\_RDS\\_11300\]](#page-81-1) [\[SWS\\_RDS\\_11301\]](#page-82-1) [\[SWS\\_RDS\\_11302\]](#page-82-2) [\[SWS\\_RDS\\_11303\]](#page-63-3) [\[SWS\\_RDS\\_11304\]](#page-64-0) [\[SWS\\_RDS\\_11305\]](#page-64-1) [\[SWS\\_RDS\\_11306\]](#page-65-1) [\[SWS\\_RDS\\_11307\]](#page-67-0) [\[SWS\\_RDS\\_11309\]](#page-69-1) [\[SWS\\_RDS\\_11310\]](#page-71-1) [\[SWS\\_RDS\\_11312\]](#page-75-0) [\[SWS\\_RDS\\_11313\]](#page-75-1) [\[SWS\\_RDS\\_11314\]](#page-73-1) [\[SWS\\_RDS\\_11315\]](#page-74-0) [\[SWS\\_RDS\\_11316\]](#page-73-2) [\[SWS\\_RDS\\_11317\]](#page-74-1) [\[SWS\\_RDS\\_11318\]](#page-79-0) [\[SWS\\_RDS\\_11319\]](#page-78-0) [\[SWS\\_RDS\\_11320\]](#page-78-1) [\[SWS\\_RDS\\_11322\]](#page-77-0) [\[SWS\\_RDS\\_11323\]](#page-76-0) [\[SWS\\_RDS\\_11324\]](#page-80-0) [\[SWS\\_RDS\\_11325\]](#page-80-1) [\[SWS\\_RDS\\_90216\]](#page-163-2) [\[SWS\\_RDS\\_99004\]](#page-161-1) [\[SWS\\_RDS\\_99005\]](#page-24-5)

[\[SWS\\_RDS\\_10525\]](#page-33-1) [\[SWS\\_RDS\\_10526\]](#page-36-0) [\[SWS\\_RDS\\_10527\]](#page-36-1) [\[SWS\\_RDS\\_10528\]](#page-36-2) [\[SWS\\_RDS\\_10529\]](#page-37-0) [\[SWS\\_RDS\\_10530\]](#page-37-1) [\[SWS\\_RDS\\_10531\]](#page-38-0) [\[SWS\\_RDS\\_10532\]](#page-38-1) [\[SWS\\_RDS\\_10533\]](#page-38-2) [\[SWS\\_RDS\\_10534\]](#page-39-0) [\[SWS\\_RDS\\_10535\]](#page-39-1) [\[SWS\\_RDS\\_10536\]](#page-39-2) [\[SWS\\_RDS\\_10537\]](#page-40-2) [\[SWS\\_RDS\\_10538\]](#page-40-3) [\[SWS\\_RDS\\_10539\]](#page-40-4) [\[SWS\\_RDS\\_10541\]](#page-41-3) [\[SWS\\_RDS\\_10545\]](#page-44-0) [\[SWS\\_RDS\\_10546\]](#page-46-0) [\[SWS\\_RDS\\_10547\]](#page-46-1) [\[SWS\\_RDS\\_10548\]](#page-47-0) [\[SWS\\_RDS\\_10549\]](#page-47-1) [\[SWS\\_RDS\\_10550\]](#page-48-0) [\[SWS\\_RDS\\_10551\]](#page-48-1) [\[SWS\\_RDS\\_10552\]](#page-49-0) [\[SWS\\_RDS\\_10553\]](#page-49-1) [\[SWS\\_RDS\\_10554\]](#page-49-2) [\[SWS\\_RDS\\_10555\]](#page-49-3) [\[SWS\\_RDS\\_10556\]](#page-49-4) [\[SWS\\_RDS\\_10557\]](#page-50-0) [\[SWS\\_RDS\\_10558\]](#page-50-1) [\[SWS\\_RDS\\_10559\]](#page-51-0) [\[SWS\\_RDS\\_10560\]](#page-51-1) [\[SWS\\_RDS\\_10561\]](#page-52-0) [\[SWS\\_RDS\\_10562\]](#page-53-0) [\[SWS\\_RDS\\_10563\]](#page-53-1) [\[SWS\\_RDS\\_10564\]](#page-54-0) [\[SWS\\_RDS\\_10565\]](#page-54-1) [\[SWS\\_RDS\\_10566\]](#page-55-0) [\[SWS\\_RDS\\_10567\]](#page-56-0) [\[SWS\\_RDS\\_10568\]](#page-56-1) [\[SWS\\_RDS\\_10569\]](#page-58-0) [\[SWS\\_RDS\\_10570\]](#page-59-3) [\[SWS\\_RDS\\_10571\]](#page-59-4) [\[SWS\\_RDS\\_90225\]](#page-83-3) [\[SWS\\_RDS\\_90226\]](#page-83-4) [\[SWS\\_RDS\\_90227\]](#page-84-1) [\[SWS\\_RDS\\_90228\]](#page-84-2) [\[SWS\\_RDS\\_90229\]](#page-106-2) [\[SWS\\_RDS\\_90230\]](#page-106-3) [\[SWS\\_RDS\\_90231\]](#page-107-0) [\[SWS\\_RDS\\_90232\]](#page-108-1) [\[SWS\\_RDS\\_90233\]](#page-108-2) [\[SWS\\_RDS\\_90234\]](#page-109-2) [\[SWS\\_RDS\\_90235\]](#page-110-0) [\[SWS\\_RDS\\_90236\]](#page-113-0) [\[SWS\\_RDS\\_90237\]](#page-109-3) [\[SWS\\_RDS\\_90238\]](#page-111-0) [\[SWS\\_RDS\\_90239\]](#page-113-1)

5

5

20 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

4

**Requirement Description Satisfied by**

shall provide TCP/IP Sockets as network protocol for Raw Data

<span id="page-19-0"></span>**[RS\_CM\_00412]** The Communication Management

Streams

<span id="page-19-1"></span>**[RS\_CM\_00413]** Support of IEEE1722 Stream handling

4

[\[SWS\\_RDS\\_90240\]](#page-111-1) [\[SWS\\_RDS\\_90241\]](#page-112-0) [\[SWS\\_RDS\\_90242\]](#page-114-1) [\[SWS\\_RDS\\_90243\]](#page-85-1) [\[SWS\\_RDS\\_90244\]](#page-95-0) [\[SWS\\_RDS\\_90245\]](#page-86-1) [\[SWS\\_RDS\\_90246\]](#page-96-1) [\[SWS\\_RDS\\_90247\]](#page-94-0) [\[SWS\\_RDS\\_90248\]](#page-90-0) [\[SWS\\_RDS\\_90249\]](#page-92-0) [\[SWS\\_RDS\\_90250\]](#page-87-0) [\[SWS\\_RDS\\_90251\]](#page-90-1) [\[SWS\\_RDS\\_90252\]](#page-92-1) [\[SWS\\_RDS\\_90253\]](#page-93-0) [\[SWS\\_RDS\\_90254\]](#page-86-2) [\[SWS\\_RDS\\_90255\]](#page-91-0) [\[SWS\\_RDS\\_90256\]](#page-89-0) [\[SWS\\_RDS\\_90257\]](#page-88-0) [\[SWS\\_RDS\\_90258\]](#page-94-1) [\[SWS\\_RDS\\_90259\]](#page-88-1) [\[SWS\\_RDS\\_90260\]](#page-96-2) [\[SWS\\_RDS\\_90261\]](#page-97-1) [\[SWS\\_RDS\\_90262\]](#page-102-0) [\[SWS\\_RDS\\_90263\]](#page-104-0) [\[SWS\\_RDS\\_90264\]](#page-101-0) [\[SWS\\_RDS\\_90265\]](#page-103-0) [\[SWS\\_RDS\\_90266\]](#page-100-0) [\[SWS\\_RDS\\_90267\]](#page-100-1) [\[SWS\\_RDS\\_90268\]](#page-102-1) [\[SWS\\_RDS\\_90269\]](#page-104-1) [\[SWS\\_RDS\\_90270\]](#page-98-1) [\[SWS\\_RDS\\_90271\]](#page-99-0) [\[SWS\\_RDS\\_90272\]](#page-98-2) [\[SWS\\_RDS\\_90273\]](#page-105-1) [\[SWS\\_RDS\\_90274\]](#page-138-1) [\[SWS\\_RDS\\_90275\]](#page-139-3) [\[SWS\\_RDS\\_90276\]](#page-127-2) [\[SWS\\_RDS\\_90277\]](#page-127-3) [\[SWS\\_RDS\\_90278\]](#page-137-1) [\[SWS\\_RDS\\_90279\]](#page-128-0) [\[SWS\\_RDS\\_90280\]](#page-131-0) [\[SWS\\_RDS\\_90281\]](#page-129-0) [\[SWS\\_RDS\\_90282\]](#page-130-0) [\[SWS\\_RDS\\_90283\]](#page-135-0) [\[SWS\\_RDS\\_90284\]](#page-132-0) [\[SWS\\_RDS\\_90285\]](#page-135-1) [\[SWS\\_RDS\\_90286\]](#page-136-0) [\[SWS\\_RDS\\_90287\]](#page-131-1) [\[SWS\\_RDS\\_90288\]](#page-129-1) [\[SWS\\_RDS\\_90289\]](#page-134-0) [\[SWS\\_RDS\\_90290\]](#page-133-0) [\[SWS\\_RDS\\_90291\]](#page-133-1) [\[SWS\\_RDS\\_90292\]](#page-137-2) [\[SWS\\_RDS\\_90293\]](#page-115-2) [\[SWS\\_RDS\\_90294\]](#page-117-0) [\[SWS\\_RDS\\_90295\]](#page-116-0) [\[SWS\\_RDS\\_90296\]](#page-120-0) [\[SWS\\_RDS\\_90297\]](#page-119-0) [\[SWS\\_RDS\\_90298\]](#page-121-0) [\[SWS\\_RDS\\_90299\]](#page-117-1) [\[SWS\\_RDS\\_90300\]](#page-121-1) [\[SWS\\_RDS\\_90301\]](#page-118-0) [\[SWS\\_RDS\\_90302\]](#page-115-3) [\[SWS\\_RDS\\_90303\]](#page-119-1) [\[SWS\\_RDS\\_90304\]](#page-122-1) [\[SWS\\_RDS\\_90305\]](#page-123-2) [\[SWS\\_RDS\\_90306\]](#page-124-0) [\[SWS\\_RDS\\_90307\]](#page-125-0) [\[SWS\\_RDS\\_90308\]](#page-123-3) [\[SWS\\_RDS\\_90309\]](#page-125-1) [\[SWS\\_RDS\\_90310\]](#page-126-1) [\[SWS\\_RDS\\_90311\]](#page-139-2) [\[SWS\\_RDS\\_90312\]](#page-144-0) [\[SWS\\_RDS\\_90313\]](#page-140-1) [\[SWS\\_RDS\\_90314\]](#page-141-1) [\[SWS\\_RDS\\_90315\]](#page-142-0) [\[SWS\\_RDS\\_90316\]](#page-140-2) [\[SWS\\_RDS\\_90317\]](#page-141-0) [\[SWS\\_RDS\\_90318\]](#page-142-1) [\[SWS\\_RDS\\_90319\]](#page-143-0) [\[SWS\\_RDS\\_90320\]](#page-146-1) [\[SWS\\_RDS\\_90321\]](#page-145-0) [\[SWS\\_RDS\\_90322\]](#page-146-2) [\[SWS\\_RDS\\_90323\]](#page-151-0) [\[SWS\\_RDS\\_90324\]](#page-147-1) [\[SWS\\_RDS\\_90325\]](#page-148-1) [\[SWS\\_RDS\\_90326\]](#page-149-0) [\[SWS\\_RDS\\_90327\]](#page-147-2) [\[SWS\\_RDS\\_90328\]](#page-148-0) [\[SWS\\_RDS\\_90329\]](#page-149-1) [\[SWS\\_RDS\\_90330\]](#page-150-0) [\[SWS\\_RDS\\_90331\]](#page-152-0)

[\[SWS\\_RDS\\_90332\]](#page-152-1)

[\[SWS\\_RDS\\_90215\]](#page-27-3)

[\[SWS\\_RDS\\_90212\]](#page-26-1)

[\[SWS\\_RDS\\_90211\]](#page-26-0) [\[SWS\\_RDS\\_90212\]](#page-26-1) [\[SWS\\_RDS\\_90213\]](#page-27-1) [\[SWS\\_RDS\\_90214\]](#page-27-2)

[\[SWS\\_RDS\\_10540\]](#page-40-5) [\[SWS\\_RDS\\_90007\]](#page-25-5)

[\[SWS\\_RDS\\_10540\]](#page-40-5) [\[SWS\\_RDS\\_90007\]](#page-25-5)

[\[SWS\\_RDS\\_10540\]](#page-40-5) [\[SWS\\_RDS\\_90007\]](#page-25-5)

4

**Requirement Description Satisfied by**

<span id="page-20-3"></span>**[RS\_CM\_00801]** Secure communication shall be

<span id="page-20-0"></span>**[RS\_IAM\_00006]** Access control policies shall be

<span id="page-20-2"></span>**[RS\_IAM\_00010]** Adaptive applications shall only be

<span id="page-20-1"></span>**[RS\_IAM\_00007]** The Adaptive Platform

<span id="page-20-4"></span>**[RS\_CM\_00803]** The assignment of communication to

configurable

available to the PDP

control decisions

when authorized

transmitted using secure channels

specific secure channels shall be

Foundation shall provide access

able to use AUTOSAR Resources

**Table 6.1: Requirements Tracing**

21 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-21-0"></span>**7 Functional specification**

<span id="page-21-2"></span>**7.1.1 Raw Data Streaming Interface**

from clients).

<span id="page-21-1"></span>**7.1 Raw Data Streaming using IP based protocols (network layer)**

The operations of the interface are synchronous. The default behavior is blocking, but a timeout handling shall be implemented to return the call with an error if the operation takes too long. The timeout values are applied as parameters to each operation. See

The configuration of the Raw Data Streams is done by specifying credentials and parameters for the socket connections that shall be used for the Raw Data Stream, using [RawDataStreamMapping](#page-177-0) and [EthernetRawDataStreamMapping](#page-168-0). The model el-

Secure communication can be achieved by applying TLS or IPSec protocols in the middleware. Also access control imposed by the IAM can be applied for Raw Data Streams. All security functions are configurable in the deployment and mapping model

All security functions (TLS, IPSec, IAM) are configurable in the deployment and mapping model of Raw Data Streaming Interface, see *TPS\_ManifestSpecification* [\[9\]](#page-12-11).

An application can use the Raw Data Streaming API both as a client (connecting to a listening Raw Data Streaming service) or server (waiting for incoming connections

<span id="page-21-3"></span>**Figure 7.1: Raw Data Stream Logical View.**

22 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Figure [7.1](#page-21-3) shows the logical view of the usage of RawDataStream instances.

the description for each operation below on how the timeout handling is applied.

ements and the parameters are described in *TPS\_ManifestSpecification* [\[9\]](#page-12-11).

of Raw Data Streaming Interface, see *TPS\_ManifestSpecification* [\[9\]](#page-12-11).

<span id="page-22-0"></span>**7.1.1.1 Use cases**

different use cases.

socket connection.

ing raw data on a socket connection.

Currently the use cases in fig [7.2](#page-23-0) are supported.

The RawDataStream interface can be used in the following set-ups:

• Client (connect to) to an external non-AUTOSAR sensor providing raw data on a

• Server (wait for a connection from) for an external non-AUTOSAR sensor provid-

• Client or Server for another AUTOSAR external RawDataStream instance.

RawDataStream socket connections can be setup for UDP or TCP, Unicast or Multicast.

See chapter [10](#page-161-0) for information on the ethernet socket configuration parameters for the

23 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-23-0"></span>**Figure 7.2: The currently supported use cases for Raw Data Streams, and which artifacts**

24 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**in the Deployment model that shall be used to configure the different use cases**

For the IP based Raw Data Stream C++ API reference, see chapter [8.1](#page-63-0) ["Header: ara/](#page-63-0)

dTo open a RawDataStream connection a RawDataStream instance is created. The constructor creates the necessary socket data structures for RawDataStream Communication, using the artifacts specified in the mapped [EthernetRawDataStream-](#page-168-1)

The functionality of a RawDataStream for Client communication is realized in these four operations: Connect, Shutdown, ReadData and WriteData. A RawDataStream for Server Communication is realized in these four operations: WaitForConnection,

dEach invocation of the Connect operation for a TCP socket connection shall establish a communication link with a remote server that is listening for socket connections, The socket created in the RawDataStream instance shall be used for the connection. For

dEach invocation of the WaitForConnection operation shall wait for and accept incoming requests for establishment of a TCP communication link with a connecting remote client. The socket created and prepared in the RawDataStream instance shall be used for the connection. For UDP socket connections WaitForConnection shall do nothing.c

dEach invocation of the Shutdown operation shall destroy the communication link for

dIf the destructor is executed on an instance on which no Shutdown operation has been performed, the destructor shall perform Shutdown internally before the object is

25 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-24-0"></span>**7.1.2 Raw Data Streaming**

<span id="page-24-1"></span>**[SWS\_RDS\_10476] Defining a RawDataStream**

Shutdown, ReadData and WriteData.

<span id="page-24-2"></span>**[SWS\_RDS\_10477] Connect stream link**

UDP socket connections Connect shall do nothing.c

<span id="page-24-5"></span>**[SWS\_RDS\_99005] Wait for incoming connections** *Upstream requirements:* [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

<span id="page-24-3"></span>**[SWS\_RDS\_10478] Shutdown stream link**

the stream.c

destroyed.c

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

<span id="page-24-4"></span>**[SWS\_RDS\_10508] Destructor behavior when Shutdown stream link**

[ClientMapping](#page-168-1) and [EthernetRawDataStreamServerMapping](#page-169-0).c

[rds/raw\\_data\\_stream.h"](#page-63-0).

<span id="page-25-2"></span>**[SWS\_RDS\_10479] Read data from stream**

<span id="page-25-3"></span>**[SWS\_RDS\_10480] Write data to stream**

the order cannot be guaranteed.c

<span id="page-25-1"></span>**7.1.3.1 Access Control via IAM**

[\[SWS\\_RDS\\_10482\]](#page-68-0))

[\[SWS\\_RDS\\_11312\]](#page-75-0))

<span id="page-25-0"></span>**7.1.3 Security**

dIf a [Process](#page-176-0) calls

or

<span id="page-25-4"></span>**[SWS\_RDS\_99006] Timeout handling**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411](#page-18-1)

be restored to the same as before the call was made.c

<span id="page-25-5"></span>**[SWS\_RDS\_90007] Restrictions on using RawDataStreams** *Upstream requirements:* [RS\\_IAM\\_00006,](#page-20-0) [RS\\_IAM\\_00007,](#page-20-1) [RS\\_IAM\\_00010](#page-20-2)

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

function, together with the actual number of bytes transferred.c

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

dEach invocation of the ReadData operation shall request to read a number of bytes from the stream. The read data shall be moved to a buffer returned as result from the

dEach invocation of the WriteData operation shall request to write a number of bytes to the stream and send it out on the socket connection. The actual number of bytes transferred shall be returned. It shall be possible to apply a timeout value for the operation. The operation shall write the data to the socket or internal buffer, and then return with the number of bytes written. For efficiency, the Write operation does not wait until data is actually sent on the bus, but the TCP data flow handling shall make sure that data is transmitted and received in the correct order. For UDP connections

dFor all Connect, WaitForConnection, Read and Write RawDataStream operations a timeout value can be specified via a parameter in runtime. If no timeout parameter is given the operation shall block. If a timeout value is specified, and the operation does not finish within the specified time, an error code RawErrc::kCommunicationTimeout shall be returned and the technical state of the RawDataStream connection shall

• the RawDataStreamClient::Create() constructor (see

• the RawDataStreamServer::Create() constructor (see

26 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

providing an InstanceSpecifier that does not identify a [RPortPrototype](#page-176-1) referenced by a [RawDataStreamMapping](#page-177-0) in the role [portPrototype](#page-178-0), that is mapped to the requesting [Process](#page-176-0) in the role [process](#page-178-1), then this shall be treated as a violation.

Raw Data Strem communication can be transported via TCP and UDP. Therefore different security mechanisms is available to secure the communication. The following

**7.1.3.1.2 Creation and use of secure channels for Raw Data Streaming**

<span id="page-26-0"></span>**[SWS\_RDS\_90211] Secure UDP and TCP channel creation for TLS and DTLS**

dThe Raw Data Stream software shall create secure UDP and TCP channels according to the input for all [TlsSecureComProps](#page-178-2) as part of the [EthernetRawDataS-](#page-168-0)

dAll communication triggered by a RawDataStream shall be sent via the respective secure channel according to the input. The appropriate secure channel is defined in the [TlsSecureComProps](#page-178-2) as part of the [EthernetRawDataStreamMapping](#page-168-0) that is

A (D)TLS secure channel may provide authenticity, integrity and confidentiality which

• TLS\_PSK\_WITH\_NULL\_SHA256 for authentic communication (see [RFC5487])

27 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The TLS and DTLS implementation should support the following cipher suites:

c

**7.1.3.1.1 Secure Communication**

• TLS 1.2 (see [RFC5246])

• DTLS 1.2 (see [RFC6347])

*Upstream requirements:* [RS\\_CM\\_00801](#page-20-3)

<span id="page-26-1"></span>**[SWS\_RDS\_90212] Using secure TLS, DTLS channels**

mapped to an [EthernetCommunicationConnector](#page-166-0).c

*Upstream requirements:* [RS\\_CM\\_00801,](#page-20-3) [RS\\_CM\\_00803](#page-20-4)

**7.1.3.1.3 (D)TLS for Raw Data Streaming**

may be used with raw data streaming.

• IPSec

[treamMapping](#page-168-0).c

security protocols are currently supported:

• TLS\_PSK\_WITH\_AES\_128\_GCM\_SHA256 for confidential communication (see

<span id="page-27-1"></span>**[SWS\_RDS\_90213] TLS secure channel for raw data streams using reliable trans-**

• a [TlsSecureComProps](#page-178-2) instance is part of a [EthernetRawDataStreamMap](#page-168-0)[ping](#page-168-0) and is configured for transmission over "tcp" by assigning a [localTcpPort](#page-168-2)

<span id="page-27-2"></span>**[SWS\_RDS\_90214] DTLS secure channel for methods using unreliable transport**

• a [TlsSecureComProps](#page-178-2) instance is part of a [EthernetRawDataStreamMap](#page-168-0)[ping](#page-168-0) and is configured for transmission over "udp" by assigning a [localUdp-](#page-168-3)

<span id="page-27-3"></span>**[SWS\_RDS\_90215] IPsec secure channel between communication nodes and Transport of Raw Data Stream communication over an IPsec security association**

dAn IPsec secure channel shall be created and used according to the requirements and constraints specified in [SWS\_CM\_90117] and [SWS\_CM\_90118], (see [\[10,](#page-12-12) SWS Communication Management]), by applying the [EthernetRawDataStreamMapping](#page-168-0) to map to the [EthernetCommunicationConnector](#page-166-0) that in turn references a [Net-](#page-175-0)

28 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[RFC5487])

*Upstream requirements:* [RS\\_CM\\_00801](#page-20-3)

*Upstream requirements:* [RS\\_CM\\_00801](#page-20-3)

*Upstream requirements:* [RS\\_CM\\_00801](#page-20-3)

<span id="page-27-0"></span>**7.1.4 Raw Data Stream Interfaces**

[workEndpoint](#page-175-0) that contains an [IPSecConfig](#page-174-0).c

See chapter [7.1.1.1](#page-22-0) for the different use cases that are supported.

dA TLS secure channel shall be created and used if

in the [EthernetRawDataStreamMapping](#page-168-0)

dA DTLS secure channel shall be created and used if:

[Port](#page-168-3) in the [EthernetRawDataStreamMapping](#page-168-0)

**port**

c

c

<span id="page-28-0"></span>**7.1.4.1 Creation of a RawDataStream**

RawDataStreamClient (for 1:1 use cases).

for the instance.

in the MulticastCredentials.

be used for reading data.c

(UDP or TCP) for the instance.

connections (for use case 1:1 TCP unicast).

RawDataStreamServer (for use case 1:1 UDP unicast).

unicast endpoint shall be used for writing data (for 1:1 use cases).c

<span id="page-28-2"></span>**[SWS\_RDS\_10511] Creation of RawDataStreamClient instance** *Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

<span id="page-28-1"></span>**[SWS\_RDS\_10512] Creation of RawDataStreamServer instance**

dA RawDataStream instance on the client side (RawDataStreamClient object) is created by calling the named exception-less RawDataStreamClient::Create() constructor takes an instance Specifier qualifying the wanted network binding and parameters

If Remote Unicast Credentials (TCP or UDP) are defined for the client, the constructor shall create an endpoint for the communication, and store the handle in the created RawDataStreamClient object, to be used in the Read- and Write-operations for the

If Multicast Credentials (UDP) are defined for the client, the constructor shall create an endpoint for the communication, bind and join the multicast address and port specified

For 1:N use cases this endpoint shall be used when RawDataStreamsClient.ReadData() is called, otherwise (for 1:1 use cases), the unicast endpoint shall

dA RawDataStream instance on the server side (RawDataStreamServer object) is created by calling the named exception-less RawDataStreamServer::Create() constructor that takes an instance Specifier qualifying the wanted network credentials

A socket shall be created and bound to the address and port specified in the local credentials. In case of TCP it shall also mark the socket as passive and listen for

If Remote Unicast Credentials (UDP) are defined for the server, the constructor shall create an endpoint for the communication, and store the handle in the created Raw-DataStreamServer object, to be used in the Read and Write- operations for the

If Multicast Credentials (UDP) are defined for the server, the constructor shall create an endpoint for the remote communication, bind and join the multicast address and port specified in the MulticastCredentials. In this case, this endpoint shall be used when RawDataStreams Server.WriteData() is called (for 1:N use cases), otherwise the

29 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145](#page-18-2)

<span id="page-29-0"></span>**7.1.4.2 Set up a RawDataStream connection**

connection shall be initialized here.c

the TCP server.

action.c

<span id="page-29-2"></span>**[SWS\_RDS\_10513] Setup RawDataStreamClient connection** *Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

dThe RawDataStreamClient::Connect() function sets up a unicast socket connection for the RawDataStream defined by the instance, and establishes a connection to

In the case of UDP, no connection is established. Incoming and outgoing packets are restricted to the specified address. The socket endpoints and attributes are specified in the manifest which is accessed through the InstanceSpecifer provided in the constructor. If TLS security protocol is configured for the socket connection, the TLS/DTLS

<span id="page-29-3"></span>**[SWS\_RDS\_10514] Connect RawDataStreamServer to incoming connection**

dThe RawDataStreamServer::WaitForConnection() function enables to setup the Raw-

For TCP the constructor marks the socket as ready to accept connection requests from a client, and WaitForConnection() waits to accept an incoming connection request.

In the case of UDP, no connection is established, and the operation shall return with no

dThe RawDataStreamClient::ShutDown() function closes the socket connection for the RawDataStream defined by the instance. Both the receiving and the sending part of

For TCP, the full-duplex connection shall be shut down disallowing further receptions

dThe RawDataStreamServer::ShutDown() function closes the socket connection for the RawDataStream defined by the instance. Both the receiving and the sending part

30 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

DataStreamServer instance for incoming connections.

<span id="page-29-1"></span>**7.1.4.3 Shutdown of a RawDataStream connection**

the socket connection shall be shut down.

and transmissions, before closing the socket.c

of the socket connection shall be shut down.

<span id="page-29-4"></span>**[SWS\_RDS\_10515] Shutdown RawDataStreamClient connection** *Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

<span id="page-29-5"></span>**[SWS\_RDS\_10516] Shutdown RawDataStreamServer connection** *Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

For TCP, the full-duplex connection shall be shut down disallowing further receptions

dThe RawDataStreamClient::ReadData() function requests to read a number of bytes of data from the socket connection for the RawDataStream defined by the instance.

If Multicast Credentials are defined for the client, the data shall be read from the multicast socket created in the constructor (for 1:N use cases), otherwise the data shall be read from the unicast TCP socket connection set up in Connect() (for 1:1 TCP unicast use case), or the unicast UDP socket created in the constructor (for 1:1 UDP unicast

For efficiency, the zero-copy semantics of std::unique\_ptr is used, which means that the ownership of the allocated memory of the read data is transferred to the application in

dThe RawDataStreamServer::ReadData() function requests to read a number of bytes of data from the Unicast socket connection for the RawDataStream defined by the

For efficiency, the zero-copy semantics of std::unique\_ptr is used, which means that the ownership of the allocated memory of the read data is transferred to the application in

dThe RawDataStreamClient::WriteData() function requests to write of a number of bytes to the the socket connection for the RawDataStream defined by the instance

If Multicast Credentials are defined for the client reading of data, a single socket can be used for both multicast reading and unicast writing (for use case 1:N UDP + 1:1

31 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-30-3"></span>**[SWS\_RDS\_10518] Read data from a RawDataStreamServer connection**

<span id="page-30-4"></span>**[SWS\_RDS\_10519] Write data to a RawDataStreamClient connection**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

<span id="page-30-1"></span>**7.1.4.5 Write data to a RawDataStream connection**

<span id="page-30-2"></span>**[SWS\_RDS\_10517] Read data from a RawDataStreamClient connection**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

and transmissions, before closing the socket.c

use case).

instance.

the Read DataResult.data value.c

the ReadDataResult.data value.c

(for 1:1 use cases).

<span id="page-30-0"></span>**7.1.4.4 Read data from a RawDataStream connection**

UDP, Server sends data via multicast, and a client sends control data via unicast). For

dThe RawDataStreamClient::WriteData() function requests to write a number of bytes

If Remote Multicast Credentials are defined for the server, the data shall be written to the multicast socket created in the constructor (for 1:N use cases). Otherwise in case of TCP, the data shall be written to the unicast socket connection set up in WaitFor-

In case of UDP the data shall be written to the unicast socket created in the constructor

<span id="page-31-6"></span><span id="page-31-5"></span><span id="page-31-4"></span><span id="page-31-3"></span><span id="page-31-0"></span>**7.2 Raw Data Streaming using IEEE1722 protocol (data link layer)**

The operations of the Raw Data Streaming interface using IEEE1722 protocol are syn-

The configuration of the [Raw Data Stream](#page-6-1)s using IEEE1722 protocol is done by specifying parameters for the data link layer socket connections that shall be used for the communication via an [IEEE1722 stream](#page-31-3), using [RawDataStreamMapping](#page-177-0) and [EthernetMacRawDataStreamMapping](#page-167-0). The model elements and the parameters

Secure communication can be achieved by using MACSec protocols in the middleware. Also access control imposed by the IAM can be applied for Raw Data Streams. All security functions (MACSec, IAM) are configurable in the deployment and mapping

An application can use the Raw Data Streaming API both as a [IEEE1722 stream](#page-31-4) [consumer](#page-31-4) (consuming data from an [IEEE1722 stream](#page-31-3)) or [IEEE1722 stream](#page-31-5)

Figure [7.3](#page-32-1) shows the logical view of the usage of Raw Data Streaming instances using

32 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

model of Raw Data Streaming Interface, see *TPS\_ManifestSpecification* [\[9\]](#page-12-11).

efficiency, the zero-copy semantics of std::unique\_ptr is used.c

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

For efficiency, the zero-copy semantics of std::unique\_ptr is used.c

chronous and therefore performed as blocking operation calls.

Connection() (for 1:1 TCP unicast use case ).

<span id="page-31-1"></span>**7.2.1 Raw Data Streaming Interface**

are described in *TPS\_ManifestSpecification* [\[9\]](#page-12-11).

[producer](#page-31-5) (producing data for an [IEEE1722 stream](#page-31-3)).

(1:1 UDP unicast).

IEEE1722 protocol.

<span id="page-31-2"></span>**[SWS\_RDS\_10520] Write data to a RawDataStreamServer connection**

to the the socket connection for the RawDataStream defined by the instance.

<span id="page-32-1"></span>**Figure 7.3: IEEE1722 Raw Data Stream Logical View.**

The Raw data stream interface supporting IEEE1722 protocol can be used in the

[stream](#page-31-3) via a data link layer socket connection.

protocol. Currently the following use cases are supported:

via a data link layer socket connection.

consumed by one display)

it consumed by multiple speakers)

• [IEEE1722 stream consumer](#page-31-4) which consumes data from an [IEEE1722](#page-31-3)

• [IEEE1722 stream producer](#page-31-5) which produces data to an [IEEE1722 stream](#page-31-3)

• 1:1 communication mapping, where one [IEEE1722 stream producer](#page-31-5) and one [IEEE1722 stream consumer](#page-31-4) is connected to one [IEEE1722 stream](#page-31-3) (e.g. video stream, where data is produced by one video device and data is

• 1:n communication mapping, where one [IEEE1722 stream producer](#page-31-5) and multiple [IEEE1722 stream consumer](#page-31-4)s are connected to one [IEEE1722](#page-31-3) [stream](#page-31-3) (e.g. audio stream, where data is produced by a audio device and data

• n:1 communication mapping, where multiple [IEEE1722 stream producer](#page-31-5) and one [IEEE1722 stream consumer](#page-31-4)s are connected to one [IEEE1722](#page-31-3)

33 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Data link layer sockets can be setup for a communication based on the IEEE1722

<span id="page-32-0"></span>**7.2.1.1 Use cases**

following set-ups:

[stream](#page-31-3) (e.g. sensor fusion stream, where data is produced by multiple radar

• n:m communication mapping, where multiple [IEEE1722 stream producer](#page-31-5) and multiple [IEEE1722 stream consumer](#page-31-4) are connected to one [IEEE1722](#page-31-3) [stream](#page-31-3) (e.g. CAN frames from multiple buses of zone A are collected and transferred as IEEE1722 ACF encapsulated messages via an [IEEE1722 stream](#page-31-3) (producer) and forwarded via an Ethernet switched network to multiple buses of

[IEEE1722RawDataStream](#page-31-6) communication is statically configured via the Deployment model as part of the Service Instance Manifest. The communication via IEEE1722 streams is stateless and driven unidirectionally between IEEE1722RawDataStreamProducer (source) and IEEE1722RawDataStreamConsumer (destination). An application, which need to consume data via an IEEE1722 stream, need to create an instances of IEEE1722RawDataStreamConsumer. An application, which need to produce data and forward it via an IEEE1722 stream, need to create an instances of IEEE1722RawDataStreamProducer. An instance for an IEEE1722RawDataStreamConsumer is created from the template class ara::rds::IEEE1722RawDataStreamConsumer (see [\[SWS\\_RDS\\_90311\]](#page-139-2)), and an instance for an IEEE1722RawDataStreamProducer is created from the template

class ara::rds::IEEE1722RawDataStreamProducer (see [\[SWS\\_RDS\\_90322\]](#page-146-2)).

IEEE1722 subtype that is supported by AUTOSAR (see [Section](#page-83-0) [8.2\)](#page-83-0):

• class ara::rds::IEEE1722Datagram61883\_IIDC

• class ara::rds::IEEE1722DatagramAAF

• class ara::rds::IEEE1722DatagramTSCF

• class ara::rds::IEEE1722DatagramRVF

• class ara::rds::IEEE1722DatagramCRF

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

• class ara::rds::IEEE1722DatagramNTSCF

The type for the template class could be one of the classes, which represent an

<span id="page-33-1"></span>**[SWS\_RDS\_10525] Supported types to create an instance of IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer**

dThe creation of an instance for an IEEE1722RawDataStreamConsumer or an IEEE1722RawDataStreamProducer shall consider to use the corresponding tem-

34 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

sensors and a single data consumer fusions the data)

zone B (consumer))

<span id="page-33-0"></span>**7.2.2 Raw Data Streaming**

plate classes ara::rds::IEEE1722RawDataStreamConsumer (see [\[SWS\\_RDS\\_90311\]](#page-139-2)) or ara::rds::IEEE1722RawDataStreamProducer (see [\[SWS\\_RDS\\_90322\]](#page-146-2)), where the given type shall be one of the following classes, that represents an specific IEEE1722

The IEEE1722 subtype classes reside as subordinated leaf classes of an class inheritance hierarchy. The hierarchy represents the IEEE1722 header formats and its different variants. Figure [7.4](#page-34-0) shows the IEEE1722 subtype class inheritance hierarchy.

<span id="page-34-0"></span>**Figure 7.4: IEEE1722 subtype class inheritance hierarchy.**

Each class within the IEEE1722 subtype class inheritance hierarchy contain specific IEEE1722 header fields as member variables (e.g. ara::rds::IEEE1722DatagramAVTPDUCommonHeaderFields::avtpStreamDataSubtype (see [\[SWS\\_RDS\\_90230\]](#page-106-3))). The values of the member variables are used for different

35 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

subtype. Any other type shall be prohibited:

• class ara::rds::IEEE1722DatagramAAF

• class ara::rds::IEEE1722DatagramTSCF

• class ara::rds::IEEE1722DatagramRVF

• class ara::rds::IEEE1722DatagramCRF

c

purposes:

• class ara::rds::IEEE1722DatagramNTSCF

• class ara::rds::IEEE1722Datagram61883\_IIDC

• The values of the member variables are used to create an IEEE1722 header (a.k.a. AVTPDU-header) in case an application need to produce data (Write-Data operation) via an instance of an IEEE1722RawDataStreamProducer. Some of the member variables are declared as optional. Optional member variables could be given by the application to be considered for the creation of an IEEE1722 header. This should support freedom for IEEE1722 related communiation at runtime. Therefore, the middleware has to determine the correct value for an IEEE1722 header field based on given values by application, configured value (derived from the Manifest) of the correspondng IEEE1722RawDataStreamProducer, a specified default value and the possibility to calculate missing values. Details of the expected behaviour for an IEEE1722 header creation is described in [7.2.4.2](#page-43-0) ["Produce IEEE1722 stream](#page-43-0)

• The values of the member variables are used to perform an consistency check (a.k.a. AVTPDU-header inspection) in case an application need to consume data (ReadData operation) via an instance of an IEEE1722RawDataStreamConsumer. Details of the expected behaviour for an AVTPDU-header inspection is described in [Section](#page-41-2) [7.2.4.1](#page-41-2) ["Consume IEEE1722](#page-41-2)

Each intance of an IEEE1722RawDataStreamConsumer and IEEE1722RawDataStreamProducer is identified by an unique InstanceSpecifier. The InstanceSpecifier is given to the constructor to create an specific instance of an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer.

• a data link layer socket connection is created which is based on the configuration

• the IEEE1722 related member variables (e.g. avtpStreamDataSubtype (see [\[SWS\\_RDS\\_90230\]](#page-106-3))) of the created instance are set with the value configured

Thus, each created instance identified with the InstanceSpecifier reflect the configuration of the Manifest for a specific IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer and refer to a created data link layer socket connection, using the artifacts specified in

For the C++ API reference of the [Raw Data Stream](#page-6-1) interface using IEEE1722 pro-

36 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

the mapped [IEEE1722RawDataStreamConsumerMapping](#page-171-0) and

tocol, see chapter [8.2](#page-83-0) ["Header: ara/rds/raw\\_data\\_stream\\_IEEE1722.h"](#page-83-0).

At creation of an specific instance at least the following points will be preformed:

of the Manifest that refer to the given InstanceSpecifier.

in the Manifest that refer to the given InstanceSpecifier.

[IEEE1722RawDataStreamProducerMapping](#page-172-0)

[data"](#page-43-0).

[stream data"](#page-41-2).

<span id="page-36-0"></span>**[SWS\_RDS\_10526] Prepare a local connection to an [IEEE1722RawDataStream](#page-31-6)**

dTo prepare a local connection to an [IEEE1722RawDataStream](#page-31-6), an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer instance shall be created. The constructor shall create the necessary data link layer socket for [IEEE1722RawDataStream](#page-31-6) Communication, using the artifacts specified in the mapped [IEEE1722RawDataStreamConsumerMapping](#page-171-0) and

As mentioned before, Data link layer socket connections using IEEE1722 protocol are statically configured in the Deployment model as part of the Service Instance Manifest, and used throughout the connected session for the [IEEE1722RawDataStream](#page-31-6) communication. The following configuration elements can be specified on the Deployment model of each IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer instance, identified through the Instance-

<span id="page-36-1"></span>**[SWS\_RDS\_10527] Data link layer configuration of an**

dEach IEEE1722RawDataStreamConsumer instance identified by the Instance-Specifier provided to the constructor, shall consider the following configuration ele-

• Local Data Link Layer Socket: [IEEE1722RawDataStreamConsumerMapping](#page-171-0)[.](#page-167-1) [localCommConnector](#page-167-1) and the corresponding [EthernetCommunication-](#page-166-1)[Controller](#page-166-1) referenced via [EthernetCommunicationConnector](#page-166-0).[comm-](#page-166-2)

• Socket Options: [IEEE1722RawDataStreamConsumerMapping](#page-171-0).[socketOp-](#page-167-2)

<span id="page-36-2"></span>**[SWS\_RDS\_10528] Data link layer communication configuration of an**

dFor each IEEE1722RawDataStreamConsumer instance identified by the Instance-

37 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

• IEEE1722 stream to consume data from: [IEEE1722RawDataStreamConsumerMapping](#page-171-0).[ieee1722Stream](#page-172-1)

**IEEE1722RawDataStreamConsumer using IEEE1722 protocol**

Specifier provided to the constructor, the following shall apply:

**IEEE1722RawDataStreamConsumer using IEEE1722 protocol**

ments specified on the Deployment model, if avaiable:

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

Specifier provided to the constructor.

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Status:* DRAFT

[Controller](#page-166-2)

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

[tion](#page-167-2)

c

[IEEE1722RawDataStreamProducerMapping](#page-172-0).c

• if the [IEEE1722TpConnection](#page-174-1).[destinationMacAddress](#page-174-2) referenced via [IEEE1722RawDataStreamConsumerMapping](#page-171-0).[ieee1722Stream](#page-172-1) is set, then the data link layer socket shall consider the value as destination MAC address of

• if the [IEEE1722TpConnection](#page-174-1).[vlanPriority](#page-174-3) referenced via

<span id="page-37-0"></span>**[SWS\_RDS\_10529] Data link layer configuration of an**

dEach IEEE1722RawDataStreamProducer instance identified by the Instance-Specifier provided to the constructor, shall consider the following configuration ele-

• Local Data Link Layer Socket: [IEEE1722RawDataStreamProducerMapping](#page-172-0)[.](#page-167-1) [localCommConnector](#page-167-1) and the corresponding [EthernetCommunication-](#page-166-1)[Controller](#page-166-1) referenced via [EthernetCommunicationConnector](#page-166-0).[comm-](#page-166-2)

• Socket Options: [IEEE1722RawDataStreamProducerMapping](#page-172-0).[socketOp-](#page-167-2)

<span id="page-37-1"></span>**[SWS\_RDS\_10530] Data link layer communication configuration of an**

dFor each IEEE1722RawDataStreamProducer instance identified by the Instance-

• if the [EthernetCommunicationConnector](#page-166-0).[maximumTransmissionUnit](#page-166-3) of the referenced [IEEE1722RawDataStreamProducerMapping](#page-172-0).[localComm-](#page-167-1)[Connector](#page-167-1) is set, then the data link layer socket shall consider the value as

• if the [IEEE1722TpConnection](#page-174-1).[destinationMacAddress](#page-174-2) referenced via [IEEE1722RawDataStreamProducerMapping](#page-172-0).[ieee1722Stream](#page-172-2) is set, then

38 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**IEEE1722RawDataStreamProducer using IEEE1722 protocol**

Specifier provided to the constructor, the following shall apply:

maximum transmission unit for transmitted Ethernet frames

• IEEE1722 stream to produce data to: [IEEE1722RawDataStreamProducerMapping](#page-172-0).

**IEEE1722RawDataStreamProducer using IEEE1722 protocol**

ments specified on the Deployment model, if avaiable:

[IEEE1722RawDataStreamConsumerMapping](#page-171-0).[ieee1722Stream](#page-172-1) is set, then the data link layer socket shall consider the value as VLAN priority of

expected received Ethernet frames

expected received Ethernet frames

*Status:* DRAFT

[Controller](#page-166-2)

[tion](#page-167-2)

c

[ieee1722Stream](#page-172-2)

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

c

the data link layer socket shall consider the value as destination MAC address for

[IEEE1722RawDataStreamProducerMapping](#page-172-0).[ieee1722Stream](#page-172-2) is set, then the data link layer socket shall consider the value as VLAN priority for

• if the [IEEE1722TpConnection](#page-174-1).[vlanPriority](#page-174-3) referenced via

dFor both IEEE1722RawDataStreamConsumers and IEEE1722RawDataStreamProducers a list of data link layer socket options can be defined in the attribute [socketOption](#page-167-2) to be applied to the created data link layer sockets . The options shall be specified as a list of strings. The accepted values

An example of [socketOption](#page-167-2) definition is to provide a series of "option", "value" pairs

<span id="page-38-1"></span>**[SWS\_RDS\_10532] Derive IEEE1722 protocol configuration at creation of an**

dEach IEEE1722RawDataStreamConsumer instance identified by the Instance-Specifier provided to the constructor, shall derive the IEEE1722 configuration that belongs to the [IEEE1722TpConnection](#page-174-1) which is referenced via [IEEE1722RawDataStreamConsumerMapping](#page-171-0).[ieee1722Stream](#page-172-1) specified on the Deployment model. At creation of this IEEE1722RawDataStreamConsumer instance, the member variables of this instance shall be set to the corresponding config-

<span id="page-38-2"></span>**[SWS\_RDS\_10533] Derive IEEE1722 protocol configuration at creation of an**

dEach IEEE1722RawDataStreamProducer instance identified by the InstanceSpecifier provided to the constructor, shall derive the IEEE1722 configuration that belongs to the [IEEE1722TpConnection](#page-174-1) which referenced via [IEEE1722RawDataStreamProducerMapping](#page-172-0) in the role of [IEEE1722RawDataStreamProducerMapping](#page-172-0).[ieee1722Stream](#page-172-2) specified on the Deployment model. At creation of this IEEE1722RawDataStreamProducer

39 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

for data link layer socket options, e.g.: ["Socket\_Type", "SOCK\_PACKET"]

uration values that belongs to the referenced[IEEE1722TpConnection](#page-174-1).c

transmitted Ethernet frames

transmitted Ethernet frames

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-38-0"></span>**[SWS\_RDS\_10531] Socket Options configuration**

**IEEE1722RawDataStreamConsumer instance**

**IEEE1722RawDataStreamProducer instance**

are platform specific and shall be documented by the vendor.c

c

instance, the member variables of this instance shall be set to the corresponding

<span id="page-39-0"></span>**[SWS\_RDS\_10534] Error handling if IEEE1722 protocol configuration is derived**

dEach invocation of the Create operation either of an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer shall derive the configured IEEE1722 configuration with respect to [\[SWS\\_RDS\\_10532\]](#page-38-1) and [\[SWS\\_RDS\\_10533\]](#page-38-2). If the the given type of the IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer do not match to the corresponding [IEEE1722TpConnection](#page-174-1), then it shall be handled

The functionality of a [IEEE1722RawDataStream](#page-31-6) for an IEEE1722RawDataStreamConsumer communication is realized in these three operations: Connect, Shutdown, and ReadData. The functionality of a [IEEE1722RawDataStream](#page-31-6) for an IEEE1722RawDataStreamProducer communi-

cation is realized in these three operations: Connect, Shutdown and WriteData.

<span id="page-39-1"></span>**[SWS\_RDS\_10535] Establish local communication connection to an**

dEach invocation of the Connect operation either of an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer instance shall request to establish a local communication connection to a data link layer socket. The data link layer socket created for an specific IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducerc

<span id="page-39-2"></span>**[SWS\_RDS\_10536] Error handling for establishing a local communication con-**

dIf the Connect operation either of an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer instance is invoked and the communication connection of the corresponding data link layer socket has already been established,

40 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

then the operation shall do nothing and return with kStreamAlreadyConnected.c

configuration values that belongs to the referenced [IEEE1722TpConnection](#page-174-1).c

*Status:* DRAFT

**[IEEE1722RawDataStream](#page-31-6)** *Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

**nection to an [IEEE1722RawDataStream](#page-31-6)**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

as an InstanceSpecifierMappingIntegrityViolation.c

<span id="page-40-2"></span>**[SWS\_RDS\_10537] Shutdown local communication connection to an**

dEach invocation of the Shutdown operation of an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer instance shall request to disconnect from a local communication connection via the

<span id="page-40-3"></span>**[SWS\_RDS\_10538] Error handling for shutdown a local communication connec-**

dIf the Shutdown operation either of an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer instance is invoked and the communication connection of the corresponding data link layer socket has already been disconnected,

<span id="page-40-4"></span>**[SWS\_RDS\_10539] Destructor behavior for local communication connection to**

dIf the destructor either of an IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer instance is executed where the local communication connection to the data link layer is still connected, then the destructor shall

then the operation shall do nothing and return with kStreamNotConnected.c

perform a Shutdown operation internally before the object is destroyed.c

<span id="page-40-5"></span>**[SWS\_RDS\_10540] Restrictions on using [IEEE1722RawDataStream](#page-31-6)**

• the IEEE1722RawDataStreamConsumer::Create() constructor (see

• the IEEE1722RawDataStreamProducer::Create() constructor (see

41 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_IAM\\_00006,](#page-20-0) [RS\\_IAM\\_00007,](#page-20-1) [RS\\_IAM\\_00010](#page-20-2)

**[IEEE1722RawDataStream](#page-31-6)** *Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

corresponding data link layer socket.c

**tion to an [IEEE1722RawDataStream](#page-31-6)**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Status:* DRAFT

**an [IEEE1722RawDataStream](#page-31-6)** *Status:* DRAFT

<span id="page-40-0"></span>**7.2.3 Security**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-40-1"></span>**7.2.3.1 Access Control via IAM**

*Status:* DRAFT

[\[SWS\\_RDS\\_90312\]](#page-144-0))

[\[SWS\\_RDS\\_90323\]](#page-151-0))

dIf a [Process](#page-176-0) calls the

or

providing an InstanceSpecifier that does not identify a [RPortPrototype](#page-176-1) referenced by a [RawDataStreamMapping](#page-177-0) in the role [portPrototype](#page-178-0), that is mapped to the requesting [Process](#page-176-0) in the role [process](#page-178-1), then this shall be treated as a violation.c

[IEEE1722RawDataStream](#page-31-6) communication could be secured by using MACSec protocol on the corresponding data link layer. This machnism is out of scope of the Raw

dEach invocation of the ReadData operation of an IEEE1722RawDataStreamConsumer instance shall request to read at most number of datagrams from the connected IEEE1722RawDataStream given with argument maxNumberOfDatagrams. The amount of read datagram(s) shall be moved to a buffer returned as result from the function. Only those datagrams shall be

The AVTPDU-header inspection is described in [7.2.4.1.1](#page-41-4) ["AVTPDU-header inspec-](#page-41-4)

Note: The datagram(s) are returned as ara::core::Vector configured as IEEE1722 subtype (e.g. ara::rds::IEEE1722AAFDatagram). The properties (e.g. number of returned datagrams) of the returned vector can be accessed by public member functions pro-

Inspection of the AVTPDU-header include consistency of the received AVTPDU-header fields compared to the corresponding configuration of the IEEE1722RawDataStreamConsumer instance. This is performed when the application consumes data via an IEEE1722RawDataStreamConsumer instance by invoking ReadData operation. The inspection of AVTPDU-header considers the AVTPDU-header format specified by [\[1,](#page-12-3) IEEE1722]. [\[1,](#page-12-3) IEEE1722] specify 4 different formats of the AVTPDU-header format: AVTPDU-common-header, AVTPDU-common-

42 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

data stream functional cluster and need to be established by the system.

<span id="page-41-3"></span>**[SWS\_RDS\_10541] Read data from an [IEEE1722RawDataStream](#page-31-6)**

returned, where the AVTPDU-header inspection was successfully finished.c

vided by ara::core::Vector class (e.g. <vector instance>.size)

<span id="page-41-0"></span>**7.2.3.2 Secure Communication**

<span id="page-41-1"></span>**7.2.4 Raw Data Streaming Interfaces**

*Status:* DRAFT

[tion"](#page-41-4).

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-41-4"></span>**7.2.4.1.1 AVTPDU-header inspection**

<span id="page-41-2"></span>**7.2.4.1 Consume IEEE1722 stream data**

stream-header, AVTPDU-common-control-header and AVTPDU-alternative-header. Please note, AVTPDU-common-control-header fields are not considered, since the supported IEEE1722TpStreams in AUTOSAR do not use the AVTPDU-common-

dIf an AVTPDU-header inspection is performed, then the process shall inspect the AVTPDU-common-header fields according the format specified by [\[1,](#page-12-3) IEEE1722] and

• if value of subtype field of the inspected AVTPDU-header match to the configured subtype of the IEEE1722RawDataStreamConsumer instance (see [\[SWS\\_RDS\\_90230\]](#page-106-3)), then the AVTPDU-header inspection shall proceed. Otherwise the AVTPDU-header inspection shall be aborted and the affected datagram

• if version field of the inspected AVTPDU-header match to the configured subtype of the IEEE1722RawDataStreamConsumer instance (see [\[SWS\\_RDS\\_90232\]](#page-108-1)), then the AVTPDU-header inspection shall proceed. Otherwise the AVTPDU-header inspection shall abort and discard the affected data-

<span id="page-42-1"></span>**[SWS\_RDS\_10543] Inspection of AVTPDU-common-stream-header fields**

dIf an AVTPDU-header inspection is performed, then the process shall inspect the AVTPDU-common-stream-header fields according the format specified by [\[1,](#page-12-3)

• if avtp\_timestamp field of the inspected AVTPDU-header represents a time value that is greater than the time value of the current synchronized global time, then AVTPDU-header inspection shall proceed. Otherwise the AVTPDU-header inspection shall be aborted, a presentation time violation logged and the affected

43 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-42-0"></span>**[SWS\_RDS\_10542] Inspection of AVTPDU-common-header fields**

control-header format.

*Status:* DRAFT

shall be discarded.

*Status:* DRAFT

datagram discarded.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-17-1)

IEEE1722] and consider the following consistency checks:

gram.

c

c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-17-1)

consider the following consistency checks:

<span id="page-43-1"></span>**[SWS\_RDS\_10544] Consistency checks for stream header field values of AVTP common-stream-header format, AVTP stream data subtype CRF and NTSCF**

dThe AVTPDU-header inspection shall inspect for IEEE1722 streams with either the

the header fields according the format specified by [\[1,](#page-12-3) IEEE1722] and consider the

• if sequence\_num (sequence number) increase continuously and warp around at reaching maximum value, then the AVTPDU-header inspection shall proceed. Otherwise the AVTPDU-header inspection shall proceed and the sequence num-

• if stream id field of the inspected AVTPDU-header match to the configured composite of the IEEE1722TpStreamIdMacAddress and IEEE1722TpStreamIdUniquePart at the IEEE1722RawDataStreamConsumer, then AVTPDU-header inspection shall proceed. Otherwise the AVTPDU-header inspection shall be aborted for

An application which produce data and need to transfer the data via an IEEE1722 stream has to create an IEEE1722RawDataStreamProducer instance. An IEEE1722RawDataStreamProducer instance is created via the template class ara::rds::IEEE1722RawDataStreamProducer, where the given type represents an specific IEEE1722 subtype. This IEEE1722RawDataStreamProducer instance represents the configuration of the Manifest for a specific IEEE1722RawDataStreamProducer identified with the InstanceSpecifier. The configuration values are derived to member variables of the IEEE1722RawDataStreamProducer instance when the instance is created. An application has to provide the data as ara::core::Vector, where each element of the Vector holds the information for excatly one datagram (e.g. stream data length, stream data payload ... a.s.o.). The type of a datagram need to match to the type of the IEEE1722RawDataStreamProducer instance, otherwise the datagram is skipped and not transfered as IEEE1722 stream. Therefore an application has to create an local instance of a class the corresponds to the IEEE1722 subtype for one

44 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

• IEEE1722 stream with AVTP common-stream-header format

• IEEE1722 stream of AVTP stream data subtype CRF

• IEEE1722 stream of AVTP stream data subtype NTSCF

this datagram and stream id mismatch shall be logged.

*Status:* DRAFT

following consistency checks:

c

following AVTPDU-stream properties:

ber mismatch shall be logged.

<span id="page-43-0"></span>**7.2.4.2 Produce IEEE1722 stream data**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-17-1)

datagram and set all values for non-optional member variables. Optional member variables could be set by the applicaton, if needed. All datagrams which need to be transfered via an IEEE1722 stream, need to be provided as ara::core::Vector, where each element contains information (mandatory and may optional IEEE1722 header field values) of one datagram, to the WriteData operation of the affected IEEE1722RawDataStreamProducer instance. Within the WriteData operation a complete IEEE1722 datagram (IEEE1722 header and IEEE1722 payload) of specific IEEE1722 subtype (defined by [\[1,](#page-12-3) IEEE1722]) is created. The creation process for the IEEE1722 header need to determine each mandatory IEEE1722 header field value by

• Mandatory header field values given by the application are checked, and if valid, transfererd to IEEE1722 header field values of the created IEEE1722 stream

• Optional header field valus given by the application are checked, and if valid, transfered to IEEE1722 header field values of the created IEEE1722 stream subtype. Otherwise check if an configured value of within the IEEE1722RawDataStreamProducer instance is avialable, and if available, use this configufred value. Otherwise check, if an default value is specified or the value can be calculated, and if so, transfer the determined value as IEEE1722 header field value to the created IEEE1722 stream subtype. Otherwise this data-

dEach invocation of the WriteData operation of an IEEE1722RawDataStreamProducer instance shall request to write a number of datagrams to the connected IEEE1722RawDataStream by iterating across the given ara::core::Vector with contained datagrams and perform for each datagram the

• Perform a check of the given IEEE1722 header field information with respect to the configured IEEE1722 stream subtype and consider the following points

**–** If a mandatory header field (according to [\[1,](#page-12-3) IEEE1722]) provided via an instance of the configured class that represents the IEEE1722 subtype is missing and neither default value is specified nor the value can be calculated, then skip this datagram, log the absence of a mandatory header field value and proceed with the next available datagram. Otherwise consider the default or calculated value for this missing header field and proceed with the

**–** If a mandatory header field (according to [\[1,](#page-12-3) IEEE1722]) provided via an instance of the configured class that represents the IEEE1722 subtype is available and the value exceed the valid value range, then skip this datagram, log

45 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

considering the following points:

gram is skipped.

*Status:* DRAFT

following actions:

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

subtype. Otherwise this datagram is skipped

<span id="page-44-0"></span>**[SWS\_RDS\_10545] Write data to an [IEEE1722RawDataStream](#page-31-6)**

check of the IEEE1722 header field information.

a value range violation and proceed with the next available datagram. Otherwise proceed with the check of the IEEE1722 header field information.

• If the check for the IEEE1722 header field information was successfully finished, then create an IEEE1722 header according to [\[1,](#page-12-3) IEEE1722]) with respect to configured IEEE1722 stream subtype and concatinate the given data as payload

• Send out the constructed IEEE1722 datagram on the corresponding data link

The IEEE1722 subtypes are described in [8.2](#page-83-0) ["Header: ara/rds/raw\\_data\\_stream\\_](#page-83-0)

The creation of the IEEE1722 header is described in [7.2.4.2.1](#page-45-0) ["AVTPDU-header cre-](#page-45-0)

Creation of the AVTPDU-header include consistency / completeness of the given AVTPDU-header field values provided by the application, compared to the corresponding configuration of the IEEE1722RawDataStreamProducer instance. This is performed when the application produces data via an IEEE1722RawDataStreamProdcuer instance by invoking WriteData operation. The creation of AVTPDU-header is based on the AVTPDU-header format specified by [\[1,](#page-12-3) IEEE1722]. [\[1,](#page-12-3) IEEE1722] specify 4 different formats of the AVTPDU-header format: AVTPDU-common-header, AVTPDU-common-stream-header, AVTPDUcommon-control-header and AVTPDU-alternative-header. Some of the header fields, which need a specific treatment and shared between the different formats (e.g. stream id), are embraced in sub-chapter [Section](#page-46-2) [7.2.4.2.1.1.](#page-46-2) The subsequential sub-chapters describe how to set the header field values of AVTPDU-common-header, AVTPDUcommon-stream-header, AVTPDU-alternative-header and the AVTP subtype specific format. Please note, AVTPDU-common-control-header fields are not considered, since the supported [IEEE1722 stream](#page-31-3)s in AUTOSAR do not use the AVTPDU-common-

46 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

socket.

Note:

[ation"](#page-45-0)).

[IEEE1722.h"](#page-83-0).

control-header format.

As last step return the number of send datagrams.c

<span id="page-45-0"></span>**7.2.4.2.1 AVTPDU-header creation**

<span id="page-46-2"></span>**7.2.4.2.1.1 Treatment of shared AVTPDU-header fields**

**ber"**

*Status:* DRAFT

value 00<sup>16</sup>

*Status:* DRAFT

AVTPDU-stream properties:

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

c

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-46-0"></span>**[SWS\_RDS\_10546] Preparation of IEEE1722 header field value "sequence num-**

dThe IEEE1722RawDataStreamConsumer instance or IEEE1722RawDataStreamProducer instance shall maintain for each config-

• The sequence number of an particular [IEEE1722 stream](#page-31-3) shall be increased

• If the sequence number reaches the maximum value, then it should re-start with

<span id="page-46-1"></span>**[SWS\_RDS\_10547] Preparation of IEEE1722 header field value "stream id"**

• [IEEE1722 stream](#page-31-3) with AVTP common-stream-header format

• [IEEE1722 stream](#page-31-3) of AVTP stream data subtype CRF

or IEEE1722RawDataStreamProducer instance.

• [IEEE1722 stream](#page-31-3) of AVTP stream data subtype NTSCF

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with either the following

then the following points for creation of the IEEE1722 stream id shall be considered:

• If the MAC address is provided by the application and qualified as valid, then the provided MAC address shall be used. Otherwise the configured MAC address ([IEEE1722TpConnection](#page-174-1).[destination-](#page-174-2)[MacAddress](#page-174-2) or [IEEE1722TpConnection](#page-174-1).[macAddressStreamId](#page-174-4) referenced via [IEEE1722RawDataStreamConsumerMapping](#page-171-0)[.](#page-172-1) [ieee1722Stream](#page-172-1)) of the IEEE1722RawDataStreamConsumer instance

• If the unique id is provided by the application and qualified as valid, then the provided unique id shall be used. Otherwise the process shall use the config-

47 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

ured [IEEE1722 stream](#page-31-3) with either the following AVTPDU-stream properties:

• [IEEE1722 stream](#page-31-3) with AVTP common-stream-header format

• [IEEE1722 stream](#page-31-3) of AVTP stream data subtype CRF

a separate sequence number and consider the following points:

with 01<sup>16</sup> on each request for header creation

• [IEEE1722 stream](#page-31-3) of AVTP stream data subtype NTSCF

ured unique id ([IEEE1722TpConnection](#page-174-1).[uniqueStreamId](#page-174-5) referenced via [IEEE1722RawDataStreamConsumerMapping](#page-171-0).[ieee1722Stream](#page-172-1)) of the pro-

<span id="page-47-0"></span>**[SWS\_RDS\_10548] Determination of IEEE1722 header field value "time uncer-**

dAn IEEE1722RawDataStreamConsumer instance or IEEE1722RawDataStreamProducer instance shall use the [GlobalTimeDo](#page-170-0)[main](#page-170-0) referenced by [IEEE1722TpConnection](#page-174-1).[globalTimeDomain](#page-174-6) to determine

• if the synchronization state of the [GlobalTimeDomain](#page-170-0) is uncertain, then tu (time

• if the [GlobalTimeDomain](#page-170-0) is synchronized, then set the tu (time uncertain)

<span id="page-47-1"></span>**[SWS\_RDS\_10549] Handling if length of AVTPDU-header and AVTP-payload ex-**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) and the accumulated length of AVTPDU-header and AVTP-payload exceed the MTU (Maximum Transmission Unit) of the corresponding data link layer socket (see [\[SWS\\_RDS\\_10527\]](#page-36-1)), then

The AVTPDU-common-header format is shared between all AVTP stream data subtypes. This chapter describe how to create and set values of the AVTPDU-commonheader fields according to [\[1,](#page-12-3) IEEE1722] chapter "4.4.3 AVTPDU common header for-

48 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

cessed [IEEE1722 stream](#page-31-3).

*Status:* DRAFT

header field value to 0.

**ceeds maxiumn transmission unit** *Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

the AVTPDU-header creation shall be aborted.c

<span id="page-47-2"></span>**7.2.4.2.1.2 AVTPDU-common-header fields**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

the tu header field value with respect to the following rules:

uncertain) header field shall be set to 1.

c

c

mat".

**tain"**

<span id="page-48-0"></span>**[SWS\_RDS\_10550] Determination of IEEE1722 header field value "AVTP stream**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3), then the subtype field shall be set with the AVTP stream data subtype according to [\[1,](#page-12-3) IEEE1722] chapter

• If the processed [IEEE1722 stream](#page-31-3) has CRF configured (see [\[SWS\\_RDS\\_90230\]](#page-106-3)), then the subtype field shall be set to AVTP stream

• If the processed [IEEE1722 stream](#page-31-3) has AAF configured (see [\[SWS\\_RDS\\_90230\]](#page-106-3)), then the subtype field shall be set to AVTP stream

• If the processed [IEEE1722 stream](#page-31-3) has IEC68133\_IIDC configured (see [\[SWS\\_RDS\\_90230\]](#page-106-3)), then the subtype field shall be set to AVTP stream subtype

• If the processed [IEEE1722 stream](#page-31-3) has RVF configured (see [\[SWS\\_RDS\\_90230\]](#page-106-3)), then the subtype field shall be set to AVTP stream

• If the processed [IEEE1722 stream](#page-31-3) has NTSCF configured (see [\[SWS\\_RDS\\_90230\]](#page-106-3)), then the subtype field shall be set to AVTP stream

• If the processed [IEEE1722 stream](#page-31-3) has TSCF configured (see [\[SWS\\_RDS\\_90230\]](#page-106-3)), then the subtype field shall be set to AVTP stream

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3), then the process shall set the version field (see [\[1,](#page-12-3) IEEE1722] chapter "4.4.3 AVTPDU common header format") to the configured value of the IEEE1722 stream (see [\[SWS\\_RDS\\_90232\]](#page-108-1))c

Note: The value for the h (header specific) field is specified in chapter [Section](#page-49-5)

49 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-48-1"></span>**[SWS\_RDS\_10551] Setting of IEEE1722 header field value "version"**

**data subtype"**

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

"4.4.3 AVTPDU common header format":

data subtype value 04<sup>16</sup>

subtype value 02<sup>16</sup>

subtype value 07<sup>16</sup>

subtype value 82<sup>16</sup>

subtype value 05<sup>16</sup>

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

[7.2.4.2.1.3](#page-49-5) and chapter [Section](#page-50-2) [7.2.4.2.1.4](#page-50-2)

c

value 00<sup>16</sup>

<span id="page-49-5"></span>**7.2.4.2.1.3 AVTPDU-common-stream-header fields**

header"). Otherwise set this header field to zero.c

**restart"**

**number"**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

mined value as specified with [\[SWS\\_RDS\\_10548\]](#page-47-0).c

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-49-0"></span>**[SWS\_RDS\_10552] Determination of IEEE1722 header field value "media clock**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with an AVTPDUcommon-stream-header format and media clock restart value is provided by the application and qualified as valid, then the process shall set the mr (media clock restart) field to the given value (see [\[1,](#page-12-3) IEEE1722] chapter "4.4.4 AVTPDU common stream

<span id="page-49-1"></span>**[SWS\_RDS\_10553] Setting of IEEE1722 header field value "stream id valid"**

to 1 (see [\[1,](#page-12-3) IEEE1722] chapter "4.4.4.2 sv (stream\_id valid) field")c

"4.4.4 AVTPDU common stream header") and [\[SWS\\_RDS\\_10546\]](#page-46-0))c

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with an AVTPDUcommon-stream-header format, then the process shall set sv (stream\_id valid) field

<span id="page-49-2"></span>**[SWS\_RDS\_10554] Determination of IEEE1722 header field value "sequence**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with an AVTPDUcommon-stream-header format, then the process shall set the sequence\_num (sequence number) field to the current value with respect to (see [\[1,](#page-12-3) IEEE1722] chapter

<span id="page-49-3"></span>**[SWS\_RDS\_10555] Setting of IEEE1722 header field value "timestamp uncertain"**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with an AVTPDUcommon-stream-header format, then the process set the tu (timestamp uncertain) field (see [\[1,](#page-12-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to the deter-

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with an AVTPDUcommon-stream-header format, then the process shall construct a stream id with respect to [\[SWS\\_RDS\\_10547\]](#page-46-1) and set the stream\_id (stream id) field of the AVTPDU-

50 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-49-4"></span>**[SWS\_RDS\_10556] Creation of IEEE1722 header field value "stream id"**

header (see [\[1,](#page-12-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to the

<span id="page-50-0"></span>**[SWS\_RDS\_10557] Determination of IEEE1722 header field value "avtp times-**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with an AVTPDUcommon-stream-header format and the avtp timestamp value is provided by the application and qualified as valid, then the process shall set the avtp\_timestamp (avtp timestamp) field of the AVTPDU-header (see [\[1,](#page-12-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to available avtp timestamp value. Otherwise the process shall calculate avtp timestamp according the following equation and set the avtp\_timestamp (avtp timestamp) field of the AVTPDU-headerfield to the calcuated presentation time:

maxTransitTime shall be determined by the [IEEE1722TpAvConnection](#page-173-0)[.](#page-173-1) [maxTransitTime](#page-173-1) or [IEEE1722TpAcfConnection](#page-173-2).[acfMaxTransitTime](#page-173-3) referenced via [IEEE1722RawDataStreamProducerMapping](#page-172-0).[ieee1722Stream](#page-172-2)) of the

<span id="page-50-1"></span>**[SWS\_RDS\_10558] Setting of IEEE1722 header field value "stream data length"**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with an AVTPDUcommon-stream-header format, then the process shall set stream\_data\_length (stream data length) field of the AVTP-payload (see [\[1,](#page-12-3) IEEE1722] chapter "4.4.4 AVT-PDU common stream header") to length in bytes given with the instance of the data-

The AVTPDU-alternative-header fields are AVTP stream data subtype specific and described in the according subchapters for [IEEE1722 stream](#page-31-3) of AVTP stream data

This chapter describe how to create values which are specific for AVTP stream data subtype "61883\_IIDC" (IEC 61883/IIDC format) according to [\[1,](#page-12-3) IEEE1722] chapter "5.

51 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Tpresentation\_time = Tcurrent\_synchronized\_globaltime + T maxTransitTime (7.1)

constructed stream id.c

*Status:* DRAFT

*Status:* DRAFT

subtype CRF and NTSCF.

IEC 61883/IIDC Format".

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

IEEE1722RawDataStreamProducer instance.c

gram (e.g. instance of class IEEE1722DatagramAAF).c

<span id="page-50-2"></span>**7.2.4.2.1.4 AVTPDU-alternative-header fields**

**7.2.4.2.1.5 61883\_IIDC-header fields**

**tamp"**

<span id="page-51-0"></span>**[SWS\_RDS\_10559] Setting of IEEE1722 subtype stream 61883\_IIDC header field**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to 61883\_IIDC and the configured tag field (see [\[SWS\\_RDS\\_90244\]](#page-95-0) of the IEEE1722RawDataStreamProducer instance is set to 0, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "5.2 IEC 61883/IIDC stream data encapsulation" in addition to the

• Set tag field to configured value of the IEEE1722RawDataStreamProducer

• Set channel field to configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90245\]](#page-86-1)).

• Set tcode (type code) field to configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90246\]](#page-96-1)).

• Set sy field to configured value of the IEEE1722RawDataStreamProducer in-

Note for [\[SWS\\_RDS\\_10559\]](#page-51-0): Refer to [Section](#page-47-2) [7.2.4.2.1.2](#page-47-2) for details on AVTPDUcommon-header fields and to [Section](#page-49-5) [7.2.4.2.1.3](#page-49-5) for details on AVTPDU-common-

<span id="page-51-1"></span>**[SWS\_RDS\_10560] Setting of IEEE1722 subtype stream 61883\_IIDC header field**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to 61883\_IIDC and the configured tag field (see [\[SWS\\_RDS\\_90244\]](#page-95-0)) of the IEEE1722RawDataStreamProducer instance is set to 1, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "5.4.3 IEC 61883 CIP header encapsulation" in addition to

52 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

AVTPDU-common-header fields and AVTPDU-common-stream-header fields:

**values if configured tag field is set to 0**

• Set gv (gateway\_info valid) field to zero.

instance (see [\[SWS\\_RDS\\_90244\]](#page-95-0)).

stance (see [\[SWS\\_RDS\\_90247\]](#page-94-0)).

**values if configured tag field is set to 1**

• Set qi\_1 (quadlet indicator) field to 002.

• Set SID (source identifier) field to 6310.

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Status:* DRAFT

c

stream-header fields.

[\[SWS\\_RDS\\_10559\]](#page-51-0):

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

• Set gateway\_info field to zero.

*Status:* DRAFT

• Set DBS (data block size) field to configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90250\]](#page-87-0)).

• Set FN (fraction number) field to configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90251\]](#page-90-1)).

• Set QPC (quadlet padding count) field to value provided by the application. If

• Set SPH (source packet header) field to configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90253\]](#page-93-0)).

• Set DBC (data block count) field to value provided by the application. If value is

• Set FMT (stream format) field to configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90256\]](#page-89-0)).

<span id="page-52-0"></span>**[SWS\_RDS\_10561] Setting of IEEE1722 subtype stream 61883\_IIDC header field**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to 61883\_IIDC, the configured tag field (see [\[SWS\\_RDS\\_90244\]](#page-95-0)) is set to 1 and the configured SPH field ([\[SWS\\_RDS\\_90257\]](#page-88-0)) is set to 0 of the IEEE1722RawDataStreamProducer instance, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "5.4.4 IEC 61883 (SPH = 0) encapsulation" in addition to [\[SWS\\_RDS\\_10560\]](#page-51-1):

• Set tv (avtp\_timestamp valid) field to value provided via meta data. If value is not

• Set FDF (format dependent field) field to value provided by the application. If

• Set cip\_no\_sph\_payload field to IEEE1722Datagram::data given with the in-

53 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**values if configured tag field is set to 1 and configured SPH field is set to 0**

value is not available or invalid, set the value to 0.

not available or invalid, set the value to 0.

Note: AUTOSAR do not support AVTP gateway function

• Set qi\_2 (quadlet indicator) field to 10<sup>2</sup>

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

available or invalid, set the value to 0.

• Set avtp\_timestamp field according to [\[SWS\\_RDS\\_10557\]](#page-50-0).

value is not available or invalid, set the value to 0.

• Set SYT (synchronization timing) field to FFFF<sup>16</sup>

stance of the datagram to be transmitted.

c

c

<span id="page-53-0"></span>**[SWS\_RDS\_10562] Setting of IEEE1722 subtype stream 61883\_IIDC header field**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to 61883\_IIDC, the configured tag field (see [\[SWS\\_RDS\\_90244\]](#page-95-0)) is set to 1 and the configured SPH field ([\[SWS\\_RDS\\_90257\]](#page-88-0)) is set to 1 of the IEEE1722RawDataStreamProducer instance, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "5.4.4 IEC 61883 (SPH = 1) encapsulation" in addition to [\[SWS\\_RDS\\_10560\]](#page-51-1):

• Set FDF (format dependent field) field to value provided by the application. If

• Set cip\_with\_sph\_payload field to IEEE1722Datagram::data given with the in-

Note: The avtp\_source\_packet\_header\_timestamp field is included in the cip\_with\_sph\_payload. The cip\_with\_sph\_payload could include multiple source pack-

This chapter describe how to create values which are specific for AVTP stream data subtype "AAF" (AVTP Audio Format) according to [\[1,](#page-12-3) IEEE1722] chapter "7. AVTP

<span id="page-53-1"></span>**[SWS\_RDS\_10563] Setting of IEEE1722 subtype stream AAF header field values**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to AAF, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "7.2 AAF common stream data encapsulation" in addition to the AVTPDU-common-header fields and AVTPDU-

• Set format field to value of configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90262\]](#page-102-0)).

• Set sp (sparse timestamp) field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90263\]](#page-104-0)).

54 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**values if configured tag field and configured SPH field are set to 1**

*Status:* DRAFT

**7.2.4.2.1.6 AAF-header fields**

*Status:* DRAFT

common-stream-header fields:

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

c

ets.

Audio Format".

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

• Set tv (avtp\_timestamp valid) field to value 0.

stance of the datagram to be transmitted.

value is not available or invalid, set the value to 0.

• Set evt field to the configured value of the IEEE1722RawDataStreamProducer

Note for [\[SWS\\_RDS\\_10563\]](#page-53-1): Refer to [Section](#page-47-2) [7.2.4.2.1.2](#page-47-2) for details on AVTPDUcommon-header fields and to [Section](#page-49-5) [7.2.4.2.1.3](#page-49-5) for details on AVTPDU-common-

<span id="page-54-0"></span>**[SWS\_RDS\_10564] Setting of IEEE1722 subtype stream AAF header field values**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to AAF and the configured Format field (see [\[SWS\\_RDS\\_90262\]](#page-102-0)) of the IEEE1722RawDataStreamProducer instance is set to a value that indicates AAF AVTP format PCM, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "7.3 AAF PCM stream data

• Set nsr (nominal sample rate) field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90265\]](#page-103-0)).

• Set channels\_per\_frame field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90266\]](#page-100-0)).

• Set bit\_depth field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90267\]](#page-100-1)).

• Set pcm\_data\_payload field to data given with the instance of the datagram (e.g.

<span id="page-54-1"></span>**[SWS\_RDS\_10565] Setting of IEEE1722 subtype stream AAF header field values**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to AAF and the configured Format field (see [\[SWS\\_RDS\\_90262\]](#page-102-0)) of the IEEE1722RawDataStreamProducer instance is set to a value that indicates AAF AVTP format AES3, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "7.3 AAF PCM stream data

• Set nfr (nominal frame rate) field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90268\]](#page-102-1)).

55 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

instance of class IEEE1722DatagramAAF) to be transmitted.

instance (see [\[SWS\\_RDS\\_90264\]](#page-101-0)).

**if AAF AVTP format PCM is indicated**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

encapsulation" additional to [\[SWS\\_RDS\\_10563\]](#page-53-1):

**if AAF AVTP format AES3 is indicated**

encapsulation" additional to [\[SWS\\_RDS\\_10563\]](#page-53-1):

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Status:* DRAFT

*Status:* DRAFT

c

c

stream-header fields.

• Set streams\_per\_frame field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90269\]](#page-104-1))

• Set aes3\_data\_type\_h field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90270\]](#page-98-1)).

• Set aes3\_dt\_ref field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90267\]](#page-100-1)).

• Set aes3\_data\_type\_l field to the configured value the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90271\]](#page-99-0)).

This chapter describe how to create values which are specific for AVTP stream data subtype "ACF" (AVTP Control Format) according to [\[1,](#page-12-3) IEEE1722] chapter "9. AVTP

• AUTOSAR do not support stream reservation protocol (SRP), but due to [\[1,](#page-12-3) IEEE1722] chapter "4.4.4.2 sv (stream\_id valid) field" the sv field is always set

• A [IEEE1722 stream](#page-31-3) of subtype NTSCF (non time synchronous control format) or TSCF (time synchronous control format) transport bus frams as ACF-messages with the ACF-message-payload. The ACF-messsage-payload can carry one or more arbitrary ACF-messages. The creation of ACF-messages and the resulting ACF-message-payload according to [\[1,](#page-12-3) IEEE1722] chapter "9.4 ACF messages" is out of scope for the Raw Data Stream functional cluster. The ACF-message-

<span id="page-55-0"></span>**[SWS\_RDS\_10566] Setting of IEEE1722 subtype stream NTSCF header field val-**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to NTSCF, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "9.2 Non-Time-Synchronous Control Format header" in addition to the AVTPDU-common-header

• Set ntscf\_data\_length field to the accumlated length of all ACF-messages trans-

56 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

• Set sv (stream\_id valid) field to 01<sup>16</sup> (see [\[SWS\\_RDS\\_10551\]](#page-48-1)).

mitted as AVTPDU-payload of this IEEE1722TpStream.

c

**7.2.4.2.1.7 ACF-header fields**

to 1 (see [\[SWS\\_RDS\\_10551\]](#page-48-1))

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

payload has to be provided by an application.

Control Format".

Note:

**ues**

fields:

• Set acf\_payload\_data field to the data of given with the instance of the datagram

Note for [\[SWS\\_RDS\\_10566\]](#page-55-0): Refer to [Section](#page-47-2) [7.2.4.2.1.2](#page-47-2) for details on AVTPDU-

<span id="page-56-0"></span>**[SWS\_RDS\_10567] Setting of IEEE1722 subtype stream TSCF header field values**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to TSCF, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "9.3 Time-Synchronous Control Format header" in addition to the AVTPDU-common-header

• Set stream\_data\_length to the length in bytes given with the instance of the data-

• Set acf\_payload\_data field to the data given with the instance of the datagram

Note for [\[SWS\\_RDS\\_10567\]](#page-56-0): Refer to [Section](#page-47-2) [7.2.4.2.1.2](#page-47-2) for details on AVTPDUcommon-header fields and to [Section](#page-49-5) [7.2.4.2.1.3](#page-49-5) for details on AVTPDU-common-

This chapter describe how to create values which are specific for AVTP stream data subtype "CRF" (Clock Reference Format) according to [\[1,](#page-12-3) IEEE1722] chapter "10.

<span id="page-56-1"></span>**[SWS\_RDS\_10568] Setting of IEEE1722 subtype stream CRF header field values**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to CRF, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "10.4 Clock Reference Format

• Set sv (stream\_id valid) field to value provided by the application and qualified as

57 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Data encapsulation" in addition to the AVTPDU-common-header fields:

(e.g. instance of class IEEE1722DatagramTSCF) to be transmitted.

(i.e. instance of class IEEE1722DatagramNTSCF) to be transmitted.

c

c

common-header fields.

stream-header fields.

**7.2.4.2.1.8 CRF-header fields**

Clock Reference Format".

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

valid. Otherwise set this field to 0.

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

fields and AVTPDU-common-stream-header fields:

gram (i.e. instance of class IEEE1722DatagramTSCF).

• Set mr (media clock reset) field to value provided by the application and qualified

• Set fs (frame sync) field to value provided by the application and qualified as valid.

• Set tu (timestamp uncertain) field to value determined as specified with

• Set sequence\_num field to value determined as specified with

• Set type field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90298\]](#page-121-0)).

• Set stream\_id field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_10547\]](#page-46-1)).

• Set pull field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90301\]](#page-118-0)).

• Set base\_frequency field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90302\]](#page-115-3)).

• Set crf\_data\_length field to length in bytes given with the instance of the datagram

• Set timestamp\_interval field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90303\]](#page-119-1))..

• Set crf\_data field to data given with the instance of the datagram (i.e. instance of

• The remaining fields specified in [\[1,](#page-12-3) IEEE1722] chapter "10.4.13 crf\_data field" reside in the crf\_data field, which is provided within the CRF-payload by an application. The following fields are out of scope for the Raw Data Stream functional cluster: User-specified type, Audio sample type, Video frame sync type,

• Refer to [Section](#page-47-2) [7.2.4.2.1.2](#page-47-2) for details on AVTPDU-common-header fields.

This chapter describe how to create values which are specific for AVTP stream data subtype "RVF" (Raw Video Format) according to [\[1,](#page-12-3) IEEE1722] chapter "10. Clock

58 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

as valid. Otherwise set this field to 0.

[\[SWS\\_RDS\\_10548\]](#page-47-0). Otherwise set this field to 1.

(i.e. instance of class IEEE1722DatagramCRF).

class IEEE1722DatagramCRF) to be transmitted.

Video line sync type, Machine cycle type

Otherwise set this field to 0.

[\[SWS\\_RDS\\_10546\]](#page-46-0)

Note to [\[SWS\\_RDS\\_10568\]](#page-56-1):

**7.2.4.2.1.9 RVF-header fields**

Reference Format".

c

<span id="page-58-0"></span>**[SWS\_RDS\_10569] Setting of IEEE1722 subtype stream RVF header field values**

dIf an AVTPDU-header is created for an [IEEE1722 stream](#page-31-3) with AVTP stream data subtype set to RVF, then the process shall set the values for the specific header fields to the following values according to [\[1,](#page-12-3) IEEE1722] chapter "12.2 Raw Video Stream data encapsulation" in addition to the AVTPDU-common-header fields and AVTPDU-

• Set active\_pixels field to value provided by the application. If value is not available

• Set total\_lines field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90278\]](#page-137-1)).

• Set ap (active pixels) field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90279\]](#page-128-0)).

• Set f (field) field to the value provided by the application. If value is not available

• Set ef (end frame) field to the value provided by the application. If value is not

• Set evt field to configured value to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90282\]](#page-130-0)).

• Set pd (pull-down) field to the value provided by the application. If value is not

• Set i (interlaced) field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90284\]](#page-132-0)).

• Set pixel\_depth field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90285\]](#page-135-1)).

• Set pixel\_format field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90286\]](#page-136-0)).

• Set frame\_rate field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90287\]](#page-131-1))..

• Set colorspace field to the configured value of the IEEE1722RawDataStreamProducer instance (see [\[SWS\\_RDS\\_90288\]](#page-129-1))..

• Set num\_lines field to value provided by the application. If value is not available

• Set i\_seq\_num field to value provided by the application. If value is not available

59 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Status:* DRAFT

common-stream-header fields:

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

or invalid, set this field to 0.

or invalid, set this field to 0.

or invalid, set this field to 0.

or invalid, set this field to 0.

available or invalid, set this field to 0.

available or invalid, set this field to 0.

• Set line\_number field to value provided by the application. If value is not available

Note for [\[SWS\\_RDS\\_10569\]](#page-58-0): Refer to [Section](#page-47-2) [7.2.4.2.1.2](#page-47-2) for details on AVTPDUcommon-header fields and to [Section](#page-49-5) [7.2.4.2.1.3](#page-49-5) for details on AVTPDU-common-

<span id="page-59-0"></span>**7.2.4.3 Error handling for consuming or producing IEEE1722 stream data**

<span id="page-59-3"></span>**[SWS\_RDS\_10570] Error handling for read and write data to an disconnected**

dIf ReadData operation of am IEEE1722RawDataStreamConsumer instance or the WriteData operation of an IEEE1722RawDataStreamProducer instance is invoked and the communication connection of the corresponding data link layer socket is disconnected, then the operation shall do nothing and return with kStreamAlreadyDiscon-

<span id="page-59-4"></span>**[SWS\_RDS\_10571] Error handling for read and write data processing with sys-**

dIf ReadData operation of am IEEE1722RawDataStreamConsumer instance or the WriteData operation of an IEEE1722RawDataStreamProducer instance is processed and the operation is interrupted by the system, then the operation shall reset all internal states, release internal resources and return with kInterruptedBySignal.c

This section defines behavior of this functional cluster during its life-cycle. Please note that there is a general behavior for ara::core::Initialize and ara::core::Deinitialize

No special startup handling is needed for the Raw Data Stream functional cluster (e.g.

60 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

defined in [\[3\]](#page-12-5) by [SWS\_CORE\_90021] and [SWS\_CORE\_90022].

or invalid, set this field to 0.

stream-header fields.

**[IEEE1722RawDataStream](#page-31-6)** *Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-59-1"></span>**7.3 Functional cluster lifecycle**

no state is maintained across power cycles).

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

c

nected.c

**tem interrupt**

<span id="page-59-2"></span>**7.3.1 Startup**

No special shutdown handling is needed for the Raw Data Stream functional cluster.

This functional cluster does not define any non-verbose log messages (i.e., modelled

*Description* InstanceSpecifier either cannot be resolved in the model in the context of your executable, or it refers to

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

*Description* The type of mapping does not match the expected type of PortInterface: {portInterfaceTypeName}

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

61 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

<span id="page-60-6"></span>referenced by a {mappingTypeName}. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier} in a constructor of class: {className}"

a model element other than a PortPrototype. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier} in a constructor of class: {className}"

<span id="page-60-5"></span>uint8 [encoding UTF-8] NoUnit

This functional cluster does not define any security events.

<span id="page-60-0"></span>**7.3.2 Shutdown**

<span id="page-60-1"></span>**7.4 Reporting**

<span id="page-60-2"></span>**7.4.1 Security Events**

<span id="page-60-3"></span>**7.4.2 Log Messages**

<span id="page-60-4"></span>**7.4.3 Violation Messages**

*MessageId* 0x80001ffc

*MessageId* 0x80001ffb

*MessageType*

*Info*

*MessageType*

*Info*

*Dlt-Message* InstanceSpecifierMappingIntegrityViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

*Dlt-Message* PortInterfaceMappingViolation

DLT\_LOG\_FATAL

where the violation was detected, for example

DLT messages).

uint8 [encoding UTF-8] NoUnit

<span id="page-61-2"></span>uint8 [encoding UTF-8] NoUnit

uint8 [encoding UTF-8] NoUnit

4

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

*Description* Matching InstanceRef exists, but no matching (modelled) Process found that matches the (runtime)

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* Violation message that is sent in case a constructor in the ara framework was called with an Instance

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

This functional cluster does not define any production errors (i.e., Diagnostic Events).

62 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

Specifier already in use in this process. String format: "Violation detected in {processIdentifier} at {location}: InstanceSpecifer {instanceSpecifier} in constructor of class {className} already in use in this

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

{instanceSpecifier} in a constructor of class: {className}"

<span id="page-61-1"></span>process. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer

location An implementation-defined identifier of the location

{filename}:{linenumber}.

*Dlt-Message* ProcessMappingViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

*Dlt-Message* InstanceSpecifierAlreadyInUseViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

where the violation was detected, for example

process"

*MessageId* 0x80001ff9

<span id="page-61-0"></span>**7.4.4 Production Errrors**

*MessageType*

*Info*

where the violation was detected, for example

*MessageId* 0x80001ffa

*MessageType*

*Info*

where the violation was detected, for example

<span id="page-62-0"></span>**8 API specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

*Violations:* List of violations that may occur in the function

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

63 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-63-0"></span>**8.1 Header: ara/rds/raw\_data\_stream.h**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411](#page-18-1)

*Syntax:* class RawDataStreamClient final {...};

[AP\\_00147](#page-18-3)

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

*Description:* Copy constructor of the RawDataStreamClient - not allowed.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

<span id="page-63-5"></span>over a network connection.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* RawDataStreamClient

<span id="page-63-2"></span>**8.1.1.1 Public Member Functions**

**8.1.1.1.1.1 Copy Constructor**

**Client::RawDataStreamClient**

*Kind:* function

**8.1.1.1.1 Special Member Functions**

<span id="page-63-4"></span>**[SWS\_RDS\_10481] Definition of API class ara::rds::RawDataStreamClient**

*Description:* This class defines a RawDataStreamClient object for reading and writing binary data streams

<span id="page-63-3"></span>**[SWS\_RDS\_11303] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145,](#page-18-2) [RS\\_-](#page-18-3)

64 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Syntax:* RawDataStreamClient (const RawDataStreamClient &)=delete;

<span id="page-63-1"></span>**8.1.1 Class: RawDataStreamClient**

*Kind:* class

d

c

d

c

**8.1.1.1.1.2 Move Constructor**

**Client::RawDataStreamClient**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

**8.1.1.1.1.3 Copy Assignment Operator**

d

c

d

c

**Client::operator=**

*Kind:* function

[AP\\_00147](#page-18-3)

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

*Description:* Move constructor of the RawDataStreamClient.

[AP\\_00147](#page-18-3)

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

*Description:* Copy assignment operator of the RawDataStreamClient - not allowed.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Header file:* #include "ara/rds/raw\_data\_stream.h"

<span id="page-64-1"></span>**[SWS\_RDS\_11305] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145,](#page-18-2) [RS\\_-](#page-18-3)

<span id="page-64-0"></span>**[SWS\_RDS\_11304] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145,](#page-18-2) [RS\\_-](#page-18-3)

*Syntax:* [RawDataStreamClient](#page-63-5) & operator= (const [RawDataStreamClient](#page-63-5) &)=delete;

65 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Syntax:* RawDataStreamClient (RawDataStreamClient &&other) noexcept; *Parameters (in):* other The RawDataStreamClient object to be moved.

**8.1.1.1.1.4 Move Assignment Operator**

[AP\\_00147](#page-18-3)

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

*Description:* Move assignment operator of the RawDataStreamClient.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

noexcept;

**Client::operator=**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.1.1.1.1.5 Destructor**

**Client::~RawDataStreamClient**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5) *Syntax:* ~RawDataStreamClient () noexcept;

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

<span id="page-65-1"></span>**[SWS\_RDS\_11306] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145,](#page-18-2) [RS\\_-](#page-18-3)

*Syntax:* [RawDataStreamClient](#page-63-5) & operator= [\(RawDataStreamClient](#page-63-5) &&other) &

<span id="page-65-0"></span>**[SWS\_RDS\_10483] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145](#page-18-2)

*Description:* Destructor of the RawDataStreamClient that deletes the RawDataStreamClient instance.

66 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

before destroying the RawDataStreamClient object.

If the connection is still open, the connection is closed and shut down (calling Shutdown())

*Parameters (in):* other The RawDataStreamClient object to be moved. *Return value:* RawDataStreamClient & The moved RawDataStreamClient object

**8.1.1.1.2 Member Functions**

<span id="page-66-0"></span>**[SWS\_RDS\_10484] Definition of API function ara::rds::RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

Refused The target address was not listening for connections or refused the

Unreachable Network error. The peer is unreachable (POSIX ENETUNREACH).

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

Available The specified address is not available from the local machine.

connection request.

AlreadyConnected The specified connection is already connected.

no\_rollback\_semantics

lead to unexpected behavior.

RawErrc::kConnection rollback\_semantics

RawErrc::kAddressNot rollback\_semantics

RawErrc::kStream rollback\_semantics

RawErrc::kPeer rollback\_semantics

establishes a connection to the TCP server. In the case of UDP, no connection is established.

*Description:* Sets up a unicast socket connection for the RawDataStream defined by the instance, and

67 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

RawErrc::kInterruptedBy

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Syntax:* ara::core::Result< void > Connect () noexcept;

**8.1.1.1.2.1 Connect**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

**Client::Connect**

d

*Errors:*

c

<span id="page-67-0"></span>**[SWS\_RDS\_11307] Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< void > Connect (std::chrono::milliseconds timeout)

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

Refused The target address was not listening for connections or refused the

Unreachable Network error. The peer is unreachable (POSIX ENETUNREACH).

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

Available The specified address is not available from the local machine.

connection request.

CommunicationTimeout The operation was not successful and timed out.

AlreadyConnected The specified connection is already connected.

no\_rollback\_semantics

establishes a connection to the TCP server within a provided timeout value.

68 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

lead to unexpected behavior.

RawErrc::kConnection rollback\_semantics

RawErrc::kAddressNot rollback\_semantics

RawErrc::k rollback\_semantics

RawErrc::kStream rollback\_semantics

RawErrc::kPeer rollback\_semantics

In the case of UDP, no connection is established.

*Description:* Sets up a unicast socket connection for the RawDataStream defined by the instance, and

RawErrc::kInterruptedBy

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Parameters (in):* timeout Timeout value for this operation.

**8.1.1.1.2.2 Connect**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/rds/raw\_data\_stream.h"

noexcept;

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

**Client::Connect**

d

*Errors:*

c

ara::core::Result<RawDataStreamClient> The RawDataStream Client object if succesful, otherwise an error code indicating the

InstanceSpecifier either cannot be resolved in the model in the context of the executable, or it refers to a model element other than

The type of mapping does not match the expected type of Port

The constructor was called with an Instance Specifier already in

<span id="page-68-0"></span>**[SWS\_RDS\_10482] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145](#page-18-2)

*Syntax:* static ara::core::Result< [RawDataStreamClient](#page-63-5) > Create (const

RawErrc::kConnection rollback\_semantics

*Parameters (in):* instance The instance specifier for the instance.

ara::core::InstanceSpecifier &instance) noexcept;

error.

CreationFailed Permission to create a connection is denied. (POSIX EACCES)

Available The specified address is not available from the local machine.

A [PortPrototype](#page-175-1) that is referenced by a [RawDataStreamMapping](#page-177-0) needs to be typed by a

[RawDataStreamClientInterface](#page-177-1)

rollback\_semantics

a PortPrototype.

use in this process

Interface

69 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* Named exception-less constructor that takes an instance Specifier qualifying the wanted

network binding and parameters for the instance.

**8.1.1.1.2.3 Create**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Return value:* ara::core::Result< Raw

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

DataStreamClient >

RawErrc::kAddressNot

[PortInterfaceMap](#page-60-6)[pingViolation](#page-60-6)

[ProcessMappingVio-](#page-61-1)

[InstanceSpecifier-](#page-61-2)[AlreadyInUseViola-](#page-61-2)

[lation](#page-61-1)

[tion](#page-61-2)

[InstanceSpeci](#page-60-5)[fierMappingIn](#page-60-5)[tegrityViolation](#page-60-5)

**Client::Create**

d

*Errors:*

*Violations:*

c

a struct of type ReadDataResult if successful, otherwise an error

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

<span id="page-69-1"></span>**[SWS\_RDS\_11309] Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-81-2) > ReadData (std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept; *Parameters (in):* maxLength The requested maximum number of bytes to read from the stream. timeout Timeout value for this operation.

RawErrc::kStreamNot rollback\_semantics

RawErrc::k rollback\_semantics

code indicating the error.

CommunicationTimeout The operation was not successful and timed out. no\_rollback\_semantics

*Description:* Requests to read a number of bytes of data from the socket connection for the RawDataStream

<span id="page-69-0"></span>**[SWS\_RDS\_10486] Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-81-2) > ReadData (std::size\_t maxLength)

5

70 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

defined by the instance. A timeout value is provided for non-blocking operation.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

**8.1.1.1.2.4 ReadData**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Return value:* ara::core::Result< Read

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.1.1.1.2.5 ReadData**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

noexcept;

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

**Client::ReadData**

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

DataResult >

RawErrc::kInterruptedBy

**Client::ReadData**

d

*Errors:*

c

d

a struct of type ReadDataResult if succesful, otherwise an error

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

4 *Parameters (in):* maxLength The requested maximum number of bytes to read from the stream.

*Description:* Requests to read a number of bytes of data from the socket connection for the RawDataStream

<span id="page-70-0"></span>**[SWS\_RDS\_10485] Definition of API function ara::rds::RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error

*Description:* Closes the socket connection for the RawDataStream defined by the instance. Both the

receiving and the sending part of the socket connection is shut down.

71 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

no\_rollback\_semantics

lead to unexpected behavior.

RawErrc::kStreamNot rollback\_semantics

RawErrc::kStreamNot rollback\_semantics

code indicating the error.

no\_rollback\_semantics

lead to unexpected behavior.

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

*Return value:* ara::core::Result< Read

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.1.1.1.2.6 Shutdown**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

RawErrc::kInterruptedBy

**Client::Shutdown**

*Errors:*

c

d

*Errors:*

c

DataResult >

RawErrc::kInterruptedBy

defined by the instance.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Syntax:* ara::core::Result< void > Shutdown () noexcept;

<span id="page-71-0"></span>**[SWS\_RDS\_10487] Definition of API function ara::rds::RawDataStream**

ara::core::Byte[]> data, std::size\_t maxLength) noexcept;

code indicating the error.

maxLength The requested maximum number of bytes to write to the stream.

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

*Description:* Requests to write of a number of bytes to the the socket connection for the RawDataStream

<span id="page-71-1"></span>**[SWS\_RDS\_11310] Definition of API function ara::rds::RawDataStream**

5

72 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

ClosedByPeer Network error. The established connection has been shut down during writing (POSIX EPIPE). no\_rollback\_semantics

the actual number of bytes written if succesful, otherwise an error

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

*Parameters (in):* data std::unique pointer to the byte array to send.

RawErrc::kStreamNot rollback\_semantics

RawErrc::kConnection rollback\_semantics

defined by the instance (for 1:1 use cases).

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

**8.1.1.1.2.7 WriteData**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.1.1.1.2.8 WriteData**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

**Client::WriteData**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

std::size\_t >

RawErrc::kInterruptedBy

*Scope:* [class ara::rds::RawDataStreamClient](#page-63-5)

**Client::WriteData**

d

*Errors:*

c

d

4

data std::unique pointer to the byte array to send.

maxLength The requested maximum number of bytes to write to the stream.

Connected Trying to use a raw data stream without an established connection.

ClosedByPeer Network error. The established connection has been shut down during writing (POSIX EPIPE). no\_rollback\_semantics

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

defined by the instance. A timeout value is provided for non-blocking operation.

code indicating the error.

CommunicationTimeout The operation was not successful and timed out.

the actual number of bytes written if succesful, otherwise an error

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

ara::core::Byte[]> data, std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept;

timeout Timeout value for this operation.

*Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

RawErrc::kStreamNot rollback\_semantics

RawErrc::k rollback\_semantics

RawErrc::kConnection rollback\_semantics

*Description:* Requests to write a number of bytes to the the socket connection for the RawDataStream

<span id="page-72-1"></span>**[SWS\_RDS\_11311] Definition of API class ara::rds::RawDataStreamServer**

*Description:* This class defines a RawDataStreamServer object for reading and writing binary data streams

73 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

RawErrc::kInterruptedBy

*Parameters (in):*

*Errors:*

c

d

c

*Return value:* ara::core::Result<

<span id="page-72-0"></span>**8.1.2 Class: RawDataStreamServer**

*Kind:* class

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411](#page-18-1)

*Syntax:* class RawDataStreamServer final {...};

<span id="page-72-2"></span>over a network connection.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* RawDataStreamServer

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

std::size\_t >

<span id="page-73-0"></span>**8.1.2.1 Public Member Functions**

**8.1.2.1.1.1 Move Constructor**

**Server::RawDataStreamServer**

*Kind:* function

*Exception Safety:* exception safe

**8.1.2.1.1.2 Copy Constructor**

**Server::RawDataStreamServer**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

*Description:* Copy constructor of the RawDataStreamServer - not allowed.

*Kind:* function

*Thread Safety:* implementation defined

d

c

d

c

**8.1.2.1.1 Special Member Functions**

[AP\\_00147](#page-18-3)

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

*Description:* Move constructor of the RawDataStreamServer.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

<span id="page-73-2"></span>**[SWS\_RDS\_11316] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145,](#page-18-2) [RS\\_-](#page-18-3)

<span id="page-73-1"></span>**[SWS\_RDS\_11314] Definition of API function ara::rds::RawDataStream**

74 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145](#page-18-2)

*Syntax:* RawDataStreamServer (const RawDataStreamServer &)=delete;

*Syntax:* RawDataStreamServer (RawDataStreamServer &&other) noexcept; *Parameters (in):* other The RawDataStreamServer object to be moved.

**8.1.2.1.1.3 Move Assignment Operator**

[AP\\_00147](#page-18-3)

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

*Description:* Move assignment operator of the RawDataStreamServer.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

noexcept;

*Return value:* RawDataStreamServer &

**8.1.2.1.1.4 Copy Assignment Operator**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**Server::operator=**

*Kind:* function

**Server::operator=**

*Kind:* function

d

c

d

c

<span id="page-74-1"></span>**[SWS\_RDS\_11317] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145,](#page-18-2) [RS\\_-](#page-18-3)

*Syntax:* [RawDataStreamServer](#page-72-2) & operator= [\(RawDataStreamServer](#page-72-2) &&other) &

<span id="page-74-0"></span>**[SWS\_RDS\_11315] Definition of API function ara::rds::RawDataStream**

*Syntax:* [RawDataStreamServer](#page-72-2) & operator= (const [RawDataStreamServer](#page-72-2) &)=delete;

75 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* Copy assignment operator of the RawDataStreamServer - not allowed.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145](#page-18-2)

The moved RawDataStreamServer object

*Parameters (in):* other The RawDataStreamServer object to be moved.

<span id="page-75-1"></span>**[SWS\_RDS\_11313] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145](#page-18-2)

*Description:* Destructor of the RawDataStreamServer that deletes the RawDataStreamServer instance.

<span id="page-75-0"></span>**[SWS\_RDS\_11312] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412,](#page-19-0) [RS\\_AP\\_00145](#page-18-2)

*Syntax:* static ara::core::Result< [RawDataStreamServer](#page-72-2) > Create (const

RawErrc::kConnection rollback\_semantics

*Parameters (in):* instance The instance specifier for the instance.

ara::core::InstanceSpecifier &instance) noexcept;

error.

CreationFailed Permission to create a connection is denied. (POSIX EACCES)

Available The specified address is not available from the local machine.

rollback\_semantics

5

76 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

ara::core::Result<RawDataStreamServer> The RawDataStream Server object if succesful, otherwise an error code indicating the

before destroying the RawDataStreamClient object.

If the connection is still open, the connection is closed and shut down (calling Shutdown())

**8.1.2.1.1.5 Destructor**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.1.2.1.2 Member Functions**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Return value:* ara::core::Result< Raw

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

DataStreamServer >

RawErrc::kAddressNot

**8.1.2.1.2.1 Create**

**Server::Create**

d

c

d

*Errors:*

**Server::~RawDataStreamServer**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2) *Syntax:* ~RawDataStreamServer () noexcept;

InstanceSpecifier either cannot be resolved in the model in the context of the executable, or it refers to a model element other than

The type of mapping does not match the expected type of Port

The constructor was called with an Instance Specifier already in

A [PortPrototype](#page-175-1) that is referenced by a [RawDataStreamMapping](#page-177-0) needs to be typed by a

[RawDataStreamServerInterface](#page-178-3)

4

AlreadyConnected The specified connection is already connected.

a PortPrototype.

use in this process

network credentials (UDP or TCP) for the instance. A socket is created and bound to the

Interface

<span id="page-76-0"></span>**[SWS\_RDS\_11323] Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-81-2) > ReadData (std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept; *Parameters (in):* maxLength The requested maximum number of bytes to read from the stream.

RawErrc::kStreamNot rollback\_semantics

RawErrc::k rollback\_semantics

timeout Parameter to assign a timeout for this operation.

CommunicationTimeout The operation was not successful and timed out. no\_rollback\_semantics

5

77 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

a struct of type ReadDataResult.

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

*Description:* Named exception-less constructor that takes an instance Specifier qualifying the wanted

address and port specified in the local credentials.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

RawErrc::kStream rollback\_semantics

[InstanceSpeci](#page-60-5)[fierMappingIn](#page-60-5)[tegrityViolation](#page-60-5)

[PortInterfaceMap](#page-60-6)[pingViolation](#page-60-6)

[ProcessMappingVio-](#page-61-1)

[InstanceSpecifier-](#page-61-2)[AlreadyInUseViola-](#page-61-2)

[lation](#page-61-1)

[tion](#page-61-2)

*Violations:*

c

d

*Errors:*

**8.1.2.1.2.2 ReadData**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Return value:* ara::core::Result< Read

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

DataResult >

RawErrc::kInterruptedBy

**Server::ReadData**

4 *Description:* Requests to read a number of bytes of data from the unicast socket connection for the RawData

<span id="page-77-0"></span>**[SWS\_RDS\_11322] Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-81-2) > ReadData (std::size\_t maxLength)

RawErrc::kStreamNot rollback\_semantics

*Parameters (in):* maxLength The requested maximum number of bytes to read from the stream.

*Description:* Requests to read a number of bytes of data from the Unicast socket connection for the RawData

78 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

code indicating the error.

no\_rollback\_semantics

lead to unexpected behavior.

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

a struct of type ReadDataResult if successful, otherwise an error

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

c

d

*Errors:*

c

**8.1.2.1.2.3 ReadData**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

noexcept;

DataResult >

RawErrc::kInterruptedBy

Stream defined by the instance.

*Return value:* ara::core::Result< Read

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

**Server::ReadData**

Stream defined by the instance. A timeout value is provided for non-blocking operation.

<span id="page-78-1"></span>**[SWS\_RDS\_11320] Definition of API function ara::rds::RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

*Description:* Closes the socket connection for the RawDataStream defined by the instance. Both the

receiving and the sending part of the socket connection is shut down.

<span id="page-78-0"></span>**[SWS\_RDS\_11319] Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< void > WaitForConnection (std::chrono::milliseconds

rollback\_semantics

5

79 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

no\_rollback\_semantics

lead to unexpected behavior.

RawErrc::kStreamNot rollback\_semantics

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Syntax:* ara::core::Result< void > Shutdown () noexcept;

**8.1.2.1.2.4 Shutdown**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.1.2.1.2.5 WaitForConnection**

**Server::WaitForConnection**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe *Errors:* RawErrc::k

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

timeout) noexcept; *Parameters (in):* timeout Timeout value for this operation.

CommunicationTimeout

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

RawErrc::kInterruptedBy

**Server::Shutdown**

d

*Errors:*

c

d

4

RawErrc::kConnection rollback\_semantics

RawErrc::kInterruptedBy no\_rollback\_semantics

*Description:* Enables the RawDataStreamServer instance for incoming TCP connections. For UDP

<span id="page-79-0"></span>**[SWS\_RDS\_11318] Definition of API function ara::rds::RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Syntax:* ara::core::Result< void > WaitForConnection () noexcept;

RawErrc::kConnection rollback\_semantics

*Description:* Enables the RawDataStreamServer instance for incoming TCP connections. For UDP connections the operation returns with no action.

80 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

Aborted Network error. The incoming connection was aborted (POSIX

lead to unexpected behavior.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

ECONNABORTED). no\_rollback\_semantics

operation.

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

RawErrc::kInterruptedBy

**8.1.2.1.2.6 WaitForConnection**

**Server::WaitForConnection**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

c

d

*Errors:*

c

The operation was not successful and timed out.

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

Aborted Network error. The incoming connection was aborted (POSIX

lead to unexpected behavior.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

connections the operation returns with no action. A timeout value is provided for non-blocking

ECONNABORTED).

<span id="page-80-0"></span>**[SWS\_RDS\_11324] Definition of API function ara::rds::RawDataStream**

ara::core::Byte[]> data, std::size\_t maxLength) noexcept;

code indicating the error.

maxLength The requested maximum number of bytes to write to the stream.

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

ClosedByPeer Network error. The established connection has been shut down during writing (POSIX EPIPE). no\_rollback\_semantics

the actual number of bytes written if succesful, otherwise an error

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

*Parameters (in):* data std::unique pointer to the byte array to send.

RawErrc::kStreamNot rollback\_semantics

RawErrc::kConnection rollback\_semantics

*Description:* Requests to write a number of bytes to the the socket connection for the RawDataStream

<span id="page-80-1"></span>**[SWS\_RDS\_11325] Definition of API function ara::rds::RawDataStream**

5

81 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**8.1.2.1.2.7 WriteData**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.1.2.1.2.8 WriteData**

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

**Server::WriteData**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

std::size\_t >

RawErrc::kInterruptedBy

defined by the instance.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Scope:* [class ara::rds::RawDataStreamServer](#page-72-2)

**Server::WriteData**

d

*Errors:*

c

d

4

data std::unique pointer to the byte array to send.

timeout Parameter to assign a timeout for this operation.

CommunicationTimeout The operation was not successful and timed out.

code indicating the error.

maxLength The requested maximum number of bytes to write to the stream.

Connected Trying to use a raw data stream without an established connection.

ClosedByPeer Network error. The established connection has been shut down during writing (POSIX EPIPE). no\_rollback\_semantics

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

defined by the instance. A timeout value is provided for non-blocking operation.

the actual number of bytes written if succesful, otherwise an error

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

ara::core::Byte[]> data, std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept;

*Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

RawErrc::kStreamNot rollback\_semantics

RawErrc::k rollback\_semantics

RawErrc::kConnection rollback\_semantics

<span id="page-81-1"></span>**[SWS\_RDS\_11300] Definition of API class ara::rds::ReadDataResult**

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Description:* The ReadDataResult struct used as return value from ReadData().

82 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* Requests to write a number of bytes to the the socket connection for the RawDataStream

RawErrc::kInterruptedBy

*Parameters (in):*

*Errors:*

c

d

c

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-81-0"></span>**8.1.3 Struct: ReadDataResult**

*Kind:* struct

*Header file:* #include "ara/rds/raw\_data\_stream.h"

<span id="page-81-2"></span>*Syntax:* struct ReadDataResult {...};

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* ReadDataResult

std::size\_t >

<span id="page-82-0"></span>**8.1.3.1 Public Member Variables**

*Kind:* variable

*Symbol:* data

**8.1.3.1.2 numberOfBytes**

*Kind:* variable

*Symbol:* numberOfBytes *Type:* std::size\_t

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [struct ara::rds::ReadDataResult](#page-81-2)

*Description:* std::unique pointer to the read data.

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [struct ara::rds::ReadDataResult](#page-81-2)

*Syntax:* std::size\_t numberOfBytes;

*Description:* The actual number of bytes read from the stream.

*Type:* std::unique\_ptr< ara::core::Byte[]> *Syntax:* std::unique\_ptr<ara::core::Byte[]> data;

<span id="page-82-1"></span>**[SWS\_RDS\_11301] Definition of API variable ara::rds::ReadDataResult::data**

<span id="page-82-2"></span>**[SWS\_RDS\_11302] Definition of API variable ara::rds::ReadDataResult::number**

83 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

**8.1.3.1.1 data**

d

c

**OfBytes**

d

c

<span id="page-83-0"></span>**8.2 Header: ara/rds/raw\_data\_stream\_IEEE1722.h**

<span id="page-83-3"></span>**[SWS\_RDS\_90225] Definition of API class ara::rds::IEEE1722Datagram**

*Description:* This class defines the base class which represents IEEE1722 payload information that is

<span id="page-83-4"></span>**[SWS\_RDS\_90226] Definition of API variable ara::rds::IEEE1722Datagram::data**

*Description:* std::unique pointer member variable which represents the payload of an IEEE1722 stream.

84 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For reception, data represents a pointer to the data received as payload via an IEEE1722 stream For transmission, data represents a pointer to the data which is transmitted as payload via an

<span id="page-83-5"></span>interchanged between an application and the ARA::RDS functional cluster.

<span id="page-83-1"></span>**8.2.1 Class: IEEE1722Datagram**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* IEEE1722Datagram

<span id="page-83-2"></span>**8.2.1.1 Protected Member Variables**

*Status:* DRAFT

*Kind:* variable

*Symbol:* data

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram](#page-83-5)

*Type:* std::unique\_ptr< ara::core::Byte[]> *Syntax:* std::unique\_ptr<ara::core::Byte[]> data;

IEEE1722 stream

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Syntax:* class IEEE1722Datagram {...};

*Status:* DRAFT

*Kind:* class

d

c

d

c

**8.2.1.1.1 data**

**8.2.1.1.2 stream\_data\_length**

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

**8.2.1.2.1.1 Destructor**

*Status:* DRAFT

*Kind:* function

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-84-0"></span>**8.2.1.2 Public Member Functions**

**8.2.1.2.1 Special Member Functions**

d

c

d

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* stream\_data\_length *Type:* std::uint16\_t

**ara::rds::IEEE1722Datagram::stream\_data\_length**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram](#page-83-5)

*Syntax:* std::uint16\_t stream\_data\_length;

IEEE1722 stream

**ara::rds::IEEE1722Datagram::~IEEE1722Datagram**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram](#page-83-5) *Syntax:* ~IEEE1722Datagram () noexcept;

header field of an IEEE1722 stream

0x00 00 ... 0xFF FF: valid

via an IEEE1722 stream

The value range for stream\_data\_length shall be:

<span id="page-84-1"></span>**[SWS\_RDS\_90227] Definition of API variable**

*Description:* std::uint16\_t member variable which represents the IEEE1722 defined stream\_data\_length

<span id="page-84-2"></span>**[SWS\_RDS\_90228] Definition of API function**

5

85 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For reception, stream\_data\_length contain the number of data bytes received as payload via an

For transmission, stream\_data\_length contain the number of data bytes transmitted as payload

4

<span id="page-85-1"></span>**[SWS\_RDS\_90243] Definition of API class ara::rds::IEEE1722Datagram61883\_**

*Syntax:* class IEEE1722Datagram61883\_IIDC final : protected IEEE1722Datagram

*Description:* This class defines an object which represents the IEEE1722 definded subtype 61883\_IIDC

86 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

header fields. Data length (stream\_data\_length) and payload (data) is derived from class

<span id="page-85-2"></span>AVTPDUCommonStreamHeaderFields {...};

*Description:* Destructor of the IEEE1722Datagram that deletes the IEEE1722Datagram instance.

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Status:* DRAFT

*Kind:* class

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* IEEE1722Datagram61883\_IIDC

<span id="page-85-0"></span>**8.2.2 Class: IEEE1722Datagram61883\_IIDC**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

IEEE1722Datagram.

*Base class:* IEEE1722DatagramAVTPDUCommonStreamHeaderFields

c

**IIDC**

d

c

<span id="page-86-0"></span>**8.2.2.1 Protected Member Variables**

*Status:* DRAFT

*Kind:* variable

*Symbol:* channel

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* dbc

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint16\_t > *Syntax:* ara::core::Optional<std::uint16\_t> dbc;

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t >

0x00...0x3F : valid 0x40...0xFF : not used

the application.

*Syntax:* ara::core::Optional<std::uint8\_t> channel;

The value range for channel shall be:

<span id="page-86-1"></span>**[SWS\_RDS\_90245] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined channel 6 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

<span id="page-86-2"></span>**[SWS\_RDS\_90254] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

5

87 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of channel shall be set to the configured value, if it is not provided by

**8.2.2.1.1 channel**

**IIDC::channel**

d

c

d

**8.2.2.1.2 dbc**

**IIDC::dbc**

4 *Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined dbc (data block

<span id="page-87-0"></span>**[SWS\_RDS\_90250] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined dbs (data block

88 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

size) 8 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of dbs shall be set to the configured value, if it is not provided by the

The value range for dbc shall be:

0x00 00...0x00 FF : valid 0x01 00...0xFF FF : not used

application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* dbs

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint16\_t > *Syntax:* ara::core::Optional<std::uint16\_t> dbs;

The value range for dbs shall be:

0x00 00...0x00 FF : valid 0x00 01...0xFF FF : not used

application.

c

d

c

**8.2.2.1.3 dbs**

**IIDC::dbs**

count) 8 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of dbc shall be set to the configured value, if it is not provided by the

<span id="page-88-1"></span>**[SWS\_RDS\_90259] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint32\_t optional member variable which represents the IEEE1722 defined fdf\_with\_sph

<span id="page-88-0"></span>**[SWS\_RDS\_90257] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

5

89 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

IIDC. The value shall be considered, if the sph header field value is set to 1.

(format dependent field) 24 bit header field of an IEEE1722 stream with subtype IEC68133\_

For transmission, the value of fdf\_with\_sph shall be set to the configured value, if it is not

**8.2.2.1.4 fdf\_with\_sph**

*Status:* DRAFT

*Kind:* variable

*Symbol:* fdf\_with\_sph

*Visibility:* protected

**8.2.2.1.5 fdf\_without\_sph**

*Status:* DRAFT

*Kind:* variable

*Symbol:* fdf\_without\_sph

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> fdf\_without\_sph;

**IIDC::fdf\_without\_sph**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint32\_t >

*Syntax:* ara::core::Optional<std::uint32\_t> fdf\_with\_sph;

provided by the application.

The value range for fdf\_with\_sph shall be: 0x00 00 00 00 ... 0x00 FF FF FF : valid 0x01 FF FF FF ... 0xFF FF FF FF : not used

**IIDC::fdf\_with\_sph**

d

c

d

4 *Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined fdf\_without\_sph

<span id="page-89-0"></span>**[SWS\_RDS\_90256] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined fmt (stream

90 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

format) 6 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of fmt shall be set to the configured value, if it is not provided by the

The value range for fdf\_without\_sph shall be:

0x00 00...0x00 FF : valid 0x01 00...0xFF FF : not used

provided by the application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* fmt

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> fmt;

> 0x00...0x3F : valid 0x4F...0xFF : not used

application.

The value range for fmt shall be:

c

**8.2.2.1.6 fmt**

**IIDC::fmt**

d

c

(format dependent field) 8 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of fdf\_without\_sph shall be set to the configured value, if it is not

<span id="page-90-1"></span>**[SWS\_RDS\_90251] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined fn (fraction

<span id="page-90-0"></span>**[SWS\_RDS\_90248] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

5

91 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

number) 2 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of fn shall be set to the configured value, if it is not provided by the

**8.2.2.1.7 fn**

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* qi\_1

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> qi\_1;

**8.2.2.1.8 qi\_1**

**IIDC::qi\_1**

*Symbol:* fn

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> fn;

> 0x00...0x03 : valid 0x04...0xFF : not used

application.

The value range for fn shall be:

**IIDC::fn**

d

c

d

4 *Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined qi\_1 (quadlet

<span id="page-91-0"></span>**[SWS\_RDS\_90255] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined qi\_2 (quadlet

92 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

indicator) 2 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of qi\_2 shall be set to the configured value, if it is not provided by the

The value range for qi\_1 shall be:

0x00...0x03 : valid 0x04...0xFF : not used

application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* qi\_2

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> qi\_2;

> 0x00...0x03 : valid 0x04...0xFF : not used

application.

The value range for qi\_2 shall be:

**8.2.2.1.9 qi\_2**

**IIDC::qi\_2**

c

d

c

indicator) 2 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of qi\_1 shall be set to the configured value, if it is not provided by the

<span id="page-92-1"></span>**[SWS\_RDS\_90252] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined qpc (quadlet

<span id="page-92-0"></span>**[SWS\_RDS\_90249] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

5

93 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

padding count) 3 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of qpc shall be set to the configured value, if it is not provided by the

**8.2.2.1.10 qpc**

*Status:* DRAFT

*Kind:* variable

*Symbol:* qpc

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* sid

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> sid;

**8.2.2.1.11 sid**

**IIDC::sid**

d

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> qpc;

> 0x00...0x07 : valid 0x08...0xFF : not used

application.

The value range for qpc shall be:

**IIDC::qpc**

d

c

4

<span id="page-93-0"></span>**[SWS\_RDS\_90253] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined sph (source

94 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

package header) 1 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of sph shall be set to the configured value, if it is not provided by the

indentifier) 6 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of sid shall be set to the configured value, if it is not provided by the

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined sid (source

The value range for sid shall be:

0x00...0x3F : valid 0x40...0xFF : not used

application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* sph

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> sph;

> 0x00...0x01 : valid 0x02...0xFF : not used

application.

The value range for sph shall be:

**8.2.2.1.12 sph**

**IIDC::sph**

c

d

c

<span id="page-94-0"></span>**[SWS\_RDS\_90247] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined sy 4 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

<span id="page-94-1"></span>**[SWS\_RDS\_90258] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

5

95 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of sy shall be set to the configured value, if it is not provided by the

**8.2.2.1.13 sy**

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* syt

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint32\_t > *Syntax:* ara::core::Optional<std::uint32\_t> syt;

**8.2.2.1.14 syt**

**IIDC::syt**

d

*Symbol:* sy

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> sy;

> 0x00...0x0F : valid 0x10...0xFF : not used

application.

The value range for sy shall be:

**IIDC::sy**

d

c

4

The value range for syt shall be: 0x00 00 00 00 ... 0x00 00 FF FF : valid

<span id="page-95-0"></span>**[SWS\_RDS\_90244] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined tag 2 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

96 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of tag shall be set to the configured value, if it is not provided by the

(synchronization timing) 16 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

For transmission, the value of syt shall be set to the configured value, if it is not provided by the

*Description:* std::uint32\_t optional member variable which represents the IEEE1722 defined syt

0x00 01 00 00 ... 0xFF FF FF FF : not used

application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* tag

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> tag;

> 0x00...0x03 : valid 0x04...0xFF : not used

application.

The value range for tag shall be:

**8.2.2.1.15 tag**

**IIDC::tag**

d

c

c

<span id="page-96-1"></span>**[SWS\_RDS\_90246] Definition of API variable ara::rds::IEEE1722Datagram61883\_**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined tcode (type code) 4 bit header field of an IEEE1722 stream with subtype IEC68133\_IIDC.

<span id="page-96-2"></span>**[SWS\_RDS\_90260] Definition of API function ara::rds::IEEE1722Datagram61883\_**

5

97 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of tcode shall be set to the configured value, if it is not provided by

**8.2.2.1.16 tcode**

*Status:* DRAFT

*Kind:* variable

*Symbol:* tcode

*Visibility:* protected

**8.2.2.2.1.1 Destructor**

<span id="page-96-0"></span>**8.2.2.2 Public Member Functions**

**8.2.2.2.1 Special Member Functions**

**IIDC::~IEEE1722Datagram61883\_IIDC**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2) *Syntax:* ~IEEE1722Datagram61883\_IIDC () noexcept;

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722Datagram61883\\_IIDC](#page-85-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> tcode;

> 0x00...0x0F : valid 0x10...0xFF : not used

the application.

The value range for tcode shall be:

**IIDC::tcode**

d

c

d

4

*Description:* Destructor of the IEEE1722Datagram61883\_IIDC that deletes the IEEE1722Datagram61883\_

<span id="page-97-1"></span>**[SWS\_RDS\_90261] Definition of API class ara::rds::IEEE1722DatagramAAF**

*Syntax:* class IEEE1722DatagramAAF final : protected IEEE1722Datagram AVTPDUCommonStreamHeaderFields {...};

*Description:* This class defines an object which represents the IEEE1722 definded subtype AAF header

98 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-97-2"></span>fields. Data length (stream\_data\_length) and payload (data) is derived from class

*Thread Safety:* not thread-safe

*Status:* DRAFT

*Kind:* class

<span id="page-97-0"></span>**8.2.3 Class: IEEE1722DatagramAAF**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* IEEE1722DatagramAAF

c

d

c

IIDC instance.

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

IEEE1722Datagram.

*Base class:* IEEE1722DatagramAVTPDUCommonStreamHeaderFields

<span id="page-98-0"></span>**8.2.3.1 Protected Member Variables**

<span id="page-98-1"></span>**[SWS\_RDS\_90270] Definition of API variable ara::rds::IEEE1722Datagram**

**8.2.3.1.1 aes3\_data\_type\_h**

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* aes3\_data\_type\_h

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> aes3\_data\_type\_h;

The value range for event shall be:

0x00 00...0x00 FF : valid 0x01 00...0xFF FF : not used

by the application.

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> aes3\_data\_type\_l;

*Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined aes3\_data\_ type\_h 8 bit header field of an IEEE1722 stream with subtype AAF.

<span id="page-98-2"></span>**[SWS\_RDS\_90272] Definition of API variable ara::rds::IEEE1722Datagram**

5

99 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, if format is set to a value which represents a AES3 stream data encapsulation the middleware shall set value of aes3\_data\_type\_h to the configured value, if it is not provided

**AAF::aes3\_data\_type\_h**

*Kind:* variable

*Visibility:* protected

**8.2.3.1.2 aes3\_data\_type\_l**

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

**AAF::aes3\_data\_type\_l**

*Kind:* variable

*Symbol:* aes3\_data\_type\_l

d

c

d

4 *Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined aes3\_data\_ type\_l 8 bit header field of an IEEE1722 stream with subtype AAF.

<span id="page-99-0"></span>**[SWS\_RDS\_90271] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined aes3\_dt\_ref

100 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

(aes3\_data\_type reference) 3 bit header field of an IEEE1722 stream with subtype AAF.

For transmission, if format is set to a value which represents a AES3 stream data encapsulation the middleware shall set value of aes3\_data\_type\_h to the configured value, if it is not provided

For transmission, if format is set to a value which represents a AES3 stream data encapsulation the middleware shall set value of aes3\_data\_type\_h to the configured value, if it is not provided

The value range for event shall be:

0x00 00...0x00 FF : valid 0x01 00...0xFF FF : not used

by the application.

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint8\_t >

0x00...0x07 : valid 0x08...0xFF : not used

by the application.

*Syntax:* ara::core::Optional<std::uint8\_t> aes3\_dt\_ref;

The value range for event shall be:

*Visibility:* protected

**8.2.3.1.3 aes3\_dt\_ref**

*Status:* DRAFT

*Kind:* variable

*Symbol:* aes3\_dt\_ref

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

**AAF::aes3\_dt\_ref**

c

d

c

<span id="page-100-1"></span>**[SWS\_RDS\_90267] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined bit\_depth 8 bit

<span id="page-100-0"></span>**[SWS\_RDS\_90266] Definition of API variable ara::rds::IEEE1722Datagram**

5

101 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value of bit\_depth to the configured value, if it is not

header field of an IEEE1722 stream with subtype AAF.

**8.2.3.1.4 bit\_depth**

*Status:* DRAFT

*Kind:* variable

*Symbol:* bit\_depth

*Visibility:* protected

**8.2.3.1.5 channels\_per\_frame**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* channels\_per\_frame

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> channels\_per\_frame;

**AAF::channels\_per\_frame** *Status:* DRAFT

*Kind:* variable

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> bit\_depth;

The value range for event shall be:

0x00 00...0x00 FF : valid 0x01 00...0xFF FF : not used

provided by the application.

**AAF::bit\_depth**

d

c

d

4 *Description:* std::uint16\_t member variable which represents the IEEE1722 defined channels\_per\_frame 10 bit header field of an IEEE1722 stream with subtype AAF.

<span id="page-101-0"></span>**[SWS\_RDS\_90264] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined event 4 bit header

102 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value of evt to 0, if it is not provided by the application.

field of an IEEE1722 stream with subtype AAF.

The value range for event shall be:

For transmission, the middleware shall set value of channels\_per\_frame to the configured value,

The value range for event shall be:

if it is not provided by the application.

0x00 00...0x03 FF : valid 0x00 40...0xFF FF : not used

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* evt

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> evt;

> 0x00...0x0F : valid 0x10...0xFF : not used

c

**8.2.3.1.6 evt**

**AAF::evt**

d

c

<span id="page-102-0"></span>**[SWS\_RDS\_90262] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t member variable which represents the IEEE1722 defined format 8 bit header field of

0x01 (FLOAT\_32BIT;represents PCM stream data encapsulation) 0x02 (INT\_32BIT; represents PCM stream data encapsulation) 0x03 (INT\_24BIT; represents PCM stream data encapsulation) 0x04 (INT\_16BIT; represents PCM stream data encapsulation) 0x05 (AES3\_32BIT: represents AES3 stream data encapsulation)

For transmission, the value shall be provided by the application.

<span id="page-102-1"></span>**[SWS\_RDS\_90268] Definition of API variable ara::rds::IEEE1722Datagram**

5

103 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

0x00 (User; represents PCM stream data encapsulation)

**8.2.3.1.7 format**

*Status:* DRAFT

*Kind:* variable

*Symbol:* format

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* nfr

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint8\_t >

*Type:* std::uint8\_t

*Syntax:* std::uint8\_t format;

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

0x06 ... 0xFF : reserverd

an IEEE1722 stream with subtype AAF. The following format values are defined:

**AAF::format**

d

c

**8.2.3.1.8 nfr**

**AAF::nfr**

d

4

*Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined nfr (nominal frame rate) 4 bit header field of an IEEE1722 stream with subtype AAF.

<span id="page-103-0"></span>**[SWS\_RDS\_90265] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined nsr (nominal

sample rate) 4 bit header field of an IEEE1722 stream with subtype AAF.

104 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value of nsr to the configured value, if it is not

For transmission, if format is set to a value which represents a AES3 stream data encapsulation the middleware shall set value of bit\_depth to the configured value, if it is not provided by the

*Syntax:* ara::core::Optional<std::uint8\_t> nfr;

0x00...0x0F : valid 0x10...0xFF : not used

application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* nsr

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> nsr;

> 0x00...0x0F : valid 0x10...0xFF : not used

The value range for event shall be:

provided by the application.

c

**8.2.3.1.9 nsr**

**AAF::nsr**

d

c

The value range for event shall be:

<span id="page-104-0"></span>**[SWS\_RDS\_90263] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t member variable which represents the IEEE1722 defined sp (sparse timestamp) 1 bit header field of an IEEE1722 stream with subtype AAF.

For transmission, the value shall be provided by the application.

<span id="page-104-1"></span>**[SWS\_RDS\_90269] Definition of API variable ara::rds::IEEE1722Datagram**

5

105 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The value range for sparse timestamp shall be:

**8.2.3.1.10 sp**

*Status:* DRAFT

*Kind:* variable

*Type:* std::uint8\_t *Syntax:* std::uint8\_t sp;

*Visibility:* protected

**8.2.3.1.11 streams\_per\_frame**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* streams\_per\_frame

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> streams\_per\_frame;

**AAF::streams\_per\_frame** *Status:* DRAFT

*Kind:* variable

*Symbol:* sp

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2)

> 0x00...0x01 : valid 0x01...0xFF : not used

**AAF::sp**

d

c

d

4 *Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined streams\_per\_ frame 10 bit header field of an IEEE1722 stream with subtype AAF.

<span id="page-105-1"></span>**[SWS\_RDS\_90273] Definition of API function ara::rds::IEEE1722Datagram**

*Description:* Destructor of the IEEE1722DatagramAAF that deletes the IEEE1722DatagramAAF instance.

106 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, if format is set to a value which represents a AES3 stream data encapsulation, then the middleware shall set value of streams\_per\_frame to the configured value, if it is not

The value range for event shall be:

0x00 00...0x03 FF : valid 0x04 00...0xFF FF : not used

provided the application.

*Visibility:* protected

**8.2.3.2.1.1 Destructor**

<span id="page-105-0"></span>**8.2.3.2 Public Member Functions**

**AAF::~IEEE1722DatagramAAF** *Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramAAF](#page-97-2) *Syntax:* ~IEEE1722DatagramAAF () noexcept;

**8.2.3.2.1 Special Member Functions**

c

d

c

<span id="page-106-0"></span>**8.2.4 Class: IEEE1722DatagramAVTPDUCommonHeaderFields**

**DUCommonHeaderFields** *Status:* DRAFT

*Kind:* class

d

c

d

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds

<span id="page-106-1"></span>**8.2.4.1 Protected Member Variables**

**8.2.4.1.1 avtpStreamDataSubtype**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* avtpStreamDataSubtype *Type:* std::uint16\_t

*Status:* DRAFT

*Kind:* variable

*Base class:* IEEE1722Datagram

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Symbol:* IEEE1722DatagramAVTPDUCommonHeaderFields

**DUCommonHeaderFields::avtpStreamDataSubtype**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Syntax:* std::uint16\_t avtpStreamDataSubtype;

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonHeaderFields](#page-106-4)

<span id="page-106-4"></span>IEEE1722Datagram {...};

*Syntax:* class IEEE1722DatagramAVTPDUCommonHeaderFields : protected

*Description:* This class defines a IEEE1722DatagramAVTPDUCommonHeaderFields object which

between all IEEE1722 defined AVTP stream data subtypes.

<span id="page-106-3"></span>**[SWS\_RDS\_90230] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

5

107 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

represents IEEE1722 defined AVTPDU common header fields. Those header fields are shared

<span id="page-106-2"></span>**[SWS\_RDS\_90229] Definition of API class ara::rds::IEEE1722DatagramAVTP-**

4 *Description:* std::uint16\_t member variable which represents the used IEEE1722 defined AVTP stream data

<span id="page-107-0"></span>**[SWS\_RDS\_90231] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

The following AVTP stream data subtypes shall be supported:

subtype header field.

0x00 (61883\_IIDC) 0x02 (AAF) 0x04 (CRF) 0x05 (TSCF) 0x07 (RVF) 0x82 (NTSCF)

*Visibility:* protected

**8.2.4.1.2 headerSpecific**

*Status:* DRAFT

*Kind:* variable

*Symbol:* headerSpecific *Type:* std::uint8\_t

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

**DUCommonHeaderFields::headerSpecific**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Syntax:* std::uint8\_t headerSpecific;

header field.

0x00...0x01 : valid 0x02...0xFF : not used

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonHeaderFields](#page-106-4)

The value range for headerSpecific shall be:

*Description:* std::uint8\_t member variable which represents the IEEE1722 defined header specific 1 bit

108 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

c

d

c

<span id="page-108-1"></span>**[SWS\_RDS\_90232] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Description:* std::uint8\_t member variable which represents the IEEE1722 defined version 3 bit header field.

<span id="page-108-2"></span>**[SWS\_RDS\_90233] Definition of API function ara::rds::IEEE1722DatagramAVTP-DUCommonHeaderFields::~IEEE1722DatagramAVTPDUCommonHeaderFields**

**8.2.4.1.3 version**

d

c

d

c

**DUCommonHeaderFields::version** *Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

0x00...0x07 : valid 0x08...0xFF : not used

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonHeaderFields](#page-106-4)

The value range for version shall be:

*Kind:* variable

*Symbol:* version

*Visibility:* protected

**8.2.4.2.1.1 Destructor**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonHeaderFields](#page-106-4) *Syntax:* ~IEEE1722DatagramAVTPDUCommonHeaderFields () noexcept;

*Description:* Destructor of the IEEE1722DatagramAVTPDUCommonHeaderFields that deletes the IEEE1722DatagramAVTPDUCommonHeaderFields instance.

109 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-108-0"></span>**8.2.4.2 Public Member Functions**

**8.2.4.2.1 Special Member Functions**

*Type:* std::uint8\_t

*Syntax:* std::uint8\_t version;

<span id="page-109-0"></span>**8.2.5 Class: IEEE1722DatagramAVTPDUCommonStreamHeaderFields**

**DUCommonStreamHeaderFields** *Status:* DRAFT

*Kind:* class

d

c

d

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds

<span id="page-109-1"></span>**8.2.5.1 Protected Member Variables**

**DUCommonStreamHeaderFields::avtp\_timestamp**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Type:* ara::core::Optional< ara::tsync::Timestamp >

**8.2.5.1.1 avtp\_timestamp**

*Status:* DRAFT

*Kind:* variable

*Symbol:* avtp\_timestamp

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Symbol:* IEEE1722DatagramAVTPDUCommonStreamHeaderFields *Base class:* IEEE1722DatagramAVTPDUCommonHeaderFields

<span id="page-109-2"></span>**[SWS\_RDS\_90234] Definition of API class ara::rds::IEEE1722DatagramAVTP-**

*Syntax:* class IEEE1722DatagramAVTPDUCommonStreamHeaderFields : protected IEEE1722DatagramAVTPDUCommonHeaderFields {...}; *Description:* This class defines a IEEE1722DatagramAVTPDUCommonStreamHeaderFields object which represents IEEE1722 defined AVTPDU common stream header fields.

<span id="page-109-3"></span>**[SWS\_RDS\_90237] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4)

5

110 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Syntax:* ara::core::Optional<ara::tsync::Timestamp> avtp\_timestamp;

subtypes: 61883\_IIDC, AAF, RVF and TSCF.

<span id="page-109-4"></span>Those header fields are shared between the following IEEE1722 defined AVTP stream data

4 *Description:* ara::tsync::Timestamp optional member variable which represents the IEEE1722 defined avtp\_

> 0x00 00 00 00 00 00 00 00 ... 0x00 00 00 00 FF FF FF FF: valid 0x00 00 00 01 00 00 00 00 ... 0xFF FF FF FF FF FF FF FF: not used

<span id="page-110-0"></span>**[SWS\_RDS\_90235] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4)

*Description:* std::uint64\_t optional member variable which represents the MAC address part of the IEEE1722

0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF: valid 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FF: not used

111 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

id consist of the following fragment: 48bit MAC address and 16bit unique id.

This is used for a unambiguous identification of the IEEE1722 stream. Please note, the stream

For transmission, the middleware shall set the MAC address part which is configured, if it is not

The value range for avtp\_timestamp shall be:

by the application.

**DUCommonStreamHeaderFields::mac\_address**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Type:* ara::core::Optional< std::uint64\_t >

*Syntax:* ara::core::Optional<std::uint64\_t> mac\_address;

The value range for mac\_address shall be:

defined stream id header field.

provided by the application.

*Visibility:* protected

**8.2.5.1.2 mac\_address**

*Status:* DRAFT

*Kind:* variable

*Symbol:* mac\_address

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

c

d

c

timestamp (a.k.a AVTP presentation time) 32 bit header field used for this IEEE1722 stream.

For transmission, the middleware shall calculate the AVTP presentation time, if it is not provided

<span id="page-111-0"></span>**[SWS\_RDS\_90238] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4)

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined mr (media clock

<span id="page-111-1"></span>**[SWS\_RDS\_90240] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4)

5

112 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value of mr to 0, if it is not provided by the application.

**8.2.5.1.3 mr**

d

c

d

**DUCommonStreamHeaderFields::mr**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> mr;

> 0x00...0x01 : valid 0x02...0xFF : not used

**DUCommonStreamHeaderFields::sequenceNum**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Type:* ara::core::Optional< std::uint8\_t >

*Syntax:* ara::core::Optional<std::uint8\_t> sequenceNum;

restart) 1 bit header field.

The value range for version shall be:

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

**8.2.5.1.4 sequenceNum**

*Status:* DRAFT

*Kind:* variable

*Symbol:* sequenceNum

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* mr

4 *Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined sequence number

<span id="page-112-0"></span>**[SWS\_RDS\_90241] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4)

*Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined tu (avtp\_timestamp

corresponding global time base, if it is not provided by the application.

113 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value of tu according the current state of the

For transmission, the middleware shall increase the sequence number with 0x01 for each transmission request, if it is not provided by the application. If the sequence number reaches the

8 bit header field.

0x00...0xFF : valid

*Visibility:* protected

**DUCommonStreamHeaderFields::tu**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> tu;

> 0x00...0x01 : valid 0x02...0xFF : not used

uncertain) 1 bit header field.

The value range for version shall be:

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* tu

c

d

c

**8.2.5.1.5 tu**

The value range for version shall be:

maximum value, then it should re-start with 0x00.

<span id="page-113-1"></span>**[SWS\_RDS\_90239] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4)

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined tv (avtp timestamp

<span id="page-113-0"></span>**[SWS\_RDS\_90236] Definition of API variable ara::rds::IEEE1722DatagramAVTP-**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4)

5

114 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value of tv to 0, if it is not provided by the application.

**8.2.5.1.6 tv**

d

c

d

**DUCommonStreamHeaderFields::tv**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> tv;

> 0x00...0x01 : valid 0x02...0xFF : not used

**DUCommonStreamHeaderFields::unique\_id**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Type:* ara::core::Optional< std::uint64\_t >

*Syntax:* ara::core::Optional<std::uint64\_t> unique\_id;

valid) 1 bit header field.

The value range for version shall be:

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

**8.2.5.1.7 unique\_id**

*Status:* DRAFT

*Kind:* variable

*Symbol:* unique\_id

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* tv

4 *Description:* std::uint16\_t optional member variable which represents the unique id part of the IEEE1722

<span id="page-114-1"></span>**[SWS\_RDS\_90242] Definition of API function ara::rds::IEEE1722Datagram AVTPDUCommonStreamHeaderFields::~IEEE1722DatagramAVTPDUCommon**

*Scope:* [class ara::rds::IEEE1722DatagramAVTPDUCommonStreamHeaderFields](#page-109-4) *Syntax:* ~IEEE1722DatagramAVTPDUCommonStreamHeaderFields () noexcept;

*Description:* Destructor of the IEEE1722DatagramAVTPDUCommonStreamHeaderFields that deletes the IEEE1722DatagramAVTPDUCommonStreamHeaderFields instance.

115 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

id consist of the following fragment: 48bit MAC address and 16bit unique id.

This is used for a unambiguous identification of the IEEE1722 stream. Please note, the stream

For transmission, the middleware shall set the unique address part which is configured, if it is not

defined stream id header field.

0x00 00 ... 0xFF FF: valid

provided by the application.

*Visibility:* protected

**8.2.5.2.1.1 Destructor**

**StreamHeaderFields**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

<span id="page-114-0"></span>**8.2.5.2 Public Member Functions**

**8.2.5.2.1 Special Member Functions**

c

d

c

The value range for mac\_address shall be:

<span id="page-115-0"></span>**8.2.6 Class: IEEE1722DatagramCRF**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* IEEE1722DatagramCRF

<span id="page-115-1"></span>**8.2.6.1 Protected Member Variables**

**8.2.6.1.1 base\_frequency**

*Status:* DRAFT

*Kind:* variable

*Symbol:* base\_frequency

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint32\_t >

*Syntax:* ara::core::Optional<std::uint32\_t> base\_frequency;

**CRF::base\_frequency**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Base class:* IEEE1722DatagramAVTPDUCommonHeaderFields

*Status:* DRAFT

*Kind:* class

d

c

d

<span id="page-115-2"></span>**[SWS\_RDS\_90293] Definition of API class ara::rds::IEEE1722DatagramCRF**

*Syntax:* class IEEE1722DatagramCRF final : protected IEEE1722Datagram

*Description:* This class defines an object which represents the IEEE1722 definded subtype CRF header fields

<span id="page-115-3"></span>**[SWS\_RDS\_90302] Definition of API variable ara::rds::IEEE1722Datagram**

5

116 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Data length (stream\_data\_length) and payload (data) is derived from class IEEE1722Datagram. Data length and payload representing the IEEE1722 defined crf\_data\_length and crf\_data.

<span id="page-115-4"></span>AVTPDUCommonHeaderFields {...};

4 *Description:* std::uint32\_t optinal member variable which represents the IEEE1722 defined base\_frequency 29 bit header field of an IEEE1722 stream with subtype CRF.

<span id="page-116-0"></span>**[SWS\_RDS\_90295] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined fs (frame sync) 1

117 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value to 0, if it is not provided by the application.

For transmission, the middleware shall set the value of base\_frequency to the configured value,

The value range for event shall be: 0x00 00 00 00 ... 0x1F FF FF FF : valid 0x20 00 00 00 ... 0xFF FF FF FF : not used

if it is not be provided by the application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* fs

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> fs;

bit header field.

0x00...0x01 : valid 0x02...0xFF : not used

The value range for version shall be:

c

**8.2.6.1.2 fs**

**CRF::fs**

d

c

<span id="page-117-1"></span>**[SWS\_RDS\_90299] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint64\_t optinal member variable which represents the MAC address part of the IEEE1722

0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF: valid 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FF: not used

<span id="page-117-0"></span>**[SWS\_RDS\_90294] Definition of API variable ara::rds::IEEE1722Datagram**

5

118 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

id consist of the following fragment: 48bit MAC address and 16bit unique id.

This is used for a unambiguous identification of the IEEE1722 stream. Please note, the stream

For transmission, the middleware shall set the MAC address part which is configured, if it is not

**8.2.6.1.3 mac\_address**

*Status:* DRAFT

*Kind:* variable

*Symbol:* mac\_address

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* mr

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> mr;

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint64\_t >

*Syntax:* ara::core::Optional<std::uint64\_t> mac\_address;

The value range for mac\_address shall be:

defined stream id header field.

provided by the application.

**CRF::mac\_address**

d

c

**8.2.6.1.4 mr**

**CRF::mr**

d

4 *Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined mr (media clock

<span id="page-118-0"></span>**[SWS\_RDS\_90301] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined pull 3 bit header

119 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set the value of pull to the configured value, if it is not be

field of an IEEE1722 stream with subtype CRF.

The value range for event shall be:

provided by the application.

For transmission, the middleware shall set value to 0, if it is not provided by the application.

restart) 1 bit header field.

0x00...0x01 : valid 0x02...0xFF : not used

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* pull

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> pull;

> 0x00...0x07 : valid 0x08...0xFF : not used

c

d

c

**8.2.6.1.5 pull**

**CRF::pull**

The value range for version shall be:

<span id="page-119-0"></span>**[SWS\_RDS\_90297] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined sequence number

<span id="page-119-1"></span>**[SWS\_RDS\_90303] Definition of API variable ara::rds::IEEE1722Datagram**

5

120 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall increase the sequence number with 0x01 for each transmission request, if it is not provided by the application. If the sequence number reaches the

**8.2.6.1.6 sequenceNum**

*Status:* DRAFT

*Kind:* variable

*Symbol:* sequenceNum

*Visibility:* protected

**8.2.6.1.7 timestamp\_interval**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Symbol:* timestamp\_interval

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> timestamp\_interval;

**CRF::timestamp\_interval** *Status:* DRAFT

*Kind:* variable

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint8\_t >

0x00...0xFF : valid

header field.

*Syntax:* ara::core::Optional<std::uint8\_t> sequenceNum;

The value range for version shall be:

maximum value, then it should re-start with 0x00.

**CRF::sequenceNum**

d

c

d

4

<span id="page-120-0"></span>**[SWS\_RDS\_90296] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined tu (avtp\_timestamp

corresponding global time base, if it is not provided by the application.

121 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value according the current state of the

timestamp\_interval 16 bit header field of an IEEE1722 stream with subtype CRF.

For transmission, the middleware shall set the value of timestamp\_interval to the configured

*Description:* std::uint16\_t optinal member timestamp\_interval which represents the IEEE1722 defined

The value range for event shall be:

value, if it is not be provided by the application.

0x00 00 ... 0xFF FF : valid

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* tu

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> tu;

> 0x00...0x01 : valid 0x02...0xFF : not used

uncertain) 1 bit header field.

The value range for version shall be:

c

**8.2.6.1.8 tu**

**CRF::tu**

d

c

<span id="page-121-0"></span>**[SWS\_RDS\_90298] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined type 8 bit header

<span id="page-121-1"></span>**[SWS\_RDS\_90300] Definition of API variable ara::rds::IEEE1722Datagram**

5

122 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall set value to 0x00, if it is not provided by the application.

**8.2.6.1.9 type**

*Status:* DRAFT

*Kind:* variable

*Symbol:* type

*Visibility:* protected

**8.2.6.1.10 unique\_id**

*Status:* DRAFT

*Kind:* variable

*Symbol:* unique\_id

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> unique\_id;

**CRF::unique\_id**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> type;

> 0x00...0x0F : valid 0x10...0xFF : not used

The value range for type shall be:

field.

**CRF::type**

d

c

d

4 *Description:* std::uint16\_t optinal member variable which represents the unique id part of the IEEE1722

<span id="page-122-1"></span>**[SWS\_RDS\_90304] Definition of API function ara::rds::IEEE1722Datagram**

*Description:* Destructor of the IEEE1722DatagramCRF that deletes the IEEE1722DatagramCRF instance.

123 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

id consist of the following fragment: 48bit MAC address and 16bit unique id.

This is used for a unambiguous identification of the IEEE1722 stream. Please note, the stream

For transmission, the middleware shall set the unique address part which is configured, if it is not

defined stream id header field.

0x00 00 ... 0xFF FF: valid

provided by the application.

*Visibility:* protected

**8.2.6.2.1.1 Destructor**

<span id="page-122-0"></span>**8.2.6.2 Public Member Functions**

**CRF::~IEEE1722DatagramCRF** *Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramCRF](#page-115-4) *Syntax:* ~IEEE1722DatagramCRF () noexcept;

**8.2.6.2.1 Special Member Functions**

c

d

c

The value range for mac\_address shall be:

<span id="page-123-0"></span>**8.2.7 Class: IEEE1722DatagramNTSCF**

*Status:* DRAFT

*Kind:* class

d

c

d

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* IEEE1722DatagramNTSCF

<span id="page-123-1"></span>**8.2.7.1 Protected Member Variables**

**8.2.7.1.1 mac\_address**

**NTSCF::mac\_address**

*Status:* DRAFT

*Kind:* variable

*Symbol:* mac\_address

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramNTSCF](#page-123-4)

*Type:* ara::core::Optional< std::uint64\_t >

*Syntax:* ara::core::Optional<std::uint64\_t> mac\_address;

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Base class:* IEEE1722DatagramAVTPDUCommonHeaderFields

data\_length.

<span id="page-123-2"></span>**[SWS\_RDS\_90305] Definition of API class ara::rds::IEEE1722DatagramNTSCF**

*Syntax:* class IEEE1722DatagramNTSCF final : protected IEEE1722Datagram

*Description:* This class defines an object which represents the IEEE1722 definded subtype NTSCF header

<span id="page-123-3"></span>**[SWS\_RDS\_90308] Definition of API variable ara::rds::IEEE1722Datagram**

5

124 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

fields. Payload (data) is derived from class IEEE1722Datagram. Payload represents the IEEE1722 defined acf\_payload\_data. The data length is defined by the member variable ntscf\_

<span id="page-123-4"></span>AVTPDUCommonHeaderFields {...};

4 *Description:* std::uint64\_t optinal member variable which represents the MAC address part of the IEEE1722

> 0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF: valid 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FF: not used

<span id="page-124-0"></span>**[SWS\_RDS\_90306] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint16\_t member variable which represents the IEEE1722 defined ntscf\_data\_length 11 bit

125 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The value range for ntscf\_data\_length shall be:

payload\_data via an IEEE1722 stream

header field of an IEEE1722 stream. This member variable replaces the stream\_data\_length from base class IEEE1722Datagram. shall not be set Base class IEEE1722Datagram shall not

For reception, ntscf\_data\_length contain the number of data bytes received as payload via an

For transmission, ntscf\_data\_length contain the number of data bytes transmitted as acf\_

id consist of the following fragment: 48bit MAC address and 16bit unique id.

This is used for a unambiguous identification of the IEEE1722 stream. Please note, the stream

For transmission, the middleware shall set the MAC address part which is configured, if it is not

defined stream id header field.

provided by the application.

*Visibility:* protected

**8.2.7.1.2 ntscf\_data\_length**

**NTSCF::ntscf\_data\_length** *Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* ntscf\_data\_length *Type:* std::uint16\_t

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramNTSCF](#page-123-4)

*Syntax:* std::uint16\_t ntscf\_data\_length;

0x00 00 ... 0x03 FF: valid 0x04 00 ... 0xFF FF: not used

IEEE1722 stream

be set.

c

d

c

The value range for mac\_address shall be:

<span id="page-125-0"></span>**[SWS\_RDS\_90307] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optinal member variable which represents the IEEE1722 defined sequence number

<span id="page-125-1"></span>**[SWS\_RDS\_90309] Definition of API variable ara::rds::IEEE1722Datagram**

5

126 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the middleware shall increase the sequence number with 0x01 for each transmission request, if it is not provided by the application. If the sequence number reaches the

**8.2.7.1.3 sequenceNum**

**NTSCF::sequenceNum**

*Kind:* variable

*Symbol:* sequenceNum

*Visibility:* protected

**8.2.7.1.4 unique\_id**

**NTSCF::unique\_id**

*Status:* DRAFT

*Kind:* variable

*Symbol:* unique\_id

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramNTSCF](#page-123-4)

*Type:* ara::core::Optional< std::uint64\_t >

*Syntax:* ara::core::Optional<std::uint64\_t> unique\_id;

d

c

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramNTSCF](#page-123-4)

*Type:* ara::core::Optional< std::uint8\_t >

8 bit header field.

0x00...0xFF : valid

*Syntax:* ara::core::Optional<std::uint8\_t> sequenceNum;

The value range for version shall be:

maximum value, then it should re-start with 0x00.

4 *Description:* std::uint16\_t optinal member variable which represents the unique id part of the IEEE1722

<span id="page-126-1"></span>**[SWS\_RDS\_90310] Definition of API function ara::rds::IEEE1722Datagram**

*Description:* Destructor of the IEEE1722DatagramNTSCF that deletes the IEEE1722DatagramNTSCF

127 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

id consist of the following fragment: 48bit MAC address and 16bit unique id.

This is used for a unambiguous identification of the IEEE1722 stream. Please note, the stream

For transmission, the middleware shall set the unique address part which is configured, if it is not

defined stream id header field.

0x00 00 ... 0xFF FF: valid

provided by the application.

*Visibility:* protected

**8.2.7.2.1.1 Destructor**

<span id="page-126-0"></span>**8.2.7.2 Public Member Functions**

**8.2.7.2.1 Special Member Functions**

**NTSCF::~IEEE1722DatagramNTSCF**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramNTSCF](#page-123-4) *Syntax:* ~IEEE1722DatagramNTSCF () noexcept;

instance.

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

c

d

c

The value range for mac\_address shall be:

<span id="page-127-0"></span>**8.2.8 Class: IEEE1722DatagramRVF**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* IEEE1722DatagramRVF

<span id="page-127-1"></span>**8.2.8.1 Protected Member Variables**

**8.2.8.1.1 active\_pixels**

*Status:* DRAFT

*Kind:* variable

*Symbol:* active\_pixels

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

**RVF::active\_pixels**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

IEEE1722Datagram.

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint32\_t >

*Syntax:* ara::core::Optional<std::uint32\_t> active\_pixels;

*Base class:* IEEE1722DatagramAVTPDUCommonStreamHeaderFields

*Status:* DRAFT

*Kind:* class

d

c

d

<span id="page-127-2"></span>**[SWS\_RDS\_90276] Definition of API class ara::rds::IEEE1722DatagramRVF**

*Syntax:* class IEEE1722DatagramRVF final : protected IEEE1722Datagram AVTPDUCommonStreamHeaderFields {...};

*Description:* This class defines an object which represents the IEEE1722 definded subtype RVF header

<span id="page-127-3"></span>**[SWS\_RDS\_90277] Definition of API variable ara::rds::IEEE1722Datagram**

5

128 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-127-4"></span>fields. Data length (stream\_data\_length) and payload (data) is derived from class

4 *Description:* std::uint32\_t optional member variable which represents the IEEE1722 defined active\_pixels 16 bit header field of an IEEE1722 stream with subtype RVF.

<span id="page-128-0"></span>**[SWS\_RDS\_90279] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined ap (active pixel) 1

129 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of ap shall be set to the configured value, if it is not provided by the

header field of an IEEE1722 stream with subtype RVF.

For transmission, the value of active\_pixels shall be set to the configured value, if it is not

The value range for active\_pixels shall be: 0x00 00 00 00 ... 0x00 00 FF FF : valid 0x10 01 00 00 ... 0xFF FF FF FF : not used

provided by the application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* ap

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> ap;

> 0x00...0x01 : valid 0x02...0xFF : not used

application.

The value range for ap shall be:

c

**8.2.8.1.2 ap**

**RVF::ap**

d

c

<span id="page-129-1"></span>**[SWS\_RDS\_90288] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined colorspace 8 bit

<span id="page-129-0"></span>**[SWS\_RDS\_90281] Definition of API variable ara::rds::IEEE1722DatagramRVF::ef**

5

130 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of colorspace shall be set to the configured value, if it is not provided

header field of an IEEE1722 stream with subtype RVF.

**8.2.8.1.3 colorspace**

*Status:* DRAFT

*Kind:* variable

*Symbol:* colorspace

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Symbol:* ef

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t >

0x00...0x0F : valid 0x10...0xFF : not used

the application.

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> ef;

*Syntax:* ara::core::Optional<std::uint8\_t> colorspace;

The value range for colorspace shall be:

**RVF::colorspace**

d

c

d

**8.2.8.1.4 ef**

4 *Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined ef (end frame) 1 bit header field of an IEEE1722 stream with subtype RVF.

<span id="page-130-0"></span>**[SWS\_RDS\_90282] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined evt 4 bit header

131 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of evt shall be set to the configured value, if it is not provided by the

field of an IEEE1722 stream with subtype RVF.

The value range for evt shall be:

For transmission, the value of ef shall be set to the configured value, if it is not provided by the

The value range for ef shall be:

0x00...0x01 : valid 0x02...0xFF : not used

application.

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* evt

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> evt;

> 0x00...0x0F : valid 0x10...0xFF : not used

application.

c

**8.2.8.1.5 evt**

**RVF::evt**

d

c

<span id="page-131-0"></span>**[SWS\_RDS\_90280] Definition of API variable ara::rds::IEEE1722DatagramRVF::f**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined f (field) 1 bit header field of an IEEE1722 stream with subtype RVF.

<span id="page-131-1"></span>**[SWS\_RDS\_90287] Definition of API variable ara::rds::IEEE1722Datagram**

5

132 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of f shall be set to the configured value, if it is not provided by the

**8.2.8.1.6 f**

d

c

d

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

**8.2.8.1.7 frame\_rate**

*Status:* DRAFT

*Kind:* variable

*Symbol:* frame\_rate

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint16\_t >

*Syntax:* ara::core::Optional<std::uint16\_t> frame\_rate;

**RVF::frame\_rate**

*Symbol:* f

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> f;

> 0x00...0x01 : valid 0x02...0xFF : not used

application.

The value range for f shall be:

4 *Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined frame\_rate 8 bit

<span id="page-132-0"></span>**[SWS\_RDS\_90284] Definition of API variable ara::rds::IEEE1722DatagramRVF::i**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined i (interlaced) 1 bit

133 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of i shall be set to the configured value, if it is not provided by the

header field of an IEEE1722 stream with subtype RVF.

For transmission, the value of frame\_rate shall be set to the configured value, if it is not provided

header field of an IEEE1722 stream with subtype RVF.

The value range for frame\_rate shall be:

0x00 00...0x00 FF : valid 0x01 00...0xFF FF : not used

the application.

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> i;

> 0x00...0x01 : valid 0x02...0xFF : not used

application.

The value range for i shall be:

*Visibility:* protected

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

*Symbol:* i

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

c

d

c

**8.2.8.1.8 i**

<span id="page-133-0"></span>**[SWS\_RDS\_90290] Definition of API variable ara::rds::IEEE1722DatagramRVF::i\_**

*Description:* std::uint16\_t optional member variable which represents the IEEE1722 defined i\_seq\_num 8 bit

<span id="page-133-1"></span>**[SWS\_RDS\_90291] Definition of API variable ara::rds::IEEE1722Datagram**

5

134 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of i\_seq\_num shall be set to the configured value, if it is not provided

header field of an IEEE1722 stream with subtype RVF.

**8.2.8.1.9 i\_seq\_num**

*Status:* DRAFT

*Kind:* variable

*Symbol:* i\_seq\_num

*Visibility:* protected

**8.2.8.1.10 line\_number**

*Status:* DRAFT

*Kind:* variable

*Symbol:* line\_number

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint32\_t >

*Syntax:* ara::core::Optional<std::uint32\_t> line\_number;

**RVF::line\_number**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint16\_t >

0x00 00...0x00 FF : valid 0x01 00...0xFF FF : not used

the application.

*Syntax:* ara::core::Optional<std::uint16\_t> i\_seq\_num;

The value range for i\_seq\_num shall be:

**seq\_num**

d

c

d

4 *Description:* std::uint32\_t optional member variable which represents the IEEE1722 defined line\_number 16 bit header field of an IEEE1722 stream with subtype RVF.

<span id="page-134-0"></span>**[SWS\_RDS\_90289] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined num\_lines 4 bit

135 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of num\_lines shall be set to the configured value, if it is not provided

header field of an IEEE1722 stream with subtype RVF.

For transmission, the value of line\_number shall be set to the configured value, if it is not

The value range for line\_number shall be: 0x00 00 00 00 ... 0x00 00 FF FF : valid 0x00 01 00 00 ... 0xFF FF FF FF : not used

provided the application.

*Visibility:* protected

**8.2.8.1.11 num\_lines**

*Status:* DRAFT

*Kind:* variable

*Symbol:* num\_lines

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t >

0x00...0x0F : valid 0x10...0xFF : not used

the application.

*Syntax:* ara::core::Optional<std::uint8\_t> num\_lines;

The value range for num\_lines shall be:

**RVF::num\_lines**

c

d

c

<span id="page-135-0"></span>**[SWS\_RDS\_90283] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined pd (pull-down) 1 bit header field of an IEEE1722 stream with subtype RVF.

<span id="page-135-1"></span>**[SWS\_RDS\_90285] Definition of API variable ara::rds::IEEE1722Datagram**

5

136 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of pd shall be set to the configured value, if it is not provided by the

**8.2.8.1.12 pd**

*Status:* DRAFT

*Kind:* variable

*Visibility:* protected

**8.2.8.1.13 pixel\_depth**

*Status:* DRAFT

*Kind:* variable

*Symbol:* pixel\_depth

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t >

*Syntax:* ara::core::Optional<std::uint8\_t> pixel\_depth;

**RVF::pixel\_depth**

*Symbol:* pd

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t > *Syntax:* ara::core::Optional<std::uint8\_t> pd;

> 0x00...0x01 : valid 0x01...0xFF : not used

application.

The value range for pd shall be:

**RVF::pd**

d

c

d

4 *Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined pixel\_depth 4 bit

<span id="page-136-0"></span>**[SWS\_RDS\_90286] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint8\_t optional member variable which represents the IEEE1722 defined pixel\_format 4 bit

137 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of pixel\_format shall be set to the configured value, if it is not

header field of an IEEE1722 stream with subtype RVF.

For transmission, the value of pixel\_depth shall be set to the configured value, if it is not provided

header field of an IEEE1722 stream with subtype RVF.

The value range for pixel\_depth shall be:

0x00...0x0F : valid 0x01...0xFF : not used

the application.

*Visibility:* protected

**8.2.8.1.14 pixel\_format**

*Status:* DRAFT

*Kind:* variable

*Symbol:* pixel\_format

*Visibility:* protected

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint8\_t >

0x00...0x0F : valid 0x10...0xFF : not used

provided the application.

*Syntax:* ara::core::Optional<std::uint8\_t> pixel\_format;

The value range for pixel\_format shall be:

**RVF::pixel\_format**

c

d

c

<span id="page-137-1"></span>**[SWS\_RDS\_90278] Definition of API variable ara::rds::IEEE1722Datagram**

*Description:* std::uint32\_t optional member variable which represents the IEEE1722 defined total\_lines 16 bit

<span id="page-137-2"></span>**[SWS\_RDS\_90292] Definition of API function ara::rds::IEEE1722Datagram**

5

138 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

For transmission, the value of total\_lines shall be set to the configured value, if it is not provided

header field of an IEEE1722 stream with subtype RVF.

**8.2.8.1.15 total\_lines**

*Status:* DRAFT

*Kind:* variable

*Symbol:* total\_lines

*Visibility:* protected

**8.2.8.2.1.1 Destructor**

**RVF::~IEEE1722DatagramRVF** *Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4) *Syntax:* ~IEEE1722DatagramRVF () noexcept;

<span id="page-137-0"></span>**8.2.8.2 Public Member Functions**

**8.2.8.2.1 Special Member Functions**

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramRVF](#page-127-4)

*Type:* ara::core::Optional< std::uint32\_t >

the application.

*Syntax:* ara::core::Optional<std::uint32\_t> total\_lines;

The value range for total\_lines shall be: 0x00 00 00 00 ... 0x00 00 FF FF : valid 0x00 01 00 00 ... 0xFF FF FF FF : not used

**RVF::total\_lines**

d

c

d

4

*Description:* Destructor of the IEEE1722DatagramRVF that deletes the IEEE1722DatagramRVF instance.

<span id="page-138-1"></span>**[SWS\_RDS\_90274] Definition of API class ara::rds::IEEE1722DatagramTSCF**

*Syntax:* class IEEE1722DatagramTSCF final : protected IEEE1722Datagram AVTPDUCommonStreamHeaderFields {...};

*Description:* This class defines an object which represents the IEEE1722 definded subtype TSCF header

Payload represents the IEEE1722 defined acf\_payload\_data.

139 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Please note, the TSCF class do not define additional header fields, since all used header fields are covered by IEEE1722Datagram and IEEE1722DatagramAVTPDUCommonHeaderFields Data length (stream\_data\_length) and payload (data) is derived from class IEEE1722Datagram.

*Thread Safety:* not thread-safe

*Status:* DRAFT

*Kind:* class

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* IEEE1722DatagramTSCF

<span id="page-138-2"></span>fields.

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Base class:* IEEE1722DatagramAVTPDUCommonStreamHeaderFields

<span id="page-138-0"></span>**8.2.9 Class: IEEE1722DatagramTSCF**

c

d

c

<span id="page-139-0"></span>**8.2.9.1 Public Member Functions**

**TSCF::~IEEE1722DatagramTSCF** *Status:* DRAFT

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h" *Scope:* [class ara::rds::IEEE1722DatagramTSCF](#page-138-2) *Syntax:* ~IEEE1722DatagramTSCF () noexcept;

<span id="page-139-1"></span>**8.2.10 Class: IEEE1722RawDataStreamConsumer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds

*Syntax:* template <class T>

*Symbol:* IEEE1722RawDataStreamConsumer

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00413](#page-19-1)

**8.2.9.1.1.1 Destructor**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Status:* DRAFT

*Kind:* class

d

c

d

c

**Consumer**

**8.2.9.1.1 Special Member Functions**

<span id="page-139-3"></span>**[SWS\_RDS\_90275] Definition of API function ara::rds::IEEE1722Datagram**

*Description:* Destructor of the IEEE1722DatagramTSCF that deletes the IEEE1722DatagramTSCF instance.

<span id="page-139-2"></span>**[SWS\_RDS\_90311] Definition of API class ara::rds::IEEE1722RawDataStream**

class IEEE1722RawDataStreamConsumer final {...}; *Template param:* T the type of the used IEEE1722 stream sub type (e.g. IEEE1722

140 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* This class defines a IEEE1722RawDataStreamConusmer object for consuming (reading)

IEEE1722 streams from a network connection.

<span id="page-139-4"></span>AAF (audio) sub type)

<span id="page-140-0"></span>**8.2.10.1 Public Member Functions**

**8.2.10.1.1.1 Copy Constructor**

*Status:* DRAFT

*Kind:* function

**8.2.10.1.1.2 Default Constructor**

*Status:* DRAFT

*Kind:* function

d

c

d

c

**8.2.10.1.1 Special Member Functions**

**Consumer::IEEE1722RawDataStreamConsumer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

&)=delete;

**Consumer::IEEE1722RawDataStreamConsumer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4) *Syntax:* IEEE1722RawDataStreamConsumer ()=delete;

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00145](#page-18-2)

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4)

<span id="page-140-2"></span>**[SWS\_RDS\_90316] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* IEEE1722RawDataStreamConsumer (const IEEE1722RawDataStreamConsumer

<span id="page-140-1"></span>**[SWS\_RDS\_90313] Definition of API function ara::rds::IEEE1722RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00129,](#page-17-3) [RS\\_AP\\_00146](#page-18-4)

*Description:* The default constructor for IEEE1722RawDataStreamConsumer shall not be used.

141 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* The copy constructor for IEEE1722RawDataStreamConsumer shall not be used.

**8.2.10.1.1.3 Move Constructor**

*Status:* DRAFT

*Kind:* function

**Consumer::operator=**

*Status:* DRAFT

*Kind:* function

d

c

d

c

**Consumer::IEEE1722RawDataStreamConsumer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

&&rdsc)=delete;

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4)

[Consumer](#page-139-4) &)=delete;

**8.2.10.1.1.4 Copy Assignment Operator**

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4)

<span id="page-141-1"></span>**[SWS\_RDS\_90314] Definition of API function ara::rds::IEEE1722RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_AP\\_00129,](#page-17-3) [RS\\_-](#page-17-5)

<span id="page-141-0"></span>**[SWS\_RDS\_90317] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* [IEEE1722RawDataStreamConsumer](#page-139-4) & operator= (const [IEEE1722RawDataStream](#page-139-4)

142 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* The copy assignment operator for IEEE1722RawDataStreamConsumer shall not be used.

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00119,](#page-17-6) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00145](#page-18-2)

[AP\\_00132,](#page-17-5) [RS\\_AP\\_00145](#page-18-2)

*Syntax:* IEEE1722RawDataStreamConsumer (IEEE1722RawDataStreamConsumer

*Description:* The move constructor for IEEE1722RawDataStreamConsumer shall not be used.

**8.2.10.1.1.5 Move Assignment Operator**

**Consumer::operator=**

d

c

d

c

*Status:* DRAFT

*Kind:* function

**8.2.10.1.1.6 Destructor**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-142-0"></span>**[SWS\_RDS\_90315] Definition of API function ara::rds::IEEE1722RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00119,](#page-17-6) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_-](#page-17-5)

*Syntax:* [IEEE1722RawDataStreamConsumer](#page-139-4) & operator= [\(IEEE1722RawDataStream](#page-139-4)

*Description:* The move assignment operator for IEEE1722RawDataStreamConsumer shall not be used.

<span id="page-142-1"></span>**[SWS\_RDS\_90318] Definition of API function ara::rds::IEEE1722RawDataStream**

*Description:* Destructor of the IEEE1722RawDataStreamConsumer that deletes the IEEE1722RawData

143 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

If the intance is still connected to corresponding data link layer socket, the connection is closed and shut down (calling Shutdown()) before destroying the IEEE1722RawDataStreamConsumer

[AP\\_00132,](#page-17-5) [RS\\_AP\\_00145](#page-18-2)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

**Consumer::~IEEE1722RawDataStreamConsumer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4) *Syntax:* ~IEEE1722RawDataStreamConsumer () noexcept;

StreamConsumer instance.

object.

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4)

[Consumer](#page-139-4) &&rdsc)=delete;

**8.2.10.1.2 Member Functions**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

RawErrc::kInterruptedBy

initialized here.

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4) *Syntax:* ara::core::Result< void > Connect () noexcept;

<span id="page-143-0"></span>**[SWS\_RDS\_90319] Definition of API function ara::rds::IEEE1722RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

Refused The target address was not listening for connections or refused the

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

If MACSec is configured for the data link socket connection, the MACSec connection shall be

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

connection request.

AlreadyConnected The specified connection is already connected. no\_rollback\_semantics

*Description:* Sets up a data link socket connection for the IEEE1722RawDataStreamConsumer defined by

144 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

RawErrc::kConnection rollback\_semantics

RawErrc::kStream rollback\_semantics

the instance, and establishes internal connection.

**8.2.10.1.2.1 Connect**

**Consumer::Connect**

d

*Errors:*

c

<span id="page-144-0"></span>**[SWS\_RDS\_90312] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* static ara::core::Result< [IEEE1722RawDataStreamConsumer](#page-139-4) > Create

(const ara::core::InstanceSpecifier &instance) noexcept;

rollback\_semantics

AlreadyConnected The specified connection is already connected.

a PortPrototype.

use in this process

specified stream id for the instance. A data link layer socket shall be created, which used to

Interface

*Description:* Named exception-less constructor that takes an instance Specifier qualifying the use IEEE1722

145 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

an error code indicating the error.

CreationFailed Permission to create a connection is denied. (POSIX EACCES)

A [PortPrototype](#page-175-1) that is referenced by a [RawDataStreamMapping](#page-177-0) needs to be typed by a [IEEE1722RawDataStreamConsumerInterface](#page-171-1)

ara::core::Result<IEEE1722RawDataStreamConsumer>, the IEEE1722RawDataStreamConsumer object if succesful, otherwise

InstanceSpecifier either cannot be resolved in the model in the context of the executable, or it refers to a model element other than

The type of mapping does not match the expected type of Port

The constructor was called with an Instance Specifier already in

**8.2.10.1.2.2 Create**

**Consumer::Create**

d

*Errors:*

*Violations:*

c

*Status:* DRAFT

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

IEEE1722RawData StreamConsumer >

RawErrc::kStream

[InstanceSpeci](#page-60-5)[fierMappingIn](#page-60-5)[tegrityViolation](#page-60-5)

[PortInterfaceMap](#page-60-6)[pingViolation](#page-60-6)

[ProcessMappingVio-](#page-61-1)

[InstanceSpecifier-](#page-61-2)[AlreadyInUseViola-](#page-61-2)

receive IEEE1722 streams via the network.

[lation](#page-61-1)

[tion](#page-61-2)

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4)

*Parameters (in):* instance The instance specifier for the instance.

RawErrc::kConnection rollback\_semantics

The requested maximum number of datagrams to read from the

A Result with an Vector of IEEE1722 datagrams if succesful,

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

otherwise an error code indicating the error.

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

HeaderFieldValueInvalid Detected an invalid stream header field value(e.g. unkown IEEE1722 stream id).

rollback\_semantics

*Description:* Requests to read a number of IEEE1722 datagrams from the data link socket connection for the

146 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-145-0"></span>**[SWS\_RDS\_90321] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* ara::core::Result< ara::core::Vector< T > > ReadData (std::size\_t max

stream.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00413](#page-19-1)

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4)

NumberOfDatagrams) noexcept;

RawErrc::kStreamNot rollback\_semantics

IEEE1722 stream defined by the instance.

RawErrc::kInterruptedBy no\_rollback\_semantics

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

ara::core::Vector< T > >

RawErrc::kStream

Datagrams

**8.2.10.1.2.3 ReadData**

**Consumer::ReadData**

d

*Errors:*

c

*Status:* DRAFT

*Kind:* function

*Parameters (in):* maxNumberOf

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Return value:* ara::core::Result<

<span id="page-146-1"></span>**[SWS\_RDS\_90320] Definition of API function ara::rds::IEEE1722RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

no\_rollback\_semantics

lead to unexpected behavior.

RawErrc::kStreamNot rollback\_semantics

*Description:* Closes the data link socket connection for this IEEE1722 stream consumer instance. Receiving from the data link socket connection shall shut down.

<span id="page-146-2"></span>**[SWS\_RDS\_90322] Definition of API class ara::rds::IEEE1722RawDataStream**

class IEEE1722RawDataStreamProducer final {...}; *Template param:* T the type of the used IEEE1722 stream sub type (e.g. IEEE1722

5

147 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-146-3"></span>AAF (audio) sub type)

**8.2.10.1.2.4 Shutdown**

**Consumer::Shutdown**

d

*Errors:*

c

d

**Producer**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Status:* DRAFT

*Kind:* class

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds

*Syntax:* template <class T>

*Symbol:* IEEE1722RawDataStreamProducer

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

RawErrc::kInterruptedBy

<span id="page-146-0"></span>**8.2.11 Class: IEEE1722RawDataStreamProducer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722RawDataStreamConsumer](#page-139-4) *Syntax:* ara::core::Result< void > Shutdown () noexcept;

4 *Description:* This class defines a IEEE1722RawDataStreamProducer object for producing (writing) data via

<span id="page-147-2"></span>**[SWS\_RDS\_90327] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* IEEE1722RawDataStreamProducer (const IEEE1722RawDataStreamProducer

<span id="page-147-1"></span>**[SWS\_RDS\_90324] Definition of API function ara::rds::IEEE1722RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00129,](#page-17-3) [RS\\_AP\\_00146](#page-18-4)

*Description:* The default constructor for IEEE1722RawDataStreamProducer shall not be used.

148 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* The copy constructor for IEEE1722RawDataStreamProducer shall not be used.

an IEEE1722 streams to a network connection.

<span id="page-147-0"></span>**8.2.11.1 Public Member Functions**

**8.2.11.1.1.1 Copy Constructor**

*Status:* DRAFT

*Kind:* function

**8.2.11.1.1.2 Default Constructor**

*Status:* DRAFT

*Kind:* function

**8.2.11.1.1 Special Member Functions**

**Producer::IEEE1722RawDataStreamProducer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

&)=delete;

**Producer::IEEE1722RawDataStreamProducer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3) *Syntax:* IEEE1722RawDataStreamProducer ()=delete;

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00145](#page-18-2)

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3)

c

d

c

d

c

**8.2.11.1.1.3 Move Constructor**

*Status:* DRAFT

*Kind:* function

**Producer::operator=**

*Status:* DRAFT

*Kind:* function

d

c

d

c

**Producer::IEEE1722RawDataStreamProducer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

&&rdsp)=delete;

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3)

[Producer](#page-146-3) &)=delete;

**8.2.11.1.1.4 Copy Assignment Operator**

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3)

<span id="page-148-1"></span>**[SWS\_RDS\_90325] Definition of API function ara::rds::IEEE1722RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_AP\\_00129,](#page-17-3) [RS\\_-](#page-17-5)

<span id="page-148-0"></span>**[SWS\_RDS\_90328] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* [IEEE1722RawDataStreamProducer](#page-146-3) & operator= (const [IEEE1722RawDataStream](#page-146-3)

149 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* The copy assignment operator for IEEE1722RawDataStreamProducer shall not be used.

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00119,](#page-17-6) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00145](#page-18-2)

[AP\\_00132,](#page-17-5) [RS\\_AP\\_00145](#page-18-2)

*Syntax:* IEEE1722RawDataStreamProducer (IEEE1722RawDataStreamProducer

*Description:* The move constructor for IEEE1722RawDataStreamProducer shall not be used.

**8.2.11.1.1.5 Move Assignment Operator**

**Producer::operator=**

d

c

d

c

*Status:* DRAFT

*Kind:* function

**8.2.11.1.1.6 Destructor**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

<span id="page-149-0"></span>**[SWS\_RDS\_90326] Definition of API function ara::rds::IEEE1722RawDataStream**

*Upstream requirements:* [RS\\_CM\\_00413,](#page-19-1) [RS\\_AP\\_00119,](#page-17-6) [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_-](#page-17-5)

*Syntax:* [IEEE1722RawDataStreamProducer](#page-146-3) & operator= [\(IEEE1722RawDataStream](#page-146-3)

*Description:* The move assignment operator for IEEE1722RawDataStreamProducer shall not be used.

<span id="page-149-1"></span>**[SWS\_RDS\_90329] Definition of API function ara::rds::IEEE1722RawDataStream**

*Description:* Destructor of the IEEE1722RawDataStreamProducer that deletes the IEEE1722RawData

before destroying the IEEE1722RawDataStreamProducer object.

150 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

If the connection is still open, the connection is closed and shut down (calling Shutdown())

[AP\\_00132,](#page-17-5) [RS\\_AP\\_00145](#page-18-2)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

**Producer::~IEEE1722RawDataStreamProducer**

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3) *Syntax:* ~IEEE1722RawDataStreamProducer () noexcept;

StreamProducer instance.

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3)

[Producer](#page-146-3) &&rdsp)=delete;

**8.2.11.1.2 Member Functions**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

RawErrc::kInterruptedBy

initialized here.

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3) *Syntax:* ara::core::Result< void > Connect () noexcept;

<span id="page-150-0"></span>**[SWS\_RDS\_90330] Definition of API function ara::rds::IEEE1722RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

Refused The target address was not listening for connections or refused the

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

If MACSec is configured for the data link socket connection, the MACSec connection shall be

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

connection request.

AlreadyConnected The specified connection is already connected. no\_rollback\_semantics

*Description:* Sets up a data link socket connection for the IEEE1722RawDataStreamProducer defined by the

151 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

RawErrc::kConnection rollback\_semantics

RawErrc::kStream rollback\_semantics

instance and establishes an internal connection.

**8.2.11.1.2.1 Connect**

**Producer::Connect**

d

*Errors:*

c

<span id="page-151-0"></span>**[SWS\_RDS\_90323] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* static ara::core::Result< [IEEE1722RawDataStreamProducer](#page-146-3) > Create

(const ara::core::InstanceSpecifier &instance) noexcept;

rollback\_semantics

AlreadyConnected The specified connection is already connected.

a PortPrototype.

use in this process

specified stream id for the instance. A data link layer socket shall be created, which used to

Interface

*Description:* Named exception-less constructor that takes an instance specifier qualifying the used IEEE1722

152 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

an error code indicating the error.

CreationFailed Permission to create a connection is denied. (POSIX EACCES)

A [PortPrototype](#page-175-1) that is referenced by a [RawDataStreamMapping](#page-177-0) needs to be typed by a [IEEE1722RawDataStreamProducerInterface](#page-172-3)

ara::core::Result<IEEE1722RawDataStreamProducer>, the IEEE1722RawDataStreamProducer object if succesful, otherwise

InstanceSpecifier either cannot be resolved in the model in the context of the executable, or it refers to a model element other than

The type of mapping does not match the expected type of Port

The constructor was called with an Instance Specifier already in

**8.2.11.1.2.2 Create**

**Producer::Create**

d

*Errors:*

*Violations:*

c

*Status:* DRAFT

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

IEEE1722RawData StreamProducer >

RawErrc::kStream

[InstanceSpeci](#page-60-5)[fierMappingIn](#page-60-5)[tegrityViolation](#page-60-5)

[PortInterfaceMap](#page-60-6)[pingViolation](#page-60-6)

[ProcessMappingVio-](#page-61-1)

[InstanceSpecifier-](#page-61-2)[AlreadyInUseViola-](#page-61-2)

transmit IEEE1722 streams via the network.

[lation](#page-61-1)

[tion](#page-61-2)

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3)

*Parameters (in):* instance The instance specifier for the instance.

RawErrc::kConnection rollback\_semantics

<span id="page-152-0"></span>**[SWS\_RDS\_90331] Definition of API function ara::rds::IEEE1722RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error

*Description:* Closes the data link socket connection for the IEEE1722 stream defined by the instance. Transmission via the data link socket connection shall shut down.

<span id="page-152-1"></span>**[SWS\_RDS\_90332] Definition of API function ara::rds::IEEE1722RawDataStream**

*Syntax:* ara::core::Result< std::size\_t > WriteData (ara::core::Vector< T >

error. 5

153 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

A Result of size\_t to indicate the number of valid datagrams which were writen successfully, otherwise an error code indicating the

no\_rollback\_semantics

lead to unexpected behavior.

RawErrc::kStreamNot rollback\_semantics

**8.2.11.1.2.3 Shutdown**

**Producer::Shutdown**

d

*Errors:*

c

d

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.2.11.1.2.4 WriteData**

**Producer::WriteData**

*Status:* DRAFT

*Kind:* function

*Return value:* ara::core::Result<

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

data) noexcept;

std::size\_t >

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3)

*Parameters (in):* data Vector of IEEE1722 datagrams.

*Upstream requirements:* [RS\\_CM\\_00413](#page-19-1)

*Header file:* #include "ara/rds/raw\_data\_stream\_IEEE1722.h"

RawErrc::kInterruptedBy

*Scope:* [class ara::rds::IEEE1722RawDataStreamProducer](#page-146-3) *Syntax:* ara::core::Result< void > Shutdown () noexcept;

4

Connected Trying to use a raw data stream without an established connection.

Signal The operation was interrupted by a system signal (POSIX\_EINTR).

lead to unexpected behavior.

HeaderFieldValueInvalid Detected an invalid stream header field value(e.g. unkown IEEE1722 stream id). rollback\_semantics

Missing Decected an missing stream header field (e.g. missing IEEE1722 mac address part of stream id).

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

Trying to use a raw data stream without an established connection.

The operation was not successful and timed out.

kConnectionRefused= 3 The target address was not listening for connections or refused the

kAddressNotAvailable= 4 The specified address is not available from the local machine.

connection request.

5

154 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

RawErrc::kStreamNot rollback\_semantics

RawErrc::kStream rollback\_semantics

*Description:* Requests to write a number of datagrams to the data link socket connection for the IEEE1722

RawErrc::kStream HeaderFieldValue

<span id="page-153-0"></span>**8.3 Header: ara/rds/raw\_error\_domain.h**

stream defined by the instance.

<span id="page-153-3"></span>**[SWS\_RDS\_12367] Definition of API enum ara::rds::RawErrc** *Upstream requirements:* [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00122,](#page-17-8) [RS\\_AP\\_00127](#page-17-9)

*Syntax:* enum class RawErrc : ara::core::ErrorDomain::CodeType {...};

RawErrc::kInterruptedBy no\_rollback\_semantics

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-153-1"></span>**8.3.1 Non-Member Types**

<span id="page-153-2"></span>**8.3.1.1 Enumeration: RawErrc**

*Kind:* enumeration

*Symbol:* RawErrc

*Header file:* #include "ara/rds/raw\_error\_domain.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

1

<span id="page-153-4"></span>kStreamNotConnected=

kCommunication Timeout= 2

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds

*Errors:*

c

d

*Values:*

4

The specified connection is already connected.

during writing (POSIX EPIPE). kPeerUnreachable= 7 Network error. The peer is unreachable (POSIX ENETUNREACH). kConnectionAborted= 8 Network error. The incoming connection was aborted (POSIX

lead to unexpected behavior.

mac address part of stream id).

kInterruptedBySignal= 9 The operation was interrupted by a system signal (POSIX\_EINTR).

ECONNABORTED).

IEEE1722 stream id).

Network error. The established connection has been shut down

Usually a retry of the operation works, but resources may have been put into an unknown state, which means that retrying might

Permission to create a connection is denied. (POSIX EACCES)

Decected an missing stream header field (e.g. missing IEEE1722

Detected an invalid stream header field value(e.g. unkown

kStreamAlready Connected= 5

Peer= 6

kConnectionClosedBy

kConnectionCreation

kStreamHeaderField ValueInvalid= 13

kStreamHeaderField ValueMissing= 14

*Description:* The RawErrc enumeration defines the error codes for the RawErrorDomain.

<span id="page-154-2"></span>**[SWS\_RDS\_11298] Definition of API function ara::rds::GetRawErrorDomain**

*Syntax:* constexpr ara::core::ErrorDomain & GetRawErrorDomain () noexcept; *Return value:* ara::core::ErrorDomain & A reference to the global [ara::rds::RawErrorDomain](#page-155-3) object.

155 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Description:* Returns a reference to the global [ara::rds::RawErrorDomain](#page-155-3) object.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00132](#page-17-5)

Failed= 10

<span id="page-154-0"></span>**8.3.2 Non-Member Functions**

**8.3.2.1.1 GetRawErrorDomain**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/rds/raw\_error\_domain.h"

*Scope:* namespace ara::rds

<span id="page-154-1"></span>**8.3.2.1 Other**

c

d

c

**8.3.2.1.2 MakeErrorCode**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-155-0"></span>**8.3.3 Class: RawErrorDomain**

*Kind:* class

*Header file:* #include "ara/rds/raw\_error\_domain.h"

*Parameters (in):* code Error code number.

*Description:* Creates an instance of ara::core::ErrorCode.

*Return value:* ara::core::ErrorCode An ara::core::ErrorCode object.

<span id="page-155-2"></span>**[SWS\_RDS\_11293] Definition of API class ara::rds::RawErrorDomain**

*Syntax:* class RawErrorDomain final : public ara::core::ErrorDomain {...};

156 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00122,](#page-17-8) [RS\\_AP\\_00127](#page-17-9)

*Unique ID:* As per [ara::rds::RawErrorDomain](#page-155-3) in [SWS\_CORE\_90023] *Description:* Defines a class representing the Raw Data Streams error domain.

*Header file:* #include "ara/rds/raw\_error\_domain.h"

<span id="page-155-3"></span>*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds *Symbol:* RawErrorDomain *Base class:* ara::core::ErrorDomain

*Scope:* namespace ara::rds

d

c

d

c

<span id="page-155-1"></span>**[SWS\_RDS\_11299] Definition of API function ara::rds::MakeErrorCode** *Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00132](#page-17-5)

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(ara::rds::RawErrc](#page-153-4) code, ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

<span id="page-156-0"></span>**8.3.3.1 Public Member Types**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00130](#page-17-7)

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-155-3)

*Description:* Alias for the error code value enumeration.

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-155-3)

*Syntax:* using Exception = RawException; *Description:* Alias for the exception base class.

*Syntax:* using Errc = RawErrc;

**8.3.3.1.2 Type Alias: Exception**

*Kind:* type alias

*Symbol:* Exception

<span id="page-156-1"></span>**[SWS\_RDS\_11326] Definition of API type ara::rds::RawErrorDomain::Errc**

<span id="page-156-2"></span>**[SWS\_RDS\_11327] Definition of API type ara::rds::RawErrorDomain::Exception**

157 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00132](#page-17-5)

**8.3.3.1.1 Type Alias: Errc**

*Kind:* type alias

*Symbol:* Errc

d

c

d

c

<span id="page-157-0"></span>**8.3.3.2 Public Member Functions**

**8.3.3.2.1.1 Default Constructor**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.3.3.2.2 Member Functions**

**8.3.3.2.2.1 Message**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**main::Message**

**rorDomain**

d

c

d

c

**8.3.3.2.1 Special Member Functions**

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-155-3)

*Description:* Constructs a new RawErrorDomain object.

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-155-3)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with errorCode.

*Syntax:* constexpr RawErrorDomain () noexcept;

<span id="page-157-1"></span>**[SWS\_RDS\_11294] Definition of API function ara::rds::RawErrorDomain::RawEr-**

<span id="page-157-2"></span>**[SWS\_RDS\_11296] Definition of API function ara::rds::RawErrorDo-**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00132](#page-17-5)

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

158 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Return value:* const char \* The message associated with the error code.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00146](#page-18-4)

<span id="page-158-0"></span>**[SWS\_RDS\_11295] Definition of API function ara::rds::RawErrorDomain::Name**

<span id="page-158-1"></span>**[SWS\_RDS\_11297] Definition of API function ara::rds::RawErrorDomain::Throw**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of RawException from errorCode and throws it as a C++ exception. As

159 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

exceptions are disabled in the compiler toolchain.

per [SWS\_CORE\_10304], this function does not participate in overload resolution when C++

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00132](#page-17-5)

*Syntax:* const char \* Name () const noexcept override;

*Description:* Returns a string constant associated with RawErrorDomain.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_AP\\_00130](#page-17-7)

noexcept(false) override;

**8.3.3.2.2.2 Name**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.3.3.2.2.3 ThrowAsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-155-3)

*Return value:* const char \* "Raw".

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-155-3)

*Parameters (in):* errorCode The error to throw.

d

c

d

c

**AsException**

<span id="page-159-0"></span>**8.3.4 Class: RawException**

*Kind:* class

<span id="page-159-4"></span>*Symbol:* RawException *Base class:* ara::core::Exception

<span id="page-159-1"></span>**8.3.4.1 Public Member Functions**

**8.3.4.1.1 Constructors**

**8.3.4.1.1.1 RawException**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawException](#page-159-4)

*Parameters (in):* errorCode The error code.

*Description:* Constructs a new RawException object containing an error code.

d

c

**ception**

d

c

<span id="page-159-3"></span>**[SWS\_RDS\_11291] Definition of API class ara::rds::RawException**

*Syntax:* class RawException : public ara::core::Exception {...}; *Description:* Defines a class for exceptions to be thrown by the Raw Data Streams.

<span id="page-159-2"></span>**[SWS\_RDS\_11292] Definition of API function ara::rds::RawException::RawEx-**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-17-2) [RS\\_AP\\_00121,](#page-17-4) [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00132](#page-17-5)

*Syntax:* explicit RawException (ara::core::ErrorCode errorCode) noexcept;

160 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Upstream requirements:* [RS\\_AP\\_00130,](#page-17-7) [RS\\_AP\\_00122,](#page-17-8) [RS\\_AP\\_00127](#page-17-9)

*Header file:* #include "ara/rds/raw\_error\_domain.h"

*Forwarding header file:* #include "ara/rds/rds\_fwd.h" *Scope:* namespace ara::rds

<span id="page-160-0"></span>**9 Service Interfaces**

This functional cluster does not define any provided or required service interfaces.

161 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The configuration model of this functional cluster is defined in [\[9\]](#page-12-11). This chapter defines the default values for attributes and semantic constraints for elements specified in [\[9\]](#page-12-11)

The configuration structure of the Ethernet socket connections in the Raw Data Stream

This chapter describes how to apply the configuration parameters and credentials for

Ethernet socket connections are statically configured in the Deployment model as part of the Service Instance Manifest, and used throughout the connected session for the RawDataStreams communication. The following configuration elements can be specified on the Deployment model of each RawDataStreamClient or RawDataStream-Server instance, identified through the InstanceSpecifier provided to the constructor.

• Local Network Endpoint: [EthernetRawDataStreamClientMapping](#page-168-1).[local-](#page-168-4)

• Local UdpPort: [EthernetRawDataStreamClientMapping](#page-168-1).[localUdpPort](#page-168-3)

• Local TcpPort: [EthernetRawDataStreamClientMapping](#page-168-1).[localTcpPort](#page-168-2)

• Socket Options: [EthernetRawDataStreamClientMapping](#page-168-1).[socketOption](#page-168-5)

• (D)TLS properties: [EthernetRawDataStreamClientMapping](#page-168-1).[tlsSecure-](#page-168-6)

• Remote Unicast Credentials: [EthernetRawDataStreamClientMapping](#page-168-1)[.](#page-169-1)

• Multicast Credentials: [EthernetRawDataStreamClientMapping](#page-168-1).[multi-](#page-169-2)

• Local Network Endpoint: [EthernetRawDataStreamServerMapping](#page-169-0).[local-](#page-168-4)

• Local UdpPort: [EthernetRawDataStreamServerMapping](#page-169-0).[localUdpPort](#page-168-3)

• Local TcpPort: [EthernetRawDataStreamServerMapping](#page-169-0).[localTcpPort](#page-168-2)

• Socket Options: [EthernetRawDataStreamServerMapping](#page-169-0).[socketOption](#page-168-5)

162 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

functional cluster is described in [\[9\]](#page-12-11) as part of the Service Instance Manifest.

that are part of the configuration model of this functional cluster.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

RawDataStreamClient endpoint and credentials configuration elements:

RawDataStreamServer endpoint and credentials configuration elements:

RawDataStreamClients and RawDataStreamServers.

<span id="page-161-1"></span>**[SWS\_RDS\_99004] Ethernet endpoint configuration**

<span id="page-161-0"></span>**10 Configuration**

[CommConnector](#page-168-4)

[ComProps](#page-168-6)

[CommConnector](#page-168-4)

[unicastCredentials](#page-169-1) (UDP/TCP)

[castCredentials](#page-169-2) (UDP only)

d

• (D)TLS properties: [EthernetRawDataStreamServerMapping](#page-169-0).[tlsSecure-](#page-168-6)

• Remote Unicast Credentials: [EthernetRawDataStreamServerMapping](#page-169-0)[.](#page-169-3)

• Multicast Credentials: [EthernetRawDataStreamServerMapping](#page-169-0).[multi-](#page-169-4)

• Remote server credentials for unicast communication must always be defined for the client. The Unicast remote server credentials are configured in [Raw-](#page-177-2)[DataStreamEthernetTcpUdpCredentials](#page-177-2) aggregated by the [Etherne-](#page-168-1)

• A [tcpPort](#page-177-3) and [udpPort](#page-165-1) shall not be defined in the same [RawDataS-](#page-177-2)

• If a TcpPort is defined in the [EthernetRawDataStreamClientMapping](#page-168-1).[uni](#page-169-1)[castCredentials](#page-169-1), these credentials are used for Connect() calls to establish

• This unicast connection shall always be used for WriteData() calls to send data

• If Multicast Credentials are defined for the client, the RawDataStream shall bind and join the multicast address and [udpPort](#page-165-1) given in the MulticastCredentials. The MulticastCredentials is configured in [RawDataStreamEthernetUdpCre](#page-177-4)[dentials](#page-177-4) aggregated by the [EthernetRawDataStreamClientMapping](#page-168-1). This multicast socket connection shall be read from when ReadData() is called.

• If no MulticastCredentials are defined for the client, the Unicast Remote Creden-

• If Multicast Credentials is defined for the server, a multicast connection shall be created using the Multicast Credentials which are configured in [RawDataS](#page-177-4)[treamEthernetUdpCredentials](#page-177-4) aggregated by the [EthernetRawDataS](#page-169-0)[treamServerMapping](#page-169-0) in the role [multicastCredentials](#page-169-4). Then the data is

• If Remote Unicast Credentials are defined for the server, a unicast socket shall be created using the Unicast Credentials which are configured in [RawDataS](#page-177-4)[treamEthernetUdpCredentials](#page-177-4) aggregated by the [EthernetRawDataS](#page-169-0)[treamServerMapping](#page-169-0) in the role [unicastUdpCredentials](#page-169-3). Then the data

• The local credentials defined in [EthernetCommunicationConnector](#page-166-0) shall always be used to create a unicast socket and read data from a client when Read-Data() is called on the server side. If no local credentials are defined, reading of

163 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[tRawDataStreamClientMapping](#page-168-1) in the role [unicastCredentials](#page-169-1).

[ComProps](#page-168-6)

[unicastUdpCredentials](#page-169-3) (UDP only)

For the RawDataStreamClients the following shall apply:

[treamEthernetTcpUdpCredentials](#page-177-2) element.

[castCredentials](#page-169-4) (UDP only)

the connection to the server.

to the server (for both UDP and TCP).

tials shall also be used for ReadData() calls.

For the RawDataStreamServers the following shall apply:

sent on this multicast socket when WriteData() is called.

is sent on this unicast socket when WriteData() is called.

data from the server cannot be performed, and an error kStreamNotConnected

• If a [localTcpPort](#page-168-2) is defined in [EthernetRawDataStreamServerMapping](#page-169-0), the credentials defined in [EthernetCommunicationConnector](#page-166-0) are used to create, bind, and listen to the socket used for TCP communication when the constructor of RawDataStream is called. Then the server accepts incoming con-

dFor both RawDataStreamClients and RawDataStreamServers a list of socket options can be defined in the attribute [socketOption](#page-168-5) to be applied to the sockets created for unicast or multicast communication. The options shall be specified as a list of strings. The accepted values are platform specific and shall be documented by the vendor.c

An example of [socketOption](#page-168-5) definition is to provide a series of "option", "value" pairs for POSIX socket level options, e.g.: ["SO\_KEEPALIVE", "1", SO\_RCVBUF","1024"]

dFor both RawDataStreamClients and RawDataStreamServers (D)TLS properties can be defined in the attributes [tlsSecureComProps](#page-168-6) to configure usage of TLS to create secure UDP and TCP channels for the RawDataStreams according to the Transport

Note: Usage of (D)TLS is restricted to 1:1 socket connections (use case 1 and 2 of

This functional cluster does not define any default values for attributes specified in [\[9\]](#page-12-11).

This section defines semantic constraints for elements specified in [\[9\]](#page-12-11) that are part of

164 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

nection requests when WaitForConnection() is called.

*Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411,](#page-18-1) [RS\\_CM\\_00412](#page-19-0)

<span id="page-163-2"></span>**[SWS\_RDS\_90216] Socket Options configuration**

<span id="page-163-3"></span>**[SWS\_RDS\_90217] TLS properties configuration** *Upstream requirements:* [RS\\_CM\\_00410,](#page-18-0) [RS\\_CM\\_00411](#page-18-1)

Layer Security protocol. See [\[SWS\\_RDS\\_90211\]](#page-26-0)c

figure [Figure](#page-23-0) [7.2\)](#page-23-0).

<span id="page-163-0"></span>**10.1 Default Values**

<span id="page-163-1"></span>**10.2 Semantic Constraints**

the configuration model of this functional cluster.

will be returned.

c

<span id="page-164-0"></span>**[SWS\_RDS\_CONSTR\_00001] Configurable Namespace for RawDataStream** d[Ab-](#page-165-2)

165 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[stractRawDataStreamInterface](#page-165-2).namespace shall never exist.c

<span id="page-165-0"></span>**A Mentioned Manifest Elements**

*Class AbstractRawDataStreamEthernetCredentials* (abstract)

*Attribute Type Mult. Kind Note*

*Class AbstractRawDataStreamInterface* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

Connector, UserDefinedCommunicationConnector *Aggregated by* EcuInstance.connector, MachineDesign.communicationConnector

*Class CommunicationConnector* (abstract)

ECU Instance.

This chapter is generated.

*Base ARObject*, *Describable*

*Aggregated by* ARPackage.element

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class serves as an abstract base class for the configuration of network credentials.

ipV4Address Ip4AddressString 0..1 attr This attribute describes the IP V4 address of the remote

ipV6Address Ip6AddressString 0..1 attr This attribute describes the IP V6 address of the remote

<span id="page-165-1"></span>udpPort PositiveInteger 0..1 attr This attribute represents the configuration of a UDP port

**Table A.1: AbstractRawDataStreamEthernetCredentials**

<span id="page-165-3"></span>**Table A.2: AbstractRawDataStreamInterface**

*Note* The connection between the referencing ECU and the referenced channel via the referenced controller.

*Subclasses AbstractCanCommunicationConnector*, [EthernetCommunicationConnector,](#page-166-0) FlexrayCommunication

5

166 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Connectors are used to describe the bus interfaces of the ECUs and to specify the sending/receiving behavior. Each CommunicationConnector has a reference to exactly one communicationController. Note: Several CommunicationConnectors can be assigned to one PhysicalChannel in the scope of one

*Note* This meta-class serves as an abstract base class for PortInterfaces related to raw data streams. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable Subclasses MacLayerRawDataStreamInterface*, [RawDataStreamClientInterface,](#page-177-1) [RawDataStreamServerInterface](#page-178-3)

<span id="page-165-4"></span>server.

server.

<span id="page-165-2"></span>number.

*Subclasses* [RawDataStreamEthernetTcpUdpCredentials,](#page-177-2) [RawDataStreamEthernetUdpCredentials](#page-177-4)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

4

0..1 ref Reference to the communication controller. The

reference to the same controller.

<span id="page-166-0"></span>filter mask for the Network Management.

same ECUInstance.

Boolean 0..1 attr If this parameter is available and set to true then a

**Table A.3: CommunicationConnector**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *[CommunicationConnector](#page-165-3)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

canXlProps CanXlProps \* ref If the Ethernet frames handled by this Ethernet

PositiveInteger \* attr Bit mask for NM-Pdu Payload used to configure the NM

ApApplicationEndpoint \* aggr Collection of Application Addresses that are used on the

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

PositiveInteger 0..1 attr This attribute specifies the size of neighbor cache or ARP

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming ICMP

[NetworkEndpoint](#page-175-0) \* ref Network Endpoint that defines the IPAddress of the machine.

pathMtuTimeout TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU value

**Table A.4: EthernetCommunicationConnector**

<span id="page-166-1"></span>5

167 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *CommunicationController*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

CommunicationConnector.

used for tunneling.

table in units of entries.

each destination address.

CommunicationConnector and referenced

CommunicationController shall be aggregated by the

The communicationController can be referenced by several CommunicationConnector elements. This is important for the FlexRay Bus. FlexRay communicates via two physical channels. But only one controller in an ECU is responsible for both channels. Thus, two connectors (for channel A and for channel B) shall

channel wakeup source shall be created for the Physical Channel referencing this CommunicationConnector.

CommunicationConnector are tunneled through CAN XL, then this reference shall refer the CanXlProps which contains the specific configuration parameters of the CAN XL controller of the physical CAN XL connection to be

"Packet Too Big" messages and stores a MTU value for

stored for each destination after n seconds.

*Class CommunicationConnector* (abstract)

*Class* **EthernetCommunicationConnector**

*Note* Ethernet specific attributes to the CommunicationConnector.

*Attribute Type Mult. Kind Note*

*Class* «atpVariation» **EthernetCommunicationController**

*Note* Ethernet specific communication port attributes.

*Aggregated by* EcuInstance.connector, MachineDesign.communicationConnector

<span id="page-166-2"></span>Controller

commController Communication

createEcu WakeupSource

pncFilterArray Mask (ordered)

apApplication Endpoint

<span id="page-166-3"></span>maximum Transmission Unit

Size

pathMtu Enabled

neighborCache

unicastNetwork Endpoint

4

couplingPort CouplingPort \* aggr Optional CouplingPort that can be used to connect the

MacAddressString 0..1 attr Media Access Control address (MAC address) that

Integer 0..1 attr Determines the maximum receive buffer length (frame length) in bytes.

Integer 0..1 attr Determines the maximum transmit buffer length (frame length) in bytes.

Boolean 0..1 attr This attribute specifies if the EcuInstance is acting as a

TimeValue 0..1 attr This attribute specifies time when an unexpected link

**Table A.5: EthernetCommunicationController**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

socketOption String \* attr This attribute represents the ability to specify non-formal

**Table A.6: EthernetMacRawDataStreamMapping**

168 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*[RawDataStreamMapping](#page-177-0)*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Note* This meta-class serves as the abstract bases class for the ability to map a PortPrototype to an

0..1 ref If the Ethernet frames handled by this Ethernet

to be used for tunneling.

Controller in the network.

CommunicationController are to be tunneled through CAN XL, then this reference shall refer to the Abstract CanCommunicationController that aggregates the Can ControllerXlConfiguration of the physical CAN XL channel

ECU to a CouplingElement (e.g. a switch).

uniquely identifies each EthernetCommunication

passive communication slave on the connected Physical Channel. This is used for EthernetCommunication Controllers that use Ethernet hardware which supports wake-up and sleep on the network (e.g. Open Alliance

down is evaluated as link down and indicated to the

0..1 attr Specifies the mac layer type of the ethernet controller.

TC10 compliant Ethernet hardware).

<span id="page-167-0"></span>AUTOSAR communication stack.

0..1 ref This reference represents the CommunicationConnector taken for Mac-based data communication.

> socket options that might only be valid for specific platforms. AUTOSAR does not define a standardized meaning for the possible values of this attribute.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

*Class* «atpVariation» **EthernetCommunicationController**

*Attribute Type Mult. Kind Note*

*Class EthernetMacRawDataStreamMapping* (abstract)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

[EthernetCommunication](#page-166-0)

*Subclasses IEEE1722RawDataStreamMapping*

<span id="page-167-2"></span><span id="page-167-1"></span>[Connector](#page-166-0)

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

Ethernet-Mac-layer based communication.

Communication Controller

canXlConfig AbstractCan

macUnicast Address

maximum ReceiveBuffer Length

maximum TransmitBuffer Length

slaveActAs Passive Communication

slaveQualified UnexpectedLink DownTime

localComm Connector

Slave

macLayerType EthernetMacLayerType Enum

*Aggregated by* EcuInstance.commController, MachineDesign.communicationController

*Class* **EthernetRawDataStreamClientMapping**

channel.

*Aggregated by* ARPackage.element

*Base ARObject*

[Config](#page-169-5)

<span id="page-168-9"></span>remoteServer Config

localComm Connector

<span id="page-168-7"></span>localEndpoint Config

<span id="page-168-6"></span>tlsSecureCom Props

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*DeploymentElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

Ethernet-based communication channel.

*Attribute Type Mult. Kind Note*

[EthernetRawData](#page-168-8) [StreamLocalEndpoint](#page-168-8)

*Attribute Type Mult. Kind Note*

*Class* **EthernetRawDataStreamLocalEndpointConfig**

context of a raw data stream mapping.

*Aggregated by [EthernetRawDataStreamMapping](#page-168-0)*[.localEndpointConfig](#page-168-7) *Attribute Type Mult. Kind Note*

[EthernetCommunication](#page-166-0)

*Class EthernetRawDataStreamMapping* (abstract)

<span id="page-168-4"></span><span id="page-168-3"></span><span id="page-168-2"></span>[Connector](#page-166-0)

*Aggregated by* ARPackage.element

<span id="page-168-5"></span>[Config](#page-168-8)

[EthernetRawData](#page-169-5) [StreamRemoteServer](#page-169-5)

**Tags:** atp.recommendedPackage=RawDataStreamingMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[EthernetRawDataStreamMapping](#page-168-0)*, *Identifiable*,

*Note* This meta-class represents the ability to map a client PortPrototype to a Ethernet-based communication

**Table A.7: EthernetRawDataStreamClientMapping**

*Note* This meta-class has the ability to act as a wrapper for the configuration of the remote endpoint in the

localTcpPort ApApplicationEndpoint 0..1 ref This aggregation represents the configuration of a local

localUdpPort ApApplicationEndpoint 0..1 ref This aggregation represents the configuration of a local

**Table A.8: EthernetRawDataStreamLocalEndpointConfig**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

socketOption String \* attr This attribute represents the ability to specify non-formal

**Table A.9: EthernetRawDataStreamMapping**

169 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*[RawDataStreamMapping](#page-177-0)*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

the endpoint.

[TlsSecureComProps](#page-178-2) 0..1 ref This reference provides the ability to define TLS-related

Mapping.

*Note* This meta-class serves as the abstract bases class for the ability to map a PortPrototype to a

*Subclasses* [EthernetRawDataStreamClientMapping,](#page-168-1) [EthernetRawDataStreamServerMapping](#page-169-0)

*MultilanguageReferrable*, *PackageableElement*, *[RawDataStreamMapping](#page-177-0)*, *Referrable*, *Uploadable*

<span id="page-168-1"></span>0..1 aggr This aggregation is used to configure the credentials of

0..1 ref This attribute represents the CommunicationConnector taken for socket-based data communication.

0..1 aggr This aggregation is used to configure the credentials of

socket options that might only be valid for specific platforms. AUTOSAR does not define a standardized meaning for the possible values of this attribute.

properties for the enclosing SocketRawDataStream

<span id="page-168-8"></span>the remote server.

TCP port number.

<span id="page-168-0"></span>unicast UDP port number.

0..1 aggr This aggregation represents the configuration of multicast

0..1 aggr This aggregation represents the configuration of a remote

0..1 aggr This aggregation represents the configuration of multicast

0..1 aggr This meta-class represents the ability to map a server

0..1 aggr This aggregation is used to configure the credentials of

credentials for communication with a remote raw data

PortPrototype to a Ethernet-based communication

stream client.

stream server.

<span id="page-169-0"></span>channel.

*MultilanguageReferrable*, *PackageableElement*, *[RawDataStreamMapping](#page-177-0)*, *Referrable*, *Uploadable*

the remote client.

**Table A.11: EthernetRawDataStreamRemoteServerConfig**

*Note* This meta-class represents the ability to map a server PortPrototype to a Ethernet-based communication

**Table A.12: EthernetRawDataStreamServerMapping**

170 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-169-5"></span>UDP.

**Table A.10: EthernetRawDataStreamRemoteClientConfig**

*Note* This meta-class has the ability to act as a wrapper for the configuration of the remote server in the

<span id="page-169-7"></span>credentials for communication with a remote raw data

raw data stream client that communicates via unicast over

*Class* **EthernetRawDataStreamRemoteClientConfig**

*Base ARObject*

*Base ARObject*

multicast Credentials

unicastUdp Credentials

multicast Credentials

unicast Credentials

<span id="page-169-6"></span>remoteClient Config

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*DeploymentElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

[EthernetRawData](#page-169-7) [StreamRemoteClient](#page-169-7)

**Tags:** atp.recommendedPackage=RawDataStreamingMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[EthernetRawDataStreamMapping](#page-168-0)*, *Identifiable*,

context of a raw data stream client mapping.

*Aggregated by* [EthernetRawDataStreamClientMapping](#page-168-1)[.remoteServerConfig](#page-168-9)

*Attribute Type Mult. Kind Note*

<span id="page-169-2"></span>[RawDataStream](#page-177-4) [EthernetUdpCredentials](#page-177-4)

<span id="page-169-1"></span>[RawDataStream](#page-177-2) [EthernetTcpUdp](#page-177-2) [Credentials](#page-177-2)

*Class* **EthernetRawDataStreamServerMapping**

channel.

*Aggregated by* ARPackage.element

[Config](#page-169-7)

context of a raw data stream client mapping.

*Aggregated by* [EthernetRawDataStreamServerMapping.](#page-169-0)[remoteClientConfig](#page-169-6)

*Attribute Type Mult. Kind Note*

*Class* **EthernetRawDataStreamRemoteServerConfig**

<span id="page-169-4"></span>[RawDataStream](#page-177-4) [EthernetUdpCredentials](#page-177-4)

<span id="page-169-3"></span>[RawDataStream](#page-177-4) [EthernetUdpCredentials](#page-177-4)

*Note* This meta-class has the ability to act as a wrapper for the configuration of the remote server in the

*Class* **GlobalTimeDomain**

*Aggregated by* ARPackage.element

globalTime CorrectionProps

globalTime Domain Property

globalTime Master

globalTimeSub Domain

icvFreshness ValueId

icvSecureCom Props

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the ability to define a global time domain.

*Attribute Type Mult. Kind Note*

GlobalTimeCorrection

AbstractGlobalTime DomainProps

SecOcSecureCom

Props

Props

<span id="page-170-0"></span>**Tags:** atp.recommendedPackage=GlobalTimeDomains

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*,

debounceTime TimeValue 0..1 attr Defines the minimum amount of time between two time

domainId PositiveInteger 0..1 attr This represents the ID of the GlobalTimeDomain used in

gateway GlobalTimeGateway \* aggr A GlobalTimeGateway may exist in the context of a

*PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

sync messages are transmitted.

management.

Point.shortLabel

another.

**Tags:**

**Tags:**

GlobalTimeMaster 0..1 aggr This represents the single master of a GlobalTime

receiver.

**Tags:**

[GlobalTimeDomain](#page-170-0) \* ref By this means it is possible to create a hierarchy of sub

**Tags:**

PositiveInteger 0..1 attr This attribute defines the Id of the Freshness Value for the

verification.

**Tags:**

5

171 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

the network messages sent on behalf of global time

GlobalTimeDomain to actively update the global time information as it is routed from one GlobalTimeDomain to

atp.Splitkey=gateway.shortName, gateway.variation

atp.Splitkey=globalTimeDomainProperty, globalTime

Domain. A GlobalTimeDomain may have no GlobalTime Domain.master, e.g. when it gets its time from a GPS

atp.Splitkey=globalTimeMaster.shortName, globalTime

Domains where one global time domain can declare one or more other global time domains as its subDomains.

atp.Splitkey=globalTimeSubDomain.globalTimeDomain, globalTimeSubDomain.variationPoint.shortLabel

Integrity Check Value (ICV) calculation and verification.

atp.Splitkey=icvSecureComProps.secOcSecureCom Props, icvSecureComProps.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

DomainProperty.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

0..1 ref Reference to a SecureComProps definition to be used for the Integrity Check Value (ICV) calculation and

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

0..1 aggr Defintion of attributes for rate and offset correction.

0..1 aggr Additional properties of the GlobalTimeDomain.

vh.latestBindingTime=postBuild

Master.variationPoint.shortLabel vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

between local time and fallback time of the time base in

time information from a GlobalTimeMaster to a the

0..1 aggr Defines the numerical identification of a GlobalTime sub

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=pduTriggering.pduTriggering, pdu

TimeDomain. A GlobalTimeDomain may have no Global TimeDomain.slaves, e.g. when it propagates its time

atp.Splitkey=slave.shortName, slave.variationPoint.short

the time synchronization gets lost in the scope of the time

associated GlobalTimeSlaves.

directly to sub domains.

4

pduTriggering PduTriggering 0..1 ref This PduTriggering will be taken to transmit the global

slave GlobalTimeSlave \* aggr This represents the collections of slaves of the Global

TimeValue 0..1 attr This attribute defines the maximum allowed difference

seconds.

domain.

**Tags:**

**Tags:**

Label

TimeValue 0..1 attr This attribute describes the timeout for the situation that

<span id="page-171-1"></span>domain.

*AtpType*, *CollectableElement*, *Identifiable*, *MacLayerRawDataStreamInterface*, *MultilanguageReferrable*,

**Table A.13: GlobalTimeDomain**

*Note* This meta-class represents the necessary capabilities for IEEE1722 raw data streaming on the consumer

*Base ARElement*, *ARObject*, *[AbstractRawDataStreamInterface](#page-165-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

**Table A.14: IEEE1722RawDataStreamConsumerInterface**

<span id="page-171-0"></span>5

172 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Note* This meta-class represents the ability to map a consumer PortPrototype to an Ethernet-Mac-layer

*Class* **GlobalTimeDomain**

NetworkSegment Identification

*Class* **IEEE1722RawDataStreamConsumerInterface**

atp.Status=candidate

**Tags:**

*Aggregated by* ARPackage.element

**Tags:**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=RawDataStreamInterfaces

*PackageableElement*, *PortInterface*, *Referrable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

atp.recommendedPackage=RawDataStreamingMappings

*Attribute Type Mult. Kind Note* – – – – –

*Class* **IEEE1722RawDataStreamConsumerMapping**

atp.Status=candidate

IEEE1722 based communication.

side, i.e. the streaming of data that do not undergo any serialization.

maxProgression Mismatch Threshold

network SegmentId

syncLoss Timeout

4

*Base ARElement*, *ARObject*, *CollectableElement*, *[EthernetMacRawDataStreamMapping](#page-167-0)*, *IEEE1722RawData*

<span id="page-172-1"></span>**Table A.15: IEEE1722RawDataStreamConsumerMapping**

*Note* This meta-class represents the necessary capabilities for IEEE1722 raw data streaming on the producer

*Base ARElement*, *ARObject*, *[AbstractRawDataStreamInterface](#page-165-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-172-0"></span>**Table A.16: IEEE1722RawDataStreamProducerInterface**

*Note* This meta-class represents the ability to map a producer PortPrototype to an Ethernet-Mac-layer

*Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

ieee1722Stream [IEEE1722TpConnection](#page-174-1) 0..1 ref Reference to the IEEE1722TpConnection.

*Base ARElement*, *ARObject*, *CollectableElement*, *[EthernetMacRawDataStreamMapping](#page-167-0)*, *IEEE1722RawData*

<span id="page-172-2"></span>**Table A.17: IEEE1722RawDataStreamProducerMapping**

173 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*StreamMapping*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[RawDataStreamMapping](#page-177-0)*,

**Tags:** atp.Status=candidate

*AtpType*, *CollectableElement*, *Identifiable*, *MacLayerRawDataStreamInterface*, *MultilanguageReferrable*,

*Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

ieee1722Stream [IEEE1722TpConnection](#page-174-1) 0..1 ref Reference to the IEEE1722TpConnection.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=RawDataStreamInterfaces

*PackageableElement*, *PortInterface*, *Referrable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

atp.recommendedPackage=RawDataStreamingMappings

*Attribute Type Mult. Kind Note* – – – – –

*Class* **IEEE1722RawDataStreamProducerMapping**

atp.Status=candidate

IEEE1722 based communication.

*Attribute Type Mult. Kind Note*

side, i.e. the streaming of data that do not undergo any serialization.

*StreamMapping*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[RawDataStreamMapping](#page-177-0)*,

<span id="page-172-3"></span>**Tags:** atp.Status=candidate

*Class* **IEEE1722RawDataStreamConsumerMapping**

*Attribute Type Mult. Kind Note*

*Class* **IEEE1722RawDataStreamProducerInterface**

atp.Status=candidate

*Aggregated by* ARPackage.element

**Tags:**

*Aggregated by* ARPackage.element

**Tags:**

*Aggregated by* ARPackage.element

the producer in order to get the "presentation time" (in seconds) when content shall be presented at the

**Stereotypes:** atpSplitable; atpVariation

message size has not been reached yet.

atp.Splitkey=acfTransportedBus.shortName, acf TransportedBus.variationPoint.shortLabel

exceeded, triggers the sending of the IEEE1722Tp ACF message, even when the maxium IEEE1722Tp ACF

message is triggered for sending. The respective timer is started when the first Pdu is put into the IEEE1722Tp

ACF-messages of different bus kinds (i.e. whether it is allowed to collect CAN and LIN ACF-messages in one

the producer in order to get the "presentation time" (in seconds) when content shall be presented at the

*Class* **IEEE1722TpAcfConnection**

*Note* ACF IEEE1722Tp connection. **Tags:**

*Aggregated by* ARPackage.element

<span id="page-173-3"></span>acfMaxTransit Time

acfTransported

Bus

collection Threshold

collection Timeout

mixedBusType Collection

<span id="page-173-2"></span>atp.Status=candidate

*Class IEEE1722TpAvConnection* (abstract)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Note* AV IEEE1722Tp connection.

<span id="page-173-1"></span>Connection

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SystemTemplate::TransportProtocols::IEEE1722Tp

atp.recommendedPackage=IEEE1722TpConnections

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

*Base ARElement*, *ARObject*, *CollectableElement*, *[IEEE1722TpConnection](#page-174-1)*, *Identifiable*, *Multilanguage*

TimeValue 0..1 attr Defines the time offset that is added to the current time at

consumers.

atp.Status=candidate

vh.latestBindingTime=postBuild

IEEE1722TpAcfBus \* aggr Definition of the transported busses over this ACF connection.

**Tags:**

PositiveInteger 0..1 attr Defines the size threshold in bytes which, when

TimeValue 0..1 attr When this timeout expires the IEEE1722Tp ACF

Boolean 0..1 attr Defines if this ACF-stream is allowed to collect

<span id="page-173-0"></span>**Table A.18: IEEE1722TpAcfConnection**

*Base ARElement*, *ARObject*, *CollectableElement*, *[IEEE1722TpConnection](#page-174-1)*, *Identifiable*, *Multilanguage*

*Subclasses* IEEE1722TpAafConnection, IEEE1722TpCrfConnection, IEEE1722TpIidcConnection, IEEE1722TpRvf

maxTransitTime TimeValue 0..1 attr Defines the time offset that is added to the current time at

**Table A.19: IEEE1722TpAvConnection**

174 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

consumers.

*Package* M2::AUTOSARTemplates::SystemTemplate::TransportProtocols::IEEE1722Tp

*Referrable*, *PackageableElement*, *Referrable*

ACF message. Defined in seconds.

ACF-stream message).

0..1 attr Communication Direction of the IEEE1722TpConnection.

Connection shall be synchronized with. **Stereotypes:** atpSplitable; atpVariation

stream. If no given then macAddressStreamId is used as

atp.Splitkey=globalTimeDomain.globalTimeDomain, globalTimeDomain.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

IPSecRules that are defined on the NetworkEndpoint.

for a specific NetworkEndpoint.

**Tags:** atp.Status=candidate

destination MAC address. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

MacAddressString 0..1 attr Optional definition of the destination MAC address for this

[GlobalTimeDomain](#page-170-0) 0..1 ref Reference to the GlobalTimeDomain this IEEE1722Tp

**Tags:**

<span id="page-174-5"></span>MacAddressString 0..1 attr MAC Address part of the Stream Id.

<span id="page-174-3"></span>vlanPriority PositiveInteger 0..1 attr Optional definition of the VLAN priority for this stream. **Table A.20: IEEE1722TpConnection**

*Note* IPsec is a protocol that is designed to provide "end-to-end" cryptographically-based security for IP

ipSecRule IPSecRule \* aggr IPSec rules and filters that are defined in the IPSecConfig

**Table A.21: IPSecConfig**

175 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

IPSecConfigProps 0..1 ref Global IPsec configuration settings that are valid for all

uniqueStreamId PositiveInteger 0..1 attr Unique Id part of the Stream Id.

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication

<span id="page-174-0"></span>network connections.

*Attribute Type Mult. Kind Note*

*Aggregated by* [NetworkEndpoint](#page-175-0)[.ipSecConfig](#page-175-2)

version PositiveInteger 0..1 attr Version of the IEEE1722TP stream.

*Class IEEE1722TpConnection* (abstract)

*Note* Definition of the IEEE1722Tp protocol.

*Element*, *Referrable*

Communication DirectionType

*Aggregated by* ARPackage.element

communication Direction

<span id="page-174-2"></span>destinationMac Address

<span id="page-174-6"></span>globalTime Domain

<span id="page-174-4"></span>macAddress StreamId

*Class* **IPSecConfig**

*Base ARObject*

ipSecConfig Props

<span id="page-174-1"></span>**Tags:** atp.Status=candidate

*Subclasses* [IEEE1722TpAcfConnection,](#page-173-2) *[IEEE1722TpAvConnection](#page-173-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::TransportProtocols::IEEE1722Tp

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Class* **NetworkEndpoint**

fullyQualified DomainName

network Endpoint Address

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Aggregated by* EthernetPhysicalChannel.networkEndpoint

NetworkEndpoint Address

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Class PortPrototype* (abstract)

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC multicast address).

ipSecConfig [IPSecConfig](#page-174-0) 0..1 aggr Optional IPSec configuration that provides security

priority PositiveInteger 0..1 attr Defines the frame priority where values from 0 (best

<span id="page-175-1"></span>**Table A.22: NetworkEndpoint**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table A.23: PortPrototype**

176 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

<span id="page-175-2"></span><span id="page-175-0"></span>String 0..1 attr Defines the fully qualified domain name (FQDN) e.g.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

some.example.host.

\* aggr Definition of a Network Address. **Tags:** xml.name

services for IP packets.

Plural=NETWORK-ENDPOINT-ADDRESSES

effort) to 7 (highest) are allowed.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

This attribute is used to support the modeling of execution dependencies that utilize the condition of process state. Please note that the process states may not be modeled arbitrarily at any stage of the AUTOSAR workflow because the supported states are standardized in the context of the SWS Execution Management [\[11\]](#page-12-13).

numberOfRestartAttempts = "1", start a second time

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

required Interface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-176-0"></span>**Tags:** atp.recommendedPackage=Processes

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-175-1)*, *Referrable*

Prototype

Config

*Class* **RPortPrototype**

*Aggregated by* ARPackage.element

*Note* This meta-class provides information required to execute the referenced Executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

<span id="page-176-1"></span>**Table A.24: Process**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port requires.

**Table A.25: RPortPrototype**

177 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

executable Executable \* ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

\* aggr Applicable startup configurations.

**Stereotypes:** isOfType

0..1 aggr Set of Process States that are defined for the process.

*Class* **RawDataStreamClientInterface**

*Referrable*

*Attribute Type Mult. Kind Note* – – – – –

*Class* **RawDataStreamEthernetTcpUdpCredentials**

*Attribute Type Mult. Kind Note*

*Class* **RawDataStreamEthernetUdpCredentials**

stream connection over UDP.

*Attribute Type Mult. Kind Note* – – – – –

*Class RawDataStreamMapping* (abstract)

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

• read: access incoming data on the communication channel **Tags:** atp.recommendedPackage=RawDataStreamInterfaces

the following capabilities without further modeling: • connect: set up the communication channel • shutdown: close the communication channel • write: send data down the communication channel

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Base ARObject*, *[AbstractRawDataStreamEthernetCredentials](#page-165-4)*, *Describable Aggregated by* [EthernetRawDataStreamRemoteServerConfig.](#page-169-5)[unicastCredentials](#page-169-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Base ARObject*, *[AbstractRawDataStreamEthernetCredentials](#page-165-4)*, *Describable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Subclasses [EthernetMacRawDataStreamMapping](#page-167-0)*, *[EthernetRawDataStreamMapping](#page-168-0)*

*Note* This meta-class represents the necessary capabilities for raw data streaming on the client side, i.e. the

*Base ARElement*, *ARObject*, *[AbstractRawDataStreamInterface](#page-165-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

**Table A.26: RawDataStreamClientInterface**

*Note* This-meta-class represents the ability to create a configuration of network credentials for a raw data

<span id="page-177-3"></span>tcpPort PositiveInteger 0..1 attr This attribute represents the configuration of a TCP port

**Table A.27: RawDataStreamEthernetTcpUdpCredentials**

*Note* This-meta-class represents the ability to create a configuration of network credentials for a raw data

*Aggregated by* [EthernetRawDataStreamRemoteClientConfig.](#page-169-7)[multicastCredentials,](#page-169-4) [EthernetRawDataStreamRemote](#page-169-7)

<span id="page-177-0"></span>**Table A.28: RawDataStreamEthernetUdpCredentials**

*Note* This meta-class acts as an abstract base class for mapping raw data streams to the application software.

5

178 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

<span id="page-177-4"></span><span id="page-177-2"></span>number.

[ClientConfig](#page-169-7)[.unicastUdpCredentials,](#page-169-3) [EthernetRawDataStreamRemoteServerConfig](#page-169-5)[.multicastCredentials](#page-169-2)

stream connection over TCP and UDP (inherited from base class).

<span id="page-177-1"></span>streaming of data that do not undergo any serialization. Each RawDataStreamClientInterface supports

*AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*,

0..1 ref This reference identifies the applicable RawDataStream

raw data stream to the application.

**InstanceRef implemented by:** RPortPrototypeIn

contains the SoftwareComponent and the referenced Port

each of the aggregated cipher suites) crypto service primitive for the execution of key exchange during the

**Stereotypes:** atpUriDef

ExecutableInstanceRef

<span id="page-178-3"></span>Prototype is executed.

Deployment.

4

portPrototype [RPortPrototype](#page-176-1) 0..1 iref Reference to a specific PortPrototype that represents the

<span id="page-178-1"></span>process [Process](#page-176-0) 0..1 ref Reference to the Process in which the Executable that

**Table A.29: RawDataStreamMapping**

*Note* This meta-class represents the necessary capabilities for raw data streaming on the server side, i.e. the

*Base ARElement*, *ARObject*, *[AbstractRawDataStreamInterface](#page-165-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-178-2"></span>**Table A.30: RawDataStreamServerInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

keyExchange CryptoServicePrimitive \* ref This reference identifies the shared (i.e. applicable for

5

179 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Element*, *Referrable*, *SecureComProps*, *UploadableDesignElement*, *UploadablePackageElement*

handshake phase.

Each RawDataStreamServerInterface supports the following capabilities without further modeling:

*AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

streaming of data that do not undergo any serialization.

• shutdown: close the communication channel • write: send data down the communication channel

• waitForConnection: wait until a communication channel is set up.

• read: access incoming data on the communication channel **Tags:** atp.recommendedPackage=RawDataStreamInterfaces

*Class RawDataStreamMapping* (abstract)

<span id="page-178-0"></span>Deployment

*Class* **RawDataStreamServerInterface**

*Referrable*

*Attribute Type Mult. Kind Note* – – – – –

*Note* Configuration of the Transport Layer Security protocol (TLS).

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=SecureComProps

*Aggregated by* ARPackage.element

*Class* **TlsSecureComProps**

*Aggregated by* ARPackage.element

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

deployment RawDataStream

negotiate the security settings for a network connection defined by the ServiceInstanceToMachineMapping.

4

**Table A.31: TlsSecureComProps**

180 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

tlsCipherSuite TlsCryptoCipherSuite \* aggr Collection of supported cipher suites that are used to

*Class* **TlsSecureComProps**

<span id="page-180-0"></span>**B Demands and constraints on Base Software**

This functional cluster defines no demands or constraints for the Base Software on which the AUTOSAR Adaptive Platform is running on (usually a POSIX-compatible

181 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**(normative)**

operating system).

<span id="page-181-0"></span>**C Platform Extension Interfaces (normative)**

This functional cluster does not specify any Platform Extension Interfaces.

182 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-182-0"></span>**D Not implemented requirements**

sponding requirement specifications.

This functional cluster implements all functional requirements specified in the corre-

183 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-183-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R23-11 and R24-11**

[\[SWS\\_RDS\\_10511\]](#page-28-2) Creation of RawDataStreamClient instance [\[SWS\\_RDS\\_10512\]](#page-28-1) Creation of RawDataStreamServer instance [\[SWS\\_RDS\\_10513\]](#page-29-2) Setup RawDataStreamClient connection

[\[SWS\\_RDS\\_10515\]](#page-29-4) Shutdown RawDataStreamClient connection [\[SWS\\_RDS\\_10516\]](#page-29-5) Shutdown RawDataStreamServer connection

[\[SWS\\_RDS\\_10514\]](#page-29-3) Connect RawDataStreamServer to incoming connection

[\[SWS\\_RDS\\_10517\]](#page-30-2) Read data from a RawDataStreamClient connection [\[SWS\\_RDS\\_10518\]](#page-30-3) Read data from a RawDataStreamServer connection [\[SWS\\_RDS\\_10519\]](#page-30-4) Write data to a RawDataStreamClient connection [\[SWS\\_RDS\\_10520\]](#page-31-2) Write data to a RawDataStreamServer connection

using IEEE1722 protocol

using IEEE1722 protocol

[\[SWS\\_RDS\\_10531\]](#page-38-0) Socket Options configuration

Supported types to create an instance of IEEE1722RawDataStreamConsumer or IEEE1722RawDataStreamProducer [\[SWS\\_RDS\\_10526\]](#page-36-0) Prepare a local connection to an [IEEE1722RawDataStream](#page-31-6)

Data link layer communication configuration of an

Data link layer communication configuration of an

IEEE1722RawDataStreamConsumer instance

IEEE1722RawDataStreamProducer instance

5

184 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[\[SWS\\_RDS\\_10534\]](#page-39-0) Error handling if IEEE1722 protocol configuration is derived

Derive IEEE1722 protocol configuration at creation of an

Derive IEEE1722 protocol configuration at creation of an

Data link layer configuration of an IEEE1722RawDataStreamConsumer

Data link layer configuration of an IEEE1722RawDataStreamProducer

IEEE1722RawDataStreamConsumer using IEEE1722 protocol

IEEE1722RawDataStreamProducer using IEEE1722 protocol

<span id="page-183-2"></span>**E.1.1 Added Specification Items in R24-11**

**Number Heading**

[\[SWS\\_RDS\\_10525\]](#page-33-1)

[\[SWS\\_RDS\\_10527\]](#page-36-1)

[\[SWS\\_RDS\\_10528\]](#page-36-2)

[\[SWS\\_RDS\\_10529\]](#page-37-0)

[\[SWS\\_RDS\\_10530\]](#page-37-1)

[\[SWS\\_RDS\\_10532\]](#page-38-1)

[\[SWS\\_RDS\\_10533\]](#page-38-2)

This chapter provides an overview of the history of constraints and specification items. Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-183-1"></span>**E.1 Constraint and Specification Item Changes between AU-**

4

[\[SWS\\_RDS\\_10535\]](#page-39-1) Establish local communication connection to an [IEEE1722RawDataStream](#page-31-6)

Shutdown local communication connection to an

[IEEE1722RawDataStream](#page-31-6)

[IEEE1722RawDataStream](#page-31-6)

[IEEE1722RawDataStream](#page-31-6)

[IEEE1722RawDataStream](#page-31-6) [\[SWS\\_RDS\\_10540\]](#page-40-5) Restrictions on using [IEEE1722RawDataStream](#page-31-6) [\[SWS\\_RDS\\_10541\]](#page-41-3) Read data from an [IEEE1722RawDataStream](#page-31-6) [\[SWS\\_RDS\\_10542\]](#page-42-0) Inspection of AVTPDU-common-header fields

[\[SWS\\_RDS\\_10543\]](#page-42-1) Inspection of AVTPDU-common-stream-header fields

[\[SWS\\_RDS\\_10547\]](#page-46-1) Preparation of IEEE1722 header field value "stream id"

[\[SWS\\_RDS\\_10546\]](#page-46-0) Preparation of IEEE1722 header field value "sequence number"

[\[SWS\\_RDS\\_10548\]](#page-47-0) Determination of IEEE1722 header field value "time uncertain"

[\[SWS\\_RDS\\_10550\]](#page-48-0) Determination of IEEE1722 header field value "AVTP stream data subtype"

[\[SWS\\_RDS\\_10552\]](#page-49-0) Determination of IEEE1722 header field value "media clock restart"

[\[SWS\\_RDS\\_10554\]](#page-49-2) Determination of IEEE1722 header field value "sequence number" [\[SWS\\_RDS\\_10555\]](#page-49-3) Setting of IEEE1722 header field value "timestamp uncertain"

[\[SWS\\_RDS\\_10557\]](#page-50-0) Determination of IEEE1722 header field value "avtp timestamp" [\[SWS\\_RDS\\_10558\]](#page-50-1) Setting of IEEE1722 header field value "stream data length"

[\[SWS\\_RDS\\_10545\]](#page-44-0) Write data to an [IEEE1722RawDataStream](#page-31-6)

transmission unit

[\[SWS\\_RDS\\_10551\]](#page-48-1) Setting of IEEE1722 header field value "version"

[\[SWS\\_RDS\\_10553\]](#page-49-1) Setting of IEEE1722 header field value "stream id valid"

[\[SWS\\_RDS\\_10556\]](#page-49-4) Creation of IEEE1722 header field value "stream id"

configured tag field is set to 0

configured tag field is set to 1

[\[SWS\\_RDS\\_10563\]](#page-53-1) Setting of IEEE1722 subtype stream AAF header field values

format PCM is indicated

NTSCF

Error handling for establishing a local communication connection to an

Error handling for shutdown a local communication connection to an

Destructor behavior for local communication connection to an

Consistency checks for stream header field values of AVTP

common-stream-header format, AVTP stream data subtype CRF and

Handling if length of AVTPDU-header and AVTP-payload exceeds maxiumn

Setting of IEEE1722 subtype stream 61883\_IIDC header field values if

Setting of IEEE1722 subtype stream 61883\_IIDC header field values if

Setting of IEEE1722 subtype stream 61883\_IIDC header field values if configured tag field is set to 1 and configured SPH field is set to 0

Setting of IEEE1722 subtype stream 61883\_IIDC header field values if

Setting of IEEE1722 subtype stream AAF header field values if AAF AVTP

configured tag field and configured SPH field are set to 1

5

185 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**Number Heading**

[\[SWS\\_RDS\\_10536\]](#page-39-2)

[\[SWS\\_RDS\\_10537\]](#page-40-2)

[\[SWS\\_RDS\\_10538\]](#page-40-3)

[\[SWS\\_RDS\\_10539\]](#page-40-4)

[\[SWS\\_RDS\\_10544\]](#page-43-1)

[\[SWS\\_RDS\\_10549\]](#page-47-1)

[\[SWS\\_RDS\\_10559\]](#page-51-0)

[\[SWS\\_RDS\\_10560\]](#page-51-1)

[\[SWS\\_RDS\\_10561\]](#page-52-0)

[\[SWS\\_RDS\\_10562\]](#page-53-0)

[\[SWS\\_RDS\\_10564\]](#page-54-0)

4

Error handling for read and write data to an disconnected

[\[SWS\\_RDS\\_10571\]](#page-59-4) Error handling for read and write data processing with system interrupt

[\[SWS\\_RDS\\_90227\]](#page-84-1) Definition of API variable ara::rds::IEEE1722Datagram::stream\_data\_length

ara::rds::IEEE1722Datagram::~IEEE1722Datagram

Definition of API class ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API function ara::rds::IEEE1722DatagramAVTPDUCommon HeaderFields::~IEEE1722DatagramAVTPDUCommonHeaderFields

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API variable ara::rds::IEEE1722DatagramAVTPDUCommon

Definition of API class ara::rds::IEEE1722DatagramAVTPDUCommon

format AES3 is indicated

[IEEE1722RawDataStream](#page-31-6)

[\[SWS\\_RDS\\_11326\]](#page-156-1) Definition of API type ara::rds::RawErrorDomain::Errc

[\[SWS\\_RDS\\_90225\]](#page-83-3) Definition of API class ara::rds::IEEE1722Datagram

Definition of API function

HeaderFields

[\[SWS\\_RDS\\_11327\]](#page-156-2) Definition of API type ara::rds::RawErrorDomain::Exception

[\[SWS\\_RDS\\_90226\]](#page-83-4) Definition of API variable ara::rds::IEEE1722Datagram::data

HeaderFields::avtpStreamDataSubtype

HeaderFields::headerSpecific

StreamHeaderFields::mac\_address

StreamHeaderFields::avtp\_timestamp

StreamHeaderFields::sequenceNum

5

186 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

StreamHeaderFields::unique\_id

StreamHeaderFields::mr

StreamHeaderFields::tv

StreamHeaderFields::tu

HeaderFields::version

StreamHeaderFields

[\[SWS\\_RDS\\_10566\]](#page-55-0) Setting of IEEE1722 subtype stream NTSCF header field values [\[SWS\\_RDS\\_10567\]](#page-56-0) Setting of IEEE1722 subtype stream TSCF header field values [\[SWS\\_RDS\\_10568\]](#page-56-1) Setting of IEEE1722 subtype stream CRF header field values [\[SWS\\_RDS\\_10569\]](#page-58-0) Setting of IEEE1722 subtype stream RVF header field values

Setting of IEEE1722 subtype stream AAF header field values if AAF AVTP

**Number Heading**

[\[SWS\\_RDS\\_10565\]](#page-54-1)

[\[SWS\\_RDS\\_10570\]](#page-59-3)

[\[SWS\\_RDS\\_90228\]](#page-84-2)

[\[SWS\\_RDS\\_90229\]](#page-106-2)

[\[SWS\\_RDS\\_90230\]](#page-106-3)

[\[SWS\\_RDS\\_90231\]](#page-107-0)

[\[SWS\\_RDS\\_90232\]](#page-108-1)

[\[SWS\\_RDS\\_90233\]](#page-108-2)

[\[SWS\\_RDS\\_90234\]](#page-109-2)

[\[SWS\\_RDS\\_90235\]](#page-110-0)

[\[SWS\\_RDS\\_90236\]](#page-113-0)

[\[SWS\\_RDS\\_90237\]](#page-109-3)

[\[SWS\\_RDS\\_90238\]](#page-111-0)

[\[SWS\\_RDS\\_90239\]](#page-113-1)

[\[SWS\\_RDS\\_90240\]](#page-111-1)

[\[SWS\\_RDS\\_90241\]](#page-112-0)

4

[\[SWS\\_RDS\\_90243\]](#page-85-1) Definition of API class ara::rds::IEEE1722Datagram61883\_IIDC

[\[SWS\\_RDS\\_90244\]](#page-95-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::tag [\[SWS\\_RDS\\_90245\]](#page-86-1) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::channel [\[SWS\\_RDS\\_90246\]](#page-96-1) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::tcode [\[SWS\\_RDS\\_90247\]](#page-94-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::sy [\[SWS\\_RDS\\_90248\]](#page-90-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::qi\_1 [\[SWS\\_RDS\\_90249\]](#page-92-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::sid [\[SWS\\_RDS\\_90250\]](#page-87-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::dbs [\[SWS\\_RDS\\_90251\]](#page-90-1) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::fn [\[SWS\\_RDS\\_90252\]](#page-92-1) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::qpc [\[SWS\\_RDS\\_90253\]](#page-93-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::sph [\[SWS\\_RDS\\_90254\]](#page-86-2) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::dbc [\[SWS\\_RDS\\_90255\]](#page-91-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::qi\_2 [\[SWS\\_RDS\\_90256\]](#page-89-0) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::fmt

[\[SWS\\_RDS\\_90258\]](#page-94-1) Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::syt

IIDC::~IEEE1722Datagram61883\_IIDC

[\[SWS\\_RDS\\_90262\]](#page-102-0) Definition of API variable ara::rds::IEEE1722DatagramAAF::format [\[SWS\\_RDS\\_90263\]](#page-104-0) Definition of API variable ara::rds::IEEE1722DatagramAAF::sp [\[SWS\\_RDS\\_90264\]](#page-101-0) Definition of API variable ara::rds::IEEE1722DatagramAAF::evt [\[SWS\\_RDS\\_90265\]](#page-103-0) Definition of API variable ara::rds::IEEE1722DatagramAAF::nsr

[\[SWS\\_RDS\\_90267\]](#page-100-1) Definition of API variable ara::rds::IEEE1722DatagramAAF::bit\_depth

[\[SWS\\_RDS\\_90271\]](#page-99-0) Definition of API variable ara::rds::IEEE1722DatagramAAF::aes3\_dt\_ref

5

187 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[\[SWS\\_RDS\\_90268\]](#page-102-1) Definition of API variable ara::rds::IEEE1722DatagramAAF::nfr

[\[SWS\\_RDS\\_90261\]](#page-97-1) Definition of API class ara::rds::IEEE1722DatagramAAF

Definition of API function ara::rds::IEEE1722DatagramAVTPDUCommon StreamHeaderFields::~IEEE1722DatagramAVTPDUCommonStreamHeader

Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::fdf\_

Definition of API variable ara::rds::IEEE1722Datagram61883\_IIDC::fdf\_

Definition of API variable ara::rds::IEEE1722DatagramAAF::channels\_per\_

Definition of API variable ara::rds::IEEE1722DatagramAAF::streams\_per\_

Definition of API variable ara::rds::IEEE1722DatagramAAF::aes3\_data\_

Definition of API variable ara::rds::IEEE1722DatagramAAF::aes3\_data\_

Definition of API function ara::rds::IEEE1722Datagram61883\_

**Number Heading**

Fields

without\_sph

with\_sph

frame

frame

type\_h

type\_l

[\[SWS\\_RDS\\_90242\]](#page-114-1)

[\[SWS\\_RDS\\_90257\]](#page-88-0)

[\[SWS\\_RDS\\_90259\]](#page-88-1)

[\[SWS\\_RDS\\_90260\]](#page-96-2)

[\[SWS\\_RDS\\_90266\]](#page-100-0)

[\[SWS\\_RDS\\_90269\]](#page-104-1)

[\[SWS\\_RDS\\_90270\]](#page-98-1)

[\[SWS\\_RDS\\_90272\]](#page-98-2)

4

AAF::~IEEE1722DatagramAAF [\[SWS\\_RDS\\_90274\]](#page-138-1) Definition of API class ara::rds::IEEE1722DatagramTSCF

TSCF::~IEEE1722DatagramTSCF [\[SWS\\_RDS\\_90276\]](#page-127-2) Definition of API class ara::rds::IEEE1722DatagramRVF

[\[SWS\\_RDS\\_90279\]](#page-128-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::ap [\[SWS\\_RDS\\_90280\]](#page-131-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::f [\[SWS\\_RDS\\_90281\]](#page-129-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::ef [\[SWS\\_RDS\\_90282\]](#page-130-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::evt [\[SWS\\_RDS\\_90283\]](#page-135-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::pd [\[SWS\\_RDS\\_90284\]](#page-132-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::i

Definition of API function ara::rds::IEEE1722Datagram

Definition of API function ara::rds::IEEE1722Datagram

[\[SWS\\_RDS\\_90277\]](#page-127-3) Definition of API variable ara::rds::IEEE1722DatagramRVF::active\_pixels [\[SWS\\_RDS\\_90278\]](#page-137-1) Definition of API variable ara::rds::IEEE1722DatagramRVF::total\_lines

[\[SWS\\_RDS\\_90285\]](#page-135-1) Definition of API variable ara::rds::IEEE1722DatagramRVF::pixel\_depth [\[SWS\\_RDS\\_90286\]](#page-136-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::pixel\_format [\[SWS\\_RDS\\_90287\]](#page-131-1) Definition of API variable ara::rds::IEEE1722DatagramRVF::frame\_rate [\[SWS\\_RDS\\_90288\]](#page-129-1) Definition of API variable ara::rds::IEEE1722DatagramRVF::colorspace [\[SWS\\_RDS\\_90289\]](#page-134-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::num\_lines [\[SWS\\_RDS\\_90290\]](#page-133-0) Definition of API variable ara::rds::IEEE1722DatagramRVF::i\_seq\_num [\[SWS\\_RDS\\_90291\]](#page-133-1) Definition of API variable ara::rds::IEEE1722DatagramRVF::line\_number

Definition of API function ara::rds::IEEE1722Datagram

[\[SWS\\_RDS\\_90297\]](#page-119-0) Definition of API variable ara::rds::IEEE1722DatagramCRF::sequenceNum

[\[SWS\\_RDS\\_90299\]](#page-117-1) Definition of API variable ara::rds::IEEE1722DatagramCRF::mac\_address [\[SWS\\_RDS\\_90300\]](#page-121-1) Definition of API variable ara::rds::IEEE1722DatagramCRF::unique\_id

[\[SWS\\_RDS\\_90302\]](#page-115-3) Definition of API variable ara::rds::IEEE1722DatagramCRF::base\_frequency

Definition of API function ara::rds::IEEE1722Datagram

5

188 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Definition of API variable ara::rds::IEEE1722DatagramCRF::timestamp\_

RVF::~IEEE1722DatagramRVF [\[SWS\\_RDS\\_90293\]](#page-115-2) Definition of API class ara::rds::IEEE1722DatagramCRF

[\[SWS\\_RDS\\_90294\]](#page-117-0) Definition of API variable ara::rds::IEEE1722DatagramCRF::mr [\[SWS\\_RDS\\_90295\]](#page-116-0) Definition of API variable ara::rds::IEEE1722DatagramCRF::fs [\[SWS\\_RDS\\_90296\]](#page-120-0) Definition of API variable ara::rds::IEEE1722DatagramCRF::tu

[\[SWS\\_RDS\\_90298\]](#page-121-0) Definition of API variable ara::rds::IEEE1722DatagramCRF::type

[\[SWS\\_RDS\\_90301\]](#page-118-0) Definition of API variable ara::rds::IEEE1722DatagramCRF::pull

CRF::~IEEE1722DatagramCRF [\[SWS\\_RDS\\_90305\]](#page-123-2) Definition of API class ara::rds::IEEE1722DatagramNTSCF

interval

**Number Heading**

[\[SWS\\_RDS\\_90273\]](#page-105-1)

[\[SWS\\_RDS\\_90275\]](#page-139-3)

[\[SWS\\_RDS\\_90292\]](#page-137-2)

[\[SWS\\_RDS\\_90303\]](#page-119-1)

[\[SWS\\_RDS\\_90304\]](#page-122-1)

4

[\[SWS\\_RDS\\_90308\]](#page-123-3) Definition of API variable ara::rds::IEEE1722DatagramNTSCF::mac\_address [\[SWS\\_RDS\\_90309\]](#page-125-1) Definition of API variable ara::rds::IEEE1722DatagramNTSCF::unique\_id

NTSCF::~IEEE1722DatagramNTSCF

[\[SWS\\_RDS\\_90311\]](#page-139-2) Definition of API class ara::rds::IEEE1722RawDataStreamConsumer

Consumer::IEEE1722RawDataStreamConsumer

Consumer::IEEE1722RawDataStreamConsumer

Consumer::IEEE1722RawDataStreamConsumer

Consumer::~IEEE1722RawDataStreamConsumer

[\[SWS\\_RDS\\_90322\]](#page-146-2) Definition of API class ara::rds::IEEE1722RawDataStreamProducer

Producer::IEEE1722RawDataStreamProducer

Producer::IEEE1722RawDataStreamProducer

Producer::IEEE1722RawDataStreamProducer

Producer::~IEEE1722RawDataStreamProducer 5

189 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Definition of API function ara::rds::IEEE1722Datagram

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API variable ara::rds::IEEE1722DatagramNTSCF::ntscf\_data\_

Definition of API variable ara::rds::IEEE1722DatagramNTSCF::sequence

**Number Heading**

length

Num

Consumer::Create

Consumer::operator=

Consumer::operator=

Consumer::Connect

Consumer::Shutdown

Consumer::ReadData

Producer::Create

Producer::operator=

Producer::operator=

[\[SWS\\_RDS\\_90306\]](#page-124-0)

[\[SWS\\_RDS\\_90307\]](#page-125-0)

[\[SWS\\_RDS\\_90310\]](#page-126-1)

[\[SWS\\_RDS\\_90312\]](#page-144-0)

[\[SWS\\_RDS\\_90313\]](#page-140-1)

[\[SWS\\_RDS\\_90314\]](#page-141-1)

[\[SWS\\_RDS\\_90315\]](#page-142-0)

[\[SWS\\_RDS\\_90316\]](#page-140-2)

[\[SWS\\_RDS\\_90317\]](#page-141-0)

[\[SWS\\_RDS\\_90318\]](#page-142-1)

[\[SWS\\_RDS\\_90319\]](#page-143-0)

[\[SWS\\_RDS\\_90320\]](#page-146-1)

[\[SWS\\_RDS\\_90321\]](#page-145-0)

[\[SWS\\_RDS\\_90323\]](#page-151-0)

[\[SWS\\_RDS\\_90324\]](#page-147-1)

[\[SWS\\_RDS\\_90325\]](#page-148-1)

[\[SWS\\_RDS\\_90326\]](#page-149-0)

[\[SWS\\_RDS\\_90327\]](#page-147-2)

[\[SWS\\_RDS\\_90328\]](#page-148-0)

[\[SWS\\_RDS\\_90329\]](#page-149-1)

4

**Table E.1: Added Specification Items in R24-11**

[\[SWS\\_RDS\\_10482\]](#page-68-0) Definition of API function ara::rds::RawDataStreamClient::Create

[\[SWS\\_RDS\\_10484\]](#page-66-0) Definition of API function ara::rds::RawDataStreamClient::Connect [\[SWS\\_RDS\\_10485\]](#page-70-0) Definition of API function ara::rds::RawDataStreamClient::Shutdown [\[SWS\\_RDS\\_10486\]](#page-69-0) Definition of API function ara::rds::RawDataStreamClient::ReadData [\[SWS\\_RDS\\_10487\]](#page-71-0) Definition of API function ara::rds::RawDataStreamClient::WriteData [\[SWS\\_RDS\\_11292\]](#page-159-2) Definition of API function ara::rds::RawException::RawException

[\[SWS\\_RDS\\_11294\]](#page-157-1) Definition of API function ara::rds::RawErrorDomain::RawErrorDomain

[\[SWS\\_RDS\\_11297\]](#page-158-1) Definition of API function ara::rds::RawErrorDomain::ThrowAsException

[\[SWS\\_RDS\\_11304\]](#page-64-0) Definition of API function ara::rds::RawDataStreamClient::operator=

[\[SWS\\_RDS\\_11306\]](#page-65-1) Definition of API function ara::rds::RawDataStreamClient::operator= [\[SWS\\_RDS\\_11307\]](#page-67-0) Definition of API function ara::rds::RawDataStreamClient::Connect [\[SWS\\_RDS\\_11309\]](#page-69-1) Definition of API function ara::rds::RawDataStreamClient::ReadData [\[SWS\\_RDS\\_11310\]](#page-71-1) Definition of API function ara::rds::RawDataStreamClient::WriteData [\[SWS\\_RDS\\_11312\]](#page-75-0) Definition of API function ara::rds::RawDataStreamServer::Create

5

190 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[\[SWS\\_RDS\\_11295\]](#page-158-0) Definition of API function ara::rds::RawErrorDomain::Name [\[SWS\\_RDS\\_11296\]](#page-157-2) Definition of API function ara::rds::RawErrorDomain::Message

[\[SWS\\_RDS\\_11298\]](#page-154-2) Definition of API function ara::rds::GetRawErrorDomain [\[SWS\\_RDS\\_11299\]](#page-155-1) Definition of API function ara::rds::MakeErrorCode

Producer::Connect

Producer::Shutdown

Producer::WriteData

<span id="page-189-0"></span>**E.1.2 Changed Specification Items in R24-11**

Client

Client

Client

StreamServer

Server

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::IEEE1722RawDataStream

Definition of API function ara::rds::RawDataStreamClient::~RawDataStream

Definition of API function ara::rds::RawDataStreamClient::RawDataStream

Definition of API function ara::rds::RawDataStreamClient::RawDataStream

Definition of API function ara::rds::RawDataStreamServer::~RawData

Definition of API function ara::rds::RawDataStreamServer::RawDataStream

**Number Heading**

**Number Heading**

[\[SWS\\_RDS\\_90330\]](#page-150-0)

[\[SWS\\_RDS\\_90331\]](#page-152-0)

[\[SWS\\_RDS\\_90332\]](#page-152-1)

[\[SWS\\_RDS\\_10483\]](#page-65-0)

[\[SWS\\_RDS\\_11303\]](#page-63-3)

[\[SWS\\_RDS\\_11305\]](#page-64-1)

[\[SWS\\_RDS\\_11313\]](#page-75-1)

[\[SWS\\_RDS\\_11314\]](#page-73-1)

4

Definition of API function ara::rds::RawDataStreamServer::RawDataStream

Definition of API function ara::rds::RawDataStreamServer::WaitFor

Definition of API function ara::rds::RawDataStreamServer::WaitFor

[\[SWS\\_RDS\\_11315\]](#page-74-0) Definition of API function ara::rds::RawDataStreamServer::operator=

[\[SWS\\_RDS\\_11317\]](#page-74-1) Definition of API function ara::rds::RawDataStreamServer::operator=

[\[SWS\\_RDS\\_11320\]](#page-78-1) Definition of API function ara::rds::RawDataStreamServer::Shutdown [\[SWS\\_RDS\\_11322\]](#page-77-0) Definition of API function ara::rds::RawDataStreamServer::ReadData [\[SWS\\_RDS\\_11323\]](#page-76-0) Definition of API function ara::rds::RawDataStreamServer::ReadData [\[SWS\\_RDS\\_11324\]](#page-80-0) Definition of API function ara::rds::RawDataStreamServer::WriteData [\[SWS\\_RDS\\_11325\]](#page-80-1) Definition of API function ara::rds::RawDataStreamServer::WriteData

**Table E.2: Changed Specification Items in R24-11**

**Table E.3: Deleted Specification Items in R24-11**

**Table E.4: Added Constraints in R24-11**

191 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**Number Heading**

Server

Connection

Connection

[\[SWS\\_RDS\\_12367\]](#page-153-3) Definition of API enum ara::rds::RawErrc [\[SWS\\_RDS\\_90007\]](#page-25-5) Restrictions on using RawDataStreams

<span id="page-190-0"></span>**E.1.3 Deleted Specification Items in R24-11**

[SWS\_RDS\_10488] Raw data stream header file existence [SWS\_RDS\_10489] Raw data stream header file namespace

[SWS\_RDS\_10490] Data Type declarations in Raw data stream header file

Configurable Namespace for RawDataStream

**Number Heading**

[SWS\_RDS\_99025] Raw errors domain

<span id="page-190-1"></span>**E.1.4 Added Constraints in R24-11**

**Number Heading**

[\[SWS\\_RDS\\_-](#page-164-0) [CONSTR\\_-](#page-164-0) [00001\]](#page-164-0)

[\[SWS\\_RDS\\_11316\]](#page-73-2)

[\[SWS\\_RDS\\_11318\]](#page-79-0)

[\[SWS\\_RDS\\_11319\]](#page-78-0)

<span id="page-191-0"></span>**E.1.5 Changed Constraints in R24-11**

<span id="page-191-1"></span>**E.1.6 Deleted Constraints in R24-11**

**Number Heading**

[\[SWS\\_RDS\\_10483\]](#page-65-0)

<span id="page-191-2"></span>**E.1.7 Added Specification Items in R23-11**

[\[SWS\\_RDS\\_10476\]](#page-24-1) Defining a RawDataStream

Client

[SWS\_RDS\_10488] Raw data stream header file existence [SWS\_RDS\_10489] Raw data stream header file namespace

[\[SWS\\_RDS\\_10481\]](#page-63-4) Definition of API class ara::rds::RawDataStreamClient

[SWS\_RDS\_10490] Data Type declarations in Raw data stream header file

[\[SWS\\_RDS\\_11292\]](#page-159-2) Definition of API function ara::rds::RawException::RawException

[\[SWS\\_RDS\\_11295\]](#page-158-0) Definition of API function ara::rds::RawErrorDomain::Name [\[SWS\\_RDS\\_11296\]](#page-157-2) Definition of API function ara::rds::RawErrorDomain::Message

[\[SWS\\_RDS\\_11298\]](#page-154-2) Definition of API function ara::rds::GetRawErrorDomain [\[SWS\\_RDS\\_11299\]](#page-155-1) Definition of API function ara::rds::MakeErrorCode [\[SWS\\_RDS\\_11300\]](#page-81-1) Definition of API class ara::rds::ReadDataResult

[\[SWS\\_RDS\\_11301\]](#page-82-1) Definition of API variable ara::rds::ReadDataResult::data

[\[SWS\\_RDS\\_11294\]](#page-157-1) Definition of API function ara::rds::RawErrorDomain::RawErrorDomain

[\[SWS\\_RDS\\_11297\]](#page-158-1) Definition of API function ara::rds::RawErrorDomain::ThrowAsException

5

192 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[\[SWS\\_RDS\\_10508\]](#page-24-4) Destructor behavior when Shutdown stream link [\[SWS\\_RDS\\_11291\]](#page-159-3) Definition of API class ara::rds::RawException

[\[SWS\\_RDS\\_11293\]](#page-155-2) Definition of API class ara::rds::RawErrorDomain

[\[SWS\\_RDS\\_10482\]](#page-68-0) Definition of API function ara::rds::RawDataStreamClient::Create

[\[SWS\\_RDS\\_10484\]](#page-66-0) Definition of API function ara::rds::RawDataStreamClient::Connect [\[SWS\\_RDS\\_10485\]](#page-70-0) Definition of API function ara::rds::RawDataStreamClient::Shutdown [\[SWS\\_RDS\\_10486\]](#page-69-0) Definition of API function ara::rds::RawDataStreamClient::ReadData [\[SWS\\_RDS\\_10487\]](#page-71-0) Definition of API function ara::rds::RawDataStreamClient::WriteData

Definition of API function ara::rds::RawDataStreamClient::~RawDataStream

[\[SWS\\_RDS\\_10477\]](#page-24-2) Connect stream link [\[SWS\\_RDS\\_10478\]](#page-24-3) Shutdown stream link [\[SWS\\_RDS\\_10479\]](#page-25-2) Read data from stream [\[SWS\\_RDS\\_10480\]](#page-25-3) Write data to stream

none

none

4

Definition of API function ara::rds::RawDataStreamClient::RawDataStream

Definition of API function ara::rds::RawDataStreamClient::RawDataStream

Definition of API function ara::rds::RawDataStreamServer::~RawData

Definition of API function ara::rds::RawDataStreamServer::RawDataStream

Definition of API function ara::rds::RawDataStreamServer::RawDataStream

IPsec secure channel between communication nodes and Transport of Raw

Data Stream communication over an IPsec security association

5

193 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Definition of API function ara::rds::RawDataStreamServer::WaitFor

Definition of API function ara::rds::RawDataStreamServer::WaitFor

[\[SWS\\_RDS\\_11302\]](#page-82-2) Definition of API variable ara::rds::ReadDataResult::numberOfBytes

[\[SWS\\_RDS\\_11304\]](#page-64-0) Definition of API function ara::rds::RawDataStreamClient::operator=

[\[SWS\\_RDS\\_11306\]](#page-65-1) Definition of API function ara::rds::RawDataStreamClient::operator= [\[SWS\\_RDS\\_11307\]](#page-67-0) Definition of API function ara::rds::RawDataStreamClient::Connect [\[SWS\\_RDS\\_11309\]](#page-69-1) Definition of API function ara::rds::RawDataStreamClient::ReadData [\[SWS\\_RDS\\_11310\]](#page-71-1) Definition of API function ara::rds::RawDataStreamClient::WriteData

[\[SWS\\_RDS\\_11312\]](#page-75-0) Definition of API function ara::rds::RawDataStreamServer::Create

[\[SWS\\_RDS\\_11315\]](#page-74-0) Definition of API function ara::rds::RawDataStreamServer::operator=

[\[SWS\\_RDS\\_11317\]](#page-74-1) Definition of API function ara::rds::RawDataStreamServer::operator=

[\[SWS\\_RDS\\_11320\]](#page-78-1) Definition of API function ara::rds::RawDataStreamServer::Shutdown [\[SWS\\_RDS\\_11322\]](#page-77-0) Definition of API function ara::rds::RawDataStreamServer::ReadData [\[SWS\\_RDS\\_11323\]](#page-76-0) Definition of API function ara::rds::RawDataStreamServer::ReadData [\[SWS\\_RDS\\_11324\]](#page-80-0) Definition of API function ara::rds::RawDataStreamServer::WriteData [\[SWS\\_RDS\\_11325\]](#page-80-1) Definition of API function ara::rds::RawDataStreamServer::WriteData

[\[SWS\\_RDS\\_11311\]](#page-72-1) Definition of API class ara::rds::RawDataStreamServer

**Number Heading**

Client

Client

StreamServer

Server

Server

Connection

Connection

[\[SWS\\_RDS\\_12367\]](#page-153-3) Definition of API enum ara::rds::RawErrc [\[SWS\\_RDS\\_90007\]](#page-25-5) Restrictions on using RawDataStreams

[\[SWS\\_RDS\\_90212\]](#page-26-1) Using secure TLS, DTLS channels

[\[SWS\\_RDS\\_90216\]](#page-163-2) Socket Options configuration [\[SWS\\_RDS\\_90217\]](#page-163-3) TLS properties configuration [\[SWS\\_RDS\\_99004\]](#page-161-1) Ethernet endpoint configuration [\[SWS\\_RDS\\_99005\]](#page-24-5) Wait for incoming connections

[\[SWS\\_RDS\\_90211\]](#page-26-0) Secure UDP and TCP channel creation for TLS and DTLS

[\[SWS\\_RDS\\_90213\]](#page-27-1) TLS secure channel for raw data streams using reliable transport [\[SWS\\_RDS\\_90214\]](#page-27-2) DTLS secure channel for methods using unreliable transport

[\[SWS\\_RDS\\_11303\]](#page-63-3)

[\[SWS\\_RDS\\_11305\]](#page-64-1)

[\[SWS\\_RDS\\_11313\]](#page-75-1)

[\[SWS\\_RDS\\_11314\]](#page-73-1)

[\[SWS\\_RDS\\_11316\]](#page-73-2)

[\[SWS\\_RDS\\_11318\]](#page-79-0)

[\[SWS\\_RDS\\_11319\]](#page-78-0)

[\[SWS\\_RDS\\_90215\]](#page-27-3)

4

**Table E.5: Added Specification Items in R23-11**

194 of 194 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**Number Heading**

none

none

[\[SWS\\_RDS\\_99006\]](#page-25-4) Timeout handling [SWS\_RDS\_99025] Raw errors domain

<span id="page-193-0"></span>**E.1.8 Changed Specification Items in R23-11**

<span id="page-193-1"></span>**E.1.9 Deleted Specification Items in R23-11**