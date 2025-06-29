**Document Title** Time Synchronization Protocol

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 897

**Document Status** Final

**Part of Standard Release** 1.5.1

2019-03-29 1.5.1

2018-10-31 1.5.0

1 of 47

Specification

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

• Minor changes

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 47

writing from the publisher.

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-6-2) 7

[3 Protocol Requirements](#page-6-3) 7

[4 Definition of terms and acronyms](#page-8-0) 9

[5 Protocol specification](#page-9-0) 10

[3.1 Requirements Traceability](#page-6-4) . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Acronyms and abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 General](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 VLAN Support](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Message format](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3.1 Header format](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 5.3.1.1 Sync and Follow\_Up [acc. to IEEE 802.1AS](#page-10-3) . . . . 11 [5.3.1.2 Sync and Follow\\_Up acc. to AUTOSAR](#page-13-0) . . . . . . . 14 5.3.1.3 Follow\_Up [Message Header \[AUTOSAR\]](#page-18-0) . . . . . 19 [5.3.1.4 AUTOSAR](#page-19-0) *TLV* Header . . . . . . . . . . . . . . . . 20 [5.3.1.5 AUTOSAR TLV Sub-TLVs](#page-19-1) . . . . . . . . . . . . . . . 20 [5.3.1.6 AUTOSAR](#page-19-2) *TLV Sub-TLV*: Time Secured . . . . . . . 20

5.3.1.7 AUTOSAR *TLV Sub-TLV*[: Status Secured / Not Se-](#page-19-3)

5.3.1.8 AUTOSAR *TLV Sub-TLV*[: UserData Secured / Not](#page-20-0)

— AUTOSAR CONFIDENTIAL —

5.3.1.9 AUTOSAR *TLV Sub-TLV*[: OFS Secured / Not Secured](#page-20-1) 21 [5.3.2 Body/Payload format](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . 21 [5.3.3 Data Types](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.4 Message types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.4.1 Data Messages](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.4.2 Control Messages](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.5 Services / Commands](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.6 Sequences \(lower layer\)](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 5.6.1 Pdelay [Protocol for Latency Calculation](#page-22-1) . . . . . . . . . . . 23 [5.6.2 Acting as Time Master](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25

[cured](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[Secured](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-5-0) . . . . . . . . . . . . . . . . . . 6 [1.2.2 Limitations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.3 Accuracy](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-4) . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-6-0) . . . . . . . . . 7 [1.3.3 Dependencies to the Application Layer](#page-6-1) . . . . . . . . . . . . 7

**Table of Contents**

3 of 47

[cured](#page-28-1) . . . . . . . . . . . . . . . . . . . 29

[cured](#page-34-1) . . . . . . . . . . . . . . . . . . . 35

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[5.6.2.1 Message Processing](#page-24-1) . . . . . . . . . . . . . . . . . . 25

[5.6.2.2 Message Field Calculation and Assembling](#page-25-0) . . . . . 26

[5.6.3 Acting as Time Slave](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [5.6.3.1 Message processing](#page-29-1) . . . . . . . . . . . . . . . . . . 30 [5.6.3.2 Message Field Validation and Disassembling](#page-29-2) . . . . 30

[5.7 Time measurement with Switches](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [5.8 Pdelay and Time Synchronization measurement point](#page-37-0) . . . . . . . . . 38 [5.9 Time Aware Bridge with GTM as Management CPU](#page-38-0) . . . . . . . . . . 39 [5.10 Time Aware Bridge with GTM not as Management CPU](#page-40-0) . . . . . . . . 41 [5.11 Error messages](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[6 Configuration parameters](#page-42-1) 43

[7 Protocol usage and guidelines](#page-45-0) 46

[8 References](#page-46-0) 47

— AUTOSAR CONFIDENTIAL —

4 of 47

[5.6.2.1.1 Frame Debouncing](#page-24-2) . . . . . . . . . . . . . . . 25

[5.6.2.2.1 SGW Calculation](#page-25-1) . . . . . . . . . . . . . . . . 26 [5.6.2.2.2 OFS Calculation](#page-25-2) . . . . . . . . . . . . . . . . . 26 [5.6.2.2.3 CRC Calculation](#page-26-0) . . . . . . . . . . . . . . . . . 27 [5.6.2.2.3.1 AUTOSAR TLV](#page-26-1) *Sub-TLV*: Time Secured 27 [5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured](#page-28-0) 29

[5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData se-](#page-28-1)

[5.6.3.2.1 SGW Calculation](#page-31-0) . . . . . . . . . . . . . . . . 32 [5.6.3.2.2 OFS Calculation](#page-31-1) . . . . . . . . . . . . . . . . . 32 [5.6.3.2.3 CRC Validation](#page-31-2) . . . . . . . . . . . . . . . . . . 32 [5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured](#page-32-0) 33 [5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured](#page-34-0) 35

[5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData se-](#page-34-1)

[5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured](#page-34-2) 35 [5.6.3.2.4 Message Disassembling](#page-34-3) . . . . . . . . . . . . 35

[5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured](#page-28-2) 29 [5.6.2.2.4 Message Assembling](#page-28-3) . . . . . . . . . . . . . . 29

<span id="page-4-0"></span>**1 Introduction and overview**

the AUTOSAR Time synchronization Protocol.

in terms of the following items:

service facility.

This protocol specification specifies the format, message sequences and semantics of

The Time synchronization Protocol handles the distribution of time information over Ethernet. The Ethernet mechanism is based on existing PTP (Precision Time Protocol) mechanisms that are described in standards like IEEE1588 (IEEE Standard for a Precision Clock Synchronization Protocol for Networked Measurement and Control Systems) and IEEE802.1AS (Timing and Synchronization for Time-Sensitive Applications in Bridged Local Area Networks). IEEE802.1AS, also known as gPTP (generalized Precision Time Protocol), can be seen as a profile (or subset) for using IEEE1588. However, neither IEEE1588 nor IEEE802.1AS have been developed considering automotive requirements. Therefore, the Time Synchronization over Ethernet uses the current mechanisms as defined in IEEE802.1AS with specific extensions and/or restrictions. Automotive Ethernet networks deviate from commercial Ethernet networks

• The network is static, i.e. components like ECUs, switches and characteristics like cable length, dont change during operation or even after switching off and switching on the vehicle. Components of course may be unavailable (due to failure situations or by purpose) but mostly only change when the vehicle is at a

Therefore, dynamic mechanisms like determining the Global Time Master (denoted as grandmaster in IEEE802.1AS) by the best master clock algorithm (BMCA) during operation are not required. It is also possible to omit the cyclic measurement of link delays on Ethernet links due to the static nature of the automotive network and restrict

• synchronize time bases and the corresponding Ethernet messages

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related fea-

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

• Role and functions of ECUs is known and defined a priori

mechanisms that belonging to dynamic network topology.

• measure time differences between Ethernet frames

tures that cannot be deferred to implementation are considered.

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

The Time synchronization protocol is used to

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

5 of 47

This document specifies the PRS\_TimeSync protocol. It was created during elaboration of the AUTOSAR Foundation Standard 1.5.0 which took place in parallel to the development of the AUTOSAR Classic Standard 4.4.0. It already reflects all changes implied to TimeSyncOverEthernet by the work which was done for AUTOSAR Classic

2. No support of Announce and Signaling messages, like specified in [\[1,](#page-46-1) IEEE 802.1

3. The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

4. The Rate Correction will be performed by the Time synchronization protocol, which does not require the Pdelay mechanism. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by Time synchronization protocol itself, which is optional and not consid-

5. Because of (4), the Time synchronization protocol will not maintain the Ethernet

6. While IEEE 802.1AS states, that IEEE 802.1AS message shall not have a VLAN tag nor a priority tag, the Time synchronization protocol would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast addresses using the range of 01:80:C2:00:00:00 .. 0F

Time Master and Time Slave shall work with a Time Base reference clock accuracy as

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

defined in [\[1,](#page-46-1) IEEE 802.1 AS], ANNEX B.1.2 "Time measurement granularity".

1. No support of BMCA protocol, like specified in [\[1,](#page-46-1) IEEE 802.1 AS]

HW clock but may use it as a source for the Virtual Local Time.

<span id="page-5-0"></span>**1.2.1 Constraints and assumptions**

transmission of Sync messages.

ered by this specification.

Platform.

<span id="page-5-1"></span>**1.2.2 Limitations**

AS].

<span id="page-5-2"></span>**1.2.3 Accuracy**

6 of 47

<span id="page-5-3"></span>**1.3 Dependencies**

<span id="page-5-4"></span>**1.3.1 Dependencies to other protocol layers**

There are no dependencies to other protocols.

<span id="page-6-0"></span>**1.3.2 Dependencies to other standards and norms**

VLAN characteristics refer to [\[2,](#page-46-2) IEEE 802.1Q-2011].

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

— AUTOSAR CONFIDENTIAL —

<span id="page-6-2"></span>**2 Use Cases**

**0001** Pdelay

7 of 47

**0002** Time Syn-

There are no dependencies to the application layer.

The AUTOSAR Time Synchronization protocol is derived from [\[1,](#page-46-1) IEEE 802.1 AS]. For

Measuring of delays between Ethernet messages

[\[PRS\\_TS\\_00016\]](#page-24-3) [\[PRS\\_TS\\_00050\]](#page-24-4)

[\[PRS\\_TS\\_00002\]](#page-9-2) [\[PRS\\_TS\\_00003\]](#page-22-2) [\[PRS\\_TS\\_00004\]](#page-22-3) [\[PRS\\_TS\\_00005\]](#page-9-3) [\[PRS\\_TS\\_00011\]](#page-23-0) [\[PRS\\_TS\\_00012\]](#page-23-1) [\[PRS\\_TS\\_00016\]](#page-24-3) [\[PRS\\_TS\\_00018\]](#page-24-6) [\[PRS\\_TS\\_00023\]](#page-29-3) [\[PRS\\_TS\\_00025\]](#page-29-4) [\[PRS\\_TS\\_00028\]](#page-10-4) [\[PRS\\_TS\\_00050\]](#page-24-4) [\[PRS\\_TS\\_00053\]](#page-35-1) [\[PRS\\_TS\\_00054\]](#page-36-0) [\[PRS\\_TS\\_00055\]](#page-37-1) [\[PRS\\_TS\\_00056\]](#page-37-2) [\[PRS\\_TS\\_00057\]](#page-38-1) [\[PRS\\_TS\\_00058\]](#page-39-0) [\[PRS\\_TS\\_00059\]](#page-40-1) [\[PRS\\_TS\\_00060\]](#page-41-0) [\[PRS\\_TS\\_00061\]](#page-10-5) [\[PRS\\_TS\\_00062\]](#page-13-1) [\[PRS\\_TS\\_00063\]](#page-13-2) [\[PRS\\_TS\\_00066\]](#page-18-1)

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[\[PRS\\_TS\\_00186\]](#page-24-5)

Time synchronization of different time bases.

[\[PRS\\_TS\\_00067\]](#page-19-4) [\[PRS\\_TS\\_00068\]](#page-19-5) [\[PRS\\_TS\\_00069\]](#page-19-6) [\[PRS\\_TS\\_00070\]](#page-19-7) [\[PRS\\_TS\\_00071\]](#page-19-8) [\[PRS\\_TS\\_00072\]](#page-19-9) [\[PRS\\_TS\\_00075\]](#page-19-10) [\[PRS\\_TS\\_00077\]](#page-19-11) [\[PRS\\_TS\\_00079\]](#page-20-3) [\[PRS\\_TS\\_00086\]](#page-20-4) [\[PRS\\_TS\\_00141\]](#page-23-2) [\[PRS\\_TS\\_00142\]](#page-23-3) [\[PRS\\_TS\\_00149\]](#page-23-4) [\[PRS\\_TS\\_00154\]](#page-22-4) [\[PRS\\_TS\\_00163\]](#page-10-6) [\[PRS\\_TS\\_00164\]](#page-22-5) [\[PRS\\_TS\\_00166\]](#page-39-1) [\[PRS\\_TS\\_00167\]](#page-39-2) [\[PRS\\_TS\\_00168\]](#page-42-2) [\[PRS\\_TS\\_00169\]](#page-42-3) [\[PRS\\_TS\\_00170\]](#page-42-4) [\[PRS\\_TS\\_00171\]](#page-42-5) [\[PRS\\_TS\\_00181\]](#page-10-7) [\[PRS\\_TS\\_00206\]](#page-9-4) [\[PRS\\_TS\\_00207\]](#page-31-3) [\[PRS\\_TS\\_00208\]](#page-31-4) [\[PRS\\_TS\\_00209\]](#page-31-5) [\[PRS\\_TS\\_00210\]](#page-23-5)

[\[PRS\\_TS\\_00004\]](#page-22-3) [\[PRS\\_TS\\_00025\]](#page-29-4) [\[PRS\\_TS\\_00164\]](#page-22-5) [\[PRS\\_TS\\_00210\]](#page-23-5)

[\[PRS\\_TS\\_00094\]](#page-25-3) [\[PRS\\_TS\\_00207\]](#page-31-3) [\[PRS\\_TS\\_00208\]](#page-31-4) [\[PRS\\_TS\\_00209\]](#page-31-5)

[\[PRS\\_TS\\_00094\]](#page-25-3) [\[PRS\\_TS\\_00156\]](#page-31-6)

[\[PRS\\_TS\\_00053\]](#page-35-1) [\[PRS\\_TS\\_00054\]](#page-36-0) [\[PRS\\_TS\\_00055\]](#page-37-1) [\[PRS\\_TS\\_00056\]](#page-37-2) [\[PRS\\_TS\\_00057\]](#page-38-1) [\[PRS\\_TS\\_00058\]](#page-39-0) [\[PRS\\_TS\\_00059\]](#page-40-1) [\[PRS\\_TS\\_00060\]](#page-41-0) [\[PRS\\_TS\\_00166\]](#page-39-1) [\[PRS\\_TS\\_00167\]](#page-39-2) [\[PRS\\_TS\\_00168\]](#page-42-2) [\[PRS\\_TS\\_00169\]](#page-42-3) [\[PRS\\_TS\\_00170\]](#page-42-4) [\[PRS\\_TS\\_00171\]](#page-42-5) [\[PRS\\_TS\\_00207\]](#page-31-3) [\[PRS\\_TS\\_00208\]](#page-31-4)

[\[PRS\\_TS\\_000104\]](#page-28-4) [\[PRS\\_TS\\_00028\]](#page-10-4) [\[PRS\\_TS\\_00062\]](#page-13-1) [\[PRS\\_TS\\_00063\]](#page-13-2) [\[PRS\\_TS\\_00066\]](#page-18-1) [\[PRS\\_TS\\_00067\]](#page-19-4) [\[PRS\\_TS\\_00068\]](#page-19-5) [\[PRS\\_TS\\_00069\]](#page-19-6) [\[PRS\\_TS\\_00070\]](#page-19-7) [\[PRS\\_TS\\_00071\]](#page-19-8) [\[PRS\\_TS\\_00072\]](#page-19-9) [\[PRS\\_TS\\_00074\]](#page-19-12) [\[PRS\\_TS\\_00075\]](#page-19-10) [\[PRS\\_TS\\_00076\]](#page-19-13) [\[PRS\\_TS\\_00077\]](#page-19-11) [\[PRS\\_TS\\_00078\]](#page-20-5) [\[PRS\\_TS\\_00079\]](#page-20-3) [\[PRS\\_TS\\_00081\]](#page-20-6) [\[PRS\\_TS\\_00082\]](#page-20-7) [\[PRS\\_TS\\_00084\]](#page-20-8) [\[PRS\\_TS\\_00085\]](#page-20-9) [\[PRS\\_TS\\_00086\]](#page-20-4) [\[PRS\\_TS\\_00088\]](#page-20-10) [\[PRS\\_TS\\_00089\]](#page-20-11)

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[\[PRS\\_TS\\_00156\]](#page-31-6)

[\[PRS\\_TS\\_00209\]](#page-31-5)

<span id="page-7-1"></span>**[RS\_TS\_20051]** The Timesync over Ethernet

<span id="page-7-2"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-7-4"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-7-3"></span>**[RS\_TS\_20054]** The Implementation of the Time

<span id="page-7-5"></span>**[RS\_TS\_20059]** The Timesync over Ethernet

<span id="page-7-0"></span>**[RS\_TS\_20061]** The Timesync over Ethernet

8 of 47

protect the Time

module shall detect and handle errors in synchronization protocol / communication

Synchronization over Ethernet module shall allow the module to

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway

communication ports belonging to Time Synchronization

module shall support means to

— AUTOSAR CONFIDENTIAL —

Synchronization protocol

work as a Time Master

work as a Time Slave

relevant information

module shall access all

[\[PRS\\_TS\\_00091\]](#page-25-4) [\[PRS\\_TS\\_00092\]](#page-25-5) [\[PRS\\_TS\\_00093\]](#page-25-6) [\[PRS\\_TS\\_00097\]](#page-26-2) [\[PRS\\_TS\\_00098\]](#page-26-3) [\[PRS\\_TS\\_00099\]](#page-26-4) [\[PRS\\_TS\\_00100\]](#page-27-0) [\[PRS\\_TS\\_00101\]](#page-28-5) [\[PRS\\_TS\\_00102\]](#page-28-6) [\[PRS\\_TS\\_00103\]](#page-28-7) [\[PRS\\_TS\\_00105\]](#page-29-5) [\[PRS\\_TS\\_00106\]](#page-29-6) [\[PRS\\_TS\\_00107\]](#page-29-7) [\[PRS\\_TS\\_00108\]](#page-30-0) [\[PRS\\_TS\\_00109\]](#page-30-1) [\[PRS\\_TS\\_00112\]](#page-31-7) [\[PRS\\_TS\\_00113\]](#page-32-1) [\[PRS\\_TS\\_00114\]](#page-33-0) [\[PRS\\_TS\\_00115\]](#page-34-4) [\[PRS\\_TS\\_00116\]](#page-34-5) [\[PRS\\_TS\\_00117\]](#page-34-6) [\[PRS\\_TS\\_00118\]](#page-34-7) [\[PRS\\_TS\\_00119\]](#page-34-8) [\[PRS\\_TS\\_00120\]](#page-35-2) [\[PRS\\_TS\\_00157\]](#page-32-2) [\[PRS\\_TS\\_00181\]](#page-10-7) [\[PRS\\_TS\\_00182\]](#page-26-5) [\[PRS\\_TS\\_00183\]](#page-31-8) [\[PRS\\_TS\\_00184\]](#page-26-6) [\[PRS\\_TS\\_00185\]](#page-32-3)

[\[PRS\\_TS\\_000104\]](#page-28-4) [\[PRS\\_TS\\_00028\]](#page-10-4) [\[PRS\\_TS\\_00062\]](#page-13-1) [\[PRS\\_TS\\_00063\]](#page-13-2) [\[PRS\\_TS\\_00066\]](#page-18-1) [\[PRS\\_TS\\_00067\]](#page-19-4) [\[PRS\\_TS\\_00068\]](#page-19-5) [\[PRS\\_TS\\_00069\]](#page-19-6) [\[PRS\\_TS\\_00070\]](#page-19-7) [\[PRS\\_TS\\_00071\]](#page-19-8) [\[PRS\\_TS\\_00072\]](#page-19-9) [\[PRS\\_TS\\_00074\]](#page-19-12) [\[PRS\\_TS\\_00075\]](#page-19-10) [\[PRS\\_TS\\_00076\]](#page-19-13) [\[PRS\\_TS\\_00077\]](#page-19-11) [\[PRS\\_TS\\_00078\]](#page-20-5) [\[PRS\\_TS\\_00079\]](#page-20-3) [\[PRS\\_TS\\_00081\]](#page-20-6) [\[PRS\\_TS\\_00082\]](#page-20-7) [\[PRS\\_TS\\_00084\]](#page-20-8) [\[PRS\\_TS\\_00085\]](#page-20-9) [\[PRS\\_TS\\_00086\]](#page-20-4) [\[PRS\\_TS\\_00088\]](#page-20-10) [\[PRS\\_TS\\_00089\]](#page-20-11) [\[PRS\\_TS\\_00092\]](#page-25-5) [\[PRS\\_TS\\_00103\]](#page-28-7) [\[PRS\\_TS\\_00105\]](#page-29-5) [\[PRS\\_TS\\_00106\]](#page-29-6) [\[PRS\\_TS\\_00118\]](#page-34-7) [\[PRS\\_TS\\_00119\]](#page-34-8) [\[PRS\\_TS\\_00120\]](#page-35-2) [\[PRS\\_TS\\_00181\]](#page-10-7)

[\[PRS\\_TS\\_000104\]](#page-28-4) [\[PRS\\_TS\\_00092\]](#page-25-5) [\[PRS\\_TS\\_00095\]](#page-25-7) [\[PRS\\_TS\\_00103\]](#page-28-7) [\[PRS\\_TS\\_00105\]](#page-29-5) [\[PRS\\_TS\\_00106\]](#page-29-6) [\[PRS\\_TS\\_00110\]](#page-31-9) [\[PRS\\_TS\\_00117\]](#page-34-6) [\[PRS\\_TS\\_00118\]](#page-34-7) [\[PRS\\_TS\\_00119\]](#page-34-8)

[\[PRS\\_TS\\_00003\]](#page-22-2) [\[PRS\\_TS\\_00011\]](#page-23-0) [\[PRS\\_TS\\_00012\]](#page-23-1) [\[PRS\\_TS\\_00140\]](#page-23-6) [\[PRS\\_TS\\_00141\]](#page-23-2) [\[PRS\\_TS\\_00142\]](#page-23-3) [\[PRS\\_TS\\_00143\]](#page-24-7) [\[PRS\\_TS\\_00149\]](#page-23-4)

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

[\[PRS\\_TS\\_00120\]](#page-35-2)

<span id="page-8-2"></span>**[RS\_TS\_20062]** The Timesync over Ethernet

<span id="page-8-4"></span>**[RS\_TS\_20063]** The Timesync over Ethernet

Bases

<span id="page-8-3"></span>**[RS\_TS\_20066]** The Timesync over Ethernet

<span id="page-8-1"></span>**4.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

9 of 47

(G)TD (Global) Time Domain (G)TM (Global)Time Master

802.1AS Pdelay

<span id="page-8-0"></span>**4 Definition of terms and acronyms**

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset Time

module shall support a static (pre)configuration of IEEE

<Bus>TSyn A bus specific Time Synchronization module

— AUTOSAR CONFIDENTIAL —

measurement and synchronization protocol

AVB Audio Video Bridging

CID Company ID (IEEE)

GM(C) Grand Master (Clock) OFS Offset synchronization

PDU Protocol Data Unit PTP Precision Time Protocol StbM (Global) Time Domain Timesync Time Synchronization

TG Time Gateway

TSD Time Sub-domain

VLAN Virtual Local Area Network

TS Time Slave

<span id="page-9-0"></span>**5 Protocol specification**

<span id="page-9-1"></span>**5.1 General**

*[\(RS\\_TS\\_20048\)](#page-6-5)*

10 of 47

ETH Ethernet

BMCA Best Master Clock Algorithm

CRC Cyclic Redundancy Checksum

Follow\_Up Time transport message (Follow-Up)

Debounce Time Minimum gap between two Tx messages with the same PDU.

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

Sync Time synchronization message (Sync)

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

<span id="page-9-2"></span>**[PRS\_TS\_00002]** d The Time Master and Time Slave shall use the default configuration values as defined by [\[1,](#page-46-1) IEEE 802.1 AS] (e.g. MAC destination address or Ethernet

**[PRS\_TS\_00005]** d The Time Master and Time Slave shall start their protocol state

<span id="page-9-4"></span>**[PRS\_TS\_00206]** d All messages belonging to the IEEE Rapid Spanning Tree Protocol (PortAnnounceReceive, PortAnnounceInformation, PortRoleSelection, PortAnnounceTransmit) shall be ignored on the receiver side. c

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-9-3"></span>frame type), if not otherwise specified within this specification.c*[\(RS\\_TS\\_20048\)](#page-6-5)*

machines without Announce message recognition. c*[\(RS\\_TS\\_20048\)](#page-6-5)*

**Note:** AUTOSAR implementations shall not send those messages.

<span id="page-10-6"></span>**[PRS\_TS\_00163]** d If [FramePrio](#page-43-0) exists, a frame format with priority and VLAN tags shall be used. Otherwise a frame format without priority and VLAN tags shall be used.

Some message extensions to the [\[1,](#page-46-1) IEEE 802.1 AS] are required. This is accomplished by a new AUTOSAR specific *TLV*, which is using a new IEEE CID (0x1A75FB) belonging to AUTOSAR only. An IEEE 802.1AS *TLV* is only available for the messagetype Announce (not considered by this specification) and Follow\_Up (extended by this specification). The organizationId of the new *TLV* identifies the AUTOSAR

The AUTOSAR *TLV* contains *Sub-TLVs* which always consist of a Type, a Length and

The usage of the *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle the *CRC* of a secured *Sub-TLV*. If the receiver does not support the *CRC* calculation, it might be possible, that a

If the *CRC* option is used, one side effect must be considered. Due to the fact, that Pdelay messages do not contain any *TLV*, a *CRC* protection of the related timestamps is not possible. If applications using a *CRC* for Follow\_Up together with a non-static Pdelay, unprotected Pdelay time values have to be mixed with protected Follow\_Up

<span id="page-10-4"></span>**[PRS\_TS\_00028]** d The message format, etc. shall be derived from [\[1,](#page-46-1) IEEE 802.1 AS] chapter 10. Media-independent layer specification and chapter 11. Media-dependent layer specification for full-duplex, point-to-point links, if not otherwise specified. c

**[PRS\_TS\_00181]** d The byte order for multibyte values is Big Endian, which is equal to the byte order defined by [\[1,](#page-46-1) IEEE 802.1 AS]. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0)*

<span id="page-10-5"></span>**[PRS\_TS\_00061]** d If [MessageCompliance](#page-43-1) is set to TRUE, Sync and Follow\_Up

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

format shall be supported acc. to [\[1,](#page-46-1) IEEE 802.1 AS]. c*[\(RS\\_TS\\_20048\)](#page-6-5)*

receiver just uses the given values, without evaluating the *CRC* itself.

time values, while calculating the value of the corresponding Time Base.

<span id="page-10-0"></span>**5.2 VLAN Support**

<span id="page-10-1"></span>**5.3 Message format**

*TLV*, which is succeeding the IEEE 802.1AS *TLV*.

<span id="page-10-7"></span>*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-10-3"></span>**5.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

**Note:** This implies one Time Domain (0).

c*[\(RS\\_TS\\_20048\)](#page-6-5)*

a data area.

*[RS\\_TS\\_20062\)](#page-8-2)*

11 of 47

<span id="page-10-2"></span>**5.3.1 Header format**

The table below gives an overview, how an [\[1,](#page-46-1) IEEE 802.1 AS] conformant Sync looks

**flags** 2 6 Octet 0: 0x02, Octet

**correctionField** 8 8 0..281474976710655ns

The table below gives an overview, how an [\[1,](#page-46-1) IEEE 802.1 AS] conformant Follow\_Up

— AUTOSAR CONFIDENTIAL —

1 0 0x10

2 2 44

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 2

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**reserved** 10 34 0

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 (UInteger16)

like.

**length of the message**

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**Header**

looks like.

12 of 47

*Sync Message Fields [IEEE 802.1AS]*

**Follow\_Up Message Header [IEEE 802.1AS]**

**tity**

**val**

*Sync Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

AUTOSAR FO Release 1.5.1

domainNumber = 0

[1ns = 2^16 = 0x0000

portIdentity from origin Time Aware End Station

=(UInteger16) (prevSyncSequenceId+1)

0000 0001 0000]

SyncSequenceId

LogSyncInterval

1: 0x08

10 20 (PortIdentity)

1 33 (Integer8) current-

Header]

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

34 0 [refer Sync Message

1 0 0x18

2 2 76

*Follow\_Up Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

**length of the message**

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**preciseOrigin-Timestamp**

**organizationSub-**

**cumulativeScaledRateOffset**

**Type**

13 of 47

**Follow\_Up information TLV**

**Header**

**tity**

**val**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 2

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**organizationId** 3 4 0x0080c2

**tlvType** 2 0 3 **lengthField** 2 2 28

*Follow\_Up Message Fields [IEEE 802.1AS]*

*Follow\_Up information TLV [IEEE 802.1AS]*

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 UInteger16)

**flags** 2 6 Octet 0: 0x00, Octet

**correctionField** 8 8 0..281474976710655ns

AUTOSAR FO Release 1.5.1

domainNumber = 0

[1ns = 2^16 = 0x0000

portIdentity from origin Time Aware End Station

0000 0001 0000]

SyncSequenceId

LogSyncInterval

preciseOriginTimestamp

((RateRatio-1)\*2^41)

information TLV

1: 0x08

10 20 (PortIdentity)

1 33 (Integer8) current-

34 0 [refer Follow\_Up Message Header]

10 34 (Timestamp)

3 7 1

5

— AUTOSAR CONFIDENTIAL —

32 44 refer Follow\_Up

4 10 (Integer32)

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

4

<span id="page-13-1"></span>**[PRS\_TS\_00062]** d If [MessageCompliance](#page-43-1) is set to FALSE, the Sync and Follow\_Up format shall be supported acc. to: [Follow\\_Up Message Header](#page-14-0) [\[AUTOSAR\]](#page-14-0)and [Sync Message Header \[AUTOSAR\]](#page-13-3)depending on configuration. c

**[PRS\_TS\_00063]** d If [MessageCompliance](#page-43-1) is set to FALSE, the Follow\_Up shall contain an AUTOSAR *TLV*, depending on configuration. c*[\(RS\\_TS\\_20048,](#page-6-5)*

2 14 0

12 16 0

4 28 0

<span id="page-13-3"></span>1 0 0x10

2 2 44

**gmTimeBaseIndi-**

**PhaseChange**

**scaledLastGm-FreqChange**

<span id="page-13-0"></span>**5.3.1.2 Sync and Follow\_Up acc. to AUTOSAR**

<span id="page-13-2"></span>*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 2

**reserved** 1 5 0

**reserved** 4 16 0

**domainNumber** 1 4 (UInteger8)

**flags** 2 6 Octet 0: 0x02,

**correctionField** 8 8 0..281474976710655ns

5

— AUTOSAR CONFIDENTIAL —

*[RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

**Message Header [AUTOSAR]**

**transportSpecific message-**

**length of the message**

**sourcePortIden-**

**tity**

14 of 47

*Sync Message Header [AUTOSAR]*

**type**

**cator**

**lastGm-**

AUTOSAR FO Release 1.5.1

domainNumber = 0..15

[1ns = 2^16 = 0x0000

portIdentity from origin Time Aware End Station

Octet 1: 0x08

0000 0001 0000]

10 20 (PortIdentity)

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

1 33 (Integer8) current-

Header]

2 2 76+10+Sum(Sub-TLVs)

1: 0x08

10 20 (PortIdentity)

1 33 (Integer8) current-

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

domainNumber = 0..15

[1ns = 2^16 = 0x0000

portIdentity from origin Time Aware End Station

0000 0001 0000]

SyncSequenceId

LogSyncInterval

34 0 [refer Sync Message

<span id="page-14-0"></span>1 0 0x18

4

**sequenceId** 2 30 (UInteger16)

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 2

**High Nibble Low Nibble Octets Offset Value**

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 (UInteger16)

**flags** 2 6 Octet 0: 0x00, Octet

**correctionField** 8 8 0..281474976710655ns

5

— AUTOSAR CONFIDENTIAL —

**reserved** 10 34 0

**logMessageInter-**

**PTP Message**

**length of the message**

**sourcePortIden-**

**logMessageInter-**

**Follow\_Up Message Fields [AUTOSAR]**

**tity**

**val**

15 of 47

**Header**

**Sync Message Fields [AUTOSAR]**

*Follow\_Up Message Header [AUTOSAR]*

**type**

**transportSpecific message-**

**val**

AUTOSAR FO Release 1.5.1

SyncSequenceId = (UInteger16) (prevSyncSequenceId+1)

LogSyncInterval

34 0 [refer Follow\_Up Message Header]

44 [refer Follow\_Up

802.1AS]

4 10 (Integer32)((RateRatio-1)\*2^41)

3 7 0x605676 [BCD coded

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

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

**Length** 1 1 3

**length of the field** 2 0 6 + Sum(*Sub-TLVs*) **organizationId** 3 4 0x1A75FB [AUTOSAR]

**Type** 1 0 0x28 [Time secured]

5

— AUTOSAR CONFIDENTIAL —

**tlvType** 2 0 3

**tlvType** 2 0 3 **length of the field** 2 2 28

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

16 of 47

**lastGm-PhaseChange**

**Type**

**Follow\_Up information TLV [IEEE 802.1AS]**

**Follow\_Up information TLV [AUTOSAR]**

**AUTOSAR TLV Sub-TLV: Time Secured**

**Follow\_Up information TLV**

**Header**

AUTOSAR FO Release 1.5.1

preciseOriginTimestamp

message] BitMask 0x02 [domainNumber] BitMask 0x04 [correctionField] BitMask 0x08 [sourcePortIdentity]

BitMask 0x20

SyncToGTM = 0

SyncToGTM = 0

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] 5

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

**Status** 1 2 BitMask 0x01 [SGW with

5

— AUTOSAR CONFIDENTIAL —

**AUTOSAR TLV Sub-TLV: Status Secured**

**AUTOSAR TLV Sub-TLV: Status Not Secured**

17 of 47

AUTOSAR FO Release 1.5.1

BitMask 0x10 [sequenceId]

[preciseOriginTimestamp] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToGTM = 0

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] 5

4

**Type** 1 0 0x60[UserData secured]

**Type** 1 0 0x61 [UserData not secured]

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**Type** 1 0 0x44 [OFS secured]

**OfsTimeSec** 6 3 0..281474976710655s

**Status** 1 13 BitMask 0x01 [SGW with

5

— AUTOSAR CONFIDENTIAL —

**OfsTimeNSec** 4 9 0..999999999ns

**reserved** 1 3 0

**Length** 1 1 5 **UserDataLength** 1 2 1..3

**High Nibble Low Nibble Octets Offset Value**

**CRC\_UserData** 1 6 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 5 **UserDataLength** 1 2 1..3

**reserved** 1 6 0

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 17 **OfsTimeDomain** 1 2 16..31

**AUTOSAR TLV Sub-TLV: UserData Secured**

**AUTOSAR TLV Sub-TLV: UserData Not Secured**

**AUTOSAR TLV Sub-TLV: OFS Secured**

18 of 47

AUTOSAR FO Release 1.5.1

4 BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToGTM = 0

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

4

**UserDataLength** 1 14 0..3 (default: 0) **UserByte\_0** 1 15 0..255 (default: 0) **UserByte\_1** 1 16 0..255 (default: 0) **UserByte\_2** 1 17 0..255 (default: 0)

**Type** 1 0 0x34 [OFS not secured]

**OfsTimeSec** 6 3 0..281474976710655s

**Status** 1 13 BitMask 0x01 [SGW with

**OfsTimeNSec** 4 9 0..999999999ns

**UserDataLength** 1 14 0..3 (default: 0) **UserByte\_0** 1 15 0..255 (default: 0) **UserByte\_1** 1 16 0..255 (default: 0) **UserByte\_2** 1 17 0..255 (default: 0)

<span id="page-18-1"></span>**[PRS\_TS\_00066]** d The messageLength of the Follow\_Up Message Header has to be adapted according to the length of all existing *TLVs*. c*[\(RS\\_TS\\_20048,](#page-6-5)*

— AUTOSAR CONFIDENTIAL —

**reserved** 1 18 0

<span id="page-18-0"></span>**5.3.1.3 Follow\_Up Message Header [AUTOSAR]**

*[RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

19 of 47

**CRC\_OFS** 1 18 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 17 **OfsTimeDomain** 1 2 16..31

**AUTOSAR TLV Sub-TLV: OFS Not Secured**

AUTOSAR FO Release 1.5.1

4 BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

<span id="page-19-4"></span>**[PRS\_TS\_00067]** d The AUTOSAR *TLV* Header has a multiplicity of 1. c*[\(](#page-6-5)*

**[PRS\_TS\_00068]** d If an AUTOSAR *TLV* Header exists, at least one AUTOSAR *Sub-*

**[PRS\_TS\_00069]** d If an AUTOSAR *TLV* Header exists, the lengthField shall be adapted according the number of existing AUTOSAR *Sub-TLVs*. c*[\(RS\\_TS\\_20048,](#page-6-5)*

<span id="page-19-7"></span>**[PRS\_TS\_00070]** d If an AUTOSAR *Sub-TLV* exists, it shall be placed after the

<span id="page-19-8"></span>**[PRS\_TS\_00071]** d If more than one AUTOSAR *Sub-TLV* exists, each *Sub-TLV* shall be placed after the preceding *Sub-TLV* without gaps. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0)*

**[PRS\_TS\_00072]** d If more than one AUTOSAR *Sub-TLV* exists, the positon of each

<span id="page-19-12"></span>**[PRS\_TS\_00074]** d The AUTOSAR *Sub-TLV*: Time Secured has a multiplicity of 1 and

<span id="page-19-10"></span>**[PRS\_TS\_00075]** d If [MessageCompliance](#page-43-1) is FALSE and [TLVFollowUpTime-](#page-44-0)[SubTLV](#page-44-0) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*: Time Secured. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0)*

<span id="page-19-13"></span>**[PRS\_TS\_00076]** d The AUTOSAR *Sub-TLV*: Status has a multiplicity of 1 and can either be *CRC* protected (Status Secured) or not (Status Not Secured). c*[\(RS\\_TS\\_20061,](#page-7-0)*

**[PRS\_TS\_00077]** d If [MessageCompliance](#page-43-1) is set to FALSE and [TLVFollowUpSta](#page-44-1)[tusSubTLV](#page-44-1) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*: Status. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

is only available, if *CRC* protection is required. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-19-6"></span>*TLV* must exist as well. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

AUTOSAR *TLV* Header. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

*Sub-TLV* is arbitrary. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-19-3"></span>**5.3.1.7 AUTOSAR** *TLV Sub-TLV***: Status Secured / Not Secured**

<span id="page-19-2"></span>**5.3.1.6 AUTOSAR** *TLV Sub-TLV***: Time Secured**

<span id="page-19-0"></span>**5.3.1.4 AUTOSAR** *TLV* **Header**

*[RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-19-9"></span>*[RS\\_TS\\_20062\)](#page-8-2)*

*[RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-19-11"></span>*[RS\\_TS\\_20062\)](#page-8-2)*

20 of 47

<span id="page-19-1"></span>**5.3.1.5 AUTOSAR TLV Sub-TLVs**

<span id="page-19-5"></span>*[RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-20-0"></span>**5.3.1.8 AUTOSAR** *TLV Sub-TLV***: UserData Secured / Not Secured**

incoming message consistently. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

outgoing message consistently. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-20-1"></span>**5.3.1.9 AUTOSAR** *TLV Sub-TLV***: OFS Secured / Not Secured**

*[RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-20-6"></span>*[RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-20-2"></span>**5.3.2 Body/Payload format**

Placeholder for upcoming Autosar releases.

*[RS\\_TS\\_20062\)](#page-8-2)*

*[RS\\_TS\\_20062\)](#page-8-2)*

21 of 47

<span id="page-20-4"></span>load bytes on bit-level.

<span id="page-20-5"></span>**[PRS\_TS\_00078]** d The AUTOSAR *Sub-TLV*: UserData has a multiplicity of 1 and can either be *CRC* protected (UserData Secured) or not (UserData Not Secured). c*[\(](#page-7-0)*

<span id="page-20-3"></span>**[PRS\_TS\_00079]** d If [MessageCompliance](#page-43-1) is set to FALSE and Follow\_Up TLV User Data configuration is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*: UserData. c*[\(RS\\_TS\\_20048,](#page-6-5)*

**[PRS\_TS\_00081]** d The AUTOSAR *Sub-TLV*: UserData shall be read from the current

<span id="page-20-7"></span>**[PRS\_TS\_00082]** d The AUTOSAR *Sub-TLV*: UserData shall be written to the next

<span id="page-20-8"></span>**[PRS\_TS\_00084]** d The AUTOSAR *Sub-TLV*: OFS has a multiplicity of 16 and can either be *CRC* protected (OFS Secured) or not (OFS Not Secured). c*[\(RS\\_TS\\_20061,](#page-7-0)*

<span id="page-20-9"></span>**[PRS\_TS\_00085]** d The element OfsTimeDomain of the AUTOSAR *Sub-TLV*: OFS shall contain the Offset Time Domain identifier, which is in a range between 16 and 31.

**Note:** Compared to CAN and FlexRay, Ethernet does need any optimization on pay-

**[PRS\_TS\_00086]** d If [MessageCompliance](#page-43-1) is set to FALSE and [TSynTLVFol](#page-44-2)[lowUpOFSSubTLV](#page-44-2) is set to TRUE, the Time Master shall send a Follow\_Up, which contains at least one AUTOSAR *Sub-TLV*: OFS. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20061,](#page-7-0)*

<span id="page-20-10"></span>**[PRS\_TS\_00088]** d The User Data of the AUTOSAR *Sub-TLV*: OFS shall be read from

<span id="page-20-11"></span>**[PRS\_TS\_00089]** d The User Data of the AUTOSAR *Sub-TLV*: OFS shall be written to

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

an incoming message consistently. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

an outgoing message consistently. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062\)](#page-8-2)*

<span id="page-21-0"></span>**5.3.3 Data Types**

Refer to [\[1,](#page-46-1) IEEE 802.1 AS].

<span id="page-21-1"></span>**5.4 Message types**

<span id="page-21-2"></span>**5.4.1 Data Messages**

Refer to [\[1,](#page-46-1) IEEE 802.1 AS].

Refer to [\[1,](#page-46-1) IEEE 802.1 AS].

<span id="page-21-3"></span>**5.4.2 Control Messages**

Refer to [\[1,](#page-46-1) IEEE 802.1 AS].

22 of 47

<span id="page-21-4"></span>**5.5 Services / Commands**

Placeholder for upcoming Autosar releases.

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-22-0"></span>**5.6 Sequences (lower layer)**

[Measurement \(Pdelay\)](#page-22-6)

<span id="page-22-4"></span>*[RS\\_TS\\_20066\)](#page-8-3)*

<span id="page-22-5"></span>Pdelay\_Req before.

23 of 47

<span id="page-22-1"></span>**5.6.1 Pdelay Protocol for Latency Calculation**

**Figure 5.1: Propagation Delay Measurement (Pdelay)**

• or runtime-based values calculated by Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up according to [Figure 5.1: Propagation Delay](#page-22-6)

depending on configuration of [GlobalTimeTxPdelayReqPeriod](#page-43-2) c*[\(RS\\_TS\\_20048,](#page-6-5)*

**[PRS\_TS\_00154]** d If [GlobalTimeTxPdelayReqPeriod](#page-43-2) is not equal to 0 and if the Pdelay latency calculation result exceeds [PdelayLatencyThreshold](#page-43-3), the measured value shall be discarded and the previous value shall be kept.c*[\(RS\\_TS\\_20048\)](#page-6-5)*

<span id="page-22-3"></span>**[PRS\_TS\_00004]** d A Pdelay\_Resp timeout or incomplete Pdelay protocol shall stop the latency calculation algorithm. In such cases, the device shall use the latest suc-

**Note:** A timeout is detected, when sending the next subsequent Pdelay\_Req before receiving the Pdelay\_Resp resp. Pdelay\_Resp\_Follow\_Up belonging to the

**[PRS\_TS\_00164]** d Time Master and Time Slave shall observe the Pdelay timeout as given by PdelayRespAndRespFollowUpTimeout , if a Pdelay\_Req has been transmitted (waiting for Pdelay\_Resp) or if a Pdelay\_Resp has been received (wait-

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-22-6"></span><span id="page-22-2"></span>**[PRS\_TS\_00003]** d The Time Sync module shall use for latency calculation

• either static Pdelay values (GlobalTimePropagationDelay)

cessful calculated latency value.c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20051\)](#page-7-1)*

ing for Pdelay\_Resp\_Follow\_Up). A value of 0 deactivates this timeout observation.

<span id="page-23-5"></span>**[PRS\_TS\_00210]** d If a reception timeout occurs (refer to [\[PRS\\_TS\\_00164\]](#page-22-5)), any received Pdelay\_Resp resp Pdelay\_Resp\_Follow\_Up shall be ignored, until a new

<span id="page-23-6"></span>**[PRS\_TS\_00140]** d If [GlobalTimeTxPdelayReqPeriod](#page-43-2) equals 0, Time Master and Time Slave shall not measure the propagation delay. The Time Slave shall use a static value [GlobalTimePropagationDelay](#page-43-4) as propagation delay instead. c

**Note:** Since [GlobalTimeTxPdelayReqPeriod](#page-43-2) is ECU specific, neither a Time Master nor all Time Slaves have to measure the propagation delay. Global Time Synchronization in AUTOSAR does yet not define dynamic reconfiguration or backup strategies that will reassign the role as Time Master, therefore propagation delay measurements make currently no sense for a Time Master (although a Time Master shall be able to

**[PRS\_TS\_00141]** d If [GlobalTimeTxPdelayReqPeriod](#page-43-2) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay using Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up as defined in [\[1,](#page-46-1) IEEE802.1 AS] chapter 11.1.2 "Propagation delay measurement". c*[\(RS\\_TS\\_20048,](#page-6-5)*

<span id="page-23-4"></span>**[PRS\_TS\_00149]** d If [GlobalTimeTxPdelayReqPeriod](#page-43-2) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay only on that Time Domain with the lowest Time Domain ID and shall use this value to adjust all

**Note:** There is no need to measure the propagation delay for all Time Domains, because the same value is expected. This requirement ensures also the usage of Time

<span id="page-23-3"></span>**[PRS\_TS\_00142]** d If [GlobalTimeTxPdelayReqPeriod](#page-43-2) is greater than 0,Global-TimePropagationDelay shall be used as default value for the propagation delay, until first valid propagation delay has been measured. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-3)*

<span id="page-23-0"></span>**[PRS\_TS\_00011]** d If [GlobalTimeTxPdelayReqPeriod](#page-43-2) is greater than 0, Time Master and Time Slave shall periodically transmit Pdelay\_Req for latency calculation with the cycle [GlobalTimeTxPdelayReqPeriod](#page-43-2) as defined in [\[1,](#page-46-1) IEEE 802.1 AS] chapter 11.1.2 "Propagation delay measurement". c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-3)*

**Note:** [GlobalTimePdelayRespEnable](#page-43-5) allows disabling of Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up, if no Pdelay\_Req is expected to be received, i.e. for the Time Master, if all Time Slaves have set [GlobalTimeTxPdelayReqPeriod](#page-43-2) to 0 or for any Time Slave if the Time Master has set [GlobalTimeTxPdelayReqPeriod](#page-43-2) to

**[PRS\_TS\_00012]** d If [GlobalTimePdelayRespEnable](#page-43-5) is set to TRUE, Time Master and Time Slave shall react to Pdelay\_Req by transmitting Pdelay\_Resp for latency

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

Pdelay\_Req has been sent. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20051\)](#page-7-1)*

corresponding Time Bases. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-3)*

Domain 0 for Pdelay, to be compatible to [\[1,](#page-46-1) IEEE 802.1 AS].

<span id="page-23-2"></span>handle Pdelay\_Req initiated by a Time Slave).

c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20051\)](#page-7-1)*

*[\(RS\\_TS\\_20066\)](#page-8-3)*

*[RS\\_TS\\_20066\)](#page-8-3)*

<span id="page-23-1"></span>0.

24 of 47

calculation as defined in [\[1,](#page-46-1) IEEE 802.1 AS] chapter 11.1.2 "Propagation delay mea-

<span id="page-24-7"></span>**[PRS\_TS\_00143]** d If GlobalTimePdelayRespEnable is set to FALSE, Pde-

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Time Base then he is the Global Time master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs, an ECU could be Time Master (or even

<span id="page-24-4"></span>**[PRS\_TS\_00050]** d The Time Master shall support the transmission of Sync and Follow\_Up according as well as the transmission and reception of Pdelay\_Req, Pde-

<span id="page-24-3"></span>**[PRS\_TS\_00016]** d The Time Master shall periodically transmit Sync with the cycle [GlobalTimeTxPeriod](#page-43-6) as defined in [\[1,](#page-46-1) IEEE 802.1 AS] chapter 11.1.3 "Transport of time-synchronization information", if the GLOBAL\_TIME\_BASE bit within the time-BaseStatus, which is read from the corresponding Time Base, is set and [Global-](#page-43-6)

<span id="page-24-6"></span>**[PRS\_TS\_00018]** d The preciseOriginTimestamp as calculated above, shall be used in the transmission of the Follow\_Up as defined in [\[1,](#page-46-1) IEEE 802.1 AS] chapter

<span id="page-24-5"></span>**[PRS\_TS\_00186]** d If multiple frames are triggered at the same time, the frames shall

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

11.1.3 "Transport of time-synchronization information". c*[\(RS\\_TS\\_20048\)](#page-6-5)*

Global Time Master) for one Time Base and Time Slave for another Time Base.

lay\_Resp and Pdelay\_Resp\_Follow\_Up. c*[\(RS\\_TS\\_20047,](#page-6-6) [RS\\_TS\\_20048\)](#page-6-5)*

lay\_Resp and Pdelay\_Resp\_Follow\_Up shall be omitted. c*[\(RS\\_TS\\_20066\)](#page-8-3)*

surement". c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20066\)](#page-8-3)*

munication network, being a source for this Time Base.

[TimeTxPeriod](#page-43-6) is not 0. c*[\(RS\\_TS\\_20047,](#page-6-6) [RS\\_TS\\_20048\)](#page-6-5)*

4. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up

<span id="page-24-0"></span>**5.6.2 Acting as Time Master**

<span id="page-24-1"></span>**5.6.2.1 Message Processing**

<span id="page-24-2"></span>**5.6.2.1.1 Frame Debouncing**

be sent in the following order:

1. Sync

2. Follow\_Up

3. Pdelay\_Req

c*[\(RS\\_TS\\_20047\)](#page-6-6)*

25 of 47

Sub-TLV.Type

CRC\_SUPPORTED CRC\_NOT\_SUPPORTED

<span id="page-25-0"></span>**5.6.2.2 Message Field Calculation and Assembling**

Follow\_Up Message Header [IEEE 802.1AS]

*[RS\\_TS\\_20063\)](#page-8-4)*

be considered. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

[GlobalTimeTxCrcSe](#page-45-1)[cured](#page-45-1)

<span id="page-25-1"></span>**5.6.2.2.1 SGW Calculation**

<span id="page-25-2"></span>**5.6.2.2.2 OFS Calculation**

c*[\(RS\\_TS\\_20063\)](#page-8-4)*

26 of 47

<span id="page-25-5"></span>**[PRS\_TS\_00092]** d If [MessageCompliance](#page-43-1) is set to FALSE, a Time Master shall add an *AUTOSAR TLV* to the Follow\_Up frame. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2)*

<span id="page-25-4"></span>**[PRS\_TS\_00091]** d If [MessageCompliance](#page-43-1) is set to FALSE, CRC\_SUPPORT shall

<span id="page-25-6"></span>**[PRS\_TS\_00093]** d Depending on CRC\_SUPPORT the

0x28 *Sub-TLV*: Time Secured is *CRC* secured

0x50 *Sub-TLV*: Status is *CRC* secured

0x60 *Sub-TLV*: UserData is *CRC* secured

0x44 *Sub-TLV*: OFS is *CRC* secured

<span id="page-25-3"></span>**[PRS\_TS\_00094]** d The *SGW* value (Time Gateway synchronization status) shall be mapped to the Status element of the *AUTOSAR Sub-TLV*: Status resp. the *AUTOSAR Sub-TLV*: OFS. If the SYNC\_TO\_GATEWAY is set, the *SGW* value shall be *SyncToSub-*

<span id="page-25-7"></span>**[PRS\_TS\_00095]** d The Time Master of an Offset Time Base shall send the "second" part of the Offset Time Base value via the OfsTimeSec element of the corresponding AUTOSAR *Sub-TLV*: OFS and the "nanosecond" part of the Offset Time Base value via the OfsTimeNSec element of the corresponding AUTOSAR *Sub-TLV*: OFS

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

*Domain*. Otherwise, it shall be *SyncToGTM*. c*[\(RS\\_TS\\_20052,](#page-7-2) [RS\\_TS\\_20054\)](#page-7-3)*

Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type shall be: c*[\(RS\\_TS\\_20061\)](#page-7-0)*

AUTOSAR FO Release 1.5.1

n.a.

0x51 *Sub-TLV*: Status is not *CRC* secured

0x61 *Sub-TLV*: UserData is not *CRC* secured

0x34 *Sub-TLV*: OFS is not *CRC* secured

<span id="page-26-2"></span>**[PRS\_TS\_00097]** d The DataID shall be calculated as: DataID = DataIDList[Follow\_Up.sequenceId mod 16], where DataIDList is given by

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-26-5"></span>**[PRS\_TS\_00182]** d If applying the *CRC* calculation on multibyte values, the byte order shall be such, that the byte containing the most significant bit of the value shall be used

<span id="page-26-6"></span>**[PRS\_TS\_00184]** d If applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset

<span id="page-26-3"></span>**[PRS\_TS\_00098]** d If [GlobalTimeTxCrcSecured](#page-45-1) is CRC\_SUPPORTED, the Time Master shall write the contents of [CrcTimeFlagsTxSecured](#page-45-2) to CRC\_Time\_Flags

Header

BitMask 0x20 n.a. CRCPrecise -

<span id="page-26-4"></span>**[PRS\_TS\_00099]** d If CrcTimeFlagsTxSecured is supported, the Time Master shall calculate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcTime-](#page-45-2)[FlagsTxSecured](#page-45-2) acc. to the rule in the table below and the DataID. The data ele-

2. the domainNumber inside the Follow\_Up Message Header, if

— AUTOSAR CONFIDENTIAL —

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

ments used for the calculation of the CRC shall apply the following order:

BitMask 0x01 CRCMessageLength n.a. BitMask 0x02 CRCDomainNumber n.a. BitMask 0x04 [CrcCorrectionField](#page-44-3) n.a. BitMask 0x08 CRCSourcePortIdentity n.a. BitMask 0x10 CRCSequenceIdentity n.a.

[CrcTimeFlagsTxSecured](#page-45-2) contents:

<span id="page-26-0"></span>**5.6.2.2.3 CRC Calculation**

first. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

shall be used first. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

acc. to the following rule. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

1. the value of CRC\_Time\_Flags

27 of 47

CRC\_Time\_Flags contains BitMask *0x02*

configuration for the Follow\_Up. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

of data elements of Time Synchronization messages.

<span id="page-26-1"></span>**5.6.2.2.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

CRC\_Time\_Flags Follow\_Up Message

AUTOSAR FO Release 1.5.1

Follow\_Up Message Field

OriginTimestamp

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

*For* CRC\_Time\_0 *calculation considered contents:*

3. the sourcePortIdentity inside the Follow\_Up Message Header, if

4. the preciseOriginTimestamp inside the Follow\_Up Message Field, if

Follow\_Up **Message Header**

BitMask 0x01 n.a. n.a. BitMask 0x02 CRCDomainNumber n.a. BitMask 0x04 n.a. n.a. BitMask 0x08 CRCSourcePortIdentity n.a. BitMask 0x10 n.a. n.a. BitMask 0x20 n.a. CRCPrecise -

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

**Note:** CRC\_Time\_Flags is having the same value like the configuration item [Crc-](#page-45-2)[TimeFlagsTxSecured](#page-45-2), whereas the resulting *CRC* of the dependent items remains

**[PRS\_TS\_00100]** d If [GlobalTimeTxCrcSecured](#page-45-1) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [Crc-](#page-45-2)[TimeFlagsTxSecured](#page-45-2) acc. to the rule in the table below and the DataID. The data

2. the *messageLength* inside the Follow\_Up Message Header, if

3. the [CrcCorrectionField](#page-44-3) inside the Follow\_Up Message Header, if

4. the sequenceId inside the Follow\_Up Message Header, if

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

elements used for the calculation of the *CRC* shall apply the following order:

*CRC\_Time\_Flags*contains BitMask *0x08*

*CRC\_Time\_Flags* contains BitMask *0x20*

5. the DataID

**If** CRC\_Time\_Flags **is set to 1**

<span id="page-27-0"></span>network wide unchanged.

5. the DataID

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

28 of 47

1. the value of CRC\_Time\_Flags

CRC\_Time\_Flags contains BitMask 0x01

CRC\_Time\_Flags contains BitMask 0x04

CRC\_Time\_Flags contains BitMask 0x10

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

AUTOSAR FO Release 1.5.1

Follow\_Up **Message Field**

OriginTimestamp

**For** CRC\_Time\_1 **calculation considered contents:**

Follow\_Up **Message Header**

**Note:** CRC\_Time\_Flags has the same value as the configuration item [CrcTime-](#page-45-2)

<span id="page-28-5"></span>**[PRS\_TS\_00101]** d If [GlobalTimeTxCrcSecured](#page-45-1) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_STATUS by considering the contents of

<span id="page-28-6"></span>**[PRS\_TS\_00102]** d If [GlobalTimeTxCrcSecured](#page-45-1) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID

<span id="page-28-7"></span>**[PRS\_TS\_00103]** d If [GlobalTimeTxCrcSecured](#page-45-1) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID (in this order). c

<span id="page-28-4"></span>**[PRS\_TS\_000104]** d For each transmission of a Time Synchronization message, the

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

Time Synchronization module shall assemble the message as follows:

<span id="page-28-0"></span>**5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured**

<span id="page-28-1"></span>**5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

<span id="page-28-2"></span>**5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2) [RS\\_TS\\_20063\)](#page-8-4)*

Status and DataID (in this order). c*[\(RS\\_TS\\_20061\)](#page-7-0)*

(in this order). c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-28-3"></span>**5.6.2.2.4 Message Assembling**

29 of 47

BitMask 0x01 messageLength n.a. BitMask 0x02 n.a. n.a. BitMask 0x04 [CrcCorrectionField](#page-44-3). n.a. BitMask 0x08 n.a. n.a. BitMask 0x10 sequenceId n.a. BitMask 0x20 n.a. n.a. BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

**If** CRC\_Time\_Flags **is set to 1**

[FlagsTxSecured](#page-45-2).

AUTOSAR FO Release 1.5.1

Follow\_Up **Message Field**

2. If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp and Mes-

For 4: Calculate *CRC* (configuration dependent) and copy all data to the appropriate position within the related message c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2) [RS\\_TS\\_20063\)](#page-8-4)*

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

<span id="page-29-3"></span>**[PRS\_TS\_00023]** d The Time Slave shall support the reception of Sync and Follow\_Up according [\[1,](#page-46-1) IEEE 802.1 AS] as well as the transmission and reception of Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up,

<span id="page-29-4"></span>**[PRS\_TS\_00025]** d For each configured Time Slave the Ethernet module shall observe the reception timeout [GlobalTimeFollowUpTimeout](#page-43-7) between the Sync and its Follow\_Up. If the reception timeout occurs, the sequence shall be reset (i.e. waiting for a new Sync). A value of 0 deactivates this timeout observation. c*[\(RS\\_TS\\_20048,](#page-6-5)*

**Note:** A timeout is detected when receiving the next subsequent Sync before receiving the Follow\_Up belonging to the Sync before. The general timeout monitoring for the Time Base update is located in the Implementation of Time Synchronization and not in

<span id="page-29-5"></span>**[PRS\_TS\_00105]** d If [MessageCompliance](#page-43-1) is set to FALSE, RxCrcValidated

<span id="page-29-6"></span>**[PRS\_TS\_00106]** d If [MessageCompliance](#page-43-1) is set to FALSE, a Time Slave shall check if an AUTOSAR *TLV* in the Follow\_Up frame exists. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

shall be considered. c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2) [RS\\_TS\\_20063\)](#page-8-4)*

segment of a communication network, being a consumer for this Time Base .

[\[PRS\\_TS\\_00140\]](#page-23-6), [\[PRS\\_TS\\_00141\]](#page-23-2),[\[PRS\\_TS\\_00004\]](#page-22-3). c*[\(RS\\_TS\\_20048\)](#page-6-5)*

<span id="page-29-2"></span>**5.6.3.2 Message Field Validation and Disassembling**

4. If Follow\_Up: Calculate AUTOSAR *TLV* (configuration dependent)

1. If Sync: Calculate Message Header

3. If Follow\_Up: Calculate IEEE *TLV*

<span id="page-29-0"></span>**5.6.3 Acting as Time Slave**

<span id="page-29-1"></span>**5.6.3.1 Message processing**

*[RS\\_TS\\_20051\)](#page-7-1)*

<span id="page-29-7"></span>*[RS\\_TS\\_20063\)](#page-8-4)*

30 of 47

the provider modules.

sage Header inclusive [CrcCorrectionField](#page-44-3)

**[PRS\_TS\_00107]** d The *CRC* of the Follow\_Up *TLV* shall be validated, depending on [RxCrcValidated](#page-44-4) and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type acc. to: c

[RxCrcValidated](#page-44-4) CRC\_VALIDATED CRC\_NOT\_VALIDATED 0x28 Sub-TLV: Time Secured is CRC secured

> 0x50 Sub-TLV: Status is CRC secured

0x60 Sub-TLV: UserData is CRC secured

0x44 Sub-TLV: OFS is CRC secured

<span id="page-30-0"></span>**[PRS\_TS\_00108]** d The *CRC* of the Follow\_Up *TLV* shall be ignored, if [RxCr](#page-44-4)[cValidated](#page-44-4) is set to CRC\_IGNORED and the Follow\_Up.TLV[AUTOSAR].Sub-

> 0x28 Sub-TLV: Time Secured is CRC secured

> 0x50 Sub-TLV: Status is CRC secured

0x60 Sub-TLV: UserData is CRC secured

0x44 Sub-TLV: OFS is CRC secured

<span id="page-30-1"></span>**[PRS\_TS\_00109]** d The *CRC* of the Follow\_Up *TLV* shall be either validated or not validated, if [RxCrcValidated](#page-44-4) is set to CRC\_OPTIONAL and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type contains any of the following defined

> 0x28 Sub-TLV: Time Secured is CRC secured

> 0x50 Sub-TLV: Status is CRC secured

> > 5

— AUTOSAR CONFIDENTIAL —

Sub-TLV.Type

Sub-TLV.Type

CRC shall be validated CRC shall not be validated

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

TLV.Type contains any of the following defined values: c*[\(RS\\_TS\\_20061\)](#page-7-0)*

[RxCrcValidated](#page-44-4) CRC\_IGNORED

[RxCrcValidated](#page-44-4) CRC\_OPTIONAL

*[\(RS\\_TS\\_20061\)](#page-7-0)*

values: c*[\(RS\\_TS\\_20061\)](#page-7-0)*

31 of 47

AUTOSAR FO Release 1.5.1

Sub-TLV.Type

n.a.

0x51 Sub-TLV: Status is not CRC secured

0x61 Sub-TLV: UserData is not CRC secured

0x34 Sub-TLV: OFS is not CRC secured

n.a.

0x51 Sub-TLV: Status is not CRC secured

0x61 Sub-TLV: UserData is not CRC secured

0x34 Sub-TLV: OFS is not CRC secured

n.a.

0x51 Sub-TLV: Status is not CRC secured

4 0x60 Sub-TLV: UserData is CRC secured

0x44 Sub-TLV: OFS is CRC secured

<span id="page-31-3"></span>**[PRS\_TS\_00207]** d If [MessageCompliance](#page-43-1) is set to TRUE the SYNC\_TO\_GATEWAY

<span id="page-31-6"></span>**[PRS\_TS\_00156]** d The *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of the AUTOSAR *Sub-TLV*: Status resp. the AUTOSAR *Sub-TLV*: OFS. If the *SGW* value is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set. Otherwise, it shall be zero.

<span id="page-31-4"></span>**[PRS\_TS\_00208]** d If [MessageCompliance](#page-43-1) is set to FALSE and if an *AUTOSAR Sub-TLV:* Status in the Follow\_Up message does not exist, the SYNC\_TO\_GATEWAY bit

<span id="page-31-5"></span>**[PRS\_TS\_00209]** d If [MessageCompliance](#page-43-1) is set to FALSE and if an *AUTOSAR TLV* in the Follow\_Up message exists the *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of each *AUTOSAR Sub-TLV*: OFS that is part of the *AUTOSAR TLV*. If the *SGW* value is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to one. Otherwise, it

<span id="page-31-9"></span>**[PRS\_TS\_00110]** d The Time Slave of an Offset Time Base shall calculate the Offset Time Base from the OfsTimeSec element of the corresponding AUTOSAR *Sub-TLV*: OFS and the OfsTimeNSec element of the corresponding AUTOSAR *Sub-TLV*: OFS.

<span id="page-31-7"></span>**[PRS\_TS\_00112]** d The DataID shall be calculated as: DataID = DataIDList[Follow\_Up.sequenceId mod 16], where DataIDList is given by

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

bit within timeBaseStatus shall be set to zero. c*[\(RS\\_TS\\_20052\)](#page-7-2)*

within timeBaseStatus shall be set to zero. c*[\(RS\\_TS\\_20052\)](#page-7-2)*

<span id="page-31-0"></span>**5.6.3.2.1 SGW Calculation**

c*[\(RS\\_TS\\_20053,](#page-7-4) [RS\\_TS\\_20054\)](#page-7-3)*

shall be set to zero. c*[\(RS\\_TS\\_20052\)](#page-7-2)*

<span id="page-31-1"></span>**5.6.3.2.2 OFS Calculation**

<span id="page-31-2"></span>**5.6.3.2.3 CRC Validation**

configuration for the Follow\_Up. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-31-8"></span>of data elements of Time Synchronization messages.

c*[\(RS\\_TS\\_20063\)](#page-8-4)*

32 of 47

AUTOSAR FO Release 1.5.1

0x61 Sub-TLV: UserData is not CRC secured

0x34 Sub-TLV: OFS is not CRC secured

**[PRS\_TS\_00183]** d If applying the *CRC* calculation on multibyte values, the byte order shall be such that the byte containing the most significant bit of the value shall be used

<span id="page-32-3"></span>**[PRS\_TS\_00185]** d If applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset

<span id="page-32-2"></span>**[PRS\_TS\_00157]** d If [RxCrcValidated](#page-44-4) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* as defined in [CrcFlagsRx-](#page-44-5)

Header

<span id="page-32-1"></span>**[PRS\_TS\_00113]** d If [RxCrcValidated](#page-44-4) is set to CRC\_VALIDATED or CRC\_OPTIONAL, , the Time Slave shall validate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-44-5) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus validation of the

2. the domainNumber inside the Follow\_Up Message Header, if [CrcDomain-](#page-44-7)

3. the preciseOriginTimestamp inside the Follow\_Up Message Field, if [Crc-](#page-44-10)

5. the sourcePortIdentity inside the Follow\_Up Message Header, if [Crc-](#page-44-8)

— AUTOSAR CONFIDENTIAL —

[CrcMessageLength](#page-44-6) messageLength n.a. [CrcDomainNumber](#page-44-7) domainNumber n.a. [CrcCorrectionField](#page-44-3) [CrcCorrectionField](#page-44-3) n.a. [CrcSourcePortIdentity](#page-44-8) sourcePortIdentity n.a.

[CrcSequenceId](#page-44-9) sequenceId n.a.

Validate if [CrcFlagsRxValidated](#page-44-5) element is set to TRUE:

n.a. preciseOriginTimes-

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

first. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

shall be used first. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

CrcPrecise - OriginTimestamp

*CRC* shall apply the following order:

[Number](#page-44-7) is set to TRUE

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

33 of 47

1. the value of CRC\_Time\_Flags

[PreciseOriginTimestamp](#page-44-10)is set to TRUE

4. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-31-7))

[SourcePortIdentity](#page-44-8) is set to TRUE

<span id="page-32-0"></span>**5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured**

[Validated](#page-44-5) acc. to the following rule. c*[\(RS\\_TS\\_20061\)](#page-7-0)*

Element Follow\_Up Message

AUTOSAR FO Release 1.5.1

Follow\_Up Message Field

tamp

n.a. preciseOriginTimes-

For CRC\_Time\_0 verification required contents:

Follow\_Up Message Header

[CrcMessageLength](#page-44-6) n.a. n.a. [CrcDomainNumber](#page-44-7) domainNumber n.a. [CrcCorrectionField](#page-44-3) n.a. n.a. [CrcSourcePortIdentity](#page-44-8) sourcePortIdentity n.a.

[CrcSequenceId](#page-44-9) n.a. n.a.

<span id="page-33-0"></span>**[PRS\_TS\_00114]** d If [RxCrcValidated](#page-44-4) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-44-5) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus validation of the

2. the messageLength inside the Follow\_Up Message Header, if [CrcMessage-](#page-44-6)

3. the [CrcCorrectionField](#page-44-3) inside the Follow\_Up Message Header, if [Crc-](#page-44-3)

4. the sequenceId inside the Follow\_Up Message Field, if [CrcSequenceId](#page-44-9) is

Follow\_Up Message Header

[CrcMessageLength](#page-44-6) messageLength n.a. [CrcDomainNumber](#page-44-7) n.a. n.a. [CrcCorrectionField](#page-44-3) [CrcCorrectionField](#page-44-3) n.a. [CrcSourcePortIdentity](#page-44-8) n.a. n.a.

[CrcSequenceId](#page-44-9) sequenceId n.a.

— AUTOSAR CONFIDENTIAL —

For CRC\_Time\_1 verification required contents:

n.a. n.a.

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

If [CrcFlagsRxValidated](#page-44-5) element is set to TRUE:

> CrcPrecise - OriginTimestamp

*CRC* shall apply the following order:

[Length](#page-44-6) is set to TRUE

set to TRUE

If [CrcFlagsRxValidated](#page-44-5) element is set to TRUE:

> CrcPrecise - OriginTimestamp

c*[\(RS\\_TS\\_20061\)](#page-7-0)*

34 of 47

1. the value of CRC\_Time\_Flags

[CorrectionField](#page-44-3) is set to TRUE

5. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-31-7))

AUTOSAR FO Release 1.5.1

Follow\_Up Message Field

tamp

Follow\_Up Message Field

<span id="page-34-0"></span>**5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured**

<span id="page-34-1"></span>**5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

UserByte\_2 and DataID (in this order). c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-34-2"></span>**5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

(in this order). c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20063\)](#page-8-4)*

*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2) [RS\\_TS\\_20063\)](#page-8-4)*

pending on configuration of [RxCrcValidated](#page-44-4)

<span id="page-34-3"></span>**5.6.3.2.4 Message Disassembling**

of the corresponding Sync.

(configuration dependent).

35 of 47

<span id="page-34-4"></span>**[PRS\_TS\_00115]** d If [RxCrcValidated](#page-44-4) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_Status by considering the contents of Status and DataID (in this order). c*[\(RS\\_TS\\_20061\)](#page-7-0)*

<span id="page-34-5"></span>**[PRS\_TS\_00116]** d If [RxCrcValidated](#page-44-4) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0, UserByte\_1,

<span id="page-34-6"></span>**[PRS\_TS\_00117]** d If [RxCrcValidated](#page-44-4) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID

<span id="page-34-7"></span>**[PRS\_TS\_00118]** d If the Type of a *Sub-TLV* cannot be recognized at the receiver side, it shall be ignored and the next subsequent *Sub-TLV* shall be evaluated. c

**Note:** The Length field of each *Sub-TLV* is always at the same position within each *Sub-TLV*. It will be used to jump over the unknown *Sub-TLV* to the next Type field.

<span id="page-34-8"></span>**[PRS\_TS\_00119]** d For each received Time Synchronization message, the time synchronization protocol shall validate the message as follows (all conditions must match):

1. If Follow\_Up: The sequenceId of the Follow\_Up matches the sequenceId

2. If Follow\_Up: Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type matches de-

3. The Time Domain matches to the defined Time Domain range for each domain-Number resp. to the element *OfsTimeDomain* of the AUTOSAR *Sub-TLV*: OFS

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

4. The Time Domain matches to one of the configured Time Domains

5. If Follow\_Up: The range of the element OfsTimeNSec of the AUTOSAR *Sub-*

6. If *Follow\_Up*: All *CRCs* (including DataID) matching depending on the configu-

<span id="page-35-2"></span>**[PRS\_TS\_00120]** d For each received Time Synchronization message, the Time synchronization protocol shall disassemble the message after successful validation. c

2. Time Gateways, resp. Time Aware Bridges, where the local Ethernet-Controller

The extension "Time measurement with Switches" focusses on 2. A Switch device leads to additional delays, which have to be considered for the calculation of the corresponding Time Base. Additionally, the support of time stamping in HW is a Switch-Port specific feature, which leads to an extension of the used function APIs. These APIs enabling a Switch port specific detection of ingress and egress messages together with

If the Switch Management and Global Time support is implemented as a part of the program running on the Switch HW, this will not be considered by 2. For this case, the

**[PRS\_TS\_00053]** d Time measurement with Switches supports the use case "Time Aware Bridge with GTM as Management CPU" like

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

In a time aware Ethernet network, two basic HW types of control units exists:

1. Endpoints directly working on a local Ethernet-Controller

*TLV*: OFS matches the defined range of 0..999999999.

ration of [RxCrcValidated](#page-44-4) and [CrcFlagsRxValidated](#page-44-5).

c*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2) [RS\\_TS\\_20063\)](#page-8-4)*

*[\(RS\\_TS\\_20061,](#page-7-0) [RS\\_TS\\_20062,](#page-8-2) [RS\\_TS\\_20063\)](#page-8-4)*

<span id="page-35-0"></span>**5.7 Time measurement with Switches**

connects to an external Switch device.

a given timestamp, if enabled.

36 of 47

<span id="page-35-1"></span>behavior can be seen as described in 1.

shown in Figure [Figure 5.2](#page-36-1). c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

<span id="page-36-1"></span>**Figure 5.2: Time Aware Bridge with GTM as Management CPU**

<span id="page-36-0"></span>**[PRS\_TS\_00054]** d Time measurement with Switches supports the use case "Time Aware Bridge with GTM not as Management

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

37 of 47

CPU" like shown in [Figure 5.3](#page-37-3). c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

<span id="page-37-3"></span>**Figure 5.3: Time Aware Bridge with GTM not as Management CPU**

<span id="page-37-1"></span>**[PRS\_TS\_00055]** d The path delay measurement will be done always as Port-to-Port measurement like specified in in [\[1,](#page-46-1) IEEE 802.1 AS] chapter 11.1.2 Propagation delay measurement for the device external Ethernet path. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

<span id="page-37-2"></span>**[PRS\_TS\_00056]** d The inner delay of the Ethernet path (Residence Time) is determined at the time where Sync is received and transmitted, by using the message

**Note:** This belongs to the fact, that the Residence Time might be discontinuous, depending on the current busload, while Sync messages are transmitted / received, the Switch HW architecture and the message forwarding method. A static delay measurement method for this part of the communication path might lead to an unprecise time measurement. Nevertheless, static Residence Time parameters are considered by this specification, to increase the performance while calculating the Global Time resp. the [CrcCorrectionField](#page-44-3) and the flexibility to support different Switch devices, such as

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-37-0"></span>**5.8 Pdelay and Time Synchronization measurement point**

specific ingress and egress timestamps. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

Switches, which do not support time stamping on each ingress or egress port.

38 of 47

<span id="page-38-0"></span>**5.9 Time Aware Bridge with GTM as Management CPU**

<span id="page-38-1"></span>**[PRS\_TS\_00057]** d Time measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" following the given timestamping points

<span id="page-38-2"></span>**Figure 5.4: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

**Figure 5.5: Pdelay message flow with Timestamping points for Time Aware Bridge with**

— AUTOSAR CONFIDENTIAL —

<span id="page-38-3"></span>Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**Aware Bridge with GTM as Management CPU**

**GTM as Management CPU**

39 of 47

like shown in [Figure 5.4](#page-38-2)and [Figure 5.5](#page-38-3) c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

**Note:** The picture [Figure 5.4](#page-38-2) and Figure [Figure 5.5](#page-38-3) shows an example Port

**[PRS\_TS\_00058]** d Time measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" considers the inner Switch delay by a modification of the [CrcCorrectionField](#page-44-3) as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp like shown in [Figure 5.6](#page-39-3). c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

**Figure 5.6: Timestamping sequence for Time Aware Bridge with GTM as Management**

**Note:** The calculation in [Figure 5.6](#page-39-3) shows an example Port selection as simplifica-

**[PRS\_TS\_00166]** d If [GlobalTimeUplinkToTxSwitchResidenceTime](#page-44-11) is set to 0, the Ethernet module shall ignore this parameter and measure the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) by using always the ingress (**T2**) and egress (**T3**) timestamp as given in [Figure 5.6](#page-39-3). c

<span id="page-39-2"></span>**[PRS\_TS\_00167]** d If [GlobalTimeUplinkToTxSwitchResidenceTime](#page-44-11) is greater than 0, the Ethernet module shall use this parameter as value for the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) instead of using the measurement method described in [\[PRS\\_TS\\_00166\]](#page-39-1). c*[\(RS\\_TS\\_20048,](#page-6-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-39-0"></span>selection as simplification.

<span id="page-39-3"></span>**CPU**

<span id="page-39-1"></span>tion.

*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

*[RS\\_TS\\_20059\)](#page-7-5)*

40 of 47

<span id="page-40-0"></span>**5.10 Time Aware Bridge with GTM not as Management CPU**

<span id="page-40-1"></span>**[PRS\_TS\_00059]** d Time measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU following the given timestamping points like shown in [Figure 5.7](#page-40-2) and [Figure 5.8](#page-41-1). c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

<span id="page-40-2"></span>**Figure 5.7: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**Aware Bridge with GTM not as Management CPU**

41 of 47

<span id="page-41-1"></span>**Figure 5.8: Pdelay message flow with Timestamping points for Time Aware Bridge with**

<span id="page-41-0"></span>**[PRS\_TS\_00060]** d Time measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU considers the inner Switch delay by a modification of the [CrcCorrectionField](#page-44-3) as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp. c*[\(RS\\_TS\\_20048,](#page-6-5)*

**[PRS\_TS\_00207]** d If the Follow\_Up message contains an AUTOSAR *TLV*, which contains a *Sub-TLV*: Time Secured it shall be checked, if the element CRC\_Time\_Flags contains BitMask 0x04 (i.e., the content of [CrcCorrection-](#page-44-3)[Field](#page-44-3) is *CRC* protected). If this bit is set then the validation of the CRC\_Time\_1 element shall be done as follows: The *CRC* Validation shall be done as specified in section [5.6.3.2.3.](#page-31-2) The data elements used for the calculation and thus validation of the

2. the length of the message inside the Follow\_Up Message Header, if the

4. the CRCsequenceId inside the Follow\_Up Message Header, if the element

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

3. the [CrcCorrectionField](#page-44-3) inside the Follow\_Up Message Header

**GTM not as Management CPU**

CRC shall be applied with the following order:

element CRC\_Time\_Flags contains BitMask 0x01

CRC\_Time\_Flags contains BitMask 0x10

1. the value of CRC\_Time\_Flags

*[RS\\_TS\\_20059\)](#page-7-5)*

5. the *DataID*

42 of 47

c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

**[PRS\_TS\_00208]** d If the validation CRC validation of an *AUTOSAR TLV* fails, the Follow\_Up message shall be dropped instead of being forwarded. c*[\(RS\\_TS\\_20048,](#page-6-5)*

**[PRS\_TS\_00209]** d If the validation CRC validation of an *AUTOSAR TLV* is successful, the [CrcCorrectionField](#page-44-3) shall be modified and the element CRC\_Time inside the *Sub-TLV*: Time Secured shall be calculated according to the content of the

<span id="page-42-2"></span>**[PRS\_TS\_00168]** d If [rx\\_residence\\_time](#page-43-8) is set to 0, the Time Synchronization over Ethernet shall ignore this parameter and measure the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) by using always the ingress

<span id="page-42-5"></span>**[PRS\_TS\_00171]** d If [rx\\_residence\\_time](#page-43-8) is greater than 0, the Time Synchronization over Ethernet shall use this parameter as value for the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) instead of using the

<span id="page-42-3"></span>**[PRS\_TS\_00169]** d If [rx\\_residence\\_time](#page-43-8) and [tx\\_residence\\_time](#page-43-9) are set to 0, the Ethernet module shall ignore both parameter and measure the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (T7 to T4)) by using always the ingress (T4) and egress (T7) timestamp. c

<span id="page-42-4"></span>**[PRS\_TS\_00170]** d If [rx\\_residence\\_time](#page-43-8) and [tx\\_residence\\_time](#page-43-9) are greater than 0, the Ethernet module shall use the sum of both parameter for the value of the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (T7 to T4)) instead of using the measurement method c

**Note:** A separate Uplink to Tx Residence Time (T7 to TUplinkMmCpu) replacement by using [tx\\_residence\\_time](#page-43-9) might be also possible, but is not considered by the sce-

Error handling is specified in the corresponding classic and adaptive platform docu-

The Following chapter summarizes all the configuration parameters that are used.

CRCSupport represents whether the configuration is supported or not

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

CRC\_Time\_Flags element. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

(T4) and egress (T5) timestamp. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

measurement method. c*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

*[\(RS\\_TS\\_20048,](#page-6-5) [RS\\_TS\\_20059\)](#page-7-5)*

<span id="page-42-0"></span>**5.11 Error messages**

<span id="page-42-1"></span>**6 Configuration parameters**

**Name Description**

nario.

ments.

43 of 47

*[RS\\_TS\\_20059\)](#page-7-5)*

of outgoing messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent without a priority and VLAN

riod for Pdelay\_Req messages. A value of 0 disables

lay exceeds PdelayLatencyThreshold, this value is dis-

lay\_Resp\_Follow\_Up after a Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been received. A

parameter represents the default value of the propagation delay until the first actually measured propagation delay is available. If cyclic propagation delay measurement is disabled, this parameter replaces a measured propaga-

lay\_Resp\_Follow\_Up transmission, if no Pdelay\_Req messages are expected. FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled. TRUE: Pdelay requests expected. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up transmission is

quent Sync message). A value of 0 deactivates this time-

true: detection and notification is enabled. false: detec-

be used. false: IEEE 802.1AS message format with

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

value of 0 deactivates this timeout observation.

<span id="page-43-9"></span><span id="page-43-8"></span><span id="page-43-0"></span>rx\_residence\_time This parameter is specifying the default value used for the residence time tx\_residence\_time This parameter is specifying the default value used for the residence time FramePrio This optional parameter, if present, indicates the priority

<span id="page-43-2"></span>GlobalTimeTxPdelayReqPeriod This parameter represents configuration of the TX pe-

<span id="page-43-3"></span>PdelayLatencyThreshold Threshold for calculated Pdelay. If a measured Pde-

FollowUpTimeout Timeout value for Pdelay\_Resp and Pde-

<span id="page-43-4"></span>GlobalTimePropagationDelay If cyclic propagation delay measurement is enabled, this

<span id="page-43-5"></span>GlobalTimePdelayRespEnable This parameter allows disabling Pdelay\_Resp, Pde-

<span id="page-43-7"></span><span id="page-43-6"></span>GlobalTimeTxPeriod This parameter represents configuration of the TX period. GlobalTimeFollowUpTimeout Timeout value of the Follow\_Up message (of the subse-

out observation. MasterSlaveConflictDetection Enables master / slave conflict detection and notification.

<span id="page-43-1"></span>MessageCompliance true: IEEE 802.1AS compliant message format will

— AUTOSAR CONFIDENTIAL —

tion and notification is disabled.

AUTOSAR extension will be used.

enabled.

tion delay by a fixed value.

the cyclic Pdelay measurement.

field.

carded.

PdelayRespAndResp-

44 of 47

• CRC\_IGNORED (ignores any CRC inside the

• CRC\_NOT\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44,

• CRC\_OPTIONAL ( If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60,

• CRC\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an incorrect CRC value. Ethernet rejects Follow\_Up messages with Sub-TLVs of Type

low\_Up message elements shall be included in the CRC

that contain an incorrect CRC value.)

Sub-TLVs)

0x50 or 0x60)

0x34, 0x51 or 0x61)

shall be included in CRC calculation.

shall be included in CRC calculation.

shall be included in CRC calculation.

shall be included in CRC calculation.

Field shall be included in CRC calculation.

residence time of the Ethernet Switch [Uplink to Egress]. This value is used by the Ethernet module if the calcula-

AUTOSAR Follow\_Up TLV Time Sub-TLV is used or not.

AUTOSAR Follow\_Up TLV Status Sub-TLV is used or not.

AUTOSAR Follow\_Up TLV UserData Sub-TLV is used or

AUTOSAR Follow\_Up TLV OFS Sub-TLV is used or not.

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

be included in CRC calculation.

tion of the residence time failed.

<span id="page-44-5"></span>CrcFlagsRxValidated This container collects definitions which parts of the Fol-

<span id="page-44-6"></span>CrcMessageLength messageLength from the Follow\_Up Message Header

<span id="page-44-7"></span>CrcDomainNumber domainNumber from the Follow\_Up Message Header

<span id="page-44-3"></span>CrcCorrectionField correctionField from the Follow\_Up Message Header

<span id="page-44-8"></span>CrcSourcePortIdentity sourcePortIdentity from the Follow\_Up Message Header

<span id="page-44-9"></span>CrcSequenceId sequenceId from the Follow\_Up Message Header shall

<span id="page-44-10"></span>CrcPreciseOriginTimestamp preciseOriginTimestamp from the Follow\_Up Message

TxSwitchResidenceTime This parameter is specifying the default value used for the

<span id="page-44-0"></span>TLVFollowUpTimeSubTLV This represents the configuration of whether an

<span id="page-44-1"></span>TLVFollowUpStatusSubTLV This represents the configuration of whether an

TLVFollowUpUserDataSubTLV This represents the configuration of whether an

<span id="page-44-2"></span>TSynTLVFollowUpOFSSubTLV This represents the configuration of whether an

— AUTOSAR CONFIDENTIAL —

not.

validation.

<span id="page-44-4"></span>RxCrcValidated

<span id="page-44-11"></span>GlobalTimeUplinkTo-

45 of 47

message elements shall be used for CRC calculation.

shall be included in CRC calculation.

<span id="page-45-2"></span>CrcTimeFlagsTxSecured This item collects definitions which parts of the Follow\_Up

CRCcorrectionField correctionField from the Follow\_Up Message Header

<span id="page-45-1"></span>GlobalTimeTxCrcSecured This represents the configuration of whether or not CRC is supported.

**Table 6.1: Configuration Parameters**

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-45-0"></span>**7 Protocol usage and guidelines**

46 of 47

Please note that chapter 5 provides several requirements on usage.

<span id="page-46-0"></span>**8 References**

<span id="page-46-1"></span>[1] IEEE Standard 802.1AS-30

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

<span id="page-46-2"></span>[2] IEEE 802.1Q-2011 - IEEE Standard for Local and metropolitan area networks - Media Access Control (MAC) Bridges and Virtual Bridged Local Area Networks

— AUTOSAR CONFIDENTIAL —

Document ID 897: AUTOSAR\_PRS\_TimeSyncProtocol

**References**

47 of 47