• Inconsistent handling of Sequence

• Added Sequence Counter handling • New configuration parameters

• Clarified SGW value handling for

• Changed Document Status from

Counter jumps resolved

• Trace IDs clean-up

missing Sub-TLVs

Final to published

• Minor changes

• Initial release

1 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**Document Title** Time Synchronization Protocol

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

**Document Identification No** 897

Specification

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-6-2) 7

[3 Protocol Requirements](#page-6-3) 7

[4 Definition of terms and acronyms](#page-9-0) 10

[5 Protocol specification](#page-9-2) 10

[3.1 Requirements Traceability](#page-6-4) . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Acronyms and abbreviations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 General](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 VLAN Support](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Message format](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3.1 Header format](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.3.1.1 Sync and Follow\\_Up acc. to IEEE 802.1AS](#page-11-1) . . . . . 12 [5.3.1.2 Sync and Follow\\_Up acc. to AUTOSAR](#page-13-0) . . . . . . . 14 [5.3.1.3 Follow\\_Up Message Header \[AUTOSAR\]](#page-19-0) . . . . . . 20 [5.3.1.4 AUTOSAR](#page-19-1) *TLV* Header . . . . . . . . . . . . . . . . 20 [5.3.1.5 AUTOSAR TLV Sub-TLVs](#page-19-2) . . . . . . . . . . . . . . . 20 [5.3.1.6 AUTOSAR](#page-19-3) *TLV Sub-TLV*: Time Secured . . . . . . . 20

5.3.1.7 AUTOSAR *TLV Sub-TLV*[: Status Secured / Not Se-](#page-19-4)

5.3.1.8 AUTOSAR *TLV Sub-TLV*[: UserData Secured / Not](#page-20-0)

3 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

5.3.1.9 AUTOSAR *TLV Sub-TLV*[: OFS Secured / Not Secured](#page-20-1) 21 [5.3.2 Body/Payload format](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [5.3.3 Data Types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.4 Message types](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.4.1 Data Messages](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.4.2 Control Messages](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.5 Services / Commands](#page-21-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.6 Sequences \(lower layer\)](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 5.6.1 Pdelay [Protocol for Latency Calculation](#page-22-1) . . . . . . . . . . . 23 [5.6.2 Acting as Time Master](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25

[cured](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[Secured](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-5-0) . . . . . . . . . . . . . . . . . . 6 [1.2.2 Limitations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.3 Accuracy](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-4) . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-6-0) . . . . . . . . . 7 [1.3.3 Dependencies to the Application Layer](#page-6-1) . . . . . . . . . . . . 7

**Table of Contents**

[cured](#page-28-1) . . . . . . . . . . . . . . . . . . . 29

[cured](#page-34-1) . . . . . . . . . . . . . . . . . . . 35

[5.6.2.1 Message Processing](#page-24-1) . . . . . . . . . . . . . . . . . . 25

[5.6.2.2 Message Field Calculation and Assembling](#page-25-0) . . . . . 26

[5.6.3 Acting as Time Slave](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . 30 [5.6.3.1 Message processing](#page-29-2) . . . . . . . . . . . . . . . . . . 30 [5.6.3.2 Message Field Validation and Disassembling](#page-30-0) . . . . 31

[5.7 Time measurement with Switches](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [5.8 Pdelay and Time Synchronization measurement point](#page-39-0) . . . . . . . . . 40 [5.9 Time Aware Bridge with GTM as Management CPU](#page-40-0) . . . . . . . . . . 41 [5.10 Time Aware Bridge with GTM not as Management CPU](#page-42-0) . . . . . . . . 43 [5.11 Error messages](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[6 Configuration parameters](#page-44-1) 45

[7 Protocol usage and guidelines](#page-46-0) 47

[8 References](#page-47-0) 48

4 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[5.6.2.1.1 Frame Debouncing](#page-24-2) . . . . . . . . . . . . . . . 25

[5.6.2.2.1 SGW Calculation](#page-25-1) . . . . . . . . . . . . . . . . 26 [5.6.2.2.2 OFS Calculation](#page-25-2) . . . . . . . . . . . . . . . . . 26 [5.6.2.2.3 CRC Calculation](#page-26-0) . . . . . . . . . . . . . . . . . 27 [5.6.2.2.3.1 AUTOSAR TLV](#page-26-1) *Sub-TLV*: Time Secured 27 [5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured](#page-28-0) 29

[5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData se-](#page-28-1)

[5.6.3.2.1 SGW Calculation](#page-31-0) . . . . . . . . . . . . . . . . 32 [5.6.3.2.2 OFS Calculation](#page-32-0) . . . . . . . . . . . . . . . . . 33 [5.6.3.2.3 CRC Validation](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured](#page-32-2) 33 [5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured](#page-34-0) 35

[5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData se-](#page-34-1)

[5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured](#page-34-2) 35 [5.6.3.2.4 Sequence Counter \(sequenceId\) Validation](#page-35-0) . . 36 [5.6.3.2.5 Message Disassembling](#page-36-0) . . . . . . . . . . . . 37

[5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured](#page-28-2) 29 [5.6.2.2.4 Sequence Counter \(sequenceId\) Calculation](#page-28-3) . 29 [5.6.2.2.5 Message Assembling](#page-29-0) . . . . . . . . . . . . . . 30

<span id="page-4-0"></span>**1 Introduction and overview**

the AUTOSAR Time synchronization Protocol.

in terms of the following items:

service facility.

This protocol specification specifies the format, message sequences and semantics of

The Time synchronization Protocol handles the distribution of time information over Ethernet. The Ethernet mechanism is based on existing PTP (Precision Time Protocol) mechanisms that are described in standards like IEEE1588 (IEEE Standard for a Precision Clock Synchronization Protocol for Networked Measurement and Control Systems) and IEEE802.1AS (Timing and Synchronization for Time-Sensitive Applications in Bridged Local Area Networks). IEEE802.1AS, also known as gPTP (generalized Precision Time Protocol), can be seen as a profile (or subset) for using IEEE1588. However, neither IEEE1588 nor IEEE802.1AS have been developed considering automotive requirements. Therefore, the Time Synchronization over Ethernet uses the current mechanisms as defined in IEEE802.1AS with specific extensions and/or restrictions. Automotive Ethernet networks deviate from commercial Ethernet networks

• The network is static, i.e. components like ECUs, switches and characteristics like cable length, don't change during operation or even after switching off and switching on the vehicle. Components of course may be unavailable (due to failure situations or by purpose) but mostly only change when the vehicle is at a

Therefore, dynamic mechanisms like determining the Global Time Master (denoted as grandmaster in IEEE802.1AS) by the best master clock algorithm (BMCA) during operation are not required. It is also possible to omit the cyclic measurement of link delays on Ethernet links due to the static nature of the automotive network and restrict

• synchronize time bases and the corresponding Ethernet messages

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related fea-

5 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

• Role and functions of ECUs is known and defined a priori

mechanisms that belonging to dynamic network topology.

• measure time differences between Ethernet frames

tures that cannot be deferred to implementation are considered.

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

The Time synchronization protocol is used to

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

This document specifies the AUTOSAR Time Synchronization Protocol. It was created during elaboration of the AUTOSAR Foundation Standard 1.5.0 which took place in parallel to the development of the AUTOSAR Classic Standard 4.4.0. It already reflects all changes implied to TimeSyncOverEthernet by the work which was done for

• No support of Announce and Signaling messages, like specified in [\[1,](#page-47-1) IEEE 802.1

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• The Rate Correction will be performed by the Time synchronization protocol, which does not require the Pdelay mechanism. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by Time synchronization protocol itself, which is optional and not consid-

• Because of (4), the Time synchronization protocol will not maintain the Ethernet

• While IEEE 802.1AS states, that IEEE 802.1AS message shall not have a VLAN tag nor a priority tag, the Time synchronization protocol would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast addresses using the range of 01:80:C2:00:00:00 .. 0F

• 'CRC secured' in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

Time Master and Time Slave shall work with a Time Base reference clock accuracy as

6 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

defined in [\[1,](#page-47-1) IEEE 802.1 AS], ANNEX B.1.2 "Time measurement granularity".

• No support of BMCA protocol, like specified in [\[1,](#page-47-1) IEEE 802.1 AS]

HW clock but may use it as a source for the Virtual Local Time.

<span id="page-5-0"></span>**1.2.1 Constraints and assumptions**

transmission of Sync messages.

ered by this specification.

AUTOSAR Classic Platform.

<span id="page-5-1"></span>**1.2.2 Limitations**

AS].

<span id="page-5-2"></span>**1.2.3 Accuracy**

<span id="page-5-3"></span>**1.3 Dependencies**

<span id="page-5-4"></span>**1.3.1 Dependencies to other protocol layers**

There are no dependencies to other protocols.

<span id="page-6-0"></span>**1.3.2 Dependencies to other standards and norms**

VLAN characteristics refer to [\[2,](#page-47-2) IEEE 802.1Q-2011].

<span id="page-6-1"></span>**1.3.3 Dependencies to the Application Layer**

*ID Name Description*

measurement

chronization

<span id="page-6-3"></span>**3 Protocol Requirements**

<span id="page-6-4"></span>**3.1 Requirements Traceability**

<span id="page-6-6"></span>**[RS\_TS\_20047]** The Timesync over Ethernet

<span id="page-6-5"></span>**[RS\_TS\_20048]** The Timesync over Ethernet

extensions

**Requirement Description Satisfied by**

module shall support IEEE 802.1AS as well as AUTOSAR

module shall trigger Time Base Synchronization transmission

7 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-6-2"></span>**2 Use Cases**

**0001** Pdelay

**0002** Time Syn-

There are no dependencies to the application layer.

The AUTOSAR Time Synchronization protocol is derived from [\[1,](#page-47-1) IEEE 802.1 AS]. For

Measuring of delays between Ethernet messages

[\[PRS\\_TS\\_00016\]](#page-24-3) [\[PRS\\_TS\\_00050\]](#page-24-4)

[\[PRS\\_TS\\_00002\]](#page-9-4) [\[PRS\\_TS\\_00003\]](#page-22-2) [\[PRS\\_TS\\_00004\]](#page-22-3) [\[PRS\\_TS\\_00005\]](#page-10-2) [\[PRS\\_TS\\_00011\]](#page-23-0) [\[PRS\\_TS\\_00012\]](#page-24-6) [\[PRS\\_TS\\_00016\]](#page-24-3) [\[PRS\\_TS\\_00018\]](#page-24-7) [\[PRS\\_TS\\_00023\]](#page-29-3) [\[PRS\\_TS\\_00025\]](#page-30-1) [\[PRS\\_TS\\_00028\]](#page-10-3) [\[PRS\\_TS\\_00050\]](#page-24-4) [\[PRS\\_TS\\_00053\]](#page-37-1) [\[PRS\\_TS\\_00054\]](#page-38-0) [\[PRS\\_TS\\_00055\]](#page-39-1) [\[PRS\\_TS\\_00056\]](#page-39-2) [\[PRS\\_TS\\_00057\]](#page-40-1) [\[PRS\\_TS\\_00058\]](#page-41-0) [\[PRS\\_TS\\_00059\]](#page-42-1) [\[PRS\\_TS\\_00060\]](#page-43-0) [\[PRS\\_TS\\_00061\]](#page-11-2) [\[PRS\\_TS\\_00062\]](#page-13-1) [\[PRS\\_TS\\_00063\]](#page-13-2) [\[PRS\\_TS\\_00066\]](#page-19-5)

[\[PRS\\_TS\\_00186\]](#page-24-5)

Time synchronization of different time bases.

[\[PRS\\_TS\\_00067\]](#page-19-6) [\[PRS\\_TS\\_00068\]](#page-19-7) [\[PRS\\_TS\\_00069\]](#page-19-8) [\[PRS\\_TS\\_00070\]](#page-19-9) [\[PRS\\_TS\\_00071\]](#page-19-10) [\[PRS\\_TS\\_00072\]](#page-19-11) [\[PRS\\_TS\\_00075\]](#page-19-12) [\[PRS\\_TS\\_00077\]](#page-20-2) [\[PRS\\_TS\\_00079\]](#page-20-3) [\[PRS\\_TS\\_00086\]](#page-20-4) [\[PRS\\_TS\\_00141\]](#page-23-1) [\[PRS\\_TS\\_00142\]](#page-23-2) [\[PRS\\_TS\\_00149\]](#page-23-3) [\[PRS\\_TS\\_00154\]](#page-22-4) [\[PRS\\_TS\\_00163\]](#page-10-4) [\[PRS\\_TS\\_00164\]](#page-23-4) [\[PRS\\_TS\\_00166\]](#page-41-1) [\[PRS\\_TS\\_00167\]](#page-41-2) [\[PRS\\_TS\\_00168\]](#page-43-1) [\[PRS\\_TS\\_00169\]](#page-43-2) [\[PRS\\_TS\\_00170\]](#page-44-2) [\[PRS\\_TS\\_00171\]](#page-43-3) [\[PRS\\_TS\\_00181\]](#page-11-3) [\[PRS\\_TS\\_00206\]](#page-10-5) [\[PRS\\_TS\\_00207\]](#page-43-4) [\[PRS\\_TS\\_00208\]](#page-43-5) [\[PRS\\_TS\\_00209\]](#page-43-6) [\[PRS\\_TS\\_00210\]](#page-23-5)

[\[PRS\\_TS\\_00004\]](#page-22-3) [\[PRS\\_TS\\_00025\]](#page-30-1) [\[PRS\\_TS\\_00164\]](#page-23-4) [\[PRS\\_TS\\_00210\]](#page-23-5)

[\[PRS\\_TS\\_00094\]](#page-25-3) [\[PRS\\_TS\\_00156\]](#page-31-1) [\[PRS\\_TS\\_00211\]](#page-31-2) [\[PRS\\_TS\\_00212\]](#page-31-3)

[\[PRS\\_TS\\_00053\]](#page-37-1) [\[PRS\\_TS\\_00054\]](#page-38-0) [\[PRS\\_TS\\_00055\]](#page-39-1) [\[PRS\\_TS\\_00056\]](#page-39-2) [\[PRS\\_TS\\_00057\]](#page-40-1) [\[PRS\\_TS\\_00058\]](#page-41-0) [\[PRS\\_TS\\_00059\]](#page-42-1) [\[PRS\\_TS\\_00060\]](#page-43-0) [\[PRS\\_TS\\_00166\]](#page-41-1) [\[PRS\\_TS\\_00167\]](#page-41-2) [\[PRS\\_TS\\_00168\]](#page-43-1) [\[PRS\\_TS\\_00169\]](#page-43-2) [\[PRS\\_TS\\_00170\]](#page-44-2) [\[PRS\\_TS\\_00171\]](#page-43-3) [\[PRS\\_TS\\_00207\]](#page-43-4) [\[PRS\\_TS\\_00208\]](#page-43-5)

[\[PRS\\_TS\\_00028\]](#page-10-3) [\[PRS\\_TS\\_00062\]](#page-13-1) [\[PRS\\_TS\\_00063\]](#page-13-2) [\[PRS\\_TS\\_00066\]](#page-19-5) [\[PRS\\_TS\\_00067\]](#page-19-6) [\[PRS\\_TS\\_00068\]](#page-19-7) [\[PRS\\_TS\\_00069\]](#page-19-8) [\[PRS\\_TS\\_00070\]](#page-19-9) [\[PRS\\_TS\\_00071\]](#page-19-10) [\[PRS\\_TS\\_00072\]](#page-19-11) [\[PRS\\_TS\\_00074\]](#page-19-13) [\[PRS\\_TS\\_00075\]](#page-19-12) [\[PRS\\_TS\\_00076\]](#page-19-14) [\[PRS\\_TS\\_00077\]](#page-20-2) [\[PRS\\_TS\\_00078\]](#page-20-5) [\[PRS\\_TS\\_00079\]](#page-20-3) [\[PRS\\_TS\\_00081\]](#page-20-6) [\[PRS\\_TS\\_00082\]](#page-20-7) [\[PRS\\_TS\\_00084\]](#page-20-8) [\[PRS\\_TS\\_00085\]](#page-20-9) [\[PRS\\_TS\\_00086\]](#page-20-4) [\[PRS\\_TS\\_00088\]](#page-20-10) [\[PRS\\_TS\\_00089\]](#page-20-11) [\[PRS\\_TS\\_00091\]](#page-25-4)

[\[PRS\\_TS\\_00094\]](#page-25-3)

[\[PRS\\_TS\\_00213\]](#page-32-3)

[\[PRS\\_TS\\_00209\]](#page-43-6)

**Requirement Description Satisfied by**

module shall detect and handle errors in synchronization protocol / communication

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway

communication ports belonging to Time Synchronization

module shall support means to

8 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

Synchronization protocol

work as a Time Master

relevant information

module shall access all

<span id="page-7-1"></span>**[RS\_TS\_20051]** The Timesync over Ethernet

<span id="page-7-2"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-7-3"></span>**[RS\_TS\_20054]** The Implementation of the Time

<span id="page-7-4"></span>**[RS\_TS\_20059]** The Timesync over Ethernet

<span id="page-7-0"></span>**[RS\_TS\_20061]** The Timesync over Ethernet

protect the Time

[\[PRS\\_TS\\_00092\]](#page-25-5) [\[PRS\\_TS\\_00093\]](#page-25-6) [\[PRS\\_TS\\_00097\]](#page-26-2) [\[PRS\\_TS\\_00098\]](#page-26-3) [\[PRS\\_TS\\_00099\]](#page-26-4) [\[PRS\\_TS\\_00100\]](#page-27-0) [\[PRS\\_TS\\_00101\]](#page-28-4) [\[PRS\\_TS\\_00102\]](#page-28-5) [\[PRS\\_TS\\_00103\]](#page-28-6) [\[PRS\\_TS\\_00104\]](#page-29-4) [\[PRS\\_TS\\_00105\]](#page-30-2) [\[PRS\\_TS\\_00106\]](#page-30-3) [\[PRS\\_TS\\_00107\]](#page-30-4) [\[PRS\\_TS\\_00108\]](#page-30-5) [\[PRS\\_TS\\_00109\]](#page-31-4) [\[PRS\\_TS\\_00112\]](#page-32-4) [\[PRS\\_TS\\_00113\]](#page-33-0) [\[PRS\\_TS\\_00114\]](#page-33-1) [\[PRS\\_TS\\_00115\]](#page-34-3) [\[PRS\\_TS\\_00116\]](#page-34-4) [\[PRS\\_TS\\_00117\]](#page-34-5) [\[PRS\\_TS\\_00118\]](#page-36-1) [\[PRS\\_TS\\_00119\]](#page-36-2) [\[PRS\\_TS\\_00120\]](#page-37-2) [\[PRS\\_TS\\_00157\]](#page-32-5) [\[PRS\\_TS\\_00181\]](#page-11-3) [\[PRS\\_TS\\_00182\]](#page-26-5) [\[PRS\\_TS\\_00183\]](#page-32-6) [\[PRS\\_TS\\_00184\]](#page-26-6) [\[PRS\\_TS\\_00185\]](#page-32-7) [\[PRS\\_TS\\_00187\]](#page-28-7) [\[PRS\\_TS\\_00188\]](#page-29-5) [\[PRS\\_TS\\_00189\]](#page-29-6) [\[PRS\\_TS\\_00190\]](#page-29-7) [\[PRS\\_TS\\_00191\]](#page-29-8) [\[PRS\\_TS\\_00192\]](#page-35-1) [\[PRS\\_TS\\_00193\]](#page-35-2) [\[PRS\\_TS\\_00194\]](#page-35-3) [\[PRS\\_TS\\_00195\]](#page-35-4) [\[PRS\\_TS\\_00196\]](#page-35-5) [\[PRS\\_TS\\_00197\]](#page-35-6) [\[PRS\\_TS\\_00198\]](#page-35-7) [\[PRS\\_TS\\_00199\]](#page-35-8) [\[PRS\\_TS\\_00200\]](#page-36-3)

[\[PRS\\_TS\\_00028\]](#page-10-3) [\[PRS\\_TS\\_00062\]](#page-13-1) [\[PRS\\_TS\\_00063\]](#page-13-2) [\[PRS\\_TS\\_00066\]](#page-19-5) [\[PRS\\_TS\\_00067\]](#page-19-6) [\[PRS\\_TS\\_00068\]](#page-19-7) [\[PRS\\_TS\\_00069\]](#page-19-8) [\[PRS\\_TS\\_00070\]](#page-19-9) [\[PRS\\_TS\\_00071\]](#page-19-10) [\[PRS\\_TS\\_00072\]](#page-19-11) [\[PRS\\_TS\\_00074\]](#page-19-13) [\[PRS\\_TS\\_00075\]](#page-19-12) [\[PRS\\_TS\\_00076\]](#page-19-14) [\[PRS\\_TS\\_00077\]](#page-20-2) [\[PRS\\_TS\\_00078\]](#page-20-5) [\[PRS\\_TS\\_00079\]](#page-20-3) [\[PRS\\_TS\\_00081\]](#page-20-6) [\[PRS\\_TS\\_00082\]](#page-20-7) [\[PRS\\_TS\\_00084\]](#page-20-8) [\[PRS\\_TS\\_00085\]](#page-20-9) [\[PRS\\_TS\\_00086\]](#page-20-4) [\[PRS\\_TS\\_00088\]](#page-20-10) [\[PRS\\_TS\\_00089\]](#page-20-11) [\[PRS\\_TS\\_00092\]](#page-25-5) [\[PRS\\_TS\\_00103\]](#page-28-6) [\[PRS\\_TS\\_00104\]](#page-29-4) [\[PRS\\_TS\\_00105\]](#page-30-2) [\[PRS\\_TS\\_00106\]](#page-30-3) [\[PRS\\_TS\\_00118\]](#page-36-1) [\[PRS\\_TS\\_00119\]](#page-36-2) [\[PRS\\_TS\\_00120\]](#page-37-2) [\[PRS\\_TS\\_00181\]](#page-11-3)

[\[PRS\\_TS\\_00092\]](#page-25-5) [\[PRS\\_TS\\_00095\]](#page-25-7) [\[PRS\\_TS\\_00103\]](#page-28-6) [\[PRS\\_TS\\_00104\]](#page-29-4) [\[PRS\\_TS\\_00105\]](#page-30-2) [\[PRS\\_TS\\_00106\]](#page-30-3) [\[PRS\\_TS\\_00110\]](#page-32-8) [\[PRS\\_TS\\_00117\]](#page-34-5) [\[PRS\\_TS\\_00118\]](#page-36-1) [\[PRS\\_TS\\_00119\]](#page-36-2)

[\[PRS\\_TS\\_00003\]](#page-22-2) [\[PRS\\_TS\\_00011\]](#page-23-0) [\[PRS\\_TS\\_00012\]](#page-24-6) [\[PRS\\_TS\\_00140\]](#page-23-6) [\[PRS\\_TS\\_00141\]](#page-23-1) [\[PRS\\_TS\\_00142\]](#page-23-2) [\[PRS\\_TS\\_00143\]](#page-24-8) [\[PRS\\_TS\\_00149\]](#page-23-3)

[\[PRS\\_TS\\_00120\]](#page-37-2)

**Requirement Description Satisfied by**

<span id="page-8-0"></span>**[RS\_TS\_20062]** The Timesync over Ethernet

<span id="page-8-2"></span>**[RS\_TS\_20063]** The Timesync over Ethernet

Bases

<span id="page-8-1"></span>**[RS\_TS\_20066]** The Timesync over Ethernet

802.1AS Pdelay

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset Time

module shall support a static (pre)configuration of IEEE

9 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

measurement and synchronization protocol

<span id="page-9-0"></span>**4 Definition of terms and acronyms**

<span id="page-9-1"></span>**4.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging

CID Company ID (IEEE)

GM(C) Grand Master (Clock) OFS Offset synchronization

PDU Protocol Data Unit PTP Precision Time Protocol StbM (Global) Time Domain Timesync Time Synchronization

TG Time Gateway

TSD Time Sub-domain

VLAN Virtual Local Area Network

TS Time Slave

<span id="page-9-2"></span>**5 Protocol specification**

<span id="page-9-3"></span>**5.1 General**

ETH Ethernet

BMCA Best Master Clock Algorithm

CRC Cyclic Redundancy Checksum

Follow\_Up Time transport message (Follow-Up)

<Bus>TSyn A bus specific Time Synchronization module

Debounce Time Minimum gap between two Tx messages with the same PDU.

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

Sync Time synchronization message (Sync)

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

<span id="page-9-4"></span>**[PRS\_TS\_00002]** dThe Time Master and Time Slave shall use the default configuration values as defined by [\[1,](#page-47-1) IEEE 802.1 AS] (e.g. MAC destination address or Ethernet

10 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

frame type), if not otherwise specified within this specification.c*[\(RS\\_TS\\_20048\)](#page-6-5)*

<span id="page-10-2"></span>**[PRS\_TS\_00005]** dThe Time Master and Time Slave shall start their protocol state

<span id="page-10-5"></span>**[PRS\_TS\_00206]** dAll messages belonging to the IEEE Rapid Spanning Tree Protocol (PortAnnounceReceive, PortAnnounceInformation, PortRoleSelection, PortAnnounceTransmit) shall be ignored on the receiver side.c*[\(RS\\_TS\\_-](#page-6-5)*

<span id="page-10-4"></span>**[PRS\_TS\_00163]** dIf [FramePrio](#page-44-3) exists, a frame format with priority and VLAN tags shall be used. Otherwise a frame format without priority and VLAN tags shall be used.c

Some message extensions to the [\[1,](#page-47-1) IEEE 802.1 AS] are required. This is accomplished by a new AUTOSAR specific *TLV*, which is using a new IEEE CID (0x1A75FB) belonging to AUTOSAR only. An IEEE 802.1AS *TLV* is only available for the message- -type Announce (not considered by this specification) and Follow\_Up (extended by this specification). The organizationId of the new *TLV* identifies the AUTOSAR

The AUTOSAR *TLV* contains *Sub-TLVs* which always consist of a Type, a Length and

The usage of the *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle the *CRC* of a secured *Sub-TLV*. If the receiver does not support the *CRC* calculation, it might be possible, that a

If the *CRC* option is used, one side effect must be considered. Due to the fact, that Pdelay messages do not contain any *TLV*, a *CRC* protection of the related timestamps is not possible. If applications using a *CRC* for Follow\_Up together with a non-static Pdelay, unprotected Pdelay time values have to be mixed with protected Follow\_-

<span id="page-10-3"></span>**[PRS\_TS\_00028]** dThe message format, etc. shall be derived from [\[1,](#page-47-1) IEEE 802.1 AS] chapter 10. Media-independent layer specification and chapter 11. Media-dependent layer specification for full-duplex, point-to-point links, if not otherwise specified.c*[\(RS\\_-](#page-6-5)*

11 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

receiver just uses the given values, without evaluating the *CRC* itself.

Up time values, while calculating the value of the corresponding Time Base.

machines without Announce message recognition.c*[\(RS\\_TS\\_20048\)](#page-6-5)*

**Note:** AUTOSAR implementations shall not send those messages.

*[20048\)](#page-6-5)*

<span id="page-10-0"></span>**5.2 VLAN Support**

<span id="page-10-1"></span>**5.3 Message format**

*TLV*, which is succeeding the IEEE 802.1AS *TLV*.

*[TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*[\(RS\\_TS\\_20048\)](#page-6-5)*

a data area.

<span id="page-11-3"></span>**[PRS\_TS\_00181]** dThe byte order for multibyte values is Big Endian, which is equal to the byte order defined by [\[1,](#page-47-1) IEEE 802.1 AS].c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_-](#page-8-0)*

<span id="page-11-2"></span>**[PRS\_TS\_00061]** dIf [MessageCompliance](#page-45-0) is set to TRUE, Sync and Follow\_Up

The table below gives an overview, how an [\[1,](#page-47-1) IEEE 802.1 AS] conformant Sync looks

**flags** 2 6 Octet 0: 0x02, Octet

**correctionField** 8 8 0..281474976710655ns

5

12 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

1 0 0x10

2 2 44

domainNumber = 0

[1ns = 2ˆ16 = 0x0000

portIdentity from origin Time Aware End Station

0000 0001 0000]

SyncSequenceId = (UInteger16) (prevSyncSequenceId+1)

LogSyncInterval

1: 0x08

10 20 (PortIdentity)

1 33 (Integer8) current-

format shall be supported acc. to [\[1,](#page-47-1) IEEE 802.1 AS].c*[\(RS\\_TS\\_20048\)](#page-6-5)*

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 2

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 (UInteger16)

*[TS\\_20062\)](#page-8-0)*

like.

**length of the message**

**sourcePortIden-**

**logMessageInter-**

*Sync Message Fields [IEEE 802.1AS]*

**tity**

**val**

<span id="page-11-0"></span>**5.3.1 Header format**

<span id="page-11-1"></span>**5.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

**Note:** This implies one Time Domain (0).

*Sync Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

34 0 [refer Sync Message

Header]

domainNumber = 0

[1ns = 2ˆ16 = 0x0000

portIdentity from origin Time Aware End Station

0000 0001 0000]

SyncSequenceId

LogSyncInterval

preciseOriginTimestamp

information TLV

1: 0x08

10 20 (PortIdentity)

1 33 (Integer8) current-

34 0 [refer Follow\_Up Message Header]

10 34 (Timestamp)

32 44 refer Follow\_Up

4

The table below gives an overview, how an [\[1,](#page-47-1) IEEE 802.1 AS] conformant Follow\_Up

1 0 0x18

2 2 76

**reserved** 10 34 0

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 2

**High Nibble Low Nibble Octets Offset Value**

*Follow\_Up Message Fields [IEEE 802.1AS]*

*Follow\_Up information TLV [IEEE 802.1AS]*

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 UInteger16)

**flags** 2 6 Octet 0: 0x00, Octet

**correctionField** 8 8 0..281474976710655ns

5

13 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**Follow\_Up Message Header [IEEE 802.1AS]**

*Follow\_Up Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

**PTP Message**

**Header**

looks like.

**length of the message**

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**preciseOrigin-Timestamp**

**Follow\_Up information TLV**

**Header**

**tity**

**val**

4

3 7 1

2 14 0

12 16 0

4 28 0

1 0 0x10

2 2 44

<span id="page-13-1"></span>**[PRS\_TS\_00062]** dIf [MessageCompliance](#page-45-0) is set to FALSE, the Sync and Follow\_Up format shall be supported acc. to: Follow\_Up Message Header [AUTOSAR]and Sync Message Header [AUTOSAR]depending on configuration.c

<span id="page-13-2"></span>**[PRS\_TS\_00063]** dIf [MessageCompliance](#page-45-0) is set to FALSE, the Follow\_Up shall contain an AUTOSAR *TLV*, depending on configuration.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_-](#page-7-0)*

4 10 (Integer32) (

**High Nibble Low Nibble Octets Offset Value**

**organizationId** 3 4 0x0080c2

**tlvType** 2 0 3 **lengthField** 2 2 28

<span id="page-13-0"></span>**5.3.1.2 Sync and Follow\_Up acc. to AUTOSAR**

*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 2

**reserved** 1 5 0

**domainNumber** 1 4 (UInteger8)

**flags** 2 6 Octet 0: 0x02,

5

14 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**organizationSub-**

**cumulativeScaledRateOffset**

**gmTimeBaseIndi-**

**PhaseChange**

**scaledLastGm-FreqChange**

*[20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

**length of the message**

**Message Header [AUTOSAR]**

**transportSpecific message-**

*Sync Message Header [AUTOSAR]*

**type**

**Type**

**cator**

**lastGm-**

AUTOSAR FO R21-11

(RateRatio-1)\*2ˆ41)

domainNumber = 0..15

Octet 1: 0x08

10 20 (PortIdentity)

1 33 (Integer8) current-

Header]

2 2 76+10+Sum(Sub-TLVs)

1: 0x08

10 20 (PortIdentity)

domainNumber = 0..15

[1ns = 2ˆ16 = 0x0000

portIdentity from origin Time Aware End Station

0000 0001 0000]

SyncSequenceId

34 0 [refer Sync Message

1 0 0x18

4 **correctionField** 8 8 0..281474976710655ns

**reserved** 4 16 0

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 2

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 (UInteger16)

**flags** 2 6 Octet 0: 0x00, Octet

**correctionField** 8 8 0..281474976710655ns

5

15 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**reserved** 10 34 0

**sequenceId** 2 30 (UInteger16)

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**length of the message**

**sourcePortIden-**

**tity**

**Header**

**Sync Message Fields [AUTOSAR]**

*Follow\_Up Message Header [AUTOSAR]*

**type**

**transportSpecific message-**

**tity**

**val**

AUTOSAR FO R21-11

[1ns = 2ˆ16 = 0x0000

portIdentity from origin Time Aware End Station

0000 0001 0000]

SyncSequenceId = (UInteger16) (prevSyncSequenceId+1)

LogSyncInterval

LogSyncInterval

preciseOriginTimestamp

1 33 (Integer8) current-

34 0 [refer Follow\_Up Message Header]

44 [refer Follow\_Up

802.1AS]

4 10 (Integer32)((RateRatio-1) \*2ˆ41)

3 7 0x605676 [BCD coded

GlobalTimeEthTSyn]

information TLV]

10 34 (Timestamp)

3 7 1

2 14 0

12 16 0

4 28 0

4

32 + 10 + sum(Sub -TLVs)

**organizationId** 3 4 0x0080C2 [ IEEE

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 3

**length of the field** 2 0 6 + Sum(*Sub-TLVs*) **organizationId** 3 4 0x1A75FB [AUTOSAR]

**Type** 1 0 0x28 [Time secured]

5

16 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**tlvType** 2 0 3

**tlvType** 2 0 3 **length of the field** 2 2 28

**logMessageInter-**

**PTP Message**

**preciseOrigin-Timestamp**

**organizationSub-**

**cumulativeScale-**

**dRateOffset**

**gmTimeBaseIndicator**

**scaledLastGm-FreqChange**

**AUTOSAR TLV Header**

**organizationSub-**

**Type**

**lastGm-PhaseChange**

**Type**

**Follow\_Up information TLV**

**Header**

**Follow\_Up Message Fields [AUTOSAR]**

**Follow\_Up information TLV [IEEE 802.1AS]**

**Follow\_Up information TLV [AUTOSAR]**

**AUTOSAR TLV Sub-TLV: Time Secured**

**val**

message] BitMask 0x02 [domainNumber] BitMask 0x04 [correctionField] BitMask 0x08 [sourcePortIdentity]

BitMask 0x20

SyncToGTM = 0

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

4 **CRC\_Time\_Flags** 1 2 BitMask 0x01 [length of the

**CRC\_Time\_0** 1 3 0..255 **CRC\_Time\_1** 1 4 0..255

**High Nibble Low Nibble Octets Offset Value**

**CRC\_Status** 1 3 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 2

**Length** 1 1 2

**Type** 1 0 0x50[Status secured]

**Status** 1 2 BitMask 0x01 [SGW with

**Type** 1 0 0x51 [Status Not Secured]

5

17 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**AUTOSAR TLV Sub-TLV: Status Secured**

**AUTOSAR TLV Sub-TLV: Status Not Secured**

AUTOSAR FO R21-11

BitMask 0x10 [sequenceId]

[preciseOriginTimestamp] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToGTM = 0

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

4 **Status** 1 2 BitMask 0x01 [SGW with

**reserved** 1 3 0

**Length** 1 1 5 **UserDataLength** 1 2 1..3

**High Nibble Low Nibble Octets Offset Value**

**CRC\_UserData** 1 6 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 5 **UserDataLength** 1 2 1..3

**reserved** 1 6 0

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 17 **OfsTimeDomain** 1 2 16..31

**Type** 1 0 0x60[UserData secured]

**Type** 1 0 0x61 [UserData not secured]

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**Type** 1 0 0x44 [OFS secured]

**OfsTimeSec** 6 3 0..281474976710655s

5

18 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**OfsTimeNSec** 4 9 0..999999999ns

**AUTOSAR TLV Sub-TLV: UserData Secured**

**AUTOSAR TLV Sub-TLV: UserData Not Secured**

**AUTOSAR TLV Sub-TLV: OFS Secured**

SyncToGTM = 0

SyncToGTM = 0

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

4 **Status** 1 13 BitMask 0x01 [SGW with

**UserDataLength** 1 14 0..3 (default: 0) **UserByte\_0** 1 15 0..255 (default: 0) **UserByte\_1** 1 16 0..255 (default: 0) **UserByte\_2** 1 17 0..255 (default: 0)

**Type** 1 0 0x34 [OFS not secured]

**OfsTimeSec** 6 3 0..281474976710655s

**Status** 1 13 BitMask 0x01 [SGW with

**OfsTimeNSec** 4 9 0..999999999ns

**UserDataLength** 1 14 0..3 (default: 0) **UserByte\_0** 1 15 0..255 (default: 0) **UserByte\_1** 1 16 0..255 (default: 0) **UserByte\_2** 1 17 0..255 (default: 0)

19 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**reserved** 1 18 0

**CRC\_OFS** 1 18 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 17 **OfsTimeDomain** 1 2 16..31

**AUTOSAR TLV Sub-TLV: OFS Not Secured**

<span id="page-19-0"></span>**5.3.1.3 Follow\_Up Message Header [AUTOSAR]**

*[20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-19-1"></span>**5.3.1.4 AUTOSAR** *TLV* **Header**

*[RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*[TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*[RS\\_TS\\_20062\)](#page-8-0)*

*[RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-19-2"></span>**5.3.1.5 AUTOSAR TLV Sub-TLVs**

<span id="page-19-5"></span>**[PRS\_TS\_00066]** dThe messageLength of the Follow\_Up Message Header has to be adapted according to the length of all existing *TLVs*.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_-](#page-7-0)*

<span id="page-19-6"></span>**[PRS\_TS\_00067]** dThe AUTOSAR *TLV* Header has a multiplicity of 1.c*[\(RS\\_TS\\_20048,](#page-6-5)*

<span id="page-19-7"></span>**[PRS\_TS\_00068]** dIf an AUTOSAR *TLV* Header exists, at least one AUTOSAR *Sub-*

<span id="page-19-8"></span>**[PRS\_TS\_00069]** dIf an AUTOSAR *TLV* Header exists, the lengthField shall be adapted according the number of existing AUTOSAR *Sub-TLVs*.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_-](#page-7-0)*

<span id="page-19-9"></span>**[PRS\_TS\_00070]** dIf an AUTOSAR *Sub-TLV* exists, it shall be placed after the

<span id="page-19-10"></span>**[PRS\_TS\_00071]** dIf more than one AUTOSAR *Sub-TLV* exists, each *Sub-TLV* shall be placed after the preceding *Sub-TLV* without gaps.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0)*

<span id="page-19-11"></span>**[PRS\_TS\_00072]** dIf more than one AUTOSAR *Sub-TLV* exists, the positon of each

<span id="page-19-13"></span>**[PRS\_TS\_00074]** dThe AUTOSAR *Sub-TLV*: Time Secured has a multiplicity of 1 and

<span id="page-19-12"></span>**[PRS\_TS\_00075]** dIf [MessageCompliance](#page-45-0) is FALSE and [TLVFollowUpTimeSub-](#page-46-1)[TLV](#page-46-1) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*: Time Secured.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-19-14"></span>**[PRS\_TS\_00076]** dThe AUTOSAR *Sub-TLV*: Status has a multiplicity of 1 and can either be *CRC* protected (Status Secured) or not (Status Not Secured).c*[\(RS\\_TS\\_20061,](#page-7-0)*

20 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

is only available, if *CRC* protection is required.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*TLV* must exist as well.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

AUTOSAR *TLV* Header.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*Sub-TLV* is arbitrary.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-19-4"></span>**5.3.1.7 AUTOSAR** *TLV Sub-TLV***: Status Secured / Not Secured**

<span id="page-19-3"></span>**5.3.1.6 AUTOSAR** *TLV Sub-TLV***: Time Secured**

<span id="page-20-2"></span>**[PRS\_TS\_00077]** dIf [MessageCompliance](#page-45-0) is set to FALSE and [TLVFollowUpSta](#page-46-2)[tusSubTLV](#page-46-2) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*: Status.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-20-5"></span>**[PRS\_TS\_00078]** dThe AUTOSAR *Sub-TLV*: UserData has a multiplicity of 1 and can either be *CRC* protected (UserData Secured) or not (UserData Not Secured).c*[\(RS\\_-](#page-7-0)*

<span id="page-20-3"></span>**[PRS\_TS\_00079]** dIf [MessageCompliance](#page-45-0) is set to FALSE and Follow\_Up TLV User Data configuration is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*: UserData.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_-](#page-7-0)*

<span id="page-20-6"></span>**[PRS\_TS\_00081]** dThe AUTOSAR *Sub-TLV*: UserData shall be read from the current

<span id="page-20-7"></span>**[PRS\_TS\_00082]** dThe AUTOSAR *Sub-TLV*: UserData shall be written to the next out-

<span id="page-20-8"></span>**[PRS\_TS\_00084]** dThe AUTOSAR *Sub-TLV*: OFS has a multiplicity of 16 and can either be *CRC* protected (OFS Secured) or not (OFS Not Secured).c*[\(RS\\_TS\\_20061,](#page-7-0)*

<span id="page-20-9"></span>**[PRS\_TS\_00085]** dThe element OfsTimeDomain of the AUTOSAR *Sub-TLV*: OFS shall contain the Offset Time Domain identifier, which is in a range between 16 and

**Note:** Compared to CAN and FlexRay, Ethernet does need any optimization on pay-

<span id="page-20-4"></span>**[PRS\_TS\_00086]** dIf [MessageCompliance](#page-45-0) is set to FALSE and [TSynTLVFol](#page-46-3)[lowUpOFSSubTLV](#page-46-3) is set to TRUE, the Time Master shall send a Follow\_Up, which contains at least one AUTOSAR *Sub-TLV*: OFS.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0)*

<span id="page-20-10"></span>**[PRS\_TS\_00088]** dThe User Data of the AUTOSAR *Sub-TLV*: OFS shall be read from

<span id="page-20-11"></span>**[PRS\_TS\_00089]** dThe User Data of the AUTOSAR *Sub-TLV*: OFS shall be written to

21 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

an incoming message consistently.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

an outgoing message consistently.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-20-0"></span>**5.3.1.8 AUTOSAR** *TLV Sub-TLV***: UserData Secured / Not Secured**

incoming message consistently.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-20-1"></span>**5.3.1.9 AUTOSAR** *TLV Sub-TLV***: OFS Secured / Not Secured**

going message consistently.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*[TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*[TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

*[RS\\_TS\\_20062\)](#page-8-0)*

*[RS\\_TS\\_20062\)](#page-8-0)*

load bytes on bit-level.

31.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-0)*

<span id="page-21-0"></span>**5.3.2 Body/Payload format**

Refer to [\[1,](#page-47-1) IEEE 802.1 AS].

<span id="page-21-2"></span>**5.4 Message types**

<span id="page-21-3"></span>**5.4.1 Data Messages**

Refer to [\[1,](#page-47-1) IEEE 802.1 AS].

Refer to [\[1,](#page-47-1) IEEE 802.1 AS].

<span id="page-21-4"></span>**5.4.2 Control Messages**

Refer to [\[1,](#page-47-1) IEEE 802.1 AS].

<span id="page-21-5"></span>**5.5 Services / Commands**

Placeholder for upcoming Autosar releases.

22 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-21-1"></span>**5.3.3 Data Types**

Placeholder for upcoming Autosar releases.

<span id="page-22-0"></span>**5.6 Sequences (lower layer)**

Measurement (Pdelay)

Time Slave initiates the Pdelay measurement

*[RS\\_TS\\_20066\)](#page-8-1)*

Pdelay\_Req before.

<span id="page-22-1"></span>**5.6.1 Pdelay Protocol for Latency Calculation**

**Figure 5.1: Propagation Delay Measurement (Pdelay)**

• or runtime-based values calculated by Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up according to Figure 5.1: Propagation Delay

depending on configuration of [GlobalTimeTxPdelayReqPeriod](#page-44-4)c*[\(RS\\_TS\\_20048,](#page-6-5)*

**Note:**: Due to the limitation [1] and [3] [1.2.2](#page-5-1) "Limitations", it is sufficient that only the

<span id="page-22-4"></span>**[PRS\_TS\_00154]** dIf [GlobalTimeTxPdelayReqPeriod](#page-44-4) is not equal to 0 and if the Pdelay latency calculation result exceeds [PdelayLatencyThreshold](#page-44-5), the measured value shall be discarded and the previous value shall be kept.c*[\(RS\\_TS\\_20048\)](#page-6-5)*

<span id="page-22-3"></span>**[PRS\_TS\_00004]** dA Pdelay\_Resp timeout or incomplete Pdelay protocol shall stop the latency calculation algorithm. In such cases, the device shall use the latest suc-

**Note:** A timeout is detected, when sending the next subsequent Pdelay\_Req before receiving the Pdelay\_Resp resp. Pdelay\_Resp\_Follow\_Up belonging to the

23 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-22-2"></span>**[PRS\_TS\_00003]** dThe Time Sync module shall use for latency calculation

• either static Pdelay values (GlobalTimePropagationDelay)

cessful calculated latency value.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20051\)](#page-7-1)*

<span id="page-23-4"></span>**[PRS\_TS\_00164]** dTime Master and Time Slave shall observe the Pdelay timeout as given by PdelayRespAndRespFollowUpTimeout , if a Pdelay\_Req has been transmitted (waiting for Pdelay\_Resp) or if a Pdelay\_Resp has been received (waiting for Pdelay\_Resp\_Follow\_Up). A value of 0 deactivates this timeout observa-

<span id="page-23-5"></span>**[PRS\_TS\_00210]** dIf a reception timeout occurs (refer to [\[PRS\\_TS\\_00164\]](#page-23-4)), any received Pdelay\_Resp resp Pdelay\_Resp\_Follow\_Up shall be ignored, until a new

<span id="page-23-6"></span>**[PRS\_TS\_00140]** dIf [GlobalTimeTxPdelayReqPeriod](#page-44-4) equals 0, Time Master and Time Slave shall not measure the propagation delay. The Time Slave shall use a static value [GlobalTimePropagationDelay](#page-45-1) as propagation delay instead.c*[\(RS\\_-](#page-8-1)*

**Note:** Since [GlobalTimeTxPdelayReqPeriod](#page-44-4) is ECU specific, neither a Time Master nor all Time Slaves have to measure the propagation delay. Global Time Synchronization in AUTOSAR does yet not define dynamic reconfiguration or backup strategies that will reassign the role as Time Master, therefore propagation delay measurements make currently no sense for a Time Master (although a Time Master shall be able to

<span id="page-23-1"></span>**[PRS\_TS\_00141]** dIf [GlobalTimeTxPdelayReqPeriod](#page-44-4) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay using Pdelay\_- Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up as defined in [\[1,](#page-47-1) IEEE802.1 AS] chapter 11.1.2 "Propagation delay measurement".c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-1)*

<span id="page-23-3"></span>**[PRS\_TS\_00149]** dIf [GlobalTimeTxPdelayReqPeriod](#page-44-4) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay only on that Time Domain with the lowest Time Domain ID and shall use this value to adjust all

**Note:** There is no need to measure the propagation delay for all Time Domains, because the same value is expected. This requirement ensures also the usage of Time

<span id="page-23-2"></span>**[PRS\_TS\_00142]** dIf [GlobalTimeTxPdelayReqPeriod](#page-44-4) is greater than 0,Global-TimePropagationDelay shall be used as default value for the propagation delay, until first valid propagation delay has been measured.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-1)*

<span id="page-23-0"></span>**[PRS\_TS\_00011]** dIf [GlobalTimeTxPdelayReqPeriod](#page-44-4) is greater than 0, Time Master and Time Slave shall periodically transmit Pdelay\_Req for latency calculation with the cycle [GlobalTimeTxPdelayReqPeriod](#page-44-4) as defined in [\[1,](#page-47-1) IEEE 802.1 AS] chapter 11.1.2 "Propagation delay measurement".c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-1)*

**Note:** [GlobalTimePdelayRespEnable](#page-45-2) allows disabling of Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up, if no Pdelay\_Req is expected to be received, i.e. for the Time Master, if all Time Slaves have set [GlobalTimeTxPdelayReqPeriod](#page-44-4) to 0 or for any Time Slave if the Time Master has set [GlobalTimeTxPdelayReqPeriod](#page-44-4) to

24 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

Pdelay\_Req has been sent.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20051\)](#page-7-1)*

tion.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20051\)](#page-7-1)*

handle Pdelay\_Req initiated by a Time Slave).

corresponding Time Bases.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-1)*

Domain 0 for Pdelay, to be compatible to [\[1,](#page-47-1) IEEE 802.1 AS].

*[TS\\_20066\)](#page-8-1)*

0.

<span id="page-24-6"></span>**[PRS\_TS\_00012]** dIf [GlobalTimePdelayRespEnable](#page-45-2) is set to TRUE, Time Master and Time Slave shall react to Pdelay\_Req by transmitting Pdelay\_Resp for latency calculation as defined in [\[1,](#page-47-1) IEEE 802.1 AS] chapter 11.1.2 "Propagation delay mea-

<span id="page-24-8"></span>**[PRS\_TS\_00143]** dIf GlobalTimePdelayRespEnable is set to FALSE, Pdelay\_-

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Time Base then he is the Global Time master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs, an ECU could be Time Master (or even

<span id="page-24-4"></span>**[PRS\_TS\_00050]** dThe Time Master shall support the transmission of Sync and Follow\_Up according as well as the transmission and reception of Pdelay\_Req, Pde-

<span id="page-24-3"></span>**[PRS\_TS\_00016]** dThe Time Master shall periodically transmit Sync with the cycle [GlobalTimeTxPeriod](#page-45-3) as defined in [\[1,](#page-47-1) IEEE 802.1 AS] chapter 11.1.3 "Transport of time-synchronization information", if the GLOBAL\_TIME\_BASE bit within the time-BaseStatus, which is read from the corresponding Time Base, is set and [Global-](#page-45-3)

<span id="page-24-7"></span>**[PRS\_TS\_00018]** dThe preciseOriginTimestamp as calculated above, shall be used in the transmission of the Follow\_Up as defined in [\[1,](#page-47-1) IEEE 802.1 AS] chapter

<span id="page-24-5"></span>**[PRS\_TS\_00186]** dIf multiple frames are triggered at the same time, the frames shall

25 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

11.1.3 "Transport of time-synchronization information".c*[\(RS\\_TS\\_20048\)](#page-6-5)*

Global Time Master) for one Time Base and Time Slave for another Time Base.

lay\_Resp and Pdelay\_Resp\_Follow\_Up.c*[\(RS\\_TS\\_20047,](#page-6-6) [RS\\_TS\\_20048\)](#page-6-5)*

Resp and Pdelay\_Resp\_Follow\_Up shall be omitted.c*[\(RS\\_TS\\_20066\)](#page-8-1)*

surement".c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-1)*

munication network, being a source for this Time Base.

[TimeTxPeriod](#page-45-3) is not 0.c*[\(RS\\_TS\\_20047,](#page-6-6) [RS\\_TS\\_20048\)](#page-6-5)*

<span id="page-24-0"></span>**5.6.2 Acting as Time Master**

<span id="page-24-1"></span>**5.6.2.1 Message Processing**

<span id="page-24-2"></span>**5.6.2.1.1 Frame Debouncing**

be sent in the following order:

1. Sync

2. Follow\_Up

3. Pdelay\_Req

4. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up

<span id="page-25-0"></span>**5.6.2.2 Message Field Calculation and Assembling**

<span id="page-25-5"></span>**[PRS\_TS\_00092]** dIf [MessageCompliance](#page-45-0) is set to FALSE, a Time Master shall add an *AUTOSAR TLV* to the Follow\_Up frame.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0) [RS\\_-](#page-8-2)*

<span id="page-25-4"></span>**[PRS\_TS\_00091]** dIf [MessageCompliance](#page-45-0) is set to FALSE, CRC\_SUPPORT shall be

<span id="page-25-6"></span>**[PRS\_TS\_00093]** dDepending on CRC\_SUPPORT the Follow\_Up.TLV[AUTOSAR].-

0x28 *Sub-TLV*: Time Secured is *CRC* secured

0x50 *Sub-TLV*: Status is *CRC* secured

0x60 *Sub-TLV*: UserData is *CRC* secured

0x44 *Sub-TLV*: OFS is *CRC* secured

<span id="page-25-3"></span>**[PRS\_TS\_00094]** dThe *SGW* value (Time Gateway synchronization status) shall be mapped to the Status element of the *AUTOSAR Sub-TLV*: Status resp. the *AUTOSAR Sub-TLV*: OFS. If the SYNC\_TO\_GATEWAY is set, the *SGW* value shall be *SyncToSub-*

<span id="page-25-7"></span>**[PRS\_TS\_00095]** dThe Time Master of an Offset Time Base shall send the "second" part of the Offset Time Base value via the OfsTimeSec element of the corresponding AUTOSAR *Sub-TLV*: OFS and the "nanosecond" part of the Offset Time Base value via the OfsTimeNSec element of the corresponding AUTOSAR *Sub-TLV*: OFSc*[\(RS\\_-](#page-8-2)*

26 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

*Domain*. Otherwise, it shall be *SyncToGTM*.c*[\(RS\\_TS\\_20052,](#page-7-2) [RS\\_TS\\_20054\)](#page-7-3)*

Sub-TLV.Type

CRC\_SUPPORTED CRC\_NOT\_SUPPORTED

n.a.

0x51 *Sub-TLV*: Status is not *CRC* secured

0x61 *Sub-TLV*: UserData is not *CRC* secured

0x34 *Sub-TLV*: OFS is not *CRC* secured

c*[\(RS\\_TS\\_20047\)](#page-6-6)*

*[TS\\_20063\)](#page-8-2)*

considered.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

[GlobalTimeTxCrcSe](#page-46-4)[cured](#page-46-4)

<span id="page-25-1"></span>**5.6.2.2.1 SGW Calculation**

<span id="page-25-2"></span>**5.6.2.2.2 OFS Calculation**

*[TS\\_20063\)](#page-8-2)*

Sub-TLV.Type shall be:c*[\(RS\\_TS\\_20061\)](#page-7-0)*

Follow\_Up Message Header [IEEE 802.1AS]

<span id="page-26-2"></span>**[PRS\_TS\_00097]** dThe DataID shall be calculated as: DataID = DataIDList [Follow\_Up.sequenceId mod 16], where DataIDList is given by configuration

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-26-5"></span>**[PRS\_TS\_00182]** dIf applying the *CRC* calculation on multibyte values, the byte order shall be such, that the byte containing the most significant bit of the value shall be used

<span id="page-26-6"></span>**[PRS\_TS\_00184]** dIf applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset

<span id="page-26-3"></span>**[PRS\_TS\_00098]** dIf [GlobalTimeTxCrcSecured](#page-46-4) is CRC\_SUPPORTED, the Time Master shall write the contents of [CrcTimeFlagsTxSecured](#page-46-5) to CRC\_Time\_Flags

Header

BitMask 0x20 n.a. CRCPrecise -

<span id="page-26-4"></span>**[PRS\_TS\_00099]** dIf CrcTimeFlagsTxSecured is supported, the Time Master shall calculate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_- Flags itself, the contents of the dependent fields as defined in [CrcTimeFlagsTxSe](#page-46-5)[cured](#page-46-5) acc. to the rule in the table below and the DataID. The data elements used for

2. the domainNumber inside the Follow\_Up Message Header, if CRC\_Time\_-

27 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

BitMask 0x01 CRCMessageLength n.a. BitMask 0x02 CRCDomainNumber n.a. BitMask 0x04 [CrcCorrectionField](#page-45-4) n.a. BitMask 0x08 CRCSourcePortIdentity n.a. BitMask 0x10 CRCSequenceIdentity n.a.

[CrcTimeFlagsTxSecured](#page-46-5) contents:

Follow\_Up Message Field

OriginTimestamp

<span id="page-26-0"></span>**5.6.2.2.3 CRC Calculation**

first.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

for the Follow\_Up.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

shall be used first.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

acc. to the following rule.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

of data elements of Time Synchronization messages.

<span id="page-26-1"></span>**5.6.2.2.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

CRC\_Time\_Flags Follow\_Up Message

the calculation of the CRC shall apply the following order:

1. the value of CRC\_Time\_Flags

Flags contains BitMask *0x02*

*For* CRC\_Time\_0 *calculation considered contents:*

3. the sourcePortIdentity inside the Follow\_Up Message Header, if

4. the preciseOriginTimestamp inside the Follow\_Up Message Field, if

Follow\_Up **Message Header**

BitMask 0x01 n.a. n.a. BitMask 0x02 CRCDomainNumber n.a. BitMask 0x04 n.a. n.a. BitMask 0x08 CRCSourcePortIdentity n.a. BitMask 0x10 n.a. n.a. BitMask 0x20 n.a. CRCPrecise -

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

**Note:** CRC\_Time\_Flags is having the same value like the configuration item [Crc-](#page-46-5)[TimeFlagsTxSecured](#page-46-5), whereas the resulting *CRC* of the dependent items remains

<span id="page-27-0"></span>**[PRS\_TS\_00100]** dIf [GlobalTimeTxCrcSecured](#page-46-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [Crc-](#page-46-5)[TimeFlagsTxSecured](#page-46-5) acc. to the rule in the table below and the DataID. The data

2. the *messageLength* inside the Follow\_Up Message Header, if CRC\_Time\_-

3. the [CrcCorrectionField](#page-45-4) inside the Follow\_Up Message Header, if

4. the sequenceId inside the Follow\_Up Message Header, if CRC\_Time\_-

28 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

elements used for the calculation of the *CRC* shall apply the following order:

*CRC\_Time\_Flags*contains BitMask *0x08*

*CRC\_Time\_Flags* contains BitMask *0x20*

5. the DataID

**If** CRC\_Time\_Flags **is set to 1**

network wide unchanged.

1. the value of CRC\_Time\_Flags

Flags contains BitMask 0x01

Flags contains BitMask 0x10

5. the DataID

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

CRC\_Time\_Flags contains BitMask 0x04

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

AUTOSAR FO R21-11

Follow\_Up **Message Field**

OriginTimestamp

**For** CRC\_Time\_1 **calculation considered contents:**

Follow\_Up **Message Header**

**Note:** CRC\_Time\_Flags has the same value as the configuration item [CrcTime-](#page-46-5)

<span id="page-28-4"></span>**[PRS\_TS\_00101]** dIf [GlobalTimeTxCrcSecured](#page-46-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_STATUS by considering the contents

<span id="page-28-5"></span>**[PRS\_TS\_00102]** dIf [GlobalTimeTxCrcSecured](#page-46-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID

<span id="page-28-6"></span>**[PRS\_TS\_00103]** dIf [GlobalTimeTxCrcSecured](#page-46-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID (in this order).c

<span id="page-28-7"></span>**[PRS\_TS\_00187]** dThe Sequence Counter (sequenceId) of a Sync and Pdelay\_-

29 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-28-0"></span>**5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured**

of Status and DataID (in this order).c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-28-2"></span>**5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0) [RS\\_TS\\_20063\)](#page-8-2)*

<span id="page-28-3"></span>**5.6.2.2.4 Sequence Counter (sequenceId) Calculation**

Req message shall be initialized with 0.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-28-1"></span>**5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

BitMask 0x01 messageLength n.a. BitMask 0x02 n.a. n.a. BitMask 0x04 [CrcCorrectionField](#page-45-4). n.a. BitMask 0x08 n.a. n.a. BitMask 0x10 sequenceId n.a. BitMask 0x20 n.a. n.a. BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

**If** CRC\_Time\_Flags **is set to 1**

[FlagsTxSecured](#page-46-5).

(in this order).c*[\(RS\\_TS\\_20061\)](#page-7-0)*

AUTOSAR FO R21-11

Follow\_Up **Message Field**

<span id="page-29-5"></span>**[PRS\_TS\_00188]** dThe Peer Delay Initiator shall increment the Sequence Counter of a Pdelay\_Req message by 1 on each transmission request for a Pdelay\_Req message. The Sequence Counter shall wrap around at 65535 to 0 again.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-29-6"></span>**[PRS\_TS\_00189]** dThe Time Master shall increment the Sequence Counter of a Sync message by 1 on each transmission request for a Sync message of a given Time Domain. The Sequence Counter shall wrap around at 65535 to 0 again.c*[\(RS\\_TS\\_-](#page-7-0)*

<span id="page-29-7"></span>**[PRS\_TS\_00190]** dThe Time Master shall set the Sequence Counter (sequenceId) value for a Follow\_Up message to the Sequence Counter (sequenceId) value of the

<span id="page-29-8"></span>**[PRS\_TS\_00191]** dThe Peer Delay Responder shall set the Sequence Counter (sequenceId) value for a Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up message to the Sequence Counter (sequenceId) value of the corresponding Pdelay\_Req mes-

<span id="page-29-4"></span>**[PRS\_TS\_00104]** dFor each transmission of a Time Synchronization message, the

2. If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp and Mes-

For 4: Calculate *CRC* (configuration dependent) and copy all data to the appropriate position within the related messagec*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0) [RS\\_TS\\_20063\)](#page-8-2)*

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

<span id="page-29-3"></span>**[PRS\_TS\_00023]** dThe Time Slave shall support the reception of Sync and Follow\_Up according [\[1,](#page-47-1) IEEE 802.1 AS] as well as the transmission and reception of Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up,

30 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

segment of a communication network, being a consumer for this Time Base .

[\[PRS\\_TS\\_00140\]](#page-23-6), [\[PRS\\_TS\\_00141\]](#page-23-1),[\[PRS\\_TS\\_00004\]](#page-22-3).c*[\(RS\\_TS\\_20048\)](#page-6-5)*

Time Synchronization module shall assemble the message as follows:

4. If Follow\_Up: Calculate AUTOSAR *TLV* (configuration dependent)

sage Header inclusive [CrcCorrectionField](#page-45-4)

corresponding Sync message.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

*[20061\)](#page-7-0)*

sage.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-29-0"></span>**5.6.2.2.5 Message Assembling**

1. If Sync: Calculate Message Header

3. If Follow\_Up: Calculate IEEE *TLV*

<span id="page-29-1"></span>**5.6.3 Acting as Time Slave**

<span id="page-29-2"></span>**5.6.3.1 Message processing**

<span id="page-30-1"></span>**[PRS\_TS\_00025]** dFor each configured Time Slave the Ethernet module shall observe the reception timeout [GlobalTimeFollowUpTimeout](#page-45-5) between the Sync and its Follow\_Up. If the reception timeout occurs, the sequence shall be reset (i.e. waiting for a new Sync). A value of 0 deactivates this timeout observation.c*[\(RS\\_TS\\_20048,](#page-6-5)*

**Note:** A timeout is detected when receiving the next subsequent Sync before receiving the Follow\_Up belonging to the Sync before. The general timeout monitoring for the Time Base update is located in the Implementation of Time Synchronization and not in

<span id="page-30-2"></span>**[PRS\_TS\_00105]** dIf [MessageCompliance](#page-45-0) is set to FALSE, RxCrcValidated

<span id="page-30-3"></span>**[PRS\_TS\_00106]** dIf [MessageCompliance](#page-45-0) is set to FALSE, a Time Slave shall check if an AUTOSAR *TLV* in the Follow\_Up frame exists.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0)*

<span id="page-30-4"></span>**[PRS\_TS\_00107]** dThe *CRC* of the Follow\_Up *TLV* shall be validated, depending on [RxCrcValidated](#page-45-6) and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type acc. to:c

[RxCrcValidated](#page-45-6) CRC\_VALIDATED CRC\_NOT\_VALIDATED 0x28 Sub-TLV: Time Secured is CRC secured

> 0x50 Sub-TLV: Status is CRC secured

0x60 Sub-TLV: UserData is CRC secured

0x44 Sub-TLV: OFS is CRC secured

<span id="page-30-5"></span>**[PRS\_TS\_00108]** dThe *CRC* of the Follow\_Up *TLV* shall be ignored, if [RxCrcVal](#page-45-6)[idated](#page-45-6) is set to CRC\_IGNORED and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.-

> 0x28 Sub-TLV: Time Secured is CRC secured

> > 5

31 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

Sub-TLV.Type

Type contains any of the following defined values:c*[\(RS\\_TS\\_20061\)](#page-7-0)*

[RxCrcValidated](#page-45-6) CRC\_IGNORED

<span id="page-30-0"></span>**5.6.3.2 Message Field Validation and Disassembling**

shall be considered.c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0) [RS\\_TS\\_20063\)](#page-8-2)*

*[RS\\_TS\\_20051\)](#page-7-1)*

*[RS\\_TS\\_20063\)](#page-8-2)*

*[\(RS\\_TS\\_20061\)](#page-7-0)*

the provider modules.

AUTOSAR FO R21-11

Sub-TLV.Type

n.a.

0x51 Sub-TLV: Status is not CRC secured

0x61 Sub-TLV: UserData is not CRC secured

0x34 Sub-TLV: OFS is not CRC secured

n.a.

Sub-TLV.Type

CRC shall be validated CRC shall not be validated

4 0x50 Sub-TLV: Status is CRC secured

0x60 Sub-TLV: UserData is CRC secured

0x44 Sub-TLV: OFS is CRC secured

<span id="page-31-4"></span>**[PRS\_TS\_00109]** dThe *CRC* of the Follow\_Up *TLV* shall be either validated or not validated, if [RxCrcValidated](#page-45-6) is set to CRC\_OPTIONAL and the Follow\_Up.TLV [AUTOSAR].Sub-TLV.Type contains any of the following defined values:c*[\(RS\\_TS\\_-](#page-7-0)*

> 0x28 Sub-TLV: Time Secured is CRC secured

> 0x50 Sub-TLV: Status is CRC secured

0x60 Sub-TLV: UserData is CRC secured

0x44 Sub-TLV: OFS is CRC secured

<span id="page-31-2"></span>**[PRS\_TS\_00211]** dIf [MessageCompliance](#page-45-0) is set to TRUE the SYNC\_TO\_GATEWAY bit

<span id="page-31-1"></span>**[PRS\_TS\_00156]** dFor a Synchronized Time Base and if [MessageCompliance](#page-45-0) is set to FALSE the *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of the *AUTOSAR Sub-TLV*: Status if an *AUTOSAR TLV* in the Follow\_Up message exists and if this *Sub-TLV* is part of the *AUTOSAR TLV*. If the SGW value is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within time-BaseStatus shall be set to one. Otherwise, it shall be set to zero.c*[\(RS\\_TS\\_20054\)](#page-7-3)*

**Note**: Since a Global Time Master will not set the Time Gateway synchronization status to SYNC\_TO\_GATEWAY it is superfluous to transmit an *AUTOSAR Sub-TLV*: Status in

<span id="page-31-3"></span>**[PRS\_TS\_00212]** dIf [MessageCompliance](#page-45-0) is set to FALSE and if an *AUTOSAR Sub-TLV:* Status in the Follow\_Up message does not exist, the SYNC\_TO\_GATEWAY bit

32 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

within timeBaseStatus shall be set to zero.c*[\(RS\\_TS\\_20054\)](#page-7-3)*

within timeBaseStatus shall be set to zero.c*[\(RS\\_TS\\_20054\)](#page-7-3)*

[RxCrcValidated](#page-45-6) CRC\_OPTIONAL

*[20061\)](#page-7-0)*

<span id="page-31-0"></span>**5.6.3.2.1 SGW Calculation**

this case.

AUTOSAR FO R21-11

0x51 Sub-TLV: Status is not CRC secured

0x61 Sub-TLV: UserData is not CRC secured

0x34 Sub-TLV: OFS is not CRC secured

n.a.

0x51 Sub-TLV: Status is not CRC secured

0x61 Sub-TLV: UserData is not CRC secured

0x34 Sub-TLV: OFS is not CRC secured

<span id="page-32-3"></span>**[PRS\_TS\_00213]** dIf [MessageCompliance](#page-45-0) is set to FALSE and if an *AUTOSAR TLV* in the Follow\_Up message exists the *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of each *AUTOSAR Sub-TLV*: OFS that is part of the *AUTOSAR TLV*. If the *SGW* value is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to one. Otherwise, it

<span id="page-32-8"></span>**[PRS\_TS\_00110]** dThe Time Slave of an Offset Time Base shall calculate the Offset Time Base from the OfsTimeSec element of the corresponding AUTOSAR *Sub-TLV*: OFS and the OfsTimeNSec element of the corresponding AUTOSAR *Sub-TLV*: OFS.c

<span id="page-32-4"></span>**[PRS\_TS\_00112]** dThe DataID shall be calculated as: DataID = DataIDList [Follow\_Up.sequenceId mod 16], where DataIDList is given by configuration

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-32-6"></span>**[PRS\_TS\_00183]** dIf applying the *CRC* calculation on multibyte values, the byte order shall be such that the byte containing the most significant bit of the value shall be used

<span id="page-32-7"></span>**[PRS\_TS\_00185]** dIf applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset

<span id="page-32-5"></span>**[PRS\_TS\_00157]** dIf [RxCrcValidated](#page-45-6) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* as defined in [CrcFlagsRxValidated](#page-45-7)

Header

5

33 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[CrcMessageLength](#page-45-8) messageLength n.a. [CrcDomainNumber](#page-45-9) domainNumber n.a.

Validate if [CrcFlagsRxValidated](#page-45-7) element is set to TRUE:

Follow\_Up Message Field

shall be set to zero.c*[\(RS\\_TS\\_20054\)](#page-7-3)*

<span id="page-32-0"></span>**5.6.3.2.2 OFS Calculation**

<span id="page-32-1"></span>**5.6.3.2.3 CRC Validation**

first.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

for the Follow\_Up.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

shall be used first.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

acc. to the following rule.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

of data elements of Time Synchronization messages.

<span id="page-32-2"></span>**5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured**

Element Follow\_Up Message

*[\(RS\\_TS\\_20063\)](#page-8-2)*

n.a. preciseOriginTimes-

4

<span id="page-33-0"></span>**[PRS\_TS\_00113]** dIf [RxCrcValidated](#page-45-6) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, , the Time Slave shall validate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-45-7) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus validation of the *CRC* shall apply the

2. the domainNumber inside the Follow\_Up Message Header, if [CrcDomain-](#page-45-9)

3. the preciseOriginTimestamp inside the Follow\_Up Message Field, if [Crc-](#page-46-8)

5. the sourcePortIdentity inside the Follow\_Up Message Header, if [Crc-](#page-46-6)

Follow\_Up Message Header

[CrcMessageLength](#page-45-8) n.a. n.a. [CrcDomainNumber](#page-45-9) domainNumber n.a. [CrcCorrectionField](#page-45-4) n.a. n.a. [CrcSourcePortIdentity](#page-46-6) sourcePortIdentity n.a.

[CrcSequenceId](#page-46-7) n.a. n.a.

<span id="page-33-1"></span>**[PRS\_TS\_00114]** dIf [RxCrcValidated](#page-45-6) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-45-7) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus validation of the *CRC* shall apply the

34 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

For CRC\_Time\_0 verification required contents:

n.a. preciseOriginTimes-

[CrcCorrectionField](#page-45-4) [CrcCorrectionField](#page-45-4) n.a. [CrcSourcePortIdentity](#page-46-6) sourcePortIdentity n.a.

CrcPrecise - OriginTimestamp

1. the value of CRC\_Time\_Flags

[PreciseOriginTimestamp](#page-46-8)is set to TRUE

4. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-32-4))

[SourcePortIdentity](#page-46-6) is set to TRUE

[Number](#page-45-9) is set to TRUE

following order:

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

following order:

If [CrcFlagsRxValidated](#page-45-7) element is set to TRUE:

> CrcPrecise - OriginTimestamp

1. the value of CRC\_Time\_Flags

[CrcSequenceId](#page-46-7) sequenceId n.a.

AUTOSAR FO R21-11

tamp

Follow\_Up Message Field

tamp

For CRC\_Time\_1 verification required contents:

n.a. n.a.

2. the messageLength inside the Follow\_Up Message Header, if [CrcMessage-](#page-45-8)

3. the [CrcCorrectionField](#page-45-4) inside the Follow\_Up Message Header, if [Crc-](#page-45-4)

4. the sequenceId inside the Follow\_Up Message Field, if [CrcSequenceId](#page-46-7) is

Follow\_Up Message Header

[CrcMessageLength](#page-45-8) messageLength n.a. [CrcDomainNumber](#page-45-9) n.a. n.a. [CrcCorrectionField](#page-45-4) [CrcCorrectionField](#page-45-4) n.a. [CrcSourcePortIdentity](#page-46-6) n.a. n.a.

[CrcSequenceId](#page-46-7) sequenceId n.a.

<span id="page-34-3"></span>**[PRS\_TS\_00115]** dIf [RxCrcValidated](#page-45-6) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* for CRC\_Status by considering the

<span id="page-34-4"></span>**[PRS\_TS\_00116]** dIf [RxCrcValidated](#page-45-6) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and

<span id="page-34-5"></span>**[PRS\_TS\_00117]** dIf [RxCrcValidated](#page-45-6) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, User-

35 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[Length](#page-45-8) is set to TRUE

set to TRUE

If [CrcFlagsRxValidated](#page-45-7) element is set to TRUE:

> CrcPrecise - OriginTimestamp

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

[CorrectionField](#page-45-4) is set to TRUE

5. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-32-4))

<span id="page-34-0"></span>**5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured**

contents of Status and DataID (in this order).c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-34-1"></span>**5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

<span id="page-34-2"></span>**5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

DataID (in this order).c*[\(RS\\_TS\\_20061\)](#page-7-0)*

AUTOSAR FO R21-11

Follow\_Up Message Field

DataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID (in this

<span id="page-35-1"></span>**[PRS\_TS\_00192]** dIf the Sequence Counter (sequenceId) of a received Pdelay\_- Resp message does not match the Sequence Counter (sequenceId) of the corresponding Pdelay\_Req message, the Peer Delay Initiator shall ignore the Pde-

<span id="page-35-2"></span>**[PRS\_TS\_00193]** dThe Peer Delay Initiator shall ignore a Pdelay\_Resp message, if the Pdelay\_Resp message has not been received within the timeout interval [Glob-](#page-46-9)

<span id="page-35-3"></span>**[PRS\_TS\_00194]** dIf the Sequence Counter (sequenceId) of a received Pdelay\_- Resp\_Follow\_Up message does not match the Sequence Counter (sequenceId) of the transmitted Pdelay\_Req message, the Peer Delay Initiator shall ignore the re-

<span id="page-35-4"></span>**[PRS\_TS\_00195]** dThe Peer Delay Initiator shall discard the content of a Pdelay\_- Resp message, if no Pdelay\_Resp\_Follow\_Up message with a matching Sequence Counter (sequenceId) has been received within the timeout interval [Glob-](#page-46-9)

<span id="page-35-5"></span>**[PRS\_TS\_00196]** d If the Sequence Counter (sequenceId) of a received Follow\_Up message does not match the Sequence Counter (sequenceId) of the previously received Sync message of the same Time Domain (domainNumber), the Time Slave

<span id="page-35-6"></span>**[PRS\_TS\_00197]** dIf no Follow\_Up message with a matching Sequence Counter (sequenceId) and Time Domain (domainNumber) has been received within the timeout interval [GlobalTimeFollowUpTimeout](#page-45-5), the Time Slave shall discard the contents

<span id="page-35-7"></span>**[PRS\_TS\_00198]** dThe Sequence Counter Jump Width between two consecutive Sync messages of the same Time Domain ((domainNumber) shall be greater than 0 and

If [GlobalTimeSequenceCounterJumpWidth](#page-46-10) is set to 0, the Time Slave shall not

<span id="page-35-8"></span>**[PRS\_TS\_00199]** dA Time Slave shall check the Sequence Counter (sequenceId) of a received Sync message per Time Domain (domainNumber) against the configured

36 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[alTimePdelayRespAndRespFollowUpTimeout](#page-46-9).c*[\(RS\\_TS\\_20061\)](#page-7-0)*

[alTimePdelayRespAndRespFollowUpTimeout](#page-46-9).c*[\(RS\\_TS\\_20061\)](#page-7-0)*

smaller than or equal to [GlobalTimeSequenceCounterJumpWidth](#page-46-10).

ceived Pdelay\_Resp\_Follow\_Up message.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

shall ignore the Follow\_Up message.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

of the already received Sync message.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

Otherwise the Time Slave shall discard the Sync message.

value of [GlobalTimeSequenceCounterJumpWidth](#page-46-10), unless

• [GlobalTimeSequenceCounterJumpWidth](#page-46-10) is configured to 0

check the Sequence Counter Jump Width.

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

order).c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20063\)](#page-8-2)*

lay\_RResp message.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-35-0"></span>**5.6.3.2.4 Sequence Counter (sequenceId) Validation**

• or it is the first Sync message after Initialization

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

width check.

Counter).

this.c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-36-0"></span>**5.6.3.2.5 Message Disassembling**

*[20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0) [RS\\_TS\\_20063\)](#page-8-2)*

discard a received Sync or Follow\_Up message:

pending on configuration of [RxCrcValidated](#page-45-6)

• or it is the first Sync message after a Synchronization Timeout.

**Note:** A Synchronization Timeout means, that a Time Slave could not (re-)synchronize within a given timeout interval due to missing or invalid Sync or Follow\_up messages.

**Note:** There are scenarios when it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time Master) or after a message timeout to allow for Sequence Counter (re- )synchronization. In case of a timeout the error has been detected already by the timeout monitoring, there is no benefit in generating a subsequent error by the jump

**Note:** During Time Base update timeout the Sequence Counter validation will still discard messages with a Sequence Counter Jump Width being zero (i.e., stuck Sequence

<span id="page-36-3"></span>**[PRS\_TS\_00200]** dWhile a Time Base Timeout is present (TIMEOUT bit set in Time Base synchronization status timeBaseStatus), Sync/Follow\_up messages shall be discarded unless they are successfully validated (refer to [\[PRS\\_TS\\_00198\]](#page-35-7)) in n consecutive Sync/Follow\_up message pairs (n is given by the parameter GlobalTime-SequenceCounterHysteresis). In such a scenario any valid message pair would cause the Time Slave to leave the Timeout state (refer to [\[PRS\\_TS\\_00199\]](#page-35-8)) although the sequence counter is not incremented correctly. An additional hysteresis avoids

**Note:** [\[PRS\\_TS\\_00200\]](#page-36-3) improves robustness against a scenario with a buggy master implementation or injection of invalid Time Master messages (Sequence Counter

<span id="page-36-1"></span>**[PRS\_TS\_00118]** dIf the Type of a *Sub-TLV* cannot be recognized at the receiver side, it shall be ignored and the next subsequent *Sub-TLV* shall be evaluated.c*[\(RS\\_TS\\_-](#page-7-0)*

**Note:** The Length field of each *Sub-TLV* is always at the same position within each *Sub-TLV*. It will be used to jump over the unknown *Sub-TLV* to the next Type field.

<span id="page-36-2"></span>**[PRS\_TS\_00119]** dIf any of the following conditions is not met, a Time Slave shall

1. Validation of Sequence Counter (sequenceId) is successful (refer to: [\[PRS\\_TS\\_00196\]](#page-35-5), [\[PRS\\_TS\\_00197\]](#page-35-6), [\[PRS\\_TS\\_00198\]](#page-35-7), [\[PRS\\_TS\\_00199\]](#page-35-8)).

2. If Follow\_Up: Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type matches de-

37 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

increments greater than [GlobalTimeSequenceCounterJumpWidth](#page-46-10)).

3. The Time Domain matches to the defined Time Domain range for each domain-Number resp. to the element *OfsTimeDomain* of the AUTOSAR *Sub-TLV*: OFS

5. If Follow\_Up: The element OfsTimeNSec of the AUTOSAR *Sub-TLV*: OFS is

6. If *Follow\_Up*: All *CRCs* are successfully validated depending on the configuration

<span id="page-37-2"></span>**[PRS\_TS\_00120]** dFor each received Time Synchronization message, the Time synchronization protocol shall disassemble the message after successful validation.c*[\(RS\\_-](#page-7-0)*

2. Time Gateways, resp. Time Aware Bridges, where the local Ethernet-Controller

The extension "Time measurement with Switches" focusses on 2. A Switch device leads to additional delays, which have to be considered for the calculation of the corresponding Time Base. Additionally, the support of time stamping in HW is a Switch-Port specific feature, which leads to an extension of the used function APIs. These APIs enabling a Switch port specific detection of ingress and egress messages together with

If the Switch Management and Global Time support is implemented as a part of the program running on the Switch HW, this will not be considered by 2. For this case, the

<span id="page-37-1"></span>**[PRS\_TS\_00053]** dTime measurement with Switches supports the use case "Time Aware Bridge with GTM as Management CPU"

38 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

In a time aware Ethernet network, two basic HW types of control units exists:

4. The Time Domain matches to one of the configured Time Domains

within the allowed range of 0..999999999.

c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0) [RS\\_TS\\_20063\)](#page-8-2)*

<span id="page-37-0"></span>**5.7 Time measurement with Switches**

connects to an external Switch device.

a given timestamp, if enabled.

behavior can be seen as described in 1.

*[TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-0) [RS\\_TS\\_20063\)](#page-8-2)*

of [RxCrcValidated](#page-45-6) and [CrcFlagsRxValidated](#page-45-7).

1. Endpoints directly working on a local Ethernet-Controller

(configuration dependent).

like shown in Figure [Figure 5.2](#page-38-1).c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

<span id="page-38-1"></span>**Figure 5.2: Time Aware Bridge with GTM as Management CPU**

<span id="page-38-0"></span>**[PRS\_TS\_00054]** dTime measurement with Switches supports the use case "Time Aware Bridge with GTM not as Management

39 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

CPU" like shown in [Figure 5.3](#page-39-3).c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

<span id="page-39-3"></span>**Figure 5.3: Time Aware Bridge with GTM not as Management CPU**

<span id="page-39-1"></span>**[PRS\_TS\_00055]** dThe path delay measurement will be done always as Port-to-Port measurement like specified in in [\[1,](#page-47-1) IEEE 802.1 AS] chapter 11.1.2 Propagation delay measurement for the device external Ethernet path.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

<span id="page-39-2"></span>**[PRS\_TS\_00056]** dThe inner delay of the Ethernet path (Residence Time) is determined at the time where Sync is received and transmitted, by using the message

**Note:** This belongs to the fact, that the Residence Time might be discontinuous, depending on the current busload, while Sync messages are transmitted / received, the Switch HW architecture and the message forwarding method. A static delay measurement method for this part of the communication path might lead to an unprecise time measurement. Nevertheless, static Residence Time parameters are considered by this specification, to increase the performance while calculating the Global Time resp. the [CrcCorrectionField](#page-45-4) and the flexibility to support different Switch devices, such as

40 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-39-0"></span>**5.8 Pdelay and Time Synchronization measurement point**

specific ingress and egress timestamps.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

Switches, which do not support time stamping on each ingress or egress port.

<span id="page-40-0"></span>**5.9 Time Aware Bridge with GTM as Management CPU**

<span id="page-40-1"></span>**[PRS\_TS\_00057]** dTime measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" following the given timestamping points

<span id="page-40-2"></span>**Figure 5.4: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

<span id="page-40-3"></span>**Figure 5.5: Pdelay message flow with Timestamping points for Time Aware Bridge with**

41 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**Aware Bridge with GTM as Management CPU**

**GTM as Management CPU**

like shown in [Figure 5.4](#page-40-2)and [Figure 5.5](#page-40-3)c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

**Note:** The picture [Figure 5.4](#page-40-2) and Figure [Figure 5.5](#page-40-3) shows an example Port

<span id="page-41-0"></span>**[PRS\_TS\_00058]** dTime measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" considers the inner Switch delay by a modification of the [CrcCorrectionField](#page-45-4) as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp like shown in [Figure 5.6](#page-41-3).c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

**Figure 5.6: Timestamping sequence for Time Aware Bridge with GTM as Management**

**Note:** The calculation in [Figure 5.6](#page-41-3) shows an example Port selection as simplifica-

<span id="page-41-1"></span>**[PRS\_TS\_00166]** dIf [GlobalTimeUplinkToTxSwitchResidenceTime](#page-46-11) is set to 0, the Ethernet module shall ignore this parameter and measure the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) by using always the ingress (**T2**) and egress (**T3**) timestamp as given in [Figure 5.6](#page-41-3).c*[\(RS\\_TS\\_20048,](#page-6-5)*

<span id="page-41-2"></span>**[PRS\_TS\_00167]** dIf [GlobalTimeUplinkToTxSwitchResidenceTime](#page-46-11) is greater than 0, the Ethernet module shall use this parameter as value for the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) instead of using the measurement method described in [\[PRS\\_TS\\_00166\]](#page-41-1).c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_-](#page-7-4)*

42 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

selection as simplification.

<span id="page-41-3"></span>**CPU**

tion.

*[RS\\_TS\\_20059\)](#page-7-4)*

*[20059\)](#page-7-4)*

<span id="page-42-0"></span>**5.10 Time Aware Bridge with GTM not as Management CPU**

<span id="page-42-1"></span>**[PRS\_TS\_00059]** dTime measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU following the given timestamping points like shown in [Figure 5.7](#page-42-2) and [Figure 5.8](#page-42-3).c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

<span id="page-42-2"></span>**Figure 5.7: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

<span id="page-42-3"></span>**Figure 5.8: Pdelay message flow with Timestamping points for Time Aware Bridge with**

43 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**Aware Bridge with GTM not as Management CPU**

**GTM not as Management CPU**

<span id="page-43-0"></span>**[PRS\_TS\_00060]** dTime measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU considers the inner Switch delay by a modification of the [CrcCorrectionField](#page-45-4) as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp.c*[\(RS\\_TS\\_20048,](#page-6-5)*

<span id="page-43-4"></span>**[PRS\_TS\_00207]** dIf the Follow\_Up message contains an AUTOSAR *TLV*, which contains a *Sub-TLV*: Time Secured it shall be checked, if the element CRC\_Time\_- Flags contains BitMask 0x04 (i.e., the content of [CrcCorrectionField](#page-45-4) is *CRC* protected). If this bit is set then the validation of the CRC\_Time\_1 element shall be done as follows: The *CRC* Validation shall be done as specified in section [5.6.3.2.3.](#page-32-1) The data elements used for the calculation and thus validation of the CRC shall be

2. the length of the message inside the Follow\_Up Message Header, if the

4. the CRCsequenceId inside the Follow\_Up Message Header, if the element

<span id="page-43-5"></span>**[PRS\_TS\_00208]** dIf the validation CRC validation of an *AUTOSAR TLV* fails, the Follow\_Up message shall be dropped instead of being forwarded.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_-](#page-7-4)*

<span id="page-43-6"></span>**[PRS\_TS\_00209]** dIf the validation CRC validation of an *AUTOSAR TLV* is successful, the [CrcCorrectionField](#page-45-4) shall be modified and the element CRC\_Time inside the *Sub-TLV*: Time Secured shall be calculated according to the content of the CRC\_-

<span id="page-43-1"></span>**[PRS\_TS\_00168]** dIf [rx\\_residence\\_time](#page-44-6) is set to 0, the Time Synchronization over Ethernet shall ignore this parameter and measure the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) by using always the ingress

<span id="page-43-3"></span>**[PRS\_TS\_00171]** dIf [rx\\_residence\\_time](#page-44-6) is greater than 0, the Time Synchronization over Ethernet shall use this parameter as value for the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) instead of using the

<span id="page-43-2"></span>**[PRS\_TS\_00169]** dIf [rx\\_residence\\_time](#page-44-6) and [tx\\_residence\\_time](#page-44-7) are set to 0, the Ethernet module shall ignore both parameter and measure the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (T7 to T4)) by using always the ingress (T4) and egress (T7) timestamp.c*[\(RS\\_-](#page-6-5)*

44 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

3. the [CrcCorrectionField](#page-45-4) inside the Follow\_Up Message Header

*[RS\\_TS\\_20059\)](#page-7-4)*

5. the *DataID*

*[TS\\_20059\)](#page-7-4)*

applied with the following order:

c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

*[TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

1. the value of CRC\_Time\_Flags

element CRC\_Time\_Flags contains BitMask 0x01

CRC\_Time\_Flags contains BitMask 0x10

Time\_Flags element.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

measurement method.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

(T4) and egress (T5) timestamp.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

<span id="page-44-2"></span>**[PRS\_TS\_00170]** dIf [rx\\_residence\\_time](#page-44-6) and [tx\\_residence\\_time](#page-44-7) are greater than 0, the Ethernet module shall use the sum of both parameter for the value of the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (T7 to T4)) instead of using the measurement methodc*[\(RS\\_TS\\_-](#page-6-5)*

**Note:** A separate Uplink to Tx Residence Time (T7 to TUplinkMmCpu) replacement by using [tx\\_residence\\_time](#page-44-7) might be also possible, but is not considered by the sce-

Error handling is specified in the corresponding classic and adaptive platform docu-

The Following chapter summarizes all the configuration parameters that are used.

field.

carded.

<span id="page-44-7"></span><span id="page-44-6"></span><span id="page-44-3"></span>CRCSupport represents whether the configuration is supported or not rx\_residence\_time This parameter is specifying the default value used for the residence time tx\_residence\_time This parameter is specifying the default value used for the residence time FramePrio This optional parameter, if present, indicates the priority

<span id="page-44-4"></span>GlobalTimeTxPdelayReqPeriod This parameter represents configuration of the TX pe-

<span id="page-44-5"></span>PdelayLatencyThreshold Threshold for calculated Pdelay. If a measured Pde-

FollowUpTimeout Timeout value for Pdelay\_Resp and Pde-

45 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

the cyclic Pdelay measurement.

of outgoing messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent without a priority and VLAN

riod for Pdelay\_Req messages. A value of 0 disables

lay exceeds PdelayLatencyThreshold, this value is dis-

lay\_Resp\_Follow\_Up after a Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been received. A

value of 0 deactivates this timeout observation.

*[20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-4)*

<span id="page-44-0"></span>**5.11 Error messages**

PdelayRespAndResp-

<span id="page-44-1"></span>**6 Configuration parameters**

**Name Description**

nario.

ments.

parameter represents the default value of the propagation delay until the first actually measured propagation delay is available. If cyclic propagation delay measurement is disabled, this parameter replaces a measured propaga-

lay\_Resp\_Follow\_Up transmission, if no Pdelay\_Req messages are expected. FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled. TRUE: Pdelay requests expected. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up transmission is

quent Sync message). A value of 0 deactivates this time-

true: detection and notification is enabled. false: detec-

be used. false: IEEE 802.1AS message format with

• CRC\_IGNORED (ignores any CRC inside the

• CRC\_NOT\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44,

• CRC\_OPTIONAL ( If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60,

• CRC\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an incorrect CRC value. Ethernet rejects Follow\_Up messages with Sub-TLVs of Type

low\_Up message elements shall be included in the CRC

that contain an incorrect CRC value.)

<span id="page-45-1"></span>GlobalTimePropagationDelay If cyclic propagation delay measurement is enabled, this

<span id="page-45-2"></span>GlobalTimePdelayRespEnable This parameter allows disabling Pdelay\_Resp, Pde-

<span id="page-45-5"></span><span id="page-45-3"></span>GlobalTimeTxPeriod This parameter represents configuration of the TX period. GlobalTimeFollowUpTimeout Timeout value of the Follow\_Up message (of the subse-

out observation. MasterSlaveConflictDetection Enables master / slave conflict detection and notification.

<span id="page-45-0"></span>MessageCompliance true: IEEE 802.1AS compliant message format will

Sub-TLVs)

0x50 or 0x60)

0x34, 0x51 or 0x61)

shall be included in CRC calculation.

shall be included in CRC calculation.

shall be included in CRC calculation.

<span id="page-45-7"></span>CrcFlagsRxValidated This container collects definitions which parts of the Fol-

<span id="page-45-8"></span>CrcMessageLength messageLength from the Follow\_Up Message Header

<span id="page-45-9"></span>CrcDomainNumber domainNumber from the Follow\_Up Message Header

<span id="page-45-4"></span>CrcCorrectionField correctionField from the Follow\_Up Message Header

46 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

validation.

<span id="page-45-6"></span>RxCrcValidated

tion and notification is disabled.

AUTOSAR extension will be used.

enabled.

tion delay by a fixed value.

<span id="page-46-6"></span>CrcSourcePortIdentity sourcePortIdentity from the Follow\_Up Message Header

<span id="page-46-7"></span>CrcSequenceId sequenceId from the Follow\_Up Message Header shall

<span id="page-46-8"></span>CrcPreciseOriginTimestamp preciseOriginTimestamp from the Follow\_Up Message

TxSwitchResidenceTime This parameter is specifying the default value used for the

<span id="page-46-1"></span>TLVFollowUpTimeSubTLV This represents the configuration of whether an

<span id="page-46-2"></span>TLVFollowUpStatusSubTLV This represents the configuration of whether an

TLVFollowUpUserDataSubTLV This represents the configuration of whether an

<span id="page-46-3"></span>TSynTLVFollowUpOFSSubTLV This represents the configuration of whether an

<span id="page-46-5"></span>CrcTimeFlagsTxSecured This item collects definitions which parts of the Follow\_Up

CRCcorrectionField correctionField from the Follow\_Up Message Header

<span id="page-46-4"></span>GlobalTimeTxCrcSecured This represents the configuration of whether or not CRC is supported.

**Table 6.1: Configuration Parameters**

47 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

not.

<span id="page-46-11"></span>GlobalTimeUplinkTo-

<span id="page-46-10"></span>GlobalTimeSequenceCounterJump-

<span id="page-46-9"></span>GlobalTimePdelayRespAndResp-

<span id="page-46-0"></span>**7 Protocol usage and guidelines**

Please note that chapter 5 provides several requirements on usage.

Width

FollowUpTimeout

shall be included in CRC calculation.

Field shall be included in CRC calculation.

residence time of the Ethernet Switch [Uplink to Egress]. This value is used by the Ethernet module if the calcula-

AUTOSAR Follow\_Up TLV Time Sub-TLV is used or not.

AUTOSAR Follow\_Up TLV Status Sub-TLV is used or not.

AUTOSAR Follow\_Up TLV UserData Sub-TLV is used or

AUTOSAR Follow\_Up TLV OFS Sub-TLV is used or not.

message elements shall be used for CRC calculation.

GlobalTimeSequenceCounterJumpWidth specifies the maximum allowed jump of the Sequence Counter be-

Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been received. .

shall be included in CRC calculation.

tween consecutive two Sync messages.

be included in CRC calculation.

tion of the residence time failed.

<span id="page-47-0"></span>**8 References**

<span id="page-47-1"></span>[1] IEEE Standard 802.1AS-30

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

<span id="page-47-2"></span>[2] IEEE 802.1Q-2011 - IEEE Standard for Local and metropolitan area networks - Media Access Control (MAC) Bridges and Virtual Bridged Local Area Networks

48 of 48 Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**References**