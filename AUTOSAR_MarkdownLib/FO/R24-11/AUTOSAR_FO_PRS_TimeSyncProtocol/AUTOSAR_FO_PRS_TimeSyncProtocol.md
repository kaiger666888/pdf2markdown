• Offset Time Bases removed

and LIN)

added

OfsTimeDomain

• Support for "Secured Time Synchronization" added

• Use case table removed

Counter jumps resolved

• Trace IDs clean-up

• Integrated Support of PTP physical clock adjustment and Introduce IEEE 1722 related features handling of streams and tunneling legacy communication (CAN

• updates of ranges in domainNumber and

• Support for time synchronization on peer-to-peer and multidrop topologies

• AUTOSAR TLV processing enhanced

• Inconsistent handling of Sequence

• Added Sequence Counter handling

• New configuration parameters

**Document Title** Time Synchronization Protocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**Document Identification No** 897

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

Specification

**Document Change History**

• Clarified SGW value handling for

• Changed Document Status from Final to

missing Sub-TLVs

published

• Minor changes

• Initial release

4

2 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-6-0) 7

[2 Protocol Requirements](#page-9-0) 10

[3 Definition of terms and acronyms](#page-12-0) 13

[4 Protocol specification](#page-13-0) 14

[2.1 Requirements Traceability](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Acronyms and abbreviations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 General](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 VLAN Support](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 Message format](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.1 Header format](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3.1.1 Sync and Follow\\_Up acc. to IEEE 802.1AS](#page-15-1) . . . . . . 16 [4.3.1.2 Sync and Follow\\_Up acc. to AUTOSAR](#page-17-0) . . . . . . . . 18 [4.3.1.3 Follow\\_Up Message Header \[AUTOSAR\]](#page-22-0) . . . . . . . 23 [4.3.1.4 AUTOSAR](#page-23-0) *TLV* Header . . . . . . . . . . . . . . . . . 24 [4.3.1.5 AUTOSAR and OEM Sub-TLVs](#page-23-1) . . . . . . . . . . . . . 24 [4.3.1.6 AUTOSAR](#page-24-0) *Sub-TLV*:Time Secured . . . . . . . . . . . 25 4.3.1.7 AUTOSAR *Sub-TLV*[:Status Secured / Not Secured](#page-25-0) . . 26 4.3.1.8 AUTOSAR *Sub-TLV*[:UserData Secured / Not Secured](#page-25-1) 26 [4.3.1.9 AUTOSAR](#page-25-2) *Sub-TLV*:Time Authenticated . . . . . . . . 26 [4.3.2 Body/Payload format](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [4.3.3 Data Types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.4 Message types](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.4.1 Data Messages](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.4.2 Control Messages](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [4.5 Services / Commands](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [4.6 Sequences \(lower layer\)](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 4.6.1 Pdelay [Protocol for Latency Calculation](#page-29-3) . . . . . . . . . . . . 30 [4.6.2 Rate Ratio Calculation](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [4.6.3 Acting as Time Master](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [4.6.3.1 Message Processing](#page-36-0) . . . . . . . . . . . . . . . . . . . 37

[4.6.3.1.1 Frame Debouncing](#page-36-1) . . . . . . . . . . . . . . . . 37

[4.6.3.2 Message Field Calculation and Assembling](#page-37-0) . . . . . . 38

4 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[1.1 Protocol purpose and objectives](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Applicability of the protocol](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2.1 Constraints and assumptions](#page-7-0) . . . . . . . . . . . . . . . . . . . 8 [1.2.2 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.3 Accuracy](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Dependencies](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3.1 Dependencies to other protocol layers](#page-8-1) . . . . . . . . . . . . . . 9 [1.3.2 Dependencies to other standards and norms](#page-8-2) . . . . . . . . . . 9 [1.3.3 Dependencies to the Application Layer](#page-8-3) . . . . . . . . . . . . . 9

**Contents**

[Messages](#page-52-3) . . . . . . . . . . . . . . . . . . 53

[Messages while in Timeout](#page-54-0) . . . . . . . . 55

[Messages Types](#page-57-0) . . . . . . . . . . . . . . 58

[4.6.3.2.1 SGW Calculation](#page-38-0) . . . . . . . . . . . . . . . . . 39 [4.6.3.2.2 CRC Calculation](#page-38-1) . . . . . . . . . . . . . . . . . . 39 [4.6.3.2.2.1 AUTOSAR](#page-39-0) *Sub-TLV*:Time Secured . . . 40 [4.6.3.2.2.2 AUTOSAR Sub-TLV:Status secured](#page-41-0) . . . 42 [4.6.3.2.2.3 AUTOSAR Sub-TLV:UserData secured](#page-41-1) . 42 [4.6.3.2.3 Sequence Counter \(sequenceId\) Calculation](#page-42-0) . . 43 [4.6.3.2.4 ICV Generation](#page-42-1) . . . . . . . . . . . . . . . . . . 43 [4.6.3.2.5 Message Assembling](#page-44-0) . . . . . . . . . . . . . . . 45

[4.6.4.1.1 Frame Debouncing](#page-45-1) . . . . . . . . . . . . . . . . 46

[4.6.4.2.1 SGW Calculation](#page-47-0) . . . . . . . . . . . . . . . . . 48 [4.6.4.2.2 UserData Processing](#page-48-0) . . . . . . . . . . . . . . . 49 [4.6.4.2.3 CRC Validation](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [4.6.4.2.3.1 AUTOSAR Sub-TLV:Time Secured](#page-50-0) . . . . 51 [4.6.4.2.3.2 AUTOSAR Sub-TLV:Status secured](#page-52-0) . . . 53 [4.6.4.2.3.3 AUTOSAR Sub-TLV:UserData secured](#page-52-1) . 53 [4.6.4.2.4 Sequence Counter \(sequenceId\) Validation](#page-52-2) . . . 53 [4.6.4.2.4.1 Sequence Counter Validation of SYNC](#page-52-3)

[4.6.4.2.4.2 Sequence Counter Validation of SYNC](#page-54-0)

[4.6.4.2.4.3 Sequence Counter Validation of other](#page-57-0)

[4.6.4.2.5 ICV Verification](#page-58-0) . . . . . . . . . . . . . . . . . . 59 [4.6.4.2.6 Message Disassembling](#page-60-0) . . . . . . . . . . . . . 61

[4.7 Time measurement with Switches](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [4.8 Pdelay and Time Synchronization measurement point](#page-63-0) . . . . . . . . . . 64 [4.9 Time Aware Bridge with GTM as Management CPU](#page-64-0) . . . . . . . . . . . 65 [4.10 Time Aware Bridge with GTM not as Management CPU](#page-67-0) . . . . . . . . . 68 [4.11 Error messages](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [4.12 Security Events](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[5 Configuration parameters](#page-71-0) 72

[6 Protocol usage and guidelines](#page-75-0) 76

[7 References](#page-76-0) 77

[A Change history of AUTOSAR traceable items](#page-77-0) 78

5 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[lease R24-11](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [A.1.1 Added Specification Items in R24-11](#page-77-2) . . . . . . . . . . . . . . . 78 [A.1.2 Changed Specification Items in R24-11](#page-77-3) . . . . . . . . . . . . . 78 [A.1.3 Deleted Specification Items in R24-11](#page-77-4) . . . . . . . . . . . . . . 78

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-77-1)

[4.6.4 Acting as Time Slave](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . 45 [4.6.4.1 Message processing](#page-45-0) . . . . . . . . . . . . . . . . . . . 46

[4.6.4.2 Message Field Validation and Disassembling](#page-46-0) . . . . . 47

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-77-5)

6 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[lease R23-11](#page-77-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [A.2.1 Added Specification Items in R23-11](#page-77-6) . . . . . . . . . . . . . . . 78 [A.2.2 Changed Specification Items in R23-11](#page-77-7) . . . . . . . . . . . . . 78 [A.2.3 Deleted Specification Items in R23-11](#page-78-0) . . . . . . . . . . . . . . 79

<span id="page-6-0"></span>**1 Introduction and overview**

the AUTOSAR Time synchronization Protocol.

in terms of the following items:

service facility.

This protocol specification specifies the format, message sequences and semantics of

The Time synchronization Protocol handles the distribution of time information over Ethernet. The Ethernet mechanism is based on existing PTP (Precision Time Protocol) mechanisms that are described in standards like IEEE1588 (IEEE Standard for a Precision Clock Synchronization Protocol for Networked Measurement and Control Systems) and IEEE802.1AS (Timing and Synchronization for Time-Sensitive Applications in Bridged Local Area Networks). IEEE802.1AS, also known as gPTP (generalized Precision Time Protocol), can be seen as a profile (or subset) for using IEEE1588. However, neither IEEE1588 nor IEEE802.1AS have been developed considering automotive requirements. Therefore, the Time Synchronization over Ethernet uses the current mechanisms as defined in IEEE802.1AS with specific extensions and/or restrictions. Automotive Ethernet networks deviate from commercial Ethernet networks

• The network is static, i.e. components like ECUs, switches and characteristics like cable length, don't change during operation or even after switching off and switching on the vehicle. Components of course may be unavailable (due to failure situations or by purpose) but mostly only change when the vehicle is at a

Therefore, dynamic mechanisms like determining the Global Time Master (denoted as grandmaster in IEEE802.1AS) by the best master clock algorithm (BMCA) during operation are not required. It is also possible to omit the cyclic measurement of link delays on Ethernet links due to the static nature of the automotive network and restrict

• synchronize time bases and the corresponding Ethernet messages

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related fea-

7 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

• Role and functions of ECUs is known and defined a priori

mechanisms that belonging to dynamic network topology.

• measure time differences between Ethernet frames

tures that cannot be deferred to implementation are considered.

<span id="page-6-1"></span>**1.1 Protocol purpose and objectives**

The Time synchronization protocol is used to

<span id="page-6-2"></span>**1.2 Applicability of the protocol**

The concept is also targeted to secure the time bases to support security-critical usecases such as digital certificate validity check and secure logging. It is also important to secure the time bases used in time-critical and safety-related automotive applications.

This document specifies the AUTOSAR Time Synchronization Protocol. It was created during elaboration of the AUTOSAR Foundation Standard 1.5.0 which took place in parallel to the development of the AUTOSAR Classic Standard 4.4.0. It already reflects all changes implied to TimeSyncOverEthernet by the work which was done for

• No support of Announce and Signaling messages, like specified in [\[1,](#page-76-1) IEEE 802.1

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• While IEEE 802.1AS states, that IEEE 802.1AS message shall not have a VLAN tag nor a priority tag, the Time synchronization protocol would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast addresses using the range of 01:80:C2:00:00:00 .. 0F

• 'CRC secured' in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

The accuracy of Time Synchronization depends on various factors (e.g., oscillator accuracy, number of bridges in the network path, configuration, ...). Refer to [\[2,](#page-76-2) EXP Time Sensitive Network Features], chapter "Accuracy of Time Synchronization", for recommendations on how to properly configure the overall system for highest possible

8 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

• No support of BMCA protocol, like specified in [\[1,](#page-76-1) IEEE 802.1 AS]

• No support of securing the messages of Pdelay protocol.

<span id="page-7-0"></span>**1.2.1 Constraints and assumptions**

transmission of Sync messages.

AUTOSAR Classic Platform.

<span id="page-7-1"></span>**1.2.2 Limitations**

AS].

<span id="page-7-2"></span>**1.2.3 Accuracy**

accuracy.

<span id="page-8-0"></span>**1.3 Dependencies**

<span id="page-8-1"></span>**1.3.1 Dependencies to other protocol layers**

There are no dependencies to other protocols.

VLAN characteristics refer to [\[3,](#page-76-3) IEEE 802.1Q].

<span id="page-8-3"></span>**1.3.3 Dependencies to the Application Layer**

There are no dependencies to the application layer.

<span id="page-8-2"></span>**1.3.2 Dependencies to other standards and norms**

The AUTOSAR Time Synchronization protocol is derived from [\[1,](#page-76-1) IEEE 802.1 AS]. For

9 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[\[PRS\\_TS\\_00249\]](#page-59-0) [\[PRS\\_TS\\_00250\]](#page-59-1)

[\[PRS\\_TS\\_00016\]](#page-36-2) [\[PRS\\_TS\\_00050\]](#page-36-3) [\[PRS\\_TS\\_00186\]](#page-36-4) [\[PRS\\_TS\\_00242\]](#page-45-2)

[\[PRS\\_TS\\_00002\]](#page-13-4) [\[PRS\\_TS\\_00003\]](#page-31-0) [\[PRS\\_TS\\_00004\]](#page-30-0) [\[PRS\\_TS\\_00005\]](#page-13-5) [\[PRS\\_TS\\_00011\]](#page-32-0) [\[PRS\\_TS\\_00012\]](#page-33-1) [\[PRS\\_TS\\_00016\]](#page-36-2) [\[PRS\\_TS\\_00018\]](#page-36-5) [\[PRS\\_TS\\_00023\]](#page-45-3) [\[PRS\\_TS\\_00025\]](#page-45-4) [\[PRS\\_TS\\_00028\]](#page-14-0) [\[PRS\\_TS\\_00050\]](#page-36-3) [\[PRS\\_TS\\_00053\]](#page-61-1) [\[PRS\\_TS\\_00054\]](#page-62-0) [\[PRS\\_TS\\_00055\]](#page-63-1) [\[PRS\\_TS\\_00056\]](#page-63-2) [\[PRS\\_TS\\_00057\]](#page-64-1) [\[PRS\\_TS\\_00058\]](#page-65-0) [\[PRS\\_TS\\_00059\]](#page-67-1) [\[PRS\\_TS\\_00060\]](#page-68-0) [\[PRS\\_TS\\_00061\]](#page-15-2) [\[PRS\\_TS\\_00062\]](#page-17-1) [\[PRS\\_TS\\_00063\]](#page-17-2) [\[PRS\\_TS\\_00066\]](#page-22-1) [\[PRS\\_TS\\_00067\]](#page-23-2) [\[PRS\\_TS\\_00068\]](#page-23-3) [\[PRS\\_TS\\_00069\]](#page-23-4) [\[PRS\\_TS\\_00070\]](#page-23-5) [\[PRS\\_TS\\_00071\]](#page-23-6) [\[PRS\\_TS\\_00075\]](#page-24-1) [\[PRS\\_TS\\_00077\]](#page-25-3) [\[PRS\\_TS\\_00079\]](#page-25-4) [\[PRS\\_TS\\_00104\]](#page-44-2) [\[PRS\\_TS\\_00141\]](#page-33-2) [\[PRS\\_TS\\_00142\]](#page-32-1) [\[PRS\\_TS\\_00149\]](#page-32-2) [\[PRS\\_TS\\_00154\]](#page-29-4) [\[PRS\\_TS\\_00163\]](#page-13-6) [\[PRS\\_TS\\_00164\]](#page-30-1) [\[PRS\\_TS\\_00166\]](#page-66-0) [\[PRS\\_TS\\_00167\]](#page-66-1) [\[PRS\\_TS\\_00168\]](#page-70-2) [\[PRS\\_TS\\_00169\]](#page-70-3) [\[PRS\\_TS\\_00170\]](#page-70-4) [\[PRS\\_TS\\_00171\]](#page-70-5) [\[PRS\\_TS\\_00181\]](#page-14-1) [\[PRS\\_TS\\_00206\]](#page-13-7) [\[PRS\\_TS\\_00207\]](#page-68-1) [\[PRS\\_TS\\_00208\]](#page-69-0) [\[PRS\\_TS\\_00209\]](#page-69-1) [\[PRS\\_TS\\_00210\]](#page-30-2) [\[PRS\\_TS\\_00219\]](#page-30-3) [\[PRS\\_TS\\_00256\]](#page-23-7) [\[PRS\\_TS\\_00257\]](#page-24-2) [\[PRS\\_TS\\_00262\]](#page-35-1) [\[PRS\\_TS\\_00264\]](#page-31-1)

[\[PRS\\_TS\\_00265\]](#page-31-2)

[\[PRS\\_TS\\_00219\]](#page-30-3)

[\[PRS\\_TS\\_00094\]](#page-38-2)

[\[PRS\\_TS\\_00156\]](#page-48-1)

[\[PRS\\_TS\\_00004\]](#page-30-0) [\[PRS\\_TS\\_00025\]](#page-45-4) [\[PRS\\_TS\\_00164\]](#page-30-1) [\[PRS\\_TS\\_00210\]](#page-30-2)

[\[PRS\\_TS\\_00094\]](#page-38-2) [\[PRS\\_TS\\_00156\]](#page-48-1) [\[PRS\\_TS\\_00211\]](#page-47-1) [\[PRS\\_TS\\_00212\]](#page-48-2)

<span id="page-9-0"></span>**2 Protocol Requirements**

<span id="page-9-1"></span>**2.1 Requirements Traceability**

<span id="page-9-8"></span>**[RS\_TS\_00039]** The implementation of Time

information

<span id="page-9-4"></span>**[RS\_TS\_20047]** The Timesync over Ethernet module

<span id="page-9-2"></span>**[RS\_TS\_20048]** The Timesync over Ethernet module

<span id="page-9-3"></span>**[RS\_TS\_20051]** The Timesync over Ethernet module

<span id="page-9-5"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-9-7"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-9-6"></span>**[RS\_TS\_20054]** The Implementation of the Time

information

communication

shall detect and handle errors in synchronization protocol /

Synchronization over Ethernet module shall allow the module to work as a Time Master

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway relevant

5

10 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

work as a Time Slave

**Requirement Description Satisfied by**

shall trigger Time Base Synchronization transmission

as AUTOSAR extensions

Synchronization shall provide Freshness Value (FV) to TSP modules required to secure the time

shall support IEEE 802.1AS as well

[\[PRS\\_TS\\_00053\]](#page-61-1) [\[PRS\\_TS\\_00054\]](#page-62-0) [\[PRS\\_TS\\_00055\]](#page-63-1) [\[PRS\\_TS\\_00056\]](#page-63-2) [\[PRS\\_TS\\_00057\]](#page-64-1) [\[PRS\\_TS\\_00058\]](#page-65-0) [\[PRS\\_TS\\_00059\]](#page-67-1) [\[PRS\\_TS\\_00060\]](#page-68-0) [\[PRS\\_TS\\_00166\]](#page-66-0) [\[PRS\\_TS\\_00167\]](#page-66-1) [\[PRS\\_TS\\_00168\]](#page-70-2) [\[PRS\\_TS\\_00169\]](#page-70-3) [\[PRS\\_TS\\_00170\]](#page-70-4) [\[PRS\\_TS\\_00171\]](#page-70-5) [\[PRS\\_TS\\_00207\]](#page-68-1) [\[PRS\\_TS\\_00208\]](#page-69-0)

[\[PRS\\_TS\\_00028\]](#page-14-0) [\[PRS\\_TS\\_00062\]](#page-17-1) [\[PRS\\_TS\\_00063\]](#page-17-2) [\[PRS\\_TS\\_00066\]](#page-22-1) [\[PRS\\_TS\\_00067\]](#page-23-2) [\[PRS\\_TS\\_00068\]](#page-23-3) [\[PRS\\_TS\\_00069\]](#page-23-4) [\[PRS\\_TS\\_00070\]](#page-23-5) [\[PRS\\_TS\\_00071\]](#page-23-6) [\[PRS\\_TS\\_00074\]](#page-24-3) [\[PRS\\_TS\\_00075\]](#page-24-1) [\[PRS\\_TS\\_00076\]](#page-25-5) [\[PRS\\_TS\\_00077\]](#page-25-3) [\[PRS\\_TS\\_00078\]](#page-25-6) [\[PRS\\_TS\\_00079\]](#page-25-4) [\[PRS\\_TS\\_00091\]](#page-37-1) [\[PRS\\_TS\\_00092\]](#page-37-2) [\[PRS\\_TS\\_00093\]](#page-37-3) [\[PRS\\_TS\\_00097\]](#page-38-3) [\[PRS\\_TS\\_00098\]](#page-39-1) [\[PRS\\_TS\\_00099\]](#page-39-2) [\[PRS\\_TS\\_00100\]](#page-40-0) [\[PRS\\_TS\\_00101\]](#page-41-2) [\[PRS\\_TS\\_00102\]](#page-41-3) [\[PRS\\_TS\\_00104\]](#page-44-2) [\[PRS\\_TS\\_00105\]](#page-46-1) [\[PRS\\_TS\\_00106\]](#page-46-2) [\[PRS\\_TS\\_00107\]](#page-46-3) [\[PRS\\_TS\\_00108\]](#page-46-4) [\[PRS\\_TS\\_00109\]](#page-47-2) [\[PRS\\_TS\\_00112\]](#page-49-1) [\[PRS\\_TS\\_00113\]](#page-50-1) [\[PRS\\_TS\\_00114\]](#page-51-0) [\[PRS\\_TS\\_00115\]](#page-52-4) [\[PRS\\_TS\\_00116\]](#page-52-5) [\[PRS\\_TS\\_00118\]](#page-60-1) [\[PRS\\_TS\\_00119\]](#page-60-2) [\[PRS\\_TS\\_00120\]](#page-61-2) [\[PRS\\_TS\\_00157\]](#page-50-2) [\[PRS\\_TS\\_00181\]](#page-14-1) [\[PRS\\_TS\\_00182\]](#page-38-4) [\[PRS\\_TS\\_00183\]](#page-49-2) [\[PRS\\_TS\\_00184\]](#page-39-3) [\[PRS\\_TS\\_00185\]](#page-49-3) [\[PRS\\_TS\\_00187\]](#page-42-2) [\[PRS\\_TS\\_00188\]](#page-42-3) [\[PRS\\_TS\\_00189\]](#page-42-4) [\[PRS\\_TS\\_00190\]](#page-42-5) [\[PRS\\_TS\\_00191\]](#page-42-6) [\[PRS\\_TS\\_00192\]](#page-57-1) [\[PRS\\_TS\\_00193\]](#page-57-2) [\[PRS\\_TS\\_00194\]](#page-57-3) [\[PRS\\_TS\\_00195\]](#page-57-4) [\[PRS\\_TS\\_00196\]](#page-57-5) [\[PRS\\_TS\\_00197\]](#page-57-6) [\[PRS\\_TS\\_00214\]](#page-48-3) [\[PRS\\_TS\\_00215\]](#page-50-3) [\[PRS\\_TS\\_00217\]](#page-48-4) [\[PRS\\_TS\\_00257\]](#page-24-2) [\[PRS\\_TS\\_00266\]](#page-38-5) [\[PRS\\_TS\\_00267\]](#page-49-4) [\[PRS\\_TS\\_00269\]](#page-54-1) [\[PRS\\_TS\\_00270\]](#page-54-2) [\[PRS\\_TS\\_00271\]](#page-54-3) [\[PRS\\_TS\\_00272\]](#page-55-0) [\[PRS\\_TS\\_00273\]](#page-55-1) [\[PRS\\_TS\\_00274\]](#page-56-0) [\[PRS\\_TS\\_00275\]](#page-56-1)

[\[PRS\\_TS\\_00028\]](#page-14-0) [\[PRS\\_TS\\_00062\]](#page-17-1) [\[PRS\\_TS\\_00063\]](#page-17-2) [\[PRS\\_TS\\_00066\]](#page-22-1) [\[PRS\\_TS\\_00067\]](#page-23-2) [\[PRS\\_TS\\_00068\]](#page-23-3) [\[PRS\\_TS\\_00069\]](#page-23-4) [\[PRS\\_TS\\_00070\]](#page-23-5) [\[PRS\\_TS\\_00071\]](#page-23-6) [\[PRS\\_TS\\_00074\]](#page-24-3) [\[PRS\\_TS\\_00075\]](#page-24-1) [\[PRS\\_TS\\_00076\]](#page-25-5) [\[PRS\\_TS\\_00077\]](#page-25-3) [\[PRS\\_TS\\_00078\]](#page-25-6) [\[PRS\\_TS\\_00079\]](#page-25-4) [\[PRS\\_TS\\_00092\]](#page-37-2) [\[PRS\\_TS\\_00104\]](#page-44-2) [\[PRS\\_TS\\_00105\]](#page-46-1) [\[PRS\\_TS\\_00106\]](#page-46-2) [\[PRS\\_TS\\_00118\]](#page-60-1) [\[PRS\\_TS\\_00119\]](#page-60-2) [\[PRS\\_TS\\_00120\]](#page-61-2) [\[PRS\\_TS\\_00181\]](#page-14-1) [\[PRS\\_TS\\_00217\]](#page-48-4) [\[PRS\\_TS\\_00218\]](#page-49-5) [\[PRS\\_TS\\_00256\]](#page-23-7)

[\[PRS\\_TS\\_00257\]](#page-24-2)

5

11 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[\[PRS\\_TS\\_00209\]](#page-69-1)

4

**Requirement Description Satisfied by**

shall access all communication ports belonging to Time Synchronization

shall support means to protect the Time Synchronization protocol

<span id="page-10-2"></span>**[RS\_TS\_20059]** The Timesync over Ethernet module

<span id="page-10-0"></span>**[RS\_TS\_20061]** The Timesync over Ethernet module

<span id="page-10-1"></span>**[RS\_TS\_20062]** The Timesync over Ethernet module

shall support user specific data within

the time measurement and synchronization protocol

[\[PRS\\_TS\\_00003\]](#page-31-0) [\[PRS\\_TS\\_00011\]](#page-32-0) [\[PRS\\_TS\\_00012\]](#page-33-1) [\[PRS\\_TS\\_00140\]](#page-31-3) [\[PRS\\_TS\\_00141\]](#page-33-2) [\[PRS\\_TS\\_00142\]](#page-32-1) [\[PRS\\_TS\\_00143\]](#page-33-3) [\[PRS\\_TS\\_00149\]](#page-32-2) [\[PRS\\_TS\\_00262\]](#page-35-1) [\[PRS\\_TS\\_00264\]](#page-31-1)

[\[PRS\\_TS\\_00063\]](#page-17-2) [\[PRS\\_TS\\_00071\]](#page-23-6) [\[PRS\\_TS\\_00093\]](#page-37-3) [\[PRS\\_TS\\_00105\]](#page-46-1) [\[PRS\\_TS\\_00107\]](#page-46-3) [\[PRS\\_TS\\_00108\]](#page-46-4) [\[PRS\\_TS\\_00109\]](#page-47-2) [\[PRS\\_TS\\_00220\]](#page-24-4) [\[PRS\\_TS\\_00221\]](#page-25-7) [\[PRS\\_TS\\_00222\]](#page-25-8) [\[PRS\\_TS\\_00223\]](#page-26-0) [\[PRS\\_TS\\_00224\]](#page-26-1) [\[PRS\\_TS\\_00225\]](#page-26-2) [\[PRS\\_TS\\_00226\]](#page-26-3) [\[PRS\\_TS\\_00227\]](#page-26-4) [\[PRS\\_TS\\_00228\]](#page-27-0) [\[PRS\\_TS\\_00229\]](#page-27-1) [\[PRS\\_TS\\_00230\]](#page-27-2) [\[PRS\\_TS\\_00231\]](#page-27-3) [\[PRS\\_TS\\_00232\]](#page-28-4) [\[PRS\\_TS\\_00233\]](#page-28-5) [\[PRS\\_TS\\_00234\]](#page-43-0) [\[PRS\\_TS\\_00235\]](#page-43-1) [\[PRS\\_TS\\_00236\]](#page-43-2) [\[PRS\\_TS\\_00237\]](#page-43-3) [\[PRS\\_TS\\_00238\]](#page-43-4) [\[PRS\\_TS\\_00239\]](#page-43-5) [\[PRS\\_TS\\_00240\]](#page-44-3) [\[PRS\\_TS\\_00241\]](#page-45-5) [\[PRS\\_TS\\_00242\]](#page-45-2) [\[PRS\\_TS\\_00243\]](#page-58-1) [\[PRS\\_TS\\_00244\]](#page-58-2) [\[PRS\\_TS\\_00245\]](#page-58-3) [\[PRS\\_TS\\_00246\]](#page-58-4) [\[PRS\\_TS\\_00247\]](#page-58-5) [\[PRS\\_TS\\_00248\]](#page-59-2) [\[PRS\\_TS\\_00249\]](#page-59-0) [\[PRS\\_TS\\_00250\]](#page-59-1) [\[PRS\\_TS\\_00251\]](#page-59-3) [\[PRS\\_TS\\_00252\]](#page-59-4) [\[PRS\\_TS\\_00253\]](#page-69-2) [\[PRS\\_TS\\_00254\]](#page-69-3) [\[PRS\\_TS\\_00255\]](#page-69-4) [\[PRS\\_TS\\_00257\]](#page-24-2)

[\[PRS\\_TS\\_00265\]](#page-31-2)

[\[PRS\\_TS\\_00219\]](#page-30-3)

[\[PRS\\_TS\\_00258\]](#page-59-5)

[\[PRS\\_TS\\_00261\]](#page-34-1) [\[PRS\\_TS\\_00263\]](#page-35-2)

4

**Requirement Description Satisfied by**

shall support measuring the peer-to-peer delay using the IEEE 802.1AS peer-to-peer delay

shall enable time synchronization on peer-to-peer and multidrop topologies

shall support means to secure the Time Synchronization protocol

<span id="page-11-3"></span>**[RS\_TS\_20075]** Rate Ratio Calculation [\[PRS\\_TS\\_00259\]](#page-33-4) [\[PRS\\_TS\\_00260\]](#page-34-0)

**Table 2.1: Requirements Tracing**

12 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-11-2"></span>**[RS\_TS\_20066]** The Timesync over Ethernet module

mechanism.

<span id="page-11-1"></span>**[RS\_TS\_20071]** The Timesync over Ethernet module

<span id="page-11-0"></span>**[RS\_TS\_20072]** The Timesync over Ethernet module

<span id="page-12-0"></span>**3 Definition of terms and acronyms**

<span id="page-12-1"></span>**3.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

(G)TD (Global) Time Domain (G)TM (Global) Time Master

AVB Audio Video Bridging

CID Company ID (IEEE)

GM(C) Grand Master (Clock) ICV Integrity Check Value IDS Intrusion Detection System

PDU Protocol Data Unit PTP Precision Time Protocol

TG Time Gateway

TS Time Slave TSD Time Sub-domain

Timesync Time Synchronization

VLAN Virtual Local Area Network

ETH Ethernet

BMCA Best Master Clock Algorithm

CRC Cyclic Redundancy Checksum

Follow\_Up Time transport message (Follow-Up)

StbM Synchronized Time-Base Manager

Sync Time synchronization message (Sync)

<Bus>TSyn A bus specific Time Synchronization module

Debounce Time Minimum gap between two Tx messages with the same PDU

TLV Type/Tag-Length-Value encoding scheme used by various proto-

<span id="page-12-3"></span>neighborRateRatio Neighbor Rate Ratio between the local clocks of the Peer Delay

<span id="page-12-6"></span><span id="page-12-5"></span><span id="page-12-4"></span>cumulativeScaledRateOffset cumulativeScaledRateOffset as defined by [\[1,](#page-76-1) IEEE 802.1 AS] t1 Egress timestamp of the Pdelay\_Req message on Peer Delay Initiator side (refer to [Figure](#page-29-5) [4.1\)](#page-29-5) t2 Ingress timestamp of the Pdelay\_Req message on Peer Delay Responder side (refer to [Figure](#page-29-5) [4.1\)](#page-29-5) t3 Egress timestamp of the Pdelay\_Resp message on Peer Delay Responder side (refer to [Figure](#page-29-5) [4.1\)](#page-29-5) t4 Ingress timestamp of the Pdelay\_Resp message on Peer Delay

13 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-12-2"></span>linkDelay neighborPropDelay as defined by [\[1,](#page-76-1) IEEE 802.1 AS]

cols (e.g. IEEE 802.1AS) to encode data elements

by [\[1,](#page-76-1) IEEE 802.1 AS] (refer to [\[PRS\\_TS\\_00259\]](#page-33-4))

Initiator side (refer to [Figure](#page-29-5) [4.1\)](#page-29-5) to [\[PRS\\_TS\\_00259\]](#page-33-4)

Responder and the Peer Delay Initiator according to as defined

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

<span id="page-13-0"></span>**4 Protocol specification**

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

*TLV*, which is succeeding the IEEE 802.1AS *TLV*.

Announce message recognition.c

otherwise specified within this specification.c

dThe Time Master and Time Slave shall use the default configuration values as defined by [\[1,](#page-76-1) IEEE 802.1 AS] (e.g. MAC destination address or Ethernet frame type), if not

dThe Time Master and Time Slave shall start their protocol state machines without

dThe Time Master and Time Slave shall ignore the Announce message on the receiver

dIf [FramePrio](#page-71-1) exists, a frame format with priority and VLAN tags shall be used. Oth-

Some message extensions to the [\[1,](#page-76-1) IEEE 802.1 AS] are required. This is accomplished by a new AUTOSAR specific *TLV*, which is using a new IEEE CID (0x1A75FB) belonging to AUTOSAR only. An IEEE 802.1AS *TLV* is only available for the messagetype Announce (not considered by this specification) and Follow\_Up (extended by this specification). The organizationId of the new *TLV* identifies the AUTOSAR

14 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

erwise a frame format without priority and VLAN tags shall be used.c

<span id="page-13-1"></span>**4.1 General**

<span id="page-13-4"></span>**[PRS\_TS\_00002]**

<span id="page-13-5"></span>**[PRS\_TS\_00005]**

<span id="page-13-7"></span>**[PRS\_TS\_00206]**

<span id="page-13-2"></span>**4.2 VLAN Support**

<span id="page-13-3"></span>**4.3 Message format**

<span id="page-13-6"></span>**[PRS\_TS\_00163]**

side.c

According to [\[4,](#page-76-4) IEEE 1588] a Non-AUTOSAR aware switch is supposed to not propagate the AUTOSAR TLV as this TLV is not supported by a Non-AUTOSAR aware

The AUTOSAR *TLV* contains *Sub-TLVs* which always consist of a Type, a Length and

The usage of the *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle the *CRC* of a secured *Sub-TLV*. If the receiver does not support the *CRC* calculation, it might be possible, that a

If the *CRC* option is used, one side effect must be considered. Due to the fact, that Pdelay messages do not contain any *TLV*, a *CRC* protection of the related timestamps is not possible. If applications using a *CRC* for Follow\_Up together with a non-static Pdelay, unprotected Pdelay time values have to be mixed with protected Follow\_Up

The usage of the *ICV* is optional. To ensure a great variability between several time observing units, the configuration decides on how to handle the *ICV* of a authenticated *Sub-TLV*. If the receiver does not support the *ICV* verification, it might be possible, that

If the *ICV* option is used, then one side effect must be considered. Due to the fact, that Pdelay messages do not contain any *TLV*, a *ICV* protection of the related timestamps is not possible. If applications using a *ICV* for Follow\_Up together with a non-static Pdelay, unprotected Pdelay time values have to be mixed with protected Follow\_Up

dThe message format, etc. shall be derived from [\[1,](#page-76-1) IEEE 802.1 AS] chapter 10. Media-independent layer specification and chapter 11. Media-dependent layer specifi-

dThe byte order for multibyte values is Big Endian, which is equal to the byte order

15 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

receiver just uses the given values, without evaluating the *CRC* itself.

time values, while calculating the value of the corresponding Time Base.

a receiver just uses the given values, without verifying the *ICV* itself.

time values, while calculating the value of the corresponding Time Base.

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

cation for full-duplex, point-to-point links, if not otherwise specified.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

switch.

a data area.

<span id="page-14-0"></span>**[PRS\_TS\_00028]**

<span id="page-14-1"></span>**[PRS\_TS\_00181]**

defined by [\[1,](#page-76-1) IEEE 802.1 AS].c

domainNumber = 0

correctionField

SyncSequenceId

LogSyncInterval

portIdentity from origin Time Aware End Station

=(UInteger16) (prevSyncSequenceId+1)

1: 0x00

10 20 (PortIdentity)

1 33 (Integer8) current-

Header]

34 0 [refer Sync Message

<span id="page-15-0"></span>**4.3.1 Header format**

<span id="page-15-2"></span>**[PRS\_TS\_00061]**

like.

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

ported acc. to [\[1,](#page-76-1) IEEE 802.1 AS].c

**Note:** This implies one Time Domain (0).

*Sync Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**Header**

*Sync Message Fields [IEEE 802.1AS]*

**tity**

**val**

<span id="page-15-1"></span>**4.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

dIf [MessageCompliance](#page-72-0) is set to TRUE, Sync and Follow\_Up format shall be sup-

The table below gives an overview, how an [\[1,](#page-76-1) IEEE 802.1 AS] conformant Sync looks

**flags** 2 6 Octet 0: 0x02, Octet

**Table 4.1: Sync Message Header [IEEE 802.1AS]**

16 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

1 0 0x10

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02 **messageLength** 2 2 44

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**reserved** 10 34 0

**domainNumber** 1 4 (UInteger8)

**correctionField** 8 8 (Integer64)

**sequenceId** 2 30 (UInteger16)

domainNumber = 0

(1ns = 2ˆ16 = 0x0000 0000

portIdentity from origin Time Aware End Station

SyncSequenceId

LogSyncInterval

preciseOriginTimestamp

information TLV

1: 0x00

0001 0000)

10 20 (PortIdentity)

1 33 (Integer8) current-

34 0 [refer Follow\_Up Message Header]

10 34 (Timestamp)

3 7 1

5

17 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

32 44 refer Follow\_Up

The table below gives an overview, how an [\[1,](#page-76-1) IEEE 802.1 AS] conformant Follow\_Up

**flags** 2 6 Octet 0: 0x00, Octet

**correctionField** 8 8 0..281474976710655ns

1 0 0x18

looks like.

**Follow\_Up Message Header [IEEE 802.1AS]**

*Follow\_Up Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**preciseOrigin-Timestamp**

**organizationSub-**

**Type**

**Follow\_Up information TLV**

**Header**

**tity**

**val**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02 **messageLength** 2 2 76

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

4 10 (Integer32)((RateRatio-1) \* 2 ˆ41)

4

**Table 4.2: Follow\_Up Message Header [IEEE 802.1AS]**

dIf [MessageCompliance](#page-72-0) is set to FALSE, the Sync and Follow\_Up format shall be supported acc. to: [Follow\\_Up Message Header \[AUTOSAR\]](#page-18-0)and [Sync Message](#page-17-3)

dIf [MessageCompliance](#page-72-0) is set to FALSE, the Follow\_Up shall contain an AUTOSAR

<span id="page-17-3"></span>1 0 0x10

domainNumber = 0..127

Octet 1: 0x00

correctionField

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062,](#page-10-1) [RS\\_TS\\_20072](#page-11-0)

<span id="page-17-0"></span>**4.3.1.2 Sync and Follow\_Up acc. to AUTOSAR**

[Header \[AUTOSAR\]](#page-17-3)depending on configuration.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02 **messageLength** 2 2 44

**reserved** 1 5 0

**domainNumber** 1 4 (UInteger8)

**correctionField** 8 8 (Integer64)

**flags** 2 6 Octet 0: 0x02,

5

18 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

2 14 0

12 16 0

4 28 0

**cumulativeScaledRateOffset**

**gmTimeBaseIndi-**

**PhaseChange**

**scaledLastGm-FreqChange**

<span id="page-17-1"></span>**[PRS\_TS\_00062]**

<span id="page-17-2"></span>**[PRS\_TS\_00063]**

*TLV*, depending on configuration.c

*Sync Message Header [AUTOSAR]*

**type**

**Message Header [AUTOSAR]**

**transportSpecific message-**

**cator**

**lastGm-**

10 20 (PortIdentity)

1 33 (Integer8) current-

Header]

34 0 [refer Sync Message

<span id="page-18-0"></span>1 0 0x18

4

**Table 4.3: Sync Message Header [AUTOSAR]**

**messageLength** 2 2 76+10+Sum( Sub-TLVs)

**flags** 2 6 Octet 0: 0x00, Octet

5

19 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**correctionField** 8 8 0..281474976710655ns

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 (UInteger16)

**sequenceId** 2 30 (UInteger16)

**reserved** 4 16 0

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 2

**reserved** 10 34 0

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**sourcePortIden-**

**logMessageInter-**

**tity**

**val**

**Header**

**Sync Message Fields [AUTOSAR]**

*Follow\_Up Message Header [AUTOSAR]*

**type**

**transportSpecific message-**

**tity**

**val**

AUTOSAR FO R24-11

portIdentity from origin Time Aware End Station

SyncSequenceId = (UInteger16) (prevSyncSequenceId+1)

LogSyncInterval

domainNumber = 0..127

(1ns = 2ˆ16 = 0x0000 0000

portIdentity from origin Time Aware End Station

SyncSequenceId

LogSyncInterval

1: 0x00

0001 0000)

10 20 (PortIdentity)

1 33 (Integer8) current-

34 0 [referFollow\_Up Message Header]

44 [refer Follow\_Up

802.1AS]

4 10 (Integer32)((RateRatio-1) \* 2 ˆ41)

3 7 0x605676 [BCD coded

GlobalTimeEthTSyn]

information TLV]

10 34 (Timestamp)

3 7 1

2 14 0

12 16 0

4 28 0

4

32 + 10 + sum( Sub - TLVs)

**organizationId** 3 4 0x0080C2 [ IEEE

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 3

**lengthField** 2 0 6 + Sum(*Sub-TLVs*) **organizationId** 3 4 0x1A75FB [AUTOSAR]

**Type** 1 0 0x28 [Time secured]

5

20 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**tlvType** 2 0 3

**tlvType** 2 0 3 **lengthField** 2 2 28

**Follow\_Up Message Fields [AUTOSAR]**

**Follow\_Up information TLV [IEEE 802.1AS]**

**Follow\_Up information TLV [AUTOSAR]**

**AUTOSAR Sub-TLV:Time Secured**

**PTP Message**

**preciseOrigin-Timestamp**

**organizationSub-**

**cumulativeScaledRateOffset**

**gmTimeBaseIndi-**

**PhaseChange**

**scaledLastGm-FreqChange**

**AUTOSAR TLV Header**

**organizationSub-**

**Type**

**Type**

**cator**

**lastGm-**

**Follow\_Up information TLV**

**Header**

AUTOSAR FO R24-11

preciseOriginTimestamp

messageLength] BitMask 0x02 [ domainNumber] BitMask 0x04 [ correctionField]

BitMask 0x08 [

BitMask 0x10 [ sequenceId]

riginTimestamp] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToGTM = 0

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

sourcePortIdentity]

BitMask 0x20 [preciseO-

4

**CRC\_Time\_Flags** 1 2 BitMask 0x01 [

**CRC\_Time\_0** 1 3 0..255 **CRC\_Time\_1** 1 4 0..255

**High Nibble Low Nibble Octets Offset Value**

**CRC\_Status** 1 3 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 2

**Length** 1 1 2

**Type** 1 0 0x50 [Status secured]

**Status** 1 2 BitMask 0x01 [SGW with

**Type** 1 0 0x51 [Status Not Secured]

5

21 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**AUTOSAR Sub-TLV:Status Secured**

**AUTOSAR Sub-TLV:Status Not Secured**

SyncToGTM = 0

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

4 **Status** 1 2 BitMask 0x01 [SGW with

**Type** 1 0 0x60 [UserData secured]

**Type** 1 0 0x61 [UserData not secured]

**Type** 1 0 0x70 [Time Authenticated]

5

22 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**reserved** 1 3 0

**Length** 1 1 5 **UserDataLength** 1 2 0..3

**High Nibble Low Nibble Octets Offset Value**

**CRC\_UserData** 1 6 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 5 **UserDataLength** 1 2 0..3

**reserved** 1 6 0 **High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 2..216

**AUTOSAR Sub-TLV:UserData Secured**

**AUTOSAR Sub-TLV:UserData Not Secured**

**AUTOSAR Sub-TLV:Time Authenticated**

BitMask 0x02 [ICV generation failed] BitMask 0x04 [ICV in multiple Sub-TLV]

BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

Sequence number of

Sub-TLV:Time Authenticated

If not present, then bit [ICV with FV] in ICV\_Flags is 0.

If not present, then bit [ICV with FV] in ICV\_Flags is 0.

0..205 Bytes (Sequence

1..214 Bytes (Sequence Number is greater than 0)

The value of I shall represent the number of octets in the field. If the ICV calculation failed, then it shall have the value of 0

4 **ICV\_Flags** 1 2 BitMask 0x01 [ICV with FV]

Bytes)

**Table 4.4: Follow\_Up Message Header [AUTOSAR]**

dThe messageLength of the Follow\_Up Message Header has to be adapted ac-

23 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

1 3 0..4

(in Bytes)

1 4 This field is optional.

0..64 Bits

5 This field is optional.

Number is 0)

octets.

**SequenceNum-**

**FreshnessValue-**

<span id="page-22-1"></span>**[PRS\_TS\_00066]**

**FV** FVL (in

**ICV** I 4+1+FVL

<span id="page-22-0"></span>**4.3.1.3 Follow\_Up Message Header [AUTOSAR]**

cording to the length of all existing *TLVs*.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

**ber**

**Length**

<span id="page-23-0"></span>**4.3.1.4 AUTOSAR** *TLV* **Header**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

the accumulated size of the subsequent *AUTOSAR and OEM Sub-TLVs*.c

dIf an AUTOSAR *TLV* Header exists, at least one AUTOSAR or OEM *Sub-TLV* must

dIf an *AUTOSAR TLV* Header exists, the lengthField shall be adapted according to

In addition to *Sub-TLVs* defined by AUTOSAR it is allowed to also use OEM specific

dOEM *Sub-TLVs* shall have a Type field in the range of 0xA0 to 0xFF. The AUTOSAR Time Synchronization protocol shall reserve this range for OEM specific *Sub-TLVs*.c

dIf an AUTOSAR or *Sub-TLV* exists, it shall be placed after the AUTOSAR *TLV*

dIf more than one AUTOSAR or OEM *Sub-TLV* exists, each *Sub-TLV* shall be placed

24 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062,](#page-10-1) [RS\\_TS\\_20072](#page-11-0)

dThe AUTOSAR *TLV* Header has a multiplicity of 1.c

<span id="page-23-1"></span>**4.3.1.5 AUTOSAR and OEM Sub-TLVs**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20062](#page-10-1)

after the preceding *Sub-TLV* without gaps.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

<span id="page-23-2"></span>**[PRS\_TS\_00067]**

<span id="page-23-3"></span>**[PRS\_TS\_00068]**

<span id="page-23-4"></span>**[PRS\_TS\_00069]**

exist as well.c

*Sub-TLVs*.

<span id="page-23-7"></span>**[PRS\_TS\_00256]**

<span id="page-23-5"></span>**[PRS\_TS\_00070]**

<span id="page-23-6"></span>**[PRS\_TS\_00071]**

Header.c

*Status:* DRAFT

**Note:** If more than one *Sub-TLV* exists, the position of each *Sub-TLV* is arbitrary except *Sub-TLV*:Time Authenticated. It is assumed that the order of the *Sub-TLVs*

dIf a *Sub-TLV*:Time Authenticated exists, a Time Master shall place it after the last

**Note:** OEM *Sub-TLVs* can be placed before or after a *Sub-TLV*:Time Authenticated. If being placed after *Sub-TLV*:Time Authenticated the OEM *Sub-TLVs* are not crypto-

dAll AUTOSAR and OEM *Sub-TLVs* shall have a Type field of length 1 (byte) and a

dThe AUTOSAR *Sub-TLV*:Time Secured has a multiplicity of 1 and is only available, if

dIf [MessageCompliance](#page-72-0) is FALSE and [TxSubTLVTime](#page-72-1) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*:Time Secured.c

25 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062,](#page-10-1) [RS\\_TS\\_20072](#page-11-0)

does not change during runtime for a given configuration.

graphically protected (refer to [\[PRS\\_TS\\_00238\]](#page-43-4)).

<span id="page-24-0"></span>**4.3.1.6 AUTOSAR** *Sub-TLV***:Time Secured**

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

Length field has been limited to 1 byte for resource efficiency.

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

<span id="page-24-2"></span>**[PRS\_TS\_00257]**

AUTOSAR *Sub-TLV*.c

<span id="page-24-4"></span>**[PRS\_TS\_00220]**

**Rationale:**

<span id="page-24-3"></span>**[PRS\_TS\_00074]**

<span id="page-24-1"></span>**[PRS\_TS\_00075]**

*CRC* protection is required.c

*Status:* DRAFT

*Status:* DRAFT

Length field of length 1 (byte).c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

<span id="page-25-0"></span>**4.3.1.7 AUTOSAR** *Sub-TLV***:Status Secured / Not Secured**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

TLV:Status Secured or Sub-TLV:Status Not Secured.c

<span id="page-25-1"></span>**4.3.1.8 AUTOSAR** *Sub-TLV***:UserData Secured / Not Secured**

protected (UserData Secured) or not (UserData Not Secured).c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

TLV:UserData Secured or Sub-TLV:UserData Not Secured.c

dThe AUTOSAR *Sub-TLV*:Time Authenticated shall have a multiplicity of 5.c

dThe AUTOSAR *Sub-TLV*:Time Authenticated shall not be *CRC* protected.c

26 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

dThe AUTOSAR *Sub-TLV*:Status has a multiplicity of 1 and can either be *CRC* pro-

dIf [MessageCompliance](#page-72-0) is set to FALSE and [TxSubTLVStatus](#page-72-2) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR Sub-

dThe AUTOSAR *Sub-TLV*:UserData has a multiplicity of 1 and can either be *CRC*

dIf [MessageCompliance](#page-72-0) is set to FALSE and [TxSubTLVUserData](#page-72-3) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR Sub-

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

<span id="page-25-2"></span>**4.3.1.9 AUTOSAR** *Sub-TLV***:Time Authenticated**

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

tected (Status Secured) or not (Status Not Secured).c

<span id="page-25-5"></span>**[PRS\_TS\_00076]**

<span id="page-25-3"></span>**[PRS\_TS\_00077]**

<span id="page-25-6"></span>**[PRS\_TS\_00078]**

<span id="page-25-4"></span>**[PRS\_TS\_00079]**

<span id="page-25-7"></span>**[PRS\_TS\_00221]**

<span id="page-25-8"></span>**[PRS\_TS\_00222]**

dIf [MessageCompliance](#page-72-0) is set to FALSE and [TLVFollowUpICVSubTLV](#page-73-0) is set to TRUE, the Time Master shall send a Follow\_Up, which contains the AUTOSAR *Sub-*

dThe length of the FV field of AUTOSAR *Sub-TLV*:Time Authenticated shall be config-

dThe length of the ICV field of AUTOSAR *Sub-TLV*:Time Authenticated shall be con-

dWhen ICV value does not fit within one AUTOSAR *Sub-TLV*:Time Authenticated, the Follow\_Up message shall contain multiple AUTOSAR *Sub-TLV*:Time Authenticated

Fragmentation of the ICV allows for bigger ICV value, because the length of the value field of a single AUTOSAR *Sub-TLV* is limited to 255 bytes (refer to [\[PRS\\_TS\\_00220\]](#page-24-4)).

dWhen Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall fragment the ICV value into n (n is less than or equal to

• The length of first fragment shall not exceed (MAXLEN\_SUBTLV\_TIMEAUTH -

• The length of the following fragments shall not exceed (MAXLEN\_SUBTLV\_TIMEAUTH - LEN\_SUBTLV\_TIMEAUTH\_PCI) bytes.

**MAXLEN\_SUBTLV\_TIMEAUTH** = 216 (refer to the 'length' field of AUTOSAR *Sub-*

**LEN\_SUBTLV\_TIMEAUTH\_PCI** = 2 (length of 'ICV\_Flags' field + length of 'Sequen-

27 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

LEN\_SUBTLV\_TIMEAUTH\_PCI - LEN\_FVL - FVL) bytes.

with fragmented ICV value in each AUTOSAR *Sub-TLV*:Time Authenticated.c

<span id="page-26-0"></span>**[PRS\_TS\_00223]**

<span id="page-26-1"></span>**[PRS\_TS\_00224]**

<span id="page-26-2"></span>**[PRS\_TS\_00225]**

<span id="page-26-3"></span>**[PRS\_TS\_00226]**

**Rationale:**

<span id="page-26-4"></span>**[PRS\_TS\_00227]**

5) fragments.

ceNumber' field)

With

*TLV*:Time Authenticated.c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

urable ([GlobalTimeIcvFvLength](#page-73-1)).c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

figurable ([GlobalTimeIcvLength](#page-74-0)).c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*TLV*:Time Authenticated in [\[PRS\\_TS\\_00063\]](#page-17-2))

**LEN\_FVL** (length of the optional 'FVL' field) = 1, if bit [ICV with FV] of ICV\_Flags is set.

**Note:** Follow\_Up message (with 1500 bytes of payload) would allow for an ICV length

dWhen Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall put the ICV fragments according to their significance in ascending order into the AUTOSAR *Sub-TLV*:Time Authenticated, i.e., the most significant fragment is contained in AUTOSAR *Sub-TLV*:Time Authenticated with sequence

dThe Time Master shall set the sequence number of the first AUTOSAR *Sub-TLV*:Time Authenticated in Follow\_Up message to 0. When Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall increment the sequence number by 1 in the consecutive AUTOSAR *Sub-TLV*:Time Authenticated.c

dWhen Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall reset the bit 'ICV in multiple Sub-TLV' in ICV\_Flags in AUTOSAR *Sub-TLV*:Time Authenticated with the last fragmented ICV value. All other AUTOSAR *Sub-TLV*:Time Authenticated in thatFollow\_Up message shall have the bit

dWhenFollow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenti-

shall have the FV field included and the FVL field accordingly filled

• AUTOSAR *Sub-TLV*:Time Authenticated with the sequence number equal to 0

• AUTOSAR *Sub-TLV*:Time Authenticated with the sequence number not equal to

28 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Otherwise set to 0.

of up to 1061 bytes.

<span id="page-27-0"></span>**[PRS\_TS\_00228]**

number 0.c

<span id="page-27-1"></span>**[PRS\_TS\_00229]**

<span id="page-27-2"></span>**[PRS\_TS\_00230]**

<span id="page-27-3"></span>**[PRS\_TS\_00231]**

cated,

c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

'ICV in multiple Sub-TLV' in ICV\_Flags set.c

0 shall not include the FV and FVL field

c

<span id="page-28-4"></span>**[PRS\_TS\_00232]**

dIn the below cases,

<span id="page-28-5"></span>**[PRS\_TS\_00233]**

c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

<span id="page-28-0"></span>**4.3.2 Body/Payload format**

Refer to [\[1,](#page-76-1) IEEE 802.1 AS].

<span id="page-28-2"></span>**4.4 Message types**

<span id="page-28-3"></span>**4.4.1 Data Messages**

Refer to [\[1,](#page-76-1) IEEE 802.1 AS].

Refer to [\[1,](#page-76-1) IEEE 802.1 AS].

<span id="page-28-1"></span>**4.3.3 Data Types**

Placeholder for upcoming AUTOSAR releases.

• Time Aware Bridge with GTM not as Management CPU

*Sub-TLV*:Time Authenticated with the updated value of correctionField.c

verification fails, the bridge shall discard the received Follow\_Up message.

Switch Management and Global Time support

• Time Aware Bridge with switch device running a firmware which provides the

the Time Master shall add the AUTOSAR *Sub-TLV*:Time Authenticated with correctionField having value '0'. And the Time Aware Bridge shall update the AUTOSAR

dIn the case of cascaded Time Aware Bridges, each bridge shall verify the ICV in the received AUTOSAR *Sub-TLV*:Time Authenticated. If ICV verification is successful, the bridge shall update the AUTOSAR *Sub-TLV*:Time Authenticated after updating the correctionField and CrcCorrectionField in receivedFollow\_Up message. If ICV

29 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-29-0"></span>**4.4.2 Control Messages**

Refer to [\[1,](#page-76-1) IEEE 802.1 AS].

<span id="page-29-1"></span>**4.5 Services / Commands**

<span id="page-29-2"></span>**4.6 Sequences (lower layer)**

initiates the Pdelay measurement.

<span id="page-29-4"></span>**[PRS\_TS\_00154]**

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

discarded and the previous value shall be kept.c

Placeholder for upcoming AUTOSAR releases.

<span id="page-29-3"></span>**4.6.1 Pdelay Protocol for Latency Calculation**

[Figure](#page-29-5) [4.1](#page-29-5) illustrates the Propagation Delay Measurement (Pdelay) sequence using Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up messages as defined in [\[1,](#page-76-1) IEEE802.1 AS] chapter 11.1.2 "Propagation delay measurement". Due to the limitation given in chapter [1.2.2](#page-7-1) ["Limitations"](#page-7-1), it is sufficient that only the Time Slave

<span id="page-29-5"></span>**Figure 4.1: Propagation Delay Measurement (Pdelay)**

dIf [GlobalTimeTxPdelayReqPeriod](#page-71-2) is not equal to 0 and if the Pdelay latency calculation result exceeds [PdelayLatencyThreshold](#page-71-3), the measured value shall be

30 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-30-3"></span>**[PRS\_TS\_00219]**

<span id="page-30-0"></span>**[PRS\_TS\_00004]**

Pdelay\_Req before.

<span id="page-30-1"></span>**[PRS\_TS\_00164]**

<span id="page-30-2"></span>**[PRS\_TS\_00210]**

d

c

sent.c

by a Peer Delay Initiator

dIf

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20051,](#page-9-3) [RS\\_TS\\_20071](#page-11-1)

cePortIdentity of the Peer Delay Requester,

the Peer Delay Initiator shall ignore the received messages.c

degradation foreign Pdelay\_Resp messages shall be ignored.

vice shall use the latest successful calculated latency value.c

lowUpTimeout. A value of 0 deactivates this timeout observation.

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20051](#page-9-3)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20051](#page-9-3)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20051](#page-9-3)

• a Pdelay\_Resp message or a Pdelay\_Resp\_Follow\_Up message is received

• and the requestingPortIdentity of the message does not match the sour-

**Rationale:** In multidrop topologies (like 10BASE-T1S) a node may receive more than one Pdelay\_Resp message and thus even Pdelay\_Resp messages for "foreign" Pdelay\_Req messages responding to requests from other nodes. To prevent system

dA Pdelay\_Resp timeout or incomplete Pdelay protocol with the exception of [\[PRS\\_TS\\_00219\]](#page-30-3) shall stop the latency calculation algorithm. In such cases, the de-

**Note:** A timeout is detected, when sending the next subsequent Pdelay\_Req before receiving the Pdelay\_Resp resp. Pdelay\_Resp\_Follow\_Up belonging to the

If a Pdelay\_Req has been transmitted (waiting for Pdelay\_Resp) or if a Pdelay\_Resp has been received (waiting for Pdelay\_Resp\_Follow\_Up), the Peer Delay Initiator shall observe the Pdelay timeout as given by PdelayRespAndRespFol-

dIf a reception timeout occurs (refer to [\[PRS\\_TS\\_00164\]](#page-30-1)), any received Pdelay\_Resp resp. Pdelay\_Resp\_Follow\_Up shall be ignored, until a new Pdelay\_Req has been

31 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-31-2"></span>**[PRS\_TS\_00265] Initialization of linkDelay with static value**

dWhen Pdelay Initiator is initialized, it shall set the [linkDelay](#page-12-2) value to the static value

dIf [GlobalTimeTxPdelayReqPeriod](#page-71-2) equals 0, the pDelay Initiator shall not measure the propagation delay. The Time Slave shall use a static value [GlobalTime-](#page-71-4)

**Note:** Since [GlobalTimeTxPdelayReqPeriod](#page-71-2) is ECU specific, neither a Time Master nor all Time Slaves have to measure the propagation delay. Global Time Synchronization in AUTOSAR does yet not define dynamic reconfiguration or backup strategies that will reassign the role as Time Master, therefore propagation delay measurements make currently no sense for a Time Master (although a Time Master shall be able to

dIf [GlobalTimeTxPdelayReqPeriod](#page-71-2) is set to 0, the Peer Delay Initiator shall calcu-

**Note:** If [GlobalTimeTxPdelayReqPeriod](#page-71-2) is not 0, the Time Sync module does a Propagation Delay (Pdelay) Measurement according to [\[1,](#page-76-1) IEEE802.1 AS] chapter

dWhen a valid Pdelay\_Resp\_Follow\_Up message is received and a new [neigh-](#page-12-3)

then a Peer Delay Initiator shall calculate the link delay for the link according to the

neighborRateRatio ∗ (t4 − t1) − (t3 − t2) 2

(4.1)

late the value of the value [linkDelay](#page-12-2) according to [\[PRS\\_TS\\_00264\]](#page-31-1),c

11.1.2 "Propagation delay measurement" (refer also to [\[PRS\\_TS\\_00141\]](#page-33-2)).

• rateRatioPdelayResponder as calculated according to [\[PRS\\_TS\\_00262\]](#page-35-1)

• and [neighborRateRatio](#page-12-3) as calculated according to [\[PRS\\_TS\\_00259\]](#page-33-4)

32 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

[PropagationDelay](#page-71-4) as propagation delay instead.c

handle Pdelay\_Req initiated by a Time Slave).

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

[GlobalTimePropagationDelay](#page-71-4).c

*Upstream requirements:* [RS\\_TS\\_20066](#page-11-2)

<span id="page-31-3"></span>**[PRS\_TS\_00140]**

<span id="page-31-0"></span>**[PRS\_TS\_00003]**

<span id="page-31-1"></span>**[PRS\_TS\_00264]**

following formula:

With

*Status:* DRAFT

[borRateRatio](#page-12-3) has been calculated,

<span id="page-31-4"></span>linkDelay = rateRatioP delayResponder ∗

**Note:** The [linkDelay](#page-12-2) is calculated relative to the time base of the Global Time Mas-

neighborRateRatio ∗ (t4 − t1) − (t3 − t2) 2

which is defined by [\[1,](#page-76-1) IEEE 802.1 AS], chapter 10.2.4.7 "neighborPropDelay" and 11.2.15.2.4 "computePropTime" is the link delay measured based on local clock of the Peer Delay Responder. Multiplication by rateRatioPdelayResponder as in [Equation](#page-31-4) [4.1](#page-31-4)

dIf [GlobalTimeTxPdelayReqPeriod](#page-71-2) is greater than 0, the Peer Delay Initiator shall cyclically measure the propagation delay only on that Time Domain with the lowest Time Domain ID and shall use this value to adjust all corresponding Time Bases.c

**Note:** There is no need to measure the propagation delay for all Time Domains, because the same value is expected. This requirement ensures also the usage of Time

dIf [GlobalTimeTxPdelayReqPeriod](#page-71-2) is greater than 0,GlobalTimePropagationDelay shall be used as default value for the propagation delay, until first valid

dIf [GlobalTimeTxPdelayReqPeriod](#page-71-2) is greater than 0, the Peer Delay Initiator shall periodically transmit Pdelay\_Req for latency calculation with the cycle [Glob](#page-71-2)[alTimeTxPdelayReqPeriod](#page-71-2) as defined in [\[1,](#page-76-1) IEEE 802.1 AS] chapter 11.1.2 "Prop-

**Note:** [GlobalTimePdelayRespEnable](#page-71-5) allows disabling of Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up, if no Pdelay\_Req is expected to be received, i.e. for the Time Master, if all Time Slaves have set [GlobalTimeTxPdelayReqPeriod](#page-71-2) to 0 or for any Time Slave if the Time Master has set [GlobalTimeTxPdelayReqPeriod](#page-71-2) to

33 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

ter. The mean propagation delay, i.e.,

above converts it to the time base of the Global Time Master.

Domain 0 for Pdelay, to be compatible to [\[1,](#page-76-1) IEEE 802.1 AS].

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

propagation delay has been measured.c

agation delay measurement".c

c

<span id="page-32-2"></span>**[PRS\_TS\_00149]**

<span id="page-32-1"></span>**[PRS\_TS\_00142]**

<span id="page-32-0"></span>**[PRS\_TS\_00011]**

0.

AUTOSAR FO R24-11

(4.2)

<span id="page-33-1"></span>**[PRS\_TS\_00012]**

<span id="page-33-3"></span>**[PRS\_TS\_00143]**

<span id="page-33-2"></span>**[PRS\_TS\_00141]**

delay measurement".c

<span id="page-33-4"></span>**[PRS\_TS\_00259]**

mula:

With

<span id="page-33-0"></span>**4.6.2 Rate Ratio Calculation**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20075](#page-11-3)

dIf RateRatioEnable is set to TRUE

*Upstream requirements:* [RS\\_TS\\_20066](#page-11-2)

lay\_Resp\_Follow\_Up shall be omitted.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

frequency of the local clock of the Peer Delay Initiator.

when a Pdelay\_Resp\_Follow\_Up message is received,

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

dIf [GlobalTimePdelayRespEnable](#page-71-5) is set to TRUE, the Peer Delay Responder shall react to Pdelay\_Req by transmitting Pdelay\_Resp for latency calculation as defined

dIf [GlobalTimePdelayRespEnable](#page-71-5) is set to FALSE, Pdelay\_Resp and Pde-

dIf [GlobalTimeTxPdelayReqPeriod](#page-71-2) is greater than 0, the Peer Delay Initiator shall cyclically measure the propagation delay using Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up as defined in [\[1,](#page-76-1) IEEE802.1 AS] chapter 11.1.2 "Propagation

Based on the ingress and egress timestamps t3 and t4 as given in [Figure](#page-29-5) [4.1](#page-29-5) a Peer Delay Initiator is able to calculate the [neighborRateRatio](#page-12-3). [neighborRateRatio](#page-12-3) is the ratio of the frequency of the local clock of the Peer Delay Responder to the

a Peer Delay Initiator shall calculate the current value of the [neighborRateRatio](#page-12-3) across previous N successive, successful Pdelay measurements according to [\[1,](#page-76-1) IEEE 802.1 AS], chapter 11.2.15.2.3 computePdelayRateRatio(), using the following for-

34 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

t3<sup>i</sup> − t3(i−N) t4<sup>i</sup> − t4(i−N)

(4.3)

neighborRateRatio =

in [\[1,](#page-76-1) IEEE 802.1 AS] chapter 11.1.2 "Propagation delay measurement".c

• N: number of Pdelay measurements used for calculation as given by the configu-

, [t3](#page-12-4)i-N: egress timestamps of the Pdelay\_Resp messages on Peer Delay Responder side as received in the Pdelay\_Resp\_Follow\_Up messages by the Peer Delay Initiator belonging to the current, i.e., ith and the (i-N)th Pdelay

, [t4](#page-12-5)i-N: ingress timestamps of the Pdelay\_Resp messages on Peer Delay Initiator side belonging to the current, i.e., ith and the (i-N)th Pdelay measurement,

ration parameter RateRatioMeasurementCount

respectively (see figure referenced in Note below)

a Peer Delay Initiator shall set the [neighborRateRatio](#page-12-3) to 1

**Note:** [Figure](#page-29-5) [4.1](#page-29-5) ["Propagation Delay Measurement \(Pdelay\)"](#page-29-5)

• and no [neighborRateRatio](#page-12-3) has yet been calculated

frequency of the local clock of the Time Slave/Time Gateway

a Time Slave and a Time Gateway shall calculate the rateRatio as

then a Peer Delay Initiator shall set the [neighborRateRatio](#page-12-3) value to 1.c

Based on the calculated [neighborRateRatio](#page-12-3) and the [cumulativeScaledRate-](#page-12-6)[Offset](#page-12-6) value as received in the Follow-Up message a Time Slave/Time Gateway can derive the rateRatio, which is the ratio of the frequency of Global Time Master to the

when a valid Follow-Up message is received and a new [neighborRateRatio](#page-12-3) has

35 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

rateRatio = rateRatioP delayResponder + (neighborRateRatio − 1.0) (4.4)

If RateRatioEnable is set to FALSE

measurement, respectively (see figure referenced in Note below)

• [t3](#page-12-4)<sup>i</sup>

• [t4](#page-12-5)<sup>i</sup>

<span id="page-34-0"></span>**[PRS\_TS\_00260]**

<span id="page-34-1"></span>**[PRS\_TS\_00261]**

been calculated,

With

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20075](#page-11-3)

dIf RateRatioEnable is set to TRUE,

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20075](#page-11-3)

• RateRatioEnable is set to TRUE

c

dIf

• rateRatioPdelayResponder as calculated according to [\[PRS\\_TS\\_00262\]](#page-35-1)

• and [neighborRateRatio](#page-12-3) as calculated according to [\[PRS\\_TS\\_00259\]](#page-33-4)

then a Peer Delay Initiator shall calculate the value that represents the rateRatio of the

dIf RateRatioEnable is set to TRUE, a Time Gateway and a Time-aware Bridge shall calculate the value [cumulativeScaledRateOffset](#page-12-6) according to [\[1,](#page-76-1) IEEE 802.1

cumulativeScaledRateOffset = (rateRatio − 1.0) ∗ 2

A Time Gateway and a Time-aware Bridge shall forward the truncated [cumula-](#page-12-6)

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Time Base then he is the Global Time master. A Time Gateway typically consists of one Time Slave and one or more Time Masters.

36 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

cumulativeScaledRateOffset/2

Peer Delay Responder to the Global Time Master rateRatioPdelayResponder as

then a Peer Delay Initiator shall set rateRatioPdelayResponder to 1.c

AS], chapter 11.4.4.3.6 "cumulativeScaledRateOffset (Integer32)" as

and shall truncate the calculated value to the next smaller integer.

• rateRatio as calculated according to [\[PRS\\_TS\\_00261\]](#page-34-1)

[tiveScaledRateOffset](#page-12-6) value in the Follow-Up message.c

munication network, being a source for this Time Base.

c

<span id="page-35-1"></span>**[PRS\_TS\_00262]**

<span id="page-35-2"></span>**[PRS\_TS\_00263]**

With

*Status:* DRAFT

dIf RateRatioEnable is set to TRUE,

rateRatioP delayResponder =

If RateRatioEnable is set to FALSE,

*Status:* DRAFT

<span id="page-35-0"></span>**4.6.3 Acting as Time Master**

*Upstream requirements:* [RS\\_TS\\_20075](#page-11-3)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20066](#page-11-2)

when a valid Pdelay\_Resp\_Follow\_Up message is received,

AUTOSAR FO R24-11

<sup>41</sup> + 1.0

<sup>41</sup> (4.6)

(4.5)

When mapping time entities to real ECUs, an ECU could be Time Master (or even

dThe Time Master shall support the transmission of Sync and Follow\_Up according to [\[1,](#page-76-1) IEEE 802.1 AS] as well as the transmission and reception of Pdelay\_Req,

• GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read from the

dThe preciseOriginTimestamp as calculated above, shall be used in the transmission of the Follow\_Up as defined in [\[1,](#page-76-1) IEEE 802.1 AS] chapter 11.1.3 "Transport of

dIf multiple frames are triggered at the same time, the frames shall be sent in the

37 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Global Time Master) for one Time Base and Time Slave for another Time Base.

<span id="page-36-0"></span>**4.6.3.1 Message Processing**

*Upstream requirements:* [RS\\_TS\\_20047,](#page-9-4) [RS\\_TS\\_20048](#page-9-2)

Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up.c

*Upstream requirements:* [RS\\_TS\\_20047,](#page-9-4) [RS\\_TS\\_20048](#page-9-2)

corresponding Time Base, is set

• [GlobalTimeTxPeriod](#page-71-6) is not 0.

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

time-synchronization information".c

<span id="page-36-1"></span>**4.6.3.1.1 Frame Debouncing**

*Upstream requirements:* [RS\\_TS\\_20047](#page-9-4)

<span id="page-36-3"></span>**[PRS\_TS\_00050]**

<span id="page-36-2"></span>**[PRS\_TS\_00016]**

<span id="page-36-5"></span>**[PRS\_TS\_00018]**

<span id="page-36-4"></span>**[PRS\_TS\_00186]**

following order:

2. Follow\_Up

3. Pdelay\_Req

1. Sync

d

and

c

4. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up

<span id="page-37-0"></span>**4.6.3.2 Message Field Calculation and Assembling**

dIf [MessageCompliance](#page-72-0) is set to FALSE, a Time Master shall add an *AUTOSAR TLV*

dIf [MessageCompliance](#page-72-0) is set to FALSE, CRC\_SUPPORT shall be considered.c

dDepending on CRC\_SUPPORT the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type

0x28 *Sub-TLV*:Time Secured is *CRC* secured

0x50 *Sub-TLV*:Status is *CRC* secured

0x60 *Sub-TLV*:UserData is *CRC* secured

0x70 *Sub-TLV*:Time Authenticated is not *CRC* secured

38 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Sub-TLV.Type

CRC\_SUPPORTED CR\_NOT\_SUPPORTED

n.a.

0x51 *Sub-TLV*:Status is not *CRC* secured

0x61 *Sub-TLV*:UserData is not *CRC* secured

0x70 *Sub-TLV*:Time Authenticated is not *CRC* secured

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20072](#page-11-0)

Follow\_Up Message Header [IEEE 802.1AS]

c

<span id="page-37-2"></span>**[PRS\_TS\_00092]**

<span id="page-37-1"></span>**[PRS\_TS\_00091]**

<span id="page-37-3"></span>**[PRS\_TS\_00093]**

shall be:c

to the Follow\_Up frame.c

[GlobalTimeTxCrcSe](#page-73-2)[cured](#page-73-2)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

<span id="page-38-0"></span>**4.6.3.2.1 SGW Calculation**

wise, it shall be SyncToGTM.c

<span id="page-38-1"></span>**4.6.3.2.2 CRC Calculation**

to [\[5,](#page-76-5) FO-PRS-E2EProtocol].

shall be reflected.c

<span id="page-38-3"></span>**[PRS\_TS\_00097]**

<span id="page-38-4"></span>**[PRS\_TS\_00182]**

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

configuration for the Follow\_Up.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20052,](#page-9-5) [RS\\_TS\\_20054](#page-9-6)

<span id="page-38-5"></span>**[PRS\_TS\_00266] CRC Calculation of Time Master**

of data elements of Time Synchronization messages.

element of the *AUTOSAR Sub-TLV*:Status.

dThe *SGW* value (Time Gateway synchronization status) shall be mapped to the Status

If the SYNC\_TO\_GATEWAY is set, the SGW value shall be SyncToSubDomain. Other-

dThe *CRC* calculation of the Time Master shall use the generator polynomial *0x2F*, the initial value *0xFF* and the *XOR* value *0xFF*. Neither the input data nor the result data

Note: The *CRC* calculation is based on the AUTOSAR E2E Profile 2. For details refer

dThe DataID shall be calculated as: DataID = DataIDList[Follow\_Up.sequenceId mod 16], where DataIDList is given by

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

dIf applying the *CRC* calculation on multibyte values, the byte order shall be such, that

39 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

the byte containing the most significant bit of the value shall be used first.c

<span id="page-38-2"></span>**[PRS\_TS\_00094]**

dIf applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset shall be used first.c

dIf [GlobalTimeTxCrcSecured](#page-73-2) is CRC\_SUPPORTED, the Time Master shall write the contents of [CrcTimeFlagsTxSecured](#page-73-3) to CRC\_Time\_Flags acc. to the following

Header

BitMask 0x20 n.a. CRCPrecise -

dIf [GlobalTimeTxCrcSecured](#page-73-2) is CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcTimeFlagsTxSecured](#page-73-3) acc. to the rule in the table below and the DataID. The data elements used for the calculation of

2. the domainNumber inside the Follow\_Up Message Header, if

3. the sourcePortIdentity inside the Follow\_Up Message Header, if

40 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

BitMask 0x01 CRCMessageLength n.a. BitMask 0x02 CRCDomainNumber n.a. BitMask 0x04 [CrcCorrectionField](#page-72-4) n.a. BitMask 0x08 CRCSourcePortIdentity n.a. BitMask 0x10 CRCSequenceIdentity n.a.

[CrcTimeFlagsTxSecured](#page-73-3) contents:

<span id="page-39-3"></span>**[PRS\_TS\_00184]**

<span id="page-39-1"></span>**[PRS\_TS\_00098]**

<span id="page-39-2"></span>**[PRS\_TS\_00099]**

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

the CRC shall apply the following order:

1. the value of CRC\_Time\_Flags

CRC\_Time\_Flags contains BitMask *0x02*

CRC\_Time\_Flags contains BitMask *0x08*

rule.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

<span id="page-39-0"></span>**4.6.3.2.2.1 AUTOSAR** *Sub-TLV***:Time Secured**

CRC\_Time\_Flags Follow\_Up Message

AUTOSAR FO R24-11

Follow\_Up Message Field

OriginTimestamp

For CRC\_Time\_0 calculation considered contents:

4. the preciseOriginTimestamp inside the Follow\_Up Message Field, if

Follow\_Up Message Header

BitMask 0x20 n.a. preciseOriginTimes-

BitMask 0x01 n.a. n.a. BitMask 0x02 domainNumber n.a. BitMask 0x04 n.a. n.a. BitMask 0x08 sourcePortIdentity n.a. BitMask 0x10 n.a. n.a.

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

**Note:** CRC\_Time\_Flags is having the same value like the configuration item [Crc-](#page-73-3)[TimeFlagsTxSecured](#page-73-3), whereas the resulting *CRC* of the dependent items remains

dIf [GlobalTimeTxCrcSecured](#page-73-2) is set to CRC\_SUPPORTED, the Time Master shall calculate the CRC for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcTimeFlagsTxSecured](#page-73-3) acc. to the rule in the table below and the DataID. The data elements used for the

2. the messageLength inside the Follow\_Up Message Header, if

3. the correctionField inside the Follow\_Up Message Header, if

4. the sequenceId inside the Follow\_Up Message Header, if

41 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

CRC\_Time\_Flags contains BitMask *0x20*

5. the DataID

If CRC\_Time\_Flags is set to 1

network wide unchanged.

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

1. the value of CRC\_Time\_Flags

calculation of the *CRC* shall apply the following order:

CRC\_Time\_Flags contains BitMask 0x01

CRC\_Time\_Flags contains BitMask 0x04

CRC\_Time\_Flags contains BitMask 0x10

<span id="page-40-0"></span>**[PRS\_TS\_00100]**

5. the DataID

c

c

AUTOSAR FO R24-11

Follow\_Up Message Field

tamp

For CRC\_Time\_1 calculation considered contents:

Follow\_Up Message Header

**Note:** CRC\_Time\_Flags has the same value as the configuration item [CrcTime-](#page-73-3)

dIf [GlobalTimeTxCrcSecured](#page-73-2) is set to CRC\_SUPPORTED, the Time Master shall calculate the CRC for CRC\_Status by considering the contents of Status and DataID

dIf [GlobalTimeTxCrcSecured](#page-73-2) is set to CRC\_SUPPORTED, the Time Master shall calculate the CRC for CRC\_UserData by considering the contents of UserDataLength,

42 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

UserByte\_0, UserByte\_1, UserByte\_2 and DataID (in this order).c

BitMask 0x01 messageLength n.a. BitMask 0x02 n.a. n.a. BitMask 0x04 correctionField n.a. BitMask 0x08 n.a. n.a. BitMask 0x10 sequenceId n.a. BitMask 0x20 n.a. n.a. BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

If CRC\_Time\_Flags is set to 1

[FlagsTxSecured](#page-73-3).

<span id="page-41-2"></span>**[PRS\_TS\_00101]**

(in this order).c

<span id="page-41-3"></span>**[PRS\_TS\_00102]**

<span id="page-41-0"></span>**4.6.3.2.2.2 AUTOSAR Sub-TLV:Status secured**

<span id="page-41-1"></span>**4.6.3.2.2.3 AUTOSAR Sub-TLV:UserData secured**

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

AUTOSAR FO R24-11

Follow\_Up Message Field

<span id="page-42-0"></span>**4.6.3.2.3 Sequence Counter (sequenceId) Calculation**

quence Counter shall wrap around at 65535 to 0 again.c

Sequence Counter shall wrap around at 65535 to 0 again.c

dThe Sequence Counter (sequenceId) of a Sync and Pdelay\_Req message shall

dThe Peer Delay Initiator shall increment the Sequence Counter of a Pdelay\_Req message by 1 on each transmission request for a Pdelay\_Req message. The Se-

dThe Time Master shall increment the Sequence Counter of aSync message by 1 on each transmission request for a Sync message of a given Time Domain. The

dThe Time Master shall set the Sequence Counter (sequenceId) value for a Follow\_Up message to the Sequence Counter (sequenceId) value of the corresponding

dThe Peer Delay Responder shall set the Sequence Counter (sequenceId) value for a Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up message to the Sequence Counter

Each timebase is configured with at least one Freshness Value (FV). The FV refers to a monotonic counter that is used to ensure freshness of the timebase. Such a monotonic counter could be realized by means of individual message counters, called Freshness

43 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

(sequenceId) value of the corresponding Pdelay\_Req message.c

Counter, or by a time stamp value called Freshness Timestamp.

<span id="page-42-2"></span>**[PRS\_TS\_00187]**

be initialized with 0.c

<span id="page-42-3"></span>**[PRS\_TS\_00188]**

<span id="page-42-4"></span>**[PRS\_TS\_00189]**

<span id="page-42-5"></span>**[PRS\_TS\_00190]**

Sync message.c

<span id="page-42-6"></span>**[PRS\_TS\_00191]**

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

<span id="page-42-1"></span>**4.6.3.2.4 ICV Generation**

The ICV refers to the result of a cryptographic function, that are used to ensure that unauthorized modifications of a message are detected. A cryptographic function can

dWhen ([GlobalTimeIcvFvLength](#page-73-1)) is configured greater than 0, then the Time Mas-

dWhen ([GlobalTimeIcvFvLength](#page-73-1)) is configured greater than 0, then the Time Master shall add the FV, the length of FV (FVL) and set the 'FV in ICV' flag of ICV\_Flags in

dWhen ([GlobalTimeIcvFvLength](#page-73-1)) is configured to 0, then the Time Master shall not add the FV, set the length of FV (FVL) to 0 and reset the 'FV in ICV' flag of ICV\_Flags

dWhen ([GlobalTimeIcvFvLength](#page-73-1)) is configured greater than 0 and the Time Master fails to derive the FV, then the ICV generation shall be considered as failed. In this case, the Time Master shall reset the 'FV in ICV' and set the 'ICV generation failed' flags of

dIf [TLVFollowUpICVSubTLV](#page-73-0) is set to TRUE, the Time Master shall generate the ICV value by applying the cryptographic primitive ([GlobalTimeIcvCryptoPrimitive](#page-74-1)) to the content of the Follow\_Up message (i.e., the header, the message fields and all TLVs - except for the ICV value itself in the AUTOSAR *Sub-TLV*:Time Authenticated and any OEM *Sub-TLVs* following the AUTOSAR *Sub-TLV*:Time Authenticated).c

dIf the ICV generation (including deriving the FV) fails or takes longer than the timeout [IcvGenerationTimeout](#page-73-4), the Time Master shall set flag 'ICV Generation Failed' in

44 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

the ICV\_Flags field of AUTOSAR *Sub-TLV*:Time Authenticatedc

be of any primitive with the associated cryptographic key.

ter shall derive the FV and include the FV in the ICV generation.c

<span id="page-43-0"></span>**[PRS\_TS\_00234]**

<span id="page-43-1"></span>**[PRS\_TS\_00235]**

<span id="page-43-2"></span>**[PRS\_TS\_00236]**

<span id="page-43-3"></span>**[PRS\_TS\_00237]**

<span id="page-43-4"></span>**[PRS\_TS\_00238]**

<span id="page-43-5"></span>**[PRS\_TS\_00239]**

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

AUTOSAR *Sub-TLV*:Time Authenticated.c

in AUTOSAR *Sub-TLV*:Time Authenticated.c

ICV\_Flags in AUTOSAR *Sub-TLV*:Time Authenticated.c

dWhen ICV value does not fit within one AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall fragment the ICV value correctly into multiple AUTOSAR *Sub-TLV*:Time Authenticated (refer to [\[PRS\\_TS\\_00227\]](#page-26-4), [\[PRS\\_TS\\_00228\]](#page-27-0),

dFor each transmission of a Time Synchronization message, the Time Synchronization

4. If Follow\_Up: Assemble AUTOSAR TLV (configuration dependent) except the

5. If Follow\_Up: Assemble AUTOSAR *Sub-TLV*:Time Authenticated (configuration

**Note:** Section [4.6.3.2.4](#page-42-1) provides more details how the Follow\_Up message shall

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

45 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

segment of a communication network, being a consumer for this Time Base .

2. If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp

<span id="page-44-3"></span>**[PRS\_TS\_00240]**

<span id="page-44-2"></span>**[PRS\_TS\_00104]**

dependent).

<span id="page-44-1"></span>**4.6.4 Acting as Time Slave**

c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

<span id="page-44-0"></span>**4.6.3.2.5 Message Assembling**

module shall set-up the message as follows:

3. If Follow\_Up: Assemble IEEE TLV

AUTOSAR *Sub-TLV*:Time Authenticated.

assemble the AUTOSAR *Sub-TLV*:Time Authenticated.

1. Assemble Message Header

[\[PRS\\_TS\\_00229\]](#page-27-1), [\[PRS\\_TS\\_00230\]](#page-27-2), [\[PRS\\_TS\\_00231\]](#page-27-3)).c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

<span id="page-45-0"></span>**4.6.4.1 Message processing**

*Upstream requirements:* [RS\\_TS\\_20048](#page-9-2)

[\[PRS\\_TS\\_00141\]](#page-33-2),[\[PRS\\_TS\\_00004\]](#page-30-0).c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

<span id="page-45-1"></span>**4.6.4.1.1 Frame Debouncing**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20051](#page-9-3)

reset the sequence (i.e. waiting for a new Sync). A value of 0 deactivates this timeout observation.c

*Upstream requirements:* [RS\\_TS\\_20047,](#page-9-4) [RS\\_TS\\_20072](#page-11-0)

filter out all possible fake Sync scenarios.

dThe Time Slave shall support the reception of Sync and Follow\_Up according [\[1,](#page-76-1) IEEE 802.1 AS] as well as the transmission and reception of Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up, [\[PRS\\_TS\\_00140\]](#page-31-3),

dFor each configured Time Slave the Ethernet module shall observe the reception timeout [GlobalTimeFollowUpTimeout](#page-71-7) between the Sync and its Follow\_Up. If no Follow\_Up received before the reception timeout expires, the Time Slave shall

dWhile [GlobalTimeFollowUpTimeout](#page-71-7) is running, if the Sync message is received, the Time Slave shall discard the Sync and shall reset the sequence (i.e. waiting for a

**Note:** The general timeout monitoring for the Time Base update is located in the Im-

dDuring [rx\\_debounce\\_time](#page-73-5) anySync or Follow\_Up message received shall be dis-

**Rationale:** Intention of [\[PRS\\_TS\\_00241\]](#page-45-5) and [\[PRS\\_TS\\_00242\]](#page-45-2) is to improve robustness of the Time Synchronization protocol against message sequence errors, specifically injection of fake Sync messages by an attacker. Note that this will not allow to

46 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

plementation of Time Synchronization and not in the provider modules.

carded and the sequence shall be reset (i.e., waiting for a new Sync).c

<span id="page-45-3"></span>**[PRS\_TS\_00023]**

<span id="page-45-4"></span>**[PRS\_TS\_00025]**

<span id="page-45-5"></span>**[PRS\_TS\_00241]**

<span id="page-45-2"></span>**[PRS\_TS\_00242]**

new Sync).c

<span id="page-46-0"></span>**4.6.4.2 Message Field Validation and Disassembling**

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20072](#page-11-0)

*TLV* in the Follow\_Up message exists.c

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062,](#page-10-1) [RS\\_TS\\_20072](#page-11-0)

dIf [MessageCompliance](#page-72-0) is set to FALSE, RxCrcValidated, RxIcvVerifica-

dIf [MessageCompliance](#page-72-0) is set to FALSE, a Time Slave shall check if an AUTOSAR

dThe *CRCs* inside the *AUTOSAR TLV* shall be validated, depending on [RxCrcVali-](#page-72-5)

[RxCrcValidated](#page-72-5) CRC\_VALIDATED CRC\_NOT\_VALIDATED 0x28 Sub-TLV:Time Secured is CRC secured

> 0x50 Sub-TLV:Status is CRC secured

0x60 Sub-TLV:UserData is CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

dThe *CRCs* inside the *AUTOSAR TLV* shall be ignored, if [RxCrcValidated](#page-72-5) is set to CRC\_IGNORED and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type contains any

47 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Sub-TLV.Type

n.a.

0x51 Sub-TLV:Status is not CRC secured

0x61 Sub-TLV:UserData is not CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

[dated](#page-72-5) and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type acc. to:c

<span id="page-46-1"></span>**[PRS\_TS\_00105]**

<span id="page-46-2"></span>**[PRS\_TS\_00106]**

<span id="page-46-3"></span>**[PRS\_TS\_00107]**

<span id="page-46-4"></span>**[PRS\_TS\_00108]**

of the following defined values:c

tion shall be considered.c

Sub-TLV.Type

Sub-TLV.Type

CRC shall be validated CRC shall not be validated

[RxCrcValidated](#page-72-5) CRC\_IGNORED

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20072](#page-11-0)

[fication](#page-73-6). Refer to section [4.6.4.2.5.](#page-58-0)

*Upstream requirements:* [RS\\_TS\\_20054](#page-9-6)

<span id="page-47-0"></span>**4.6.4.2.1 SGW Calculation**

eStatus shall be set to zero.c

<span id="page-47-1"></span>**[PRS\_TS\_00211]**

<span id="page-47-2"></span>**[PRS\_TS\_00109]**

fined values:c

0x28 Sub-TLV:Time Secured is CRC secured

0x50 Sub-TLV:Status is CRC secured

0x60 Sub-TLV:UserData is CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

dThe *CRCs* inside the *AUTOSAR TLV* shall be either validated or not validated, if [RxCrcValidated](#page-72-5) is set to CRC\_OPTIONAL and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type contains any of the following de-

> 0x28 Sub-TLV:Time Secured is CRC secured

0x50 Sub-TLV:Status is CRC secured

0x60 Sub-TLV:UserData is CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

Note: The *ICV* of the Follow\_Up *TLV* shall be verified, depending on [RxIcvVeri-](#page-73-6)

dIf [MessageCompliance](#page-72-0) is set to TRUE the SYNC\_TO\_GATEWAY bit within timeBas-

48 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[RxCrcValidated](#page-72-5) CRC\_OPTIONAL

AUTOSAR FO R24-11

n.a.

0x51 Sub-TLV:Status is not CRC secured

0x61 Sub-TLV:UserData is not CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

n.a.

0x51 Sub-TLV:Status is not CRC secured

0x61 Sub-TLV:UserData is not CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

<span id="page-48-1"></span>**[PRS\_TS\_00156]**

this case.

<span id="page-48-2"></span>**[PRS\_TS\_00212]**

<span id="page-48-3"></span>**[PRS\_TS\_00214]**

<span id="page-48-4"></span>**[PRS\_TS\_00217]**

message.c

*Upstream requirements:* [RS\\_TS\\_20054](#page-9-6)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

<span id="page-48-0"></span>**4.6.4.2.2 UserData Processing**

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

tatus shall be set to zero.c

*Upstream requirements:* [RS\\_TS\\_20053,](#page-9-7) [RS\\_TS\\_20054](#page-9-6)

tus shall be set to one. Otherwise, it shall be set to zero.c

dFor a Synchronized Time Base and if [MessageCompliance](#page-72-0) is set to FALSE and if [RxSubTLVStatus](#page-73-7) is set to TRUE the *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of the AUTOSAR Sub-TLV:Status Secured or Sub-TLV:Status Not Secured if the *AUTOSAR TLV* in the Follow\_Up message exists and if this *Sub-TLV* is part of the *AUTOSAR TLV*. If the SGW value is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseSta-

**Note**: Since a Global Time Master will not set the Time Gateway synchronization status to SYNC\_TO\_GATEWAY it is superfluous to transmit an *AUTOSAR Sub-TLV*:Status in

dIf [MessageCompliance](#page-72-0) is set to FALSE and if an *AUTOSAR Sub-TLV:* Status in the Follow\_Up message does not exist, the SYNC\_TO\_GATEWAY bit within timeBaseS-

dIf [MessageCompliance](#page-72-0) is set to FALSE and if [RxSubTLVStatus](#page-73-7) is set to TRUE: if either the *AUTOSAR TLV* in the Follow\_Up message does not exist or if the AUTOSAR Sub-TLV:Status Secured or Sub-TLV:Status Not Secured is not part of the

dIf [MessageCompliance](#page-72-0) is set to FALSE and if [RxSubTLVUserData](#page-73-8) is set to TRUE: if either the *AUTOSAR TLV* in the Follow\_Up message does not exist or if the *AUTOSAR* Sub-TLV:UserData Secured or Sub-TLV:UserData Not Secured is not part of the *AUTOSAR TLV* a Time Slave shall discard the received Follow\_Up

49 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*AUTOSAR TLV* a Time Slave shall discard the received Follow\_Up messagec

dIf [MessageCompliance](#page-72-0) is either set to TRUE or if [RxSubTLVUserData](#page-73-8) is set to

dThe CRC calculation of the Time Slave shall use the generator polynomial *0x2F* the initial value *0xFF* andthe *XOR* value *0xFF*. Neither the input data nor the result data

Note: The CRC calculation is based on the AUTOSAR E2E Profile 2. For details refer

dThe DataID shall be calculated as: DataID = DataIDList[Follow\_Up.sequenceId mod 16], where DataIDList is given by

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

dIf applying the CRC calculation on multibyte values, the byte order shall be such that

dIf applying the CRC calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset shall be used first.c

50 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

the byte containing the most significant bit of the value shall be used first.c

<span id="page-49-5"></span>**[PRS\_TS\_00218]**

*Upstream requirements:* [RS\\_TS\\_20062](#page-10-1)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

configuration for the Follow\_Up.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

<span id="page-49-0"></span>**4.6.4.2.3 CRC Validation**

to [\[5,](#page-76-5) FO-PRS-E2EProtocol].

shall be reflected.c

<span id="page-49-1"></span>**[PRS\_TS\_00112]**

<span id="page-49-2"></span>**[PRS\_TS\_00183]**

<span id="page-49-3"></span>**[PRS\_TS\_00185]**

FALSE, a Time Slave shall discard User Data.c

<span id="page-49-4"></span>**[PRS\_TS\_00267] CRC Calculation of Time Slave**

of data elements of Time Synchronization messages.

<span id="page-50-0"></span>**4.6.4.2.3.1 AUTOSAR Sub-TLV:Time Secured**

dIf [MessageCompliance](#page-72-0) is set to FALSE and if [RxSubTLVTime](#page-73-9) is set to TRUE: if either the *AUTOSAR TLV* in the Follow\_Up message does not exist or if the *AUTOSAR* Sub-TLV:Time Secured is not part of the *AUTOSAR TLV* a Time Slave shall discard

dIf [RxSubTLVTime](#page-73-9) is set to TRUE and if [RxCrcValidated](#page-72-5) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the CRC as defined in [CrcFlagsRx-](#page-72-6)

Header

[CrcMessageLength](#page-72-7) messageLength n.a. [CrcDomainNumber](#page-72-8) domainNumber n.a. [CrcCorrectionField](#page-72-4) correctionField n.a. [CrcSourcePortIdentity](#page-72-9) sourcePortIdentity n.a.

[CrcSequenceId](#page-72-10) sequenceId n.a.

dIf [RxSubTLVTime](#page-73-9) is set to TRUE and if [RxCrcValidated](#page-72-5) is set to CRC\_VALIDATED or CRC\_OPTIONAL, , the Time Slave shall validate the CRC for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-72-6) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus validation of the CRC

2. the domainNumber inside the Follow\_Up Message Header, if [CrcDomain-](#page-72-8)

3. the preciseOriginTimestamp inside the Follow\_Up Message Field, if [Crc-](#page-72-11)

51 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Validate if [CrcFlagsRxValidated](#page-72-6) element is set to TRUE:

n.a. preciseOriginTimes-

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

the received Follow\_Up message.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

[Validated](#page-72-6) acc. to the following rule.c

[CrcPreciseOrigin-](#page-72-11)[Timestamp](#page-72-11)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

shall apply the following order:

[Number](#page-72-8) is set to TRUE

1. the value of CRC\_Time\_Flags

[PreciseOriginTimestamp](#page-72-11) is set to TRUE

<span id="page-50-1"></span>**[PRS\_TS\_00113]**

Element Follow\_Up Message

<span id="page-50-3"></span>**[PRS\_TS\_00215]**

<span id="page-50-2"></span>**[PRS\_TS\_00157]**

AUTOSAR FO R24-11

Follow\_Up Message Field

tamp

For CRC\_Time\_0 verification required contents:

n.a. preciseOriginTimes-

4. the sourcePortIdentity inside the Follow\_Up Message Header, if [Crc-](#page-72-9)

Follow\_Up Message Header

[CrcMessageLength](#page-72-7) n.a. n.a. [CrcDomainNumber](#page-72-8) domainNumber n.a. [CrcCorrectionField](#page-72-4) n.a. n.a. [CrcSourcePortIdentity](#page-72-9) sourcePortIdentity n.a.

[CrcSequenceId](#page-72-10) n.a. n.a.

dIf [RxSubTLVTime](#page-73-9) is set to TRUE and if [RxCrcValidated](#page-72-5) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the CRC for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-72-6) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus validation of the CRC

2. the messageLength inside the Follow\_Up Message Header, if [CrcMessage-](#page-72-7)

3. the [CrcCorrectionField](#page-72-4) inside the Follow\_Up Message Header, if [Crc-](#page-72-4)

4. the sequenceId inside the Follow\_Up Message Field, if [CrcSequenceId](#page-72-10) is

52 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[SourcePortIdentity](#page-72-9) is set to TRUE

5. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-49-1))

If [CrcFlagsRxValidated](#page-72-6) element is set to TRUE:

[CrcPreciseOrigin-](#page-72-11)[Timestamp](#page-72-11)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

shall apply the following order:

[Length](#page-72-7) is set to TRUE

set to TRUE

c

1. the value of CRC\_Time\_Flags

[CorrectionField](#page-72-4) is set to TRUE

5. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-49-1))

<span id="page-51-0"></span>**[PRS\_TS\_00114]**

c

AUTOSAR FO R24-11

Follow\_Up Message Field

tamp

For CRC\_Time\_1 verification required contents:

n.a. n.a.

Follow\_Up Message Header

[CrcMessageLength](#page-72-7) messageLength n.a. [CrcDomainNumber](#page-72-8) n.a. n.a. [CrcCorrectionField](#page-72-4) correctionField n.a. [CrcSourcePortIdentity](#page-72-9) n.a. n.a.

[CrcSequenceId](#page-72-10) sequenceId n.a.

dIf [RxCrcValidated](#page-72-5) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the CRC for CRC\_Status by considering the contents of Status and

dIf [RxCrcValidated](#page-72-5) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the CRC for CRC\_UserData by considering the contents of User-DataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID (in this

[Figure](#page-53-0) [4.2](#page-53-0) illustrates the Sequence Counter validation of a Time Slave for SYNC mes-

53 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

If [CrcFlagsRxValidated](#page-72-6) element is set to TRUE:

[CrcPreciseOrigin-](#page-72-11)[Timestamp](#page-72-11)

<span id="page-52-4"></span>**[PRS\_TS\_00115]**

<span id="page-52-5"></span>**[PRS\_TS\_00116]**

order).c

sages.

DataID (in this order).c

<span id="page-52-0"></span>**4.6.4.2.3.2 AUTOSAR Sub-TLV:Status secured**

<span id="page-52-1"></span>**4.6.4.2.3.3 AUTOSAR Sub-TLV:UserData secured**

<span id="page-52-2"></span>**4.6.4.2.4 Sequence Counter (sequenceId) Validation**

<span id="page-52-3"></span>**4.6.4.2.4.1 Sequence Counter Validation of SYNC Messages**

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

AUTOSAR FO R24-11

Follow\_Up Message Field

Sequence Counter stuck? (SC(n) - SC(n-1) == 0)

> Valid sequence counter (SC) jumps count = 0

[no]

[yes]

First message in Timeout with nonstuck sequence counter?

[yes]

Sequence Counter is not valid

Sequence Counter jump below threshold? (SC(n) - SC(n-1) <= GLobalTimeSequenceCounterJumpWidth)

> Sequence Counter validation still in hysteresis? (Valid sequence counter (SC) jumps count < GlobalTimeSequenceCounterHysteresis + 1)

Valid sequence counter (SC) jumps count = 0

Initial

-

-

-

 

[yes]

[no]

First Message after Startup?

Timeout Present? (TIMEOUT bit = 1)

[yes]

[no]

[no]

[no]

[yes]

[yes]

Sequence Counter is valid

Sequence Counter Jump Width Check enabled? (GlobalTimeSequenceCounterJumpWidth > 0)

Sequence Counter Jump within valid range? ((SC(n) - SC(n-1)) > 0 AND (SC(n) - SC(n-1)) <= GlobalTimeSequenceCounterJumpWidth)

> Valid sequence counter (SC) jumps count = 1

> > Final

<span id="page-53-0"></span>**Figure 4.2: Sequence Counter validation of a Time Slave for SYNC messages**

54 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Valid sequence counter (SC) jumps count ++

[no]

 

[yes]

[no]

[no]

[yes]

-

-

-

-

<span id="page-54-1"></span>**[PRS\_TS\_00269] Sequence Counter Validation after First Sync message**

<span id="page-54-2"></span>**[PRS\_TS\_00270] Sequence Counter Validation if disabled**

• the message is not the first Sync message after startup

Base synchronization status timeBaseStatus)

dUpon reception of a Sync message, if the message is the first Sync message after startup, a Time Slave shall consider the Sequence Counter validation as successful.c

dUpon reception of a Sync message, if the Sequence Counter check is disabled (i.e., GlobalTimeSequenceCounterJumpWidth == 0), a Time Slave shall consider the

<span id="page-54-3"></span>**[PRS\_TS\_00271] Sequence Counter Validation if Sync Message is not first after**

• and Sequence Counter check is enabled (i.e., GlobalTimeSequenceCoun-

• and the referenced Time Base is not in timeout (i.e., TIMEOUT bit not set in Time

a Time Slave shall check the difference between the Sequence Counter of the current

If the difference is greater than 0 and less or equal than GlobalTimeSequence-CounterJumpWidth, a Time Slave shall consider the Sequence Counter validation

<span id="page-54-0"></span>**4.6.4.2.4.2 Sequence Counter Validation of SYNC Messages while in Timeout**

This chapter specifies how to validate the Sequence Counter of SYNC messages while the Time Domain is in Timeout. When doing the validation in Timeout, the Time Slave may optionally apply a hysteresis (GlobalTimeSequenceCounterHysteresis, refer to [\[PRS\\_TS\\_00275\]](#page-56-1)) to check if the Sequence Counter validation is actually suc-

This requires that a number of consecutive *Sequence Counter jumps* are valid. Requirements [\[PRS\\_TS\\_00272\]](#page-55-0), [\[PRS\\_TS\\_00273\]](#page-55-1) and [\[PRS\\_TS\\_00274\]](#page-56-0) specify when

The optional hysteresis as part of the Sequence Counter validation improves robustness in a scenario with a buggy Time Master implementation or injection of

55 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

an individual *Sequence Counter jump* is considered to be valid.

Sync message and the Sequence Counter of the previous Sync message.

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

dUpon reception of a Sync message, if

terJumpWidth > 0)

as successful, else as failed.c

**startup**

cessful.

Sequence Counter validation as successful.c

invalid messages (Sequence Counter increments by more than GlobalTimeSequenceCounterJumpWidth). In such a scenario (without any hysteresis; refer to [\[PRS\\_TS\\_00273\]](#page-55-1)) a Sync message with any (also invalid) Sequence Counter value would cause the Time Slave to leave the Timeout state although the Sequence Counter

<span id="page-55-0"></span>**[PRS\_TS\_00272] Sequence Counter Jump Check if Counter stuck in TIMEOUT**

• Sequence counter check is enabled (i.e., GlobalTimeSequenceCounter-

• and the referenced Time Base is in timeout (i.e., TIMEOUT bit set in Time Base

**Note:** The Sequence Counter is considered as "stuck" (see e.g. [\[PRS\\_TS\\_00272\]](#page-55-0), [\[PRS\\_TS\\_00273\]](#page-55-1) and [\[PRS\\_TS\\_00274\]](#page-56-0)), if the difference between the Sequence Counter of the current Sync message and the Sequence Counter of the previous Sync

<span id="page-55-1"></span>**[PRS\_TS\_00273] Sequence Counter Jump Check if first Sync Message in TIME-**

• Sequence Counter check is enabled (i.e., GlobalTimeSequenceCounter-

• and the referenced Time Base is in timeout (i.e., TIMEOUT bit set in Time Base

• and the message is the first Sync message in timeout for which the Sequence

**Rationale:** After a Timeout (e.g. due to a reset or disconnect of the Time Master) it is very likely that the sequence counter of the first received Sync message is out of sync, i.e., the sequence counter difference exceeds GlobalTimeSequenceCounterJumpWidth. To allow for faster re-synchronization of the sequence counter to the Time Master, the sequence counter of the first Sync message is not checked for Glob-

56 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

is not incremented correctly. A hysteresis avoids this.

synchronization status timeBaseStatus)

a Time Slave shall consider Sequence Counter jump as invalid.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

dUpon reception of a Sync message, if

• and Sequence Counter is stuck

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

dUpon reception of a Sync message, if

synchronization status timeBaseStatus)

a Time Slave shall consider the Sequence Counter jump as valid.c

JumpWidth > 0)

Counter is not stuck,

JumpWidth > 0)

message is 0.

**OUT**

alTimeSequenceCounterJumpWidth. However, a stuck Sequence Counter will always, i.e., also in this situation, be considered as invalid (refer to [\[PRS\\_TS\\_00272\]](#page-55-0)).

<span id="page-56-0"></span>**[PRS\_TS\_00274] Sequence Counter Jump Check if Sync Message in TIMEOUT**

• Sequence counter check is enabled (i.e., GlobalTimeSequenceCounter-

• and the referenced Time Base is in timeout (i.e., TIMEOUT bit set in Time Base

• and the message is not the first Sync message in timeout for which the Sequence

a Time Slave shall check if the difference between the Sequence Counter of the current Sync message and the Sequence Counter of the previous Sync message exceeds the

If the difference exceeds the threshold GlobalTimeSequenceCounterJumpWidth,

• Sequence counter check is enabled (i.e., GlobalTimeSequenceCounter-

• and the referenced Time Base is in timeout (i.e., TIMEOUT bit set in Time Base

a Time Slave shall check the number of consecutive valid Sequence Counter jumps (refer to requirements [\[PRS\\_TS\\_00272\]](#page-55-0), [\[PRS\\_TS\\_00273\]](#page-55-1) and [\[PRS\\_TS\\_00274\]](#page-56-0)).

If the number of consecutive valid Sequence Counter jumps exceeds the value GlobalTimeSequenceCounterHysteresis, a Time Slave shall consider the Sequence

57 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

a Time Slave shall consider Sequence Counter jump as invalid, else as valid.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

dUpon reception of a Sync message, if

synchronization status timeBaseStatus)

threshold GlobalTimeSequenceCounterJumpWidth.

<span id="page-56-1"></span>**[PRS\_TS\_00275] Sequence Counter Hysteresis Check**

synchronization status timeBaseStatus)

Counter validation as successful, else as failed.c

• and the Sequence Counter is not stuck

JumpWidth > 0)

Counter is not stuck

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

dUpon reception of a Sync message, if

JumpWidth > 0)

<span id="page-57-0"></span>**4.6.4.2.4.3 Sequence Counter Validation of other Messages Types**

dIf no Follow\_Up message with a matching Sequence Counter (sequenceId) and Time Domain (domainNumber) has been received within the timeout interval [Glob](#page-71-7)[alTimeFollowUpTimeout](#page-71-7), the Time Slave shall discard the contents of the already

dIf the Sequence Counter (sequenceId) of a received Pdelay\_Resp message does not match the Sequence Counter (sequenceId) of the corresponding Pdelay\_Req

dThe Peer Delay Initiator shall ignore a Pdelay\_Resp message, if the Pdelay\_Resp message has not been received within the timeout interval [GlobalTimePdelayRes-](#page-73-10)

dIf the Sequence Counter (sequenceId) of a received Pdelay\_Resp\_Follow\_Up message does not match the Sequence Counter (sequenceId) of the transmitted Pdelay\_Req message, the Peer Delay Initiator shall ignore the received Pde-

dThe Peer Delay Initiator shall discard the content of a Pdelay\_Resp message, if no Pdelay\_Resp\_Follow\_Up message with a matching Sequence Counter (sequenceId) has been received within the timeout interval [GlobalTimePde-](#page-73-10)

dIf the Sequence Counter (sequenceId) of a received Follow\_Up message does not match the Sequence Counter (sequenceId) of the previously received Sync mes-

58 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

message, the Peer Delay Initiator shall ignore the Pdelay\_Resp message.c

<span id="page-57-6"></span>**[PRS\_TS\_00197]**

<span id="page-57-1"></span>**[PRS\_TS\_00192]**

<span id="page-57-2"></span>**[PRS\_TS\_00193]**

<span id="page-57-3"></span>**[PRS\_TS\_00194]**

<span id="page-57-4"></span>**[PRS\_TS\_00195]**

<span id="page-57-5"></span>**[PRS\_TS\_00196]**

received Sync message.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

lay\_Resp\_Follow\_Up message.c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

[layRespAndRespFollowUpTimeout](#page-73-10).c

*Upstream requirements:* [RS\\_TS\\_20061](#page-10-0)

[pAndRespFollowUpTimeout](#page-73-10).c

sage of the same Time Domain (domainNumber), the Time Slave shall ignore the

dIf [RxIcvVerification](#page-73-6) is set to ICV\_IGNORED, the Time Slave shall not perform the ICV verification. If the received Follow\_Up message contains the AUTOSAR *Sub-*

dIf [RxIcvVerification](#page-73-6) is set to ICV\_OPTIONAL, the Time Slave shall not perform the ICV verification, when the received Follow\_Up message does not contain the

dIf [RxIcvVerification](#page-73-6) is set to ICV\_OPTIONAL, the Time Slave shall perform the ICV verification, when the received Follow\_Up message contains the AUTOSAR *Sub-*

dIf [RxIcvVerification](#page-73-6) is set to ICV\_VERIFIED, the Time Slave shall perform the ICV verification. If the received Follow\_Up message does not contain the AUTOSAR *Sub-TLV*:Time Authenticated, then the ICV verification shall be assessed as unsuc-

dIf [RxIcvVerification](#page-73-6) is set to ICV\_NOT\_VERIFIED, the Time Slave shall not perform the ICV verification and the received Follow\_Up message shall not contain the AUTOSAR *Sub-TLV*:Time Authenticated. If the received Follow\_Up message contains the AUTOSAR *Sub-TLV*:Time Authenticated, then the Time Slave shall not perform the ICV verification and ICV verification shall be assessed as unsuccessful.c

59 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*TLV*:Time Authenticated, then the Time Slave shall ignore it.c

Follow\_Up message.c

<span id="page-58-0"></span>**4.6.4.2.5 ICV Verification**

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

AUTOSAR *Sub-TLV*:Time Authenticated.c

<span id="page-58-1"></span>**[PRS\_TS\_00243]**

<span id="page-58-2"></span>**[PRS\_TS\_00244]**

<span id="page-58-3"></span>**[PRS\_TS\_00245]**

<span id="page-58-4"></span>**[PRS\_TS\_00246]**

<span id="page-58-5"></span>**[PRS\_TS\_00247]**

cessful.c

*TLV*:Time Authenticated.c

dAs initial step of ICV verification process, if FVL is greater than 0 and 'ICV with FV' bit is set in ICV\_Flags of the received Follow\_Up message, then the Time Slave shall derive the FV and perform the FV verification. If the Time Slave fails to derive the FV

dDuring the ICV verification process if 'ICV with FV' bit is not set in ICV\_Flags of received Follow\_Up message, the Time Slave shall not include the FV in the ICV veri-

dDuring the ICV verification process if FVL is equal to 0 and 'ICV with FV' bit is set in ICV\_Flags of received Follow\_Up message, the Time Slave shall not derive the FV

dWhen the received Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Slave shall aggregate the ICV value correctly (refer to [\[PRS\\_TS\\_00227\]](#page-26-4), [\[PRS\\_TS\\_00228\]](#page-27-0), [\[PRS\\_TS\\_00229\]](#page-27-1), [\[PRS\\_TS\\_00230\]](#page-27-2), [\[PRS\\_TS\\_00231\]](#page-27-3)). If the Time Slave cannot aggregate the ICV value correctly (e.g.,

dIf the ICV verification (Inclusive of FV verification time) takes longer than the timeout

dDuring the ICV verification process, if the 'ICV generation failed' bit is set in

60 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

incorrect sequence numbers, length), then ICV verification is unsuccessful.c

[IcvVerificationTimeout](#page-73-11), then ICV verification is unsuccessful.c

ICV\_Flags, the ICV verification is considered unsuccessful.c

and FV verification is unsuccessful, then the ICV verification is unsuccessful.c

<span id="page-59-2"></span>**[PRS\_TS\_00248]**

<span id="page-59-0"></span>**[PRS\_TS\_00249]**

<span id="page-59-1"></span>**[PRS\_TS\_00250]**

<span id="page-59-3"></span>**[PRS\_TS\_00251]**

<span id="page-59-4"></span>**[PRS\_TS\_00252]**

<span id="page-59-5"></span>**[PRS\_TS\_00258]**

fication.c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_00039,](#page-9-8) [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_00039,](#page-9-8) [RS\\_TS\\_20072](#page-11-0)

and the ICV verification is unsuccessful.c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

<span id="page-60-0"></span>**4.6.4.2.6 Message Disassembling**

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

[\[PRS\\_TS\\_00274\]](#page-56-0), [\[PRS\\_TS\\_00275\]](#page-56-1)).

cumulated length of all Sub-TLVs plus 6.

of [RxIcvVerification](#page-73-6).

range of [0 .. 999999999] ns.

c

pending on configuration of [RxCrcValidated](#page-72-5)

and the next subsequent *Sub-TLV* shall be evaluated.c

dIf the Type of a *Sub-TLV* cannot be recognized at the receiver side, it shall be ignored

**Note:** The Length field of each *Sub-TLV* is always at the same position within each *Sub-TLV*. It will be used to jump over the unknown *Sub-TLV* to the next Type field.

dIf any of the following conditions is not met, a Time Slave shall consider the validation of received Sync or Follow\_Up message is not successful, discard a received Sync or Follow\_Up message and reset the sequence (ie., waiting for next Sync message):

1. Sequence Counter (sequenceId) is valid (refer to [\[PRS\\_TS\\_00269\]](#page-54-1), [\[PRS\\_TS\\_00270\]](#page-54-2), [\[PRS\\_TS\\_00271\]](#page-54-3), [\[PRS\\_TS\\_00272\]](#page-55-0), [\[PRS\\_TS\\_00273\]](#page-55-1),

2. If Follow\_Up: Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type matches de-

4. If Follow\_Up: All *CRCs* are successfully validated depending on the configura-

5. If Follow\_Up: The Length field for every "known", i.e., *Sub-TLV* that is contained in the AUTOSAR TLV matches the specified value for this *Sub-TLV*.

6. If Follow\_Up: The AUTOSAR TLV Header's lengthField is equal to the ac-

7. If Follow\_Up: The *ICV* is successfully verified depending on the configuration

8. The nanoseconds element of the preciseOriginTimestamp matches the

**Note:** Section [4.6.3.2.4](#page-42-1) provides more details on the Length field of every *Sub-TLV*.

61 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

3. The Time Domain matches to one of the configured Time Domains

tion of [RxCrcValidated](#page-72-5) and [CrcFlagsRxValidated](#page-72-6).

<span id="page-60-1"></span>**[PRS\_TS\_00118]**

<span id="page-60-2"></span>**[PRS\_TS\_00119]**

<span id="page-61-2"></span>**[PRS\_TS\_00120]**

*Upstream requirements:* [RS\\_TS\\_20061,](#page-10-0) [RS\\_TS\\_20062](#page-10-1)

<span id="page-61-0"></span>**4.7 Time measurement with Switches**

connects to an external Switch device.

a given timestamp, if enabled.

<span id="page-61-1"></span>**[PRS\_TS\_00053]**

behavior can be seen as described in 1.

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

GTM as Management CPU" like shown in Figure 4.3.c

shall disassemble the message after successful validation.c

1. Endpoints directly working on a local Ethernet-Controller

dFor each received Time Synchronization message, the Time synchronization protocol

2. Time Gateways, resp. Time Aware Bridges, where the local Ethernet-Controller

The extension "Time measurement with Switches" focusses on 2. A Switch device leads to additional delays, which have to be considered for the calculation of the corresponding Time Base. Additionally, the support of time stamping in HW is a Switch-Port specific feature, which leads to an extension of the used function APIs. These APIs enabling a Switch port specific detection of ingress and egress messages together with

If the Switch Management and Global Time support is implemented as a part of the program running on the Switch HW, this will not be considered by 2. For this case, the

dTime measurement with Switches supports the use case "Time Aware Bridge with

62 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

In a time aware Ethernet network, two basic HW types of control units exists:

**Figure 4.3: Time Aware Bridge with GTM as Management CPU**

dTime measurement with Switches supports the use case "Time Aware Bridge with

63 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-62-0"></span>**[PRS\_TS\_00054]**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

GTM not as Management CPU" like shown in Figure 4.4.c

**Figure 4.4: Time Aware Bridge with GTM not as Management CPU**

dThe path delay measurement will be done always as Port-to-Port measurement like specified in in [\[1,](#page-76-1) IEEE 802.1 AS] chapter 11.1.2 Propagation delay measurement for

dThe inner delay of the Ethernet path (Residence Time) is determined at the time where Sync is received and transmitted, by using the message specific ingress and

**Note:** This belongs to the fact, that the Residence Time might be discontinuous, depending on the current busload, while Sync messages are transmitted / received, the Switch HW architecture and the message forwarding method. A static delay measurement method for this part of the communication path might lead to an unprecise time

64 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-63-0"></span>**4.8 Pdelay and Time Synchronization measurement point**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

the device external Ethernet path.c

<span id="page-63-1"></span>**[PRS\_TS\_00055]**

<span id="page-63-2"></span>**[PRS\_TS\_00056]**

egress timestamps.c

measurement. Nevertheless, static Residence Time parameters are considered by this specification, to increase the performance while calculating the Global Time resp. the correctionField and the flexibility to support different Switch devices, such as

dTime measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" following the given timestamping points like shown in

<span id="page-64-2"></span>**Figure 4.5: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

65 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Switches, which do not support time stamping on each ingress or egress port.

<span id="page-64-0"></span>**4.9 Time Aware Bridge with GTM as Management CPU**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

**Aware Bridge with GTM as Management CPU**

<span id="page-64-1"></span>**[PRS\_TS\_00057]**

Figure 4.5 and Figure 4.6.c

<span id="page-65-1"></span>**Figure 4.6: Pdelay message flow with Timestamping points for Time Aware Bridge with**

**Note:** The picture [Figure](#page-64-2) [4.5](#page-64-2) and Figure [Figure](#page-65-1) [4.6](#page-65-1) shows an example Port selection

dTime measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" considers the inner Switch delay by a modification of the correctionField as well as Pdelay timestamping for requestReceiptTimes-

66 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

tamp and responseOriginTimestamp like shown in Figure 4.7.c

**GTM as Management CPU**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

as simplification.

<span id="page-65-0"></span>**[PRS\_TS\_00058]**

<span id="page-66-2"></span>**Figure 4.7: Timestamping sequence for Time Aware Bridge with GTM as Management**

**Note:** The calculation in [Figure](#page-66-2) [4.7](#page-66-2) shows an example Port selection as simplification.

dIf [GlobalTimeUplinkToTxSwitchResidenceTime](#page-72-12) is set to 0, the Ethernet module shall ignore this parameter and measure the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) by using always the ingress (**T2**)

dIf [GlobalTimeUplinkToTxSwitchResidenceTime](#page-72-12) is greater than 0, the Ethernet module shall use this parameter as value for the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) instead of using the measurement

67 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**CPU**

<span id="page-66-0"></span>**[PRS\_TS\_00166]**

<span id="page-66-1"></span>**[PRS\_TS\_00167]**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

and egress (**T3**) timestamp as given in Figure 4.7.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

method described in [\[PRS\\_TS\\_00166\]](#page-66-0).c

<span id="page-67-0"></span>**4.10 Time Aware Bridge with GTM not as Management CPU**

dTime measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU following the given timestamping points like shown in

**Figure 4.8: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

68 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

**Aware Bridge with GTM not as Management CPU**

<span id="page-67-1"></span>**[PRS\_TS\_00059]**

Figure 4.8 and Figure 4.9.c

**Figure 4.9: Pdelay message flow with Timestamping points for Time Aware Bridge with**

dTime measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU considers the inner Switch delay by a modification of the correctionField as well as Pdelay timestamping for requestReceipt-

dIf the Follow\_Up message contains an AUTOSAR *TLV*, which contains a *Sub-TLV*:Time Secured it shall be checked, if the element CRC\_Time\_Flags contains BitMask 0x04 (i.e., the content of correctionField is CRC protected). If this bit is set then the validation of the CRC\_Time\_1 element shall be done. The data elements used for the calculation and thus validation of the CRC shall be applied with the

2. the length of the message inside the Follow\_Up Message Header, if the

4. the sequenceId inside the Follow\_Up Message Header, if the element

69 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**GTM not as Management CPU**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

Timestamp and responseOriginTimestamp.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

element CRC\_Time\_Flags contains BitMask 0x01

CRC\_Time\_Flags contains BitMask 0x10

3. the correctionField inside the Follow\_Up Message Header

1. the value of CRC\_Time\_Flags

<span id="page-68-0"></span>**[PRS\_TS\_00060]**

<span id="page-68-1"></span>**[PRS\_TS\_00207]**

following order:

5. the *DataID*

<span id="page-69-0"></span>**[PRS\_TS\_00208]**

<span id="page-69-1"></span>**[PRS\_TS\_00209]**

<span id="page-69-2"></span>**[PRS\_TS\_00253]**

<span id="page-69-3"></span>**[PRS\_TS\_00254]**

<span id="page-69-4"></span>**[PRS\_TS\_00255]**

shall be done:

c

Follow\_Up

**Note:** The *CRC* Validation shall be done as specified in section [4.6.4.2.3.](#page-49-0)

calculated according to the content of the CRC\_Time\_Flags element.c

dIf the CRC validation of an *AUTOSAR TLV* fails, the Follow\_Up message shall be

dIf the CRC validation of an *AUTOSAR TLV* is successful, the correctionField shall be modified and the element CRC\_Time\_1 inside the Sub-TLV:Time Secured shall be

dIf the Follow\_Up message contains an AUTOSAR *TLV*, which contains AUTOSAR

dIf the *ICV* verification of the Follow\_Up message fails, then the Follow\_Up mes-

dIf the *ICV* verification of the Follow\_Up message is successful, then the following

1. [CrcCorrectionField](#page-72-4) shall be modified inside the *Sub-TLV*:Time Secured

2. the new AUTOSAR *Sub-TLV*:Time Authenticated is constructed for the updated

3. the old AUTOSAR *Sub-TLV*:Time Authenticated is replaced with the new

70 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

AUTOSAR *Sub-TLV*:Time Authenticated in the Follow\_Up message

*Sub-TLV*:Time Authenticated, then the Time Aware Bridge shall verify the ICV.c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

dropped instead of being forwarded.c

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-11-0)

sage shall be dropped instead of being forwarded.c

c

<span id="page-70-2"></span>**[PRS\_TS\_00168]**

(T5) timestamp.c

<span id="page-70-5"></span>**[PRS\_TS\_00171]**

<span id="page-70-3"></span>**[PRS\_TS\_00169]**

<span id="page-70-4"></span>**[PRS\_TS\_00170]**

<span id="page-70-0"></span>**4.11 Error messages**

<span id="page-70-1"></span>**4.12 Security Events**

nario.

802.1 AS].

form documents.

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-9-2) [RS\\_TS\\_20059](#page-10-2)

using always the ingress (T4) and egress (T7) timestamp.c

Time (T7 to T4)) instead of using the measurement methodc

dIf [rx\\_residence\\_time](#page-71-8) is set to 0, the Time Synchronization over Ethernet shall ignore this parameter and measure the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) by using always the ingress (T4) and egress

dIf [rx\\_residence\\_time](#page-71-8) is greater than 0, the Time Synchronization over Ethernet shall use this parameter as value for the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) instead of using the measurement method.c

dIf [rx\\_residence\\_time](#page-71-8) and [tx\\_residence\\_time](#page-71-9) are set to 0, the Ethernet module shall ignore both parameter and measure the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (T7 to T4)) by

dIf [rx\\_residence\\_time](#page-71-8) and [tx\\_residence\\_time](#page-71-9) are greater than 0, the Ethernet module shall use the sum of both parameter for the value of the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence

**Note:** A separate Uplink to Tx Residence Time (T7 to TUplinkMmCpu) replacement by using [tx\\_residence\\_time](#page-71-9) might be also possible, but is not considered by the sce-

There are no dedicated error messages defined in IEEE Standard 802.1AS-30 [\[1,](#page-76-1) IEEE

Security Events handling is specified in the corresponding classic and adaptive plat-

71 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-71-0"></span>**5 Configuration parameters**

**Name Description**

PdelayRespAndResp-

The Following chapter summarizes all the configuration parameters that are used.

RateRatioEnable This parameter enables/disables the calculation of the

RateRatioMeasurementCount This parameter gives the number of successive, success-

CRC\_Support represents whether the CRC configuration is supported

<span id="page-71-9"></span><span id="page-71-8"></span><span id="page-71-1"></span>rx\_residence\_time This parameter is specifying the default value used for the residence time tx\_residence\_time This parameter is specifying the default value used for the residence time FramePrio This optional parameter, if present, indicates the priority

<span id="page-71-2"></span>GlobalTimeTxPdelayReqPeriod This parameter represents configuration of the TX pe-

<span id="page-71-3"></span>PdelayLatencyThreshold Threshold for calculated Pdelay. If a measured Pde-

FollowUpTimeout Timeout value for Pdelay\_Resp and Pde-

<span id="page-71-4"></span>GlobalTimePropagationDelay If cyclic propagation delay measurement is enabled, this

<span id="page-71-5"></span>GlobalTimePdelayRespEnable This parameter allows disabling Pdelay\_Resp, Pde-

<span id="page-71-7"></span><span id="page-71-6"></span>GlobalTimeTxPeriod This parameter represents configuration of the TX period. GlobalTimeFollowUpTimeout Timeout value of the Follow\_Up message (of the subse-

out observation. MasterSlaveConflictDetection Enables master / slave conflict detection and notification.

72 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

tion and notification is disabled.

enabled.

tion delay by a fixed value.

the cyclic Pdelay measurement.

or not

field.

carded.

rate ratio based on the neighbor rate ratio.

[RateRatio](#page-12-3) according to [\[1,](#page-76-1) IEEE 802.1 AS].

ful pDelay measurements used to calculate [neighbor-](#page-12-3)

of outgoing messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent without a priority and VLAN

riod for Pdelay\_Req messages. A value of 0 disables

lay exceeds PdelayLatencyThreshold, this value is dis-

lay\_Resp\_Follow\_Up after a Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been received. A

parameter represents the default value of the propagation delay until the first actually measured propagation delay is available. If cyclic propagation delay measurement is disabled, this parameter replaces a measured propaga-

lay\_Resp\_Follow\_Up transmission, if no Pdelay\_Req messages are expected. FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled. TRUE: Pdelay requests expected. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up transmission is

quent Sync message). A value of 0 deactivates this time-

true: detection and notification is enabled. false: detec-

value of 0 deactivates this timeout observation.

be used. false: IEEE 802.1AS message format with

• CRC\_IGNORED (ignores any CRC inside the

• CRC\_NOT\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x50 or

• CRC\_OPTIONAL ( If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x50 or 0x60, that

• CRC\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x50 or 0x60, that contain an incorrect CRC value. Ethernet rejects Follow\_Up messages with Sub-TLVs of Type 0x51

low\_Up message elements shall be included in the CRC

residence time of the Ethernet Switch [Uplink to Egress]. This value is used by the Ethernet module if the calcula-

TLV:Time Secured shall be sent by the Time Master

TLV:Status Secured or Sub-TLV:Status Not Secured shall be sent by the Time Master within the

TLV:UserData Secured or Sub-TLV:UserData Not Secured shall be sent by the Time Master within

contain an incorrect CRC value.)

<span id="page-72-0"></span>MessageCompliance true: IEEE 802.1AS compliant message format will

Sub-TLVs)

0x60)

or 0x61)

<span id="page-72-6"></span>CrcFlagsRxValidated This container collects definitions which parts of the Fol-

<span id="page-72-7"></span>CrcMessageLength messageLength from the Follow\_Up Message Header

<span id="page-72-8"></span>CrcDomainNumber domainNumber from the Follow\_Up Message Header

<span id="page-72-4"></span>CrcCorrectionField correctionField from the Follow\_Up Message Header

<span id="page-72-9"></span>CrcSourcePortIdentity sourcePortIdentity from the Follow\_Up Message Header

<span id="page-72-10"></span>CrcSequenceId sequenceId from the Follow\_Up Message Header shall

<span id="page-72-11"></span>CrcPreciseOriginTimestamp preciseOriginTimestamp from the Follow\_Up Message

TxSwitchResidenceTime This parameter is specifying the default value used for the

<span id="page-72-1"></span>TxSubTLVTime This represents the configuration whether a Sub-

<span id="page-72-2"></span>TxSubTLVStatus This represents the configuration whether a Sub-

<span id="page-72-3"></span>AUTOSAR TLV. TxSubTLVUserData This represents the configuration whether a Sub-

the AUTOSAR TLV.

73 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

shall be included in CRC calculation.

shall be included in CRC calculation.

shall be included in CRC calculation.

shall be included in CRC calculation.

Field shall be included in CRC calculation.

be included in CRC calculation.

tion of the residence time failed.

within the AUTOSAR TLV.

validation.

<span id="page-72-5"></span>RxCrcValidated

<span id="page-72-12"></span>GlobalTimeUplinkTo-

AUTOSAR extension will be used.

TLV:Time Secured within the AUTOSAR TLV shall be

TLV:Status Secured or Sub-TLV:Status Not Secured within the AUTOSAR TLV shall be processed

TLV:UserData Secured or Sub-TLV:UserData Not Secured within the AUTOSAR TLV shall be

AUTOSAR Follow\_Up TLV Time Authenticated Sub-TLV

message elements shall be used for CRC calculation.

GlobalTimeSequenceCounterJumpWidth specifies the maximum allowed jump of the Sequence Counter be-

Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been received.

• ICV\_IGNORED (the ICV verification of received Follow\_Up messages is ignored. If AUTOSAR *Sub-TLV*:Time Authenticated is present, then ICV

• ICV\_OPTIONAL (the ICV verification of received Follow\_Up messages is performed when it contains the AUTOSAR *Sub-TLV*:Time Authenti-

• ICV\_VERIFIED (the ICV verification of received Follow\_Up messages is performed, i.e., the received Follow\_Up messages shall contain the

• ICV\_NOT\_VERIFIED (the ICV verification of received Follow\_Up messages is not performed, i.e., the received Follow\_Up messages shall not contain the AUTOSAR *Sub-TLV*:Time Authenticated.)

AUTOSAR *Sub-TLV*:Time Authenticated.)

receiving the Follow\_Up message after Sync is received.

verification will not be performed.)

processed by the Time Slave or Time Gateway.

processed by the Time Slave or Time Gateway.

tween consecutive two Sync messages.

by the Time Slave or Time Gateway.

<span id="page-73-9"></span>RxSubTLVTime This represents the configuration whether a Sub-

<span id="page-73-7"></span>RxSubTLVStatus This represents the configuration whether a Sub-

<span id="page-73-8"></span>RxSubTLVUserData This represents the configuration whether a Sub-

<span id="page-73-0"></span>TLVFollowUpICVSubTLV This represents the configuration of whether an

<span id="page-73-2"></span>GlobalTimeTxCrcSecured This represents the configuration of whether or not CRC is supported.

<span id="page-73-11"></span><span id="page-73-4"></span>IcvGenerationTimeout This represents the configuration of timeout value for the ICV calculation. IcvVerificationTimeout This represents the configuration of timeout value for the ICV verification.

cated.)

tx\_debounce\_time This represents the configuration of timeout value for the

<span id="page-73-5"></span>rx\_debounce\_time This represents the configuration of timeout value for not

<span id="page-73-1"></span>GlobalTimeIcvFvLength This represents the configuration of length of FV in the

74 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

transmission of ptp frames.

AUTOSAR Sub-TLV:Time Authenticated.

<span id="page-73-3"></span>is used or not. CrcTimeFlagsTxSecured This item collects definitions which parts of the Follow\_Up

GlobalTimeSequenceCounterJump-

<span id="page-73-10"></span>GlobalTimePdelayRespAndResp-

Width

FollowUpTimeout

<span id="page-73-6"></span>RxIcvVerification

<span id="page-74-0"></span>GlobalTimeIcvLength This represents the configuration of length of ICV in the

<span id="page-74-1"></span>GlobalTimeIcvCryptoPrimitive This represents the configuration of cryptographic primi-

**Table 5.1: Configuration Parameters**

75 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

GlobalTimeSequenceCounterHys-

teresis

AUTOSAR Sub-TLV:Time Authenticated.

tive used for ICV generation and ICV verification.

GlobalTimeSequenceCounterHysteresis specifies the number of consecutive valid message pairs required by the Time Slave, when it is in a Timeout state, before it can revalidate and consider the time as valid again.

<span id="page-75-0"></span>**6 Protocol usage and guidelines**

Please note that chapter 5 provides several requirements on usage.

76 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-76-0"></span>**7 References**

<span id="page-76-2"></span><span id="page-76-1"></span>[1] IEEE Std 802.1AS-2011

<span id="page-76-5"></span>[5] E2E Protocol Specification

AUTOSAR\_FO\_PRS\_E2EProtocol

[2] Explanation of Time Sensitive Network features

AUTOSAR\_FO\_EXP\_TimeSensitiveNetworkFeatures

for Networked Measurement and Control Systems

<span id="page-76-3"></span>[3] IEEE 802.1Q-2011 - IEEE Standard for Local and metropolitan area networks - Media Access Control (MAC) Bridges and Virtual Bridged Local Area Networks

<span id="page-76-4"></span>[4] IEEE 1588-2019: IEEE Standard for a Precision Clock Synchronization Protocol

77 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-77-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

[\[PRS\\_TS\\_00275\]](#page-56-1)

[\[PRS\\_TS\\_00238\]](#page-43-4)

**AUTOSAR Release R24-11**

<span id="page-77-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-77-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-77-4"></span>**A.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-77-6"></span>**A.2.1 Added Specification Items in R23-11**

<span id="page-77-7"></span>**A.2.2 Changed Specification Items in R23-11**

[PRS\_TS\_00200] [PRS\_TS\_00213] [PRS\_TS\_00216]

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-77-1"></span>**A.1 Traceable item history of this document according to**

[\[PRS\\_TS\\_00265\]](#page-31-2) [\[PRS\\_TS\\_00266\]](#page-38-5) [\[PRS\\_TS\\_00267\]](#page-49-4) [\[PRS\\_TS\\_00269\]](#page-54-1) [\[PRS\\_-](#page-54-2) [TS\\_00270\]](#page-54-2) [\[PRS\\_TS\\_00271\]](#page-54-3) [\[PRS\\_TS\\_00272\]](#page-55-0) [\[PRS\\_TS\\_00273\]](#page-55-1) [\[PRS\\_TS\\_00274\]](#page-56-0)

[\[PRS\\_TS\\_00003\]](#page-31-0) [\[PRS\\_TS\\_00011\]](#page-32-0) [\[PRS\\_TS\\_00012\]](#page-33-1) [\[PRS\\_TS\\_00094\]](#page-38-2) [\[PRS\\_TS\\_-](#page-60-2)

[PRS\_TS\_00084] [PRS\_TS\_00085] [PRS\_TS\_00086] [PRS\_TS\_00095] [PRS\_- TS\_00103] [PRS\_TS\_00110] [PRS\_TS\_00117] [PRS\_TS\_00198] [PRS\_TS\_00199]

<span id="page-77-5"></span>**A.2 Traceable item history of this document according to**

[\[PRS\\_TS\\_00256\]](#page-23-7) [\[PRS\\_TS\\_00257\]](#page-24-2) [\[PRS\\_TS\\_00258\]](#page-59-5) [\[PRS\\_TS\\_00259\]](#page-33-4) [\[PRS\\_TS\\_-](#page-34-0)

[\[PRS\\_TS\\_00003\]](#page-31-0) [\[PRS\\_TS\\_00070\]](#page-23-5) [\[PRS\\_TS\\_00071\]](#page-23-6) [PRS\_TS\_00085] [\[PRS\\_-](#page-44-2) [TS\\_00104\]](#page-44-2) [\[PRS\\_TS\\_00119\]](#page-60-2) [\[PRS\\_TS\\_00206\]](#page-13-7) [\[PRS\\_TS\\_00207\]](#page-68-1) [\[PRS\\_TS\\_00220\]](#page-24-4)

78 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[00260\]](#page-34-0) [\[PRS\\_TS\\_00261\]](#page-34-1) [\[PRS\\_TS\\_00262\]](#page-35-1) [\[PRS\\_TS\\_00263\]](#page-35-2) [\[PRS\\_TS\\_00264\]](#page-31-1)

[00119\]](#page-60-2) [\[PRS\\_TS\\_00140\]](#page-31-3) [\[PRS\\_TS\\_00141\]](#page-33-2) [\[PRS\\_TS\\_00149\]](#page-32-2) [\[PRS\\_TS\\_00164\]](#page-30-1)

<span id="page-78-0"></span>**A.2.3 Deleted Specification Items in R23-11**

79 of 79 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

none