**Document Title** Specification of Raw Data Stream

**Document Change History**

1 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1098

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other Functional Clusters](#page-8-0) 9

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-13-0) 14

[7.1 Raw Data Streaming Interface](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Use cases](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Raw Data Streaming](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3 Security](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Access Control via IAM](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Secure Communication](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.2.1 Creation and use of secure channels for Raw Data](#page-20-1)

[7.4 Safety](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5 Functional cluster lifecycle](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.1 Startup](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.2 Shutdown](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[8 API specification](#page-22-0) 23

3 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[8.1 C++ language binding](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.1 Raw Data Stream header file](#page-22-2) . . . . . . . . . . . . . . . . . . . 23 [8.2 API Data Types](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.1 Raw Data Stream Data Types](#page-22-4) . . . . . . . . . . . . . . . . . . 23 [8.2.2 Raw Data Stream Error Types](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [8.3 RawDataStreamClient class](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.1 Special member functions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . 28 [8.3.2 Connect function](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.3 Shutdown function](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.4 ReadData function](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.5 WriteData function](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4 RawDataStreamServer class](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35

[Streaming](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21

[7.3.2.2 \(D\)TLS for Raw Data Streaming](#page-20-2) . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Further applicable specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Known limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Provided Interfaces](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Required Interfaces](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[8.4.1 Special member functions](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35 [8.4.2 WaitForConnection function](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [8.4.3 Shutdown function](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.4 ReadData function](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.5 WriteData function](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40

[9 Service Interfaces](#page-41-0) 42

[A Mentioned Manifest Elements](#page-42-0) 43

[B Change history of AUTOSAR traceable items](#page-48-0) 49

4 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[lease R23-11](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [B.1.1 Added Specification Items in R23-11](#page-48-2) . . . . . . . . . . . . . . . 49 [B.1.2 Changed Specification Items in R23-11](#page-50-0) . . . . . . . . . . . . . 51 [B.1.3 Deleted Specification Items in R23-11](#page-50-1) . . . . . . . . . . . . . . 51

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-48-1)

<span id="page-4-0"></span>**1 Introduction and functional overview**

connections that shall be used for the Raw Data Stream.

processing of raw binary data streams.

for the application.

Streams.

RawDataStream.

tional cluster RAW Data Stream for the AUTOSAR Adaptive Platform.

This specification describes the functionality, API and the configuration for the func-

In some cases it is necessary for the application software to be able to process raw binary data streams sent over a communication channel. In a raw binary data stream the data is not typed, and is handled as a continuing sequence of bytes. So serialization of the data is not necessary. This functional cluster specifies an interface to support

The interface is statically defined and independent of the underlying network protocol. However, currently the modeling for the Raw Data Streaming Interface only supports TCP/IP sockets as transport layer. Both unicast and multicast socket connections shall be supported. The sockets can use both TCP or UDP as transport protocol. TCP is the natural choice for RawDataStreams since it is a reliable stream oriented protocol. However, UDP shall also be supported when an unreliable connection is acceptable

The integration of the Raw Data Streaming Interface and Adaptive Applications is done in the deployment phase, by specifying various attributes and parameters for the socket

Secure communication can be achieved by applying TLS or IPSec protocols in the middleware. Also access control imposed by the IAM can be applied for Raw Data

For safety critical applications wanting to use RawDataStreaming, a safety analysis needs to be done by the application developer, to find relevant communication faults for the stream data. If a protection of data exchange algorithm is needed, such as E2E protection, this will not be provided in the RawDataStream interface, but is to be implemented in the application layer that is using the RawDataStream interface. This is because only raw data with no data type information is transferred over the

5 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:** IP Internet Protocol

The glossary below includes acronyms and abbreviations relevant to the RAW Data

6 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Stream module that are not included in the [\[1,](#page-6-3) AUTOSAR glossary].

SOME/IP Scalable service-Oriented MiddlewarE over IP

TCP Transmission Control Protocol UDP User Datagram Protocol

TLS Transport Layer Security

E2E End-to-end communication protection

DTLS Datagram Transport Layer Security

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_RS\_General

<span id="page-6-7"></span>[5] Specification of Manifest

munication Management].

<span id="page-6-3"></span>[1] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-6-4"></span>[2] General Requirements specific to Adaptive Platform

AUTOSAR\_AP\_RS\_CommunicationManagement

<span id="page-6-6"></span>[4] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_AP\_SWS\_CommunicationManagement

and required specification for implementation of RAW Data Stream.

AUTOSAR provides a general specification [\[2,](#page-6-4) RS General] which is also applicable for RAW Data Stream. The specification SWS General shall be considered as additional

Currently, the specific requirements for RAW Data Stream are part of [\[3,](#page-6-5) RS Com-

7 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-6-5"></span>[3] Requirements on Communication Management

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-6-8"></span>[6] Specification of Communication Management

<span id="page-6-2"></span>**3.2 Further applicable specification**

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-7-0"></span>**4 Constraints and assumptions**

The current solution does not support any runtime variance in terms of network topology, such as service discovery functionality, which means that the RawDataStreams has to be configured statically on the same ECU as the application. Dynamic configu-

The multicast support is limited to one-to-many, i.e. a server can send data to multiple clients using multicast, but only receive data from one client, using the unicast address. Also multicast shall only be used with UDP. For TCP connections, only 1-to-1

8 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

ration and runtime functionality will be added in future releases if needed.

connections are supported, i.e. multiple clients to one server is not supported.

<span id="page-7-1"></span>**4.1 Known limitations**

«aapInternal» TCP/IP Stack

«aapInternal,aapNativeInte... ManifestAccessor

Operating System

<span id="page-8-0"></span>**5 Dependencies to other Functional Clusters**

[Interfaces"](#page-8-2) lists the interfaces required by Raw Data Stream.

provided in [\[4\]](#page-6-6).

No provided interfaces

<span id="page-8-1"></span>**5.1 Provided Interfaces**

<span id="page-8-2"></span>**5.2 Required Interfaces**

<span id="page-8-4"></span>«aapFunctionalClust... Log and Trace

Platform.

«aapAPI,aapNativeInterf... Logger

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

within the AUTOSAR Adaptive Platform.

<span id="page-8-3"></span>*Interface Functional Cluster Purpose*

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-8-1) ["Provided Interfaces"](#page-8-1) lists the interfaces provided by Raw Data Stream to other Functional Clusters. Section [5.2](#page-8-2) ["Required](#page-8-2)

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

[Table](#page-8-3) [5.1](#page-8-3) provides a complete list of interfaces provided to other Functional Clusters

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» Raw Data Stream

«use» «use» «use» «use»

Registry «aapFunctionalClust...

**Figure 5.1: Interfaces required by Raw Data Stream from other Functional Clusters**

Figure [5.1](#page-8-4) shows interfaces required by Raw Data Stream from other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-9-0) [5.2](#page-9-0) provides a complete list of required interfaces from other Functional Clusters within the AUTOSAR Adaptive

9 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

<span id="page-9-0"></span>*Functional Cluster Interface Purpose*

Cryptography CryptoStack This interface may be used to establish encrypted

Log and Trace Logger Raw Data Stream uses this interface to log standardized

**Table 5.2: Interfaces required from other Functional Clusters**

10 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

connections.

messages.

[\[SWS\\_RDS\\_11295\]](#page-26-1) [\[SWS\\_RDS\\_11296\]](#page-26-2) [\[SWS\\_RDS\\_11297\]](#page-26-3) [\[SWS\\_RDS\\_11298\]](#page-25-0)

[\[SWS\\_RDS\\_11297\]](#page-26-3) [\[SWS\\_RDS\\_11299\]](#page-25-1)

[\[SWS\\_RDS\\_11291\]](#page-24-1) [\[SWS\\_RDS\\_11292\]](#page-24-0) [\[SWS\\_RDS\\_11293\]](#page-25-2) [\[SWS\\_RDS\\_11294\]](#page-26-0) [\[SWS\\_RDS\\_11295\]](#page-26-1) [\[SWS\\_RDS\\_11296\]](#page-26-2) [\[SWS\\_RDS\\_11297\]](#page-26-3) [\[SWS\\_RDS\\_11298\]](#page-25-0) [\[SWS\\_RDS\\_11299\]](#page-25-1) [\[SWS\\_RDS\\_12367\]](#page-23-1)

[\[SWS\\_RDS\\_11296\]](#page-26-2) [\[SWS\\_RDS\\_11298\]](#page-25-0)

[\[SWS\\_RDS\\_10482\]](#page-27-2) [\[SWS\\_RDS\\_10483\]](#page-28-0) [\[SWS\\_RDS\\_11303\]](#page-28-1) [\[SWS\\_RDS\\_11304\]](#page-28-2) [\[SWS\\_RDS\\_11305\]](#page-29-1) [\[SWS\\_RDS\\_11306\]](#page-29-2) [\[SWS\\_RDS\\_11312\]](#page-34-2) [\[SWS\\_RDS\\_11313\]](#page-35-0) [\[SWS\\_RDS\\_11314\]](#page-35-1) [\[SWS\\_RDS\\_11315\]](#page-36-0) [\[SWS\\_RDS\\_11316\]](#page-36-1) [\[SWS\\_RDS\\_11317\]](#page-36-2)

[\[SWS\\_RDS\\_11303\]](#page-28-1) [\[SWS\\_RDS\\_11304\]](#page-28-2) [\[SWS\\_RDS\\_11305\]](#page-29-1) [\[SWS\\_RDS\\_11306\]](#page-29-2) [\[SWS\\_RDS\\_11316\]](#page-36-1) [\[SWS\\_RDS\\_11317\]](#page-36-2)

[\[SWS\\_RDS\\_10488\]](#page-22-5) [\[SWS\\_RDS\\_10490\]](#page-22-6)

[\[SWS\\_RDS\\_11299\]](#page-25-1)

[\[SWS\\_RDS\\_12367\]](#page-23-1)

[\[SWS\\_RDS\\_12367\]](#page-23-1)

[\[SWS\\_RDS\\_99025\]](#page-23-2)

[\[SWS\\_RDS\\_11299\]](#page-25-1)

[\[SWS\\_RDS\\_11294\]](#page-26-0)

[\[SWS\\_RDS\\_10489\]](#page-22-7)

<span id="page-10-0"></span>**6 Requirements Tracing**

requirement is not fulfilled by this document.

<span id="page-10-3"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

<span id="page-10-10"></span>**[RS\_AP\_00145]** Availability of special member functions.

<span id="page-10-9"></span>**[RS\_AP\_00146]** Classes whose construction requires

<span id="page-10-11"></span>**[RS\_AP\_00147]** Classes that are created with an

<span id="page-10-1"></span>**[RS\_CM\_00001]** The Communication Management

<span id="page-10-2"></span>**[RS\_CM\_00002]** The service header files shall define

service.

**Requirement Description Satisfied by**

represent a rich and modern programming environment.

interaction by the ARA framework.

InstanceSpecifier as an argument are not copyable, but at most movable.

shall provide a standardized header file structure for each service.

the namespace for the respective

5

11 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The following tables reference the requirements specified in the Requirements on Communication Management document [\[3\]](#page-6-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this

<span id="page-10-6"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_RDS\\_11292\]](#page-24-0) [\[SWS\\_RDS\\_11294\]](#page-26-0)

<span id="page-10-7"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_RDS\\_11292\]](#page-24-0) [\[SWS\\_RDS\\_11296\]](#page-26-2)

<span id="page-10-4"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_RDS\\_11291\]](#page-24-1) [\[SWS\\_RDS\\_11293\]](#page-25-2)

<span id="page-10-5"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_RDS\\_11291\]](#page-24-1) [\[SWS\\_RDS\\_11293\]](#page-25-2)

<span id="page-10-8"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_RDS\\_11292\]](#page-24-0) [\[SWS\\_RDS\\_11295\]](#page-26-1)

[\[SWS\\_RDS\\_10476\]](#page-16-1) [\[SWS\\_RDS\\_10477\]](#page-18-0) [\[SWS\\_RDS\\_10478\]](#page-18-1) [\[SWS\\_RDS\\_10479\]](#page-19-2) [\[SWS\\_RDS\\_10480\]](#page-19-3) [\[SWS\\_RDS\\_10481\]](#page-27-3) [\[SWS\\_RDS\\_10482\]](#page-27-2) [\[SWS\\_RDS\\_10483\]](#page-28-0) [\[SWS\\_RDS\\_10484\]](#page-29-3) [\[SWS\\_RDS\\_10485\]](#page-31-2) [\[SWS\\_RDS\\_10486\]](#page-31-3) [\[SWS\\_RDS\\_10487\]](#page-33-1) [\[SWS\\_RDS\\_10508\]](#page-18-2) [\[SWS\\_RDS\\_11300\]](#page-22-8) [\[SWS\\_RDS\\_11301\]](#page-23-3) [\[SWS\\_RDS\\_11302\]](#page-23-4) [\[SWS\\_RDS\\_11303\]](#page-28-1) [\[SWS\\_RDS\\_11304\]](#page-28-2) [\[SWS\\_RDS\\_11305\]](#page-29-1) [\[SWS\\_RDS\\_11306\]](#page-29-2) [\[SWS\\_RDS\\_11307\]](#page-30-0) [\[SWS\\_RDS\\_11309\]](#page-32-0) [\[SWS\\_RDS\\_11310\]](#page-33-2) [\[SWS\\_RDS\\_11311\]](#page-34-3) [\[SWS\\_RDS\\_11312\]](#page-34-2) [\[SWS\\_RDS\\_11313\]](#page-35-0) [\[SWS\\_RDS\\_11314\]](#page-35-1) [\[SWS\\_RDS\\_11315\]](#page-36-0) [\[SWS\\_RDS\\_11316\]](#page-36-1) [\[SWS\\_RDS\\_11317\]](#page-36-2) [\[SWS\\_RDS\\_11318\]](#page-37-1) [\[SWS\\_RDS\\_11319\]](#page-37-2) [\[SWS\\_RDS\\_11320\]](#page-38-2) [\[SWS\\_RDS\\_11322\]](#page-38-3) [\[SWS\\_RDS\\_11323\]](#page-39-1) [\[SWS\\_RDS\\_11324\]](#page-39-2) [\[SWS\\_RDS\\_11325\]](#page-40-0) [\[SWS\\_RDS\\_90216\]](#page-18-3) [\[SWS\\_RDS\\_90217\]](#page-18-4) [\[SWS\\_RDS\\_99004\]](#page-16-2)

[\[SWS\\_RDS\\_99006\]](#page-19-4)

[\[SWS\\_RDS\\_10476\]](#page-16-1) [\[SWS\\_RDS\\_10477\]](#page-18-0) [\[SWS\\_RDS\\_10478\]](#page-18-1) [\[SWS\\_RDS\\_10479\]](#page-19-2) [\[SWS\\_RDS\\_10480\]](#page-19-3) [\[SWS\\_RDS\\_10481\]](#page-27-3) [\[SWS\\_RDS\\_10482\]](#page-27-2) [\[SWS\\_RDS\\_10483\]](#page-28-0) [\[SWS\\_RDS\\_10484\]](#page-29-3) [\[SWS\\_RDS\\_10485\]](#page-31-2) [\[SWS\\_RDS\\_10486\]](#page-31-3) [\[SWS\\_RDS\\_10487\]](#page-33-1) [\[SWS\\_RDS\\_10508\]](#page-18-2) [\[SWS\\_RDS\\_11300\]](#page-22-8) [\[SWS\\_RDS\\_11301\]](#page-23-3) [\[SWS\\_RDS\\_11302\]](#page-23-4) [\[SWS\\_RDS\\_11303\]](#page-28-1) [\[SWS\\_RDS\\_11304\]](#page-28-2) [\[SWS\\_RDS\\_11305\]](#page-29-1) [\[SWS\\_RDS\\_11306\]](#page-29-2) [\[SWS\\_RDS\\_11307\]](#page-30-0) [\[SWS\\_RDS\\_11309\]](#page-32-0) [\[SWS\\_RDS\\_11310\]](#page-33-2) [\[SWS\\_RDS\\_11311\]](#page-34-3) [\[SWS\\_RDS\\_11312\]](#page-34-2) [\[SWS\\_RDS\\_11313\]](#page-35-0) [\[SWS\\_RDS\\_11314\]](#page-35-1) [\[SWS\\_RDS\\_11315\]](#page-36-0) [\[SWS\\_RDS\\_11316\]](#page-36-1) [\[SWS\\_RDS\\_11317\]](#page-36-2) [\[SWS\\_RDS\\_11318\]](#page-37-1) [\[SWS\\_RDS\\_11319\]](#page-37-2) [\[SWS\\_RDS\\_11320\]](#page-38-2) [\[SWS\\_RDS\\_11322\]](#page-38-3) [\[SWS\\_RDS\\_11323\]](#page-39-1) [\[SWS\\_RDS\\_11324\]](#page-39-2) [\[SWS\\_RDS\\_11325\]](#page-40-0) [\[SWS\\_RDS\\_90216\]](#page-18-3) [\[SWS\\_RDS\\_90217\]](#page-18-4) [\[SWS\\_RDS\\_99004\]](#page-16-2) [\[SWS\\_RDS\\_99005\]](#page-18-5) [\[SWS\\_RDS\\_99006\]](#page-19-4)

[\[SWS\\_RDS\\_10476\]](#page-16-1) [\[SWS\\_RDS\\_10477\]](#page-18-0) [\[SWS\\_RDS\\_10478\]](#page-18-1) [\[SWS\\_RDS\\_10479\]](#page-19-2) [\[SWS\\_RDS\\_10480\]](#page-19-3) [\[SWS\\_RDS\\_10482\]](#page-27-2) [\[SWS\\_RDS\\_10483\]](#page-28-0) [\[SWS\\_RDS\\_10484\]](#page-29-3) [\[SWS\\_RDS\\_10485\]](#page-31-2) [\[SWS\\_RDS\\_10486\]](#page-31-3) [\[SWS\\_RDS\\_10487\]](#page-33-1) [\[SWS\\_RDS\\_10508\]](#page-18-2) [\[SWS\\_RDS\\_11300\]](#page-22-8) [\[SWS\\_RDS\\_11301\]](#page-23-3) [\[SWS\\_RDS\\_11302\]](#page-23-4) [\[SWS\\_RDS\\_11303\]](#page-28-1) [\[SWS\\_RDS\\_11304\]](#page-28-2) [\[SWS\\_RDS\\_11305\]](#page-29-1) [\[SWS\\_RDS\\_11306\]](#page-29-2) [\[SWS\\_RDS\\_11307\]](#page-30-0) [\[SWS\\_RDS\\_11309\]](#page-32-0) [\[SWS\\_RDS\\_11310\]](#page-33-2) [\[SWS\\_RDS\\_11312\]](#page-34-2) [\[SWS\\_RDS\\_11313\]](#page-35-0) [\[SWS\\_RDS\\_11314\]](#page-35-1) [\[SWS\\_RDS\\_11315\]](#page-36-0) [\[SWS\\_RDS\\_11316\]](#page-36-1) [\[SWS\\_RDS\\_11317\]](#page-36-2) [\[SWS\\_RDS\\_11318\]](#page-37-1) [\[SWS\\_RDS\\_11319\]](#page-37-2) [\[SWS\\_RDS\\_11320\]](#page-38-2) [\[SWS\\_RDS\\_11322\]](#page-38-3) [\[SWS\\_RDS\\_11323\]](#page-39-1) [\[SWS\\_RDS\\_11324\]](#page-39-2) [\[SWS\\_RDS\\_11325\]](#page-40-0) [\[SWS\\_RDS\\_90216\]](#page-18-3) [\[SWS\\_RDS\\_99004\]](#page-16-2) [\[SWS\\_RDS\\_99005\]](#page-18-5)

4

**Requirement Description Satisfied by**

shall provide an API to support reading and writing raw data streams that has no datatype information

to send and receive raw binary data streams independent of the underlying network protocol

shall provide TCP/IP Sockets as network protocol for Raw Data

5

12 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-11-0"></span>**[RS\_CM\_00410]** The Communication Management

<span id="page-11-1"></span>**[RS\_CM\_00411]** Application developers shall be able

<span id="page-11-2"></span>**[RS\_CM\_00412]** The Communication Management

Streams

[\[SWS\\_RDS\\_90211\]](#page-20-3) [\[SWS\\_RDS\\_90212\]](#page-20-4) [\[SWS\\_RDS\\_90213\]](#page-20-5) [\[SWS\\_RDS\\_90214\]](#page-20-6)

[\[SWS\\_RDS\\_90215\]](#page-21-4)

[\[SWS\\_RDS\\_90212\]](#page-20-4)

[\[SWS\\_RDS\\_90007\]](#page-19-5)

[\[SWS\\_RDS\\_90007\]](#page-19-5)

[\[SWS\\_RDS\\_90007\]](#page-19-5)

4

**Table 6.1: RequirementsTracing**

13 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**Requirement Description Satisfied by**

transmitted using secure channels

specific secure channels shall be

Foundation shall provide access

able to use AUTOSAR Resources

<span id="page-12-3"></span>**[RS\_CM\_00801]** Secure communication shall be

<span id="page-12-0"></span>**[RS\_IAM\_00006]** Access control policies shall be

<span id="page-12-2"></span>**[RS\_IAM\_00010]** Adaptive applications shall only be

<span id="page-12-1"></span>**[RS\_IAM\_00007]** The Adaptive Platform

<span id="page-12-4"></span>**[RS\_CM\_00803]** The assignment of communication to

configurable

available to the PDP

control decisions

when authorized

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 Raw Data Streaming Interface**

from clients).

The operations of the interface are synchronous. The default behavior is blocking, but a timeout handling shall be implemented to return the call with an error if the operation takes too long. The timeout values are applied as parameters to each operation. See

The configuration of the Raw Data Streams is done by specifying credentials and parameters for the socket connections that shall be used for the Raw Data Stream, using [RawDataStreamMapping](#page-47-0) and [EthernetRawDataStreamMapping](#page-44-0). The model el-

Secure communication can be achieved by applying TLS or IPSec protocols in the middleware. Also access control imposed by the IAM can be applied for Raw Data Streams. All security functions are configurable in the deployment and mapping model

All security functions (TLS, IPSec, IAM) are configurable in the deployment and mapping model of Raw Data Streaming Interface, see *TPS\_ManifestSpecification* [\[5\]](#page-6-7).

An application can use the Raw Data Streaming API both as a client (connecting to a listening Raw Data Streaming service) or server (waiting for incoming connections

<span id="page-13-2"></span>**Figure 7.1: Raw Data Stream Logical View.**

14 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Figure [7.1](#page-13-2) shows the logical view of the usage of RawDataStream instances.

the description for each operation below on how the timeout handling is applied.

ements and the parameters are described in *TPS\_ManifestSpecification* [\[5\]](#page-6-7).

of Raw Data Streaming Interface, see *TPS\_ManifestSpecification* [\[5\]](#page-6-7).

<span id="page-14-0"></span>**7.1.1 Use cases**

socket connection.

ing raw data on a socket connection.

Currently the use cases in fig [7.2](#page-15-0) are supported.

The RawDataStream interface can be used in the following set-ups:

• Client (connect to) to an external non-AUTOSAR sensor providing raw data on a

• Server (wait for a connection from) for an external non-AUTOSAR sensor provid-

• Client or Server for another AUTOSAR external RawDataStream instance.

RawDataStream socket connections can be setup for UDP or TCP, Unicast or Multicast.

15 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-15-0"></span>**Figure 7.2: The currently supported use cases for Raw Data Streams, and which artifacts**

16 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**in the Deployment model that shall be used to configure the different use cases**

<span id="page-16-0"></span>**7.2 Raw Data Streaming**

[CommConnector](#page-43-1)

[ComProps](#page-44-2)

[CommConnector](#page-43-1)

[ComProps](#page-44-2)

[unicastCredentials](#page-44-3) (UDP/TCP)

[unicastUdpCredentials](#page-44-5) (UDP only)

[castCredentials](#page-44-4) (UDP only)

For the Raw Data Stream C++ API reference, see chapter [8.](#page-22-0)

<span id="page-16-2"></span>**[SWS\_RDS\_99004]**{DRAFT} **Ethernet endpoint configuration** d

RawDataStreamClient endpoint and credentials configuration elements:

RawDataStreamServer endpoint and credentials configuration elements:

<span id="page-16-1"></span>**[SWS\_RDS\_10476] Defining a RawDataStream** dTo open a RawDataStream connection a RawDataStream instance is created. The constructor creates the necessary socket data structures for RawDataStream Communication, using the artifacts specified in the mapped [EthernetRawDataStreamClientMapping](#page-43-0) and [EthernetRaw-](#page-45-0)[DataStreamServerMapping](#page-45-0).c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

Ethernet socket connections are statically configured in the Deployment model as part of the Service Instance Manifest, and used throughout the connected session for the RawDataStreams communication. The following configuration elements can be specified on the Deployment model of each RawDataStreamClient or RawDataStream-Server instance, identified through the InstanceSpecifier provided to the constructor.

• Local Network Endpoint: [EthernetRawDataStreamClientMapping](#page-43-0).[local-](#page-43-1)

• Local UdpPort: [EthernetRawDataStreamClientMapping](#page-43-0).[localUdpPort](#page-43-2)

• Local TcpPort: [EthernetRawDataStreamClientMapping](#page-43-0).[localTcpPort](#page-43-3)

• Socket Options: [EthernetRawDataStreamClientMapping](#page-43-0).[socketOption](#page-44-1)

• (D)TLS properties: [EthernetRawDataStreamClientMapping](#page-43-0).[tlsSecure-](#page-44-2)

• Remote Unicast Credentials: [EthernetRawDataStreamClientMapping](#page-43-0)[.](#page-44-3)

• Multicast Credentials: [EthernetRawDataStreamClientMapping](#page-43-0).[multi-](#page-44-4)

• Local Network Endpoint: [EthernetRawDataStreamServerMapping](#page-45-0).[local-](#page-43-1)

• Local UdpPort: [EthernetRawDataStreamServerMapping](#page-45-0).[localUdpPort](#page-43-2)

• Local TcpPort: [EthernetRawDataStreamServerMapping](#page-45-0).[localTcpPort](#page-43-3)

• Socket Options: [EthernetRawDataStreamServerMapping](#page-45-0).[socketOption](#page-44-1)

• (D)TLS properties: [EthernetRawDataStreamServerMapping](#page-45-0).[tlsSecure-](#page-44-2)

• Remote Unicast Credentials: [EthernetRawDataStreamServerMapping](#page-45-0)[.](#page-44-5)

17 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

• Multicast Credentials: [EthernetRawDataStreamServerMapping](#page-45-0).[multi-](#page-44-6)

• Remote server credentials for unicast communication must always be defined for the client. The Unicast remote server credentials are configured in [Raw-](#page-46-0)[DataStreamEthernetTcpUdpCredentials](#page-46-0) aggregated by the [Etherne-](#page-43-0)

• A [tcpPort](#page-46-1) and [udpPort](#page-42-1) shall not be defined in the same [RawDataS-](#page-46-0)

• If a TcpPort is defined in the [EthernetRawDataStreamClientMapping](#page-43-0).[uni](#page-44-3)[castCredentials](#page-44-3), these credentials are used for Connect() calls to establish

• This unicast connection shall always be used for WriteData() calls to send data

• If Multicast Credentials are defined for the client, the RawDataStream shall bind and join the multicast address and [udpPort](#page-42-1) given in the MulticastCredentials. The MulticastCredentials is configured in [RawDataStreamEthernetUdpCre](#page-46-2)[dentials](#page-46-2) aggregated by the [EthernetRawDataStreamClientMapping](#page-43-0). This multicast socket connection shall be read from when ReadData() is called.

• If no MulticastCredentials are defined for the client, the Unicast Remote Creden-

• If Multicast Credentials is defined for the server, a multicast connection shall be created using the Multicast Credentials which are configured in [RawDataS](#page-46-2)[treamEthernetUdpCredentials](#page-46-2) aggregated by the [EthernetRawDataS](#page-45-0)[treamServerMapping](#page-45-0) in the role [multicastCredentials](#page-44-6). Then the data is

• If Remote Unicast Credentials are defined for the server, a unicast socket shall be created using the Unicast Credentials which are configured in [RawDataS](#page-46-2)[treamEthernetUdpCredentials](#page-46-2) aggregated by the [EthernetRawDataS](#page-45-0)[treamServerMapping](#page-45-0) in the role [unicastUdpCredentials](#page-44-5). Then the data

• The local credentials defined in [EthernetCommunicationConnector](#page-42-2) shall always be used to create a unicast socket and read data from a client when Read-Data() is called on the server side. If no local credentials are defined, reading of data from the server cannot be performed, and an error kStreamNotConnected

• If a [localTcpPort](#page-43-3) is defined in [EthernetRawDataStreamServerMapping](#page-45-0), the credentials defined in [EthernetCommunicationConnector](#page-42-2) are used to create, bind, and listen to the socket used for TCP communication when the

18 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[tRawDataStreamClientMapping](#page-43-0) in the role [unicastCredentials](#page-44-3).

[castCredentials](#page-44-6) (UDP only)

the connection to the server.

will be returned.

to the server (for both UDP and TCP).

tials shall also be used for ReadData() calls.

For the RawDataStreamServers the following shall apply:

sent on this multicast socket when WriteData() is called.

is sent on this unicast socket when WriteData() is called.

For the RawDataStreamClients the following shall apply:

[treamEthernetTcpUdpCredentials](#page-46-0) element.

constructor of RawDataStream is called. Then the server accepts incoming con-

<span id="page-18-3"></span>**[SWS\_RDS\_90216]**{DRAFT} **Socket Options configuration** dFor both RawDataStreamClients and RawDataStreamServers a list of socket options can be defined in the attribute [socketOption](#page-44-1) to be applied to the sockets created for unicast or multicast communication. The options shall be specified as a list of strings. The accepted values are platform specific and shall be documented by the vendor.c*[\(RS\\_CM\\_00410,](#page-11-0)*

An example of [socketOption](#page-44-1) definition is to provide a series of "option", "value" pairs for POSIX socket level options, e.g.: ["SO\_KEEPALIVE", "1", SO\_RCVBUF","1024"]

<span id="page-18-4"></span>**[SWS\_RDS\_90217]**{DRAFT} **TLS properties configuration** dFor both RawDataStreamClients and RawDataStreamServers (D)TLS properties can be defined in the attributes [tlsSecureComProps](#page-44-2) to configure usage of TLS to create secure UDP and TCP channels for the RawDataStreams according to the Transport Layer Security pro-

Note: Usage of (D)TLS is restricted to 1:1 socket connections (use case 1 and 2 of

The functionality of a RawDataStream for Client communication is realized in these four operations: Connect, Shutdown, ReadData and WriteData. A RawDataStream for Server Communication is realized in these four operations: WaitForConnection,

<span id="page-18-0"></span>**[SWS\_RDS\_10477] Connect stream link** dEach invocation of the Connect operation for a TCP socket connection shall establish a communication link with a remote server that is listening for socket connections, The socket created in the RawDataStream instance shall be used for the connection. For UDP socket connections Connect shall

<span id="page-18-5"></span>**[SWS\_RDS\_99005]**{DRAFT} **Wait for incoming connections** dEach invocation of the WaitForConnection operation shall wait for and accept incoming requests for establishment of a TCP communication link with a connecting remote client. The socket created and prepared in the RawDataStream instance shall be used for the connection. For UDP socket connections WaitForConnection shall do nothing.c*[\(RS\\_CM\\_00411,](#page-11-1) [RS\\_-](#page-11-2)*

<span id="page-18-1"></span>**[SWS\_RDS\_10478] Shutdown stream link** dEach invocation of the Shutdown operation shall destroy the communication link for the stream.c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_-](#page-11-1)*

<span id="page-18-2"></span>**[SWS\_RDS\_10508] Destructor behavior when Shutdown stream link** dIf the destructor is executed on an instance on which no Shutdown operation has been performed, the destructor shall perform Shutdown internally before the object is de-

19 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

nection requests when WaitForConnection() is called.

tocol. See [\[SWS\\_RDS\\_90211\]](#page-20-3)c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411\)](#page-11-1)*

do nothing.c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

stroyed.c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*[RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

Shutdown, ReadData and WriteData.

figure [Figure](#page-15-0) [7.2\)](#page-15-0).

*[CM\\_00412\)](#page-11-2)*

*[00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

<span id="page-19-2"></span>**[SWS\_RDS\_10479] Read data from stream** dEach invocation of the ReadData operation shall request to read a number of bytes from the stream. The read data shall be moved to a buffer returned as result from the function, together with the actual number

<span id="page-19-3"></span>**[SWS\_RDS\_10480] Write data to stream** dEach invocation of the WriteData operation shall request to write a number of bytes to the stream and send it out on the socket connection. The actual number of bytes transferred shall be returned. It shall be possible to apply a timeout value for the operation. The operation shall write the data to the socket or internal buffer, and then return with the number of bytes written. For efficiency, the Write operation does not wait until data is actually sent on the bus, but the TCP data flow handling shall make sure that data is transmitted and received in the correct order. For UDP connections the order cannot be guaranteed.c*[\(RS\\_CM\\_00410,](#page-11-0)*

<span id="page-19-4"></span>**[SWS\_RDS\_99006]**{DRAFT}**Timeout handling** dFor all Connect, WaitForConnection, Read and Write RawDataStream operations a timeout value can be specified via a parameter in runtime. If no timeout parameter is given the operation shall block. If a timeout value is specified, and the operation does not finish within the specified time, an error code RawErrc::kCommunicationTimeout shall be returned and the technical state of the RawDataStream connection shall be restored to the same as

<span id="page-19-5"></span>**[SWS\_RDS\_90007] Restrictions on using RawDataStreams** dIf a [Process](#page-46-3) calls

• the Connect() method of the RawDataStreamClient class (see

• the WaitForConnection() method of the RawDataStreamServer class (see

but there exists no [EthernetRawDataStreamGrant](#page-43-4) that references the used [Eth](#page-44-0)[ernetRawDataStreamMapping](#page-44-0) in the role [ethernetRawDataStreamMapping](#page-43-5) which references the requesting [Process](#page-46-3) in the role [process](#page-47-1), then the methods shall

20 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

return RawErrc::kGrantEnforcementError in the Result of the method.

c*[\(RS\\_IAM\\_00006,](#page-12-0) [RS\\_IAM\\_00007,](#page-12-1) [RS\\_IAM\\_00010\)](#page-12-2)*

of bytes transferred.c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

before the call was made.c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411\)](#page-11-1)*

*[RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

<span id="page-19-1"></span>**7.3.1 Access Control via IAM**

[\[SWS\\_RDS\\_10484\]](#page-29-3))

[\[SWS\\_RDS\\_11318\]](#page-37-1))

<span id="page-19-0"></span>**7.3 Security**

or

<span id="page-20-0"></span>**7.3.2 Secure Communication**

• TLS 1.2 (see [RFC5246])

• DTLS 1.2 (see [RFC6347])

• IPSec

[ping](#page-44-0).c*[\(RS\\_CM\\_00801\)](#page-12-3)*

[RFC5487])

c*[\(RS\\_CM\\_00801\)](#page-12-3)*

security protocols are currently supported:

Raw Data Strem communication can be transported via TCP and UDP. Therefore different security mechanisms is available to secure the communication. The following

<span id="page-20-3"></span>**[SWS\_RDS\_90211] Secure UDP and TCP channel creation for TLS and DTLS** dThe Raw Data Stream software shall create secure UDP and TCP channels according to the input for all [TlsSecureComProps](#page-47-2) as part of the [EthernetRawDataStreamMap-](#page-44-0)

<span id="page-20-4"></span>**[SWS\_RDS\_90212] Using secure TLS, DTLS channels** dAll communication triggered by a RawDataStream shall be sent via the respective secure channel according to the input. The appropriate secure channel is defined in the [TlsSecureComProps](#page-47-2) as part of the [EthernetRawDataStreamMapping](#page-44-0) that is mapped to an [EthernetCommu-](#page-42-2)

A (D)TLS secure channel may provide authenticity, integrity and confidentiality which

• TLS\_PSK\_WITH\_NULL\_SHA256 for authentic communication (see [RFC5487])

• TLS\_PSK\_WITH\_AES\_128\_GCM\_SHA256 for confidential communication (see

• a [TlsSecureComProps](#page-47-2) instance is part of a [EthernetRawDataStreamMap](#page-44-0)[ping](#page-44-0) and is configured for transmission over "tcp" by assigning a [localTcpPort](#page-43-3)

<span id="page-20-5"></span>**[SWS\_RDS\_90213] TLS secure channel for raw data streams using reliable trans-**

<span id="page-20-6"></span>**[SWS\_RDS\_90214] DTLS secure channel for methods using unreliable transport**

21 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The TLS and DTLS implementation should support the following cipher suites:

<span id="page-20-1"></span>**7.3.2.1 Creation and use of secure channels for Raw Data Streaming**

[nicationConnector](#page-42-2).c*[\(RS\\_CM\\_00801,](#page-12-3) [RS\\_CM\\_00803\)](#page-12-4)*

**port** dA TLS secure channel shall be created and used if

in the [EthernetRawDataStreamMapping](#page-44-0)

dA DTLS secure channel shall be created and used if:

<span id="page-20-2"></span>**7.3.2.2 (D)TLS for Raw Data Streaming**

may be used with raw data streaming.

• a [TlsSecureComProps](#page-47-2) instance is part of a [EthernetRawDataStreamMap](#page-44-0)[ping](#page-44-0) and is configured for transmission over "udp" by assigning a [localUdp-](#page-43-2)

<span id="page-21-4"></span>**[SWS\_RDS\_90215] IPsec secure channel between communication nodes and Transport of Raw Data Stream communication over an IPsec security association** dAn IPsec secure channel shall be created and used according to the requirements and constraints specified in [SWS\_CM\_90117] and [SWS\_CM\_90118], (see [\[6,](#page-6-8) SWS Communication Management]), by applying the [EthernetRawDataStreamMapping](#page-44-0) to map to the [EthernetCommunicationConnector](#page-42-2) that in turn references a [Net-](#page-45-1)

No special startup handling is needed for the RAW Data Stream functional cluster (e.g.

No special shutdown handling is needed for the RAW Data Stream functional cluster.

22 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[Port](#page-43-2) in the [EthernetRawDataStreamMapping](#page-44-0)

[workEndpoint](#page-45-1) that contains an [IPSecConfig](#page-45-2).c*[\(RS\\_CM\\_00801\)](#page-12-3)*

Safety protection like E2E has to be applied on application level.

<span id="page-21-1"></span>**7.5 Functional cluster lifecycle**

no state is maintained across power cycles).

c*[\(RS\\_CM\\_00801\)](#page-12-3)*

<span id="page-21-0"></span>**7.4 Safety**

<span id="page-21-2"></span>**7.5.1 Startup**

<span id="page-21-3"></span>**7.5.2 Shutdown**

<span id="page-22-0"></span>**8 API specification**

<span id="page-22-1"></span>**8.1 C++ language binding**

<span id="page-22-2"></span>**8.1.1 Raw Data Stream header file**

ara::rds API for Raw Data Streams.

<sup>1</sup> namespace ara { <sup>2</sup> namespace rds {

<sup>4</sup> } // namespace rds <sup>5</sup> } // namespace ara

<span id="page-22-3"></span>**8.2 API Data Types**

*Kind:* struct

<span id="page-22-4"></span>**8.2.1 Raw Data Stream Data Types**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Syntax:* struct ReadDataResult {...};

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Description:* The ReadDataResult struct used as return value from ReadData().

*Forwarding header file:* #include "ara/rds/rds\_fwd.h"

<span id="page-22-9"></span>*Scope:* namespace ara::rds *Symbol:* ReadDataResult

<sup>3</sup> ...

c*[\(RS\\_CM\\_00002\)](#page-10-2)*

raw\_data\_stream.h.c*[\(RS\\_CM\\_00001\)](#page-10-1)*

The *Raw data stream header file* includes the data type definitions specific for the

<span id="page-22-5"></span>**[SWS\_RDS\_10488] Raw data stream header file existence** dThe communication management shall provide a *Raw data stream header file* by using the file name

<span id="page-22-7"></span>**[SWS\_RDS\_10489] Raw data stream header file namespace** dThe C++ namespace for the data type definitions included by the *Raw data stream header file* shall be:

<span id="page-22-6"></span>**[SWS\_RDS\_10490] Data Type declarations in Raw data stream header file** dThe *Raw data stream header file* shall include the class definitions according to [\[SWS\\_RDS\\_10481\]](#page-27-3), [\[SWS\\_RDS\\_10482\]](#page-27-2), [\[SWS\\_RDS\\_10483\]](#page-28-0), [\[SWS\\_RDS\\_10484\]](#page-29-3), [\[SWS\\_RDS\\_10485\]](#page-31-2), [\[SWS\\_RDS\\_10486\]](#page-31-3) and [\[SWS\\_RDS\\_10487\]](#page-33-1).c*[\(RS\\_CM\\_00001\)](#page-10-1)*

<span id="page-22-8"></span>**[SWS\_RDS\_11300]**{DRAFT} **Definition of API class ara::rds::ReadDataResult** d

23 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-23-3"></span>**[SWS\_RDS\_11301]**{DRAFT} **Definition of API variable ara::rds::ReadDataRe-**

<span id="page-23-4"></span>**[SWS\_RDS\_11302]**{DRAFT} **Definition of API variable ara::rds::ReadDataRe-**

<span id="page-23-2"></span>**[SWS\_RDS\_99025]**{DRAFT} **Raw errors domain** dError domain to describe ara::core errors related to the RawDataStreamInterface ara::rds::RawError-Domain shall be defined. It shall have the shortname Raw and the identifier

**sult::data** d

*Kind:* variable

*Symbol:* data

**sult::numberOfBytes** d

*Kind:* variable

*Symbol:* numberOfBytes *Type:* std::size\_t

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [struct ara::rds::ReadDataResult](#page-22-9)

*Description:* std::unique pointer to the read data.

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [struct ara::rds::ReadDataResult](#page-22-9)

*Syntax:* std::size\_t numberOfBytes;

<span id="page-23-0"></span>**8.2.2 Raw Data Stream Error Types**

0x8000'0000'0000'1280.c*[\(RS\\_AP\\_00130\)](#page-10-3)*

*Forwarding header file:* #include "ara/rds/rds\_fwd.h"

*Scope:* namespace ara::rds

*Header file:* #include "ara/rds/raw\_error\_domain.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

1

<span id="page-23-5"></span>kStreamNotConnected=

kCommunication Timeout= 2

*Kind:* enumeration

*Symbol:* RawErrc

*Description:* The actual number of bytes read from the stream.

<span id="page-23-1"></span>**[SWS\_RDS\_12367] Definition of API enum ara::rds::RawErrc** d

*Syntax:* enum class RawErrc : ara::core::ErrorDomain::CodeType {...};

*Values:* Trying to use a raw data stream without an established connection.

5

24 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

The operation was not successful and timed out.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Type:* std::unique\_ptr< ara::core::Byte[]> *Syntax:* std::unique\_ptr<ara::core::Byte[]> data;

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

4

kStreamAlready Connected= 5

Peer= 6

Failed= 10

<span id="page-24-2"></span>Error= 11

c*[\(RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00122,](#page-10-4) [RS\\_AP\\_00127\)](#page-10-5)*

*Header file:* #include "ara/rds/raw\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00122,](#page-10-4) [RS\\_AP\\_00127\)](#page-10-5)*

*Header file:* #include "ara/rds/raw\_error\_domain.h"

*Symbol:* RawException(ara::core::ErrorCode errorCode)

*Parameters (in):* errorCode The error code.

*Description:* Constructs a new RawException object containing an error code.

c*[\(RS\\_AP\\_00120,](#page-10-6) [RS\\_AP\\_00121,](#page-10-7) [RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00132\)](#page-10-8)*

*Scope:* [class ara::rds::RawException](#page-24-2)

*Forwarding header file:* #include "ara/rds/rds\_fwd.h"

*Scope:* namespace ara::rds *Symbol:* RawException *Base class:* ara::core::Exception

*Kind:* class

**tion::RawException** d

*Kind:* function

*Exception Safety:* noexcept

kConnectionClosedBy

kConnectionCreation

kGrantEnforcement

*Description:* The RawErrc enumeration defines the error codes for the RawErrorDomain.

*Syntax:* class RawException : public ara::core::Exception {...}; *Description:* Defines a class for exceptions to be thrown by the Raw Data Streams.

<span id="page-24-1"></span>**[SWS\_RDS\_11291]**{DRAFT} **Definition of API class ara::rds::RawException** d

<span id="page-24-0"></span>**[SWS\_RDS\_11292]**{DRAFT} **Definition of API function ara::rds::RawExcep-**

*Syntax:* explicit RawException (ara::core::ErrorCode errorCode) noexcept;

25 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

connection request.

ECONNABORTED).

kConnectionRefused= 3 The target address was not listening for connections or refused the

The specified connection is already connected.

Network error. The established connection has been shut down

Permission to create a connection is denied. (POSIX EACCES)

Request was refused by Grant enforcement layer.

kAddressNotAvailable= 4 The specified address is not available from the local machine.

during writing (POSIX EPIPE). kPeerUnreachable= 7 Network error. The peer is unreachable (POSIX ENETUNREACH). kConnectionAborted= 8 Network error. The incoming connection was aborted (POSIX

kInterruptedBySignal= 9 System error. Operation interrupted by system (POSIX EINTR).

<span id="page-25-0"></span>**[SWS\_RDS\_11298]**{DRAFT} **Definition of API function ara::rds::GetRawErrorDo-**

*Syntax:* constexpr ara::core::ErrorDomain & GetRawErrorDomain () noexcept;

<span id="page-25-1"></span>**[SWS\_RDS\_11299]**{DRAFT} **Definition of API function ara::rds::MakeErrorCode** d

data Vendor defined data associated with the error.

<span id="page-25-2"></span>**[SWS\_RDS\_11293]**{DRAFT} **Definition of API class ara::rds::RawErrorDomain** d

*Syntax:* class RawErrorDomain final : public ara::core::ErrorDomain {...};

26 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Symbol:* MakeErrorCode(ara::rds::RawErrc code, ara::core::ErrorDomain::SupportDataType data) *Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(ara::rds::RawErrc](#page-23-5) code, ara::core::ErrorDomain::SupportDataType data) noexcept;

*Return value:* ara::core::ErrorDomain & A reference to the global RawErrorDomain object.

*Description:* Returns a reference to the global RawErrorDomain object.

**main** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* class

*Scope:* namespace ara::rds

*Scope:* namespace ara::rds *Symbol:* GetRawErrorDomain()

*Header file:* #include "ara/rds/raw\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-10-6) [RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00132\)](#page-10-8)*

*Header file:* #include "ara/rds/raw\_error\_domain.h"

*Description:* Creates an instance of ErrorCode.

*Header file:* #include "ara/rds/raw\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00122,](#page-10-4) [RS\\_AP\\_00127\)](#page-10-5)*

*Forwarding header file:* #include "ara/rds/rds\_fwd.h"

<span id="page-25-3"></span>*Scope:* namespace ara::rds *Symbol:* RawErrorDomain *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'1280

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

c*[\(RS\\_AP\\_00120,](#page-10-6) [RS\\_AP\\_00121,](#page-10-7) [RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00132\)](#page-10-8)*

*Description:* Defines a class representing the Raw Data Streams error domain.

<span id="page-26-0"></span>**[SWS\_RDS\_11294]**{DRAFT} **Definition of API function ara::rds::RawErrorDo-**

<span id="page-26-1"></span>**[SWS\_RDS\_11295]**{DRAFT} **Definition of API function ara::rds::RawErrorDo-**

<span id="page-26-2"></span>**[SWS\_RDS\_11296]**{DRAFT} **Definition of API function ara::rds::RawErrorDo-**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-26-3"></span>**[SWS\_RDS\_11297]**{DRAFT} **Definition of API function ara::rds::RawErrorDo-**

5

27 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Return value:* const char \* The message associated with the error code.

c*[\(RS\\_AP\\_00120,](#page-10-6) [RS\\_AP\\_00121,](#page-10-7) [RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00132\)](#page-10-8)*

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

**main::RawErrorDomain** d

*Kind:* function

*Kind:* function

*Symbol:* Name()

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

**main::ThrowAsException** d

*Kind:* function

**main::Message** d

**main::Name** d

*Symbol:* RawErrorDomain()

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-25-3)

*Syntax:* RawErrorDomain ()=delete;

c*[\(RS\\_AP\\_00120,](#page-10-6) [RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00146\)](#page-10-9)*

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-25-3)

*Return value:* const char \* "Raw".

c*[\(RS\\_AP\\_00120,](#page-10-6) [RS\\_AP\\_00130,](#page-10-3) [RS\\_AP\\_00132\)](#page-10-8)*

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-25-3) *Symbol:* Message(CodeType errorCode)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with errorCode.

*Header file:* #include "ara/rds/raw\_error\_domain.h" *Scope:* [class ara::rds::RawErrorDomain](#page-25-3)

*Description:* Constructs a new RawErrorDomain object - Not allowed.

*Syntax:* const char \* Name () const noexcept override;

*Description:* Returns a string constant associated with RawErrorDomain.

4 *Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of RawException from errorCode and throws it as a C++ exception.

For the functional description of the Raw Data Stream API, see chapter [7.2.](#page-16-0)

<span id="page-27-3"></span>**[SWS\_RDS\_10481] Definition of API class ara::rds::RawDataStreamClient** d

*Description:* This class defines a RawDataStreamClient object for reading and writing binary data streams

<span id="page-27-2"></span>**[SWS\_RDS\_10482] Definition of API function ara::rds::RawDataStream**

ara::core::InstanceSpecifier &instance) noexcept;

error.

5

28 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

ara::core::Result<RawDataStreamClient> The RawDataStream Client object if succesful, otherwise an error code indicating the

Permission to create a connection is denied. (POSIX EACCES)

noexcept(false) override;

*Parameters (in):* errorCode The error to throw.

c*[\(RS\\_AP\\_00120,](#page-10-6) [RS\\_AP\\_00121,](#page-10-7) [RS\\_AP\\_00130\)](#page-10-3)*

<span id="page-27-0"></span>**8.3 RawDataStreamClient class**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Syntax:* class RawDataStreamClient final {...};

<span id="page-27-4"></span>over a network connection.

*Forwarding header file:* #include "ara/rds/rds\_fwd.h"

*Scope:* namespace ara::rds *Symbol:* RawDataStreamClient

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411\)](#page-11-1)*

<span id="page-27-1"></span>**8.3.1 Special member functions**

*Return value:* ara::core::Result< Raw

*Errors:* ara::rds::RawErrc::k

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

*Symbol:* Create(const ara::core::InstanceSpecifier &instance)

DataStreamClient >

ConnectionCreation

Failed

*Syntax:* ara::core::Result< [RawDataStreamClient](#page-27-4) > Create (const

*Parameters (in):* instance The instance specifier for the instance.

**Client::Create** d

*Kind:* function

*Exception Safety:* noexcept

*Return value:* None

*Kind:* class

*Exception Safety:* noexcept(false)

The specified address is not available from the local machine.

4

<span id="page-28-0"></span>**[SWS\_RDS\_10483] Definition of API function ara::rds::RawDataStream**

*Description:* Destructor of the RawDataStreamClient that deletes the RawDataStreamClient instance.

<span id="page-28-1"></span>**[SWS\_RDS\_11303]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145,](#page-10-10) [RS\\_AP\\_00147\)](#page-10-11)*

<span id="page-28-2"></span>**[SWS\_RDS\_11304]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

5

29 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

before destroying the RawDataStreamClient object.

*Syntax:* RawDataStreamClient (const RawDataStreamClient &)=delete;

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145\)](#page-10-10)*

If Remote Unicast Credentials (TCP or UDP) are defined for the client, the constructor shall create an endpoint for the communication, and store the handle in the created RawDataStream Client object, to be used in the Read- and Write-operations for the RawDataStreamClient (for

If Multicast Credentials (UDP) are defined for the client, the constructor shall create an endpoint for the communication, bind and join the multicast address and port specified in the Multicast

For 1:N use cases this endpoint shall be used when RawDataStreamsClient.ReadData() is called, otherwise (for 1:1 use cases), the unicast endpoint shall be used for reading data.

If the connection is still open, the connection is closed and shut down (calling Shutdown())

*Description:* Named exception-less constructor that takes an instance Specifier qualifying the wanted

network binding and parameters for the instance.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145\)](#page-10-10)*

ara::rds::RawErrc::k AddressNotAvailable

1:1 use cases).

Credentials.

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4) *Symbol:* operator=(const RawDataStreamClient &)

*Symbol:* RawDataStreamClient(const RawDataStreamClient &)

*Description:* Copy constructor of the RawDataStreamClient - not allowed.

*Syntax:* ~RawDataStreamClient () noexcept;

**Client::~RawDataStreamClient** d

*Symbol:* ~RawDataStreamClient()

*Kind:* function

*Exception Safety:* noexcept

**Client::RawDataStreamClient** d

*Kind:* function

**Client::operator=** d

*Kind:* function

4 *Syntax:* [RawDataStreamClient](#page-27-4) & operator= (const [RawDataStreamClient](#page-27-4) &)=delete;

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145,](#page-10-10) [RS\\_AP\\_00147\)](#page-10-11)*

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145,](#page-10-10) [RS\\_AP\\_00147\)](#page-10-11)*

*Syntax:* [RawDataStreamClient](#page-27-4) & operator= [\(RawDataStreamClient](#page-27-4) &&other) &

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145,](#page-10-10) [RS\\_AP\\_00147\)](#page-10-11)*

<span id="page-29-3"></span>**[SWS\_RDS\_10484] Definition of API function ara::rds::RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error. 5

30 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Parameters (in):* other The RawDataStreamClient object to be moved.

<span id="page-29-2"></span>**[SWS\_RDS\_11306]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* RawDataStreamClient (RawDataStreamClient &&other) noexcept; *Parameters (in):* other The RawDataStreamClient object to be moved.

<span id="page-29-1"></span>**[SWS\_RDS\_11305]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Description:* Copy assignment operator of the RawDataStreamClient - not allowed.

**Client::RawDataStreamClient** d

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4) *Symbol:* operator=(RawDataStreamClient &&other)

noexcept;

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

*Description:* Move assignment operator of the RawDataStreamClient.

*Syntax:* ara::core::Result< void > Connect () noexcept;

*Return value:* RawDataStreamClient & –

*Symbol:* RawDataStreamClient(RawDataStreamClient &&other)

*Description:* Move constructor of the RawDataStreamClient.

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

<span id="page-29-0"></span>**8.3.2 Connect function**

*Kind:* function

*Symbol:* Connect()

**Client::Connect** d

**Client::operator=** d

4

*Description:* Sets up a unicast socket connection for the RawDataStream defined by the instance, and

Note: For TLS/DTLS connection with Raw Data Streaming see also chapter [7.3.2.2.](#page-20-2)

<span id="page-30-0"></span>**[SWS\_RDS\_11307]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< void > Connect (std::chrono::milliseconds timeout)

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

5

31 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

establishes a connection to the TCP server.

The connection was refused by target.

The specified connection is already connected.

The peer is unreachable by the network.

In the case of UDP, no connection is established. Incoming and outgoing packets are restricted to the specified address. The socket endpoints and attributes are specified in the manifest which is accessed through the InstanceSpecifer provided in the constructor. If TLS security protocol is configured for the socket connection, the TLS/DTLS connection shall be initialized here.

The connection was refused by target.

The specified connection is already connected.

The peer is unreachable by the network.

The operation was interrupted by the system.

The connect operation timed out.

The specified address is not available from the local machine.

The operation was interrupted by the system.

Request was refused by Grant enforcement layer.

The specified address is not available from the local machine.

*Exception Safety:* noexcept

**Client::Connect** d

*Kind:* function

*Exception Safety:* noexcept

*Errors:*

*Errors:*

ara::rds::RawErrc::k ConnectionRefused

ara::rds::RawErrc::k AddressNotAvailable

ara::rds::RawErrc::k StreamAlready Connected

ara::rds::RawErrc::k InterruptedBySignal

ara::rds::RawErrc::k GrantEnforcementError

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4) *Symbol:* Connect(std::chrono::milliseconds timeout)

noexcept;

ara::rds::RawErrc::k ConnectionRefused

ara::rds::RawErrc::k AddressNotAvailable

ara::rds::RawErrc::k CommunicationTimeout

ara::rds::RawErrc::k StreamAlready Connected

ara::rds::RawErrc::k InterruptedBySignal

Unreachable

ara::rds::RawErrc::kPeer

*Parameters (in):* timeout Timeout value for this operation.

Unreachable

ara::rds::RawErrc::kPeer

4

<span id="page-31-2"></span>**[SWS\_RDS\_10485] Definition of API function ara::rds::RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error

*Description:* Closes the socket connection for the RawDataStream defined by the instance. Both the

connection.

<span id="page-31-3"></span>**[SWS\_RDS\_10486] Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-22-9) > ReadData (std::size\_t maxLength)

*Parameters (in):* maxLength The requested maximum number of bytes to read from the stream.

5

32 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

code indicating the error.

receiving and the sending part of the socket connection shall be shut down.

For TCP, the full-duplex connection shall be shut down disallowing further receptions and

In the case of UDP, no connection is established. Incoming and outgoing packets are restricted to the specified address. The socket endpoints and attributes are specified in the manifest which is accessed through the InstanceSpecifer provided in the constructor. If TLS security protocol is configured for the socket connection, the TLS/DTLS connection shall be initialized here.

Trying to shutdown a RawDataStream without an established

a struct of type ReadDataResult if succesful, otherwise an error

The operation was interrupted by the system.

*Description:* Sets up a unicast socket connection for the RawDataStream defined by the instance, and

establishes a connection to the TCP server.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

*Syntax:* ara::core::Result< void > Shutdown () noexcept;

transmissions, before closing the socket.

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k InterruptedBySignal

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4) *Symbol:* ReadData(std::size\_t maxLength)

noexcept;

DataResult >

*Return value:* ara::core::Result< Read

<span id="page-31-0"></span>**8.3.3 Shutdown function**

*Kind:* function

*Symbol:* Shutdown()

*Exception Safety:* noexcept

<span id="page-31-1"></span>**8.3.4 ReadData function**

*Kind:* function

**Client::ReadData** d

*Errors:*

**Client::Shutdown** d

4

The operation was interrupted by the system.

a struct of type ReadDataResult if successful, otherwise an error

Trying to read from a stream without an established connection.

No data was read until the timeout expired.

The operation was interrupted by the system.

If Multicast Credentials are defined for the client, the data shall be read from the multicast socket created in the constructor (for 1:N use cases), otherwise the data shall be read from the unicast TCP socket connection set up in Connect() (for 1:1 TCP unicast use case), or the unicast UDP

For efficiency, the zero-copy semantics of std::unique\_ptr is used, which means that the ownership of the allocated memory of the read data is transferred to the application in the Read

If Multicast Credentials are defined for the client, the data shall be read from the multicast socket created in the constructor (for 1:N use cases), otherwise the data shall be read from the unicast TCP socket connection set up in Connect() (for 1:1 TCP unicast use case), or the unicast UDP

For efficiency, the zero-copy semantics of std::unique\_ptr is used, which means that the ownership of the allocated memory of the read data is transferred to the application in the Read

*Errors:* Trying to read from a stream without an established connection.

*Description:* Requests to read a number of bytes of data from the socket connection for the RawDataStream

socket created in the constructor (for 1:1 UDP unicast use case).

<span id="page-32-0"></span>**[SWS\_RDS\_11309]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-22-9) > ReadData (std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept; *Parameters (in):* maxLength The requested maximum number of bytes to read from the stream. timeout Timeout value for this operation.

*Description:* Requests to read a number of bytes of data from the socket connection for the RawDataStream

socket created in the constructor (for 1:1 UDP unicast use case).

33 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

code indicating the error.

*Exception Safety:* noexcept

**Client::ReadData** d

*Kind:* function

*Exception Safety:* noexcept

*Errors:*

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k InterruptedBySignal

defined by the instance.

DataResult.data value.

*Symbol:* ReadData(std::size\_t maxLength, std::chrono::milliseconds timeout)

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

DataResult >

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k CommunicationTimeout

ara::rds::RawErrc::k InterruptedBySignal

defined by the instance.

DataResult.data value.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Return value:* ara::core::Result< Read

<span id="page-33-1"></span>**[SWS\_RDS\_10487] Definition of API function ara::rds::RawDataStream**

ara::core::Byte[]> data, std::size\_t maxLength) noexcept;

code indicating the error.

*Description:* Requests to write of a number of bytes to the the socket connection for the RawDataStream

<span id="page-33-2"></span>**[SWS\_RDS\_11310]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

maxLength The requested maximum number of bytes to write to the stream.

the actual number of bytes written if succesful, otherwise an error

Trying to write to a stream without an established connection.

The established connection has been shut down during writing.

The operation was interrupted by the system.

If Multicast Credentials are defined for the client reading of data, a single socket can be used for both multicast reading and unicast writing (for use case 1:N UDP + 1:1 UDP, Server sends data via multicast, and a client sends control data via unicast). For efficiency, the zero-copy

*Symbol:* WriteData(std::unique\_ptr< ara::core::Byte[]> data, std::size\_t maxLength) *Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

*Parameters (in):* data std::unique pointer to the byte array to send.

defined by the instance (for 1:1 use cases).

*Symbol:* WriteData(std::unique\_ptr< ara::core::Byte[]> data, std::size\_t maxLength,

*Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

ara::core::Byte[]> data, std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept;

timeout Timeout value for this operation.

5

34 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

data std::unique pointer to the byte array to send.

maxLength The requested maximum number of bytes to write to the stream.

code indicating the error.

the actual number of bytes written if succesful, otherwise an error

Trying to write to a stream without an established connection.

std::chrono::milliseconds timeout)

semantics of std::unique\_ptr is used.

<span id="page-33-0"></span>**8.3.5 WriteData function**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

**Client::WriteData** d

*Parameters (in):*

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::rds::RawErrc::k

*Exception Safety:* noexcept

*Errors:*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

std::size\_t >

Peer

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k ConnectionClosedBy

ara::rds::RawErrc::k InterruptedBySignal

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamClient](#page-27-4)

std::size\_t >

StreamNotConnected

**Client::WriteData** d

4

*Description:* Requests to write a number of bytes to the the socket connection for the RawDataStream

For the functional description of the Raw Data Stream API, see chapter [7.2.](#page-16-0)

<span id="page-34-3"></span>**[SWS\_RDS\_11311]**{DRAFT} **Definition of API class ara::rds::RawDataStream**

*Description:* This class defines a RawDataStreamServer object for reading and writing binary data streams

<span id="page-34-2"></span>**[SWS\_RDS\_11312]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

ara::core::InstanceSpecifier &instance) noexcept;

5

35 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

No data was written until the timeout expired.

The operation was interrupted by the system.

If Multicast Credentials are defined for the client reading of data, a single socket can be used for both multicast reading and unicast writing (for use case 1:N UDP + 1:1 UDP, Server sends data via multicast, and a client sends control data via unicast). For efficiency, the zero-copy

The established connection has been shut down during writing.

ara::rds::RawErrc::k CommunicationTimeout

ara::rds::RawErrc::k ConnectionClosedBy

ara::rds::RawErrc::k InterruptedBySignal

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

<span id="page-34-0"></span>**8.4 RawDataStreamServer class**

*Header file:* #include "ara/rds/raw\_data\_stream.h"

*Syntax:* class RawDataStreamServer final {...};

<span id="page-34-4"></span>over a network connection.

*Forwarding header file:* #include "ara/rds/rds\_fwd.h"

*Scope:* namespace ara::rds *Symbol:* RawDataStreamServer

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411\)](#page-11-1)*

<span id="page-34-1"></span>**8.4.1 Special member functions**

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

*Symbol:* Create(const ara::core::InstanceSpecifier &instance)

*Syntax:* ara::core::Result< [RawDataStreamServer](#page-34-4) > Create (const

*Parameters (in):* instance The instance specifier for the instance.

**Server::Create** d

*Kind:* function

**Server** d

*Kind:* class

defined by the instance.

semantics of std::unique\_ptr is used.

Peer

ara::core::Result<RawDataStreamServer> The RawDataStream Server object if succesful, otherwise an error code indicating the

Permission to create a connection is denied. (POSIX EACCES)

The specified address is not available from the local machine.

The specified connection is already connected.

network credentials (UDP or TCP) for the instance. A socket shall be created and bound to the address and port specified in the local credentials. In case of TCP it shall also mark the socket as passive and listen for connections (for use case 1:1 TCP unicast). If Remote Unicast Credentials (UDP) are defined for the server, the constructor shall create an endpoint for the communication, and store the handle in the created RawDataStreamServer object, to be used in the Read and Write- operations for the RawDataStreamServer (for use case 1:1 UDP unicast). If Multicast Credentials (UDP) are defined for the server, the constructor shall create an endpoint for the remote communication, bind and join the multicast address and port specified in the MulticastCredentials. In this case, this endpoint shall be used when RawDataStreams

Server.WriteData() is called (for 1:N use cases), otherwise the unicast endpoint shall be used for

If the connection is still open, the connection is closed and shut down (calling Shutdown())

4

error.

*Description:* Named exception-less constructor that takes an instance Specifier qualifying the wanted

<span id="page-35-0"></span>**[SWS\_RDS\_11313]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Description:* Destructor of the RawDataStreamServer that deletes the RawDataStreamServer instance.

<span id="page-35-1"></span>**[SWS\_RDS\_11314]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

36 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

before destroying the RawDataStreamClient object.

*Syntax:* RawDataStreamServer (const RawDataStreamServer &)=delete;

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145\)](#page-10-10)*

*Return value:* ara::core::Result< Raw

**Server::~RawDataStreamServer** d

*Symbol:* ~RawDataStreamServer()

**Server::RawDataStreamServer** d

*Kind:* function

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

*Symbol:* RawDataStreamServer(const RawDataStreamServer &)

*Description:* Copy constructor of the RawDataStreamServer - not allowed.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145\)](#page-10-10)*

*Syntax:* ~RawDataStreamServer () noexcept;

*Kind:* function

*Exception Safety:* noexcept

*Exception Safety:* noexcept

*Errors:*

DataStreamServer >

ara::rds::RawErrc::k ConnectionCreation

ara::rds::RawErrc::k AddressNotAvailable

ara::rds::RawErrc::k StreamAlready Connected

writing data (for 1:1 use cases).

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145\)](#page-10-10)*

Failed

<span id="page-36-0"></span>**[SWS\_RDS\_11315]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* [RawDataStreamServer](#page-34-4) & operator= (const [RawDataStreamServer](#page-34-4) &)=delete;

<span id="page-36-1"></span>**[SWS\_RDS\_11316]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Description:* Copy assignment operator of the RawDataStreamServer - not allowed.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145\)](#page-10-10)*

*Syntax:* RawDataStreamServer (RawDataStreamServer &&other) noexcept; *Parameters (in):* other The RawDataStreamServer object to be moved.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145,](#page-10-10) [RS\\_AP\\_00147\)](#page-10-11)*

*Syntax:* [RawDataStreamServer](#page-34-4) & operator= [\(RawDataStreamServer](#page-34-4) &&other) &

–

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412,](#page-11-2) [RS\\_AP\\_00145,](#page-10-10) [RS\\_AP\\_00147\)](#page-10-11)*

37 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Parameters (in):* other The RawDataStreamServer object to be moved.

<span id="page-36-2"></span>**[SWS\_RDS\_11317]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

**Server::operator=** d

*Kind:* function

**Server::RawDataStreamServer** d

*Kind:* function

*Exception Safety:* noexcept

**Server::operator=** d

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4) *Symbol:* operator=(const RawDataStreamServer &)

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4) *Symbol:* operator=(RawDataStreamServer &&other)

noexcept;

*Description:* Move assignment operator of the RawDataStreamServer.

*Return value:* RawDataStreamServer &

*Symbol:* RawDataStreamServer(RawDataStreamServer &&other)

*Description:* Move constructor of the RawDataStreamServer.

<span id="page-37-0"></span>**8.4.2 WaitForConnection function**

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

> ara::rds::RawErrc::k ConnectionAborted

> ara::rds::RawErrc::k InterruptedBySignal

ara::rds::RawErrc::k GrantEnforcementError

action.

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

*Symbol:* WaitForConnection(std::chrono::milliseconds timeout)

timeout) noexcept; *Parameters (in):* timeout Timeout value for this operation.

> ara::rds::RawErrc::k CommunicationTimeout

ara::rds::RawErrc::k ConnectionAborted

ara::rds::RawErrc::k InterruptedBySignal

action.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Description:* Enables the RawDataStreamServer instance for incoming connections.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

**Server::WaitForConnection** d

*Symbol:* WaitForConnection()

*Kind:* function

*Exception Safety:* noexcept

**Server::WaitForConnection** d

*Kind:* function

*Exception Safety:* noexcept

*Errors:*

*Errors:*

<span id="page-37-1"></span>**[SWS\_RDS\_11318]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< void > WaitForConnection () noexcept;

*Description:* Enables the RawDataStreamServer instance for incoming connections.

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

<span id="page-37-2"></span>**[SWS\_RDS\_11319]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< void > WaitForConnection (std::chrono::milliseconds

38 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

The incoming connection was aborted by the network.

The operation was interrupted by the system.

For TCP the constructor marks the socket as ready to accept connection requests from a client (see SWS\_RDS\_11312), and WaitForConnection() waits to accept an incoming connection request. In the case of UDP, no connection is established, and the operation shall return with no

The WaitForConnection operation timed out.

The operation was interrupted by the system

For TCP the constructor marks the socket as ready to accept connection requests from a client (see SWS\_RDS\_11312), and WaitForConnection() waits to accept an incoming connection request. In the case of UDP, no connection is established, and the operation shall return with no

The incoming connection was aborted by the network.

Request was refused by Grant enforcement layer.

Trying to shutdown a RawDataStream without an established

a struct of type ReadDataResult if successful, otherwise an error

The operation was interrupted by the system.

The operation was interrupted by the system.

Both the receiving and the sending part of the socket connection shall be shut down. For TCP, the full-duplex connection shall be shut down disallowing further receptions and transmissions,

<span id="page-38-2"></span>**[SWS\_RDS\_11320]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Return value:* ara::core::Result< void > void if successful, otherwise an error code indicating the error.

*Description:* Closes the socket connection for the RawDataStream defined by the instance.

connection.

<span id="page-38-3"></span>**[SWS\_RDS\_11322]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-22-9) > ReadData (std::size\_t maxLength)

*Errors:* Trying to read from a stream without an established connection.

*Description:* Requests to read a number of bytes of data from the Unicast socket connection for the RawData

39 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Parameters (in):* maxLength The requested maximum number of bytes to read from the stream.

code indicating the error.

For efficiency, the zero-copy semantics of std::unique\_ptr is used, which means that the ownership of the allocated memory of the read data is transferred to the application in the Read

<span id="page-38-0"></span>**8.4.3 Shutdown function**

*Kind:* function

*Symbol:* Shutdown()

*Exception Safety:* noexcept

<span id="page-38-1"></span>**8.4.4 ReadData function**

*Kind:* function

*Exception Safety:* noexcept

**Server::ReadData** d

*Errors:*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

*Syntax:* ara::core::Result< void > Shutdown () noexcept;

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k InterruptedBySignal

before closing the socket.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4) *Symbol:* ReadData(std::size\_t maxLength)

noexcept;

DataResult >

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k InterruptedBySignal

DataResult.data value.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

Stream defined by the instance.

*Return value:* ara::core::Result< Read

**Server::Shutdown** d

<span id="page-39-1"></span>**[SWS\_RDS\_11323]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

*Syntax:* ara::core::Result< [ReadDataResult](#page-22-9) > ReadData (std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept; *Parameters (in):* maxLength The requested maximum number of bytes to read from the stream.

*Description:* Requests to read a number of bytes of data from the unicast socket connection for the RawData

<span id="page-39-2"></span>**[SWS\_RDS\_11324]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

ara::core::Byte[]> data, std::size\_t maxLength) noexcept;

code indicating the error.

*Errors:* Trying to write to a stream without an established connection.

5

40 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

maxLength The requested maximum number of bytes to write to the stream.

the actual number of bytes written if succesful, otherwise an error

The established connection has been shut down during writing.

*Symbol:* WriteData(std::unique\_ptr< ara::core::Byte[]> data, std::size\_t maxLength) *Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

*Parameters (in):* data std::unique pointer to the byte array to send.

timeout Parameter to assign a timeout for this operation.

a struct of type ReadDataResult.

For efficiency, the zero-copy semantics of std::unique\_ptr is used, which means that the ownership of the allocated memory of the read data is transferred to the application in the Read

No data was read until the timeout expired.

The operation was interrupted by the system.

Trying to read from a stream without an established connection.

**Server::ReadData** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-39-0"></span>**8.4.5 WriteData function**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

**Server::WriteData** d

*Errors:*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

DataResult >

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k CommunicationTimeout

ara::rds::RawErrc::k InterruptedBySignal

DataResult.data value.

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

std::size\_t >

Peer

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k ConnectionClosedBy

Stream defined by the instance.

*Return value:* ara::core::Result< Read

*Symbol:* ReadData(std::size\_t maxLength, std::chrono::milliseconds timeout)

4

*Description:* Requests to write a number of bytes to the the socket connection for the RawDataStream

For efficiency, the zero-copy semantics of std::unique\_ptr is used.

<span id="page-40-0"></span>**[SWS\_RDS\_11325]**{DRAFT} **Definition of API function ara::rds::RawDataStream**

The operation was interrupted by the system.

If Remote Multicast Credentials are defined for the server, the data shall be written to the multicast socket created in the constructor (for 1:N use cases). Otherwise in case of TCP, the data shall be written to the unicast socket connection set up in WaitForConnection() (for 1:1 TCP unicast use case ). In case of UDP the data shall be written to the unicast socket created in the

ara::rds::RawErrc::k InterruptedBySignal

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

*Header file:* #include "ara/rds/raw\_data\_stream.h" *Scope:* [class ara::rds::RawDataStreamServer](#page-34-4)

std::size\_t >

ara::rds::RawErrc::k StreamNotConnected

ara::rds::RawErrc::k CommunicationTimeout

ara::rds::RawErrc::k ConnectionClosedBy

ara::rds::RawErrc::k InterruptedBySignal

c*[\(RS\\_CM\\_00410,](#page-11-0) [RS\\_CM\\_00411,](#page-11-1) [RS\\_CM\\_00412\)](#page-11-2)*

defined by the instance.

constructor (1:1 UDP unicast).

Peer

**Server::WriteData** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

defined by the instance.

constructor (1:1 UDP unicast).

*Symbol:* WriteData(std::unique\_ptr< ara::core::Byte[]> data, std::size\_t maxLength,

*Syntax:* ara::core::Result< std::size\_t > WriteData (std::unique\_ptr<

ara::core::Byte[]> data, std::size\_t maxLength, std::chrono::milliseconds timeout) noexcept;

*Description:* Requests to write a number of bytes to the the socket connection for the RawDataStream

For efficiency, the zero-copy semantics of std::unique\_ptr is used.

41 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

data std::unique pointer to the byte array to send.

timeout Parameter to assign a timeout for this operation.

code indicating the error.

maxLength The requested maximum number of bytes to write to the stream.

the actual number of bytes written if succesful, otherwise an error

Trying to write to a stream without an established connection.

The established connection has been shut down during writing.

No data was written until the timeout expired.

The operation was interrupted by the system.

If Remote Multicast Credentials are defined for the server, the data shall be written to the multicast socket created in the constructor (for 1:N use cases). Otherwise in case of TCP, the data shall be written to the unicast socket connection set up in WaitForConnection() (for 1:1 TCP unicast use case ). In case of UDP the data shall be written to the unicast socket created in the

std::chrono::milliseconds timeout)

<span id="page-41-0"></span>**9 Service Interfaces**

RAW Data Stream does not contain any Service Interfaces.

42 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-42-0"></span>**A Mentioned Manifest Elements**

*Class AbstractRawDataStreamEthernetCredentials* (abstract)

*Attribute Type Mult. Kind Note*

*Note* Ethernet specific attributes to the CommunicationConnector.

*Attribute Type Mult. Kind Note*

*Aggregated by* EcuInstance.connector, MachineDesign.communicationConnector

*Class* **EthernetCommunicationConnector**

Chapter is generated.

apApplication Endpoint

maximum Transmission Unit

Size

pathMtu Enabled

neighborCache

unicastNetwork Endpoint

*Base ARObject*, *Describable*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class serves as an abstract base class for the configuration of network credentials.

ipV4Address Ip4AddressString 0..1 attr This attribute describes the IP V4 address of the remote

ipV6Address Ip6AddressString 0..1 attr This attribute describes the IP V6 address of the remote

<span id="page-42-1"></span>udpPort PositiveInteger 0..1 attr This attribute represents the configuration of a UDP port

**Table A.1: AbstractRawDataStreamEthernetCredentials**

<span id="page-42-3"></span>server.

server.

<span id="page-42-2"></span>number.

ApApplicationEndpoint \* aggr Collection of Application Addresses that are used on the

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

PositiveInteger 0..1 attr This attribute specifies the size of neighbor cache or ARP

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming ICMP

[NetworkEndpoint](#page-45-1) \* ref Network Endpoint that defines the IPAddress of the machine.

pathMtuTimeout TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU value

**Table A.2: EthernetCommunicationConnector**

43 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

CommunicationConnector.

used for tunneling.

table in units of entries.

each destination address.

CommunicationConnector are tunneled through CAN XL, then this reference shall refer the CanXlProps which contains the specific configuration parameters of the CAN XL controller of the physical CAN XL connection to be

"Packet Too Big" messages and stores a MTU value for

stored for each destination after n seconds.

*Subclasses* [RawDataStreamEthernetTcpUdpCredentials,](#page-46-0) [RawDataStreamEthernetUdpCredentials](#page-46-2)

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *CommunicationConnector*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

canXlProps CanXlProps \* ref If the Ethernet frames handled by this Ethernet

*Class* **EthernetRawDataStreamClientMapping**

channel.

*Aggregated by* ARPackage.element

[Config](#page-44-7)

*Class* **EthernetRawDataStreamGrant**

**Tags:**

*Element Aggregated by* ARPackage.element

deployment level.

[EthernetRawData](#page-44-0) [StreamMapping](#page-44-0)

atp.Status=candidate

atp.recommendedPackage=Grants

*Attribute Type Mult. Kind Note*

*Class* **EthernetRawDataStreamLocalEndpointConfig**

context of a raw data stream mapping.

*Aggregated by [EthernetRawDataStreamMapping](#page-44-0)*[.localEndpointConfig](#page-44-8) *Attribute Type Mult. Kind Note*

[EthernetCommunication](#page-42-2)

<span id="page-43-3"></span><span id="page-43-2"></span><span id="page-43-1"></span>[Connector](#page-42-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

<span id="page-43-7"></span>remoteServer Config

<span id="page-43-5"></span>ethernetRaw DataStream Mapping

localComm Connector

*Base ARObject*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*DeploymentElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

[EthernetRawData](#page-44-7) [StreamRemoteServer](#page-44-7)

**Tags:** atp.recommendedPackage=RawDataStreamingMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[EthernetRawDataStreamMapping](#page-44-0)*, *Identifiable*,

*Note* This meta-class represents the ability to map a client PortPrototype to a Ethernet-based communication

**Table A.3: EthernetRawDataStreamClientMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement *Note* This meta-class represents the ability to define the IAM configuration for a EthernetRawDataStream on

*Base ARElement*, *ARObject*, *CollectableElement*, *Grant*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

**Table A.4: EthernetRawDataStreamGrant**

*Note* This meta-class has the ability to act as a wrapper for the configuration of the remote endpoint in the

localTcpPort ApApplicationEndpoint 0..1 ref This aggregation represents the configuration of a local

localUdpPort ApApplicationEndpoint 0..1 ref This aggregation represents the configuration of a local

**Table A.5: EthernetRawDataStreamLocalEndpointConfig**

44 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Element*, *RawDataStreamGrant*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackage*

Grant shall apply.

<span id="page-43-6"></span>**Tags:** atp.Status=candidate

*MultilanguageReferrable*, *PackageableElement*, *[RawDataStreamMapping](#page-47-0)*, *Referrable*, *Uploadable*

<span id="page-43-4"></span><span id="page-43-0"></span>0..1 aggr This aggregation is used to configure the credentials of

0..1 ref This reference identifies the applicable EthernetRawData

0..1 ref This attribute represents the CommunicationConnector taken for socket-based data communication.

TCP port number.

unicast UDP port number.

Stream to which the enclosing EthernetRawDataStream

the remote server.

*Class EthernetRawDataStreamMapping* (abstract)

*Aggregated by* ARPackage.element

<span id="page-44-1"></span>[Config](#page-43-6)

<span id="page-44-8"></span>localEndpoint Config

<span id="page-44-2"></span>tlsSecureCom Props

multicast Credentials

unicastUdp Credentials

multicast Credentials

unicast Credentials

*Base ARObject*

*Base ARObject*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

Ethernet-based communication channel.

*Attribute Type Mult. Kind Note*

*Class* **EthernetRawDataStreamRemoteClientConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

context of a raw data stream client mapping.

*Aggregated by* [EthernetRawDataStreamClientMapping](#page-43-0)[.remoteServerConfig](#page-43-7)

*Attribute Type Mult. Kind Note*

<span id="page-44-4"></span>[RawDataStream](#page-46-2) [EthernetUdpCredentials](#page-46-2)

<span id="page-44-3"></span>[RawDataStream](#page-46-0) [EthernetTcpUdp](#page-46-0) [Credentials](#page-46-0)

context of a raw data stream client mapping.

*Aggregated by* [EthernetRawDataStreamServerMapping.](#page-45-0)[remoteClientConfig](#page-45-3)

*Attribute Type Mult. Kind Note*

*Class* **EthernetRawDataStreamRemoteServerConfig**

<span id="page-44-6"></span>[RawDataStream](#page-46-2) [EthernetUdpCredentials](#page-46-2)

<span id="page-44-5"></span>[RawDataStream](#page-46-2) [EthernetUdpCredentials](#page-46-2)

[EthernetRawData](#page-43-6) [StreamLocalEndpoint](#page-43-6)

*Note* This meta-class serves as the abstract bases class for the ability to map a PortPrototype to a

*Subclasses* [EthernetRawDataStreamClientMapping,](#page-43-0) [EthernetRawDataStreamServerMapping](#page-45-0)

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

socketOption String \* attr This attribute represents the ability to specify non-formal

**Table A.6: EthernetRawDataStreamMapping**

*Note* This meta-class has the ability to act as a wrapper for the configuration of the remote server in the

*[RawDataStreamMapping](#page-47-0)*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

the endpoint.

[TlsSecureComProps](#page-47-2) 0..1 ref This reference provides the ability to define TLS-related

<span id="page-44-9"></span>Mapping.

stream client.

stream server.

channel.

**Table A.8: EthernetRawDataStreamRemoteServerConfig**

45 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

<span id="page-44-7"></span>UDP.

**Table A.7: EthernetRawDataStreamRemoteClientConfig**

*Note* This meta-class has the ability to act as a wrapper for the configuration of the remote server in the

<span id="page-44-0"></span>0..1 aggr This aggregation is used to configure the credentials of

socket options that might only be valid for specific platforms. AUTOSAR does not define a standardized meaning for the possible values of this attribute.

properties for the enclosing SocketRawDataStream

0..1 aggr This aggregation represents the configuration of multicast

0..1 aggr This aggregation represents the configuration of a remote

0..1 aggr This aggregation represents the configuration of multicast

0..1 aggr This meta-class represents the ability to map a server

credentials for communication with a remote raw data

PortPrototype to a Ethernet-based communication

credentials for communication with a remote raw data

raw data stream client that communicates via unicast over

*Class* **EthernetRawDataStreamServerMapping**

channel.

*Aggregated by* ARPackage.element

*Class* **IPSecConfig**

*Base ARObject*

*Class* **NetworkEndpoint**

[Config](#page-44-9)

<span id="page-45-3"></span>remoteClient Config

ipSecConfig Props

fullyQualified DomainName

network Endpoint Address

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*DeploymentElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication

*Attribute Type Mult. Kind Note*

[EthernetRawData](#page-44-9) [StreamRemoteClient](#page-44-9)

network connections.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Aggregated by* EthernetPhysicalChannel.networkEndpoint

NetworkEndpoint Address

*Aggregated by* [NetworkEndpoint](#page-45-1)[.ipSecConfig](#page-45-4)

**Tags:** atp.recommendedPackage=RawDataStreamingMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[EthernetRawDataStreamMapping](#page-44-0)*, *Identifiable*,

*Note* This meta-class represents the ability to map a server PortPrototype to a Ethernet-based communication

<span id="page-45-2"></span>**Table A.9: EthernetRawDataStreamServerMapping**

*Note* IPsec is a protocol that is designed to provide "end-to-end" cryptographically-based security for IP

ipSecRule IPSecRule \* aggr IPSec rules and filters that are defined in the IPSecConfig

<span id="page-45-1"></span>**Table A.10: IPSecConfig**

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC multicast address).

ipSecConfig [IPSecConfig](#page-45-2) 0..1 aggr Optional IPSec configuration that provides security

priority PositiveInteger 0..1 attr Defines the frame priority where values from 0 (best

**Table A.11: NetworkEndpoint**

46 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*MultilanguageReferrable*, *PackageableElement*, *[RawDataStreamMapping](#page-47-0)*, *Referrable*, *Uploadable*

the remote client.

IPSecConfigProps 0..1 ref Global IPsec configuration settings that are valid for all

<span id="page-45-4"></span>String 0..1 attr Defines the fully qualified domain name (FQDN) e.g.

some.example.host.

\* aggr Definition of a Network Address. **Tags:** xml.name

services for IP packets.

Plural=NETWORK-ENDPOINT-ADDRESSES

effort) to 7 (highest) are allowed.

<span id="page-45-0"></span>0..1 aggr This aggregation is used to configure the credentials of

IPSecRules that are defined on the NetworkEndpoint.

for a specific NetworkEndpoint.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-46-3"></span>**Tags:** atp.recommendedPackage=Processes

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

*Class* **RawDataStreamEthernetTcpUdpCredentials**

*Attribute Type Mult. Kind Note*

*Class* **RawDataStreamEthernetUdpCredentials**

stream connection over UDP.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

*Base ARObject*, *[AbstractRawDataStreamEthernetCredentials](#page-42-3)*, *Describable Aggregated by* [EthernetRawDataStreamRemoteServerConfig.](#page-44-7)[unicastCredentials](#page-44-3)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

Prototype

Config

*Aggregated by* ARPackage.element

*Note* This meta-class provides information required to execute the referenced Executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-46-0"></span>**Table A.12: Process**

*Note* This-meta-class represents the ability to create a configuration of network credentials for a raw data

<span id="page-46-1"></span>tcpPort PositiveInteger 0..1 attr This attribute represents the configuration of a TCP port

**Table A.13: RawDataStreamEthernetTcpUdpCredentials**

*Note* This-meta-class represents the ability to create a configuration of network credentials for a raw data

<span id="page-46-2"></span>5

47 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

number.

stream connection over TCP and UDP (inherited from base class).

executable Executable \* ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

that can be reported by the Process. **Stereotypes:** atpSplitable; atpUriDef

4

*Aggregated by* [EthernetRawDataStreamRemoteClientConfig.](#page-44-9)[multicastCredentials,](#page-44-6) [EthernetRawDataStreamRemote](#page-44-9)

<span id="page-47-0"></span>**Table A.14: RawDataStreamEthernetUdpCredentials**

*Note* This meta-class acts as an abstract base class for mapping raw data streams to the application software.

portPrototype RPortPrototype 0..1 iref Reference to a specific PortPrototype that represents the

<span id="page-47-1"></span>process [Process](#page-46-3) 0..1 ref Reference to the Process in which the Executable that

<span id="page-47-2"></span>**Table A.15: RawDataStreamMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

keyExchange CryptoServicePrimitive \* ref This reference identifies the shared (i.e. applicable for

tlsCipherSuite TlsCryptoCipherSuite \* aggr Collection of supported cipher suites that are used to

**Table A.16: TlsSecureComProps**

48 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

*Element*, *Referrable*, *SecureComProps*, *UploadableDesignElement*, *UploadablePackageElement*

handshake phase.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

[ClientConfig](#page-44-9)[.unicastUdpCredentials,](#page-44-5) [EthernetRawDataStreamRemoteServerConfig](#page-44-7)[.multicastCredentials](#page-44-4)

Deployment.

0..1 ref This reference identifies the applicable RawDataStream

raw data stream to the application.

**InstanceRef implemented by:** RPortPrototypeIn

contains the SoftwareComponent and the referenced Port

each of the aggregated cipher suites) crypto service primitive for the execution of key exchange during the

negotiate the security settings for a network connection defined by the ServiceInstanceToMachineMapping.

**Stereotypes:** atpUriDef

ExecutableInstanceRef

Prototype is executed.

*Class* **RawDataStreamEthernetUdpCredentials**

*Class RawDataStreamMapping* (abstract)

*Subclasses [EthernetRawDataStreamMapping](#page-44-0)*

Deployment

*Aggregated by* ARPackage.element

*Class* **TlsSecureComProps**

*Aggregated by* ARPackage.element

deployment RawDataStream

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Note* Configuration of the Transport Layer Security protocol (TLS).

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=SecureComProps

*Base ARObject*, *[AbstractRawDataStreamEthernetCredentials](#page-42-3)*, *Describable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::RawDataStreamMapping

<span id="page-48-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R23-11**

**Number Heading**

[\[SWS\\_RDS\\_10483\]](#page-28-0)

<span id="page-48-2"></span>**B.1.1 Added Specification Items in R23-11**

[\[SWS\\_RDS\\_10476\]](#page-16-1) Defining a RawDataStream

Client

[\[SWS\\_RDS\\_10488\]](#page-22-5) Raw data stream header file existence [\[SWS\\_RDS\\_10489\]](#page-22-7) Raw data stream header file namespace

[\[SWS\\_RDS\\_10481\]](#page-27-3) Definition of API class ara::rds::RawDataStreamClient

[\[SWS\\_RDS\\_10490\]](#page-22-6) Data Type declarations in Raw data stream header file

[\[SWS\\_RDS\\_11292\]](#page-24-0) Definition of API function ara::rds::RawException::RawException

[\[SWS\\_RDS\\_11295\]](#page-26-1) Definition of API function ara::rds::RawErrorDomain::Name [\[SWS\\_RDS\\_11296\]](#page-26-2) Definition of API function ara::rds::RawErrorDomain::Message

[\[SWS\\_RDS\\_11298\]](#page-25-0) Definition of API function ara::rds::GetRawErrorDomain [\[SWS\\_RDS\\_11299\]](#page-25-1) Definition of API function ara::rds::MakeErrorCode [\[SWS\\_RDS\\_11300\]](#page-22-8) Definition of API class ara::rds::ReadDataResult

[\[SWS\\_RDS\\_11294\]](#page-26-0) Definition of API function ara::rds::RawErrorDomain::RawErrorDomain

[\[SWS\\_RDS\\_11297\]](#page-26-3) Definition of API function ara::rds::RawErrorDomain::ThrowAsException

5

49 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

[\[SWS\\_RDS\\_10508\]](#page-18-2) Destructor behavior when Shutdown stream link [\[SWS\\_RDS\\_11291\]](#page-24-1) Definition of API class ara::rds::RawException

[\[SWS\\_RDS\\_11293\]](#page-25-2) Definition of API class ara::rds::RawErrorDomain

[\[SWS\\_RDS\\_10482\]](#page-27-2) Definition of API function ara::rds::RawDataStreamClient::Create

[\[SWS\\_RDS\\_10484\]](#page-29-3) Definition of API function ara::rds::RawDataStreamClient::Connect [\[SWS\\_RDS\\_10485\]](#page-31-2) Definition of API function ara::rds::RawDataStreamClient::Shutdown [\[SWS\\_RDS\\_10486\]](#page-31-3) Definition of API function ara::rds::RawDataStreamClient::ReadData [\[SWS\\_RDS\\_10487\]](#page-33-1) Definition of API function ara::rds::RawDataStreamClient::WriteData

Definition of API function ara::rds::RawDataStreamClient::~RawDataStream

[\[SWS\\_RDS\\_10477\]](#page-18-0) Connect stream link [\[SWS\\_RDS\\_10478\]](#page-18-1) Shutdown stream link [\[SWS\\_RDS\\_10479\]](#page-19-2) Read data from stream [\[SWS\\_RDS\\_10480\]](#page-19-3) Write data to stream

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-48-1"></span>**B.1 Traceable item history of this document according to AU-**

4

Definition of API function ara::rds::RawDataStreamClient::RawDataStream

Definition of API function ara::rds::RawDataStreamClient::RawDataStream

Definition of API function ara::rds::RawDataStreamServer::~RawData

Definition of API function ara::rds::RawDataStreamServer::RawDataStream

Definition of API function ara::rds::RawDataStreamServer::RawDataStream

IPsec secure channel between communication nodes and Transport of Raw

Data Stream communication over an IPsec security association

5

50 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

Definition of API function ara::rds::RawDataStreamServer::WaitFor

Definition of API function ara::rds::RawDataStreamServer::WaitFor

[\[SWS\\_RDS\\_11301\]](#page-23-3) Definition of API variable ara::rds::ReadDataResult::data

[\[SWS\\_RDS\\_11311\]](#page-34-3) Definition of API class ara::rds::RawDataStreamServer

[\[SWS\\_RDS\\_11302\]](#page-23-4) Definition of API variable ara::rds::ReadDataResult::numberOfBytes

[\[SWS\\_RDS\\_11304\]](#page-28-2) Definition of API function ara::rds::RawDataStreamClient::operator=

[\[SWS\\_RDS\\_11306\]](#page-29-2) Definition of API function ara::rds::RawDataStreamClient::operator= [\[SWS\\_RDS\\_11307\]](#page-30-0) Definition of API function ara::rds::RawDataStreamClient::Connect [\[SWS\\_RDS\\_11309\]](#page-32-0) Definition of API function ara::rds::RawDataStreamClient::ReadData [\[SWS\\_RDS\\_11310\]](#page-33-2) Definition of API function ara::rds::RawDataStreamClient::WriteData

[\[SWS\\_RDS\\_11312\]](#page-34-2) Definition of API function ara::rds::RawDataStreamServer::Create

[\[SWS\\_RDS\\_11315\]](#page-36-0) Definition of API function ara::rds::RawDataStreamServer::operator=

[\[SWS\\_RDS\\_11317\]](#page-36-2) Definition of API function ara::rds::RawDataStreamServer::operator=

[\[SWS\\_RDS\\_11320\]](#page-38-2) Definition of API function ara::rds::RawDataStreamServer::Shutdown [\[SWS\\_RDS\\_11322\]](#page-38-3) Definition of API function ara::rds::RawDataStreamServer::ReadData [\[SWS\\_RDS\\_11323\]](#page-39-1) Definition of API function ara::rds::RawDataStreamServer::ReadData [\[SWS\\_RDS\\_11324\]](#page-39-2) Definition of API function ara::rds::RawDataStreamServer::WriteData [\[SWS\\_RDS\\_11325\]](#page-40-0) Definition of API function ara::rds::RawDataStreamServer::WriteData

**Number Heading**

Client

Client

StreamServer

Server

Server

Connection

Connection

[\[SWS\\_RDS\\_12367\]](#page-23-1) Definition of API enum ara::rds::RawErrc [\[SWS\\_RDS\\_90007\]](#page-19-5) Restrictions on using RawDataStreams

[\[SWS\\_RDS\\_90212\]](#page-20-4) Using secure TLS, DTLS channels

[\[SWS\\_RDS\\_90216\]](#page-18-3) Socket Options configuration [\[SWS\\_RDS\\_90217\]](#page-18-4) TLS properties configuration [\[SWS\\_RDS\\_99004\]](#page-16-2) Ethernet endpoint configuration

[\[SWS\\_RDS\\_90211\]](#page-20-3) Secure UDP and TCP channel creation for TLS and DTLS

[\[SWS\\_RDS\\_90213\]](#page-20-5) TLS secure channel for raw data streams using reliable transport [\[SWS\\_RDS\\_90214\]](#page-20-6) DTLS secure channel for methods using unreliable transport

[\[SWS\\_RDS\\_11303\]](#page-28-1)

[\[SWS\\_RDS\\_11305\]](#page-29-1)

[\[SWS\\_RDS\\_11313\]](#page-35-0)

[\[SWS\\_RDS\\_11314\]](#page-35-1)

[\[SWS\\_RDS\\_11316\]](#page-36-1)

[\[SWS\\_RDS\\_11318\]](#page-37-1)

[\[SWS\\_RDS\\_11319\]](#page-37-2)

[\[SWS\\_RDS\\_90215\]](#page-21-4)

4

**Table B.1: Added Specification Items in R23-11**

51 of 51 Document ID 1098: AUTOSAR\_AP\_SWS\_RawDataStream

**Number Heading**

none

none

[\[SWS\\_RDS\\_99006\]](#page-19-4) Timeout handling [\[SWS\\_RDS\\_99025\]](#page-23-2) Raw errors domain

[\[SWS\\_RDS\\_99005\]](#page-18-5) Wait for incoming connections

<span id="page-50-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-50-1"></span>**B.1.3 Deleted Specification Items in R23-11**